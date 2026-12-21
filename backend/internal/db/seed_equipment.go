package db

import (
	"context"
	"fmt"
	"hash/fnv"
	"log/slog"
	"math/rand/v2"
	"slices"
	"strings"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

// demoCar is what the equipment of a demo car depends on.
type demoCar struct {
	ID, Make, Fuel, Transmission, City, Description string
}

// equipmentChance is how often (0–100) a demo car has the item. Items
// that follow from the car itself are decided in demoEquipment.
var equipmentChance = map[string]int{
	// comfort
	"3-zonen-klimaautomatik": 35, "4x-el-fensterheber": 90, "ambiente-beleuchtung": 45,
	"colorverglasung": 85, "regensensor": 80, "autom-abblendender-innenspiegel": 60,
	"beheizbare-aussenspiegel": 90, "el-anklappbare-spiegel": 60, "el-spiegel": 100,
	"el-beifahrersitz": 15, "el-fahrersitz": 25, "geteilte-ruecksitzbank": 90,
	"getraenkehalter": 95, "hoehenverst-beifahrersitz": 60, "hoehenverst-fahrersitz": 95,
	"lendenwirbelstuetze": 55, "massagesitze": 10, "mittelarmlehne-hinten": 60,
	"mittelarmlehne-vorn": 90, "sitzbelueftung": 8, "sitzheizung-vorn": 60,
	"umklappbare-ruecksitzbank": 95, "bordcomputer": 100, "head-up-display": 20,
	"hoehenverst-lenkrad": 95, "lederlenkrad": 80, "lenkradheizung": 35,
	"multifunktionslenkrad": 95, "abstandsregeltempomat": 40, "anfahrassistent": 75,
	"auto-hold": 60, "notbremsassistent": 75, "rueckfahr-kamera": 50, "servolenkung": 100,
	"tempomat": 85, "el-heckklappe": 30, "induktionsladen-fuer-smartphones": 30,
	"komfortschliessung-mit-fb": 50, "schluessellose-zentralverriegelung": 40,
	"zentralverriegelung": 100, "zentralverriegelung-m-fb": 95,
	// multimedia
	"android-auto": 70, "apple-carplay": 70, "bluetoothfunktion": 95,
	"navi-mit-touchscreen": 55, "usb-anschluss": 95, "radio": 100, "radio-dab": 75,
	"radio-mit-farbdisplay": 80, "radio-mit-touchscreen": 80, "sprachsteuerung": 60,
	// safety
	"3te-bremsleuchte": 100, "adaptives-kurvenlicht": 30, "fernlichtassistent": 50,
	"led-heckleuchten": 65, "led-scheinwerfer": 65, "led-tagfahrlicht": 85,
	"lichtsensor": 85, "nebelscheinwerfer": 55, "tagfahrlicht": 100, "6x-airbag": 95,
	"beifahrerairbag-abschaltbar": 95, "isofix-beifahrersitz": 45,
	"isofix-kindersitzvorruestung": 100, "antiblockiersystem": 100,
	"antischlupfregulierung": 100, "berganfahrhilfe": 85, "bremsassistent": 95,
	"el-stabilitaetsprogramm": 100, "reifendruckkontrolle": 100, "traktionskontrolle": 95,
	"abstandswarnsystem": 60, "alarmanlage": 30, "einparkhilfe-vorn-hinten": 65,
	"freisprechanlage": 85, "geschwindigkeit-begrenzungsanlage": 65,
	"muedigkeitserkennung": 65, "notrufassistent": 75, "selbstlenkende-systeme": 15,
	"spurhalte-assistent": 60, "totwinkel-assistent": 35, "verkehrszeichen-erkennung": 50,
	"wegfahrsperre": 100,
	// environment
	"gruene-feinstaubplakette": 100,
	// extras
	"alufelgen": 85, "anhaengerkupplung": 20, "coming-leaving-home-funktion": 65,
	"dachreling": 35, "aussentemperaturanzeige": 100, "befestigungsoesen-im-laderaum": 75,
	"drehzahlmesser": 90, "fahrerinformationssystem": 75, "laderaumabdeckung": 90,
	"leder-alcantara": 20, "seitenrollos": 10, "verzurroesen": 80,
	// other
	"el-parkbremse": 65, "heckscheibenheizung": 100, "heckscheibenwischer": 85,
	"kopfstuetzen-hinten": 100, "5-sitzer": 95,
}

// describedEquipment keeps the list in line with the demo description.
var describedEquipment = map[string][]string{
	"Navigationssystem und Rückfahrkamera": {"navi-mit-touchscreen", "rueckfahr-kamera"},
	"Sitzheizung vorne":                    {"sitzheizung-vorn"},
	"Winterreifen auf Alufelgen":           {"alufelgen"},
	"Abstandsassistent (ACC)":              {"abstandsregeltempomat"},
	"LED-Scheinwerfer":                     {"led-scheinwerfer"},
	"Einparkhilfe vorne und hinten":        {"einparkhilfe-vorn-hinten"},
	"Apple CarPlay und Android Auto":       {"apple-carplay", "android-auto"},
}

// demoEquipment returns the sorted equipment ids of a demo car. The same
// car always gets the same list.
func demoEquipment(c demoCar) []string {
	h := fnv.New64a()
	_, _ = h.Write([]byte(c.ID))
	rng := rand.New(rand.NewPCG(h.Sum64(), 111))

	has := map[string]bool{}
	ids := make([]string, 0, len(equipmentChance))
	for id := range equipmentChance {
		ids = append(ids, id)
	}
	slices.Sort(ids) // map order is random
	for _, id := range ids {
		has[id] = rng.IntN(100) < equipmentChance[id]
	}
	for text, items := range describedEquipment {
		if strings.Contains(c.Description, text) {
			for _, id := range items {
				has[id] = true
			}
		}
	}

	// These follow from the car.
	automatic := c.Transmission == "automatic"
	vwGroup := slices.Contains([]string{"VW", "Audi", "Seat", "Škoda"}, c.Make)
	combustion := c.Fuel != "electric"
	has["automatikgetriebe"] = automatic
	has["dsg-getriebe"] = automatic && vwGroup && combustion
	has["schaltwippen"] = automatic && combustion && rng.IntN(100) < 50
	has["e10-geeignet"] = c.Fuel == "petrol" || c.Fuel == "hybrid"
	has["start-stop-automatik"] = combustion

	// These follow from other items.
	has["touchscreen"] = has["navi-mit-touchscreen"] || has["radio-mit-touchscreen"]
	has["navigation"] = has["navi-mit-touchscreen"]
	has["tempomat"] = has["tempomat"] || has["abstandsregeltempomat"]
	has["led-scheinwerfer-voll-led"] = has["led-scheinwerfer"] && rng.IntN(100) < 50
	has["blendfreies-fernlicht"] = has["led-scheinwerfer-voll-led"] && rng.IntN(100) < 40
	has["anhaengerkupplung-schwenkbar"] = has["anhaengerkupplung"] && rng.IntN(100) < 50
	has["auto-hold"] = has["auto-hold"] && has["el-parkbremse"]

	var out []string
	for id, ok := range has {
		if ok {
			out = append(out, id)
		}
	}
	slices.Sort(out)
	return out
}

// demoSeller returns seller type and phone. The numbers come from the
// ranges the Bundesnetzagentur reserves for films, so a tap on
// «Telefonieren» never reaches a real person.
func demoSeller(c demoCar) (kind, phone string) {
	h := fnv.New32a()
	_, _ = h.Write([]byte(c.ID))
	n := int(h.Sum32() % 1000)

	kind = "dealer"
	if n%3 == 0 {
		kind = "private"
	}
	for city, prefix := range map[string]string{
		"Berlin":    "+493023125",
		"Hamburg":   "+494066969",
		"München":   "+498999998",
		"Köln":      "+492214710",
		"Frankfurt": "+496990009",
	} {
		if strings.Contains(c.City, city) {
			return kind, fmt.Sprintf("%s%03d", prefix, n)
		}
	}
	return kind, fmt.Sprintf("+4917139200%02d", n%100)
}

// seedEquipment equips the demo cars and gives them a seller, once: it
// does nothing as soon as any car has equipment.
func seedEquipment(ctx context.Context, pool *pgxpool.Pool, log *slog.Logger) error {
	var done bool
	if err := pool.QueryRow(ctx, "SELECT EXISTS(SELECT 1 FROM car_equipment)").Scan(&done); err != nil {
		return fmt.Errorf("check equipment: %w", err)
	}
	if done {
		return nil
	}
	ids := make([]string, SeedCount)
	for i := range ids {
		ids[i] = seedID(i)
	}

	var count int
	err := pgx.BeginFunc(ctx, pool, func(tx pgx.Tx) error {
		rows, err := tx.Query(ctx, `
			SELECT id, make, fuel, transmission, city, description
			FROM cars WHERE id = ANY($1)`, ids)
		if err != nil {
			return err
		}
		cars, err := pgx.CollectRows(rows, pgx.RowToStructByPos[demoCar])
		if err != nil {
			return err
		}
		var links [][]any
		for _, c := range cars {
			for _, id := range demoEquipment(c) {
				links = append(links, []any{c.ID, id})
			}
			kind, phone := demoSeller(c)
			if _, err := tx.Exec(ctx, `UPDATE cars SET seller_type = $2, seller_phone = $3
				WHERE id = $1 AND seller_phone = ''`, c.ID, kind, phone); err != nil {
				return err
			}
		}
		count = len(cars)
		_, err = tx.CopyFrom(ctx, pgx.Identifier{"car_equipment"},
			[]string{"car_id", "equipment_id"}, pgx.CopyFromRows(links))
		return err
	})
	if err != nil {
		return fmt.Errorf("seed equipment: %w", err)
	}
	log.Info("seeded demo equipment", "cars", count)
	return nil
}

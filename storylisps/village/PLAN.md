# Authored village plan

Alderbank is one suburb with 12 named districts. The streets in each district form a small local network. A connection from the last street in one district to the first in the next lets a player cross the whole suburb. Rose Bend in Primrose joins Wren Lane in Alderbank to close the loop. A street address identifies a building. Entries for places inside a building and places outside it carry separate access facts. Households have their own doors and public venues have designated stewards.

Some residents have a named workplace in the district plan. A worker can have a different role from the site steward. Anwar Hess works at Littlefield Store, where Noel Kim handles practical arrangements as steward.

The exact street names, households, ages, public sites, and named pets are in [the district plan](districts.py). The opening area on Wren Lane and Alder Close has [handwritten seed records](build.py) and [a second block](alderbank.py). [Expansion rules](expansion.py) assign addresses, attach place and object records, and reconcile the reverse links. [The attribute vocabulary](profiles.py) defines the contexts and the effects that can vary within them.

| District | Sites that can anchor stories |
| --- | --- |
| Alderbank | Meeting hall, garden shed, bakehouse, cycle shed, boat store, weighing house |
| Birchfield | Reading room, kite field, orchard press, shelter, grocer, tool loan |
| Coppermead | Café, pond watch hut, key cutter, washhouse, play shed, notice room |
| Dovecote | Parish hall, kiln, florist, pantry, frame shop, seed house |
| Eastgate | Parcel room, repair shed, dairy, bus shelter, needle room, box office |
| Fernwick | School annex, library, bothy, bike shed, print room, kiosk |
| Gorsewell | Pump house, lunch room, joinery, parcel shed, laundry, garden hut |
| Hazelcross | Bookbindery, clock room, paddock lodge, café, stage store, fitting shop |
| Kingfisher | Boat workshop, bird hide, fuel shed, tea stall, lifeguard shed, museum store |
| Maplefold | Menswear shop, woodshop, grocer, shelter, first aid room, gallery |
| Northmere | Greenhouse, sports hut, embroidery shop, food store, barbershop, locker |
| Primrose | Cake shop, board room, watchmaker, milk kiosk, weather hut, potting house |

Each district contributes four streets, six homes, six other buildings, 20 places, 12 residents, eight pets, and 88 objects. The full manifest therefore has 48 streets, 144 buildings, 240 places, 144 residents, 96 pets, and 1,056 objects. The plan gives ten districts five children, six working-age adults, and one elder each. Northmere and Primrose each have four children, six working-age adults, and two elders. Age bands are under 18, 18–64, and 65 or older. The resulting proportions are 40.3%, 50.0%, and 9.7%.

Each batch of about ten modules gets a playable Storylisps story. Start with common situations such as asking for directions at a junction, checking a notice, collecting an order, returning a borrowed object, or helping a neighbor get something home. Build the setting and the stakes in prose, as in Puddles and Pirates. Give the characters enough dialogue to ask, answer, disagree, or make an arrangement. Let more than one defensible approach change what happens. Track the resulting differences in the runtime and let the player ask questions that distinguish them. Save the executable stories and their transcripts. Use the findings to refine the fact definitions, reusable runtime, or later batches.

The [connection master plan](CONNECTIONS.md) assigns all 1,728 destinations a mix of returning witnesses, gifts, obligations, shared places and reports. [Browse the assignments by district](connection-plan.tsv).

The [playable village plan](worlds/PLAN.md) extends that work to one new story per fact, with scene premises for every district, shared-road handoffs, and milestones for the 1,728-story collection.

"A wet sheet and two turns outside Stone Arch Florist."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      florist (v.fact "stone-arch-florist")
      road (v.fact "pear-tree-row")
      spinney (v.fact "church-spinney")
      em (v.fact "em-daw")
      nell (v.fact "nell-reed")
      ivo (v.fact "ivo-daw"))

(assert (and (= (get florist.fields "access") "public")
             (= (florist.attribute "step") "high")
             (= (florist.attribute "lock") "shut")))
(assert (and (in nell.id (florist.targets "workers"))
             (in em.id (florist.targets "stewards"))))
(assert (and (in ivo.id (em.targets "child"))
             (< (get ivo.fields "age") (get nell.fields "age"))))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get ivo.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (in spinney.id (road.targets "joins"))
             (in road.id (florist.targets "street"))))

(setv entry-room road.id
      anchor-facts #("stone-arch-florist" "pear-tree-row" "church-spinney"
                     "em-daw" "nell-reed" "ivo-daw")
      tray "wet-turn-tray"
      sheet "wet-turn-sheet"
      petals "wet-turn-petals"
      bowl "wet-turn-bowl"
      mat "wet-turn-mat"
      table "wet-turn-table"
      water "wet-turn-water"
      cloth "wet-turn-cloth")

(defn sheet-place [w] (at-item w sheet))
(defn petals-place [w] (at-item w petals))
(defn water-place [w] (at-item w water))

(defn correction [w]
  (cond
    (in "hear-correction" w.story)
      "Ivo told Nell the paper was his picture, not a lining for the tray. Nell heard him and admitted her mistake."
    (in "rescue-sheet" w.story)
      "Ivo has said the wet paper is his. Nell has not yet heard the whole explanation."
    True
      "Ivo has not yet explained the paper to Nell."))

(defn tray-purpose [w]
  (cond
    (in "paper-end" w.story)
      "Nell has finished sorting her petals. Ivo now has the tray for his sheet."
    (in "flower-end" w.story)
      "Ivo has had the tray for his sheet. Nell now has it for her petals."
    (in "paper-on-tray" w.story)
      "Ivo is using the tray to spread his sheet. Nell's petals can have it afterward."
    (in "petals-on-tray-first" w.story)
      "Nell is sorting petals in the tray. Ivo's sheet can have it after the petals are cleared."
    (in "choose-paper" w.story)
      "Ivo is to use the tray first, then Nell. The choice itself has not moved either thing."
    (in "choose-flowers" w.story)
      "Nell is to use the tray first, then Ivo. The choice itself has not moved either thing."
    (in "promise" w.story)
      "You promised Ivo and Nell a turn each with the same tray. They have not chosen the order."
    True
      "Nell needs the tray to sort petals; Ivo wants it to spread his damp picture."))

(defn tray-condition [w]
  (cond
    (in "clear-petals" w.story)
      "The petals have been returned to the bowl and the tray has been wiped for Ivo."
    (in "petals-on-tray-first" w.story)
      "Wet petals are in the tray. Nell has not cleared them away."
    (in "petals-on-tray-last" w.story)
      "Nell's petals are in the tray after Ivo's turn."
    (in "wipe-tray" w.story)
      "You wiped the tray dry before the first turn."
    (in "tip-water" w.story)
      "You tipped the loose water out. The tray still needs a wipe."
    True
      "There is loose water in the tray."))

(setv story-type
 (connected-story
  "Ivo's Picture and Nell's Petals"
  road.id
  "A little water runs across Ivo's picture. Nell has just tipped it from her flower bowl into a shallow tray outside Stone Arch Florist, thinking the paper in the tray was a lining. Ivo reaches for the spreading blue mark. Em catches the bowl before it tips any farther. The shop door is shut; the three of them are on Pear Tree Row."
  "Save what you can of the picture, then keep a promise of a tray turn to both Ivo and Nell."
  {"flower-end" #("flowers-last" "The picture rests on the mat, and Nell's sorted petals are in the tray.")
   "paper-end" #("picture-last" "The petals are back in their bowl, and Ivo's picture is spread in the tray.")}
  #(
    (Beat "shop-window" "hear-window" nell.id
     "Nell glances at the wide window behind her. ‘I work here,’ she says. ‘The light outside is good for seeing the colors, and today I've brought this little tray out with me.’ The cream trim is bright beside the stone wall. She gives the shut wooden door a quick look, then turns her attention back to the things on the table."
     "Nell described working outside her shop." :pattern "ask ?thing about the window")

    (Beat "rescue-sheet" "rescue-sheet" ivo.id
     "Ivo lifts the wet sheet by two corners and lays it on the little mat beside the table. A blue line has spread into a soft patch, but the rest of his drawing can still be seen. ‘It's mine,’ he says, with a sharp breath. Nell stops reaching for the tray. Em sets the bowl down, careful not to splash the paper again."
     "Ivo moved his wet picture from the tray to the mat."
     :reveal #(#(sheet mat)) :pattern "notice the paper with ?thing")

    (Beat "hear-correction" "hear-correction" ivo.id
     "‘I put it there while I held the bowl for you,’ Ivo tells Nell. ‘It wasn't tray paper.’ Nell looks at the blue patch and puts a hand to her mouth. ‘I thought it was a lining. I was wrong. I'm sorry, Ivo.’ He points out a small boat still clear at one edge. ‘That part is all right,’ he says."
     "Ivo corrected Nell's mistake about the paper."
     :after #("rescue-sheet") :pattern "hear the correction from ?thing")

    (Beat "tip-water" "tip-water" tray
     "You lift one edge of the tray and tip the loose water onto the paving, away from the mat. It runs into a small patch between the stones. Nell keeps the bowl steady while you lower the tray onto the table again. A thin shine remains on its bottom. Ivo watches the water rather than touching his picture with wet fingers."
     "You tipped the loose water from the tray onto the paving."
     :after #("hear-correction") :reveal #(#(water road.id))
     :pattern "tip ?thing clear")

    (Beat "flower-need" "hear-flower-need" nell.id
     "Nell separates two petals at the top of the bowl with her fingertip. ‘I need the tray to sort these. The pale ones are hard to see when they're all together.’ She would like to finish while the light is good, but she looks at Ivo's picture before saying anything about being first. ‘I can wait a little,’ she says quietly."
     "Nell wants the tray to sort her petals."
     :after #("tip-water") :pattern "hear the flower plan from ?thing")

    (Beat "paper-need" "hear-paper-need" ivo.id
     "Ivo holds his hands above the mat, not quite touching the damp sheet. ‘The edges curl. I want the tray so I can spread it flat and see the boat properly.’ He looks at the bowl. ‘Nell can have it too. Just not with the petals on my picture.’ His voice is bright again when he finds another clear line in the drawing."
     "Ivo wants the tray to spread his picture."
     :after #("flower-need") :pattern "hear the paper plan from ?thing")

    (Beat "promise" "promise-turns" em.id
     "‘I'll help both of you get a turn,’ you promise. Em nods, then looks from Ivo to Nell. ‘One tray, two times. We can decide which comes first without pretending either job has already happened.’ Nell agrees to let you use her tray for both turns. Ivo asks that the tray be wiped before his paper goes back in it."
     "You promised to help both Ivo and Nell use the tray."
     :after #("paper-need") :pattern "promise both turns with ?thing")

    (Beat "wipe-tray" "wipe-tray" tray
     "You take the cloth from the table and wipe the shine from the tray, getting into its shallow corners. The cloth goes back on the table. Em runs a finger over the bottom and finds no loose water. ‘There,’ they say. Ivo and Nell both lean forward, then stop and look at each other. Neither has taken the first turn yet."
     "You wiped the tray before the first turn."
     :after #("promise") :pattern "wipe ?thing dry")

    (Beat "choose-paper" "choose-paper" ivo.id
     "‘Ivo first,’ you suggest. He smiles at Nell rather than reaching across her. She nods. ‘I can sort the flowers after you've spread your picture.’ The sheet remains on its mat and the petals remain in their bowl; the agreement has not moved them. Em holds the edge of the table steady for the next bit of work."
     "Ivo will use the tray before Nell."
     :after #("wipe-tray") :group "first-turn"
     :pattern "offer the first paper turn to ?thing")

    (Beat "paper-on-tray" "spread-picture" ivo.id
     "At Ivo's invitation, you lift the sheet by its dry corners and spread it in the tray. He eases one curled edge down with a fingertip. The blue patch is still there, but the little boat and a line of water beside it show clearly. ‘That can be a cloud,’ he says of the patch. Nell gives a small laugh, no longer worried."
     "You spread Ivo's sheet in the tray for his turn."
     :after #("choose-paper") :reveal #(#(sheet tray))
     :pattern "lay the sheet with ?thing")

    (Beat "paper-to-mat" "return-picture" ivo.id
     "Ivo has had time to see his picture flat. Together you lift the sheet back onto the mat, keeping its damp edge clear of the bowl. It is still damp, but the boat can be seen. ‘I don't need the tray any longer,’ he says. He stays beside the mat while Nell draws the bowl closer to the empty tray."
     "The sheet is back on the mat after Ivo's tray turn."
     :after #("paper-on-tray") :reveal #(#(sheet mat))
     :pattern "lift the sheet with ?thing")

    (Beat "petals-on-tray-last" "sort-last" nell.id
     "You tip the petals from the bowl into the tray for Nell. She spreads them with her fingers, pale ones to one side and darker ones to the other. Ivo points out a pale petal under a red one; she moves it to join the others. The petals stay in the tray, and his picture stays on its own mat."
     "Nell sorted her petals in the tray after Ivo's turn."
     :after #("paper-to-mat") :reveal #(#(petals tray))
     :pattern "sort the petals with ?thing")

    (Beat "flower-end" "finish-flowers" nell.id
     "Nell holds the tray still while Ivo leans in for a better look at the two colors. ‘You found the one I missed,’ she says. He points at his boat on the mat and asks whether the blue patch really looks like a cloud. ‘A very wet one,’ Nell says. Em laughs, and the petals remain spread in the tray."
     "Nell has the tray with her sorted petals; Ivo's picture is on the mat."
     :after #("petals-on-tray-last") :pattern "finish the flower turn with ?thing")

    (Beat "choose-flowers" "choose-flowers" nell.id
     "‘Nell first,’ you suggest. She looks surprised, then smiles at Ivo. ‘I'll be quick enough for the light, and I'll clear the tray for you afterward.’ Ivo agrees, provided the tray is wiped again before his picture goes in. The petals are still in their bowl, and his sheet is still on the mat. No one has moved either one yet."
     "Nell will use the tray before Ivo."
     :after #("wipe-tray") :group "first-turn"
     :pattern "offer the first flower turn to ?thing")

    (Beat "petals-on-tray-first" "spread-flowers" nell.id
     "You pour the petals into the tray for Nell. She draws the pale ones to one side and the darker ones to the other, turning a red petal to find a pale one beneath it. Ivo spots another at the edge. ‘That one's hiding,’ he says. Nell moves it with the rest. A little water shines beneath the flowers."
     "Nell sorted the petals in the tray for her turn."
     :after #("choose-flowers") :reveal #(#(petals tray))
     :pattern "spread the petals with ?thing")

    (Beat "clear-petals" "clear-flowers" nell.id
     "Nell tips the sorted petals carefully back into their bowl. You wipe the tray with the cloth, including the damp place under the flowers, and return the cloth to the table. Ivo checks the tray with one finger. ‘No water,’ he says. Nell moves the bowl aside, leaving the tray clear for the turn you promised him."
     "The petals are back in the bowl and the tray is wiped."
     :after #("petals-on-tray-first") :reveal #(#(petals bowl))
     :pattern "clear the petals with ?thing")

    (Beat "sheet-on-tray-last" "spread-last" ivo.id
     "You lift the sheet from the mat by its dry corners and set it in the clean tray. Ivo eases the curled edge down and studies his drawing. The boat is clear, although the blue patch has spread above it. ‘That can be a cloud,’ he says. Nell bends close enough to see and agrees that a cloud belongs over the water."
     "Ivo's sheet is spread in the tray after Nell's turn."
     :after #("clear-petals") :reveal #(#(sheet tray))
     :pattern "set the sheet with ?thing")

    (Beat "paper-end" "finish-paper" ivo.id
     "Ivo leaves the sheet spread in the tray and points to the boat's little blue sail. ‘I thought that line had gone,’ he says. Em can see it too. Nell holds the bowl of sorted petals steady on the table and asks Ivo about the cloud. He considers it. ‘It can stay,’ he says, and puts one finger beside the patch."
     "Ivo has the tray with his picture; Nell's petals are in the bowl."
     :after #("sheet-on-tray-last") :pattern "finish the paper turn with ?thing")

    (Beat "ask-time" "hear-time" em.id
     "Em rubs a damp thumb against their sleeve. ‘Ivo wants to see his drawing flat, not wait forever for it. Nell wants to see the colors while the light is good.’ They look up at the soft sky and smile. ‘A turn doesn't have to be long to be useful. It does have to happen, though.’"
     "Em explained why both turns matter."
     :after #("promise") :pattern "ask ?thing about the time")

    (Beat "ask-picture" "hear-picture" ivo.id
     "‘It's a boat,’ Ivo says. He holds a finger in the air and draws its shape without touching the paper. ‘I made the sail blue because I liked the color, not because I saw one like that.’ Em remembers him choosing the pencil. Ivo grins at them. ‘You wanted green.’ Em says green can have a turn another day."
     "Ivo described the boat in his picture."
     :after #("hear-correction") :pattern "ask ?thing about the boat")

    (Beat "ask-colors" "hear-colors" nell.id
     "Nell holds out two fingers, a little space between them. ‘Some of the pale petals are nearly the same color as the light on the tray,’ she says. ‘I like them together, but first I need to see which is which.’ She turns her hand over. ‘Ivo has sharper eyes than I do for the little ones, it seems.’"
     "Nell explained what she wants to see in the petals."
     :after #("flower-need") :pattern "ask ?thing about the colors")

    (Beat "ask-witness" "hear-witness" em.id
     "‘I saw the bowl start to tip, and I caught it,’ Em says. ‘I didn't see Ivo put the picture in the tray before that.’ They glance at him. ‘I'm glad you told us what happened.’ Ivo gives a short nod. Nell says she had looked at the bowl, not the paper beneath it, when she tipped the water."
     "Em distinguished what they saw from what Ivo told them."
     :after #("hear-correction") :pattern "ask ?thing what they saw")
   )
  :rooms [road.id spinney.id florist.id]
  :closed [florist.id]
  :cast {em.id road.id nell.id road.id ivo.id road.id}
  :props {tray table sheet tray petals bowl bowl table mat road.id
          table road.id water tray cloth table}
  :local {
    tray (Entity "feature" "the shallow tray" #("tray")
          "A shallow tray with a flat bottom and low edges.")
    sheet (Entity "feature" "the picture sheet" #("sheet" "picture")
           "A sheet of paper with a little blue boat and a blue patch.")
    petals (Entity "feature" "the flower petals" #("petals")
            "Pale and darker petals from Nell's flowers.")
    bowl (Entity "feature" "the flower bowl" #("bowl")
          "A small bowl on the outside table.")
    mat (Entity "feature" "the paper mat" #("mat")
         "A small mat beside the table, with room for the sheet.")
    table (Entity "feature" "the outside table" #("table")
           "A small table on the public street outside the florist.")
    water (Entity "feature" "the loose water" #("water")
           "A little water from the flower bowl.")
    cloth (Entity "feature" "the wiping cloth" #("cloth")
           "A cloth for wiping the tray.")}
  :fixtures [tray sheet petals bowl mat table water cloth]
  :open-holders {tray "in" bowl "in" mat "on" table "on"}
  :aliases {em.id #("em") nell.id #("nell") ivo.id #("ivo")}
  :answers {"where is the sheet" sheet-place
            "where are the petals" petals-place
            "where is the water" water-place
            "what did ivo correct" correction
            "whose turn is it" tray-purpose
            "is the tray dry" tray-condition}
  :village v))

(setv checks #("where is the sheet" "where are the petals"
               "where is the water" "whose turn is it"
               "is the tray dry" "what did ivo correct"))

(setv common
  (+ #("ask nell about the window")
     checks
     #("notice the paper with ivo")
     checks
     #("hear the correction from ivo" "tip tray clear")
     checks
     #("hear the flower plan from nell" "hear the paper plan from ivo"
       "promise both turns with em" "wipe tray dry")
     checks))

(setv paper-route
  (+ #("offer the first paper turn to ivo")
     checks
     #("lay the sheet with ivo")
     checks
     #("lift the sheet with ivo")
     checks
     #("sort the petals with nell")
     checks
     #("finish the flower turn with nell")))

(setv flower-route
  (+ #("offer the first flower turn to nell")
     checks
     #("spread the petals with nell")
     checks
     #("clear the petals with nell")
     checks
     #("set the sheet with ivo")
     checks
     #("finish the paper turn with ivo")))

(setv walkthroughs
  {"flower-end" (+ common paper-route)
   "paper-end" (+ common flower-route)})

(setv optional-walkthroughs
  {"flower-end"
   (+ common
      #("ask em about the time" "ask ivo about the boat"
        "ask nell about the colors" "ask em what they saw"
        "go to church spinney" "go to pear tree row")
      paper-route)
   "paper-end"
   (+ common
      #("ask ivo about the boat" "ask em what they saw"
        "ask nell about the colors" "ask em about the time"
        "go to church spinney" "go to pear tree row")
      flower-route)})

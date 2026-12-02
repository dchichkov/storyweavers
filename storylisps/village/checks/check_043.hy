"The Courier's Window, a Coppermead episode about an honest handoff."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ren (village.fact "ren-tan")
      ula (village.fact "ula-dunn")
      home (village.one ren.id "home")
      bakery (village.one ula.id "home")
      way (village.one home.id "street")
      green (village.one bakery.id "street")
      home-mat (village.fact "coppermead-29-copper-way-doormat")
      other-mat (village.fact "coppermead-31-bell-green-doormat")
      strap (village.fact "ren-tan-parcel-strap")
      pencil (village.fact "ren-tan-pencil")
      gloves (village.fact "ren-tan-gloves")
      hat (village.fact "ren-tan-rain-hat")
      moss (village.fact "coppermead-moss")
      basket (village.fact "coppermead-moss-hay-basket")
      card (village.fact "ula-dunn-dough-card")
      satchel (village.fact "ula-dunn-satchel")
      shelf "ula-hay-shelf"
      inside-hook "ula-inside-hook"
      awning "courier-window"
      note "handoff-slip"
      board "dough-board"
      sample "wrapped-sample")

(assert (in green.id (way.targets "joins")))
(assert (in ula.id (ren.targets "neighbor")))
(assert (= "rabbit" (get moss.fields "species")))
(assert (= (moss.one "home") bakery.id))
(assert (= (basket.one "used-with") moss.id))
(for [[thing owner room slot]
      [[home-mat home home "floor"] [other-mat bakery bakery "floor"]
       [strap ren home "hook"] [pencil ren home "desk"] [gloves ren home "hook"] [hat ren home "hook"]
       [basket ula bakery "shelf"] [card ula bakery "hook"] [satchel ula bakery "hook"]]]
  (assert (= (thing.one "owner") owner.id))
  (assert (= (village.initial-placement thing.id) #(room.id slot))))
(assert (and (satchel.allowed? "lend" ula.id) (basket.allowed? "shift" ula.id)))

(defn pickup-answer [world]
  (cond
    (and (in "book-morning" world.story) (= (.get world.positions note) "pack"))
      "Ula kept the dough. Ren is taking a written pickup time for tomorrow."
    (= (.get world.positions sample) awning)
      "The baked sample is at the courier window today. The dough is still with Ula."
    True "Nothing has been sent or booked yet."))

(defn satchel-answer [world]
  (if (= (.get world.positions satchel.id) inside-hook)
    (+ "Ula's satchel is on the inside hook at " bakery.name ".")
    (at-item world satchel.id)))

(setv CouriersWindow
  (connected-story
    "The Courier's Window" home.id
    (+ "You are Ren Tan. The rain makes a thin strip across " home.name
       ". Ula said there would be something from her baking to take to Bell Green's evening table. "
       "She didn't say how much. The last time you arrived with a wide empty box, she handed you a bun in an envelope.")
    "Find out what Ula can send. Carry an honest sample or arrange a pickup after the dough is ready."
    {"book-morning" #("tomorrow-on-paper" "You leave with a pickup time that fits the dough, and enough room in your hands for your own strap.")
     "post-sample" #("a-sample-at-the-window" "The first person at the evening table will find one covered taste and a clear word about what it is.")}
    #((Beat "gathered" "pack-courier-kit" home-mat.id
        (+ "You stand on the " (home-mat.attribute "base" "spring-afternoon")
           " mat to wind the parcel strap without letting its buckle knock. The pencil comes off the desk. "
           "You tuck it through the strap and take the gloves and rain hat. Your fingers will be free for Ula's door.")
        "Ren gathered his own courier gear from its usual places."
        :reveal #(#(strap.id "pack") #(pencil.id "pack") #(gloves.id "pack") #(hat.id "pack"))
        :pattern "pack the courier kit at ?thing")
      (Beat "checked-door" "knock-from-mat" other-mat.id
        "You plant both feet at the door and knock instead of putting the buckle against the glass. Moss moves at the sound. Ula puts one finger into the dough and leaves the dent where you can see it."
        "Ula showed Ren the dough and Moss was given space to settle."
        :after #("gathered") :pattern "knock from ?thing")
      (Beat "read-dough" "read-dough" card.id
        "Ula tips the dough card so you can see the blunt edge. “I need this for dividing the dough once it lifts,” she says. “That dent should fill in. It hasn't. I've got one roll I baked earlier that tastes the way I want, but the rest won't be ready for your round.”"
        "The dough card was still needed. Ula had only a single baked roll to sample."
        :after #("checked-door") :pattern "ask about ?thing")
      (Beat "cleared-hay" "give-basket-room" basket.id
        "One strand of hay has caught on the basket handle. You point to the clear inner shelf and Ula lifts the basket onto it herself. Moss tucks its feet under in the space the basket left. “There,” she says. “We can set down paper without him pulling at the edge.”"
        "Ula moved her basket out of the small work area and Moss settled."
        :after #("read-dough") :reveal #(#(basket.id shelf)) :pattern "make room by ?thing")
      (Beat "heard-choice" "discuss-handoff" ula.id
        "“People might read one roll as one roll each,” you say. Ula shakes a little flour off the card. “Then tell them one is all there is. Or don't take anything at all. Write down when you'll come back and I'll promise it here, with no one waiting at the window tonight.”"
        "Ula offered a labeled baked sample now or a written pickup time for the full baking tomorrow."
        :after #("cleared-hay") :carry #(pencil.id) :reveal #(#(note "pack")) :pattern "settle the handoff with ?thing")
      (Beat "book-morning" "book-pickup" ula.id
        "You turn the blank slip over and write tomorrow after breakfast. Ula reads it back to you, slower than you wrote it, and puts her dough card by the pan. You leave her satchel on the hook."
        "Ula confirmed a later pickup and left her dough and satchel at home."
        :after #("heard-choice") :carry #(note) :group "handoff"
        :reveal #(#(card.id board)) :pattern "book tomorrow with ?thing")
      (Beat "pack-one" "wrap-one" ula.id
        "You ask for the one roll. Ula wraps it while you write 'One for tasting. Full baking tomorrow.' She lends you her satchel and waits while you fit the parcel strap about it. She puts the dough card beside the pan so it stays within reach."
        "Ula lent her satchel for the wrapped baked sample and retained the dough and card."
        :after #("heard-choice") :carry #(strap.id gloves.id hat.id note) :group "handoff"
        :reveal #(#(sample satchel.id) #(satchel.id "pack") #(note satchel.id) #(card.id board))
        :pattern "wrap just one with ?thing")
      (Beat "post-sample" "leave-sample" awning
        "At the covered window you put the wrapped roll down first, then lay the note on top where somebody opening the parcel will see it. You unfasten your own strap and shoulder Ula's empty satchel. You can give it back on the way home."
        "One clearly labeled sample reached the courier window. Ren kept custody of the borrowed satchel."
        :after #("pack-one") :carry #(satchel.id strap.id) :reveal #(#(sample awning) #(note awning))
        :pattern "set the sample at ?thing"))
    :rooms [home.id way.id green.id bakery.id]
    :cast {ula.id bakery.id}
    :props {home-mat.id None other-mat.id None strap.id None pencil.id None gloves.id None hat.id None
            moss.id bakery.id basket.id None card.id None satchel.id inside-hook shelf bakery.id
            inside-hook bakery.id
            board bakery.id awning green.id sample None note None}
    :local {shelf (Entity "feature" "the inner shelf" #() "The hay basket can rest here without crowding the door.")
            inside-hook (Entity "feature" "the inside hook" #() "Ula keeps her satchel out of reach behind the screen.")
            board (Entity "feature" "the board beside the dough pan" #() "Ula can keep her dough card within reach here.")
            awning (Entity "feature" "the courier window" #("window") "A covered wooden ledge goes with the evening table.")
            sample (Entity "feature" "the baked sample" #("sample") "One roll wrapped for tasting.")
            note (Entity "item" "the handoff slip" #("slip" "note") "A scrap of paper big enough for a pickup time or a label.")}
    :details {home.id "You can wind a strap at the edge of the mat without standing in the drip."
              bakery.id "Ula works close to the door so you can talk without interrupting her work."
              green.id "The covered ledge at the evening table stays dry as long as the rain comes straight down."}
    :fixtures [home-mat.id other-mat.id basket.id card.id]
    :open-holders {shelf "on" board "on" awning "on"}
    :answers {"what went out today" pickup-answer
              "where is the dough card" (fn [world] (at-item world card.id))
              "where is ula's satchel" satchel-answer
              "where is the basket" (fn [world] (at-item world basket.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check CouriersWindow
    {"book-morning" [["What went out today?" "pickup time for tomorrow"]
                     ["Where is Ula's satchel?" "31 Bell Green"]
                     ["Where is the dough card?" "dough pan"]
                     ["Where is the basket?" "on the inner shelf"]]
     "post-sample" [["What went out today?" "sample is at the courier window today"]
                    ["Where is Ula's satchel?" "You're carrying"]
                    ["Where is the dough card?" "dough pan"]
                    ["Where is the basket?" "on the inner shelf"]]}))

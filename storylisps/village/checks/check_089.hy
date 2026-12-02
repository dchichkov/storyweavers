"The Sound of the Pump. Ott tries two ways to explain what the neighbors heard."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      eva (village.fact "eva-piper")
      ott (village.fact "ott-piper")
      jemal-home (village.fact "gorsewell-29-gorse-way")
      jemal (village.fact "jemal-kade")
      enid-home (village.fact "gorsewell-31-well-steps")
      enid (village.fact "enid-pike")
      pump (village.fact "gorse-pump-house")
      tap (village.fact "gorse-pump-house-tap-stand")
      cup (village.fact "gorse-pump-house-tap-stand-rinse-cup")
      bench (village.fact "gorse-pump-house-filter-bench")
      lou (village.one pump.id "stewards")
      dev (village.one pump.id "workers")
      home (village.one ott.id "home")
      white (village.one home.id "street")
      gorse (village.one jemal-home.id "street")
      steps (village.one enid-home.id "street")
      period "spring-noon"
      blocks "jemals-sound-blocks"
      felt "enids-felt-square"
      edge "gorse-way-low-wall"
      enid-table "enids-small-table")

(assert (= (ott.one "parent") eva.id))
(assert (= (jemal.one "home") jemal-home.id))
(assert (= (enid.one "home") enid-home.id))
(assert (= (dev.one "works-at") pump.id))
(assert (pump.allowed? "manage" lou.id))
(assert (= (village.initial-placement cup.id) #(tap.id "shelf")))
(assert (cup.allowed? "shift" lou.id))
(assert (not (cup.allowed? "take" ott.id)))
(for [room [tap bench]]
  (assert (= (room.one "building") pump.id))
  (assert (= (get room.fields "access") "staff")))
(for [[street next-street] [[white gorse] [gorse steps]]]
  (assert (in next-street.id (street.targets "joins"))))

(defn sound-answer [world]
  (if (in "hear-dev-separate-the-sounds" world.story)
    "Dev heard the low hum while the pump was running and a short clunk after it stopped."
    "You haven't asked Dev to sort out the two sounds yet."))

(defn demonstration-answer [world]
  (cond
    (and (in "make-the-outside-demonstration" world.story)
         (= (.get world.positions blocks) edge)
         (= (.get world.positions eva.id) gorse.id))
      "Ott demonstrated the pause on Gorse Way and Eva followed his count."
    (and (in "make-the-felt-demonstration" world.story)
         (= (.get world.positions blocks) felt)
         (= (.get world.positions felt) enid-table))
      "Enid showed how the block settles quietly on a felt square."
    True "No demonstration yet. You have two ways to try it."))

(setv SoundOfThePump
  (connected-story
    "The Sound of the Pump" home.id
    "You're Ott Piper. On the way home you heard the pump and something after it. You told Mum it sounded like somebody shutting a very little door. She heard an engine and then its echo. The two of you tried making the sounds beside the front step. Hers didn't sound anything like yours. Now you want to ask the people who were already out when it happened."
    "Find out where the two sounds came from and help one person show their order."
    {"make-the-outside-demonstration" #("the-pause-you-can-hear" "Mum leaves her eyes shut until you tap. When she opens them, she asks if she can try the long part again. She heard what you wanted her to leave out.")
     "make-the-felt-demonstration" #("a-clunk-without-a-clunk" "Enid lets the block go, then keeps her hand in the air a little longer. You can see where the noise would have come. She waits so you can take the next turn.")}
    #((Beat "ask-eva-to-try-it" "hear-the-first-version" eva.id
        "Mum makes a low sound with her lips and stops just long enough to breathe. You make a little bump against the step with the heel of your hand. “I heard the low bit first,” she says. “Ask Jemal. He was bringing something in when it happened.” She sets off with you so you won't have to remember her sound by yourself."
        "Eva described a low sound and went with Ott to hear the neighbors."
        :reveal #(#(eva.id jemal-home.id)) :pattern "ask ?thing to make the first noise")
      (Beat "hear-jemals-knock" "compare-two-offcuts" jemal.id
        "On Gorse Way, Jemal rubs one flat offcut along another. Then he lifts the short one a little and lets it click down. “I heard that from the door,” he says. “Enid was out for the whole thing.” He wraps the offcuts together and lets you borrow them so they won't clack as you walk."
        "Jemal described the short noise and lent his two offcuts for comparing it."
        :after #("ask-eva-to-try-it") :reveal #(#(blocks "pack") #(eva.id enid-home.id))
        :pattern "ask ?thing for a knock you can carry")
      (Beat "hear-enids-pause" "try-a-move-without-noise" enid.id
        "Enid had heard the whole thing from her step. She holds a finger up for each sound, putting the first down before the second comes up. “There was a piece of quiet that goes between,” she says. When you click the offcuts she slips a bit of felt between them. “It'll settle the same way if your ears need a rest.”"
        "Enid offered a felt square and emphasized a pause between the two sounds."
        :after #("hear-jemals-knock") :carry #(blocks)
        :reveal #(#(felt "pack") #(eva.id gorse.id)) :pattern "ask ?thing what fits between the sounds")
      (Beat "wait-for-the-inside-check" "ask-lou-to-check-inside" lou.id
        (+ "Lou asks you to stay on Gorse Way while they finish their check inside. "
           "From the door you see them speak to Dev at the Filter Bench. They rinse the cup at the Tap Stand. "
           "Lou leaves the " (cup.attribute "base" period) " cup on its own shelf and comes out with Dev. “Here we can tell you without you having to come in.”")
        "Lou kept the tap and filter rooms to workers, and returned the rinse cup to the tap stand."
        :after #("hear-enids-pause") :reveal #(#(cup.id tap.id))
        :pattern "ask ?thing about the places inside")
      (Beat "hear-dev-separate-the-sounds" "ask-for-the-order" dev.id
        "Dev hums low. Then he stops and waits a beat, holding his other hand up. “That was the pump while it was going. The little clunk came when it had stopped. I heard it from the filter bench.” You make your door noise. “That's the short one,” he says. “It didn't last as long as the hum.”"
        "Dev distinguished the running hum, the pause and the later clunk."
        :after #("wait-for-the-inside-check") :pattern "ask ?thing to separate the two sounds")
      (Beat "make-the-outside-demonstration" "show-it-with-a-sound" edge
        "You lay the offcuts beside the low wall and ask Mum to make her part with her eyes closed. You leave your hand above the blocks while she hums. Only after she stops do you lower the short piece far enough to hear it. Dev waits until you tell him when the pause was. You leave the blocks together on the wall for a second turn."
        "Ott led a short listening demonstration with Eva, using Jemal's blocks."
        :after #("hear-dev-separate-the-sounds") :group "demonstration-kind" :carry #(blocks)
        :reveal #(#(blocks edge)) :pattern "show the noise and pause at ?thing")
      (Beat "arrange-enids-turn" "save-the-quiet-version" eva.id
        "You tell Mum you want to try it Enid's way, with no loud bit to wait for. “Go round with me, then,” she says. “You can see what she does with her hands.” You wrap the two blocks in the felt, and she walks to number 31 with you."
        "Eva and Ott took the offcuts and felt back to Enid for a quiet demonstration."
        :after #("hear-dev-separate-the-sounds") :group "demonstration-kind" :carry #(blocks felt)
        :reveal #(#(eva.id enid-home.id)) :pattern "ask ?thing to try the quiet version")
      (Beat "make-the-felt-demonstration" "show-it-with-a-gesture" enid.id
        "Enid points to the table where she has room for the felt. She slides the long block slowly, lifts both hands for the quiet, then settles the short block onto the square. You see it touch without hearing anything. “That's what I meant at the door,” she says. “I was waiting for the next part.”"
        "Enid explained the sequence with a felt-damped block, leaving the two pieces and felt on her table."
        :after #("arrange-enids-turn") :carry #(blocks felt)
        :reveal #(#(felt enid-table) #(blocks felt)) :pattern "watch the felt demonstration with ?thing"))
    :rooms [home.id white.id gorse.id jemal-home.id steps.id enid-home.id pump.id tap.id bench.id]
    :cast {eva.id home.id jemal.id jemal-home.id enid.id enid-home.id lou.id gorse.id dev.id gorse.id}
    :props {cup.id None edge gorse.id enid-table enid-home.id blocks jemal-home.id felt enid-home.id}
    :local {edge (Entity "feature" "the low Gorse Way wall" #("wall") "A flat bit of stone away from the pump-house step.")
            enid-table (Entity "feature" "Enid's table" #("table") "There is space to slide a small block of wood.")
            blocks (Entity "item" "Jemal's two wood offcuts" #("offcuts" "blocks") "A long piece and a small square can make two different motions.")
            felt (Entity "item" "the felt square" #("felt") "It quiets the contact when a block comes down on it.")}
    :details {enid-home.id "At 31 Well Steps, Enid's small table is visible from the open doorway."
              gorse.id "Lou and Dev are near the public pavement outside the pump house."
              jemal-home.id "At 29 Gorse Way Jemal is close enough to his door to fetch things off his table."}
    :aliases {eva.id #("mum" "eva") jemal.id #("jemal") enid.id #("enid") lou.id #("lou") dev.id #("dev")}
    :fixtures [cup.id blocks felt]
    :closed [pump.id tap.id bench.id]
    :open-holders {edge "on" enid-table "on" felt "on"}
    :answers {"which noise came first" sound-answer
              "who demonstrated the sound" demonstration-answer
              "where is the rinse cup" (fn [world] (at-item world cup.id))
              "where are the blocks" (fn [world] (at-item world blocks True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SoundOfThePump
    {"make-the-outside-demonstration" [["Which noise came first?" "the low hum"]
                                      ["Who demonstrated the sound?" "Ott demonstrated the pause"]
                                      ["Where is the rinse cup?" "at Tap Stand"]
                                      ["Where are the blocks?" "on the low Gorse Way wall"]]
     "make-the-felt-demonstration" [["Which noise came first?" "a short clunk after it stopped"]
                                   ["Who demonstrated the sound?" "Enid showed"]
                                   ["Where is the rinse cup?" "at Tap Stand"]
                                   ["Where are the blocks?" "on the felt square"]]}))

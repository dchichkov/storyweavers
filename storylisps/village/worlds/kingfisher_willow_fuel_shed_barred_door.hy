"A small paper boat and a place beneath the eaves."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      barred (v.fact "willow-fuel-shed-barred-door")
      street (v.fact "willow-run")
      shed (v.fact "willow-fuel-shed")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      road (v.fact "leat-road"))

(assert (= (get barred.fields "access") "staff"))
(assert (= (barred.one "building") shed.id))
(assert (and (in liv.id (shed.targets "stewards"))
             (shed.allowed? "manage" liv.id)))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("willow-fuel-shed-barred-door" "willow-run"
                     "willow-fuel-shed" "liv-aster" "mo-aster" "leat-road")
      space "boat-rain-shelter-space"
      rail "boat-rain-rail"
      sill "boat-rain-sill"
      screen-place "boat-rain-screen-place"
      strip "boat-rain-outer-strip"
      crate "boat-rain-crate"
      tray "boat-rain-tray"
      boat "boat-rain-paper-boat"
      cloth "boat-rain-wet-cloth"
      line "boat-rain-chalk-line")

(defn boat-place [w] (at-item w boat))
(defn crate-place [w] (at-item w crate))
(defn cloth-place [w] (at-item w cloth))

(defn liv-plan [w]
  (cond
    (in "choose-screen" w.story)
      "Liv agreed to the screen plan. The boat is to go on the sill before the crate moves."
    (in "choose-hand" w.story)
      "Liv agreed to the hand plan. Mo is to hold the boat before the crate moves."
    (in "compare-plans" w.story)
      "Liv has offered two plans, but no one has chosen one yet."
    (in "tell-drops" w.story)
      "Liv has changed her mind about leaving the crate where it was. She wants to find room without wetting the boat."
    (in "test-edge" w.story)
      "Liv still needs to hear what you found at the outer edge."
    True
      "Liv wants to leave the crate beneath the eaves and keep the boat on its tray."))

(defn edge-state [w]
  (cond
    (in "tell-drops" w.story)
      "You found that rain reached the outer edge beneath the eaves, and Liv heard about it."
    (in "test-edge" w.story)
      "Your hand felt rain at the outer edge beneath the eaves. Liv has not heard your finding yet."
    True
      "No one has tested how far the rain reaches beneath the eaves."))

(defn waiting-state [w]
  (cond
    (in "try-screen" w.story)
      "Liv and Mo are together in the sheltered space beneath the eaves."
    (in "try-clear" w.story)
      "Liv and Mo are together in the cleared space beneath the eaves."
    (in "mark-line" w.story)
      "Liv has marked the dry line, but she and Mo have not yet tried a space together."
    True
      "Liv and Mo have not yet made room to wait together beneath the eaves."))

(setv story-type
  (connected-story
    "Mo's Boat Under the Eaves"
    street.id
    "A wet cloth slips across a tray, and a little paper boat begins to lean. Liv catches the tray before it tips. Rain has started on Willow Run, and Mo presses close to her beneath the low eaves of the Willow Fuel Shed. A crate fills most of the sheltered space. The shed door is shut; the three of you are outside."
    "Help Liv and Mo make room to wait outside while protecting Mo's paper boat."
    {"screen-end" #("boat-on-sill"
                    "The boat rests on the sill. The turned crate shelters the space where Liv and Mo wait.")
     "hand-end" #("boat-with-mo"
                  "Mo holds the boat. The crate stands aside while Liv and Mo wait in the cleared space.")}

    #((Beat "lift-cloth" "lift-wet-cloth" liv.id
       "Liv steadies the tray while you lift the wet cloth from the crate. A drop runs off the cloth and lands on your boot. You spread the cloth over a small rail outside, away from the paper boat. Mo lets out a breath. ‘I thought the boat was going to fall,’ they say. Liv keeps one hand beside the tray until it is still."
       "You moved the wet cloth from the crate to the rail."
       :reveal #(#(cloth rail))
       :pattern "lift the wet cloth with ?thing")

      (Beat "show-space" "show-shelter-space" mo.id
       "Mo points at the narrow space between the crate and the wall. ‘I can get in, but Liv can't come too.’ They put two fingers together to show how little room there is, then spread them wide. ‘I want us both to wait there. And I want my boat to stay a boat.’ Liv gives the crate a doubtful look."
       "Mo wants room for both of them and wants to protect the boat."
       :after #("lift-cloth")
       :pattern "show the shelter to ?thing")

      (Beat "test-edge" "test-outer-edge" space
       "You hold your hand at the outer edge of the space, just beneath the eaves. At first it feels dry. Then a slant of rain taps your fingers. You move your hand nearer the wall and feel no drops. The outer part of the crate is in the place where your fingers got wet. Liv is watching Mo, not your hand."
       "You found rain reaching the outer edge beneath the eaves."
       :after #("show-space")
       :pattern "test the outer edge of ?thing")

      (Beat "tell-drops" "tell-about-drops" liv.id
       "You show Liv the drops on your fingers and point to the outer edge. She puts out her own hand and feels the rain. ‘I was wrong. I thought the whole crate was under cover.’ She looks from the crate to Mo. ‘We'll move it, then. But let's find a place for that boat first; I don't want the tray to tilt again.’"
       "Liv changed her mind after feeling the rain."
       :after #("test-edge")
       :pattern "tell ?thing about the drops")

      (Beat "ask-boat" "ask-boat-making" mo.id
       "Mo shows you the pointed ends of the paper boat without touching them. ‘I folded them small so it would go straight,’ they say. One side has a thin crease where the paper has already been folded twice. Mo doesn't want it pressed flat or set on the wet cloth. They hold their hands open to show how gently they would carry it."
       "Mo explained the fine folds in their boat."
       :after #("tell-drops")
       :pattern "ask ?thing how the boat was made")

      (Beat "mark-line" "mark-dry-line" liv.id
       "Liv finds a bit of chalk in her pocket. At your suggestion, she draws a short line on the outside paving, nearer the wall than the place where the rain touched your hand. ‘We'll use this as a guide,’ she says. Mo follows the line with a boot but stops short of rubbing it out. The crate and boat haven't moved."
       "Liv marked a dry line outside."
       :after #("tell-drops")
       :reveal #(#(line space))
       :pattern "mark the dry line with ?thing")

      (Beat "compare-plans" "compare-shelter-plans" liv.id
       "Liv points first to the dry outside sill, then to Mo's open hands. ‘The boat could rest on the sill while we turn the crate into a screen. Or Mo could hold it while we slide the crate aside.’ Mo studies both places. ‘The sill lets me use both hands,’ they say. ‘But I like holding my boat too.’ Nothing moves while you decide."
       "Liv and Mo considered a screen and a cleared space."
       :after #("ask-boat" "mark-line")
       :pattern "compare the shelter plans with ?thing")

      (Beat "choose-screen" "choose-screen-plan" liv.id
       "You choose the screen plan with Liv and Mo. Liv points to the sill and then to the place at the end of the chalk line. ‘Boat first, crate second,’ she says. Mo agrees to watch the pointed ends while you lift the boat. The boat is still on its tray, and the crate is still where it was."
       "The screen plan was chosen; nothing has moved yet."
       :after #("compare-plans")
       :group "boat-rain-choice"
       :pattern "choose the screen with ?thing")

      (Beat "sill-boat" "settle-boat-on-sill" mo.id
       "You slide your fingers under the middle of the boat and lift it from the tray. Mo watches the two pointed ends. The outside sill has a dry, flat patch, and you settle the boat there without pressing its sides. ‘It still has its point,’ Mo says, bending to see. The boat is in sight, with the crate still beneath the eaves."
       "You moved the boat from the tray to the outside sill."
       :after #("choose-screen")
       :reveal #(#(boat sill))
       :pattern "settle the boat on the sill with ?thing")

      (Beat "turn-crate" "turn-crate-screen" crate
       "Liv holds the empty tray while you turn the crate onto its side at the end of the chalk line. She sets the tray back on the crate. Its broad side now faces the rain, leaving a little more room by the wall. Mo watches the boat on the sill instead of reaching across the moving crate. A drop taps the wood."
       "You turned the crate into a screen beside the chalk line."
       :after #("sill-boat")
       :reveal #(#(crate screen-place))
       :pattern "turn ?thing into a screen")

      (Beat "try-screen" "try-screened-space" liv.id
       "Liv steps into the space behind the crate and offers Mo her hand. Mo joins her, then holds out both arms a little. ‘Room for two,’ they say. The crate takes a few drops on its outer side; the boat stays on the outside sill. Liv can see it from where she stands. You have room beside them without leaning on the screen."
       "Liv and Mo tried the space behind the crate."
       :after #("turn-crate")
       :reveal #(#(liv.id space) #(mo.id space))
       :pattern "try the screened space with ?thing")

      (Beat "screen-end" "finish-screen-plan" mo.id
       "Mo cups their hands as if holding the boat, then opens them again. ‘It can wait there. I can see it.’ Liv smiles at the paper point above the sill and shifts her boot away from Mo's. Rain taps against the crate. The two of them remain beneath the eaves, with the boat resting where Mo can watch it."
       "The boat remains on the sill while Liv and Mo wait behind the screen."
       :after #("try-screen")
       :pattern "finish the screen with ?thing")

      (Beat "choose-hand" "choose-hand-plan" liv.id
       "You choose the hand plan with Liv and Mo. Mo raises both hands, ready to hold the boat, but waits for you to lift it. Liv points to a clear strip outside the shelter where the crate can stand. ‘We'll move it after Mo has the boat,’ she says. For now the boat remains on the tray and the crate hasn't shifted."
       "The hand plan was chosen; nothing has moved yet."
       :after #("compare-plans")
       :group "boat-rain-choice"
       :pattern "choose the hand with ?thing")

      (Beat "hand-boat" "hand-paper-boat" mo.id
       "You lift the boat by its middle and place it carefully in Mo's open hands. They curl their fingers beneath it, leaving the folded sides free. ‘I'll hold it like this,’ they say. Liv checks that Mo has a firm hold before she reaches for the crate. The tray is empty now, and the little boat is with Mo."
       "You transferred the boat from the tray to Mo."
       :after #("choose-hand")
       :reveal #(#(boat mo.id))
       :pattern "hand the boat to ?thing")

      (Beat "slide-crate" "slide-crate-aside" crate
       "Liv steadies the empty tray while you slide the crate onto the clear outer strip. The wood makes a low scrape on the paving. She puts the tray back on top, and you both step away. The space beside the wall is open now. Mo holds the paper boat close, taking care not to press its pointed ends against their coat."
       "You slid the crate onto the outer strip."
       :after #("hand-boat")
       :reveal #(#(crate strip))
       :pattern "slide ?thing aside")

      (Beat "try-clear" "try-cleared-space" liv.id
       "Liv steps into the cleared space and makes room for Mo beside her. Mo follows, still holding the boat, and turns so its paper points have room. ‘I can hold it and stand here too,’ they say. Liv looks down at their hands, then out at the rain. You can stand with them without anyone pressing against the crate."
       "Liv and Mo tried the cleared space together."
       :after #("slide-crate")
       :reveal #(#(liv.id space) #(mo.id space))
       :pattern "try the cleared space with ?thing")

      (Beat "hand-end" "finish-hand-plan" mo.id
       "Mo lifts the boat just enough for Liv to see one pointed end. ‘Still a boat,’ they say. Liv grins. ‘And still in your hands.’ The rain makes a soft sound on the paving beyond the eaves. Mo settles beside her, with the boat held clear of their coat and the crate standing on the outer strip."
       "Mo holds the boat while Liv and Mo wait in the cleared space."
       :after #("try-clear")
       :pattern "finish the hand plan with ?thing")

      (Beat "fold-detail" "discuss-paper-folds" mo.id
       "‘The middle has more strength than the ends,’ Mo says. They show you with their hands: two palms for the middle, two fingertips for the points. ‘I made one end too flat the first time. Then I opened it and folded it again.’ They smile at the memory. ‘It took a long time to make the two ends look like they belonged on the same boat.’"
       "Mo described making and folding the boat's ends again."
       :after #("ask-boat")
       :pattern "ask ?thing about the folds")

      (Beat "roof-detail" "discuss-low-eaves" liv.id
       "Liv glances up at the low eaves. ‘From the road the roof looks as if it covers a lot,’ she says. ‘Your hand told us more about that outer edge than my first look did.’ She holds her palm out for a moment, then brings it back. ‘I like having a line to work from instead of guessing how much room we have.’"
       "Liv explained why the test changed her view of the eaves."
       :after #("tell-drops")
       :pattern "ask ?thing about the roof")

      (Beat "wait-detail" "discuss-waiting-together" mo.id
       "Mo presses their palms together, then opens a space between them. ‘If Liv has to stand out there, I don't want to stand in here alone,’ they say. Their voice is quiet, but they keep their hands apart until Liv sees. She nods. ‘Together, then.’ Mo smiles. ‘And when the rain stops, I can show you how the boat floats.’"
       "Mo explained why waiting together matters to them."
       :after #("show-space")
       :pattern "ask ?thing about waiting")

      (Beat "mistake-detail" "discuss-first-idea" liv.id
       "‘I saw a roof and called the whole space dry,’ Liv says. ‘That was a quick guess, not a test.’ She taps a finger against her other hand. ‘I wanted to keep the boat still, and I forgot to make room for us as well.’ Mo says, ‘You listened when we found the drops.’ Liv gives them a quick smile."
       "Liv described her mistaken first idea."
       :after #("tell-drops")
       :pattern "ask ?thing about her first idea")

      (Beat "rain-detail" "listen-for-rain" mo.id
       "For a moment you and Mo listen instead of talking. Rain ticks on wood and makes a softer patter on the paving. Mo says the first sound is like fingertips on a table. Liv tries it against her sleeve, very quietly, and Mo shakes their head. ‘Too soft,’ they say. Liv tries again, and this time Mo gives a nod of approval."
       "Mo compared the sound of rain to fingertips on a table."
       :after #("test-edge")
       :pattern "listen to the rain with ?thing"))

    :rooms [street.id road.id shed.id barred.id]
    :closed [shed.id barred.id]
    :cast {liv.id street.id mo.id street.id}
    :props {space street.id
            rail street.id
            sill street.id
            screen-place street.id
            strip street.id
            crate space
            tray crate
            boat tray
            cloth crate
            line None}
    :local
      {space (Entity "feature" "shelter space" #("shelter" "space")
               "The outside space beneath the shed's low eaves.")
       rail (Entity "feature" "small rail" #("rail")
              "A small rail outside, away from the shelter space.")
       sill (Entity "feature" "outside sill" #("sill")
              "A flat outside sill beside the sheltered space.")
       screen-place (Entity "feature" "screen place" #("screen place")
                      "A place at the end of the shelter space, facing the rain.")
       strip (Entity "feature" "outer strip" #("strip")
               "A clear strip of paving beside the shelter space.")
       crate (Entity "feature" "wooden crate" #("crate")
               "A broad wooden crate, large enough to take the tray.")
       tray (Entity "feature" "small tray" #("tray")
              "A small flat tray with a raised edge.")
       boat (Entity "feature" "paper boat" #("boat")
              "Mo's paper boat has two carefully folded points.")
       cloth (Entity "feature" "wet cloth" #("cloth")
               "A damp cloth, heavy with rain.")
       line (Entity "feature" "chalk line" #("line")
              "A short chalk line on the outside paving.")}
    :fixtures [space rail sill screen-place strip crate tray boat cloth line]
    :open-holders {space "on" rail "on" sill "on" screen-place "on"
                   strip "on" crate "on" tray "on"}
    :aliases {liv.id #("liv") mo.id #("mo")}
    :answers {"where is the paper boat" boat-place
              "where is the crate" crate-place
              "where is the wet cloth" cloth-place
              "what has liv decided" liv-plan
              "what happened at the edge" edge-state
              "where can liv and mo wait" waiting-state}
    :village v))

(setv common
  #("lift the wet cloth with liv"
    "where is the wet cloth"
    "show the shelter to mo"
    "test the outer edge of shelter"
    "what happened at the edge"
    "tell liv about the drops"
    "what has liv decided"
    "ask mo how the boat was made"
    "mark the dry line with liv"
    "where can liv and mo wait"
    "compare the shelter plans with liv"
    "where is the paper boat"
    "where is the crate"))

(setv walkthroughs
  {"screen-end"
   (+ common
      #("choose the screen with liv"
        "what has liv decided"
        "where is the paper boat"
        "settle the boat on the sill with mo"
        "where is the paper boat"
        "where is the crate"
        "turn crate into a screen"
        "where is the crate"
        "where is the paper boat"
        "where can liv and mo wait"
        "try the screened space with liv"
        "where can liv and mo wait"
        "finish the screen with mo"))
   "hand-end"
   (+ common
      #("choose the hand with liv"
        "what has liv decided"
        "where is the paper boat"
        "hand the boat to mo"
        "where is the paper boat"
        "where is the crate"
        "slide crate aside"
        "where is the crate"
        "where is the paper boat"
        "where can liv and mo wait"
        "try the cleared space with liv"
        "where can liv and mo wait"
        "finish the hand plan with mo"))})

(setv optional-walkthroughs
  {"screen-end"
   (+ common
      #("ask mo about the folds"
        "ask liv about the roof"
        "ask mo about waiting"
        "ask liv about her first idea"
        "listen to the rain with mo"
        "go to leat road"
        "go to willow run"
        "choose the screen with liv"
        "settle the boat on the sill with mo"
        "turn crate into a screen"
        "try the screened space with liv"
        "where is the paper boat"
        "finish the screen with mo"))
   "hand-end"
   (+ common
      #("choose the hand with liv"
        "hand the boat to mo"
        "slide crate aside"
        "try the cleared space with liv"
        "ask mo about the folds"
        "ask liv about the roof"
        "ask mo about waiting"
        "ask liv about her first idea"
        "listen to the rain with mo"
        "where is the paper boat"
        "finish the hand plan with mo"))})

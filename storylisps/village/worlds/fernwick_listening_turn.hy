"A listening game at Bracken Bothy."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) bothy (v.fact "bracken-bothy") brae (v.one bothy.id "street")
 mara (v.one bothy.id "stewards") ivy (v.fact "ivy-amin")
 bench (v.fact "bracken-bothy-west-bench") brush (v.fact "bracken-bothy-west-bench-bench-brush")
 tap (v.fact "bracken-bothy-water-tap") cup (v.fact "bracken-bothy-water-tap-rinse-cup")
 hook (v.fact "bracken-bothy-lost-mittens-hook") loop (v.fact "bracken-bothy-lost-mittens-hook-loop")
 route (v.fact "bracken-bothy-kit-route-card")
 card "bothy-listening-card" pebble "bothy-listening-stone" mat "bothy-listening-mat" sign "bothy-listening-sign")
(assert (= (get bothy.fields "access") "public"))
(assert (bothy.allowed? "manage" mara.id))
(for [room [bench tap hook]] (assert (= (room.one "building") bothy.id)))
(for [item [brush cup loop route]]
 (assert (= (item.one "owner") bothy.id))
 (assert (item.allowed? "shift" mara.id))
 (assert (not (item.allowed? "take" ivy.id))))
(assert (= (v.initial-placement route.id) #(bothy.id "hook")))
(assert (= (v.initial-placement brush.id) #(bench.id "shelf")))

(defn game-answer [w]
 (cond (in "quiet-turns" w.story) "At West Bench, the listener raises a hand when ready; one person makes a quiet sound at a time."
       (in "look-and-listen" w.story) "At the bothy, the player may look at a raised hand before choosing whether to listen for a sound."
       (in "walking-calls" w.story) "On School Brae, Mara and Ivy take turns calling from agreed stopping places, with a hand raised before each call."
       True "Mara and Ivy have not chosen the listening game's final rules."))
(defn ivy-answer [w]
 (cond (in "quiet-turns" w.story) "Ivy is at West Bench, choosing when to hear the next sound."
       (in "look-and-listen" w.story) "Ivy is inside the bothy, using the raised hand as a cue when she wants it."
       (in "walking-calls" w.story) "Ivy is on School Brae, taking turns at the agreed stopping places."
       True "Ivy is helping test the game."))
(defn lesson-answer [w]
 (if (in "change-rule" w.story) "The listener says pause to stop a round; raising a hand starts the next one. A pause is not a missed turn." "The players have not yet agreed on a way to pause a round."))
(setv story-type
 (connected-story "The Turn You Can Stop" brae.id
  (+ "At " (get bothy.fields "address") ", Ivy is making a listening game for the people who stop at " bothy.name ". Mara offers a sound from somewhere in the shelter, and Ivy tries to point to its source. But the tap runs, the door opens, and Mara begins another sound before Ivy has decided whether she is ready. Ivy puts both hands over her ears. ‘I liked the first part,’ she says. ‘I lost my turn in the rest of it.’")
  "Help Ivy and Mara test the sounds, then make a game in which Ivy can choose when a turn begins."
  {"quiet-turns" #("a-turn-at-the-bench" "The next sound is a soft brush across the mat. Ivy points, then raises her hand for another. Mara waits for the hand before she starts, and the pause between the sounds becomes part of the game.")
   "look-and-listen" #("the-hand-before-the-sound" "Ivy looks up and sees Mara's hand. She nods, closes her eyes, and listens. When she opens them she points to the cup. ‘That time I wanted the sound,’ she says. Mara puts the cup back for the next visitor.")
   "walking-calls" #("calls-on-the-brae" "At the first stopping place Ivy raises her hand. Mara calls from the second and waits. Ivy points the right way, then chooses to change places rather than guess again. The walk back is full of turns they can see coming.")}
  #((Beat "ask-ivy" "ask-about-game" ivy.id
     "‘What was the good part?’ you ask. Ivy uncovers one ear. ‘I liked finding the first sound. I didn't like having to guess the next one while I was still thinking.’ Mara sets down the cup. ‘I thought a quick game would be more fun,’ she says. ‘I didn't see you were still choosing.’ Ivy considers this. ‘Can I tell you when to start, instead of having to tell you to stop?’ Mara agrees to try."
     "Ivy wants to choose when each sound starts; Mara agrees to wait." :pattern "ask ?thing about the game")
    (Beat "read-route" "read-bothy-card" route.id
     (+ "The " (route.attribute "hue" "spring-morning") " route card hangs on the bothy's hook. It shows West Bench, the water tap, and the lost mittens hook. Mara points out that the card belongs to the shelter and stays available for visitors. ‘We can use these places as possible answers without moving the card,’ she says. Ivy traces a path from the door to the bench with one finger, leaving the hook clear.")
     "The route card names the three public places and remains on its hook." :after #("ask-ivy") :pattern "read ?thing")
    (Beat "listen-tap" "listen-at-tap" cup.id
     (+ "Mara asks you to listen by the tap while she holds the " (cup.attribute "base" "spring-morning") " rinse cup. She lets a little water run into it, then turns the tap off. Ivy says she can hear the water but not which side of the room it came from. Mara puts the cup back on its shelf. ‘It has a real job here,’ she says. ‘We won't take it away for the game.’ You agree that a running tap can interrupt a round.")
     "Running water is audible but masks direction; Mara returns the rinse cup to its shelf." :after #("read-route") :pattern "listen by ?thing")
    (Beat "inspect-hook" "inspect-loop" loop.id
     "At the lost mittens hook, a loop hangs where a visitor can reach it. Mara touches it lightly and it makes almost no sound. ‘A person coming for mittens needs this space,’ she says. Ivy tries pointing to it from the doorway and finds she can see the loop but cannot hear it. ‘Seeing it is a clue too,’ she says. You leave the loop and the hook free for their usual work."
     "The mittens hook is a visible landmark but the loop makes almost no sound." :after #("listen-tap") :pattern "inspect ?thing")
    (Beat "brush-seat" "ask-about-brush" brush.id
     (+ "A few dry leaves sit on the west bench. The " (brush.attribute "base" "spring-morning") " handle of the bench brush is on its shelf. You ask Mara whether the seat can be cleared. She brushes the leaves away and puts the brush back where the next visitor will find it. Ivy sits and closes her eyes for a moment. ‘I can hear the door from here,’ she says. ‘If I sit here, don't make that the surprise sound.’ She returns with you to Mara in the main room.")
     "Mara clears a seat and returns the bothy's brush; Ivy asks that the door not be the surprise sound." :after #("inspect-hook") :pattern "ask mara about ?thing")
    (Beat "first-round" "try-first-round" ivy.id
     "Mara puts a small stone on a folded mat and taps it once. Before Ivy answers, a visitor opens the door and crosses the room. Ivy holds up her hand. Mara stops. The visitor finds the mittens hook, takes a pair of gloves, and leaves. Ivy takes her time and points to the mat. ‘I heard it before the door,’ she says. ‘But I needed the room to settle before I could say so.’"
     "Ivy paused a round when a visitor entered, then identified the sound after the room settled." :after #("brush-seat") :reveal #(#(mat bothy.id) #(pebble mat)) :pattern "try a round with ?thing")
    (Beat "change-rule" "agree-on-pause" mara.id
     "You ask whether the raised hand means stop or start. Ivy considers it. ‘For this game, let me put my hand down while I'm thinking and raise it when I'm ready. If I need a pause after that, I'll say pause.’ Mara repeats it back. ‘Hand up means I may begin; pause means I stop, even if I'm in the middle.’ They try once without a sound. Ivy raises her hand, says ‘pause,’ and Mara lowers hers. Nobody counts it as a wrong answer."
     "Hand up starts a turn; saying pause stops it without a penalty." :after #("first-round") :pattern "agree on a pause with ?thing")
    (Beat "test-quiet" "test-quiet-sounds" pebble
     "You tap the stone once on the mat, then wait. Ivy raises her hand for a second sound. Mara moves to the other end of the bench and rubs the mat with one finger. Ivy points to the mat both times but says the two sounds are different. ‘A tap and a rub,’ she says. Mara smiles. ‘That is a better answer than the one I wrote down.’ You add a space on the card for describing a sound as well as pointing."
     "Ivy distinguishes a tap from a rub and can answer by description as well as pointing." :after #("change-rule") :reveal #(#(card bench.id)) :pattern "test quiet sounds with ?thing")
    (Beat "test-visible" "test-hand-cue" ivy.id
     "Ivy asks to see when the next sound might happen. Mara raises her own hand and holds it still. Ivy watches, then raises hers in reply and closes her eyes. Mara taps the mat. Ivy points and opens her eyes. ‘I had time to get ready,’ she says. You try again with Ivy looking the whole time; she describes the sound just as well. Mara writes LOOK OR CLOSE YOUR EYES on the card."
     "Mara's raised hand offers a visible warning; Ivy can keep her eyes open or close them." :after #("change-rule") :pattern "test a hand cue with ?thing")
    (Beat "check-brae" "check-walking-places" route.id
     "The route card shows the door and the way back to School Brae. You and Mara walk outside and pick two stopping places where you can see each other's hands without standing in the doorway. Ivy tries the first place. She sees Mara raise a hand, raises her own, and hears a short call. A person approaches along the path, so all three step aside and wait. ‘The path belongs to everyone,’ Mara says. ‘We can restart after they pass.’"
     "Two visible stopping places on School Brae allow a call-and-reply round while keeping the path clear." :after #("change-rule") :pattern "check walking places on ?thing")
    (Beat "choose-game" "choose-game-with" ivy.id
     "You ask Ivy what she would like to share with the next player. ‘We could stay at the bench and listen for little sounds,’ she says. ‘Or give a hand cue inside before each sound. Or walk between the two stopping places and call to each other.’ Mara adds that the walking version needs room for other people to pass. Ivy says, ‘Whichever we choose, the person listening gets to start and pause their own turn.’"
     "Ivy offers a quiet bench game, visible cues indoors, or a walking call-and-reply." :after #("change-rule") :pattern "choose a game with ?thing")
    (Beat "quiet-turns" "set-quiet-game" ivy.id
     "You place the stone on the mat at the clean end of West Bench. Mara sits where she can see Ivy's hand. Ivy chooses to close her eyes, raises her hand, and waits. Mara rubs the mat once. Ivy points and describes the sound. A visitor comes through the door; Ivy says ‘pause,’ and Mara waits until the visitor reaches the mittens hook. Ivy raises her hand again. The next round begins when she is ready."
     "At West Bench Ivy controls the start and pause of each quiet sound." :after #("choose-game" "test-quiet") :group "game" :reveal #(#(ivy.id bench.id) #(mara.id bench.id) #(card bench.id) #(pebble mat)) :pattern "set the quiet game with ?thing")
    (Beat "look-and-listen" "set-visible-game" mara.id
     "Mara stands inside the bothy with the mat and stone. You place the card where both players can see the words LOOK OR CLOSE YOUR EYES. Ivy watches Mara raise a hand, then raises hers. Mara taps the mat once and waits. Ivy points without closing her eyes, then asks to try with them shut. ‘Those are two turns,’ Mara says. ‘You chose how to take each one.’ The cup, brush, route card, and mittens loop remain where visitors expect them."
     "Inside the bothy Mara gives a visible cue and Ivy chooses how to listen." :after #("choose-game" "test-visible") :group "game" :reveal #(#(ivy.id bothy.id) #(mara.id bothy.id) #(mat bothy.id) #(card bothy.id)) :pattern "set the visible cue game with ?thing")
    (Beat "walking-calls" "set-walking-game" mara.id
     "You carry the local game card to School Brae. Mara and Ivy stand at the stopping places you tested, with room for a passerby between them. Mara raises her hand; Ivy raises hers and Mara calls her name. Ivy points, then asks to change places. When someone approaches the bothy, both lower their hands and step aside. They wait for the path to clear before starting another turn. The card says that either player may pause and neither needs to hurry."
     "Mara and Ivy use visible cues and calls at two stopping places, pausing for passersby." :after #("choose-game" "check-brae") :group "game" :reveal #(#(ivy.id brae.id) #(mara.id brae.id) #(card brae.id)) :pattern "set the walking game with ?thing"))
  :rooms [brae.id bothy.id bench.id tap.id hook.id] :cast {mara.id bothy.id ivy.id bothy.id}
  :props {brush.id None cup.id None loop.id None route.id None card None pebble None mat None sign None}
  :local {card (Entity "item" "the game card" #("game card") "It gives each listener the start and pause of a turn.") pebble (Entity "item" "the small stone" #("stone") "A small stone can make one soft tap on the mat.") mat (Entity "feature" "the folded mat" #("mat") "A soft mat makes a tap different from a rub.") sign (Entity "feature" "the game sign" #("sign") "A space for the rules chosen today.")}
  :fixtures [brush.id cup.id loop.id route.id card pebble] :open-holders {mat "on"}
  :aliases {mara.id #("mara") ivy.id #("ivy") brush.id #("bench brush") cup.id #("rinse cup") loop.id #("mittens loop") route.id #("route card")}
  :answers {"what are the game rules" game-answer "where is ivy" ivy-answer "how can a player pause" lesson-answer "where is the route card" (fn [w] (at-item w route.id)) "where is the rinse cup" (fn [w] (at-item w cup.id))}
  :village v))
(setv entry-room brae.id anchor-facts #("bracken-bothy" "bracken-bothy-kit-route-card" "bracken-bothy-water-tap-rinse-cup" "bracken-bothy-lost-mittens-hook-loop" "bracken-bothy-west-bench-bench-brush" "mara-gill" "ivy-amin"))
(setv walkthroughs {"quiet-turns" #("Go to Bracken Bothy." "Ask Ivy Amin about the game." "Read Bracken Bothy route card." "Go to Water Tap." "Listen by Water Tap rinse cup." "Go to Bracken Bothy." "Go to Lost Mittens Hook." "Inspect Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to West Bench." "Ask mara about West Bench bench brush." "Go to Bracken Bothy." "Try a round with Ivy Amin." "Agree on a pause with Mara Gill." "Choose a game with Ivy Amin." "Test quiet sounds with the small stone." "Set the quiet game with Ivy Amin.")
 "look-and-listen" #("Go to Bracken Bothy." "Ask Ivy Amin about the game." "Read Bracken Bothy route card." "Go to Water Tap." "Listen by Water Tap rinse cup." "Go to Bracken Bothy." "Go to Lost Mittens Hook." "Inspect Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to West Bench." "Ask mara about West Bench bench brush." "Go to Bracken Bothy." "Try a round with Ivy Amin." "Agree on a pause with Mara Gill." "Choose a game with Ivy Amin." "Test a hand cue with Ivy Amin." "Set the visible cue game with Mara Gill.")
 "walking-calls" #("Go to Bracken Bothy." "Ask Ivy Amin about the game." "Read Bracken Bothy route card." "Go to Water Tap." "Listen by Water Tap rinse cup." "Go to Bracken Bothy." "Go to Lost Mittens Hook." "Inspect Lost Mittens Hook loop." "Go to Bracken Bothy." "Go to West Bench." "Ask mara about West Bench bench brush." "Go to Bracken Bothy." "Try a round with Ivy Amin." "Agree on a pause with Mara Gill." "Choose a game with Ivy Amin." "Check walking places on Bracken Bothy route card." "Set the walking game with Mara Gill.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

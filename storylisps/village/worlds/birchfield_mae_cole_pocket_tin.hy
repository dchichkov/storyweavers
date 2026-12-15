"Mae's quiet tin and a missed turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "mae-cole-pocket-tin")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      iona (v.fact "iona-bell")
      home (v.fact "birchfield-23-kite-rise")
      road (v.fact "kite-rise")
      tray "mae-cue-tray"
      low-hook "mae-cue-low-hook"
      high-hook "mae-cue-high-hook"
      ledge "mae-cue-ledge"
      ribbon "mae-cue-ribbon"
      clapper "mae-cue-clapper")

(assert (= (tin.attribute "base") "tin"))
(assert (and (= (tin.one "owner") mae.id) (tin.allowed? "shift" mae.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get erin.fields "pronouns") "she")
             (in mae.id (erin.targets "parent"))
             (in iona.id (mae.targets "neighbor"))))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("mae-cole-pocket-tin" "mae-cole" "erin-cole"
                     "iona-bell" "birchfield-23-kite-rise" "kite-rise"))

(defn tin-place [w]
  (at-item w tin.id))

(defn ribbon-place [w]
  (at-item w ribbon))

(defn clapper-place [w]
  (at-item w clapper))

(defn first-tap [w]
  (if (.get w.story "try-tap")
    "At the first test, Erin missed both taps when a bicycle passed. That was what she heard then, not a claim about another turn."
    "The visitor has not tried the two taps yet."))

(defn cue-choice [w]
  (cond
    (.get w.story "choose-sight") "Erin chose a ribbon to see. The choice alone did not move it."
    (.get w.story "choose-sound") "Erin chose a wooden clapper to hear. The choice alone did not move it."
    True "Erin has not chosen a new cue."))

(defn cue-test [w]
  (cond
    (.get w.story "sight-end") "Erin saw the ribbon on the high hook when Mae gave the turn."
    (.get w.story "sound-end") "Erin heard the clapper from the ledge when Mae gave the turn."
    (.get w.story "raise-ribbon") "The ribbon is on the high hook; Erin has not yet tried the new position."
    (.get w.story "shift-clapper") "The clapper is on the ledge; Erin has not yet tried it there."
    (.get w.story "test-ribbon") "At the first ribbon test, Erin saw only its edge."
    (.get w.story "test-clapper") "At the first clapper test, the tray made the sound dull."
    True "Neither new cue has been tested yet."))

(setv story-type
 (connected-story
  "Mae and Erin's Missing Tap"
  road.id
  "Erin stops in the middle of a turn and looks at Mae. ‘You didn't tap!’ she says. Mae opens her hand: she did, twice, but a bicycle passed at just that moment. Iona, their neighbour, has stopped beside them on Kite Rise. Erin wants a cue she can catch for their next turn; Mae wants one that doesn't make everyone jump."
  "Help Erin and Mae find a cue for their game."
  {"sight-end" #("ribbon-cue" "The blue ribbon stays high where Erin can see it; Mae's tin remains on the tray.")
   "sound-end" #("clapper-cue" "The wooden clapper stays on the ledge for the next turn; Mae's tin remains on the tray.")}
  #(
   (Beat "answer-erin" "answer-erin" erin.id
    "Erin holds out both hands. ‘I was waiting for the two taps. Then Mae said it was my turn, and I hadn't even started!’

Mae gives her a quick smile. ‘I tapped my pocket, but the bicycle came past just then.’ Iona points to a little tray they have set beside the path. ‘Let's try it where we can all notice what happens.’"
    "Erin missed Mae's familiar signal." :pattern "answer ?thing about the missed turn")

   (Beat "bring-tin" "bring-tin" mae.id
    "Mae nods and goes to her home for her pocket tin. She returns with the small oval box in her hand, its tan face plain in the soft light. ‘I usually tap near it when we play,’ she says. ‘It doesn't make a sound by itself.’

Erin leans close. ‘Can we try the taps again? I'll listen this time.’"
    "Mae brought her own pocket tin outside." :after #("answer-erin")
    :reveal #(#(tin.id mae.id)) :pattern "ask ?thing to bring the tin")

   (Beat "set-tin" "set-tin" mae.id
    "Mae places her tin on the little tray, with the round edge toward you. It sits still; neither its plain face nor the tray gives a cue on its own. The tray is beside a low hook with a blue ribbon and a wooden clapper.

‘You can try the two taps,’ Mae says. ‘I'll stand beside Erin and watch her face.’"
    "Mae placed her tin on the tray." :after #("bring-tin")
    :reveal #(#(tin.id tray)) :pattern "ask ?thing to set the tin")

   (Beat "try-tap" "try-tap" tin.id
    "You tap the tin twice. At that instant another bicycle rattles past, and Erin keeps waiting, her hands ready at her sides. She turns only when Mae speaks.

‘I heard the bicycle, not the taps,’ Erin says. Iona had heard a faint sound near the tray, but couldn't count it. The tin stays where Mae placed it; trying the old cue has not given Erin a turn."
    "The two taps were missed during the passing bicycle." :after #("set-tin")
    :pattern "tap ?thing twice")

   (Beat "propose-loud" "propose-loud" mae.id
    "You suggest a much harder knock on the tin. Mae shakes her head. ‘That might be louder, but a sudden bang makes me jump. I don't want our game to sound like someone in trouble.’

Erin looks at the tin, then at the ribbon. ‘I don't need a bang. I just need to know when it's my turn.’ Mae asks Iona what she noticed."
    "Mae didn't agree with making the tin sound much louder." :after #("try-tap")
    :pattern "suggest a harder knock to ?thing")

   (Beat "listen-again" "listen-again" iona.id
    "Iona holds up two fingers. ‘The bicycle covered the little taps. I could hear something, but not how many.’ She speaks softly, leaving a space between her words. ‘A different sound might be easier to pick out. Or Erin could watch for something instead.’

Erin tries looking toward the low hook. The blue ribbon hangs beside the clapper, both quite still."
    "Iona suggested either a different sound or something to see." :after #("propose-loud")
    :pattern "hear what ?thing noticed")

   (Beat "compare-cues" "compare-cues" erin.id
    "Erin considers the ribbon and the clapper. ‘I like the blue. But I like listening too, because then I can look at my hands.’

Mae says either is worth a try, and Iona offers to stand beside Erin for the test. The visitor can suggest a visible ribbon or the wooden sound. Neither thing has moved yet; Erin wants to choose before anyone starts."
    "Erin considered a visible cue and a different sound." :after #("listen-again")
    :pattern "compare the cues with ?thing")

   (Beat "choose-sight" "choose-sight" erin.id
    "You suggest the blue ribbon. Erin nods. ‘I can watch for that. Please don't make it into a little knot; I want to see the blue bit.’

Mae likes the quiet idea. Iona asks Erin to stand where she was for the missed turn. The ribbon remains on the low hook while they get ready. Choosing it has not yet given anyone a signal."
    "Erin chose the ribbon, which is still on the low hook."
    :after #("compare-cues") :group "cue-choice"
    :pattern "choose the ribbon with ?thing")

   (Beat "place-ribbon" "place-ribbon" erin.id
    "You lift the blue ribbon from the low hook and spread it across the tray beside Mae's tin. Erin watches your hands, then returns to her place. The loose end of the ribbon curls against the tray edge. ‘I'll look away while you set it,’ she says, covering her eyes for a moment. Iona stands beside her, ready to see the same view."
    "The visitor moved the ribbon onto the tray." :after #("choose-sight")
    :reveal #(#(ribbon tray)) :pattern "spread the ribbon for ?thing")

   (Beat "test-ribbon" "test-ribbon" erin.id
    "Mae says, ‘Now,’ and Erin uncovers her eyes. From her place she sees a narrow blue edge, not the broad piece you spread. A breeze has folded it against the tray.

‘I thought you hadn't put it there,’ Erin says. Iona crouches beside her and sees the same thin line. Mae reaches toward the ribbon, then waits for your idea."
    "The ribbon showed only a narrow edge from Erin's place." :after #("place-ribbon")
    :pattern "test the blue cue with ?thing")

   (Beat "raise-ribbon" "raise-ribbon" mae.id
    "You lift the ribbon from the tray and hang it over the high hook. The two blue ends fall on either side, away from the tin. Mae holds the hook steady while you spread the ends so they aren't folded together.

‘That gives it more room,’ she says. Erin keeps her eyes covered. She hasn't tested this higher position yet."
    "The visitor moved the ribbon from the tray to the high hook." :after #("test-ribbon")
    :reveal #(#(ribbon high-hook)) :pattern "raise the blue ribbon with ?thing")

   (Beat "sight-end" "finish-sight" erin.id
    "Mae lifts one end of the ribbon and lets it fall. Erin opens her eyes, sees the blue move, and opens both hands for her turn. ‘There! I saw that.’

Iona smiles from beside her. Mae leaves the ribbon hanging high and picks up the game with Erin. The tin stays on the tray, plain and quiet beside the empty space where the ribbon first lay."
    "Erin saw the raised ribbon move." :after #("raise-ribbon")
    :pattern "finish the ribbon turn with ?thing")

   (Beat "choose-sound" "choose-sound" erin.id
    "You suggest the wooden clapper. Erin's face lights up. ‘Then I can watch my hands and listen for the turn.’ Mae touches the two pieces of wood together gently. ‘Let's see if it can be clear without a bang.’ She leaves it on the low hook for now. Iona offers to stand beside Erin and listen, too."
    "Erin chose the clapper, which is still on the low hook."
    :after #("compare-cues") :group "cue-choice"
    :pattern "choose the clapper with ?thing")

   (Beat "place-clapper" "place-clapper" mae.id
    "You take the wooden clapper from the low hook and set it on the tray beside the tin. Mae tries a gentle click against the tray edge. Erin turns her back so she won't see the movement; Iona stands beside her.

‘Don't tell me when,’ Erin says. ‘I want to know if I can hear it without watching you.’"
    "The visitor moved the clapper onto the tray." :after #("choose-sound")
    :reveal #(#(clapper tray)) :pattern "set the clapper with ?thing")

   (Beat "test-clapper" "test-clapper" iona.id
    "Mae clicks the clapper against the tray. Erin waits. Iona hears a dull little knock but cannot tell it from a step. When Mae tries again, Erin turns at last. ‘Was that it?’ she asks. Mae laughs at her own choice of surface. ‘I thought the tray would help, but it swallowed the sound.’ The clapper lies beside the tin."
    "The tray made the first clapper sound dull." :after #("place-clapper")
    :pattern "listen to the clapper with ?thing")

   (Beat "shift-clapper" "shift-clapper" mae.id
    "You move the clapper from the tray to the wooden ledge beside it. Mae taps the ledge lightly with one finger. It gives a clear little knock, quite different from the dull tray.

‘Let's try the clapper here,’ she says, without striking it yet. Erin turns away again. Iona holds up her hand to show that she is ready to listen."
    "The visitor moved the clapper from the tray to the ledge." :after #("test-clapper")
    :reveal #(#(clapper ledge)) :pattern "shift the clapper with ?thing")

   (Beat "sound-end" "finish-sound" erin.id
    "Mae clicks the clapper against the ledge: one, two. Erin opens both hands at once. ‘That was it!’ Iona heard both clicks too, and Mae didn't have to make a bang.

The clapper stays on the ledge for their next turn. Mae's tin remains on the tray, and the blue ribbon still hangs on the low hook as the game begins again."
    "Erin heard the clapper from the ledge." :after #("shift-clapper")
    :pattern "finish the listening turn with ?thing")

   (Beat "game-story" "hear-game" erin.id
    "Erin shows you the game with her empty hands. One person makes a shape, then the other gets a turn to copy it and add another. ‘I was trying to remember Mae's shape,’ she says. ‘That's why I wasn't watching her mouth.’

She makes a little roof with her fingers and grins. ‘Now you know the first shape, too.’"
    "Erin explained why she was watching her hands." :after #("answer-erin")
    :pattern "hear the game from ?thing")

   (Beat "tin-story" "hear-tin" mae.id
    "Mae runs a finger around the edge of her own hand, showing the oval shape of the tin. ‘It's small enough for my pocket. I keep it on a shelf at home when I'm not using it.’ She smiles at Erin. ‘We started tapping near it for our turns one day, and the two taps became part of the game.’"
    "Mae explained how the tin became part of the game." :after #("bring-tin")
    :pattern "hear the tin story from ?thing")

   (Beat "tap-memory" "recall-tap" erin.id
    "Erin remembers holding her hands ready while the bicycle went by. ‘I knew there was a noise, but I didn't know Mae had made the taps then.’

She opens and closes her fingers. ‘I don't mind waiting. I just don't want to miss the start of my turn.’ She is talking about the earlier try, not guessing what another cue might do."
    "Erin described what she missed during the first try." :after #("try-tap")
    :pattern "recall the first try with ?thing")

   (Beat "iona-memory" "recall-sound" iona.id
    "Iona puts two fingers together, then separates them. ‘At the first try I heard a little sound under the bicycle, but I couldn't count two taps. Erin was nearer me than Mae was.’

She glances at Erin. ‘I can tell you what I heard then. Erin can tell us whether a new cue works for her.’"
    "Iona recalled what she heard at the first try." :after #("listen-again")
    :pattern "recall the first sound with ?thing")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {mae.id road.id erin.id road.id iona.id road.id}
  :props {tin.id home.id
          tray road.id
          low-hook road.id
          high-hook road.id
          ledge road.id
          ribbon low-hook
          clapper low-hook}
  :local {
   tray (Entity "feature" "the little tray" #("tray")
          "A little tray beside the public path, with room for Mae's tin.")
   low-hook (Entity "feature" "the low hook" #("low hook")
              "A low hook beside the tray.")
   high-hook (Entity "feature" "the high hook" #("high hook")
               "A high hook above the tray, with room for a ribbon to hang.")
   ledge (Entity "feature" "the wooden ledge" #("ledge")
           "A small wooden ledge beside the tray.")
   ribbon (Entity "feature" "the blue ribbon" #("ribbon")
            "A blue ribbon with two loose ends.")
   clapper (Entity "feature" "the wooden clapper" #("clapper")
             "Two small pieces of wood that can make a click.")}
  :details {tin.id "Mae's small oval pocket tin is tan, with a plain face and a round edge."
            road.id "Kite Rise has a paved path, a low curb and an open view along the street."}
  :aliases {mae.id #("mae") erin.id #("erin") iona.id #("iona") tin.id #("tin" "pocket tin")}
  :fixtures [tin.id tray low-hook high-hook ledge ribbon clapper]
  :open-holders {tray "on" low-hook "on" high-hook "on" ledge "on"}
  :answers {"where is maes pocket tin" tin-place
            "where is the blue ribbon" ribbon-place
            "where is the wooden clapper" clapper-place
            "what happened to the first tap" first-tap
            "which cue did erin choose" cue-choice
            "how did the new cue test go" cue-test}
  :village v))

(setv common #(
 "answer erin about the missed turn"
 "where is maes pocket tin"
 "ask mae to bring the tin"
 "where is maes pocket tin"
 "ask mae to set the tin"
 "where is maes pocket tin"
 "what happened to the first tap"
 "tap tin twice"
 "what happened to the first tap"
 "suggest a harder knock to mae"
 "hear what iona noticed"
 "compare the cues with erin"
 "which cue did erin choose"))

(setv sight-route #(
 "choose the ribbon with erin"
 "which cue did erin choose"
 "where is the blue ribbon"
 "spread the ribbon for erin"
 "where is the blue ribbon"
 "how did the new cue test go"
 "test the blue cue with erin"
 "how did the new cue test go"
 "where is the blue ribbon"
 "raise the blue ribbon with mae"
 "where is the blue ribbon"
 "how did the new cue test go"
 "finish the ribbon turn with erin"))

(setv sound-route #(
 "choose the clapper with erin"
 "which cue did erin choose"
 "where is the wooden clapper"
 "set the clapper with mae"
 "where is the wooden clapper"
 "how did the new cue test go"
 "listen to the clapper with iona"
 "how did the new cue test go"
 "where is the wooden clapper"
 "shift the clapper with mae"
 "where is the wooden clapper"
 "how did the new cue test go"
 "finish the listening turn with erin"))

(setv walkthroughs
 {"sight-end" (+ common sight-route)
  "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
 {"sight-end" (+ common
                 #("hear the game from erin"
                   "hear the tin story from mae"
                   "recall the first try with erin"
                   "recall the first sound with iona")
                 sight-route)
  "sound-end" (+ common
                 #("hear the game from erin"
                   "hear the tin story from mae"
                   "recall the first try with erin"
                   "recall the first sound with iona")
                 sound-route)})

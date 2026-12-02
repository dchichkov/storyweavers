"The Quiet Reading, a Coppermead story about what a pond log can say."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      period "spring-morning"
      hut (village.fact "pond-watch-hut")
      green (village.one hut.id "street")
      gauge (village.fact "pond-watch-hut-water-gauge")
      gauge-marker (village.fact "pond-watch-hut-water-gauge-location-marker")
      window (village.fact "pond-watch-hut-watch-window")
      bell (village.fact "pond-watch-hut-watch-window-desk-bell")
      steps (village.fact "pond-watch-hut-reed-steps")
      steps-marker (village.fact "pond-watch-hut-reed-steps-location-marker")
      bench (village.fact "pond-watch-hut-log-bench")
      brush (village.fact "pond-watch-hut-log-bench-bench-brush")
      card (village.fact "pond-watch-hut-kit-route-card")
      june (village.one hut.id "stewards")
      selma (village.fact "selma-kaur")
      slip "observation-slip"
      register "daily-register"
      pocket "comparison-pocket"
      flag "comparison-flag")

(assert (= (get hut.fields "address") "42 Bell Green"))
(assert (hut.allowed? "manage" june.id))
(for [[room object use] [[gauge gauge-marker "mark"] [window bell "ring"] [steps steps-marker "mark"]
                         [bench brush "sweep"] [hut card "guide"]]]
  (assert (= (village.initial-placement object.id)
             #(room.id (if (= room.id hut.id) "hook" "shelf"))))
  (assert (= (object.one "owner") hut.id))
  (assert (= (get object.fields "use") use))
  (assert (not (object.allowed? "take" "mira-kaur")))
  (assert (object.allowed? "shift" june.id)))
(for [room [gauge window steps bench]]
  (assert (= (room.one "building") hut.id))
  (assert (= (get room.fields "access") "public")))
(assert (= (get steps.fields "setting") "outside"))
(assert (= (get gauge.fields "setting") "inside"))

(defn log-answer [world]
  (cond
    (= (.get world.positions slip) register)
      "The daily register records the third notch from the bottom, seen from the dry floor inside the Water Gauge."
    (= (.get world.positions slip) pocket)
      "No level went into the daily register. The inside reading is in the comparison pocket until Selma can get a clear second look."
    True "June hasn't entered a level in the daily register yet."))

(defn wait-answer [world]
  (if (= (.get world.positions flag) card.id)
    "The comparison flag on the route card asks a second observer to wait at the top of Reed Steps. The lower steps are wet."
    "The route card still shows the usual visitor route. There's no second observer waiting for a reading."))

(defn selma-answer [world]
  (if (= (.get world.positions selma.id) steps.id)
    "Selma is at Reed Steps, on the dry top step beside its location marker."
    "Selma is still inside at Log Bench."))

(setv QuietReading
  (connected-story
    "The Quiet Reading" green.id
    (+ "You are Mira Kaur. After the night's rain, the sky is bright enough to make the pond look empty of water. "
       "From " green.name " you can see the " (hut.attribute "wall" period) " wall at " (get hut.fields "address") ". "
       "June is keeping the morning pond log there. She said you could help if you could tell her exactly where you were when you looked. Last time you called a number from the pavement and June asked, “Three what, Mira?” You have been thinking about it.")
    "Help June make a pond entry. Record what you can see from inside, or arrange a second look from the dry top step."
    {"write-today" #("inside-reading-posted"
      "June turns the register so you can read it without leaning. Your line is small enough to fit between two older ones. At the end of it, the place you stood takes up more room than the number.")
     "request-compare" #("comparison-flagged"
      "You can see the little flag from the other side of the window. When a walker slows to read it, June points out the dry top step. The walker nods and goes to wait beside Selma.") }
    #((Beat "read-route" "read-hut-card" card.id
        (+ "The " (card.attribute "hue" period) " card maps a short visitor route from the hut to Reed Steps. "
           "A drawing of the Water Gauge has a little pair of shoes on the inside floor. The arrow to Reed Steps ends at the top tread. "
           "You read the line about the bell twice. One tap is enough.")
        "The route card showed the two viewing positions and how to call June."
        :pattern "read ?thing")
      (Beat "rang-window" "tap-watch-bell" bell.id
        (+ "You tap the little " (bell.attribute "base" period) " bell. It makes a shorter sound than you expected. "
           "June sets her pencil across the fold of a paper. “Thank you for one,” she says. “A long ring usually means someone's left their hand on it.”")
        "The desk bell let June know a visitor was ready at the Watch Window."
        :after #("read-route") :pattern "tap ?thing")
      (Beat "given-slip" "ask-pond-log" june.id
        (+ "“Could I put something in the log today?” you ask. June pushes a blank observation slip through the window. "
           "“Start with the marker. If you can see a notch clearly inside, I can put down one reading with its place. "
           "If the water at the steps looks different, leave that part for a second pair of eyes. You don't have to guess a number to help me.”")
        "June gave you a blank slip and offered either one labeled reading or a request for comparison."
        :after #("rang-window") :reveal #(#(slip "pack")) :pattern "ask ?thing about the log")
      (Beat "found-step-view" "check-reed-marker" steps-marker.id
        (+ "You stop level with the " (steps-marker.attribute "hue" period) " marker. The square of "
           (steps.attribute "ground" period) " above it is dry. One tread lower, drops from the reeds darken the edge. "
           "From here you can see the gauge stick between two stems, but the gap vanishes whenever a reed leans across it. You mark this as the place to stand for another look.")
        "The Reed Steps marker identified a dry place to stand, with a view interrupted by the reeds."
        :after #("given-slip") :carry #(slip) :pattern "check ?thing from the top")
      (Beat "read-inside" "read-gauge-marker" gauge-marker.id
        (+ "You put both feet on the " (gauge.attribute "ground" period) " floor behind the "
           (gauge-marker.attribute "hue" period) " marker. Seen through the inside opening, the water meets the third notch from the bottom. "
           "You wait for the little bright edge to settle and count again. Then you pencil in ‘third notch, from inside’ across the top of your slip.")
        "The marked indoor position gave a clear reading of the third notch from the bottom."
        :after #("found-step-view") :carry #(slip) :pattern "observe the level at ?thing")
      (Beat "write-today" "post-pond-reading" june.id
        (+ "You lay the slip down with the writing upright. “Third notch,” you say. June puts her finger on the last two words. "
           "“From inside. That's the part I'll need if somebody asks why my line doesn't match theirs.” "
           "She puts the slip in the daily register. “That's one reading. We'll give the steps their own line when someone can see it.”")
        "June filed the slip in the daily register as one clear reading from inside."
        :after #("read-inside") :carry #(slip) :group "log-choice"
        :reveal #(#(slip register)) :pattern "enter the inside reading with ?thing")
      (Beat "asked-selma" "ask-another-view" selma.id
        (+ "At Log Bench, Selma leaves you the dry end. You show her what you wrote. She looks at the "
           (brush.attribute "base" period) " handle of the brush on its shelf, and then down at the floor. "
           "“From here I can see the handle, and you can see its far end. We're looking at the same thing,” she says. "
           "“The steps may be like that. I'll meet you by the marker. If we're still looking past a reed, I'll stay on the top tread and wait.”")
        "Selma agreed to compare from the top of Reed Steps. Neither observer would step down for a view."
        :after #("read-inside") :carry #(slip) :pattern "ask ?thing to compare the views")
      (Beat "checked-with-selma" "show-step-view" steps-marker.id
        (+ "Selma follows as far as the marker and looks across the water from the dry top tread. "
           "“There's your notch. Wait. Now the reed's across it again.” She stands back to leave the path open. "
           "“Put a flag up for me, Mira. If someone else comes by while I wait, we can look at the same time. Tell June I'm staying right here.”")
        "Selma reached the marked top step and asked for another observer before anyone logged an outside reading."
        :after #("asked-selma") :carry #(slip) :reveal #(#(selma.id steps.id))
        :pattern "show selma the view from ?thing")
      (Beat "request-compare" "flag-pond-reading" june.id
        (+ "June reads your slip and leaves the daily register shut. “I'll keep this inside reading separate, then.” "
           "She tucks it into the comparison pocket. You ask what to tell a second watcher. June carries the route card from its hook to the window "
           "and clips a folded paper flag onto it. She writes ‘top step only’ in letters you could read through a coat of rain.")
        "June kept the first reading in the comparison pocket and flagged the route card for a second observer."
        :after #("checked-with-selma") :carry #(slip) :group "log-choice"
        :reveal #(#(slip pocket) #(card.id window.id) #(flag card.id))
        :pattern "ask ?thing to flag the comparison"))
    :rooms [green.id hut.id gauge.id window.id steps.id bench.id]
    :cast {june.id window.id selma.id bench.id}
    :props {card.id None gauge-marker.id None bell.id None steps-marker.id None brush.id None
            slip None register window.id pocket window.id flag None}
    :local {slip (Entity "item" "the observation slip" #("slip") "A piece of paper wide enough for a reading and the place it came from.")
            register (Entity "feature" "the daily register" #("register") "A ruled book for the hut's entries.")
            pocket (Entity "feature" "the comparison pocket" #("pocket") "A paper pocket beside the register keeps notes for a second view.")
            flag (Entity "feature" "the comparison flag" #("flag") "June's folded paper flag. It gives directions to the dry top step.")}
    :fixtures [card.id gauge-marker.id bell.id steps-marker.id brush.id]
    :open-holders {card.id "on" register "in" pocket "in"}
    :aliases {card.id #("route card") bell.id #("desk bell") gauge-marker.id #("gauge marker")
              steps-marker.id #("steps marker") brush.id #("bench brush")
              june.id #("june") selma.id #("selma")}
    :details {green.id (+ green.name " goes past the low roof at " (get hut.fields "address") ". The pond shines between two hedges.")
              hut.id "You step under the low roof. The route card hangs where a visitor can read it without going up to the window."
              gauge.id "Daylight reaches the water through a slot. There is room for two feet behind the marker on the inside floor."
              window.id "A pencil rolls beside the register. June stops it against the fold of a sheet, then leaves her hand there."
              steps.id "The reeds tap against one another at Reed Steps. Water darkens the lower treads."
              bench.id "A dark mark shows where a wet sleeve rested at Log Bench. Selma moves away from it and leaves you the dry end."
              card.id "The visitor route goes by the inside gauge or the top of Reed Steps."
              gauge-marker.id "The marker shows the dry spot to read the gauge from."
              steps-marker.id "The marker lines up with the dry top tread, where there is space to stand clear of the path."
              bell.id (+ "The " (bell.attribute "base" period) " bell is small enough to cover with a hand.")
              brush.id "The bench brush rests on its keeper shelf. The seat underneath has already been swept."
              june.id (+ "June is wearing a " (june.attribute "coat" period) " coat with one sleeve pushed back for writing.")
              selma.id (+ "Selma has the collar of her " (selma.attribute "coat" period) " coat turned up against the last of the wind.")}
    :answers {"what went in the register" log-answer
              "where is the observation slip" (fn [world] (at-item world slip))
              "where is the route card" (fn [world] (at-item world card.id))
              "where should a second observer wait" wait-answer
              "where is selma" selma-answer}
    :village village))

(setv questions
  {"write-today" [["What went in the register?" "third notch from the bottom, seen from the dry floor"]
                  ["Where is the observation slip?" "in the daily register"]
                  ["Where is the route card?" "at Pond Watch Hut"]
                  ["Where should a second observer wait?" "no second observer"]
                  ["Where is Selma?" "still inside at Log Bench"]]
   "request-compare" [["What went in the register?" "No level went into the daily register"]
                      ["Where is the observation slip?" "in the comparison pocket"]
                      ["Where is the route card?" "at Watch Window"]
                      ["Where should a second observer wait?" "top of Reed Steps"]
                      ["Where is Selma?" "on the dry top step"]]})

(when (= __name__ "__main__") (run-story-check QuietReading questions))

"Two cues at the bend on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "pear-tree-kiln-glaze-sink-location-marker")
      kiln (v.fact "pear-tree-kiln")
      sink (v.fact "pear-tree-kiln-glaze-sink")
      street (v.fact "church-spinney")
      hamid (v.fact "hamid-reed")
      tari (v.fact "tari-okoro"))

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "sound") "none")
             (= (marker.one "owner") kiln.id)))
(assert (and (= (marker.one "kept-at") sink.id)
             (marker.allowed? "shift" hamid.id)))
(assert (and (= (get sink.fields "access") "staff")
             (= (get kiln.fields "access") "staff")))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get tari.fields "pronouns") "she")
             (in kiln.id (tari.targets "works-at"))))
(assert (and (= (street.attribute "access") "open")
             (in "dove-street" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("pear-tree-kiln-glaze-sink-location-marker"
                     "pear-tree-kiln" "pear-tree-kiln-glaze-sink"
                     "church-spinney" "hamid-reed" "tari-okoro")
      stand "bend-cue-bell-stand"
      hook "bend-cue-cloth-hook"
      post "bend-cue-sound-post"
      rack "bend-cue-screen-rack"
      far-rack "bend-cue-far-rack"
      board "bend-cue-display-board"
      bell "bend-cue-bell"
      cloth "bend-cue-cloth"
      screen "bend-cue-screen")

(defn bell-place [w]
  (cond
    (= (.get w.positions cloth) stand)
      "The bell is under the cloth on the stand. You can't see it from outside the cloth."
    (= (.get w.positions bell) post)
      "The bell is on the sound post near the bend."
    True "The bell is on the stand by the kiln, uncovered."))

(defn marker-place [w] (at-item w marker.id))

(defn screen-place [w]
  (if (= (.get w.positions screen) far-rack)
    "The screen is on the far rack, clear of the view of the display board."
    "The screen is on the near rack, across the view from the bend to the display board."))

(defn plan-state [w]
  (cond
    (in "sight-end" w.story) "Hamid and Tari have left the marker on the display board, with the screen clear of the view."
    (in "sound-end" w.story) "Tari has left the bell on the sound post. Hamid returned the marker to the Glaze Sink."
    (in "choose-sight" w.story)
      (if (in "show-marker" w.story)
        "Hamid has placed the marker on the display board for the sight cue."
        "Hamid chose the sight cue, but the marker isn't on the board yet.")
    (in "choose-sound" w.story)
      (if (in "hang-bell" w.story)
        "Tari chose the sound cue, and the bell is on the sound post."
        "Tari chose the sound cue, but the bell hasn't been moved to the sound post yet.")
    (in "compare" w.story) "They have two possible cues, but haven't chosen one."
    True "They haven't compared the two cues yet."))

(defn heard-state [w]
  (cond
    (in "ring-post" w.story) "At the sound post, the bell gave a clear note nearby. They haven't tested it beyond the bend."
    (in "test-covered" w.story) "With the cloth over it, the bell gave only a soft sound. The cloth may have been moved since that test."
    (in "cover-bell" w.story) "Tari has covered the bell, but nobody has tested it under the cloth yet."
    True "The familiar bell hasn't sounded today."))

(defn view-state [w]
  (cond
    (in "view-board" w.story) "Tari saw the green marker on the board from the bend after the screen was moved."
    (in "show-marker" w.story) "The marker is on the board and the screen is clear. Tari hasn't checked the view from the bend yet."
    (in "move-screen" w.story) "The screen is clear of the board, but the marker hasn't been placed there."
    True "The screen stands between the bend and the display board."))

(setv story-type
  (connected-story
    "Tari Misses the Bell"
    street.id
    "No bell sounds at the bend today. Tari stands beside a small bell outside Pear Tree Kiln, waiting for a note that doesn't come. Hamid is on Church Spinney with her. A screen hides the little display board from the bend, and Tari wants a cue she can notice when she comes along the street. The kiln and its Glaze Sink are staff spaces; the visitor can help outside."
    "Help Tari and Hamid find a cue for the bend."
    {"sight-end" #("green-cue" "The green marker stays in view on the outside board for their trial.")
     "sound-end" #("bell-cue" "The bell stays on the sound post for their trial.")}
    #(
      (Beat "listen" "listen-tari" tari.id
        "Tari lifts the little handle of the bell, then lets it rest. ‘I usually give it a tap when I come round the bend,’ she says. ‘Today I was thinking about work, and I missed that sound.’ Her voice is soft, but the words come quickly. She wants a cue before she reaches the kiln, not another job waiting inside it."
        "Tari wants a cue on her way to the kiln."
        :pattern "listen to ?thing about the bell")

      (Beat "hamid-listens" "hear-hamid" hamid.id
        "Hamid looks toward the bend, then at the screen. ‘I notice what I can see first,’ he says. ‘Tari likes the bell. We might try both ideas before we settle on one.’ He gives her a quick smile. Tari points out that a sound can travel round a bend where a board can't be seen; Hamid nods, but keeps looking at the board."
        "Hamid offered a sight cue while Tari preferred a sound."
        :after #("listen") :pattern "hear ?thing on the bend")

      (Beat "cover-bell" "cover-bell" tari.id
        "Tari takes the cloth from its hook and lays it over the bell on the stand. ‘The cloth might make the note lower,’ she says. ‘I'd like that better than a sharp ring.’ The cloth hangs down on every side, hiding the bell. Hamid keeps a hand near the stand as she settles it, but leaves the cloth where she put it."
        "Tari covered the bell to try for a lower note."
        :after #("hamid-listens")
        :reveal #(#(cloth stand))
        :pattern "try the cloth with ?thing")

      (Beat "test-covered" "test-covered" tari.id
        "You ask Tari to tap the covered bell. She reaches under the cloth and gives it a small tap. A dull sound comes out, so soft that Hamid has to lean close to hear it. Tari blinks. ‘Oh. I thought it would change the note, not nearly silence it.’ She tries no second tap; the cloth is still over the bell."
        "The cloth made the bell difficult to hear."
        :after #("cover-bell")
        :pattern "test the covered bell with ?thing")

      (Beat "uncover" "uncover-bell" tari.id
        "Tari lifts the cloth by two corners. You hold it while she clears the bell, then hang it back on the hook. The little bell shows again, bright against the stand. ‘That was my mistake,’ she says, without much fussing. ‘I still want a sound, but not one I have to put my ear against to find.’"
        "The cloth is back on its hook and the bell is uncovered."
        :after #("test-covered")
        :reveal #(#(cloth hook))
        :pattern "clear the bell with ?thing")

      (Beat "fetch-marker" "fetch-marker" hamid.id
        "Hamid says there is a small green marker at the Glaze Sink. The kiln owns it, and he can shift it. He goes inside alone and comes back with it in his hand. ‘It's plain wood, not a bell,’ he says. ‘But against that board it might be easy to see.’ He holds it while Tari studies the screen."
        "Hamid brought the Glaze Sink marker outside."
        :after #("uncover")
        :reveal #(#(marker.id hamid.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "compare" "compare-cues" tari.id
        "Tari walks a few steps toward the bend and looks back. The screen cuts off her view of the display board. ‘We could move that and try the green marker,’ she says. ‘Or move the bell to the post nearer the bend and see how it sounds.’ Hamid waits with the marker in his hand. Neither object has been set out as a cue yet."
        "Tari compared a sight cue with a sound cue."
        :after #("fetch-marker")
        :pattern "compare the cues with ?thing")

      (Beat "choose-sight" "choose-sight" hamid.id
        "Hamid turns the marker between his fingers. ‘Let's try the green one where Tari can see it,’ he says. Tari agrees to look from the bend, although she still likes the bell. You point to the screen: it must be shifted before the board can be seen. Hamid keeps hold of the marker; choosing the board hasn't moved it there."
        "Hamid chose the sight cue; the marker is still in his hand."
        :after #("compare") :group "cue-choice"
        :pattern "choose the sight cue with ?thing")

      (Beat "move-screen" "shift-screen" screen
        "You lift the light screen from the near rack and settle it on the far rack. Its wooden edge gives a small clack. From the bend there is now a clear line to the display board; the screen remains visible beside the far rack. Tari walks over to look through the gap. Hamid waits with the green marker until she turns back."
        "The screen moved to the far rack, clearing the board."
        :after #("choose-sight")
        :reveal #(#(screen far-rack))
        :pattern "shift ?thing to the far rack")

      (Beat "show-marker" "show-marker" hamid.id
        "Hamid sets the marker on the outside display board, green face toward the bend. Its round edge stands out against the pale wood. He presses it gently into place, then takes his hand away. ‘There,’ he says. ‘It's still the sink marker, just out here for our trial.’ The bell remains on its stand, with the cloth on the hook."
        "Hamid placed the actual sink marker on the display board."
        :after #("move-screen")
        :reveal #(#(marker.id board))
        :pattern "show the marker with ?thing")

      (Beat "view-board" "view-board" tari.id
        "Tari goes to the bend and looks back. She raises a hand when she sees the green oval. ‘I can spot it before I reach the stand,’ she calls. When she steps farther round the bend it disappears behind the turn, so she comes back to the place where it first showed. Hamid watches her rather than guessing from beside the board."
        "Tari found where the marker first comes into view."
        :after #("show-marker")
        :pattern "check the view with ?thing")

      (Beat "sight-end" "finish-sight" hamid.id
        "Hamid asks Tari whether that first glimpse is soon enough. She walks the short stretch once more and nods. ‘It doesn't ring, but I do see it before I get here.’ He leaves the marker on the board for their trial and the screen on the far rack. Tari touches the handle of the bell as she passes, then lets it be."
        "The marker remains visible on the board for the trial."
        :after #("view-board")
        :pattern "settle the sight trial with ?thing")

      (Beat "choose-sound" "choose-sound" tari.id
        "Tari looks from the marker to the little bell. ‘I'd rather hear something,’ she says. Hamid agrees to try the post near the bend. He keeps the marker in his hand for now, and Tari leaves the bell on its stand. The choice is made, but there is still a short distance to carry the bell before they can test it."
        "Tari chose the sound cue; the bell is still on its stand."
        :after #("compare") :group "cue-choice"
        :pattern "choose the sound cue with ?thing")

      (Beat "hang-bell" "hang-bell" bell
        "You lift the bell by its handle and carry it to the sound post near the bend. Tari shows you the hook, and you hang the bell there. It swings once, giving a tiny click, then rests. The post is closer to the place where she wants a cue. Hamid still has the green marker, and the screen still hides the board."
        "The bell moved from the stand to the sound post."
        :after #("choose-sound")
        :reveal #(#(bell post))
        :pattern "hang ?thing on the sound post")

      (Beat "ring-post" "ring-post" bell
        "You tap the bell on the post. This time a clear note comes out and hangs in the cool air. Tari smiles and taps it once herself. ‘That's the sound I missed.’ Hamid hears it from beside the stand. They have only tested it nearby, not beyond the bend; Tari wants the bell here so she can tap it as she passes."
        "The uncovered bell gave a clear note at the post."
        :after #("hang-bell")
        :pattern "ring ?thing at the post")

      (Beat "return-marker" "return-marker" hamid.id
        "Hamid closes his hand around the marker. ‘We won't need this for the bell,’ he says. He takes it inside and returns it to the Glaze Sink, then comes back out to Tari. She gives the bell a little room to stop swinging. The screen stays where it was, so the display board is still hidden from the bend."
        "Hamid returned the marker to the Glaze Sink."
        :after #("ring-post")
        :reveal #(#(marker.id sink.id))
        :pattern "ask ?thing to return the marker")

      (Beat "sound-end" "finish-sound" tari.id
        "Tari walks from the bend to the post and gives the bell one light tap. The note follows her a few steps toward the kiln. ‘I can make my sound here,’ she says, pleased. Hamid listens from the stand and raises a hand. She leaves the bell on the post for their trial, uncovered, with its handle easy to reach."
        "The bell remains on the sound post for the trial."
        :after #("return-marker")
        :pattern "settle the sound trial with ?thing")

      (Beat "ask-wood" "ask-wood" hamid.id
        "‘The marker is small and light,’ Hamid says. ‘It's green, with a plain face and a round edge. It belongs to the kiln and is kept at the Glaze Sink.’ He holds out his hand to show about how much space it takes. ‘It doesn't make a note on its own, but that colour is easy to pick out against pale wood.’"
        "Hamid described the kiln's wooden marker."
        :after #("fetch-marker")
        :pattern "ask ?thing about the green wood")

      (Beat "ask-shelf" "ask-shelf" hamid.id
        "Hamid points toward the kiln. ‘The sink is inside, and the marker has a high shelf there. I brought it out myself so we could try it without you coming into the work space.’ He rubs a little dust from his fingers. ‘A place for a thing matters to me. If we take it out, I want to know where it has gone.’"
        "Hamid explained where the marker is normally kept."
        :after #("fetch-marker")
        :pattern "ask ?thing about the high shelf")

      (Beat "ask-mistake" "ask-mistake" tari.id
        "Tari laughs softly. ‘I was so sure the cloth would give me a nice low note. I didn't think about how much it would cover.’ She remembers Hamid leaning toward the stand to hear the tap. ‘I'm glad we tried it before hanging anything up for me to use.’ She gives you a quick smile, then looks toward the bend."
        "Tari described what she learned from the covered bell."
        :after #("test-covered")
        :pattern "ask ?thing about the cloth test")

      (Beat "ask-bend" "ask-bend" tari.id
        "‘From the bend, I can't see through a screen,’ Tari says. ‘And farther round the turn I can't see the board at all.’ Earlier she walked partway toward the bend to compare the two ideas. She traces the curve in the air with one finger. ‘A note and a glimpse aren't the same. I'd be happy to know what either one can actually do.’"
        "Tari described the limits of the view around the bend."
        :after #("compare")
        :pattern "ask ?thing about the curved street")
    )
    :rooms [street.id kiln.id sink.id]
    :closed [kiln.id sink.id]
    :cast {hamid.id street.id tari.id street.id}
    :props {marker.id sink.id
            stand street.id hook street.id post street.id
            rack street.id far-rack street.id board street.id
            bell stand cloth hook screen rack}
    :local {
      stand (Entity "feature" "the bell stand" #("stand")
        "A small stand beside the kiln, with space for the bell.")
      hook (Entity "feature" "the cloth hook" #("cloth hook")
        "A hook beside the stand, with room for a cloth.")
      post (Entity "feature" "the sound post" #("sound post" "post")
        "A post near the bend, with a hook for the bell.")
      rack (Entity "feature" "the near rack" #("near rack")
        "A rack between the bend and the display board.")
      far-rack (Entity "feature" "the far rack" #("far rack")
        "A rack to one side of the view from the bend.")
      board (Entity "feature" "the display board" #("display board" "board")
        "A pale board outside the kiln, with room for a small marker.")
      bell (Entity "feature" "the little bell" #("bell")
        "A little bell with a handle for hanging or lifting it.")
      cloth (Entity "feature" "the soft cloth" #("cloth")
        "A cloth large enough to cover the little bell.")
      screen (Entity "feature" "the light screen" #("screen")
        "A light screen with a wooden edge.")
    }
    :fixtures [marker.id stand hook post rack far-rack board bell cloth screen]
    :open-holders {stand "on" hook "on" post "on" rack "on"
                   far-rack "on" board "on"}
    :holder-covers {stand cloth}
    :aliases {hamid.id #("hamid") tari.id #("tari")
              marker.id #("marker" "green marker")}
    :answers {"where is the bell" bell-place
              "where is the marker" marker-place
              "where is the screen" screen-place
              "what is the plan" plan-state
              "what did they hear" heard-state
              "what can tari see" view-state}
    :village v))

(setv common
  #("listen to tari about the bell"
    "hear hamid on the bend"
    "where is the bell"
    "try the cloth with tari"
    "where is the bell"
    "test the covered bell with tari"
    "what did they hear"
    "clear the bell with tari"
    "where is the bell"
    "where is the marker"
    "ask hamid to fetch the marker"
    "where is the marker"
    "compare the cues with tari"
    "what is the plan"))

(setv sight-steps
  #("choose the sight cue with hamid"
    "what is the plan"
    "where is the screen"
    "shift screen to the far rack"
    "where is the screen"
    "where is the marker"
    "show the marker with hamid"
    "where is the marker"
    "check the view with tari"
    "what can tari see"
    "settle the sight trial with hamid"))

(setv sound-steps
  #("choose the sound cue with tari"
    "what is the plan"
    "where is the bell"
    "hang bell on the sound post"
    "where is the bell"
    "ring bell at the post"
    "what did they hear"
    "where is the marker"
    "ask hamid to return the marker"
    "where is the marker"
    "settle the sound trial with tari"))

(setv extra
  #("ask hamid about the green wood"
    "ask hamid about the high shelf"
    "ask tari about the cloth test"
    "ask tari about the curved street"))

(setv walkthroughs
  {"sight-end" (+ common sight-steps)
   "sound-end" (+ common sound-steps)})

(setv optional-walkthroughs
  {"sight-end" (+ common extra sight-steps)
   "sound-end" (+ common extra sound-steps)})

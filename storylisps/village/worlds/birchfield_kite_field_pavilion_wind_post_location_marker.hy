"Two taps and a tear at Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "kite-field-pavilion-wind-post-location-marker")
      post (v.fact "kite-field-pavilion-wind-post")
      rise (v.fact "kite-rise")
      walk (v.fact "birch-walk")
      danny (v.fact "danny-bell")
      edna (v.fact "edna-marsh")
      lee (v.fact "lee-bell")
      shelf "kite-game-keeper-shelf"
      table "kite-game-table"
      paper "kite-game-paper"
      stone "kite-game-stone"
      mat "kite-game-mat")

(assert (= (marker.attribute "base") "wood"))
(assert (= (marker.one "owner") "kite-field-pavilion"))
(assert (marker.allowed? "shift" danny.id))
(assert (= (get edna.fields "pronouns") "she"))
(assert (in walk.id (rise.targets "joins")))

(setv entry-room rise.id
      anchor-facts #("kite-field-pavilion-wind-post-location-marker"
                     "kite-field-pavilion-wind-post" "kite-rise" "birch-walk"
                     "danny-bell" "edna-marsh" "lee-bell"))

(defn marker-place [w]
  (at-item w marker.id))

(defn paper-place [w]
  (at-item w paper))

(defn count-state [w]
  (cond
    (in "read-tear" w.story)
      "Lee first guessed three taps. The paper says two; its torn edge leaves the ending unknown."
    (in "test-count" w.story)
      "Lee tried three taps as a guess. Nobody has checked the paper yet."
    (in "ask-lee" w.story)
      "Lee has guessed three taps, but hasn't tested the guess."
    True
      "Edna remembers the start, but the middle hasn't been settled."))

(defn edna-state [w]
  (cond
    (in "choose-new" w.story)
      "Edna chose a new game with Lee and the visitor."
    (in "choose-old" w.story)
      "Edna chose to play the remembered middle, without claiming to know the old ending."
    (in "weigh-games" w.story)
      "Edna will accept either the remembered middle or a new game. The torn ending changed her mind."
    True
      "Edna wants to remember the old game."))

(defn game-state [w]
  (cond
    (in "old-end" w.story)
      "The remembered middle has been played. The tag remains on the stone."
    (in "new-end" w.story)
      "The new game has been played. The tag remains on the mat."
    (in "old-mark" w.story)
      "Danny moved the tag to the stone for the remembered middle."
    (in "new-mark" w.story)
      "Danny moved the tag to the mat for the new game."
    (in "old-fetch" w.story)
      "Danny brought the tag out and set it on the table for the remembered game."
    (in "new-fetch" w.story)
      "Danny brought the tag out and set it on the table for the new game."
    (in "choose-old" w.story)
      "The remembered middle has been chosen; Danny hasn't brought out the tag."
    (in "choose-new" w.story)
      "The new game has been chosen; Danny hasn't brought out the tag."
    True
      "Neither game has been chosen."))

(setv story-type
  (connected-story
    "Two Taps and a Tear"
    rise.id
    "A paper tears in Edna's hands on Kite Rise. ‘Oh! That's the end of it,’ she says. She remembers how a game began, but not what came between the start and the finish. Lee wants to try it now. Danny is listening beside a small table, with the Wind Post inside the pavilion nearby."
    "Help Edna and Lee find a way to play, and ask Danny to place the Wind Post tag."
    {"old-end" #("remembered-middle" "The tag rests on the stone beside the table.")
     "new-end" #("new-game" "The tag rests on the mat beside the table.")}
    #(
      (Beat "hear-edna" "hear-edna" edna.id
        "Edna holds up the torn paper. ‘We used to start by saying hello to the Wind Post. Then there was something with taps, and then the tag moved. I can't remember the bit between.’ Her quiet voice rises on the last word. Lee leans close, eager to begin before the afternoon goes by."
        "Edna remembers the start but not the middle."
        :pattern "hear ?thing begin")

      (Beat "ask-lee" "ask-lee" lee.id
        "‘Three taps!’ Lee says at once. They hold up three fingers and smile at Edna. ‘Then the tag goes on the stone. That's a good game, isn't it?’ Edna smiles back, but her hand stays closed around the paper. She wants the old game, not just a good guess."
        "Lee guesses that the middle had three taps."
        :after #("hear-edna") :pattern "ask ?thing for the middle")

      (Beat "test-count" "test-count" lee.id
        "At your suggestion, Lee taps three times on the table: tap, tap, tap. The last sound is much louder than the others. ‘It sounds right to me,’ they say. Edna tries the rhythm with one finger, then stops. ‘I like it, but I can't tell whether it's the one I remember.’"
        "Lee tries the guessed rhythm without proving it."
        :after #("ask-lee") :pattern "test the count with ?thing")

      (Beat "ask-danny" "ask-danny" danny.id
        "Danny points toward the pavilion. ‘There's a small wood tag at the Wind Post. It belongs to the pavilion, and I can shift it.’ He speaks quietly, then grins at Lee. ‘I won't bring it out until we know what we're playing. A tag won't tell us how many taps to make.’"
        "Danny can shift the pavilion tag once a game is chosen."
        :after #("test-count") :pattern "ask ?thing about the tag")

      (Beat "show-paper" "show-paper" edna.id
        "You ask Edna to open her hand. She lays the paper on the table and holds its curled edge flat. There are words in a small hand, and the tear runs through the last line. ‘I was so sure the whole game was here,’ she says. Lee bends over the paper without touching it."
        "Edna places the torn paper where everyone can read it."
        :after #("ask-danny") :reveal #(#(paper table))
        :pattern "show the paper with ?thing")

      (Beat "read-tear" "read-tear" lee.id
        "You point to the line above the tear. Lee reads aloud, ‘Two taps, then wait.’ They tap twice, stop, and look up. ‘I added one! I thought I knew.’ Edna laughs softly and tries the shorter rhythm. The next line ends at the torn edge; none of them can read the finish."
        "The paper corrects Lee's guess but doesn't give the ending."
        :after #("show-paper") :pattern "read the tear with ?thing")

      (Beat "weigh-games" "weigh-games" edna.id
        "Edna runs a finger along the torn edge. ‘I wanted every bit to be just as it was. But I don't know the ending, and I don't want to pretend I do.’ She looks at you. ‘We could play the middle we found, or make a new game together. Which shall it be?’"
        "The missing ending makes Edna willing to try either game."
        :after #("read-tear") :pattern "weigh the games with ?thing")

      (Beat "choose-old" "choose-old" edna.id
        "‘The remembered middle,’ you say. Edna nods. ‘Two taps and a wait. We'll stop there if the rest won't come.’ Lee agrees to try it without adding a third tap. Danny looks toward the pavilion, ready to bring out the tag. For now it is still at the Wind Post."
        "The group chooses the remembered middle."
        :after #("weigh-games") :group "game-choice"
        :pattern "choose the remembered game with ?thing")

      (Beat "old-fetch" "old-fetch" danny.id
        "Danny goes inside to the Wind Post and returns with the small oval tag. He sets it on the table beside the paper, its plain brown face catching the soft light. ‘There you are,’ he says. Edna looks from the tag to the stone, but nobody has moved it there yet."
        "Danny shifts the actual Wind Post tag onto the table."
        :after #("choose-old") :reveal #(#(marker.id table))
        :pattern "bring the tag for the old game with ?thing")

      (Beat "old-mark" "old-mark" lee.id
        "Lee taps twice and waits, hands held high. You point to the stone. Danny picks up the tag and places it there, while Edna watches the space between the table and the stone. ‘That wait feels familiar,’ she says. Lee keeps their hands still for one more moment, then lets them fall."
        "Danny places the tag on the stone after Lee's two taps."
        :after #("old-fetch") :reveal #(#(marker.id stone))
        :pattern "play the remembered middle with ?thing")

      (Beat "old-end" "old-end" edna.id
        "Edna gives the stone a little nod. ‘Two taps, a wait, and there it is. I still can't tell you the old ending, but I remember that pause.’ Lee asks if they can do it again sometime. ‘Yes,’ she says, ‘and we can leave room for the part I haven't found.’"
        "Edna and Lee finish with the remembered middle."
        :after #("old-mark") :pattern "finish the remembered game with ?thing")

      (Beat "choose-new" "choose-new" edna.id
        "‘Let's make a new one,’ you say. Edna looks at Lee, then gives a quick smile. ‘All right. We know which bit belongs to the paper, so we can give the new game its own turn.’ Lee points to the little mat beside the table. The tag is still at the Wind Post."
        "The group chooses to make a new game."
        :after #("weigh-games") :group "game-choice"
        :pattern "choose a new game with ?thing")

      (Beat "new-fetch" "new-fetch" danny.id
        "Danny goes inside to the Wind Post and returns carrying the small oval tag. He sets it on the table beside the paper. Lee peers at its plain face. ‘It can be the thing we're looking for,’ they say. Danny smiles. ‘Tell me where it goes when you're ready.’"
        "Danny shifts the actual Wind Post tag onto the table."
        :after #("choose-new") :reveal #(#(marker.id table))
        :pattern "bring the tag for the new game with ?thing")

      (Beat "new-mark" "new-mark" lee.id
        "Lee asks you to make a sound for the new game. You give one tap, then point to the mat. ‘One tap means the tag goes there,’ they say. Danny lifts the tag from the table and sets it on the mat. Edna gives one tap of her own, and Lee points to it again."
        "Danny places the tag on the mat for the new game."
        :after #("new-fetch") :reveal #(#(marker.id mat))
        :pattern "play the new signal with ?thing")

      (Beat "new-end" "new-end" edna.id
        "Edna taps once, and Lee points to the tag on the mat. ‘That's ours,’ Edna says. ‘Not the ending I forgot, but I like it.’ Lee asks you to give the next tap, and follows your finger to the mat with a grin. Danny stands beside them, looking pleased with the new game."
        "Edna and Lee finish with their new game."
        :after #("new-mark") :pattern "finish the new game with ?thing")

      (Beat "ask-about-wait" "ask-about-wait" edna.id
        "‘The wait is the part I nearly missed,’ Edna tells you. ‘When Lee first tapped, I listened to the sound and forgot the space after it.’ She holds up a finger, waits a moment, and lowers it. ‘The paper gave us two taps and a wait. It didn't give us the torn line.’"
        "Edna explains what the paper helped her notice."
        :after #("read-tear") :pattern "ask ?thing about the wait")

      (Beat "ask-about-guess" "ask-about-guess" lee.id
        "Lee rubs one hand over the other. ‘I said three because it sounded like a game to me. Then you showed me the line, and there were only two.’ They smile at Edna. ‘I'm glad we looked. We can still use three in another game, if everyone knows it's new.’"
        "Lee explains why they changed the count."
        :after #("read-tear") :pattern "ask ?thing about the guess")
    )
    :rooms [rise.id walk.id post.id]
    :cast {danny.id rise.id edna.id rise.id lee.id rise.id}
    :props {marker.id shelf shelf post.id table rise.id paper edna.id
            stone rise.id mat rise.id}
    :local {
      shelf (Entity "feature" "the keeper shelf" #("shelf")
              "A high shelf at the Wind Post.")
      table (Entity "feature" "the small table" #("table")
              "A small table beside the public path.")
      paper (Entity "feature" "the torn paper" #("paper")
              "A paper with a line about two taps and a torn edge.")
      stone (Entity "feature" "the flat stone" #("stone")
              "A flat stone beside the table.")
      mat (Entity "feature" "the little mat" #("mat")
              "A little mat beside the table.")}
    :fixtures [marker.id shelf table paper stone mat]
    :open-holders {table "on" stone "on" mat "on"}
    :aliases {danny.id #("danny") edna.id #("edna") lee.id #("lee")
              marker.id #("tag" "marker")}
    :answers {"where is the tag" marker-place
              "where is the paper" paper-place
              "how many taps" count-state
              "what does edna want" edna-state
              "what game are they playing" game-state}
    :village v))

(setv common
  #("hear edna begin"
    "ask lee for the middle"
    "test the count with lee"
    "ask danny about the tag"
    "show the paper with edna"
    "read the tear with lee"
    "weigh the games with edna"))

(setv walkthroughs
  {"old-end"
    (+ common #("choose the remembered game with edna"
                "bring the tag for the old game with danny"
                "play the remembered middle with lee"
                "finish the remembered game with edna"))
   "new-end"
    (+ common #("choose a new game with edna"
                "bring the tag for the new game with danny"
                "play the new signal with lee"
                "finish the new game with edna"))})

(setv optional-walkthroughs
  {"old-end"
    (+ common #("ask edna about the wait"
                "ask lee about the guess"
                "choose the remembered game with edna"
                "bring the tag for the old game with danny"
                "play the remembered middle with lee"
                "finish the remembered game with edna"))
   "new-end"
    (+ common #("choose a new game with edna"
                "bring the tag for the new game with danny"
                "play the new signal with lee"
                "ask edna about the wait"
                "ask lee about the guess"
                "finish the new game with edna"))})

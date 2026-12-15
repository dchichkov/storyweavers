"Two endings and a paper hat on Long Paddock."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "hazelcross-25-long-paddock")
      street (v.fact "long-paddock")
      pio (v.fact "pio-kish")
      aki (v.fact "aki-kish")
      hana (v.fact "hana-kish"))

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get aki.fields "pronouns") "they")
             (= (get hana.fields "pronouns") "she")))
(assert (and (in pio.id (aki.targets "parent"))
             (in pio.id (hana.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("hazelcross-25-long-paddock" "long-paddock"
                     "pio-kish" "aki-kish" "hana-kish")
      stand "kish-tale-stand"
      hat "kish-tale-hat"
      middle "kish-tale-middle-saucer"
      moon "kish-tale-moon-saucer"
      bell "kish-tale-bell-saucer"
      pebble "kish-tale-pebble"
      aki-sheet "kish-tale-aki-sheet"
      hana-sheet "kish-tale-hana-sheet")

(defn pebble-place [w]
  (at-item w pebble))

(defn aki-place [w]
  (at-item w aki-sheet))

(defn hana-place [w]
  (at-item w hana-sheet))

(defn audience-choice [w]
  (cond
    (in "choose-moon" w.story) "You slid the pebble to the moon. Aki gets to tell this ending."
    (in "choose-bell" w.story) "You slid the pebble to the bell. Hana gets to tell this ending."
    True "The audience has not chosen an ending."))

(defn pio-mistake [w]
  (cond
    (in "reset-pebble" w.story) "Pio moved the pebble to the moon before anyone chose. Hana stopped him, and he put it back in the middle."
    (in "false-vote" w.story) "Pio moved the pebble to the moon, but the audience has not cast a vote."
    True "Pio has not moved the pebble."))

(defn joke-state [w]
  (if (in "watch-joke" w.story)
    "Pio wore the paper hat. It fell open with THE END showing, and Aki caught his surprise."
    "Pio's paper hat has fallen open with THE END showing. Aki is watching him."))

(defn display-state [w]
  (cond
    (in "moon-finish" w.story) "Aki's folded sheet is on the moon saucer. Hana's sheet is still with her."
    (in "bell-finish" w.story) "Hana's sheet is on the stand. Aki's sheet is still with them."
    (in "show-moon" w.story) "Aki's sheet is on the stand. Hana's sheet is still with her."
    (in "show-bell" w.story) "Hana's sheet is on the stand. Aki's sheet is still with them."
    True "The paper hat is open on the stand. Both ending sheets are still with the people who wrote them."))

(setv story-type
  (connected-story
    "Pio's Hat and the Last Bell"
    street.id
    "Pio's paper hat falls off and opens on a little stand. Inside, in large letters, it says THE END. Aki makes a sound like a bell; Hana tries not to laugh. They have been telling a story outside 25 Long Paddock, but neither has told its ending. Pio looks at the hat as if it has stopped the whole story."
    "Help the audience choose who tells the ending, then hear that ending."
    {"moon-finish" #("moon-ending" "The folded moon ending stays beside the pebble.")
     "bell-finish" #("bell-ending" "The bell ending stays open on the stand.")}
    #(
      (Beat "watch-joke" "watch-joke" aki.id
        "Aki rings an imaginary bell with one finger. ‘Pio, your hat says the story is over.’ Pio looks up at his bare head, then down at the paper. Hana finally laughs. Aki admits they wrote THE END inside the hat as a joke; they thought Pio would find it when he took the hat off, not when it fell."
        "Aki's paper hat joke surprised Pio."
        :pattern "watch the surprise with ?thing")

      (Beat "hana-reply" "answer-hat" hana.id
        "‘You can't stop there,’ Hana says. ‘The bell is still lost.’ She taps the stand beside the open hat. Aki has a folded ending sheet in their hand; Hana holds another. Pio gives a warm little bow to the hat. ‘Then the hat is wrong. We have two endings and only one audience just now.’"
        "Hana wants the story to continue."
        :after #("watch-joke") :pattern "answer the hat with ?thing")

      (Beat "false-vote" "guess-ending" pio.id
        "Pio spots the blue pebble in the middle saucer. ‘That must mean the moon,’ he says, and slides it onto the moon saucer. Aki opens their mouth and begins, ‘Under the moon—’ Hana raises a hand. Pio has made a guess look like a vote, and Aki has nearly given away their first line before anyone has chosen."
        "Pio moved the pebble to the moon without a vote."
        :after #("hana-reply")
        :reveal #(#(pebble moon))
        :pattern "let ?thing guess the ending")

      (Beat "call-out" "question-guess" hana.id
        "‘Wait. Who moved that?’ Hana asks. Pio holds up his hand. She points at the visitor, then at the pebble. ‘Our audience didn't choose it. You did.’ Aki closes their mouth and keeps their sheet folded. Pio looks from the moon saucer to you, and the quick smile goes off his face for a moment."
        "Hana noticed that Pio's guess was not a vote."
        :after #("false-vote") :pattern "question the guess with ?thing")

      (Beat "reset-pebble" "restore-pebble" pio.id
        "‘I wanted to help, and I got ahead of you,’ Pio says. He slides the pebble from the moon saucer back into the middle one. It makes a small click against the side. ‘There. I won't call that a choice.’ Aki lets out a breath. Hana asks the visitor to stay; she still wants a real answer."
        "Pio returned the pebble to the middle."
        :after #("call-out")
        :reveal #(#(pebble middle))
        :pattern "restore the pebble with ?thing")

      (Beat "shape-choice" "explain-saucers" aki.id
        "Aki points to the little moon drawn on one saucer and the bell on the other. ‘Mine has someone listening for the bell. Hana's has someone carrying it.’ Their voice is soft, but the words are clear. ‘The pebble can go on either picture. It doesn't have to stay there forever; it chooses today's ending.’"
        "Aki explained what the two pictures mean."
        :after #("reset-pebble") :pattern "hear the pictures from ?thing")

      (Beat "invite-vote" "invite-vote" pio.id
        "Pio moves his hands behind his back and steps away from the saucer and the two beside it. ‘This time, you move it,’ he says. The pebble is small enough to slide with a fingertip. Hana and Aki watch from either side of the stand, each with a folded sheet. The open hat still says THE END, although nobody is paying it much attention now."
        "Pio invited the visitor to choose with the pebble."
        :after #("shape-choice") :pattern "accept the audience place from ?thing")

      (Beat "aki-wish" "hear-aki-wish" aki.id
        "‘I like the quiet bit before a sound,’ Aki says. ‘In my ending, the person stops looking and listens. It isn't magic. The bell is close enough to hear, if the person gives it time.’ They touch the edge of their sheet. ‘Hana says that takes too long. I think a long wait can be the best part.’"
        "Aki described their wish for a quiet ending."
        :after #("hana-reply") :pattern "hear the quiet idea from ?thing")

      (Beat "hana-wish" "hear-hana-wish" hana.id
        "Hana gives a quick shake of her head. ‘My bell has been waiting long enough. I want somebody to pick it up and bring it home.’ She makes a carrying motion with both hands. ‘Aki can have all the quiet they like in another story. In this one I want the door to open and the bell to arrive.’"
        "Hana described her wish for an ending with movement."
        :after #("hana-reply") :pattern "hear the home idea from ?thing")

      (Beat "hat-history" "hear-hat-history" pio.id
        "Pio turns the open hat so you can see the large letters. ‘I thought Aki had made me a fine new hat. I even asked whether it looked good on me.’ He gives Aki a look as if it is a very important matter, but only for a moment. ‘It seems I was wearing the last page of the story on my head all along.’"
        "Pio recalled wearing Aki's joke."
        :after #("watch-joke") :pattern "hear the hat history from ?thing")

      (Beat "sound-trial" "try-bell-sound" hana.id
        "Hana makes a low bell sound, long and round. Aki answers with a much smaller, higher one. Pio puts a hand to his ear. ‘I could hear both,’ he says. Hana tries the small sound and laughs when it comes out as a squeak. ‘All right, perhaps a little bell doesn't have to make a big noise.’"
        "Hana tried Aki's small bell sound."
        :after #("hana-reply") :pattern "try the bell sound with ?thing")

      (Beat "first-line" "recall-first-line" aki.id
        "‘I nearly said more than I meant to,’ Aki says. ‘Pio moved the pebble and I started with “Under the moon.” Then Hana stopped us.’ They smile at her. ‘I was ready to tell it so quickly that I didn't notice who had moved the pebble. Next time I'll look at the audience as well as the saucer.’"
        "Aki remembered nearly starting on Pio's mistaken cue."
        :after #("call-out") :pattern "recall the first line with ?thing")

      (Beat "story-origin" "hear-story-origin" pio.id
        "Pio says the story began with a bell that fell out of a bag. ‘Aki heard it in their part; Hana had a passerby find it in hers. I kept asking what happened next, and they each wrote an answer.’ He smiles at the two sheets. ‘I didn't expect a hat to become part of the performance.’"
        "Pio described how the bell story began."
        :after #("hana-reply") :pattern "hear the story beginning from ?thing")

      (Beat "choose-moon" "slide-moon" pebble
        "You slide the blue pebble from the middle saucer onto the moon. It clicks against the painted edge. Aki looks at you, then at Hana, waiting long enough to be sure this time. ‘The listening ending,’ they say. Hana gives a small nod and keeps her own sheet folded. Aki has not put their sheet on the stand yet."
        "The audience chose Aki's ending."
        :after #("invite-vote") :group "ending-choice"
        :reveal #(#(pebble moon))
        :pattern "slide ?thing to the moon")

      (Beat "show-moon" "open-moon-sheet" aki.id
        "Aki unfolds their sheet and lays it on the stand beside the paper hat. The fold runs through a little drawing of a bell. ‘I made the picture too small,’ they say, leaning close to it. Hana looks over their shoulder. ‘No, that fits. Your bell is the one that wants people to listen.’ Aki smooths the paper flat."
        "Aki placed their ending sheet on the stand."
        :after #("choose-moon")
        :reveal #(#(aki-sheet stand))
        :pattern "open the moon sheet with ?thing")

      (Beat "read-moon" "read-moon" aki.id
        "‘Under the moon,’ Aki begins again, ‘the person stopped searching and listened. A tiny bell sounded from the grass. They followed it slowly, until they found the bag with the bell caught in its handle.’ Aki gives the small sound once more. Pio listens with his head tipped to one side. Hana keeps her hands still."
        "Aki told the listening ending."
        :after #("show-moon") :pattern "hear the moon ending from ?thing")

      (Beat "moon-finish" "fold-moon" aki.id
        "Aki folds the sheet along its old crease and sets it on the moon saucer beside the pebble. ‘I thought someone might want the faster ending,’ they say. Hana smiles. ‘I did. But I heard your little bell.’ Pio lifts the paper hat from the stand just enough to read its letters again, then lets it rest."
        "Aki left the folded listening ending on the moon saucer."
        :after #("read-moon")
        :reveal #(#(aki-sheet moon))
        :pattern "fold the moon ending with ?thing")

      (Beat "choose-bell" "slide-bell" pebble
        "You slide the blue pebble from the middle saucer onto the bell. It clicks against the painted edge. Hana looks at your hand before she reaches for her folded sheet. ‘The carrying ending,’ she says. Aki nods and keeps their own sheet folded. Hana has not put her sheet on the stand yet, and Pio keeps his hands behind his back."
        "The audience chose Hana's ending."
        :after #("invite-vote") :group "ending-choice"
        :reveal #(#(pebble bell))
        :pattern "slide ?thing to the bell")

      (Beat "show-bell" "open-bell-sheet" hana.id
        "Hana opens her sheet on the stand beside the paper hat. Her drawing shows a large bell with a handle tied around it. ‘I made it too big,’ she says. Aki leans in. ‘That fits. Yours is the bell that wants to be carried.’ Hana presses the sheet flat with the side of her hand and gives Aki a smile."
        "Hana placed her ending sheet on the stand."
        :after #("choose-bell")
        :reveal #(#(hana-sheet stand))
        :pattern "open the bell sheet with ?thing")

      (Beat "read-bell" "read-bell" hana.id
        "‘A passerby saw the bell in the grass,’ Hana reads. ‘She lifted it by the bag handle and carried both to the door. The door opened, and the bell rang before she could knock.’ Hana gives a bright, low ring. Pio jumps a little at the sound. Aki laughs and rings their small imaginary bell in answer."
        "Hana told the carrying ending."
        :after #("show-bell") :pattern "hear the bell ending from ?thing")

      (Beat "bell-finish" "leave-bell-sheet" hana.id
        "Hana leaves her sheet open on the stand, with its big bell facing the audience. ‘I thought you'd pick the quiet one,’ she tells the visitor. Aki looks at the drawing. ‘I wanted to know how she got it home.’ Pio lifts the paper hat just enough to read THE END again, then lets it rest beside Hana's page."
        "Hana left the carrying ending open on the stand."
        :after #("read-bell")
        :pattern "leave the bell ending with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {pio.id street.id aki.id street.id hana.id street.id}
    :props {stand street.id
            hat stand
            middle street.id
            moon street.id
            bell street.id
            pebble middle
            aki-sheet aki.id
            hana-sheet hana.id}
    :local {stand (Entity "feature" "the little stand" #("stand")
                    "A low stand with room for a sheet of paper.")
            hat (Entity "feature" "the paper hat" #("hat")
                  "The paper hat is open. Inside it says THE END.")
            middle (Entity "feature" "the middle saucer" #("middle saucer")
                     "A plain saucer between two painted ones.")
            moon (Entity "feature" "the moon saucer" #("moon saucer")
                   "A little moon is painted on this saucer.")
            bell (Entity "feature" "the bell saucer" #("bell saucer")
                   "A little bell is painted on this saucer.")
            pebble (Entity "feature" "the story pebble" #("pebble")
                     "A smooth blue pebble, small enough to slide with a fingertip.")
            aki-sheet (Entity "feature" "Aki's ending sheet" #("aki sheet")
                        "A sheet with a small drawing of a bell.")
            hana-sheet (Entity "feature" "Hana's ending sheet" #("hana sheet")
                         "A sheet with a large drawing of a bell.")}
    :details {street.id "The paved walk along Long Paddock is open to the soft air. The little stand and a saucer with two more beside it are outside, near 25 Long Paddock."}
    :aliases {pio.id #("pio") aki.id #("aki") hana.id #("hana")}
    :fixtures [stand hat middle moon bell pebble aki-sheet hana-sheet]
    :open-holders {stand "on" middle "on" moon "on" bell "on"}
    :answers {"where is the story pebble" pebble-place
              "where is akis ending sheet" aki-place
              "where is hanas ending sheet" hana-place
              "which ending did the audience choose" audience-choice
              "what did pio do with the pebble" pio-mistake
              "what happened to the hat" joke-state
              "what is on the stand" display-state}
    :village v))

(setv common
  #("watch the surprise with aki"
    "answer the hat with hana"
    "where is the story pebble"
    "let pio guess the ending"
    "where is the story pebble"
    "question the guess with hana"
    "where is the story pebble"
    "restore the pebble with pio"
    "where is the story pebble"
    "hear the pictures from aki"
    "accept the audience place from pio"))

(setv moon-route
  #("where is the story pebble"
    "slide pebble to the moon"
    "where is the story pebble"
    "where is akis ending sheet"
    "open the moon sheet with aki"
    "where is akis ending sheet"
    "hear the moon ending from aki"
    "where is akis ending sheet"
    "fold the moon ending with aki"
    "where is akis ending sheet"))

(setv bell-route
  #("where is the story pebble"
    "slide pebble to the bell"
    "where is the story pebble"
    "where is hanas ending sheet"
    "open the bell sheet with hana"
    "where is hanas ending sheet"
    "hear the bell ending from hana"
    "leave the bell ending with hana"
    "where is hanas ending sheet"))

(setv extra-talk
  #("hear the quiet idea from aki"
    "hear the home idea from hana"
    "hear the hat history from pio"
    "try the bell sound with hana"
    "recall the first line with aki"
    "hear the story beginning from pio"))

(setv walkthroughs
  {"moon-finish" (+ common moon-route)
   "bell-finish" (+ common bell-route)})

(setv optional-walkthroughs
  {"moon-finish" (+ common extra-talk moon-route)
   "bell-finish" (+ common extra-talk bell-route)})

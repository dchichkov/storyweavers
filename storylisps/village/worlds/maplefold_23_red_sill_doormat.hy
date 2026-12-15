"An arrow on paper is mistaken for a mark on a doormat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-23-red-sill-doormat")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      tom (v.fact "tom-soto")
      paper "arrow-rumor-paper"
      pebble "arrow-rumor-pebble"
      patch "arrow-rumor-patch"
      board "arrow-rumor-board"
      tray "arrow-rumor-tray")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "owner") home.id))
(assert (not (mat.allowed? "shift" moss.id)))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get tom.fields "pronouns") "he")
             (in rin.id (moss.targets "child"))))

(setv entry-room street.id
      anchor-facts #("maplefold-23-red-sill-doormat"
                     "maplefold-23-red-sill" "red-sill"
                     "moss-dan" "rin-dan" "tom-soto"))

(defn paper-place [w]
  (at-item w paper))

(defn pebble-place [w]
  (at-item w pebble))

(defn mat-place [w]
  "The 23 Red Sill doormat is inside the home. Nobody has moved it during this visit.")

(defn rumor-state [w]
  (cond
    (in "test-arrow" w.story)
    "Tom now knows that Rin saw the arrow on paper, not on the mat. He cannot say that the mat has an arrow."
    (in "rin-view" w.story)
    "Rin has said the arrow was on paper. Tom has not yet tested how he made the mistake."
    (in "trace-source" w.story)
    "Tom heard Rin say something about an arrow and the door. He has not yet asked what Rin actually saw."
    True
    "Tom said that an arrow on the doormat invited everyone inside. He has not yet explained where he heard it."))

(defn promise-state [w]
  (cond
    (in "recall-promise" w.story)
    "Moss promised Rin not to move Rin's paper until Rin chose what to do with it. Rin can choose who moves it."
    (in "try-paper" w.story)
    "Rin stopped you moving their paper. They have not yet explained the promise."
    True
    "Rin's paper is under a pebble. Rin has not agreed to anyone moving it."))

(defn witness-state [w]
  (cond
    (in "moss-view" w.story)
    "Earlier, inside, Moss saw the plain doormat. From the street they cannot see it now. Rin saw an arrow on paper outside; Tom repeated what he thought Rin meant."
    (in "rin-view" w.story)
    "Rin saw an arrow on paper outside. Tom heard Rin's words, but he did not see an arrow on the mat."
    (in "trace-source" w.story)
    "Tom heard Rin speak about an arrow. What Rin saw has not yet been settled."
    True
    "Tom has repeated a story about the mat. It is not yet clear what anyone saw."))

(defn choice-state [w]
  (cond
    (in "show-end" w.story) "Rin chose to show the paper; you placed it on the board."
    (in "keep-end" w.story) "Rin chose to keep the paper; they picked it up themselves."
    (in "slide-paper" w.story) "Rin chose to show the paper, and you slid it onto the board."
    (in "lift-paper" w.story) "Rin chose to keep the paper and picked it up."
    (in "choose-show" w.story) "Rin chose the board and agreed that you may slide the paper there. It has not moved yet."
    (in "choose-keep" w.story) "Rin chose to pick up the paper themselves. It has not moved yet."
    (in "weigh-ways" w.story) "Rin is deciding between showing the paper on the board and keeping it in their hand."
    True "Rin has not chosen where their paper will go."))

(setv story-type
 (connected-story
  "Rin's Arrow and the Round Pebble"
  street.id
  "‘An arrow on the doormat means everyone can go in!’ Tom calls on Red Sill. Rin says, ‘No, wait!’ A paper with a drawn arrow lies on the paving, held by a round pebble. Moss comes over to hear them. Tom has brought a small board and tray outside. The door of 23 Red Sill is shut; its doormat is inside."
  "Find out what each person saw, then help Rin decide what happens to their paper."
  {"show-end" #("arrow-on-board" "The paper stays on the board, where its arrow can be seen.")
   "keep-end" #("arrow-in-hand" "Rin holds the paper, and the board stays clear.")}
  #(
   (Beat "try-paper" "try-paper" rin.id
    "You reach toward the paper. Rin steps in front of it and says, ‘Please don't slide it yet.’ Your fingers stop short of the pebble. Tom opens his mouth, then shuts it again. Moss waits beside Rin rather than moving the paper for them. Rin looks at the arrow and takes a breath. The paper and the pebble are exactly where they were."
    "Rin stopped the first attempt to move their paper."
    :pattern "try to slide paper with ?thing")
   (Beat "repeat-rumor" "repeat-rumor" tom.id
    "Tom rubs his chin. ‘I said there was an arrow on the mat, pointing people in. I thought it was a welcome.’ His bright voice drops. He had been ready to tell the next person on the street, too. Rin shakes their head so hard that their hair swings. Moss asks Tom to tell you where his story began."
    "Tom repeated his claim about an arrow on the mat."
    :after #("try-paper") :pattern "hear the rumor from ?thing")
   (Beat "trace-source" "trace-source" tom.id
    "‘Rin said, “The arrow points to the door,”’ Tom says. ‘I heard “mat” a moment later. I put the two together.’ He was out on the street and did not go into the house. He did not see the mat. ‘I was so sure of my story that I forgot to ask what the arrow was on.’ Rin points down at the paving."
    "Tom identified Rin's words as the source of his guess."
    :after #("repeat-rumor") :pattern "trace the words with ?thing")
   (Beat "rin-view" "rin-view" rin.id
    "Rin crouches beside the paper without touching it. ‘I drew that arrow. I said it points to our door because I was standing here.’ The line points across the paving toward 23 Red Sill. ‘Then I asked Moss about the mat. I didn't draw on it.’ Rin looks up at Tom. ‘You heard my words, but you didn't see my picture.’"
    "Rin identified the arrow they drew on their paper."
    :after #("trace-source") :pattern "follow the arrow with ?thing")
   (Beat "moss-view" "moss-view" moss.id
    "Moss speaks in a low voice. ‘Earlier, when I was inside, I saw our cream coir mat. Its face was plain. Rin asked me if it had an arrow, and I said no.’ From the street Moss cannot see the mat now; the door is shut. They look at the paper instead. ‘That arrow is the one Rin showed Tom.’"
    "Moss distinguished their earlier view of the mat from the paper outside."
    :after #("rin-view") :pattern "compare the mat with ?thing")
   (Beat "recall-promise" "recall-promise" rin.id
    "Rin puts a hand over their mouth, thinking. ‘You promised, Moss. You said you wouldn't move my paper until I chose.’ Moss nods. ‘I did. I can ask, and you can choose who moves it.’ Rin's shoulders drop. ‘I stopped you because I hadn't chosen yet,’ they tell you. The pebble still holds the paper against the paving."
    "Moss remembered their promise to let Rin choose before moving the paper."
    :after #("moss-view") :pattern "recall the promise with ?thing")
   (Beat "test-arrow" "test-arrow" tom.id
    "Tom stands where he was when he heard Rin. From there he can see the arrow on the paper and the shut door beyond it. ‘I heard two things and made them one,’ he says. ‘The arrow points that way because of where the paper is. It isn't a sign on the mat.’ Rin smiles. ‘And I didn't say everyone could go in.’"
    "Tom tested his guess and corrected what he had said."
    :after #("recall-promise") :pattern "test the arrow with ?thing")
   (Beat "move-pebble" "move-pebble" moss.id
    "‘May I take the pebble off?’ Moss asks. Rin says yes and holds the paper's edge with one finger. Moss lifts the round pebble and sets it in Tom's small tray. It makes a soft click. The paper stays on the paving. ‘You can choose about the paper separately,’ Moss says. Rin lifts their finger; the air is still."
    "With Rin's agreement, Moss moved the pebble into the tray."
    :after #("test-arrow")
    :reveal #(#(pebble tray))
    :pattern "lift the pebble with ?thing")
   (Beat "weigh-ways" "weigh-ways" rin.id
    "Rin looks from the paper to Tom's low board. ‘I could let you slide it onto the board so Tom can show the arrow when he tells the story right. Or I could pick it up and keep it.’ Tom says he can explain without the picture if Rin prefers. Moss waits. Neither choice has moved the paper yet."
    "Rin considered showing the paper or keeping it."
    :after #("move-pebble") :pattern "weigh the paper plans with ?thing")

   (Beat "choose-show" "choose-show" rin.id
    "‘The board,’ Rin says. ‘You can slide my paper onto it. Please keep the arrow facing up.’ Tom puts his hands behind his back and gives you room beside the paving. Moss asks Rin whether they want to do it instead. Rin shakes their head. The paper is still on the patch; agreeing has not moved it."
    "Rin chose the board and agreed to let the visitor move the paper."
    :after #("weigh-ways") :group "paper-choice"
    :pattern "choose to show the arrow with ?thing")
   (Beat "slide-paper" "slide-paper" paper
    "You slip your fingers under the edge and slide Rin's paper from the paving onto the flat board. The arrow stays face up. It points across the board now, not toward the door. Rin watches the line turn with the paper. ‘That's funny,’ they say. Tom leans over the board and follows the arrow with his eyes."
    "The visitor moved Rin's paper from the paving onto the board."
    :after #("choose-show") :reveal #(#(paper board))
    :pattern "slide ?thing onto the board")
   (Beat "show-reading" "show-reading" tom.id
    "Tom points beside the paper, not on it. ‘Now the arrow points across my board. If I only repeat the direction, someone could think it means something new.’ Rin laughs. ‘It's just my arrow.’ Tom tries again: ‘Rin drew an arrow on paper. I thought it was on the mat, but I was wrong.’ Moss gives him a quick smile."
    "Tom practiced telling the story with the paper visible."
    :after #("slide-paper") :pattern "read the arrow with ?thing")
   (Beat "show-end" "show-end" moss.id
    "Moss rests a hand on the edge of the board. ‘Rin, is this where you want it for now?’ Rin nods. Tom leaves the paper face up, and the pebble stays in the tray. ‘I'll tell people what I actually heard,’ he says. Rin points along the drawn line once more, pleased to see it leading across the board."
    "Rin left the paper visible on the board."
    :after #("show-reading") :pattern "leave the arrow showing with ?thing")

   (Beat "choose-keep" "choose-keep" rin.id
    "‘I'll keep it,’ Rin says. ‘I want to pick it up myself.’ Tom nods and steps away from the paper. Moss does not reach for it. Rin bends their knees, then pauses to make sure the pebble is clear. The paper remains on the paving while Rin decides where to put their fingers. The board is still empty."
    "Rin chose to pick up and keep their own paper."
    :after #("weigh-ways") :group "paper-choice"
    :pattern "choose to keep the arrow with ?thing")
   (Beat "lift-paper" "lift-paper" rin.id
    "Rin catches a corner of the paper and lifts it from the paving. They hold it close against their coat, with the arrow turned inward. Tom cannot read it there, and the patch is clear. ‘I can carry it,’ Rin says. Moss moves their own hands away and lets Rin get a comfortable grip. The board remains empty."
    "Rin picked up the paper and holds it against their coat."
    :after #("choose-keep") :reveal #(#(paper rin.id))
    :pattern "let ?thing lift the paper")
   (Beat "keep-reading" "keep-reading" tom.id
    "Tom looks at the clear patch, then at Rin. ‘I don't need to see your picture again to say I made a mistake.’ He tries the words slowly: ‘Rin drew an arrow on paper. I heard them ask about the mat and joined the two things in my head.’ Rin keeps the paper against their coat and says, ‘That's right.’"
    "Tom practiced correcting the story without seeing the paper."
    :after #("lift-paper") :pattern "tell the corrected story with ?thing")
   (Beat "keep-end" "keep-end" rin.id
    "Rin holds the paper a little higher, still with the arrow against their coat. ‘I might show it another time,’ they say. ‘Not now.’ Moss says they can ask again another day, and Rin can answer then. Tom picks up his empty board by one edge, ready to carry it when he leaves. Rin keeps the paper in their hand."
    "Rin kept the paper; the board was not used to display it."
    :after #("keep-reading") :pattern "finish with the paper held by ?thing")

   (Beat "tom-words" "tom-words" tom.id
    "‘I remember the word mat because I was thinking about muddy boots,’ Tom says. ‘That part is mine, not something Rin said about the arrow.’ He makes a little space between his hands. ‘There was a pause between their two sentences. I filled it in without noticing.’ He looks toward Rin. ‘Next time I'll ask before I fill a pause.’"
    "Tom explained how he joined Rin's separate words."
    :after #("trace-source") :pattern "ask ?thing about the pause")
   (Beat "rin-drawing" "rin-drawing" rin.id
    "Rin draws an arrow in the air with one finger. ‘A long line and a point. I wanted to see if it could point at our door from the street.’ They turn their hand and the air arrow points along the pavement instead. ‘It can point somewhere else if I turn it.’ Tom copies the gesture, then lets Rin finish."
    "Rin explained the arrow they drew."
    :after #("rin-view") :pattern "ask ?thing about the drawing")
   (Beat "moss-mat" "moss-mat" moss.id
    "Moss describes the mat they saw earlier: cream, oval, with a plain face and gray trim. ‘It's for wiping feet,’ they say. ‘I didn't see a mark on it.’ They glance at the shut door but do not claim to see through it. ‘The paper and the mat are two different things, even when someone talks about both in one breath.’"
    "Moss described their earlier view of the doormat."
    :after #("moss-view") :pattern "ask ?thing about the plain mat")
   (Beat "rin-promise" "rin-promise" rin.id
    "‘I wanted time to decide if my drawing was finished,’ Rin says. ‘Moss said they would ask me before moving it. I remembered that when you reached for it.’ Moss answers, ‘I'm glad you told us to stop.’ Rin points at their own hand. ‘I can say who helps. I can also do it myself.’ Tom listens without filling in the pause."
    "Rin explained why the promise mattered to them."
    :after #("recall-promise") :pattern "ask ?thing why the promise mattered")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {moss.id street.id rin.id street.id tom.id street.id}
  :props {mat.id home.id
          paper patch pebble paper patch street.id
          board street.id tray street.id}
  :local {paper (Entity "feature" "arrow paper" #("paper")
                  "A piece of paper with a drawn arrow on one face.")
          pebble (Entity "feature" "round pebble" #("pebble")
                   "A small round pebble.")
          patch (Entity "feature" "paving patch" #("patch")
                  "A flat patch of public paving.")
          board (Entity "feature" "display board" #("board")
                  "Tom's low board has a flat face.")
          tray (Entity "feature" "small tray" #("tray")
                 "Tom's small tray has room for a pebble.")}
  :details {mat.id "The cream coir doormat has gray trim and a plain face."}
  :aliases {moss.id #("moss") rin.id #("rin") tom.id #("tom")
            mat.id #("doormat" "mat")}
  :fixtures [mat.id paper pebble patch board tray]
  :open-holders {patch "on" paper "on" board "on" tray "in"}
  :answers {"where is the paper" paper-place
            "where is the pebble" pebble-place
            "where is the mat" mat-place
            "what did tom say" rumor-state
            "what was the promise" promise-state
            "what did each person see" witness-state
            "what did rin choose" choice-state}
  :village v))

(setv common
  #("try to slide paper with rin"
    "hear the rumor from tom"
    "trace the words with tom"
    "follow the arrow with rin"
    "compare the mat with moss"
    "recall the promise with rin"
    "test the arrow with tom"
    "where is the pebble"
    "lift the pebble with moss"
    "where is the pebble"
    "weigh the paper plans with rin"
    "where is the paper"))

(setv walkthroughs
  {"show-end"
   (+ common
      #("choose to show the arrow with rin"
        "where is the paper"
        "slide arrow paper onto the board"
        "where is the paper"
        "read the arrow with tom"
        "leave the arrow showing with moss"))
   "keep-end"
   (+ common
      #("choose to keep the arrow with rin"
        "where is the paper"
        "let rin lift the paper"
        "where is the paper"
        "tell the corrected story with tom"
        "finish with the paper held by rin"))})

(setv optional-walkthroughs
  {"show-end"
   (+ common
      #("ask tom about the pause"
        "ask rin about the drawing"
        "ask moss about the plain mat"
        "ask rin why the promise mattered"
        "choose to show the arrow with rin"
        "where is the paper"
        "slide arrow paper onto the board"
        "where is the paper"
        "read the arrow with tom"
        "leave the arrow showing with moss"))
   "keep-end"
   (+ common
      #("ask tom about the pause"
        "ask rin about the drawing"
        "ask moss about the plain mat"
        "ask rin why the promise mattered"
        "choose to keep the arrow with rin"
        "where is the paper"
        "let rin lift the paper"
        "where is the paper"
        "tell the corrected story with tom"
        "finish with the paper held by rin"))})

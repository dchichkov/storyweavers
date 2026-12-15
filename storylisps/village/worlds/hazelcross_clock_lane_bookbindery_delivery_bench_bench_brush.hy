"A missed knock outside the bookbindery."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "clock-lane-bookbindery-delivery-bench-bench-brush")
      shop (v.fact "clock-lane-bookbindery")
      bench (v.fact "clock-lane-bookbindery-delivery-bench")
      street (v.fact "hazel-crescent")
      lena (v.fact "lena-vega")
      huw (v.fact "huw-lang")
      ruth (v.fact "ruth-lang"))

(assert (= (brush.one "owner") shop.id))
(assert (and (= (brush.one "kept-at") bench.id)
             (= (brush.attribute "base") "wood")))
(assert (and (brush.allowed? "shift" lena.id)
             (brush.allowed? "lend" lena.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (get bench.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")
             (= (get ruth.fields "pronouns") "she")
             (= (huw.one "works-at") shop.id)))

(setv entry-room street.id
      anchor-facts #("clock-lane-bookbindery-delivery-bench-bench-brush"
                     "clock-lane-bookbindery"
                     "clock-lane-bookbindery-delivery-bench"
                     "hazel-crescent"
                     "lena-vega"
                     "huw-lang"
                     "ruth-lang")
      tray "brush-cue-tray"
      board "brush-cue-board"
      card "brush-cue-card"
      tin "brush-cue-tin"
      parcel "brush-cue-parcel")

(defn brush-place [w]
  (at-item w brush.id))

(defn card-place [w]
  (at-item w card))

(defn tin-place [w]
  (at-item w tin))

(defn parcel-place [w]
  (at-item w parcel))

(defn knock-state [w]
  (cond
    (in "try-knock" w.story)
    "Huw tapped the board with the brush, but Ruth missed the sound when a cart passed. She saw his hand afterward, not the tap itself."
    (in "trace-knock" w.story)
    "Huw described the familiar tap, but they haven't tried it here yet."
    True
    "Ruth says she missed the familiar knock. Huw hasn't yet shown you how he makes it."))

(defn cue-state [w]
  (cond
    (in "place-card" w.story)
    "Ruth chose the card, and you set it on the board. The tin is still on the tray."
    (in "place-tin" w.story)
    "Ruth chose the tin, and you set it on the board. The card is still on the tray."
    (in "choose-card" w.story)
    "Ruth chose the card. It is still on the tray until someone moves it."
    (in "choose-tin" w.story)
    "Ruth chose the tin. It is still on the tray until someone moves it."
    True
    "Ruth hasn't chosen a new cue."))

(defn waiting-state [w]
  (cond
    (or (in "card-delivery" w.story) (in "tin-delivery" w.story))
    "Huw has set Ruth's wrapped book on the tray. She can see it there."
    (in "hear-ruth" w.story)
    "Ruth is waiting for Huw to set her wrapped book on the outside tray."
    True
    "Ruth is waiting outside the bookbindery; she hasn't told you what she wants yet."))

(setv story-type
  (connected-story
    "Ruth and the Knock That Went Missing"
    street.id
    "A cart rattles past on Hazel Crescent. Ruth turns toward the bookbindery just as Huw lowers his hand. ‘Did you do it?’ she calls. Huw looks surprised; he thought she had heard his knock. A packing tray and a low wooden board stand outside, with a red card and a small tin on the tray. Lena is beside them, watching Ruth."
    "Help Ruth and Huw find a cue for the book waiting to come outside."
    {"card-end" #("card-cue" "The red card stays on the board beside Ruth's book.")
     "tin-end" #("tin-cue" "The tin stays on the board beside Ruth's book.")}
    #(
      (Beat "hear-ruth" "hear-ruth" ruth.id
        "Ruth points at the tray. ‘Dad said he'd tap when my book was ready to come out. I was listening, but the cart went clatter, clatter, and I didn't hear him.’ She wants to see the wrapped book before they walk on. ‘I don't want to stand with my face at the window all day. It makes my nose cold.’"
        "Ruth explained what she missed and what she wants."
        :pattern "ask ?thing what she missed")

      (Beat "trace-knock" "trace-knock" huw.id
        "Huw touches the board with one finger. ‘I usually tap here with the wooden back of the little bench brush. Two taps, then I bring the book out.’ He thought the sound would carry over the street, and he is sorry he assumed Ruth had heard. The board gives a dry little click under his finger, much smaller than the rattle of the cart."
        "Huw described the familiar two taps."
        :after #("hear-ruth") :pattern "trace the knock with ?thing")

      (Beat "brush-plan" "brush-plan" lena.id
        "Lena looks through the wide window toward the workshop. ‘The brush belongs to the bookbindery. I can bring it out for a moment, if Huw is ready to try again.’ Huw nods. She wants to find out what Ruth can notice from where she is waiting, not just make a louder guess. The brush is still inside for now."
        "Lena offered to bring the bookbindery brush."
        :after #("trace-knock") :pattern "ask ?thing about the brush")

      (Beat "bring-brush" "bring-brush" lena.id
        "Lena goes into the bookbindery and returns with the small red brush. Its wooden back fits in her hand; the gray trim is dull in the soft light. ‘Here it is,’ she says, keeping hold of it. Huw points out the rounded back he uses for the tap. Ruth stands a little way from the board and waits for the sound."
        "Lena brought the actual bench brush outside and holds it."
        :after #("brush-plan") :reveal #(#(brush.id lena.id))
        :pattern "ask ?thing to bring the brush")

      (Beat "try-knock" "try-knock" huw.id
        "Lena taps the board twice with the back of the brush while Huw watches. At the same moment another cart rolls by with a great wooden rattle. Ruth looks toward the street, then back at them. ‘Was that it?’ she asks. Huw had expected the taps to be easy to hear. He laughs once, then admits the cart covered them."
        "The cart covered the trial taps; Ruth missed them."
        :after #("bring-brush") :pattern "test the knock with ?thing")

      (Beat "rest-brush" "rest-brush" lena.id
        "Lena lays the brush on the packing tray, away from the card and tin. The wood gives a soft click as she lets it rest. ‘It is good for sweeping,’ she says, ‘but it doesn't have to do every job in the village.’ Huw smiles. Ruth reaches toward the card, then waits; she wants to hear what else might work first."
        "Lena put the brush on the outside tray."
        :after #("try-knock") :reveal #(#(brush.id tray))
        :pattern "rest the brush with ?thing")

      (Beat "compare-cues" "compare-cues" ruth.id
        "Ruth holds up two fingers. ‘A red card I can see, or a tin I can hear?’ Huw says the board can hold either one. Lena suggests Ruth try looking from her waiting place before deciding. Ruth glances at the red card, then listens to a finger tapping the tin without moving it. ‘Both are different from the brush,’ she says."
        "Ruth compared a sight cue with a sound cue."
        :after #("rest-brush") :pattern "compare the cues with ?thing")

      (Beat "choose-card" "choose-card" ruth.id
        "Ruth points to the red card. ‘I want the one I can see. If a cart comes, it can't make the red go away.’ Huw says he can set the card up when the book is ready. Lena asks you to help with the first try. Ruth has chosen the card, but it is still lying on the tray."
        "Ruth chose a sight cue; the card has not moved."
        :after #("compare-cues") :group "cue-choice"
        :pattern "choose the card with ?thing")

      (Beat "place-card" "place-card" lena.id
        "You lift the red card from the tray and set it on the flat top of the board. Lena steadies the board while you let go. The card stands against a small wooden back, with its red face toward Ruth's waiting place. The tin stays on the tray. Ruth takes two steps away and turns to look at your work."
        "The visitor moved the red card onto the board."
        :after #("choose-card") :reveal #(#(card board))
        :pattern "raise the card with ?thing")

      (Beat "see-card" "see-card" ruth.id
        "Ruth looks from the edge of the path. ‘I can see the red bit from here!’ She turns her head away, then looks back and finds it again. Huw asks whether the board is too low. ‘Not for me,’ she says. Lena notices that the brush is still on the tray and leaves it there while they try the signal."
        "Ruth found the card from her waiting place."
        :after #("place-card") :pattern "check the card with ?thing")

      (Beat "card-delivery" "card-delivery" huw.id
        "Huw brings out the wrapped book he has been holding and sets it on the tray beside the brush. He leaves the red card on the board so Ruth can see the cue and the book at the same time. The brown paper gives a crisp little sound under his hand. ‘Ready,’ he says, though Ruth is already pointing at it."
        "Huw placed Ruth's wrapped book on the tray."
        :after #("see-card") :reveal #(#(parcel tray))
        :pattern "signal the book with ?thing")

      (Beat "card-end" "card-end" ruth.id
        "Ruth leans close to the book without lifting it. ‘The red worked before you said ready,’ she tells Huw. He looks at the card from her place and nods. Lena leaves the brush where she can collect it after their pause. Ruth looks at the card again. ‘It doesn't even need a nose to see me,’ she says."
        "Ruth saw the card and found her book on the tray."
        :after #("card-delivery") :pattern "finish the card signal with ?thing")

      (Beat "choose-tin" "choose-tin" ruth.id
        "Ruth touches the little tin. ‘I want to hear it. Then I can look at other things while I wait.’ Huw thinks its clear note might stand out better than the wooden tap of the brush. Lena asks you to help set it where it can be reached. Ruth has chosen the tin, but it is still on the tray."
        "Ruth chose a sound cue; the tin has not moved."
        :after #("compare-cues") :group "cue-choice"
        :pattern "choose the tin with ?thing")

      (Beat "place-tin" "place-tin" huw.id
        "You lift the tin from the tray and set it on the flat top of the board. Huw steadies the board while you let go. The tin rests against the little wooden back, with room for a finger to reach its side. The red card stays on the tray. Ruth turns away, ready to listen rather than watch."
        "The visitor moved the tin onto the board."
        :after #("choose-tin") :reveal #(#(tin board))
        :pattern "set the tin with ?thing")

      (Beat "ring-tin" "ring-tin" lena.id
        "You tap the side of the tin with a finger. It gives a clear little ring, quite different from the dry sound of wood. Ruth turns at once. ‘That one!’ she says. Lena asks what she heard, and Ruth makes a small ringing sound of her own. Huw waits until she has finished before trying a second tap himself."
        "Ruth heard the tin during the trial."
        :after #("place-tin") :pattern "sound the tin with ?thing")

      (Beat "tin-delivery" "tin-delivery" huw.id
        "Huw gives the tin a tap, then brings out the wrapped book he has been holding and sets it on the tray beside the brush. Ruth turns at the sound and sees the book. The brown paper gives a crisp little rustle under his hand. The tin stays on the board, and the unused card stays flat on the tray."
        "Huw sounded the tin and placed Ruth's wrapped book on the tray."
        :after #("ring-tin") :reveal #(#(parcel tray))
        :pattern "call the book with ?thing")

      (Beat "tin-end" "tin-end" ruth.id
        "Ruth leans close to the wrapped book without lifting it. ‘I heard that one even with my back turned,’ she tells Huw. He smiles and lets the tin grow quiet. Lena leaves the brush where she can collect it after their pause. Ruth looks at the tin. ‘It's a very small singer,’ she says, ‘but it knows one good song.’"
        "Ruth heard the tin and found her book on the tray."
        :after #("tin-delivery") :pattern "finish the tin signal with ?thing")

      (Beat "brush-detail" "brush-detail" lena.id
        "Lena describes the brush without reaching for it. ‘Small, light, and good for sweeping the bench. The wooden back is what makes the tap; the brush itself is quiet.’ She holds her hands a little way apart to show its size. ‘I brought the bookbindery brush out for this try. It belongs back inside when we've finished with it.’"
        "Lena described the brush and its usual work."
        :after #("bring-brush") :pattern "ask ?thing what the brush does")

      (Beat "heard-detail" "heard-detail" ruth.id
        "Ruth remembers the trial with the brush. ‘I heard the cart go over the stones. I saw Dad's hand after, but I didn't hear the two taps.’ She makes the cart sound under her breath, then stops and listens to the street. ‘It isn't there now. It was there when you tried, though.’ Huw agrees that he had mistaken her turn for an answer."
        "Ruth separated what she heard from what she saw later."
        :after #("try-knock") :pattern "ask ?thing what she heard")

      (Beat "book-detail" "book-detail" huw.id
        "Huw describes the book through its brown wrapping. ‘The paper is only for the walk. Ruth can open it with me when she's ready.’ Ruth wants to see the book, but she doesn't ask him to tear the paper in the street. Huw rubs a thumb over a fold he made earlier. ‘I was pleased with that corner,’ he says."
        "Huw described the wrapping on Ruth's book."
        :after #("hear-ruth") :pattern "ask ?thing about the wrapping")

      (Beat "board-detail" "board-detail" lena.id
        "Lena shows you the flat top of the board and its small wooden back. ‘The card can stand against that, or the tin can rest there. There's room for one without hiding it behind the other.’ She checks the board with a gentle push. Ruth watches her hand. ‘And I can wait over there,’ Ruth says, pointing toward the clear path."
        "Lena described how either cue can rest on the board."
        :after #("compare-cues") :pattern "ask ?thing about the board")
     )
    :rooms [street.id shop.id bench.id]
    :closed [shop.id bench.id]
    :cast {lena.id street.id huw.id street.id ruth.id street.id}
    :props {brush.id bench.id
            tray street.id
            board street.id
            card tray
            tin tray
            parcel huw.id}
    :local {tray (Entity "feature" "the packing tray" #("tray")
                   "A flat packing tray stands outside the bookbindery.")
            board (Entity "feature" "the wooden board" #("board")
                    "A low wooden board has a flat top and a small wooden back.")
            card (Entity "feature" "the red card" #("card")
                   "A square card with a red face.")
            tin (Entity "feature" "the small tin" #("tin")
                  "A small tin with a clear note when tapped.")
            parcel (Entity "feature" "Ruth's wrapped book" #("book" "parcel")
                     "A book wrapped in brown paper, with a neat folded corner.")}
    :details {brush.id "A small red bench brush with a wooden back and gray trim. It is made for sweeping."}
    :aliases {lena.id #("lena")
              huw.id #("huw")
              ruth.id #("ruth")
              brush.id #("brush" "bench brush")}
    :fixtures [brush.id tray board card tin parcel]
    :open-holders {tray "on" board "on"}
    :answers {"where is the brush" brush-place
              "where is the card" card-place
              "where is the tin" tin-place
              "where is the book" parcel-place
              "what happened to the knock" knock-state
              "which cue did ruth choose" cue-state
              "what is ruth waiting for" waiting-state}
    :village v))

(setv common
  #("ask ruth what she missed"
    "trace the knock with huw"
    "ask lena about the brush"
    "ask lena to bring the brush"
    "test the knock with huw"
    "rest the brush with lena"
    "compare the cues with ruth"))

(setv walkthroughs
  {"card-end"
   (+ common
      #("choose the card with ruth"
        "where is the card"
        "raise the card with lena"
        "where is the card"
        "check the card with ruth"
        "signal the book with huw"
        "finish the card signal with ruth"))
   "tin-end"
   (+ common
      #("choose the tin with ruth"
        "where is the tin"
        "set the tin with huw"
        "where is the tin"
        "sound the tin with lena"
        "call the book with huw"
        "finish the tin signal with ruth"))})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("ask lena what the brush does"
        "ask ruth what she heard"
        "ask huw about the wrapping"
        "ask lena about the board"
        "choose the card with ruth"
        "which cue did ruth choose"
        "raise the card with lena"
        "which cue did ruth choose"
        "check the card with ruth"
        "signal the book with huw"
        "where is the book"
        "finish the card signal with ruth"))
   "tin-end"
   (+ common
      #("ask lena what the brush does"
        "ask ruth what she heard"
        "ask huw about the wrapping"
        "ask lena about the board"
        "choose the tin with ruth"
        "which cue did ruth choose"
        "set the tin with huw"
        "which cue did ruth choose"
        "sound the tin with lena"
        "call the book with huw"
        "where is the book"
        "finish the tin signal with ruth"))})

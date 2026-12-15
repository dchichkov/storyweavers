"A last round on Pond Walk, with a screen in the way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "safa-ames-cloth-bag")
      safa (v.fact "safa-ames")
      zaki (v.fact "zaki-ames")
      june (v.fact "june-cope")
      home (v.fact "coppermead-25-pond-walk")
      street (v.fact "pond-walk")
      road (v.fact "bell-green"))

(assert (and (= (bag.one "owner") safa.id)
             (bag.allowed? "shift" safa.id)))
(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (get safa.fields "pronouns") "she")
             (= (get zaki.fields "pronouns") "he")
             (= (get june.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (in road.id (street.targets "joins"))
             (in zaki.id (june.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("safa-ames-cloth-bag" "safa-ames" "zaki-ames"
                     "june-cope" "coppermead-25-pond-walk"
                     "pond-walk" "bell-green")
      near "ames-round-near-mat"
      far "ames-round-far-mat"
      middle "ames-round-middle-patch"
      side "ames-round-side-patch"
      screen "ames-round-screen"
      card "ames-round-card"
      extra "ames-round-extra-counter"
      arrow "ames-round-chalk-arrow"
      stone "ames-round-stone"
      point "ames-round-point")

(defn done [w id]
  (bool (.get w.story id)))

(defn bag-place [w]
  (at-item w bag.id))

(defn screen-place [w]
  (at-item w screen))

(defn stone-place [w]
  (at-item w stone))

(defn counter-place [w]
  (at-item w extra))

(defn arrow-place [w]
  (if (done w "trace-crossing")
    (at-item w arrow)
    "The chalk arrow has not been drawn yet."))

(defn point-place [w]
  (if (or (done w "count-near") (done w "count-far"))
    (at-item w point)
    "June has not marked Safa's point yet."))

(defn old-count [w]
  (cond
    (done w "correct-count")
      "Zaki took the extra counter off the card. Two crossings remain on it."
    (done w "trace-crossing")
      "The arrow shows the two crossings; the extra counter is still on the card."
    True
      "Zaki called three from the sounds. The card has two strokes and an extra counter."))

(defn rule-state [w]
  (cond
    (done w "settle-near")
      "Both players agreed on the near mat: one point for placing a piece on it, not for taps."
    (done w "settle-far")
      "Both players agreed on the far mat: one point for placing a piece on it, not for taps."
    (done w "choose-near")
      "Safa has offered the near mat. Zaki has not yet agreed."
    (done w "choose-far")
      "Safa has offered the far mat. Zaki has not yet agreed."
    True
      "The players have not chosen a rule for the last round."))

(defn score-state [w]
  (cond
    (or (done w "count-near") (done w "count-far"))
      "Zaki and Safa have one point each in the last round."
    (or (done w "settle-near") (done w "settle-far"))
      "Zaki has one point. Safa has not yet had her finish counted."
    True
      "Neither player has a point in the last round yet."))

(setv story-type
  (connected-story
    "Safa and the Extra Tap"
    street.id
    "‘Three!’ Zaki calls. Safa shakes her head so hard that her gray curls spring up and down. On the card beside them are two chalk strokes and a small counter. A cardboard screen stands between two mats on Pond Walk. Safa holds her cream cloth bag; June stands where she can see the other side of the screen. The last round of their little contest is still to come."
    "Find out what Zaki counted, then help the players agree on and play their last round."
    {"near-end" #("near-finish"
                  "The bag rests on the near mat, beside Zaki's stone.")
     "far-end" #("far-finish"
                 "The screen is to one side, and the bag rests on the far mat beside Zaki's stone.")}

    #(
      (Beat "challenge-count" "challenge-count" safa.id
        "‘I went across twice, not three times,’ Safa says. She holds her bag against her coat and taps one boot twice on the paving. ‘My foot went like that on the second go.’ Zaki looks at the card. He had been listening from the other side of the screen, where he could not see her feet. ‘I heard three,’ he says, but his voice is less certain now."
        "Safa questioned the count and showed her double tap."
        :pattern "challenge ?thing about the count")

      (Beat "test-tapping" "test-tapping" zaki.id
        "Zaki stands behind the screen and asks Safa to make one crossing while he listens. Her boot makes two quick taps as she comes past. ‘There! I nearly counted two again,’ he says. He comes back around the screen with a small, shy smile. ‘A tap can tell me a foot touched the ground. It can't tell me how many times you crossed.’"
        "Zaki heard two taps during one test crossing."
        :after #("challenge-count")
        :pattern "test the tapping with ?thing")

      (Beat "witness-crossing" "witness-crossing" june.id
        "June points to the gap beside the screen. ‘I was here for the first count. I saw Safa go across once, come back, and go across again.’ Her quiet voice carries when everyone stops talking. ‘On that second crossing I heard the two taps as well.’ Zaki looks from June to Safa. ‘So the third sound wasn't a third crossing.’"
        "June described the two earlier crossings."
        :after #("test-tapping")
        :pattern "ask ?thing what she saw")

      (Beat "trace-crossing" "trace-crossing" safa.id
        "Safa offers you the chalk, and you draw an arrow across the card beside the two strokes. She follows it with a finger, once for each crossing June saw. The extra counter is still beside the strokes. ‘That one is for the second tap,’ Safa says. Zaki nods, then waits for her to finish tracing before he reaches for the counter."
        "The visitor drew a chalk arrow beside the two strokes."
        :after #("witness-crossing")
        :reveal #(#(arrow card))
        :pattern "trace the crossing with ?thing")

      (Beat "correct-count" "correct-count" zaki.id
        "Zaki lifts the extra counter from the card and closes it in his hand. The two chalk strokes and your arrow remain visible. ‘I made a mistake,’ he tells Safa. ‘I counted a sound instead of a crossing.’ She gives a quick smile. ‘It was a good loud tap, though.’ June laughs softly, and Zaki taps his own boot just once."
        "Zaki removed the counter that stood for the extra tap."
        :after #("trace-crossing")
        :reveal #(#(extra zaki.id))
        :pattern "correct the count with ?thing")

      (Beat "invite-round" "invite-round" safa.id
        "Safa swings her bag gently by its handles. ‘Can we still have the last round?’ she asks. She wants to use the bag as her piece and will move it herself. Zaki has a flat stone for his piece. They will each have one turn, but Safa wants everyone to agree what will count for a point before either of them starts."
        "Safa proposed a last round with one turn for each player."
        :after #("correct-count")
        :pattern "invite ?thing to play the last round")

      (Beat "compare-mats" "compare-mats" june.id
        "June points out the near mat and then the far one. The near mat is on this side of the cardboard screen; she can see it from the card. The far mat is beyond the screen, and its edge is hidden from here. ‘I can count either finish,’ she says, ‘but I'd like to see the piece arrive, not guess from a noise.’"
        "June compared the visible near mat with the partly hidden far mat."
        :after #("invite-round")
        :pattern "compare the mats with ?thing")

      (Beat "try-view" "try-view" zaki.id
        "Zaki crouches beside June and looks toward the far mat. The screen blocks the place where a piece would land. He leans to one side, but then the card is behind him. ‘I can't see both from here,’ he says. ‘We could use the near mat, or move the screen aside for the far one.’ Safa looks from one mat to the other."
        "Zaki found that the screen blocks the far finish from the card."
        :after #("compare-mats")
        :pattern "try the far view with ?thing")

      (Beat "choose-near" "choose-near" safa.id
        "You suggest the near mat. Safa considers the short distance and nods. ‘One point when my bag is on that mat. Not one for each tap!’ She offers the same rule for Zaki's stone and asks if he will play it that way. Her bag is still in her hand; Zaki's stone has not been placed. The screen stays where it is."
        "Safa offered the near mat as the finish."
        :after #("try-view") :group "finish-choice"
        :pattern "offer the near finish to ?thing")

      (Beat "settle-near" "settle-near" zaki.id
        "‘Agreed,’ Zaki says. ‘One piece on the near mat, one point.’ He takes the flat stone from his pocket and places it on the mat. June sees it arrive and gives him one point. Zaki steps back to leave Safa room. ‘No extra point for a noisy boot,’ he adds, and makes a quiet step that brings another smile from her."
        "Zaki agreed and placed his stone on the near mat for one point."
        :after #("choose-near")
        :reveal #(#(stone near))
        :pattern "settle the near rule with ?thing")

      (Beat "place-near" "place-near" safa.id
        "Safa takes a short step to the near mat and lowers her cloth bag beside Zaki's stone. The handles fall across its plain cream side. She lets go, then gives the paving two quick taps with her boot. ‘Still only one bag!’ she says. June has watched the bag arrive, but has not yet marked Safa's point on the mat."
        "Safa placed her bag on the near mat."
        :after #("settle-near")
        :reveal #(#(bag.id near))
        :pattern "play the near turn with ?thing")

      (Beat "count-near" "count-near" june.id
        "June touches the chalk to the near mat and makes a small dot. ‘One for Safa. I saw her bag arrive.’ She points to the stone. ‘And one for Zaki. I saw that arrive too.’ Safa taps once more, just to see if June will count it. June folds her arms and smiles. The dot and both pieces remain on the mat."
        "June marked Safa's near finish as one point."
        :after #("place-near")
        :reveal #(#(point near))
        :pattern "count the near finish with ?thing")

      (Beat "near-end" "near-end" safa.id
        "‘A tie!’ Safa says, and holds out her hand to Zaki. He gives it a quick shake. Her bag stays on the near mat for the moment, its handles beside the stone. The screen still stands on the middle patch. ‘Next time I'll try to make four taps with one foot,’ she says. Zaki looks at her. ‘I'll bring more counters.’"
        "Safa and Zaki tied using the near finish."
        :after #("count-near")
        :pattern "finish the near round with ?thing")

      (Beat "choose-far" "choose-far" safa.id
        "You suggest the far mat. Safa looks past the screen and gives an eager nod. ‘I want the longer go. One point when my bag gets there, even if my feet make lots of noise.’ She offers Zaki the same rule for his stone. He wants June to see the finish before he agrees. Neither piece has moved yet."
        "Safa offered the far mat as the finish."
        :after #("try-view") :group "finish-choice"
        :pattern "offer the far finish to ?thing")

      (Beat "shift-screen" "shift-screen" screen
        "You slide the light cardboard screen from the middle patch to the side patch. It makes a dry scrape on the paving. June can now see the far mat from beside the card, and the space between the mats is open. Safa walks as far as the middle patch to test the view, then comes back with her bag still in hand."
        "The visitor moved the screen to the side patch."
        :after #("choose-far")
        :reveal #(#(screen side))
        :pattern "slide ?thing aside")

      (Beat "settle-far" "settle-far" zaki.id
        "‘I can see it now,’ Zaki says. He agrees to one point for each piece placed on the far mat, with no points for taps. He walks over and puts his flat stone on the mat. June watches it arrive and gives him one point. Zaki walks back with a longer stride than Safa's, then waits for her turn."
        "Zaki agreed and placed his stone on the far mat for one point."
        :after #("shift-screen")
        :reveal #(#(stone far))
        :pattern "settle the far rule with ?thing")

      (Beat "place-far" "place-far" safa.id
        "Safa carries her bag past the middle patch and all the way to the far mat. She lowers it beside Zaki's stone and lets the handles fall. Her boots make several small sounds on the way, but June watches the bag rather than counting them. Safa turns back with her hands free. ‘Did you see it?’ she calls."
        "Safa placed her bag on the far mat."
        :after #("settle-far")
        :reveal #(#(bag.id far))
        :pattern "play the far turn with ?thing")

      (Beat "count-far" "count-far" june.id
        "‘I saw it,’ June calls back. She walks to the far mat and makes a small chalk dot beside the two pieces. ‘One point for Safa, and one for Zaki.’ Safa comes to stand beside her and studies the dot. ‘Even with all those steps?’ ‘Even then,’ June says. The bag and stone remain where their owners placed them."
        "June marked Safa's far finish as one point."
        :after #("place-far")
        :reveal #(#(point far))
        :pattern "count the far finish with ?thing")

      (Beat "far-end" "far-end" safa.id
        "Safa holds out her hand to Zaki. ‘A tie, and I went the long way!’ He shakes her hand and looks toward the screen on the side patch. From the card, the far mat and both pieces are clear to see. ‘I heard every step,’ he says. ‘I only counted the finish.’ Safa makes one more tap and laughs."
        "Safa and Zaki tied using the far finish."
        :after #("count-far")
        :pattern "finish the far round with ?thing")

      (Beat "bag-story" "bag-story" safa.id
        "Safa runs a finger along the seam of her bag. ‘It's my shop bag. I brought it out with me, and I wanted it to be my piece.’ She turns one handle over in her hand, then points to the plain cream cloth. ‘It hasn't got a picture on either side. I know it anyway.’ She says she will lift it herself when she is ready."
        "Safa described her own bag and her wish to handle it."
        :after #("invite-round")
        :pattern "ask ?thing about her bag")

      (Beat "june-memory" "june-memory" june.id
        "June shows you the place where she stood for the earlier count. From there she saw Safa cross twice, and she heard the double tap on the second crossing. ‘I didn't know Zaki was counting the sounds until he called three,’ she says. She had been watching Safa's whole trip, not the small counter on the card."
        "June recalled what she saw before the count was corrected."
        :after #("correct-count")
        :pattern "ask ?thing about the earlier view")

      (Beat "zaki-mistake" "zaki-mistake" zaki.id
        "Zaki rubs his thumb over the extra counter in his hand. ‘I thought each tap meant a crossing. I didn't stop to ask what Safa's feet were doing.’ He smiles at her. ‘You knew before I did.’ Safa makes a tiny bow. Zaki says he is glad June was looking from the other side, where she could see the trips."
        "Zaki explained how he counted taps as crossings."
        :after #("correct-count")
        :pattern "ask ?thing about his mistake")
    )

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {safa.id street.id zaki.id street.id june.id street.id}
    :props {bag.id safa.id
            near street.id far street.id middle street.id side street.id
            screen middle card street.id extra card arrow None
            stone zaki.id point None}
    :local {near (Entity "feature" "the near mat" #("near mat")
                   "A small mat on the near side of the middle patch.")
            far (Entity "feature" "the far mat" #("far mat")
                  "A small mat beyond the middle patch.")
            middle (Entity "feature" "the middle patch" #("middle patch")
                     "A patch of paving between the two mats.")
            side (Entity "feature" "the side patch" #("side patch")
                   "A patch of paving to one side of the game.")
            screen (Entity "feature" "the cardboard screen" #("screen")
                     "A light cardboard screen, tall enough to hide the far mat from the card.")
            card (Entity "feature" "the count card" #("card")
                   "A card with two chalk strokes on it.")
            extra (Entity "feature" "the extra counter" #("counter")
                    "A small counter used beside the chalk strokes.")
            arrow (Entity "feature" "the chalk arrow" #("arrow")
                    "A chalk arrow drawn beside the strokes.")
            stone (Entity "feature" "Zaki's flat stone" #("stone")
                    "A flat stone Zaki uses as his piece.")
            point (Entity "feature" "the chalk dot" #("dot")
                    "A small chalk dot for Safa's point.")}
    :fixtures [bag.id near far middle side screen card extra arrow stone point]
    :open-holders {near "on" far "on" middle "on" side "on" card "on"}
    :aliases {safa.id #("safa") zaki.id #("zaki") june.id #("june")
              bag.id #("cloth bag" "safas bag")}
    :answers {"where is safas bag" bag-place
              "where is the screen" screen-place
              "where is the stone" stone-place
              "where is the extra counter" counter-place
              "where is the chalk arrow" arrow-place
              "where is the chalk dot" point-place
              "what happened to the count" old-count
              "what is the rule" rule-state
              "who has scored" score-state}
    :village v))

(setv common
  #("challenge safa about the count"
    "test the tapping with zaki"
    "ask june what she saw"
    "where is the chalk arrow"
    "trace the crossing with safa"
    "where is the chalk arrow"
    "where is the extra counter"
    "correct the count with zaki"
    "where is the extra counter"
    "invite safa to play the last round"
    "compare the mats with june"
    "try the far view with zaki"))

(setv near-route
  #("offer the near finish to safa"
    "what is the rule"
    "where is the stone"
    "settle the near rule with zaki"
    "where is the stone"
    "where is safas bag"
    "play the near turn with safa"
    "where is safas bag"
    "where is the chalk dot"
    "count the near finish with june"
    "where is the chalk dot"
    "who has scored"
    "finish the near round with safa"))

(setv far-route
  #("offer the far finish to safa"
    "what is the rule"
    "where is the screen"
    "slide screen aside"
    "where is the screen"
    "where is the stone"
    "settle the far rule with zaki"
    "where is the stone"
    "where is safas bag"
    "play the far turn with safa"
    "where is safas bag"
    "where is the chalk dot"
    "count the far finish with june"
    "where is the chalk dot"
    "who has scored"
    "finish the far round with safa"))

(setv walkthroughs
  {"near-end" (+ common near-route)
   "far-end" (+ common far-route)})

(setv optional-walkthroughs
  {"near-end"
   (+ common
      #("ask safa about her bag"
        "ask june about the earlier view"
        "ask zaki about his mistake")
      near-route)
   "far-end"
   (+ common
      #("ask safa about her bag"
        "ask june about the earlier view"
        "ask zaki about his mistake")
      far-route)})

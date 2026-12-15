"Two Panels for Iona"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "danny-bell-pencil")
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      iona (v.fact "iona-bell")
      home (v.fact "birchfield-21-birch-walk")
      walk (v.fact "birch-walk")
      rise (v.fact "kite-rise"))

(assert (and (= (pencil.one "owner") danny.id)
             (= (pencil.one "kept-at") home.id)))
(assert (and (pencil.allowed? "shift" danny.id)
             (pencil.allowed? "lend" danny.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (get lee.fields "pronouns") "they")
             (= (get danny.fields "pronouns") "he")
             (= (get iona.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (in rise.id (walk.targets "joins"))))

(setv entry-room walk.id
      anchor-facts #("danny-bell-pencil" "danny-bell" "lee-bell" "iona-bell"
                     "birchfield-21-birch-walk" "birch-walk" "kite-rise")
      screen "two-panels-screen"
      trestle "two-panels-trestle"
      pavement "two-panels-pavement"
      stand "two-panels-stand"
      card "two-panels-card"
      ribbon "two-panels-ribbon")

(defn screen-place [w] (at-item w screen))
(defn pencil-place [w] (at-item w pencil.id))
(defn iona-place [w] (at-item w iona.id))

(defn screen-shape [w]
  (cond
    (in "fold-screen" w.story)
      "The two painted panels are folded together. The picture faces inward."
    (in "test-carry" w.story)
      "The screen is flat. One corner slid down during Lee's test, but both panels are still joined."
    True
      "The screen is flat, with its two painted panels open."))

(defn plan-state [w]
  (cond
    (in "choose-fold" w.story)
      "Lee chose to fold the screen and send it to Iona. The choice alone didn't move it."
    (in "choose-visit" w.story)
      "Lee chose to leave the screen open and ask Iona to come to it. The choice alone didn't move it."
    (in "weigh-plans" w.story)
      "Lee has two plans: fold the screen for a journey, or invite Iona to see it here."
    True
      "Lee hasn't settled on a way to give Iona the screen."))

(defn card-state [w]
  (cond
    (in "draw-route" w.story)
      "Danny added the turn from Kite Rise to Birch Walk to the card."
    (in "sketch-hinge" w.story)
      "Danny drew the two panels of the screen and their hinge on the card."
    True
      "Danny hasn't drawn on the card yet."))

(defn test-state [w]
  (if (in "test-carry" w.story)
    "Lee tried to carry the open screen. A corner caught, and the screen slid onto the pavement."
    "Lee hasn't tried to carry the screen yet."))

(setv story-type
  (connected-story
    "Two Panels for Iona"
    walk.id
    "A painted screen tips toward the pavement as Lee tries to make room for you on Birch Walk. It is a gift for Iona, who is waiting on Kite Rise. The picture spreads across two wide panels. Danny catches the edge with his free hand; his other hand holds his gray pencil. Lee says, ‘I thought I could carry it open. Maybe you can help me try.’"
    "Help Lee make a gift Iona can see, either by bringing the folded screen to her or by inviting her to the open picture."
    {"fold-end" #("screen-at-kite-rise" "Iona has her folded gift on Kite Rise.")
     "visit-end" #("iona-at-birch-walk" "Iona has come to see the open picture on Birch Walk.")}
    #(
      (Beat "notice-picture" "notice-picture" lee.id
        "Lee lets you look at the picture: a broad blue sky on one panel, a row of bright kites on the other. ‘It's for Iona,’ they say. ‘I want her to see the whole sky at once.’ Danny keeps his hand on the edge. The hinge between the panels is sound, but the open screen is wider than Lee's arms."
        "Lee showed the visitor the gift and explained their wish."
        :pattern "admire the picture with ?thing")

      (Beat "test-carry" "test-carry" lee.id
        "Lee grips both outside edges and tries to lift the open screen. One corner catches against the trestle. With a wooden clack, the screen slides flat onto the pavement. Danny reaches down, but Lee stops him. ‘I was sure my arms were long enough,’ they say. The paint is still facing up, and the hinge hasn't come apart."
        "Lee's test sent the open screen onto the pavement."
        :after #("notice-picture")
        :reveal #(#(screen pavement))
        :pattern "try carrying the screen with ?thing")

      (Beat "steady-screen" "steady-screen" lee.id
        "You and Lee kneel by opposite corners and steady the screen where it lies. The blue paint is dry, and a little grit rests beside it rather than on it. Lee brushes the grit away with their sleeve. ‘I don't want to drag it,’ they say. Danny looks at the hinge, then at the pencil in his hand."
        "The visitor and Lee steadied the screen without moving it."
        :after #("test-carry")
        :pattern "steady the corners with ?thing")

      (Beat "pencil-permission" "pencil-permission" danny.id
        "Danny turns his small gray pencil between his fingers. ‘I brought this from my desk,’ he says quietly. ‘I'll draw if you tell me what you want to see.’ He lays it on the trestle, within his reach, and brings out a blank card. Lee points at the hinge. ‘Start there. I keep thinking of the picture, not the join.’"
        "Danny offered to draw and placed his pencil on the trestle."
        :after #("steady-screen")
        :reveal #(#(pencil.id trestle) #(card trestle))
        :pattern "ask ?thing to use his pencil")

      (Beat "sketch-hinge" "sketch-hinge" danny.id
        "You point out the hinge and Danny draws two long rectangular shapes with a small line between them. The pencil makes a soft scratch on the card. Lee follows the line with one finger. ‘So that side comes over this side?’ Danny nods. He leaves the pencil and card on the trestle; the screen itself remains flat on the pavement."
        "Danny drew the panels and hinge on the card."
        :after #("pencil-permission")
        :pattern "sketch the hinge with ?thing")

      (Beat "weigh-plans" "weigh-plans" lee.id
        "Lee looks from the little drawing to the wide blue picture. ‘We could fold it and take it to Iona,’ they say. ‘Or we could ask her to come here, so she sees the sky open first.’ Danny smiles. ‘Both need a little work. Which would you like us to try?’ Lee waits for your answer without touching the screen."
        "Lee set out two ways to give Iona the screen."
        :after #("sketch-hinge")
        :pattern "compare the plans with ?thing")

      (Beat "choose-fold" "choose-fold" lee.id
        "‘Let's take it to her,’ Lee says when you suggest folding. They look a little sorry to hide the blue, then smile. ‘She can open it herself.’ Danny points to his drawing and asks which edge must move first. Lee points back at the screen. No one lifts it yet; the picture is still open on the pavement."
        "Lee chose to send the screen folded."
        :after #("weigh-plans") :group "screen-plan"
        :pattern "choose the folded journey with ?thing")

      (Beat "align-edges" "align-edges" lee.id
        "You crouch with Lee and trace the two outside edges in the air. They first point to the painted face; you point to the hinge on Danny's card. Lee tries again, bringing their hands together like a book. ‘Paint to paint,’ they say. ‘Then the wood is outside.’ Danny holds the card where both of you can see it."
        "Lee worked out which faces should meet."
        :after #("choose-fold")
        :pattern "align the edges with ?thing")

      (Beat "fold-screen" "fold-screen" lee.id
        "You lift one edge while Lee lifts the other. The hinge turns, and the painted faces meet without a scrape. Together you raise the folded screen onto the trestle. Lee runs a finger along the two wooden edges. ‘That is much narrower,’ they say in a pleased voice. Danny moves his pencil and card clear of the edge but leaves them on the trestle."
        "The visitor and Lee folded the screen and lifted it onto the trestle."
        :after #("align-edges")
        :reveal #(#(screen trestle))
        :pattern "fold the screen with ?thing")

      (Beat "tie-screen" "tie-screen" lee.id
        "Lee takes a long ribbon from their pocket. You hold its ends while they pass the middle around the folded panels. The first knot slips; Lee laughs, pulls it apart, and ties it again. This time the panels stay together when Danny gently tests the edge. The ribbon lies around the screen, with a loose end to hold."
        "Lee tied the folded panels together with a ribbon."
        :after #("fold-screen")
        :reveal #(#(ribbon screen))
        :pattern "tie the panels with ?thing")

      (Beat "lift-screen" "lift-screen" danny.id
        "Danny helps you lift the folded screen from the trestle. Its weight settles against your side, and the ribbon keeps the panels from swinging apart. Lee checks that you can hold it by the wooden edge rather than the painted face. ‘Please let Iona undo it,’ they say. Danny lets go once you have a firm grip."
        "The visitor took the folded screen with Danny's help."
        :after #("tie-screen")
        :reveal #(#(screen "pack"))
        :pattern "lift the folded screen with ?thing")

      (Beat "fold-end" "fold-end" iona.id
        "Iona's eyes open wider when you arrive with the folded screen. She clears the small stand beside her, and you set the gift on it. ‘Lee made this?’ she asks, touching the ribbon. She starts to undo the knot, then smiles at you. ‘I'll open it where there's room for both panels. I want to see what they made.’"
        "The folded screen reached Iona on Kite Rise."
        :after #("lift-screen") :carry #(screen)
        :reveal #(#(screen stand))
        :pattern "deliver the folded screen to ?thing")

      (Beat "choose-visit" "choose-visit" lee.id
        "When you suggest bringing Iona here instead, Lee looks down at the blue sky without a break. ‘Yes. Then she can see it just as I painted it.’ Danny asks how Iona will know where to find them. Lee points toward the joining roads. The screen stays on the pavement while the three of you work out what to say."
        "Lee chose to invite Iona to the open screen."
        :after #("weigh-plans") :group "screen-plan"
        :pattern "choose the open picture with ?thing")

      (Beat "draw-route" "draw-route" danny.id
        "Danny picks up his pencil and adds a short line to the card: Kite Rise, a turn, then Birch Walk. You tell him to put a small square beside the spot where the screen lies. Lee adds, ‘Tell Iona it's a surprise, but tell her where to turn!’ Danny sets his pencil down again beside the card."
        "Danny added a route and meeting spot to the card."
        :after #("choose-visit")
        :pattern "draw the meeting route with ?thing")

      (Beat "invite-iona" "invite-iona" iona.id
        "You find Iona on Kite Rise and give her Lee's message. ‘A surprise too wide to carry?’ she says. ‘That sounds like Lee.’ You describe the turn onto Birch Walk and the meeting spot Danny drew. Iona repeats the turn back to you. She wants to see the gift open, and she agrees to meet Lee there."
        "Iona accepted the visitor's invitation."
        :after #("draw-route")
        :pattern "invite ?thing to the surprise")

      (Beat "send-iona" "send-iona" iona.id
        "Iona looks along the road, then turns back to you. ‘I'll go on ahead. You can follow at your own pace.’ She walks toward Birch Walk, taking the turn you described. Soon she is out of sight around the corner. Danny and Lee are still by the screen there; you can follow Iona along the same public road."
        "Iona went ahead to Birch Walk."
        :after #("invite-iona")
        :reveal #(#(iona.id walk.id))
        :pattern "send ?thing ahead")

      (Beat "visit-end" "visit-end" iona.id
        "Iona has found Danny and Lee. At your suggestion, you and Danny lift the open screen back onto the trestle while Lee holds its hinge straight. Iona steps back to see both panels. ‘All that sky!’ she says. Lee points out the smallest kite, nearly lost in the blue. Iona bends closer with a smile and finds it."
        "Iona saw the open screen on the trestle."
        :after #("send-iona")
        :reveal #(#(screen trestle))
        :pattern "show the open picture to ?thing")

      (Beat "ask-colors" "ask-colors" lee.id
        "‘The little kite was the most difficult,’ Lee says. ‘I made it yellow, then made the sky a little darker so it would show.’ They hold a finger and thumb close together to show its size. ‘Iona notices little things. I hope she finds it before I point it out.’ Danny gives Lee a quick smile."
        "Lee explained the small yellow kite."
        :after #("notice-picture")
        :pattern "ask ?thing about the little kite")

      (Beat "ask-slip" "ask-slip" danny.id
        "Danny puts his hands apart, as Lee did during the test. ‘The corner caught before the weight was even,’ he says. ‘I saw the edge slide, not the hinge break.’ He brings his hands together slowly. ‘A drawing helped me see which way the panels could close. Lee was right to stop us dragging it.’"
        "Danny described what he saw during the failed lift."
        :after #("test-carry")
        :pattern "ask ?thing what caught")

      (Beat "ask-pencil" "ask-pencil" danny.id
        "‘It's my pencil,’ Danny says. ‘I keep it at my desk, but I brought it out with me.’ He rubs his thumb against his finger. ‘The wood feels smooth. I can make the lines Lee needs; you don't have to borrow it.’ He looks at the card, ready to listen if there is another line to add."
        "Danny explained whose pencil he brought."
        :after #("pencil-permission")
        :pattern "ask ?thing about his pencil")

      (Beat "ask-iona" "ask-iona" iona.id
        "Iona laughs softly at the thought of a gift wider than Lee's arms. ‘They like making things large enough to get lost in,’ she says. ‘I don't need to know what it is before I see it. Just tell me which way to turn, and I'll look for them.’ She waits for your directions with a quick smile."
        "Iona spoke about Lee's surprise."
        :after #("draw-route")
        :pattern "ask ?thing about surprises")
     )
    :rooms [walk.id rise.id]
    :cast {danny.id walk.id lee.id walk.id iona.id rise.id}
    :props {pencil.id danny.id
            screen trestle
            trestle walk.id
            pavement walk.id
            stand rise.id
            card None
            ribbon None}
    :local {screen (Entity "feature" "the painted screen" #("screen")
                     "Two wide wooden panels are joined by a hinge. Lee painted a sky and kites on their inner faces.")
            trestle (Entity "feature" "the trestle" #("trestle")
                      "A low wooden trestle stands beside the path.")
            pavement (Entity "feature" "the clear pavement" #("pavement")
                       "A clear patch of pavement beside the trestle.")
            stand (Entity "feature" "the small stand" #("stand")
                    "A low stand beside the path on Kite Rise.")
            card (Entity "feature" "the drawing card" #("card")
                   "A small card for Danny's pencil lines.")
            ribbon (Entity "feature" "the long ribbon" #("ribbon")
                     "Lee's long ribbon can hold the panels together.")}
    :fixtures [pencil.id screen trestle pavement stand card ribbon]
    :open-holders {trestle "on" pavement "on" stand "on" screen "on"}
    :aliases {danny.id #("danny") lee.id #("lee") iona.id #("iona")
              pencil.id #("pencil")}
    :answers {"where is the screen" screen-place
              "where is the pencil" pencil-place
              "where is iona" iona-place
              "what shape is the screen" screen-shape
              "what is the plan" plan-state
              "what is on the card" card-state
              "what happened during the test" test-state}
    :village v))

(setv common
  #("admire the picture with lee"
    "where is the screen"
    "try carrying the screen with lee"
    "where is the screen"
    "steady the corners with lee"
    "where is the pencil"
    "ask danny to use his pencil"
    "where is the pencil"
    "sketch the hinge with danny"
    "compare the plans with lee"))

(setv walkthroughs
  {"fold-end"
    (+ common #("choose the folded journey with lee"
                "align the edges with lee"
                "where is the screen"
                "fold the screen with lee"
                "where is the screen"
                "tie the panels with lee"
                "where is the screen"
                "lift the folded screen with danny"
                "where is the screen"
                "go to kite rise"
                "deliver the folded screen to iona"))
   "visit-end"
    (+ common #("choose the open picture with lee"
                "draw the meeting route with danny"
                "go to kite rise"
                "invite iona to the surprise"
                "where is iona"
                "send iona ahead"
                "where is iona"
                "go to birch walk"
                "where is the screen"
                "show the open picture to iona"))})

(setv optional-common
  #("admire the picture with lee"
    "ask lee about the little kite"
    "where is the screen"
    "try carrying the screen with lee"
    "where is the screen"
    "ask danny what caught"
    "steady the corners with lee"
    "where is the pencil"
    "ask danny to use his pencil"
    "where is the pencil"
    "ask danny about his pencil"
    "sketch the hinge with danny"
    "what is on the card"
    "compare the plans with lee"))

(setv optional-walkthroughs
  {"visit-end"
    (+ optional-common
       #("choose the open picture with lee"
         "what is the plan"
         "draw the meeting route with danny"
         "what is on the card"
         "go to kite rise"
         "ask iona about surprises"
         "invite iona to the surprise"
         "where is iona"
         "send iona ahead"
         "where is iona"
         "go to birch walk"
         "where is the screen"
         "show the open picture to iona"))})

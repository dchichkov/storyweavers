"A large gift and a small journey on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maplefold-29-maple-drive-doormat")
      home (v.fact "maplefold-29-maple-drive")
      road (v.fact "maple-drive")
      sill (v.fact "red-sill")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      ron (v.fact "ron-ford")
      board "maple-gift-board"
      sign "maple-gift-sign"
      cart "maple-gift-cart"
      patch "maple-gift-turning-patch"
      rest "maple-gift-rest"
      easel "maple-gift-easel"
      bench "maple-gift-bench"
      tray "maple-gift-tray"
      picture "maple-gift-picture")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "shape") "oval")
             (not (mat.allowed? "shift" erin.id))))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get sami.fields "pronouns") "he")
             (= (get ron.fields "pronouns") "he")
             (in sami.id (erin.targets "neighbor"))
             (in ron.id (erin.targets "neighbor"))))
(assert (in sill.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("maplefold-29-maple-drive-doormat"
                     "maplefold-29-maple-drive"
                     "maple-drive"
                     "erin-muir"
                     "sami-park"
                     "ron-ford"
                     "red-sill"))

(defn gift-place [w] (at-item w board))
(defn cart-place [w] (at-item w cart))
(defn sign-place [w] (at-item w sign))
(defn picture-place [w] (at-item w picture))
(defn mat-place [w] (at-item w mat.id))
(defn sami-place [w] (at-item w sami.id))
(defn ron-place [w] (at-item w ron.id))

(defn cart-result [w]
  (cond
    (in "unload" w.story)
      "The board tipped at the turn. Erin and Sami lifted it off the cart again."
    (in "roll-test" w.story)
      "The board tipped when the cart reached the turning patch. It is still on the cart."
    (in "load-test" w.story)
      "The board is on the cart, but nobody has tried turning it yet."
    True
      "The cart has not been tried with the board."))

(defn travel-plan [w]
  (cond
    (in "show-picture" w.story)
      "Sami went to Ron with you. Ron has seen the small picture; the large gift is still on Maple Drive."
    (in "travel-sami" w.story)
      "Sami has gone to Red Sill. The large gift stayed on Maple Drive."
    (in "choose-visit" w.story)
      "Erin and Sami chose a visit with a small picture. Sami has not set off yet."
    (in "invite-ron" w.story)
      "Ron went to Maple Drive to see the large gift."
    (in "choose-ron" w.story)
      "Erin and Sami chose to ask Ron to come. He has not been asked yet."
    True
      "Nobody has chosen who will travel instead of the large gift."))

(defn ron-gift [w]
  (cond
    (in "ron-touch" w.story)
      "Ron has seen and accepted the large painted board on Maple Drive."
    (in "show-picture" w.story)
      "Ron has the small picture. He knows about the large board, which is waiting on Maple Drive."
    True
      "Ron has not yet been shown the gift or its small picture."))

(setv story-type
  (connected-story
    "Sami's Very Large Welcome"
    road.id
    "A great cream sign beside 29 Maple Drive says WIPE YOUR BOOTS. It is almost as tall as Erin. Sami holds a straight face for a moment, then gives himself away with a smile. The sign is tied to a large painted board, not to Erin's doormat. The real oval coir mat is still at her home. Erin has a gift in mind for Ron, but the board is much too big for one person to carry."
    "Help Erin and Sami try the large gift on a cart, then find a way for Ron to see what they have made."
    {"ron-end" #("ron-visits" "Ron stays to enjoy the board on its easel.")
     "visit-end" #("picture-visits" "Ron keeps the small picture while the large board waits on Maple Drive.")}

    #((Beat "read-joke" "read-joke" sami.id
       "Sami points at the sign with a very stern finger. ‘I thought Erin needed a bigger welcome.’ Erin's quick laugh gives the game away. ‘For boots the size of a cart, perhaps.’ The paper is tied to the painted board with string. Sami says he will take the joke away whenever Erin asks; the board underneath is not a joke at all."
       "Sami explained the sign on the gift."
       :pattern "read the sign with ?thing")

      (Beat "gift-plan" "gift-plan" erin.id
       "Erin shows you the edge of the board. Across it is a painted line of trees, with a small red roof between them. ‘It's for Ron,’ she says. ‘He once stopped to tell me which tree he liked best. I wanted him to have a view of it on a wet day.’ She wants him to see the whole picture, not just hear about it."
       "Erin described her gift for Ron."
       :after #("read-joke") :pattern "ask ?thing about the gift")

      (Beat "size-gift" "size-gift" erin.id
       "You stand at one end of the board while Erin reaches for the other. Even with your arms wide, neither of you can get a useful hold alone. Sami brings a low cart close and studies its top. ‘We can set it on there together,’ he says. Erin eyes the corners. ‘Let's find out where they go before we promise Ron a delivery.’"
       "Erin and the visitor found that the board needs help to move."
       :after #("gift-plan") :pattern "measure the gift with ?thing")

      (Beat "load-test" "load-test" sami.id
       "You and Erin lift one end while Sami guides the other. Together you settle the board across the cart. Its painted face points up; both ends reach well beyond the sides of the cart. Sami keeps a hand near the edge and grins. ‘There. It fits the cart.’ Erin gives him a doubtful look. ‘It sits on the cart. That's not quite the same thing.’"
       "The board is on the cart for a real trial."
       :after #("size-gift") :reveal #(#(board cart))
       :pattern "load the gift with ?thing")

      (Beat "roll-test" "roll-test" sami.id
       "Sami rolls the cart a short way to the turning patch. As he turns it, one long end of the board dips and the other rises. You catch the raised edge with Erin before it can slide. The wheels stop with a clack. Sami looks at the board, then at the little cart. ‘I was wrong. Sitting still was the easy part.’"
       "The loaded cart reached the patch; the board tipped at the turn."
       :after #("load-test") :reveal #(#(cart patch))
       :pattern "roll the cart with ?thing")

      (Beat "unload" "unload" erin.id
       "Erin asks you to hold the near end while she and Sami lift the board clear. You lower it onto the low rest beside the path. The cart stays at the turning patch, empty. Erin rubs a finger across a corner of the painting. The paint is still sound. ‘I'd rather change my plan than find out how far it can fall,’ she says."
       "The board is off the cart and on the low rest."
       :after #("roll-test") :reveal #(#(board rest))
       :pattern "lift the gift clear with ?thing")

      (Beat "compare" "compare" sami.id
       "Sami looks toward Red Sill, where Ron is waiting. ‘We could ask him to come and see it here. Or I could visit him with a small picture of it.’ Erin considers the board on its rest. ‘If Ron comes, we can raise it on the easel. If you go, we can lay it flat on the bench until another day.’ Neither plan has moved anything yet."
       "Sami and Erin considered two different visits."
       :after #("unload") :pattern "weigh the visits with ?thing")

      (Beat "choose-ron" "choose-ron" erin.id
       "‘Let's ask Ron to come here,’ you say. Erin likes the thought of showing him the full sweep of the trees. Sami agrees to stay and help raise the board if Ron wants to visit. Erin points you toward Red Sill. Ron has not heard the invitation yet, and the gift remains where you set it, low beside the path."
       "Erin chose to invite Ron to Maple Drive."
       :after #("compare") :group "visit-choice"
       :pattern "choose rons visit with ?thing")

      (Beat "invite-ron" "invite-ron" ron.id
       "You find Ron on Red Sill and tell him Erin has something too large for the little cart. His quiet laugh takes a moment to arrive. ‘Then I'll come and see it. A short walk sounds better than a falling present.’ Ron sets off for Maple Drive at his careful pace. You can follow him; Erin and Sami are waiting by the board."
       "Ron accepted the invitation and walked to Maple Drive."
       :after #("choose-ron") :reveal #(#(ron.id road.id))
       :pattern "invite ?thing to the gift")

      (Beat "raise-board" "raise-board" erin.id
       "With Ron watching from a little way back, you help Erin and Sami lift the board from the low rest. You settle its bottom on the easel and lean the top against the support. The painted trees stand upright at last. Erin steps aside so Ron can see the red roof between them. A breeze moves the paper sign, if it is still tied there, but the board stays on its support."
       "The board is upright on the easel."
       :after #("invite-ron") :reveal #(#(board easel))
       :pattern "raise the gift with ?thing")

      (Beat "ron-touch" "ron-touch" ron.id
       "Ron comes close enough to see the small red roof. He follows a painted branch with one finger, without touching the paint. ‘That's the tree I meant,’ he says. ‘You remembered the bend.’ Erin says the board is his gift. Ron accepts it with a smile and asks if it can stay on the easel while he looks. She is glad to leave it there."
       "Ron saw and accepted the large board."
       :after #("raise-board") :pattern "offer the painted trees to ?thing")

      (Beat "ron-end" "ron-end" sami.id
       "Sami takes a place beside Ron and points out a tiny bird high in the painted tree. Ron had missed it. ‘You were busy looking at the roof,’ Sami says. ‘I was busy looking at the tree,’ Ron answers. Erin lets them disagree about which was worth seeing first. The board remains upright on the easel, and the empty cart stays at the turning patch."
       "Ron visits the upright gift."
       :after #("ron-touch") :pattern "leave the view with ?thing")

      (Beat "choose-visit" "choose-visit" sami.id
       "‘Let's take Ron a small picture first,’ you say. Sami likes having a reason to walk over and talk to him. Erin agrees to draw the trees and leave the large board flat until Ron has seen the picture. ‘I can still give him the whole thing,’ she says. The board is on the low rest for now; Sami has not left."
       "Sami chose to visit Ron with a small picture."
       :after #("compare") :group "visit-choice"
       :pattern "choose samis visit with ?thing")

      (Beat "make-picture" "make-picture" erin.id
       "Erin draws the line of trees on a sheet of paper, then adds the little red roof. She folds the sheet once, leaving the drawing on the inside. ‘It isn't the gift,’ she says. ‘It will give Ron something to see while the board waits here.’ She hands the folded picture to you. Sami leans over your shoulder and spots the tiny bird she has added."
       "Erin made a small picture and gave it to the visitor."
       :after #("choose-visit") :reveal #(#(picture "pack"))
       :pattern "draw the small view with ?thing")

      (Beat "settle-board" "settle-board" sami.id
       "You help Sami and Erin lift the board from the low rest and lay it flat on the bench. The painted face is up, and the bench supports the long ends better than the little cart did. Erin can stay beside it while Sami visits Ron. She watches the corner of the painting in the breeze. ‘I can keep an eye on this,’ she says."
       "The large board is flat on the bench with Erin nearby."
       :after #("make-picture") :reveal #(#(board bench))
       :pattern "settle the gift with ?thing")

      (Beat "travel-sami" "travel-sami" sami.id
       "Sami checks that you have Erin's folded picture, then looks back at her beside the bench. ‘I'll tell Ron the big one has not learned to ride a cart.’ Erin calls after him, ‘Tell him the cart has not learned to carry the big one!’ Sami laughs and sets off for Red Sill. You can follow with the picture."
       "Sami went to Red Sill while Erin stayed by the board."
       :after #("settle-board") :carry #(picture)
       :reveal #(#(sami.id sill.id))
       :pattern "send ?thing to ron")

      (Beat "show-picture" "show-picture" ron.id
       "You unfold Erin's drawing for Ron. Sami points to the red roof, then lets Ron take the sheet. Ron finds the small bird before either of you points it out. ‘I'd like to see the big one too,’ he says. Sami explains that it is waiting flat on Maple Drive. Ron keeps the picture and says he will arrange another visit for the board."
       "Ron received the small picture and wants to see the board later."
       :after #("travel-sami") :carry #(picture)
       :reveal #(#(picture ron.id))
       :pattern "show the small view to ?thing")

      (Beat "visit-end" "visit-end" ron.id
       "Ron folds the picture with care and holds it by its clean edge. Sami offers to walk with him when he goes to see Erin's board another day. ‘I'll take my time with this one first,’ Ron says, opening the fold just enough to find the bird again. On Maple Drive the large painted board is still flat on the bench beside Erin."
       "Ron keeps the picture; the large board waits on the bench."
       :after #("show-picture") :pattern "leave the small view with ?thing")

      (Beat "move-sign" "move-sign" sign
       "You undo the string holding the paper sign to the board and lay the sign on the little tray. Its large letters are still easy to read. Without the sign, the painted trees have the whole face of the board to themselves. The string curls beside the paper. The sign will stay on the tray even if the board is moved again. Erin can find it there."
       "The joke sign is on the tray instead of the board."
       :after #("roll-test") :reveal #(#(sign tray))
       :pattern "untie ?thing from the gift")

      (Beat "erin-mat" "erin-mat" erin.id
       "Erin says her real doormat is a plain cream oval of coir. ‘It does its work without asking for a sign quite this size.’ She laughs at Sami's idea, but does not want the mat brought out for the joke. It belongs at her home. The paper sign and the painted board are separate things, made for this particular afternoon."
       "Erin distinguished her doormat from the joke sign."
       :after #("read-joke") :pattern "ask ?thing about the real mat")

      (Beat "sami-mistake" "sami-mistake" sami.id
       "Sami holds his hands apart to show how far the board reached beyond the cart. ‘I saw the middle sitting well and stopped looking at the ends,’ he says. ‘Then I turned the wheels.’ He gives the little cart an uncertain look. ‘It was a useful try, though I'd rather not try catching the board a second time.’ His smile returns at that."
       "Sami described what he missed before the cart turned."
       :after #("roll-test") :pattern "ask ?thing about the turn")

      (Beat "ron-pref" "ron-pref" ron.id
       "Ron says he likes pictures with a small detail that takes a while to find. ‘A bird, perhaps, or a window between the trees. Something that lets me look again tomorrow.’ He smiles and taps a finger against his sleeve. ‘If you see a little thing in a picture before I do, don't tell me at once. Let me have a chance to find it.’"
       "Ron described the sort of detail he enjoys."
       :pattern "ask ?thing about pictures"))

    :rooms [road.id sill.id home.id]
    :closed [home.id]
    :cast {erin.id road.id sami.id road.id ron.id sill.id}
    :props {mat.id home.id
            board road.id sign board cart road.id patch road.id
            rest road.id easel road.id bench road.id tray road.id
            picture None}
    :local {board (Entity "feature" "the painted board" #("board" "gift")
                         "A large board painted with trees and a small red roof.")
            sign (Entity "feature" "the paper sign" #("sign")
                        "A paper sign with large letters: WIPE YOUR BOOTS.")
            cart (Entity "feature" "the little cart" #("cart")
                        "A low cart with a small top and wheels.")
            patch (Entity "feature" "the turning patch" #("patch")
                         "A clear patch beside the public path.")
            rest (Entity "feature" "the low rest" #("rest")
                        "A low support for the large board.")
            easel (Entity "feature" "the easel" #("easel")
                         "A support for holding a board upright.")
            bench (Entity "feature" "the gift bench" #("bench")
                         "A long bench with room for the board to lie flat.")
            tray (Entity "feature" "the paper tray" #("tray")
                        "A small tray for paper.")
            picture (Entity "item" "the small picture" #("picture")
                           "A folded drawing of trees and a little red roof.")}
    :fixtures [mat.id board sign cart patch rest easel bench tray]
    :open-holders {board "on" cart "on" patch "on" rest "on"
                   easel "on" bench "on" tray "on"}
    :aliases {erin.id #("erin") sami.id #("sami") ron.id #("ron")
              mat.id #("doormat" "mat")}
    :answers {"where is the gift" gift-place
              "where is the cart" cart-place
              "where is the sign" sign-place
              "where is the small picture" picture-place
              "where is the doormat" mat-place
              "where is sami" sami-place
              "where is ron" ron-place
              "what did the cart show" cart-result
              "who is travelling" travel-plan
              "what has ron received" ron-gift}
    :village v))

(setv common
  #("read the sign with sami"
    "where is the gift"
    "what did the cart show"
    "ask erin about the gift"
    "measure the gift with erin"
    "where is the gift"
    "load the gift with sami"
    "where is the gift"
    "what did the cart show"
    "where is the cart"
    "roll the cart with sami"
    "where is the gift"
    "where is the cart"
    "what did the cart show"
    "lift the gift clear with erin"
    "where is the gift"
    "what did the cart show"
    "weigh the visits with sami"))

(setv walkthroughs
  {"ron-end"
   (+ common
      #("choose rons visit with erin"
        "who is travelling"
        "go to red sill"
        "where is ron"
        "invite ron to the gift"
        "where is ron"
        "who is travelling"
        "go to maple drive"
        "where is the gift"
        "raise the gift with erin"
        "where is the gift"
        "offer the painted trees to ron"
        "what has ron received"
        "leave the view with sami"))
   "visit-end"
   (+ common
      #("choose samis visit with sami"
        "who is travelling"
        "where is the small picture"
        "draw the small view with erin"
        "where is the small picture"
        "where is the gift"
        "settle the gift with sami"
        "where is the gift"
        "where is sami"
        "send sami to ron"
        "where is sami"
        "who is travelling"
        "go to red sill"
        "where is the small picture"
        "show the small view to ron"
        "where is the small picture"
        "what has ron received"
        "leave the small view with ron"))})

(setv optional-walkthroughs
  {"ron-end"
   (+ common
      #("where is the sign"
        "untie sign from the gift"
        "where is the sign"
        "ask erin about the real mat"
        "ask sami about the turn"
        "choose rons visit with erin"
        "go to red sill"
        "ask ron about pictures"
        "invite ron to the gift"
        "go to maple drive"
        "where is the gift"
        "raise the gift with erin"
        "where is the gift"
        "offer the painted trees to ron"
        "leave the view with sami"))
   "visit-end"
   (+ common
      #("ask erin about the real mat"
        "ask sami about the turn"
        "where is the sign"
        "untie sign from the gift"
        "where is the sign"
        "choose samis visit with sami"
        "draw the small view with erin"
        "where is the gift"
        "settle the gift with sami"
        "where is the gift"
        "send sami to ron"
        "go to red sill"
        "ask ron about pictures"
        "show the small view to ron"
        "leave the small view with ron"))})

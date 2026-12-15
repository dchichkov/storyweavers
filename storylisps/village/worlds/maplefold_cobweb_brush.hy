"A wide gift finds two ways to meet its owner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "maplefold-cobweb-brush")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      ron (v.fact "ron-ford")
      cobweb (v.fact "maplefold-cobweb")
      street (v.fact "maple-drive")
      road (v.fact "red-sill")
      box "cobweb-gift-box"
      ground "cobweb-gift-ground"
      ledge "cobweb-gift-ledge"
      satchel "cobweb-gift-satchel"
      cart "cobweb-gift-cart"
      board "cobweb-gift-board"
      mat "cobweb-gift-mat")

(assert (= (brush.attribute "base") "wood"))
(assert (= (brush.one "owner") erin.id))
(assert (brush.allowed? "shift" erin.id))
(assert (and (= (get erin.fields "pronouns") "she")
             (= (get sami.fields "pronouns") "he")
             (= (get ron.fields "pronouns") "he")
             (= (get cobweb.fields "pronouns") "it")))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("maplefold-cobweb-brush" "erin-muir" "sami-park"
                     "ron-ford" "maplefold-cobweb" "maple-drive" "red-sill"))

(defn brush-place [w]
  (at-item w brush.id))

(defn gift-place [w]
  (+ (at-item w box) " " (at-item w cart)))

(defn gift-plan [w]
  (cond
    (in "cart-end" w.story)
      "The box has reached Red Sill on the board and cart."
    (in "visit-end" w.story)
      "The box rests on the mat on Maple Drive, where Erin has come to see it."
    (in "wheel-cart" w.story)
      "Sami has brought the box to Red Sill on a cart. Erin can see it there."
    (in "turn-box" w.story)
      "The box is on the mat on Maple Drive, with its opening turned toward Erin."
    (in "place-box" w.story)
      "The box is on the mat on Maple Drive; its opening has not yet been turned."
    (in "load-box" w.story)
      "The box is on the board on the cart, still on Maple Drive."
    (in "choose-cart" w.story)
      "Sami has chosen to bring the box to Erin, but has not taken it there yet."
    (in "choose-visit" w.story)
      "Erin has chosen to come to the box. The box has not gone to Red Sill."
    (in "steady-box" w.story)
      "The box is back on the ground after the short cart tipped."
    (in "test-cart" w.story)
      "The box is on the short cart, with one end tipping."
    True
      "The box is on the ground on Maple Drive."))

(defn erin-place [w]
  (at-item w erin.id))

(defn cart-test [w]
  (cond
    (in "steady-box" w.story)
      "Sami tried the box on the short cart. It tipped, and Ron helped him bring it back to the ground."
    (in "test-cart" w.story)
      "Sami has tried the box on the short cart. One end is tipping."
    True
      "Sami has not yet tried the box on the cart."))

(defn brush-plan [w]
  (cond
    (in "set-brush" w.story)
      (+ "Erin set her brush on the ledge as a size guide. " (brush-place w))
    True
      "Erin has her brush. She brought it out from its hook and has not set it down."))

(defn cobweb-plan [w]
  (cond
    (in "visit-end" w.story)
      "Erin can take the box home later. Cobweb is not outside."
    (in "cart-end" w.story)
      "Erin can see the box on Red Sill. Cobweb is not outside."
    True
      "The box is a gift for Erin and Cobweb. Cobweb is not outside."))

(setv story-type
  (connected-story
    "Erin and the Box That Wouldn't Fit"
    street.id
    "Sami's satchel opens with a snap, but the wooden box beside it is much too wide to go inside. ‘It looked smaller by itself,’ he says. Ron has a hand over his mouth. Erin arrives with Cobweb's brush, and Sami quickly stands in front of the box. A corner still shows past his coat."
    "Help Sami and Erin find a way for Erin to see Cobweb's gift."
    {"cart-end" #("gift-on-red-sill"
                  "Erin can see the box on Red Sill, still supported by the board and cart.")
     "visit-end" #("gift-on-maple-drive"
                   "Erin can see the box on its mat on Maple Drive.")}

    #((Beat "surprise" "uncover-surprise" sami.id
       "Sami steps aside. The box has a broad opening and a smooth wooden bottom. ‘For Cobweb,’ he says, with a bright smile. ‘I meant to carry it over to Erin, but my satchel has other ideas.’ Ron taps the satchel's narrow mouth. Erin laughs and kneels beside the box. ‘Oh! That's a proper place to curl up.’"
       "Sami showed Erin the box."
       :pattern "uncover the surprise with ?thing")

      (Beat "cat-size" "discuss-cat-size" erin.id
       "Erin holds up Cobweb's small brush. Its tan wooden back nearly disappears in her hand. ‘Cobweb is small too, but it likes room to turn,’ she says. She brought the brush out from its hook at home and has kept it herself. ‘We could use this to show the size, without bringing a shy cat into the street.’"
       "Erin offered her brush as a size guide."
       :after #("surprise") :pattern "discuss cobwebs size with ?thing")

      (Beat "set-brush" "set-brush" erin.id
       "At your suggestion, Erin sets her own brush on the low ledge beside the box. The little oval of wood makes the opening look wider still. ‘That's a better guide than my hand,’ Sami says. Erin runs a finger along the edge of the box without touching the brush again. ‘Cobweb could turn around in there, I think.’"
       "Erin set her brush on the ledge."
       :after #("cat-size") :reveal #(#(brush.id ledge))
       :pattern "set the brush aside with ?thing")

      (Beat "send-erin" "arrange-meeting" erin.id
       "Erin has to go along Red Sill for a short while. Sami says he will try to bring the box there, so she can see how it travels before taking it home. ‘I'll wait on the street,’ she says. She leaves her brush on the ledge for the size test and heads toward the next road. Ron watches Sami eye the cart."
       "Erin went to Red Sill and left her brush on the ledge."
       :after #("set-brush") :reveal #(#(erin.id road.id))
       :pattern "arrange the meeting with ?thing")

      (Beat "test-cart" "test-short-cart" sami.id
       "You ask Sami to try the short cart. He and Ron lift the box onto it. For a moment it rests there, then the far end dips with a wooden clack. Sami catches the near edge before it can slide. ‘I thought the middle would hold it,’ he says. The box is still on the cart, but it is not steady."
       "The box tipped on the short cart."
       :after #("send-erin") :reveal #(#(box cart))
       :pattern "test the short cart with ?thing")

      (Beat "steady-box" "steady-wide-box" ron.id
       "Ron braces the cart while Sami lifts the box back onto the clear ground. The wheels stop rattling. Ron looks at the short bed, then at the long board lying beside it. ‘I missed that overhang too,’ he says quietly. ‘We can make a longer base, or Erin can come here. First let's give the box a rest.’"
       "Ron and Sami returned the box to the ground."
       :after #("test-cart") :reveal #(#(box ground))
       :pattern "steady the wide box with ?thing")

      (Beat "compare-routes" "compare-gift-routes" sami.id
       "Sami holds one end of the board above the cart without setting it down. ‘It could make the bed longer. We'd still have to lift the box and wheel it along Red Sill.’ Ron points to a mat near the ledge. ‘Or Erin could come back and see it here. Less travel for the box, more for her.’ Sami waits for your advice."
       "Sami and Ron compared two ways to show Erin the gift."
       :after #("steady-box") :pattern "compare the routes with ?thing")

      (Beat "choose-cart" "choose-cart-route" sami.id
       "You suggest bringing the box to Erin. Sami nods toward the board. ‘Let's try the longer base. I want her to see that the box can travel before she decides where to keep it.’ Ron offers to help with the lift. The board is still beside the cart, and the box remains on the ground while they make room."
       "Sami chose to take the box to Erin."
       :after #("compare-routes") :group "gift-route"
       :pattern "choose the cart route with ?thing")

      (Beat "set-board" "extend-cart-base" sami.id
       "Sami and Ron lay the long board across the cart bed. Its ends reach well beyond the wheels, and its middle rests flat. You press lightly on each end while Sami holds the cart still; neither end drops to the ground. ‘Now the box has somewhere to rest,’ he says. The box itself is still beside them."
       "Sami and Ron placed the board on the cart."
       :after #("choose-cart") :reveal #(#(board cart))
       :pattern "extend the cart base with ?thing")

      (Beat "load-box" "load-gift-box" sami.id
       "With you watching the far end, Sami and Ron lift the box onto the board. This time its bottom has support from end to end. The cart gives a small squeak but does not tip. Sami moves his hand away, then puts it back on the cart handle. ‘That looks better. I'll go slowly enough to see if it shifts.’"
       "The box rests on the board on the cart."
       :after #("set-board") :reveal #(#(box board))
       :pattern "load the gift box with ?thing")

      (Beat "wheel-cart" "wheel-gift-cart" sami.id
       "Sami wheels the cart along the public road to Red Sill. The board stays on the cart and the box stays on the board. At the corner he pauses, then continues until Erin can see him. ‘It came this far!’ he calls. She steps nearer to inspect the wide opening. You can follow them along the same road."
       "Sami brought the supported box to Red Sill on the cart."
       :after #("load-box") :reveal #(#(cart road.id) #(sami.id road.id))
       :pattern "wheel the gift cart with ?thing")

      (Beat "cart-end" "present-travelling-gift" erin.id
       "Erin bends to see the box on its long board. ‘It has room for Cobweb and its tail,’ she says, with a smile at Sami. He shows her how the board supports both ends. She asks to leave it there for a moment while she thinks about carrying it home. A breeze moves her hair; the box stays still."
       "Erin saw the supported box on Red Sill."
       :after #("wheel-cart") :pattern "present the travelling gift to ?thing")

      (Beat "choose-visit" "choose-erin-visit" erin.id
       "You tell Erin about the short cart and the tipping box. She listens, then looks back toward Maple Drive. ‘I can come to it,’ she says. ‘I'd rather see where it sits than have Sami lift it again just for me.’ She has made her choice, but she has not left Red Sill and the box has not moved."
       "Erin chose to return to the box."
       :after #("compare-routes") :group "gift-route"
       :pattern "choose the visit with ?thing")

      (Beat "return-erin" "send-erin-back" erin.id
       "Erin heads back toward Maple Drive, leaving you to follow when you are ready. ‘Tell Sami I won't mind finding it on the ground,’ she says, then laughs. ‘He may already have heard me.’ At the corner she turns and lifts a hand. The short walk gives her a little time to think where Cobweb might like the box."
       "Erin returned to Maple Drive."
       :after #("choose-visit") :reveal #(#(erin.id street.id))
       :pattern "send back ?thing")

      (Beat "place-box" "place-box-on-mat" sami.id
       "Back on Maple Drive, you point out the mat to Sami. He and Ron lift the box just far enough to set it on the mat, beside the ledge. The mat keeps its wooden bottom off the paving. ‘No cart needed,’ Sami says. Erin crouches near the box, though the opening is turned a little away from her."
       "Sami and Ron placed the box on the mat."
       :after #("return-erin") :reveal #(#(box mat))
       :pattern "place the box on the mat with ?thing")

      (Beat "turn-box" "turn-gift-opening" ron.id
       "Ron takes one side of the box while Sami takes the other. At your request they turn it on the mat until its opening faces Erin. The mat stays underneath. Erin can see the whole smooth bottom now, and the brush on the ledge gives her a familiar measure beside it. ‘There's even room for a little blanket,’ she says."
       "Ron and Sami turned the opening toward Erin."
       :after #("place-box") :pattern "turn the opening with ?thing")

      (Beat "visit-end" "present-settled-gift" erin.id
       "Erin settles on her heels beside the box. From here she can see its opening and the brush at the same time. ‘I like it down here,’ she says. ‘I can tell how low the way in is.’ Sami smiles at the mat. The box has not gone on a journey, but Erin has found something useful by coming to it."
       "Erin saw the box on its mat on Maple Drive."
       :after #("turn-box") :pattern "present the settled gift to ?thing")

      (Beat "satchel-detail" "ask-satchel-size" sami.id
       "Sami opens the satchel wide with both hands. Its mouth is still much narrower than the box. ‘I saw the box beside a big table and thought it would be easy to carry,’ he says. ‘Then I saw it beside my bag.’ He lets the satchel close with a soft snap and gives you a quick smile."
       "Sami explained why he expected the box to fit."
       :after #("surprise") :pattern "ask ?thing about the satchel")

      (Beat "brush-detail" "ask-brush-owner" erin.id
       "Erin says the small brush is hers and that she uses it to groom Cobweb. The wood has a plain back, and its round edge sits easily in her hand. ‘You can use it to judge the size while it's there,’ she says. ‘I'll see to it afterward.’ She is speaking about the brush, not offering the cat for a test."
       "Erin explained her brush and its use."
       :after #("set-brush") :pattern "ask ?thing about the brush")

      (Beat "cart-detail" "ask-cart-mistake" ron.id
       "Ron holds his hands apart to show the length of the cart bed, then widens the gap for the box. ‘I watched the middle and forgot the ends,’ he says. ‘Sami did too. When the end dipped, we found out what our eyes had missed.’ He looks at the board. ‘A longer base is one answer, but it isn't the only one.’"
       "Ron described what the cart test showed."
       :after #("steady-box") :pattern "ask ?thing about the tipping")

      (Beat "wish-detail" "ask-gift-wish" sami.id
       "Sami says he made the box broad because he wanted Cobweb to have a choice of positions. ‘A small cat can still want a big bed,’ he says. He had hoped the gift would be easy to carry as well. The two hopes did not quite fit together, and he is curious to see what Erin makes of the space inside."
       "Sami explained why he wanted a broad box."
       :after #("surprise") :pattern "ask ?thing about the gift")
      )

    :rooms [street.id road.id]
    :cast {erin.id street.id sami.id street.id ron.id street.id}
    :props {brush.id erin.id box ground ground street.id ledge street.id
            satchel ground cart street.id board ground mat ground}
    :local
      {box (Entity "feature" "the wooden box" #("box" "gift")
             "A broad wooden box with a smooth bottom and a wide opening.")
       ground (Entity "feature" "the clear ground" #("ground")
                "A clear patch of paving beside the path.")
       ledge (Entity "feature" "the low ledge" #("ledge")
               "A low ledge beside the clear ground.")
       satchel (Entity "feature" "Sami's satchel" #("satchel")
                 "A satchel with a narrow mouth and a latch that snaps shut.")
       cart (Entity "feature" "the short cart" #("cart")
              "A small cart with wheels and a short, flat bed.")
       board (Entity "feature" "the long board" #("board")
               "A flat wooden board, longer than the cart bed.")
       mat (Entity "feature" "the small mat" #("mat")
             "A mat large enough for the bottom of the box.")}
    :details {brush.id "Cobweb's small, oval brush has a plain tan wooden back and a round edge."}
    :aliases {erin.id #("erin") sami.id #("sami") ron.id #("ron")
              brush.id #("brush" "cobwebs brush")}
    :fixtures [brush.id box ground ledge satchel cart board mat]
    :open-holders {ground "on" ledge "on" cart "on" board "on" mat "on"}
    :answers {"where is the brush" brush-place
              "where is the gift" gift-place
              "what is the gift plan" gift-plan
              "where is erin" erin-place
              "what happened to the cart" cart-test
              "what did erin do with the brush" brush-plan
              "where is cobweb" cobweb-plan}
    :village v))

(setv common
  #("uncover the surprise with sami"
    "discuss cobwebs size with erin"
    "set the brush aside with erin"
    "arrange the meeting with erin"
    "test the short cart with sami"
    "steady the wide box with ron"
    "compare the routes with sami"))

(setv walkthroughs
  {"cart-end"
    (+ common
       #("choose the cart route with sami"
         "extend the cart base with sami"
         "load the gift box with sami"
         "wheel the gift cart with sami"
         "go to red sill"
         "present the travelling gift to erin"))
   "visit-end"
    (+ common
       #("go to red sill"
         "choose the visit with erin"
         "send back erin"
         "go to maple drive"
         "place the box on the mat with sami"
         "turn the opening with ron"
         "present the settled gift to erin"))})

(setv optional-walkthroughs
  {"cart-end"
    (+ #("uncover the surprise with sami"
         "ask sami about the satchel"
         "ask sami about the gift"
         "discuss cobwebs size with erin"
         "set the brush aside with erin"
         "ask erin about the brush"
         "arrange the meeting with erin"
         "test the short cart with sami"
         "steady the wide box with ron"
         "ask ron about the tipping"
         "compare the routes with sami")
       #("choose the cart route with sami"
         "extend the cart base with sami"
         "load the gift box with sami"
         "wheel the gift cart with sami"
         "go to red sill"
         "present the travelling gift to erin"))
   "visit-end"
    (+ common
       #("ask ron about the tipping"
         "ask sami about the satchel"
         "go to red sill"
         "choose the visit with erin"
         "send back erin"
         "go to maple drive"
         "place the box on the mat with sami"
         "turn the opening with ron"
         "ask erin about the brush"
         "ask sami about the gift"
         "present the settled gift to erin"))})

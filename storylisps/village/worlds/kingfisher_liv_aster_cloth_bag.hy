"Liv and Mo make room for two turns with one small bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "liv-aster-cloth-bag")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      patch "aster-turn-patch"
      box "aster-turn-box"
      chalk "aster-turn-chalk"
      blue "aster-turn-blue"
      list-id "aster-turn-list"
      parcel "aster-turn-parcel"
      crate "aster-turn-crate"
      tray "aster-turn-tray")

(assert (= (bag.attribute "base") "cloth"))
(assert (= (bag.one "owner") liv.id))
(assert (bag.allowed? "lend" liv.id))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (mo.one "parent") liv.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("liv-aster-cloth-bag" "liv-aster" "mo-aster"
                     "kingfisher-23-leat-road" "leat-road"))

(defn bag-place [w]
  (at-item w bag.id))

(defn chalk-place [w]
  (+ (at-item w chalk) " " (at-item w blue)))

(defn promise-state [w]
  (cond
    (in "liv-first" w.story)
    "Liv had promised Mo the first turn. Mo agreed to let Liv go first instead; the visitor promised to see that Mo still gets a turn."
    (in "mo-first" w.story)
    "Liv promised Mo the first turn. The visitor promised to help Mo return the bag for Liv's shopping afterward."
    (in "visitor-promise" w.story)
    "Liv promised Mo the first turn. The visitor promised to help with both turns, and to ask them if the order needs to change."
    (in "remember" w.story)
    "Liv promised Mo a turn with the bag before her shopping. The visitor has not yet promised to help."
    True
    "Liv says she made Mo a promise about the bag, but has not yet said what it was."))

(defn bag-contents [w]
  (setv has-chalk (= (.get w.positions chalk) bag.id)
        has-blue (= (.get w.positions blue) bag.id)
        has-parcel (= (.get w.positions parcel) bag.id))
  (cond
    (and has-chalk has-blue) "The chalk pieces, including the blue piece, are in Liv's bag."
    has-parcel "The paper parcel is in Liv's bag."
    True "The chalk and the paper parcel are not in Liv's bag."))

(defn shopping-state [w]
  (cond
    (in "liv-unload" w.story)
    "Liv has taken her parcel out of the bag and set it on the crate."
    (in "mo-load" w.story)
    "Liv has placed her parcel in the bag after Mo's turn."
    (in "liv-load" w.story)
    "Liv has placed her parcel in the bag before Mo's turn."
    True
    "Liv's parcel is on the crate; she has not put it in the bag."))

(defn box-state [w]
  (if (in "test-box" w.story)
    "Mo lifted the box and its loose bottom let the blue chalk fall onto the patch."
    "Mo's box is on the road. The blue chalk is still inside it."))

(setv story-type
  (connected-story
    "The First Turn of Liv's Cream Bag"
    road.id
    "A sheet of paper slides across Leat Road. Mo's chalk box has opened, and pieces of chalk lie on the paving beside their boots. Liv reaches for the paper with one hand and holds an empty cream cloth bag in the other. ‘Wait,’ she says. ‘I promised you something about this bag, Mo.’ A small paper parcel sits on a crate nearby."
    "Help Liv and Mo keep their two turns with Liv's bag."
    {"mo-end" #("chalk-first" "Mo's chalk is on the tray, and Liv's parcel is in the bag on the crate.")
     "liv-end" #("shopping-first" "Liv's parcel is on the crate, and Mo's chalk is in the bag on the tray.")}
    #(
      (Beat "catch-list" "catch-list" liv.id
        "You catch the sheet against the paving before it reaches the curb. Liv takes it from you and smooths a fold with her thumb. ‘My shopping list. Thank you!’ Her quick smile disappears as Mo crouches beside the open box. The chalk makes a dry little clatter. Liv keeps the bag in her other hand while she looks at them."
        "The visitor caught the list and gave it to Liv."
        :reveal #(#(list-id liv.id))
        :pattern "catch the list with ?thing")

      (Beat "remember" "remember-turn" mo.id
        "Mo looks up. ‘You said I could have the bag first, for my chalk.’ Liv nods. She had offered it before coming outside; she meant to use it for shopping after Mo was done. ‘I nearly forgot when my list blew away,’ she says. Mo presses a finger against the open box. ‘I didn't forget.’"
        "Mo helped Liv remember her promise of the first turn."
        :after #("catch-list")
        :pattern "ask ?thing to remember the promise")

      (Beat "visitor-promise" "promise-turns" liv.id
        "You promise to help Mo get a turn and to see that Liv gets the bag for her shopping. If the order needs to change, you will ask them both, not decide for them. Liv's voice is warm. ‘That would help. It's my bag, so I'll lend it when we're ready.’ Mo nods, but keeps watching the chalk."
        "The visitor promised to help both people and ask about any change."
        :after #("remember")
        :pattern "promise both turns to ?thing")

      (Beat "test-box" "test-box" mo.id
        "Mo lifts the chalk box by its sides. ‘I can carry it in this!’ The bottom slips open, and one blue piece drops onto the patch with a sharp tap. Mo sets the box down and looks at the chalk. ‘Oh. I thought the bottom was shut.’ Liv waits while Mo tries pressing it back, but it falls open again."
        "The box bottom opened and the blue chalk fell onto the patch."
        :after #("visitor-promise")
        :reveal #(#(blue patch))
        :pattern "test the box with ?thing")

      (Beat "consider" "consider-turns" mo.id
        "Mo gathers the loose bottom against the box but does not lift it again. ‘The bag would hold them,’ they say. Liv points to the parcel on the crate. She wants to carry it while she shops, but she remembers what she said to Mo. Mo studies the parcel. ‘I could wait, if I still get my turn.’ Liv listens."
        "Mo and Liv considered which turn should come first."
        :after #("test-box")
        :pattern "weigh the two turns with ?thing")

      (Beat "mo-first" "choose-mo-first" mo.id
        "You suggest keeping the first turn as Liv promised. Mo's face lights up. ‘Then I can move the chalk before any more rolls away.’ Liv agrees to lend them the bag now and asks for it back afterward for her parcel. Mo points to the tray as a place for the chalk later. Nobody has moved the bag yet."
        "Mo will use the bag first, then return it to Liv."
        :after #("consider") :group "turn-order"
        :pattern "choose the first turn for ?thing")

      (Beat "mo-loan" "lend-mo-first" liv.id
        "Liv opens her hand and offers the cream bag to Mo. They take the firm grip carefully, leaving the chalk where it is for the moment. ‘It's light,’ Mo says, turning the gray trim toward the sun. Liv keeps her shopping list and looks at the parcel. ‘Call me when you're ready to give it back.’"
        "Liv lent the bag to Mo for the first turn."
        :after #("mo-first")
        :reveal #(#(bag.id mo.id))
        :pattern "offer the first turn through ?thing")

      (Beat "mo-pack" "pack-chalk-first" mo.id
        "You hold the loose box bottom clear while Mo picks up the chalk from the patch. The pieces click together as they go into the bag; the blue one goes in last. Mo lifts the bag a little and smiles. ‘It stayed in!’ The box remains on the paving, and the chalk is hidden inside the bag Mo holds."
        "Mo put all the chalk into Liv's bag."
        :after #("mo-loan")
        :reveal #(#(chalk bag.id) #(blue bag.id))
        :pattern "gather the chalk with ?thing")

      (Beat "mo-empty" "empty-chalk-first" mo.id
        "Mo carries the bag a short way to the tray and tips the chalk onto it. A blue piece rolls toward the edge; you catch it with one finger. ‘That one always goes first,’ Mo says. They set it beside the other pieces. The bag is empty again, and the chalk can be seen on the tray."
        "Mo emptied the chalk from the bag onto the tray."
        :after #("mo-pack")
        :reveal #(#(chalk tray) #(blue tray))
        :pattern "empty the chalk with ?thing")

      (Beat "mo-return" "return-after-chalk" mo.id
        "Mo brings the empty bag to Liv and puts the grip into her hand. ‘Your turn,’ they say. Liv takes it without folding it away. She glances at the chalk on the tray, then at the paper parcel. ‘You kept enough room for every piece.’ Mo picks up the open box to see whether its bottom will stay in place."
        "Mo returned the empty bag to Liv."
        :after #("mo-empty")
        :reveal #(#(bag.id liv.id))
        :pattern "return the empty bag with ?thing")

      (Beat "mo-load" "load-after-chalk" liv.id
        "Liv lifts the paper parcel from the crate and slides it into her bag. The cloth opens around the parcel without covering her list, which she keeps in her hand. ‘This is what I needed it for,’ she says. Mo is still busy with the box. Liv leaves the grip open in case she needs to look at the parcel again."
        "Liv put the parcel into the bag after Mo's turn."
        :after #("mo-return")
        :reveal #(#(parcel bag.id))
        :pattern "load the parcel after chalk with ?thing")

      (Beat "mo-end" "finish-chalk-first" liv.id
        "Liv rests the bag on the crate while she reads her list. The parcel stays inside, and the cream cloth settles around it. On the tray Mo lines up the chalk, blue at one end. ‘I can fix the box later,’ they say. Liv gives them a pencil mark on the list to show she has heard."
        "Liv set the bag with her parcel on the crate."
        :after #("mo-load")
        :reveal #(#(bag.id crate))
        :pattern "finish the chalk first turn with ?thing")

      (Beat "liv-first" "choose-liv-first" mo.id
        "You ask whether Mo really wants to let Liv go first. Mo looks at the chalk, then at the tray. ‘It can stay there a little. But I still want the bag after.’ Liv agrees and thanks them for changing the first promise. You promise to help them get their turn afterward. The bag and parcel have not moved."
        "Mo released the first turn on condition of a later turn."
        :after #("consider") :group "turn-order"
        :pattern "offer the first turn away with ?thing")

      (Beat "liv-load" "load-before-chalk" liv.id
        "Liv lifts the parcel from the crate and slips it into the bag she is holding. The paper gives a soft crackle against the cloth. She reads one line of her list, then gives Mo a quick smile. ‘I can sort this now and give you the bag back soon.’ The chalk remains beside the open box."
        "Liv put the parcel into the bag for her first turn."
        :after #("liv-first")
        :reveal #(#(parcel bag.id))
        :pattern "load the parcel before chalk with ?thing")

      (Beat "liv-rest" "rest-shopping-bag" liv.id
        "Liv sets the bag on the crate so she can use both hands on the list. The parcel remains inside. A corner of paper shows above the cream cloth. Mo watches from the patch, keeping a boot beside the blue chalk. ‘I can see it from here,’ they say. Liv traces a line on the list and nods."
        "Liv set the bag and parcel on the crate."
        :after #("liv-load")
        :reveal #(#(bag.id crate))
        :pattern "rest the shopping bag with ?thing")

      (Beat "liv-unload" "unload-shopping" liv.id
        "Liv checks the parcel against her list, then takes it out and leaves it on the crate. ‘That's the one,’ she says. She lifts the empty bag by its grip and turns toward Mo. The paper parcel no longer fills it. Mo moves their boot away from the chalk and holds out a hand, waiting for Liv to offer the bag."
        "Liv took the parcel out and took up the empty bag."
        :after #("liv-rest")
        :reveal #(#(parcel crate) #(bag.id liv.id))
        :pattern "clear the shopping parcel with ?thing")

      (Beat "liv-loan" "lend-after-shopping" liv.id
        "Liv places the empty bag in Mo's waiting hand. ‘I haven't forgotten your turn,’ she says. Mo runs a finger along the gray trim, then opens the bag wide. You move the loose box bottom aside so they can reach the chalk. The parcel stays on the crate with Liv's list in her hand."
        "Liv lent the empty bag to Mo after her turn."
        :after #("liv-unload")
        :reveal #(#(bag.id mo.id))
        :pattern "offer the later turn through ?thing")

      (Beat "liv-pack" "pack-chalk-later" mo.id
        "Mo picks up the chalk and drops it into the bag. The blue piece catches at the edge, so you hold the cloth open while they push it in. ‘There,’ Mo says, lifting the bag by its grip. Nothing falls through the bottom. The open box is still on the paving, but the patch is clear of chalk."
        "Mo put the chalk into Liv's bag after Liv's turn."
        :after #("liv-loan")
        :reveal #(#(chalk bag.id) #(blue bag.id))
        :pattern "gather the later chalk with ?thing")

      (Beat "liv-end" "finish-shopping-first" mo.id
        "Mo sets the bag on the tray. It leans a little, but the chalk stays inside. ‘I want to keep it there while I fix my box,’ they say. Liv leaves the parcel on the crate and folds her list once. Mo presses the loose bottom into the box again, this time with both thumbs."
        "Mo set the bag containing the chalk on the tray."
        :after #("liv-pack")
        :reveal #(#(bag.id tray))
        :pattern "finish the shopping first turn with ?thing")

      (Beat "liv-detail" "hear-shopping" liv.id
        "Liv taps the folded edge of her list. ‘I like having one hand free when I shop. The bag is small, but a small parcel fits.’ She smiles at Mo. ‘I can wait a little when I need to. I just don't want us to lose track of whose turn comes next.’ Her voice stays easy despite the paper and chalk on the road."
        "Liv explained why the small bag helps with shopping."
        :after #("remember")
        :pattern "hear about shopping from ?thing")

      (Beat "mo-detail" "hear-blue" mo.id
        "Mo points out the blue piece among the chalk. ‘That one makes the best water,’ they say. ‘Not real water. Water in a picture.’ They rub a little blue from their fingertip against a boot and leave a pale mark. Liv leans closer to see it, and Mo gives her a quick smile before looking back at the chalk."
        "Mo explained what they like to draw with blue chalk."
        :after #("test-box")
        :pattern "hear about blue chalk from ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {liv.id road.id mo.id road.id}
    :props {bag.id liv.id
            patch road.id
            box road.id
            chalk patch
            blue box
            list-id road.id
            parcel crate
            crate road.id
            tray road.id}
    :local {patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the path.")
            box (Entity "feature" "the chalk box" #("box")
                  "A small box with a loose bottom.")
            chalk (Entity "feature" "the chalk pieces" #("chalk")
                    "Several short pieces of chalk.")
            blue (Entity "feature" "the blue chalk" #("blue piece")
                   "A short blue piece of chalk.")
            list-id (Entity "feature" "the shopping list" #("list")
                      "A sheet with Liv's shopping written on it.")
            parcel (Entity "feature" "the paper parcel" #("parcel")
                     "A small parcel wrapped in paper.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low wooden crate with a flat top.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for the chalk.")}
    :fixtures [bag.id patch box chalk blue list-id parcel crate tray]
    :open-holders {patch "on" box "in" bag.id "in" crate "on" tray "on"}
    :aliases {liv.id #("liv") mo.id #("mo") bag.id #("cream bag" "cloth bag")}
    :answers {"where is livs bag" bag-place
              "where is the chalk" chalk-place
              "what was promised" promise-state
              "what is in the bag" bag-contents
              "what happened to the parcel" shopping-state
              "what happened to the box" box-state}
    :village v))

(setv common
  #("catch the list with liv"
    "where is livs bag"
    "what was promised"
    "ask mo to remember the promise"
    "promise both turns to liv"
    "what happened to the box"
    "test the box with mo"
    "what happened to the box"
    "where is the chalk"
    "weigh the two turns with mo"))

(setv mo-route
  #("choose the first turn for mo"
    "what was promised"
    "where is livs bag"
    "offer the first turn through liv"
    "where is livs bag"
    "where is the chalk"
    "gather the chalk with mo"
    "where is the chalk"
    "what is in the bag"
    "empty the chalk with mo"
    "where is the chalk"
    "where is livs bag"
    "return the empty bag with mo"
    "where is livs bag"
    "load the parcel after chalk with liv"
    "what happened to the parcel"
    "where is livs bag"
    "finish the chalk first turn with liv"))

(setv liv-route
  #("offer the first turn away with mo"
    "what was promised"
    "what happened to the parcel"
    "load the parcel before chalk with liv"
    "what happened to the parcel"
    "where is livs bag"
    "rest the shopping bag with liv"
    "where is livs bag"
    "clear the shopping parcel with liv"
    "what happened to the parcel"
    "where is livs bag"
    "offer the later turn through liv"
    "where is livs bag"
    "where is the chalk"
    "gather the later chalk with mo"
    "where is the chalk"
    "what is in the bag"
    "where is livs bag"
    "finish the shopping first turn with mo"))

(setv walkthroughs
  {"mo-end" (+ common mo-route)
   "liv-end" (+ common liv-route)})

(setv optional-common
  (+ common #("hear about shopping from liv"
              "hear about blue chalk from mo")))

(setv optional-walkthroughs
  {"mo-end" (+ optional-common mo-route)
   "liv-end" (+ optional-common liv-route)})

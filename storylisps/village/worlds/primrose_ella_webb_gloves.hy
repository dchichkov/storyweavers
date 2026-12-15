"An awkward gift finds two ways along Violet Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "ella-webb-gloves")
      ella (v.fact "ella-webb")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      farah (v.fact "farah-bakr")
      home (v.fact "primrose-25-violet-row")
      violet (v.fact "violet-row")
      meadow (v.fact "low-meadow")
      gift "webb-gift-planter"
      stand "webb-gift-violet-stand"
      bag "webb-gift-travel-bag"
      tray "webb-gift-glove-tray"
      cart "webb-gift-rolling-cart"
      mat "webb-gift-gift-mat"
      meadow-stand "webb-gift-meadow-stand")

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") ella.id)
             (gloves.allowed? "shift" ella.id)))
(assert (and (= (get ella.fields "pronouns") "she")
             (= (get dian.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")
             (= (get farah.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (violet.attribute "access") "open")
             (in meadow.id (violet.targets "joins"))))
(assert (and (= (gloves.one "kept-at") home.id)
             (= (get gloves.fields "slot") "hook")))

(setv entry-room violet.id
      anchor-facts #("ella-webb-gloves" "ella-webb" "dian-webb"
                     "zo-webb" "farah-bakr" "primrose-25-violet-row"
                     "violet-row" "low-meadow"))

(defn planter-place [w] (at-item w gift))
(defn gloves-place [w] (at-item w gloves.id))

(defn bag-test [w]
  (cond
    (in "steady-gift" w.story)
      "Earlier, the planter balanced across the bag's mouth; Zo saw that the corners would not go inside. It has since been lifted clear."
    (in "try-bag" w.story)
      "The planter is balanced across the mouth of the bag, not inside it."
    True
      "Dian has not tried the planter against the bag yet."))

(defn route-choice [w]
  (cond
    (in "choose-visit" w.story)
      "Zo chose to invite Farah to Violet Row. The choice itself did not move the planter."
    (in "choose-cart" w.story)
      "Zo chose to take the planter toward Farah on the cart. The choice itself did not move the planter."
    (in "compare-ways" w.story)
      "Zo has named two ways, but has not chosen one."
    True
      "The two ways have not yet been compared."))

(defn travellers [w]
  (cond
    (in "roll-away" w.story)
      "Ella, Dian and Zo have gone with the cart to Low Meadow."
    (in "invite-farah" w.story)
      "Farah has come from Low Meadow to Violet Row."
    (in "choose-visit" w.story)
      "Farah has been chosen as the person to invite, but she has not yet made the trip."
    (in "choose-cart" w.story)
      "Ella and her family plan to travel with the cart, but have not yet set off."
    True
      "No one has made either of the proposed trips."))

(defn correction [w]
  (cond
    (in "hear-zo" w.story)
      "Zo saw that the bag's mouth was narrower than the planter. They pointed out that balancing it across the top was not the same as getting it inside."
    (in "try-bag" w.story)
      "The planter is across the bag's mouth. Zo has not yet explained what they noticed."
    True
      "Zo has not yet had a chance to point out what happens at the bag."))

(setv story-type
  (connected-story
    "Ella's Gift Across the Bag"
    violet.id
    "A wooden planter gives a loud clack as Dian sets a travel bag beside it. The planter is a gift Ella wants Farah to have, but its long corners stick out past both sides of the bag. Zo puts a hand near one corner and then pulls it back. ‘That won't go in like a loaf,’ they say. Ella looks toward Low Meadow. ‘I still want Farah to see it today.’"
    "Help the family try an arrangement and find a way for Farah to receive the planter."
    {"visit-end" #("farah-visits" "Farah can see her gift on Violet Row, with Ella beside her.")
     "cart-end" #("gift-travels" "The planter has reached Farah on Low Meadow.")}
    #(
      (Beat "greet-ella" "hear-gift" ella.id
        "Ella taps the long wooden side of the planter. ‘Farah said she wanted room for mint,’ she says. ‘I made this for her, and I wanted to put it in her hands today.’ A little dry earth still clings to one corner. Dian opens the travel bag, while Zo looks from the narrow mouth to the wide wooden box."
        "Ella explained the gift she wants Farah to receive."
        :pattern "hear the gift plan from ?thing")
      (Beat "try-bag" "try-bag" dian.id
        "‘Across first, then turn it,’ Dian says quietly. At her request, you lift one end of the planter while she lifts the other. Together you set it across the open bag. Its corners rest on the rim; the bottom stays above the opening. Dian lets go for a moment, and the bag leans under the weight with a soft crackle."
        "Dian and the visitor balanced the planter across the bag."
        :after #("greet-ella")
        :reveal #(#(gift bag))
        :pattern "try the bag with ?thing")
      (Beat "hear-zo" "hear-corners" zo.id
        "Zo crouches at the end of the bag. ‘Dian, the bottom is wider too. Turning it won't make the corners go in.’ Dian bends to see. She had looked at the length, not the width. ‘You're right,’ she says. The planter shifts a little as the rim folds. Zo holds out both hands, ready to help steady it."
        "Zo corrected Dian's guess about the planter and the bag."
        :after #("try-bag")
        :pattern "hear the corners from ?thing")
      (Beat "steady-gift" "steady-planter" ella.id
        "Ella takes one end, and you take the other. Zo holds the bag open and out of the way while you lift the planter clear. Its wooden bottom lands flat on the stand with a solid knock. Dian catches the folding bag before it tips. ‘I thought a turn would do it,’ she says. ‘I didn't look underneath.’"
        "Ella and the visitor returned the planter to the Violet Row stand."
        :after #("hear-zo")
        :reveal #(#(gift stand))
        :pattern "steady the planter with ?thing")
      (Beat "fetch-gloves" "fetch-gloves" ella.id
        "A cool breeze comes along the row. Ella rubs her hands and says, ‘My gloves are on the hook. I'll be a moment.’ She goes to her home and returns with the blue wool pair in her hand. The gray trim catches on her cuff until she frees it. ‘I can hold these while we work out where the planter goes.’"
        "Ella brought her own gloves from their hook and holds them."
        :after #("steady-gift")
        :reveal #(#(gloves.id ella.id))
        :pattern "ask ?thing to fetch her gloves")
      (Beat "rest-gloves" "rest-gloves" ella.id
        "You draw the little tray closer to Ella. She lays her gloves on it, side by side, and presses the curling cuffs flat. Now both her hands are free. ‘That's better for pointing,’ she says, pointing at the longest side of the planter. Zo points too, a little past the end, and Ella laughs. The gloves stay where she can see them."
        "Ella placed her gloves on the tray."
        :after #("fetch-gloves")
        :reveal #(#(gloves.id tray))
        :pattern "offer the glove tray to ?thing")
      (Beat "compare-ways" "compare-ways" zo.id
        "Zo points toward Low Meadow. ‘We could ask Farah to come here and see it. Or we could use the cart and bring it to her.’ Ella likes the thought of giving the planter in person; Dian wants the wide bottom supported. Zo looks at you. ‘Which trip should I ask for? The planter doesn't have to choose for us.’"
        "Zo offered a visit or a cart trip as two distinct plans."
        :after #("rest-gloves")
        :pattern "compare the two trips with ?thing")
      (Beat "choose-visit" "choose-visit" zo.id
        "‘Let's ask Farah to come here,’ Zo says. They point to the clear mat beside the stand. Ella can stay by her gift, and the visitor can carry the invitation to Low Meadow. ‘Ask her, don't just tell her to come,’ Ella says. Zo nods. The planter remains on the stand; the invitation has not yet been given."
        "Zo chose to invite Farah; the planter did not move."
        :after #("compare-ways")
        :group "trip-choice"
        :pattern "choose farahs visit with ?thing")
      (Beat "invite-farah" "invite-farah" farah.id
        "Farah listens to your invitation on Low Meadow. ‘A present too wide for a bag? Now I have to see it,’ she says. She agrees to walk over, and sets off toward Violet Row ahead of you. Her steps fade around the bend. Ella and Zo are waiting by the stand there; the planter has not come along on this trip."
        "Farah accepted the invitation and walked to Violet Row."
        :after #("choose-visit")
        :reveal #(#(farah.id violet.id))
        :pattern "invite ?thing to violet row")
      (Beat "welcome-farah" "welcome-farah" farah.id
        "Farah stops beside Ella and looks at the planter from end to end. ‘That is a lot of room for mint,’ she says, with a smile. Ella touches the wooden side. ‘It was meant to come to you, but the bag had other ideas.’ Farah asks to see the bottom as well. The mat beside the stand gives them a clear place."
        "Farah arrived and asked to see the bottom of the planter."
        :after #("invite-farah")
        :pattern "welcome ?thing to the gift")
      (Beat "place-on-mat" "place-on-mat" ella.id
        "You and Ella lift the planter together. For a moment Farah can see its flat wooden bottom; then you lower it onto the mat beside the stand. The wood makes a soft thump instead of the bag's crackle. Farah crouches to look along one side. ‘I can see where the mint will go,’ she says. Ella straightens, pleased."
        "The visitor and Ella moved the planter onto the Violet Row mat."
        :after #("welcome-farah")
        :reveal #(#(gift mat))
        :pattern "settle the gift with ?thing")
      (Beat "visit-end" "finish-visit" farah.id
        "Farah runs a finger along the wooden edge. ‘Thank you, Ella. I'll find a way to take it home, but I want to look at it here first.’ Ella grins at Zo. The planter rests on the mat, and the empty stand is beside it. Farah has come to the gift rather than making the gift fit a bag."
        "Farah received the gift on Violet Row."
        :after #("place-on-mat")
        :pattern "finish the visit with ?thing")
      (Beat "choose-cart" "choose-cart" zo.id
        "‘Let's bring it to Farah,’ Zo says, pointing at the little rolling cart. Dian looks at its broad flat top and nods. Ella wants to go too, so she can see Farah's face. The planter is still on the stand. Before anybody sets off, they will have to lift it onto the cart and see how it rests there."
        "Zo chose the cart trip; the planter did not move."
        :after #("compare-ways")
        :group "trip-choice"
        :pattern "choose the cart trip with ?thing")
      (Beat "load-cart" "load-cart" dian.id
        "Dian puts the cart alongside the stand. You lift one end of the planter while she lifts the other, and Zo guides the cart so its broad top is underneath. The planter comes to rest flat on the cart. Its ends extend a little, but the bottom has support. Dian gives the handle a small push and stops it again."
        "The visitor and Dian placed the planter on the cart."
        :after #("choose-cart")
        :reveal #(#(gift cart))
        :pattern "load the cart with ?thing")
      (Beat "roll-away" "roll-away" dian.id
        "Ella picks up her gloves from the tray and holds them. Dian rolls the cart toward Low Meadow, while Zo walks beside the long end of the planter and Ella follows. ‘We'll meet you there,’ Dian calls. The wheels make a low sound on the paved street. The planter travels on the cart, not in the bag."
        "Dian rolled the cart to Low Meadow with Ella and Zo."
        :after #("load-cart")
        :reveal #(#(gloves.id ella.id) #(cart meadow.id)
                  #(ella.id meadow.id) #(dian.id meadow.id) #(zo.id meadow.id))
        :pattern "send the cart along with ?thing")
      (Beat "unload-cart" "unload-cart" dian.id
        "On Low Meadow, Dian stops the cart beside a low stand. Farah comes close enough to see the gift, and Zo holds the cart handle still. You and Dian lift the planter together and lower it onto the stand. Farah puts a hand on the rim. ‘You brought all that way for me?’ she asks. Ella's quick smile is answer enough."
        "The visitor and Dian moved the planter onto the Low Meadow stand."
        :after #("roll-away")
        :reveal #(#(gift meadow-stand))
        :pattern "unload the gift with ?thing")
      (Beat "cart-end" "finish-cart" farah.id
        "Farah bends over the planter, looking at the space inside. ‘The mint will have room to spread,’ she says. Ella tells her she hoped it would. Zo gives the empty cart a little tap, and Dian catches the handle before it rolls. The planter stays on the Low Meadow stand, where Farah can enjoy the gift beside Ella."
        "Farah received the gift on Low Meadow."
        :after #("unload-cart")
        :pattern "finish the delivery with ?thing")
      (Beat "ask-zo-test" "recall-corners" zo.id
        "‘I looked underneath because I was short enough to see it,’ Zo says. ‘Dian could see how long it was from above. I could see the bottom wouldn't go through.’ They spread their hands to show the width, then bring them together for the mouth of the bag. ‘Those aren't the same space, even if the top stays balanced.’"
        "Zo explained what they saw during the bag test."
        :after #("hear-zo")
        :pattern "ask ?thing about the corners")
      (Beat "ask-ella-gift" "hear-mint" ella.id
        "‘Farah likes mint,’ Ella says. ‘She once told me she wanted more room for it. I thought a long planter would give it space to spread.’ She traces a line through the air with one finger. ‘I made it wide enough too. I was thinking about the plant, not a bag.’ Her smile turns a little crooked."
        "Ella explained why she made the planter wide."
        :after #("greet-ella")
        :pattern "ask ?thing about the mint")
      (Beat "ask-dian-bag" "recall-bag" dian.id
        "Dian rubs a thumb along the edge of her cuff. ‘I saw that the planter would balance across the bag and thought I could turn it down inside. Zo saw what I missed.’ She holds her hands apart, then closer. ‘A top can rest on a rim without the bottom ever going through. I won't call that packed.’"
        "Dian described the mistake she made at the bag."
        :after #("hear-zo")
        :pattern "ask ?thing about the bag test")
      (Beat "ask-farah-mint" "hear-farah" farah.id
        "‘Mint is a happy thing,’ Farah says. ‘You touch it and the smell stays on your fingers.’ She holds out her hand as if there were a leaf on it. ‘I'd like enough room for it to spread, and enough room beside it for me to reach. If I need to come and see a gift first, I don't mind that either.’"
        "Farah described what she likes about mint."
        :pattern "ask ?thing about growing mint")
      )
    :rooms [violet.id meadow.id home.id]
    :closed [home.id]
    :cast {ella.id violet.id dian.id violet.id zo.id violet.id farah.id meadow.id}
    :props {gloves.id home.id gift stand stand violet.id bag violet.id
            tray violet.id cart violet.id mat violet.id meadow-stand meadow.id}
    :local
      {gift (Entity "feature" "the gift planter" #("planter" "gift")
              "A long wooden planter, wide at the bottom as well as the top.")
       stand (Entity "feature" "the Violet Row stand" #("violet stand")
               "A low stand with a flat top.")
       bag (Entity "feature" "the travel bag" #("bag")
             "A bag with a folding rim and a narrow mouth.")
       tray (Entity "feature" "the glove tray" #("tray")
              "A little tray with room for a pair of gloves.")
       cart (Entity "feature" "the rolling cart" #("cart")
              "A small cart with a broad flat top and a handle.")
       mat (Entity "feature" "the gift mat" #("mat")
             "A clear mat with room for the long planter.")
       meadow-stand (Entity "feature" "the Low Meadow stand" #("meadow stand")
                      "A low stand with a flat top.")}
    :details {gloves.id "A small pair of blue wool gloves with gray trim."}
    :aliases {ella.id #("ella") dian.id #("dian") zo.id #("zo")
              farah.id #("farah") gloves.id #("gloves")}
    :fixtures [gloves.id gift stand bag tray cart mat meadow-stand]
    :open-holders {stand "on" bag "on" tray "on" cart "on"
                   mat "on" meadow-stand "on"}
    :answers {"where is the planter" planter-place
              "where are ellas gloves" gloves-place
              "what happened at the bag" bag-test
              "which trip was chosen" route-choice
              "who has travelled" travellers
              "what did zo notice" correction}
    :village v))

(setv common
  #("hear the gift plan from ella"
    "where is the planter"
    "try the bag with dian"
    "where is the planter"
    "hear the corners from zo"
    "where is the planter"
    "steady the planter with ella"
    "where is the planter"
    "where are ellas gloves"
    "ask ella to fetch her gloves"
    "where are ellas gloves"
    "offer the glove tray to ella"
    "where are ellas gloves"
    "compare the two trips with zo"))

(setv visit-route
  #("choose farahs visit with zo"
    "who has travelled"
    "go to low meadow"
    "who has travelled"
    "invite farah to violet row"
    "who has travelled"
    "go to violet row"
    "welcome farah to the gift"
    "where is the planter"
    "settle the gift with ella"
    "where is the planter"
    "finish the visit with farah"))

(setv cart-route
  #("choose the cart trip with zo"
    "where is the planter"
    "load the cart with dian"
    "where is the planter"
    "who has travelled"
    "where are ellas gloves"
    "send the cart along with dian"
    "who has travelled"
    "where are ellas gloves"
    "where is the planter"
    "go to low meadow"
    "where is the planter"
    "unload the gift with dian"
    "where is the planter"
    "finish the delivery with farah"))

(setv walkthroughs
  {"visit-end" (+ common visit-route)
   "cart-end" (+ common cart-route)})

(setv optional-walkthroughs
  {"visit-end"
    (+ common #("ask zo about the corners"
                "ask ella about the mint"
                "ask dian about the bag test"
                "choose farahs visit with zo"
                "go to low meadow"
                "ask farah about growing mint"
                "invite farah to violet row"
                "go to violet row"
                "welcome farah to the gift"
                "where is the planter"
                "settle the gift with ella"
                "where is the planter"
                "finish the visit with farah"))
   "cart-end"
    (+ common #("ask zo about the corners"
                "ask ella about the mint"
                "ask dian about the bag test"
                "choose the cart trip with zo"
                "where is the planter"
                "load the cart with dian"
                "where is the planter"
                "where are ellas gloves"
                "send the cart along with dian"
                "where are ellas gloves"
                "go to low meadow"
                "ask farah about growing mint"
                "where is the planter"
                "unload the gift with dian"
                "where is the planter"
                "finish the delivery with farah"))})

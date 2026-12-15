"An imaginary shop opens with a red bag and a promise."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "iona-bell-cloth-bag")
      iona (v.fact "iona-bell")
      oona (v.fact "oona-bell")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      road (v.fact "kite-rise")
      tray "bell-shop-tray"
      patch "bell-shop-patch"
      ticket "bell-shop-ticket")

(assert (and (= (bag.one "owner") iona.id)
             (= (bag.attribute "base") "cloth")))
(assert (bag.allowed? "lend" iona.id))
(assert (and (= (get oona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("iona-bell-cloth-bag" "iona-bell" "oona-bell"
                     "lee-bell" "birchfield-21-birch-walk"
                     "birch-walk" "kite-rise"))

(defn bag-place [w]
  (at-item w bag.id))

(defn ticket-place [w]
  (at-item w ticket))

(defn promise-state [w]
  (if (in "remember" w.story)
    "Oona remembered promising to ask Iona before moving Iona's bag. Iona can decide whether to lend it."
    "You haven't heard Oona's promise yet."))

(defn shop-plan [w]
  (cond
    (in "loan-bag" w.story)
      "Iona lent the bag to Oona, who is holding it for the shop."
    (in "set-bag" w.story)
      "Iona set the bag on the tray for the shop; she didn't lend it."
    (in "choose-loan" w.story)
      "You chose to ask Iona to lend the bag. It hasn't changed hands yet."
    (in "choose-tray" w.story)
      "You chose to ask Iona to set the bag on the tray. It hasn't moved there yet."
    (in "compare" w.story)
      "Oona offered two plans: ask for a loan, or ask Iona to set the bag on the tray."
    True "Oona hasn't offered the two bag plans yet."))

(defn mistake-state [w]
  (cond
    (or (in "loan-ticket" w.story) (in "tray-ticket" w.story))
      "Oona's ticket missed the bag earlier. Lee has since placed it on the tray."
    (in "miss" w.story)
      "Oona's ticket missed the bag and fell on the patch."
    True "Oona hasn't tried to put the ticket on the bag."))

(defn shop-sound [w]
  (if (in "miss" w.story)
    "Lee heard the ticket tap the paving. They noticed the bag hadn't caught it."
    "Lee hasn't heard the ticket fall."))

(setv story-type
  (connected-story
    "The Shop That Sold the Wind"
    street.id
    "‘The wind is for sale!’ Oona calls on Birch Walk. She has a paper ticket, a tray, and no bag for her customer. Lee offers you the first turn as customer. Iona is nearby, and Oona has just remembered a red bag at home. The paving is dry; the little shop is already open."
    "Help the shop find a place for Iona's bag while remembering Oona's promise."
    {"loan-end" #("wind-in-hand" "Oona holds the borrowed bag while the shop stays open.")
     "tray-end" #("wind-on-show" "Iona's bag stays on the tray while the shop stays open.")}
    #(
      (Beat "invite" "invite-shop" oona.id
        "Oona gives a little bow. ‘Welcome! Today we sell wind. It doesn't take up much room, but it needs a good bag.’ She shows you a paper ticket, then points at the empty tray. Lee offers to be the shop helper. Iona smiles at the two of them and waits to hear what her customer wants."
        "Oona invited you to be the first customer."
        :pattern "invite ?thing to open the shop")

      (Beat "remember" "remember-promise" oona.id
        "Oona starts toward home, then stops. ‘I promised I'd ask Mum before I moved her red bag.’ She presses the ticket between her fingers. ‘I nearly forgot because this is only a shop in a game.’ Iona says she remembers the promise too. She is listening, but nobody has asked her for the bag yet."
        "Oona remembered to ask before moving Iona's bag."
        :after #("invite")
        :pattern "ask ?thing about the promise")

      (Beat "helper" "recruit-helper" lee.id
        "Lee taps the tray. ‘I can keep the ticket here, and I can tell the customer where to stand.’ They smile at Oona. ‘I can't sell the wind until it comes in, though.’ Oona says the wind is already there; Lee holds out a hand to feel it and admits that she may be right."
        "Lee offered to help with the ticket."
        :after #("remember")
        :pattern "ask ?thing to help at the shop")

      (Beat "bring" "bring-shop-bag" iona.id
        "Iona goes home and returns with her small red cloth bag. Its gray trim is plain in the soft light. ‘I'll hold it while you tell me what the shop needs,’ she says. Oona reaches out, then pulls her hand back. Lee makes room beside the tray, and you can hear the paper ticket rustle."
        "Iona brought her bag outside and holds it."
        :after #("helper")
        :reveal #(#(bag.id iona.id))
        :pattern "ask ?thing to bring her bag")

      (Beat "miss" "miss-ticket" oona.id
        "Oona says, ‘The ticket can go on the bag!’ She lets it fall, expecting the cloth to catch it. Instead it slips past Iona's hand and lands on the dry paving. For a moment Oona looks pleased; then Lee points down. The ticket is beside the tray, not on the bag."
        "Oona's ticket missed the bag and fell on the patch."
        :after #("bring")
        :reveal #(#(ticket patch))
        :pattern "watch ?thing try the ticket")

      (Beat "notice" "notice-ticket" lee.id
        "Lee crouches beside the patch. ‘I heard a tap, not a rustle,’ they say. The ticket lies flat, with its writing still showing. Oona admits she thought it had landed on the bag. Iona keeps holding the bag while Lee stands up again. Nobody has picked up the ticket or moved the bag."
        "Lee found the ticket on the paving."
        :after #("miss")
        :pattern "ask ?thing to find the ticket")

      (Beat "compare" "compare-plans" oona.id
        "Oona studies the tray and then Iona's hand. ‘Could I hold the bag for the customer? Or could Mum put it on the tray, so everyone can see it?’ Iona says she is willing to do either. Lee offers to recover the ticket after you choose. Oona asks you to decide which shop you would like."
        "Oona offered a loan or a place on the tray."
        :after #("notice")
        :pattern "discuss the shop plans with ?thing")

      (Beat "choose-loan" "choose-loan" oona.id
        "You choose a shop where Oona holds the bag. She opens her hands and gives you a firm nod. ‘Then I can carry the wind to the customer myself.’ Iona says she will lend it to Oona for this game. For now Iona still holds the bag, and the ticket is still on the patch."
        "You chose to ask for a loan."
        :after #("compare") :group "shop-choice"
        :pattern "choose the carrying shop with ?thing")

      (Beat "loan-bag" "lend-shop-bag" iona.id
        "At your request Iona passes the red bag to Oona. Oona takes the handle with both hands and holds it close. ‘Just for our shop,’ Iona says, and Oona agrees. Lee points to the ticket on the paving. ‘A customer needs to know what is for sale, even when the wind is free.’"
        "Iona lent the actual bag to Oona."
        :after #("choose-loan")
        :reveal #(#(bag.id oona.id))
        :pattern "ask ?thing to lend the bag")

      (Beat "loan-ticket" "set-loan-ticket" lee.id
        "Lee picks the ticket up from the patch and places it on the tray, where the writing can be seen. Oona holds the bag out toward you but keeps her hands on it. ‘One bag of wind,’ she says. Lee reads the ticket aloud in a proud voice: ‘Price: one good word.’"
        "Lee placed the ticket on the tray."
        :after #("loan-bag")
        :reveal #(#(ticket tray))
        :pattern "ask ?thing to set out the ticket")

      (Beat "loan-end" "finish-carrying-shop" oona.id
        "You offer a good word: ‘Lovely.’ Oona makes a small, pleased sound and holds up the bag as if it were full. Lee makes a bow over the ticket. Iona asks what the wind feels like, and Oona answers, ‘Like a hand you can't see.’ She keeps holding the borrowed bag beside the tray."
        "Oona holds the borrowed bag for the shop."
        :after #("loan-ticket")
        :pattern "buy the wind from ?thing")

      (Beat "choose-tray" "choose-tray" oona.id
        "You choose a shop with the bag on show. Oona points to the open side of the tray. ‘Then the customer can see what the wind comes in.’ Iona says she can set it there herself. She still holds the bag, and Lee waits beside the ticket until the place is ready."
        "You chose to ask Iona to set out the bag."
        :after #("compare") :group "shop-choice"
        :pattern "choose the display shop with ?thing")

      (Beat "set-bag" "set-shop-bag" iona.id
        "Iona lowers her bag onto the tray, leaving the handle clear. The red cloth makes a bright shape against the plain surface. Oona bends to see it from your side. ‘That looks like a real shop,’ she says. Iona smiles. She has placed the bag for the game, but hasn't lent it to anyone."
        "Iona placed her bag on the tray."
        :after #("choose-tray")
        :reveal #(#(bag.id tray))
        :pattern "ask ?thing to set out the bag")

      (Beat "tray-ticket" "set-tray-ticket" lee.id
        "Lee picks the ticket up from the patch and lays it on the tray beside the bag. This time it stays where they put it. ‘Price: one good word,’ they read. Oona looks from the ticket to the bag and moves aside so you can see both. Iona watches without taking the bag away."
        "Lee placed the ticket beside the bag."
        :after #("set-bag")
        :reveal #(#(ticket tray))
        :pattern "ask ?thing to display the ticket")

      (Beat "tray-end" "finish-display-shop" iona.id
        "You offer a good word: ‘Lovely.’ Iona gives a quick smile while Oona says that the wind is yours. Lee holds out an empty hand as if passing it across the counter. You feel the cool air instead. The ticket and Iona's red bag remain side by side on the tray."
        "The bag and ticket remain visible on the tray."
        :after #("tray-ticket")
        :pattern "pay for the wind with ?thing")

      (Beat "sound" "ask-ticket-sound" lee.id
        "Lee taps one finger against the paving to show you the sound they heard earlier. ‘That was how I knew to look down,’ they say. ‘Paper can be very quiet, but this one made a little tap.’ Oona says that next time she will watch where her ticket lands instead of guessing."
        "Lee explained how they noticed the fallen ticket."
        :after #("notice")
        :pattern "ask ?thing about the tap")

      (Beat "cloth" "ask-bag-cloth" iona.id
        "Iona rubs her thumb against a sleeve and remembers the feel of the bag. ‘It's light cloth, and the handle fits my hand,’ she says. ‘I use it for the shop.’ Oona likes the red best. Lee says a bag for wind ought to be light, or the customer might mistake it for apples."
        "Iona described the cloth bag she uses for the shop."
        :after #("bring")
        :pattern "ask ?thing about the cloth")

      (Beat "word" "ask-good-word" oona.id
        "‘A good word can be anything you like,’ Oona tells you. ‘It doesn't have to be long.’ Lee offers ‘apple,’ which makes her laugh. ‘That is a good word, but perhaps not for wind.’ Iona tries ‘soft,’ and Oona repeats it slowly, as if testing how much air the word can hold."
        "Oona explained the shop's price."
        :after #("compare")
        :pattern "ask ?thing about the price")
    )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {iona.id street.id oona.id street.id lee.id street.id}
    :props {bag.id home.id tray street.id patch street.id ticket oona.id}
    :local {
      tray (Entity "feature" "the shop tray" #("tray")
             "A plain tray with room for a small bag and a paper ticket.")
      patch (Entity "feature" "the dry patch" #("patch")
              "A dry patch of paving beside the tray.")
      ticket (Entity "feature" "the paper ticket" #("ticket")
               "A small paper ticket. It says the price is one good word.")}
    :fixtures [bag.id tray patch ticket]
    :open-holders {tray "on" patch "on"}
    :aliases {iona.id #("iona") oona.id #("oona") lee.id #("lee")
              bag.id #("red bag" "bag")}
    :answers {"where is ionas bag" bag-place
              "where is the ticket" ticket-place
              "what did oona promise" promise-state
              "what is the shop plan" shop-plan
              "what happened to the ticket" mistake-state
              "what did lee hear" shop-sound}
    :village v))

(setv common
  #("invite oona to open the shop"
    "where is ionas bag"
    "ask oona about the promise"
    "ask lee to help at the shop"
    "ask iona to bring her bag"
    "where is ionas bag"
    "watch oona try the ticket"
    "ask lee to find the ticket"
    "discuss the shop plans with oona"))

(setv walkthroughs
  {"loan-end"
   (+ common #("choose the carrying shop with oona"
               "ask iona to lend the bag"
               "where is ionas bag"
               "ask lee to set out the ticket"
               "buy the wind from oona"))
   "tray-end"
   (+ common #("choose the display shop with oona"
               "ask iona to set out the bag"
               "where is ionas bag"
               "ask lee to display the ticket"
               "pay for the wind with iona"))})

(setv optional-walkthroughs
  {"loan-end"
   (+ common #("ask lee about the tap"
               "ask iona about the cloth"
               "ask oona about the price"
               "choose the carrying shop with oona"
               "ask iona to lend the bag"
               "ask lee to set out the ticket"
               "buy the wind from oona"))
   "tray-end"
   (+ common #("choose the display shop with oona"
               "ask iona to set out the bag"
               "ask lee to display the ticket"
               "ask lee about the tap"
               "ask iona about the cloth"
               "ask oona about the price"
               "pay for the wind with iona"))})

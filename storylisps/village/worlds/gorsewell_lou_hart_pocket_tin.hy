"A small welcome catches the wind on Gorse Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "lou-hart-pocket-tin")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      usha (v.fact "usha-patel")
      dev (v.fact "dev-patel")
      home (v.fact "gorsewell-21-gorse-way")
      pump (v.fact "gorse-pump-house")
      road (v.fact "gorse-way"))

(assert (and (= (tin.one "owner") lou.id)
             (= (tin.attribute "base") "tin")
             (= (tin.attribute "hue") "blue")
             (tin.allowed? "shift" lou.id)))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (= (get usha.fields "pronouns") "she")
             (= (get dev.fields "pronouns") "he")))
(assert (in lou.id (kit.targets "parent")))
(assert (and (= (get home.fields "access") "family")
             (= (get pump.fields "access") "staff")
             (in lou.id (pump.targets "stewards"))
             (in pump.id (dev.targets "works-at"))))
(assert (and (= (road.attribute "access") "open")
             (in "well-steps" (road.targets "joins"))
             (= (home.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("lou-hart-pocket-tin" "lou-hart" "kit-hart"
                     "usha-patel" "dev-patel" "gorsewell-21-gorse-way"
                     "gorse-pump-house" "gorse-way")
      card "welcome-wind-card"
      tray "welcome-wind-tray"
      verge "welcome-wind-verge"
      pavement "welcome-wind-pavement"
      crease "welcome-wind-crease")

(defn card-place [w]
  (at-item w card))

(defn tin-place [w]
  (at-item w tin.id))

(defn welcome-plan [w]
  (cond
    (in "tray-end" w.story) "Kit's welcome is on the tray, with Lou's tin on the card."
    (in "hand-end" w.story) "Dev has the card in his hand; Lou has their tin."
    (in "give-card" w.story) "Lou has given the card to Dev."
    (in "pocket-tin" w.story) "Lou has their tin again and is holding the card for Dev."
    (in "offer-card" w.story) "Lou is holding the card for Dev; the tin is still on the tray."
    (in "weight-card" w.story) "The card is on the tray, with the tin on top."
    (in "lay-card" w.story) "The card is on the tray, but the tin is not on it yet."
    (in "choose-hand" w.story) "Kit chose a hand welcome. The card and tin have not moved because of that choice."
    (in "choose-tray" w.story) "Usha chose the tray welcome. The card and tin have not moved because of that choice."
    (in "consider" w.story) "Kit has offered a tray welcome or a hand welcome; neither has been chosen."
    (in "arrival" w.story) "Dev has arrived late. There is a welcome to give him, but no plan has been chosen."
    True "The welcome is not ready for Dev yet."))

(defn arrival-state [w]
  (if (in "arrival" w.story)
    "Dev has arrived from the pump house. He said the work kept him late and he cannot wait long."
    "Dev has not arrived on Gorse Way for the welcome yet."))

(defn card-history [w]
  (+
    (if (in "rescue" w.story)
      "The wind took the card onto the path; you rescued it. "
      "The wind has taken the card onto the path. ")
    (card-place w)
    (if (in "crease-card" w.story)
      " One corner has a small crease."
      " Its corners have not been creased for the breeze.")))

(defn dev-view [w]
  (cond
    (not (in "arrival" w.story)) "Dev is not here to see the welcome yet."
    (= (.get w.positions card) dev.id) "Dev has the card and can read its words."
    (= (.get w.positions card) lou.id) "Lou is holding the card for Dev; he has not been given it yet."
    (= (.get w.positions card) tray) "Dev can see the card on the tray."
    True "Dev can see the people and the tray, but the card is in your keeping."))

(defn path-state [w]
  (if (in "rescue" w.story)
    "You lifted the card from the path. The welcome has not put anything else there."
    "The card is on the path after the gust."))

(setv story-type
  (connected-story
    "Kit's Welcome in the Wind"
    road.id
    "A white card slides across the paved path on Gorse Way. Usha makes a grab and misses; her quick breath turns into a laugh of surprise. Kit's welcome for Dev might be walked on before Dev sees it. Lou has their small blue tin in one hand. A tray waits on the grass verge, clear of the path. Dev is due from the pump house."
    "Rescue Kit's card and help give Dev a welcome without leaving it on the public path."
    {"tray-end" #("welcome-on-tray" "The welcome stays on the tray, held by Lou's tin.")
     "hand-end" #("welcome-in-hand" "Dev has Kit's card, and Lou has their tin.")}
    #(
      (Beat "rescue" "rescue-card" card
        "You catch the card by a corner before another breath of wind can carry it farther. Its paper feels dry and a little rough against your fingers. Usha steps back onto the verge, giving you room. ‘I thought I had it,’ she says. Kit watches the clear patch of path, then lets out the breath he was holding. You keep the card."
        "The visitor rescued the card from the path."
        :reveal #(#(card "pack"))
        :pattern "rescue ?thing from the path")

      (Beat "read-card" "read-welcome" card
        "You turn the card toward the light. In Kit's careful letters it says, ‘Welcome back, Dev.’ A small blue circle stands beside the words. Kit comes close enough to see it and says, ‘That's the sun. It didn't have to be yellow.’ Lou's quick smile appears. The words are on the inside, so Dev will need to open the card or have it opened for him."
        "The visitor read Kit's welcome."
        :after #("rescue")
        :carry #(card)
        :pattern "read ?thing quietly")

      (Beat "test-space" "test-welcome-space" usha.id
        "You and Usha stand by the tray and look along the pavement. There is room for someone to pass without stepping onto the grass. ‘I'd put the card here, not across the way,’ she says, touching the tray's edge. A breeze lifts her hair. Kit wants Dev to see the words at once, but Usha wants the paper to stay where it is placed."
        "Usha found a place for the welcome off the path."
        :after #("read-card")
        :pattern "test the space with ?thing")

      (Beat "set-tin" "set-welcome-tin" lou.id
        "Lou opens their hand to show the little blue tin. Its dull surface is cool and its round edge catches a soft line of light. ‘It's mine. I brought it out from my shelf,’ they say. At your request, they set it on the tray, beside the space for the card. They don't put it on the card, which you still hold."
        "Lou set their tin on the tray."
        :after #("test-space")
        :reveal #(#(tin.id tray))
        :pattern "ask ?thing to set out the tin")

      (Beat "arrival" "notice-late-dev" usha.id
        "Usha looks toward the pump house. ‘Oh, there he is. He's later than I thought.’ Dev comes along the street, rubbing one hand over his sleeve. He sees the tray and Lou's tin, but not the card in your keeping. ‘Sorry, the work took longer,’ he says. ‘I've only a moment before I go home.’ Usha lifts her eyes to Kit."
        "Dev arrived late and has only a moment."
        :after #("set-tin")
        :reveal #(#(dev.id road.id))
        :pattern "watch for dev with ?thing")

      (Beat "consider" "consider-welcome" kit.id
        "Kit looks from Dev to the card you hold. ‘We could open it on the tray and Lou could hold it down with the tin,’ he says. ‘Or Lou could give it to him in his hand.’ Usha had planned to wait for him to come looking, but there isn't time now. She asks you which way Kit should show his welcome."
        "Kit offered two ways to give the welcome."
        :after #("arrival")
        :pattern "consider the welcome with ?thing")

      (Beat "choose-tray" "choose-welcome-tray" usha.id
        "You choose the tray. Usha gives Kit a little nod. ‘He can see it as he comes past, then,’ she says, keeping her voice low. Lou looks at their tin and says they can use it to hold the paper after you have opened the card. The tin remains beside the empty place on the tray; the card is still with you."
        "Usha chose the tray welcome with the visitor."
        :after #("consider")
        :group "welcome-choice"
        :pattern "choose the tray with ?thing")

      (Beat "lay-card" "lay-welcome-card" card
        "You open the card and lay it on the tray, with Kit's words facing up. The blue sun is a little uneven, and the paper does not lie entirely flat. Kit leans in, then keeps his hands at his sides so you can settle the corners. Lou's tin is still beside the card. A small breeze lifts one edge before letting it fall."
        "The visitor laid the open card on the tray."
        :after #("choose-tray")
        :carry #(card)
        :reveal #(#(card tray))
        :pattern "lay ?thing on the tray")

      (Beat "weight-card" "weight-welcome-card" lou.id
        "Lou picks up their tin and sets it gently on a clear corner of the open card. The words and Kit's blue sun remain visible. This time, when the breeze comes, the edge moves but the card stays on the tray. ‘There,’ Lou says. ‘I can still lift it when we're done.’ Kit grins at the small blue weight."
        "Lou used their tin to hold the card on the tray."
        :after #("lay-card")
        :reveal #(#(tin.id card))
        :pattern "ask ?thing to weight the card")

      (Beat "invite-dev" "invite-dev-tray" dev.id
        "You invite Dev to the tray. He steps onto the verge and bends to read, leaving the path open behind him. ‘A blue sun,’ he says. Kit tells him it is a very good sun for a late day. Dev laughs, not loudly, and reads the words again. He doesn't lift the card or Lou's tin; he rests his hands on his own knees."
        "Dev saw Kit's welcome on the tray."
        :after #("weight-card")
        :pattern "invite ?thing to the tray")

      (Beat "tray-end" "finish-tray-welcome" kit.id
        "Kit stands beside Dev while he looks at the card. Usha gives Lou a pleased glance, and Lou keeps an eye on their tin where it rests on the paper. Dev says the welcome was worth the late finish. Kit studies his blue sun for a moment. ‘It doesn't have to get up early,’ he says quietly. Dev's smile gets wider."
        "Kit finished his welcome with the card on the tray."
        :after #("invite-dev")
        :pattern "finish the tray welcome with ?thing")

      (Beat "choose-hand" "choose-welcome-hand" kit.id
        "You choose to give Dev the card in his hand. Kit gives a small, quick nod. ‘Then he can take the sun with him,’ he says. Lou offers to pass the card to Dev, and Usha moves aside to give them room. Nothing has changed hands yet: you still have the card, and Lou's tin is still on the tray."
        "Kit chose the hand welcome with the visitor."
        :after #("consider")
        :group "welcome-choice"
        :pattern "choose the hand with ?thing")

      (Beat "offer-card" "offer-welcome-card" card
        "You fold the card closed and offer it to Lou. They take it by the edges, holding it so the words stay a surprise for one more moment. Kit watches their hands with a straight face. ‘The blue part is inside,’ he says, very softly. Lou nods, but doesn't pass the card on yet. The tray and tin remain on the verge."
        "The visitor gave the closed card to Lou."
        :after #("choose-hand")
        :carry #(card)
        :reveal #(#(card lou.id))
        :pattern "offer ?thing to lou")

      (Beat "pocket-tin" "pocket-welcome-tin" lou.id
        "Lou reaches down with their free hand and lifts their tin from the tray. They slip it into a deep pocket, keeping Kit's card in the other hand. ‘I nearly left this to keep an empty tray company,’ they say. Usha smiles. With the tin away, the tray is bare, and there is nothing left to catch the card if the wind returns."
        "Lou put their tin in their pocket."
        :after #("offer-card")
        :reveal #(#(tin.id lou.id))
        :pattern "ask ?thing to pocket the tin")

      (Beat "give-card" "give-dev-card" lou.id
        "Lou holds the folded card out to Dev. He takes it, opens it, and reads Kit's words. The paper moves a little in his hands, but he keeps hold of it. ‘A blue sun for me?’ he asks. Kit says yes, and points without touching. Lou's pocket has the tin; Dev has the card and can carry it with him."
        "Lou gave Kit's card to Dev."
        :after #("pocket-tin")
        :reveal #(#(card dev.id))
        :pattern "ask ?thing to give dev the card")

      (Beat "hand-end" "finish-hand-welcome" kit.id
        "Dev folds the card carefully and holds it against his coat. He thanks Kit for waiting, and Usha touches Dev's sleeve before stepping back. Lou pats the pocket with their tin in it. Kit looks up at Dev, then down at the closed card. ‘The sun can ride inside,’ he says quietly. Dev laughs all the way through his next breath."
        "Kit finished his welcome with the card in Dev's hand."
        :after #("give-card")
        :pattern "finish the hand welcome with ?thing")

      (Beat "tin-story" "ask-tin-story" lou.id
        "Lou describes the tin with a little turn of their hand. ‘It's small enough for my pocket, and the edge is round. I keep it on my shelf at home.’ They brought it out for this welcome because a light card can move in a breeze. ‘I know where to find it when I want it,’ they add, with a quick smile."
        "Lou described their pocket tin and why they brought it."
        :after #("rescue")
        :pattern "ask ?thing about the tin")

      (Beat "card-words" "ask-card-words" kit.id
        "Kit tells you he wrote the welcome himself. ‘I made the letters big so Dev could read them without holding the card right up to his nose.’ He curls a finger in the air to show how he drew the sun. ‘I wanted blue. There's blue sky, isn't there?’ He looks pleased when Lou says there really is."
        "Kit explained his words and blue sun."
        :after #("read-card")
        :pattern "ask ?thing about the words")

      (Beat "wind-story" "ask-wind-story" usha.id
        "Usha points to the pavement where the card first landed. ‘I thought Lou had already put the tin on it. I let the card go, and the wind showed me I was wrong.’ She gives a low laugh at herself. ‘Next time I'll look at the paper before I take my hand away.’ Kit says the card made a very quick trip."
        "Usha explained the mistake that sent the card onto the path."
        :after #("rescue")
        :pattern "ask ?thing about the wind")

      (Beat "delay-story" "ask-delay-story" dev.id
        "Dev tells you the work at the pump house took longer than he expected. ‘I kept thinking I'd be out in another minute,’ he says. ‘Then there was another thing to do.’ He rubs his hands together and looks toward the way home. He is glad to stop for a moment, but he doesn't want anyone to wait for a long visit."
        "Dev explained why he arrived late."
        :after #("arrival")
        :pattern "ask ?thing about the delay")

      (Beat "crease-card" "crease-welcome-card" card
        "You make a small crease at one corner of the card. Kit watches the fold appear and presses it once with a fingertip. ‘That corner knows where to go now,’ he says. The rest of the paper stays smooth, and his words and sun are untouched. The crease belongs to the card whether it is opened on the tray or carried away."
        "The visitor creased one corner of the card."
        :after #("read-card")
        :carry #(card)
        :reveal #(#(crease card))
        :pattern "crease ?thing for the breeze")
    )
    :rooms [road.id home.id pump.id]
    :closed [home.id pump.id]
    :cast {lou.id road.id kit.id road.id usha.id road.id dev.id pump.id}
    :props {tin.id lou.id card pavement tray verge verge road.id
            pavement road.id crease None}
    :local {
      card (Entity "feature" "welcome card" #("card")
             "A white card with Kit's welcome and a blue sun inside.")
      tray (Entity "feature" "small tray" #("tray")
             "A small flat tray brought out for the welcome.")
      verge (Entity "feature" "grass verge" #("verge" "grass")
              "Grass beside the paved public path.")
      pavement (Entity "feature" "paved path" #("path" "pavement")
                 "The paved public path along Gorse Way.")
      crease (Entity "feature" "corner crease" #("crease")
               "A small crease at a corner of Kit's card.")}
    :fixtures [tin.id card tray verge pavement crease]
    :open-holders {verge "on" pavement "on" tray "on" card "on"}
    :aliases {lou.id #("lou") kit.id #("kit") usha.id #("usha")
              dev.id #("dev") tin.id #("tin" "pocket tin")}
    :answers {"where is the card" card-place
              "where is the tin" tin-place
              "what is the plan" welcome-plan
              "has dev arrived" arrival-state
              "what happened to the card" card-history
              "what can dev see" dev-view
              "is the path clear" path-state}
    :village v))

(setv common
  #("rescue card from the path"
    "read card quietly"
    "test the space with usha"
    "ask lou to set out the tin"
    "watch for dev with usha"
    "consider the welcome with kit"))

(setv tray-route
  #("choose the tray with usha"
    "lay card on the tray"
    "ask lou to weight the card"
    "invite dev to the tray"
    "finish the tray welcome with kit"))

(setv hand-route
  #("choose the hand with kit"
    "offer card to lou"
    "ask lou to pocket the tin"
    "ask lou to give dev the card"
    "finish the hand welcome with kit"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
  {"hand-end"
   (+ common
      #("ask lou about the tin"
        "ask kit about the words"
        "ask usha about the wind"
        "ask dev about the delay"
        "crease card for the breeze")
      hand-route)})

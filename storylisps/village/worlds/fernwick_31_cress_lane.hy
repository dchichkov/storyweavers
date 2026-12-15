"A borrowed place for a direction card."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "fernwick-31-cress-lane")
      lane (v.fact "cress-lane")
      brae (v.fact "school-brae")
      joan (v.fact "joan-fox")
      ava (v.fact "ava-watt")
      hal (v.fact "hal-amin")
      library (v.fact "cress-steps-library")
      patch "joan-card-patch"
      card "joan-card-direction"
      cart "joan-card-cart"
      rail "joan-card-rail"
      sill "joan-card-sill"
      clip "joan-card-clip"
      stone "joan-card-stone"
      bundle "joan-card-bundle")

(assert (= (get home.fields "access") "family"))
(assert (= (home.attribute "window") "wide"))
(assert (and (in ava.id (joan.targets "neighbor"))
             (in hal.id (joan.targets "neighbor"))))
(assert (and (in brae.id (lane.targets "joins"))
             (in library.id (hal.targets "works-at"))))
(assert (= #((get joan.fields "pronouns")
             (get ava.fields "pronouns")
             (get hal.fields "pronouns"))
           #("she" "she" "he")))

(setv entry-room lane.id
      anchor-facts #("fernwick-31-cress-lane" "cress-lane" "school-brae"
                     "joan-fox" "ava-watt" "hal-amin" "cress-steps-library"))

(defn card-place [w]
  (at-item w card))

(defn card-words [w]
  (if (in "letter-card" w.story)
    "Hal has written JOAN HERE on the card in large letters."
    "The card has no direction on it yet."))

(defn first-test [w]
  (cond
    (in "view-low" w.story)
    "Ava went to the cart and found that it hid the low card from her view. That was the first test, not a description of where the card is now."
    (in "try-low" w.story)
    "The card has been set low, but Ava has not yet tested the view from the cart."
    True
    "Ava has not yet tested a low card from the cart."))

(defn joan-offer [w]
  (if (in "offer-home" w.story)
    "Joan has offered the outside of her front rail or her dry window sill for this card. The choice does not open her home."
    "Joan has not yet offered a place for the card."))

(defn card-plan [w]
  (cond
    (in "rail-end" w.story) "The card is fixed to Joan's front rail for Ava's return."
    (in "sill-end" w.story) "The card stands on Joan's outside sill for Ava's return."
    (in "fix-rail" w.story) "The card is on the rail; Ava can still test it from the cart."
    (in "set-sill" w.story) "The card is on the sill; Ava can still test it from the cart."
    (in "choose-rail" w.story) "Joan has chosen the rail. The card has not been fixed there yet."
    (in "choose-sill" w.story) "Joan has chosen the sill. The card has not been set there yet."
    (in "offer-home" w.story) "Joan has offered two places, but has not chosen one."
    True "No place on Joan's home has been offered yet."))

(defn ava-view [w]
  (cond
    (in "view-rail" w.story)
    "Ava tested the card on the rail from beside the cart and could read it."
    (in "view-sill" w.story)
    "Ava tested the card on the sill from beside the cart and could read it."
    (in "fix-rail" w.story)
    "The card is on the rail. Ava has not yet tested that view."
    (in "set-sill" w.story)
    "The card is on the sill. Ava has not yet tested that view."
    (in "view-low" w.story)
    "Earlier, the cart hid the low card from Ava. She has not yet tested a raised card."
    True
    "Ava has not yet tested the card from beside the cart."))

(setv story-type
  (connected-story
    "Joan's Card Above the Cart"
    lane.id
    "A card slides across Cress Lane and stops against a boot. Ava catches her breath. ‘That's the card I was going to use to find Joan again.’ A delivery cart stands between the bend and Joan's front path. Hal has a bundle to take to the library, and Ava will come back for him afterward. He wants her to find the right place without calling up and down the lane."
    "Help Joan and Ava make a direction that Ava can read from beside the cart."
    {"rail-end" #("card-on-rail" "The card stays on Joan's front rail for Ava's return.")
     "sill-end" #("card-on-sill" "The card stays on Joan's outside sill for Ava's return.")}
    #(
      (Beat "catch-card" "catch-card" ava.id
        "You catch the card before it can slide under the cart and hand it to Ava. She presses the corners flat against her coat. ‘I know Joan's house when I'm close,’ she says softly, ‘but I'll be coming back with my hands full, and the cart is in the way at the bend.’ Hal shifts his bundle and looks toward the front path."
        "You recovered the card and gave it to Ava."
        :reveal #(#(card ava.id))
        :pattern "catch the card with ?thing")

      (Beat "try-low" "try-low" ava.id
        "Ava sets the card on the clear patch by the front path, with its blank side facing the bend. ‘There,’ she says. ‘I can see it from here.’ Hal looks at the cart with a doubtful look. Ava has checked from the house, not from the place where she will be looking on her return. The card remains low on the patch."
        "Ava set the card low for a first test."
        :after #("catch-card")
        :reveal #(#(card patch))
        :pattern "try the low place with ?thing")

      (Beat "view-low" "view-low" ava.id
        "You go with Ava to the near side of the cart. From there its broad side hides the patch. Ava bends, then straightens. ‘Oh. I thought the white would show.’ Hal can see the card from where he stands, but that isn't Ava's view. She comes back with you, leaving the card where she placed it, and asks Joan for another idea."
        "Ava discovered that the cart hides the low card."
        :after #("try-low")
        :pattern "test the low view with ?thing")

      (Beat "offer-home" "offer-home" joan.id
        "Joan looks from the card to her brick wall. ‘You can use the front of my place,’ she says. ‘The wooden rail is high enough to try, and so is the outside sill of that wide window. I have a clip for the rail and a smooth stone for the sill.’ She opens her hand to show them. ‘Let's see which you would rather use.’"
        "Joan offered two outside supports and their fastenings."
        :after #("view-low")
        :pattern "ask ?thing for an outside place")

      (Beat "letter-card" "letter-card" hal.id
        "Hal kneels beside the patch and writes JOAN HERE in large dark letters on the card. He leaves plenty of white around them. ‘I nearly wrote a long note,’ he says, ‘but Ava won't be standing still to read a long note.’ Joan reads the two words from the path. The card stays on the patch while the writing dries."
        "Hal lettered the card without moving it."
        :after #("offer-home")
        :pattern "letter the card with ?thing")

      (Beat "find-height" "find-height" ava.id
        "You and Ava stand beside the cart again and look over its top. Both Joan's front rail and the outside window sill show above it from this spot. ‘Either could work,’ Ava says. ‘The rail is closer to the path. The sill has the window behind it.’ She returns to Joan without moving the card. Now Joan can choose where to try it."
        "Ava found two supports visible above the cart."
        :after #("letter-card")
        :pattern "find the clear height with ?thing")

      (Beat "choose-rail" "choose-rail" joan.id
        "Joan points to the front rail. ‘Let's put it there. I want Ava to see the words as she comes toward the path, not wonder which window is mine.’ She offers you the clip but keeps it in her hand for the moment. The card is still on the patch. Hal holds his bundle clear while you get ready to fix it."
        "Joan chose the rail; the card is still on the patch."
        :after #("find-height") :group "card-place"
        :pattern "choose the rail with ?thing")

      (Beat "fix-rail" "fix-rail" joan.id
        "Joan passes you the clip. You lift the card from the patch and fasten its top edge to the outside of the wooden rail, with the words facing the cart. The card hangs clear of the path. Joan gives the clip a gentle touch; it holds. ‘Now let Ava be the judge,’ she says, stepping back to make room."
        "You clipped the actual card to the rail."
        :after #("choose-rail")
        :reveal #(#(card rail) #(clip rail))
        :pattern "fasten the rail card with ?thing")

      (Beat "view-rail" "view-rail" ava.id
        "Ava walks with you to the cart. She stops beside its broad side and reads the card above it. ‘JOAN HERE. Yes, I can see that before I reach the path.’ She takes a step along her return route and checks once more. The card stays on the rail, and the clip does not cover either word."
        "Ava read the card on the rail from beside the cart."
        :after #("fix-rail")
        :pattern "read the rail card with ?thing")

      (Beat "rail-end" "rail-end" joan.id
        "Joan smiles at the card hanging on her rail. ‘I'll leave it there for your return, Ava. After that I'll bring it in.’ Hal lifts his bundle again, and Ava takes one end to help him on his way to the library. The patch is clear; the card and its clip remain on the rail, facing the cart."
        "Joan left the card on her rail for Ava."
        :after #("view-rail")
        :pattern "leave the rail card with ?thing")

      (Beat "choose-sill" "choose-sill" joan.id
        "Joan points to the outside sill. ‘Let's use the window. The card will have a plain background there, and the stone can hold its bottom edge.’ She offers the stone but keeps it in her hand for now. The card is still on the patch. Ava looks at the window from beside Joan and says she'd like to try that place."
        "Joan chose the sill; the card is still on the patch."
        :after #("find-height") :group "card-place"
        :pattern "choose the sill with ?thing")

      (Beat "set-sill" "set-sill" joan.id
        "Joan passes you the smooth stone. You lift the card from the patch and stand it against the outside of her window, with the words facing the cart. You set the stone at its bottom edge. Joan presses the stone once, then lets go. The card stays upright on the dry sill. ‘Let's see it from Ava's side,’ she says."
        "You stood the actual card on the sill and weighted it."
        :after #("choose-sill")
        :reveal #(#(card sill) #(stone sill))
        :pattern "stand the sill card with ?thing")

      (Beat "view-sill" "view-sill" ava.id
        "Ava goes with you to the cart and looks over its top. The window makes a clear background for the card. ‘JOAN HERE,’ she reads. ‘I can see it before I reach the path.’ She takes a step along her return route and checks once more. The stone sits below the letters, and the card remains upright on the sill."
        "Ava read the card on the sill from beside the cart."
        :after #("set-sill")
        :pattern "read the sill card with ?thing")

      (Beat "sill-end" "sill-end" joan.id
        "Joan looks at the card against her window. ‘I'll leave it there for your return, Ava. After that I'll bring it in.’ Hal lifts his bundle again, and Ava takes one end to help him on his way to the library. The patch is clear; the card and the smooth stone remain on the outside sill, facing the cart."
        "Joan left the card on her sill for Ava."
        :after #("view-sill")
        :pattern "leave the sill card with ?thing")

      (Beat "cart-story" "cart-story" ava.id
        "Ava taps the broad side of the cart. ‘I was looking at the path from the wrong end. From Joan's door I could see the patch quite well.’ She walks a little way around the cart and shows you where its side came between her eyes and the low card. ‘I don't need the cart moved. I need to see above it.’"
        "Ava showed where the cart blocked her earlier view."
        :after #("view-low")
        :pattern "ask ?thing about the cart")

      (Beat "bundle-story" "bundle-story" hal.id
        "Hal eases the bundle against his side. ‘These are for the library. Ava will help me carry them there, then come back for me when I'm ready to leave Joan's place.’ He smiles at Joan. ‘I could call to her, but I'd rather she didn't have to stop at every path and listen for me.’ Joan says she would rather have a quiet lane too."
        "Hal explained why Ava needs to find Joan's place again."
        :after #("catch-card")
        :pattern "ask ?thing about the bundle")

      (Beat "rail-story" "rail-story" joan.id
        "Joan runs a hand along the outside of her wooden rail. ‘A clip can hold the card here without making a mark on the wood. It's near the path, so Ava can see where to come.’ She holds up the clip for you to look at. ‘It belongs with me when we're done. I don't need a card here all day.’"
        "Joan explained her idea for the rail and clip."
        :after #("offer-home")
        :pattern "ask ?thing about the rail")

      (Beat "sill-story" "sill-story" joan.id
        "Joan points to the wide window and its dry outside sill. ‘A card can stand against the glass, with a stone at the bottom. You don't have to come inside to reach it.’ She turns the smooth stone in her hand. ‘I like the clear space around the window. It might make the letters easier to pick out from the cart.’"
        "Joan explained her idea for the sill and stone."
        :after #("offer-home")
        :pattern "ask ?thing about the sill")

      (Beat "route-story" "route-story" ava.id
        "Ava points along the lane. ‘On my way back I'll come up beside this cart. I won't be looking from Joan's path until I've found it.’ She takes two easy steps and turns her head toward the house. ‘Big letters above the cart will help. I can slow down to read them; I just don't want to guess at the right path.’"
        "Ava described the direction of her return."
        :after #("view-low")
        :pattern "ask ?thing about her route")

      (Beat "letters-story" "letters-story" hal.id
        "Hal holds his hands apart. ‘I made the letters this big, and left the rest of the card plain. A little arrow might be nice, but it could point the wrong way if the card turned.’ He glances at Joan. ‘The name is enough for this one visit.’ Joan agrees; she doesn't ask him to add anything else."
        "Hal explained why the card has large plain words."
        :after #("letter-card")
        :pattern "ask ?thing about the letters")

      (Beat "weather-story" "weather-story" joan.id
        "Joan looks up at the low eaves. The air is still for the most part now, though the card moved a moment ago. ‘A clip or a stone will keep it from sliding straight away,’ she says. ‘I'll come out and see to it if the wind gets up.’ Ava grins. ‘And I'll tell you when I'm back, so you know when to bring it in.’"
        "Joan made a plan to watch the temporary card."
        :after #("offer-home")
        :pattern "ask ?thing about the wind")
      )
    :rooms [lane.id brae.id home.id]
    :closed [home.id]
    :cast {joan.id lane.id ava.id lane.id hal.id lane.id}
    :props {patch lane.id card patch cart lane.id rail lane.id sill lane.id
            clip joan.id stone joan.id bundle hal.id}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch by Joan's front path.")
      card (Entity "feature" "the direction card" #("card")
                   "A white card with room for large letters.")
      cart (Entity "feature" "the delivery cart" #("cart")
                   "The broad side of a cart stands between the bend and the low patch.")
      rail (Entity "feature" "the front rail" #("rail")
                   "Joan's wooden front rail can be reached from outside.")
      sill (Entity "feature" "the outside sill" #("sill")
                   "The dry outside sill is below Joan's wide window.")
      clip (Entity "feature" "the card clip" #("clip")
                   "Joan's clip can hold an edge of the card to the rail.")
      stone (Entity "feature" "the smooth stone" #("stone")
                    "Joan's smooth stone can weight the bottom of the card.")
      bundle (Entity "feature" "Hal's bundle" #("bundle")
                     "A bundle Hal is taking to the library.")}
    :fixtures [patch card cart rail sill clip stone bundle]
    :open-holders {patch "on" rail "on" sill "on"}
    :aliases {joan.id #("joan") ava.id #("ava") hal.id #("hal")}
    :answers {"where is the card" card-place
              "what is on the card" card-words
              "what happened at the low test" first-test
              "what did joan offer" joan-offer
              "what is the plan for the card" card-plan
              "what can ava see" ava-view}
    :village v))

(setv common
  #("catch the card with ava"
    "try the low place with ava"
    "test the low view with ava"
    "ask joan for an outside place"
    "letter the card with hal"
    "find the clear height with ava")
  rail-route
  #("choose the rail with joan"
    "fasten the rail card with joan"
    "read the rail card with ava"
    "leave the rail card with joan")
  sill-route
  #("choose the sill with joan"
    "stand the sill card with joan"
    "read the sill card with ava"
    "leave the sill card with joan")
  extra
  #("ask ava about the cart"
    "ask hal about the bundle"
    "ask joan about the rail"
    "ask joan about the sill"
    "ask ava about her route"
    "ask hal about the letters"
    "ask joan about the wind"))

(setv walkthroughs
  {"rail-end" (+ common rail-route)
   "sill-end" (+ common sill-route)}
  optional-walkthroughs
  {"rail-end" (+ common extra rail-route)
   "sill-end" (+ common extra sill-route)})

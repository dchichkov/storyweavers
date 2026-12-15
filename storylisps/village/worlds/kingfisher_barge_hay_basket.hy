"Fia's wide gift needs a different way to travel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "kingfisher-barge-hay-basket")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      salma (v.fact "salma-saab")
      barge (v.fact "kingfisher-barge")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road"))

(assert (and (= (basket.one "owner") beni.id)
             (basket.allowed? "shift" beni.id)
             (basket.allowed? "lend" beni.id)
             (= (basket.one "used-with") barge.id)))
(assert (= (basket.attribute "base") "reed"))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (= (get salma.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("kingfisher-barge-hay-basket" "beni-saab" "fia-saab"
                     "salma-saab" "kingfisher-barge"
                     "kingfisher-21-kingfisher-way" "kingfisher-way" "leat-road")
      screen "hay-gift-screen"
      patch "hay-gift-patch"
      crate "hay-gift-crate"
      rail "hay-gift-rail"
      mat "hay-gift-mat")

(defn basket-place [w]
  (at-item w basket.id))

(defn screen-place [w]
  (at-item w screen))

(defn fia-place [w]
  (at-item w fia.id))

(defn salma-place [w]
  (at-item w salma.id))

(defn basket-test [w]
  (cond
    (in "slip-screen" w.story)
    "Fia's screen slipped off the basket. The test left a crease near one edge."
    (in "try-screen" w.story)
    "The screen is resting across the basket, with its ends hanging over."
    (in "set-basket" w.story)
    "Beni set the basket on the crate. The screen has not been tried on it yet."
    True
    "The screen has not been tried on Barge's basket."))

(defn screen-shape [w]
  (cond
    (in "unfold-gift" w.story)
    "Fia folded the screen for the walk and opened it again for Salma."
    (in "fold-gift" w.story)
    "Fia folded the screen along its middle. It still has the small crease from the test."
    (in "slip-screen" w.story)
    "The screen is open, with a small crease from its fall."
    True
    "The screen is open. Its middle is made to fold."))

(defn travel-plan [w]
  (cond
    (in "unfold-gift" w.story)
    "Fia has reached Salma and opened the gift on Leat Road."
    (in "walk-fia" w.story)
    "Fia has gone to Leat Road with the folded gift."
    (in "choose-fold" w.story)
    "Fia chose to fold the gift and take it to Salma."
    (in "show-gift" w.story)
    "Salma came to Kingfisher Way and saw the open gift there."
    (in "invite-salma" w.story)
    "Salma agreed to come to Kingfisher Way."
    (in "choose-invite" w.story)
    "Fia chose to invite Salma over. Salma has not agreed yet."
    (in "weigh-options" w.story)
    "Fia can fold the gift and go to Salma, or invite Salma to come to it."
    (in "notice-fold" w.story)
    "Fia has found the fold and is thinking again about the journey."
    True
    "Fia first planned to carry the open gift to Salma."))

(setv story-type
  (connected-story
    "The Basket Under Fia's Gift"
    street.id
    "A paper bird flaps in the breeze, though it is only painted. Fia has made a wide folding screen as a gift for Salma, who is on Leat Road. Fia tries to lift the open screen, but its ends dip almost to the paving. Beni catches one end before it touches. ‘I thought I could carry it like a tray,’ Fia says. Nearby, a crate and a low rail stand beside the public path."
    "Help Fia find a way for Salma to see her gift."
    {"unfold-gift" #("fia-brings-gift" "Salma sees the gift opened on Leat Road.")
     "show-gift" #("salma-comes-over" "Salma sees the open gift on Kingfisher Way.")}
    #(
      (Beat "spot-gift" "hear-gift" fia.id
        "Fia holds the screen by its middle while Beni steadies an end. Blue birds cross its pale paper, and a line runs down the middle. ‘It's for Mum,’ Fia says. ‘I wanted to bring it to her open, so she'd see all the birds at once.’ She lets you help lower it onto a clear patch beside the path. The paper settles with a soft rustle."
        "Fia explained the gift and lowered it with help."
        :reveal #(#(screen patch))
        :pattern "hear the gift plan from ?thing")

      (Beat "offer-basket" "offer-basket" beni.id
        "Beni looks from the screen to the house. ‘Barge's hay basket might hold the middle. It's light, and the grip is firm. I'll fetch it, and we can try without putting anything in it.’ He goes inside and returns with the empty cream basket in his hands. Fia watches the two long ends of her screen move in the breeze."
        "Beni brought Barge's empty basket outside for a test."
        :after #("spot-gift")
        :reveal #(#(basket.id beni.id))
        :pattern "ask ?thing to fetch the basket")

      (Beat "set-basket" "set-basket" beni.id
        "At your suggestion, Beni sets the basket on the crate, with its oval opening facing up. Its reed base rests on the wood. ‘There,’ he says. ‘We can see what it supports before anyone sets off.’ Fia puts her hands near the middle of the screen, ready to lift it. The basket stays on the crate, and the screen is still on the patch."
        "Beni placed the basket on the crate."
        :after #("offer-basket")
        :reveal #(#(basket.id crate))
        :pattern "settle the basket with ?thing")

      (Beat "try-screen" "try-screen" fia.id
        "You take one end and Fia takes the other. Together you lift the open screen across the basket. For a moment the middle rests on the round rim, while the painted ends hang well beyond it. ‘See? A little boat for the birds,’ Fia says. Beni bends to look along the edge. The paper moves when a light breeze reaches it."
        "Fia and the visitor rested the open screen on the basket."
        :after #("set-basket")
        :reveal #(#(screen basket.id))
        :pattern "try the screen with ?thing")

      (Beat "slip-screen" "slip-screen" fia.id
        "Fia lets go of her end, expecting the basket to keep the screen level. The far side dips, and the whole screen slides onto the patch. A sharp little crease appears near a blue wing. ‘Oh! I thought the middle was enough,’ she says. Beni reaches it after it lands. The basket has stayed on the crate; the screen has not."
        "The screen slipped from the basket and gained a crease."
        :after #("try-screen")
        :reveal #(#(screen patch))
        :pattern "watch the balance with ?thing")

      (Beat "notice-fold" "notice-fold" fia.id
        "You point to the line in the middle. Fia runs a finger beside it, careful not to press the painted birds. ‘That fold was there before the fall,’ she says. She looks at the new crease near the edge and goes quiet. ‘I wanted Mum to see it all at once, but I don't want another end to catch on the way.’"
        "Fia noticed the useful middle fold and reconsidered carrying the screen open."
        :after #("slip-screen")
        :pattern "point out the fold to ?thing")

      (Beat "weigh-options" "weigh-options" fia.id
        "Beni holds one end flat while Fia studies the other. ‘I could fold it and carry it to Mum,’ she says, ‘then open it when I get there.’ She looks toward Leat Road. ‘Or we could ask her to come here, and leave it open.’ Beni smiles. ‘It's your gift. Shall we find out which journey you want?’ Neither of them moves it yet."
        "Fia described two different ways for Salma to see the gift."
        :after #("notice-fold")
        :pattern "consider the journeys with ?thing")

      (Beat "choose-fold" "choose-fold" fia.id
        "‘I'll take it to her,’ Fia says. She wants Salma to see the birds on Leat Road, where she had hoped to meet her. ‘I'll fold it first, though. The basket showed me what happens when the ends are left out.’ She points to the middle line without touching the paper. The screen remains open on the patch while she makes her choice."
        "Fia chose to fold the screen and travel to Salma."
        :after #("weigh-options")
        :group "gift-journey"
        :pattern "choose the folded journey with ?thing")

      (Beat "fold-gift" "fold-gift" fia.id
        "You hold one edge while Fia brings the other over along the middle line. The blue birds meet face to face, and the screen is half as wide. Fia presses the fold with the side of her hand, not across the painted wings. ‘That's much easier to reach around,’ she says. The folded gift still rests on the patch."
        "Fia folded the gift along its middle."
        :after #("choose-fold")
        :pattern "fold the screen with ?thing")

      (Beat "lift-gift" "lift-gift" fia.id
        "Fia slides both hands under the folded screen and lifts it against her coat. This time she can reach both sides. Beni watches the lower edge clear the paving and steps back. ‘The little crease is still there,’ Fia says, ‘but the birds are inside.’ She holds the gift herself and waits until you are ready to walk."
        "Fia picked up the folded gift."
        :after #("fold-gift")
        :reveal #(#(screen fia.id))
        :pattern "lift the folded gift with ?thing")

      (Beat "walk-fia" "walk-fia" fia.id
        "Fia sets off for Leat Road with the folded gift held close. Beni stays by the basket on Kingfisher Way. ‘I'll wait here with Barge's basket,’ he calls. Fia looks back and gives him a quick smile, then walks on to meet Salma. You can follow her along the adjoining road; she has not opened the screen yet."
        "Fia carried the folded gift to Leat Road."
        :after #("lift-gift")
        :reveal #(#(fia.id road.id))
        :pattern "send the folded gift with ?thing")

      (Beat "unfold-gift" "unfold-gift" fia.id
        "On Leat Road, Fia lowers the folded gift onto a clean mat and opens it for Salma. Blue birds spread across the paper again. Salma crouches to see the smallest one. ‘That one looks as if it's about to fly off,’ she says. Fia shows her the crease as well, and Salma touches the paper beside it. ‘I'm glad you brought it.’"
        "Fia opened the gift for Salma on Leat Road."
        :after #("walk-fia")
        :reveal #(#(screen mat))
        :pattern "open the gift for salma with ?thing")

      (Beat "choose-invite" "choose-invite" fia.id
        "Fia shakes her head at the fold. ‘I still want her to see the whole thing first. Could you ask her to come here instead?’ She points toward the low rail beside the path, where she could show the screen without carrying it down the road. Beni nods, but nobody lifts the gift. Salma has not heard the invitation yet."
        "Fia chose to invite Salma to the open gift."
        :after #("weigh-options")
        :group "gift-journey"
        :pattern "choose the open gift with ?thing")

      (Beat "invite-salma" "invite-salma" salma.id
        "You find Salma on Leat Road and pass on Fia's invitation without telling her what the gift is. ‘A surprise that can't come to me?’ she says. ‘Now I have to see it.’ She sets off for Kingfisher Way with a smile at your careful answer. She has agreed to make the short journey; Fia and the screen are waiting there."
        "Salma went to Kingfisher Way after the invitation."
        :after #("choose-invite")
        :reveal #(#(salma.id street.id))
        :pattern "invite ?thing to the surprise")

      (Beat "stand-gift" "stand-gift" fia.id
        "Back on Kingfisher Way, you hold one edge while Fia lifts the other. Together you set the open screen against the low rail. Both painted ends have room, and the rail supports the long middle. Fia steps back to see the whole row of birds. The crease is still visible near one wing, but the screen no longer has to balance on the basket."
        "Fia and the visitor moved the open screen to the rail."
        :after #("invite-salma")
        :reveal #(#(screen rail))
        :pattern "set the open gift with ?thing")

      (Beat "show-gift" "show-gift" salma.id
        "Salma comes close to the rail. ‘All those birds!’ she says, and Fia's face lights up. Salma follows the painted row from one end to the other, then notices the small crease. Fia tells her about the basket and the fall. ‘The birds had quite a journey without leaving the street,’ Salma says. She stays beside the open gift with Fia."
        "Salma saw the open gift on Kingfisher Way."
        :after #("stand-gift")
        :pattern "show the birds to ?thing")

      (Beat "ask-owner" "ask-owner" beni.id
        "Beni turns the basket so you can see its plain side and gray trim. ‘It's mine, and I use it for Barge's hay,’ he says. ‘I was happy to bring it out for Fia's test. I'll take care of it afterward.’ He runs a thumb along the firm grip. The reed base is light, but that doesn't make the basket as wide as the screen."
        "Beni explained the basket's owner and use."
        :after #("set-basket")
        :pattern "ask ?thing about the basket")

      (Beat "ask-barge" "ask-barge" beni.id
        "‘Barge is our rabbit,’ Beni says. ‘It likes hay, which is what the basket is for.’ He holds his hands apart to show the size of the small animal, then spreads them much farther for Fia's screen. ‘The basket was ready to use, so I thought we could learn something from it. I didn't know if it would hold those long ends.’"
        "Beni explained why he thought of Barge's basket."
        :after #("offer-basket")
        :pattern "ask ?thing about barge")

      (Beat "ask-birds" "ask-birds" fia.id
        "‘I made the little one last,’ Fia says. ‘Mum always sees the small things before I do, so I put it near the edge to see if she'd find it.’ She draws a bird in the air with one finger, then adds a tiny beak. ‘The big blue one was easier. I could make its wings with two long strokes.’"
        "Fia described the birds she painted for Salma."
        :after #("spot-gift")
        :pattern "ask ?thing about the birds")

      (Beat "ask-crease" "ask-crease" fia.id
        "Fia shows you where the edge caught when the screen fell. ‘I was sure the basket would hold it,’ she says. ‘Then I let go and saw the end go down.’ She makes a little dipping motion with her hand. ‘The middle fold was already there. That small crease wasn't.’ She is pleased that the paint on the nearest wing is still clear."
        "Fia distinguished the new crease from the intended fold."
        :after #("notice-fold")
        :pattern "ask ?thing about the crease")

      (Beat "ask-salma" "ask-salma" salma.id
        "Salma says she likes the stretch of road between Leat Road and Kingfisher Way. ‘There's usually time to see something on the way, even if I'm only going a short distance.’ She smiles at your interest. ‘Fia has a good eye for small things too. Sometimes she asks me to stop because she's found a bird I would have walked straight past.’"
        "Salma described what she enjoys on the short walk."
        :after #("weigh-options")
        :pattern "ask ?thing about the walk")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {beni.id street.id fia.id street.id salma.id road.id}
    :props {basket.id home.id screen None patch street.id crate street.id
            rail street.id mat road.id}
    :local {screen (Entity "feature" "the bird screen" #("screen" "gift")
                     "A wide paper screen with painted blue birds and a fold down its middle.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the public path.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A low wooden crate beside the path.")
            rail (Entity "feature" "the low rail" #("rail")
                   "A low rail with room for a wide screen.")
            mat (Entity "feature" "the clean mat" #("mat")
                  "A clean mat beside the path on Leat Road.")}
    :details {street.id "Kingfisher Way is a paved public street. Leat Road joins it nearby."
              road.id "Leat Road joins Kingfisher Way. A clean mat rests beside the path."
              home.id "Beni and Fia's family home stands beside Kingfisher Way."}
    :aliases {beni.id #("beni") fia.id #("fia") salma.id #("salma")
              basket.id #("basket" "hay basket")}
    :fixtures [basket.id screen patch crate rail mat]
    :open-holders {patch "on" crate "on" basket.id "on" rail "on" mat "on"}
    :answers {"where is the basket" basket-place
              "where is the screen" screen-place
              "where is fia" fia-place
              "where is salma" salma-place
              "what did the basket test show" basket-test
              "what shape is the screen" screen-shape
              "who will travel" travel-plan}
    :village v))

(setv common #("hear the gift plan from fia"
               "ask beni to fetch the basket"
               "settle the basket with beni"
               "try the screen with fia"
               "watch the balance with fia"
               "point out the fold to fia"
               "consider the journeys with fia")
      folded #("choose the folded journey with fia"
               "fold the screen with fia"
               "lift the folded gift with fia"
               "send the folded gift with fia"
               "go to leat road"
               "open the gift for salma with fia")
      invited #("choose the open gift with fia"
                "go to leat road"
                "invite salma to the surprise"
                "go to kingfisher way"
                "set the open gift with fia"
                "show the birds to salma")
      walkthroughs {"unfold-gift" (+ common folded)
                    "show-gift" (+ common invited)}
      optional-walkthroughs
      {"unfold-gift"
       (+ common #("ask beni about the basket"
                   "ask beni about barge"
                   "ask fia about the birds"
                   "ask fia about the crease"
                   "go to leat road"
                   "ask salma about the walk"
                   "go to kingfisher way")
          folded)})

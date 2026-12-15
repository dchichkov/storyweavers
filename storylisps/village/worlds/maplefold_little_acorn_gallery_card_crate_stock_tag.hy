"Erin's plain tag and a surprise for Ron."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tag (v.fact "little-acorn-gallery-card-crate-stock-tag")
      gallery (v.fact "little-acorn-gallery")
      crate (v.fact "little-acorn-gallery-card-crate")
      street (v.fact "red-sill")
      erin (v.fact "erin-muir")
      sami (v.fact "sami-park")
      erin-pronouns (get erin.fields "pronouns")
      sami-pronouns (get sami.fields "pronouns")
      gallery-access (get gallery.fields "access")
      street-access (street.attribute "access")
      patch "acorn-surprise-patch"
      tray "acorn-surprise-tray"
      mat "acorn-surprise-mat"
      box "acorn-surprise-box"
      lid "acorn-surprise-lid"
      card "acorn-surprise-card")

(assert (= (tag.attribute "base") "wood"))
(assert (= (tag.one "owner") gallery.id))
(assert (and (tag.allowed? "shift" erin.id)
             (tag.allowed? "lend" erin.id)
             (not (tag.allowed? "take" erin.id))))
(assert (= (get (get crate.slots "shelf") "access") "keeper"))
(assert (and (= erin-pronouns "she") (= sami-pronouns "he")
             (= gallery-access "public") (= street-access "open")))

(setv entry-room street.id
      anchor-facts #("little-acorn-gallery-card-crate-stock-tag"
                     "little-acorn-gallery"
                     "little-acorn-gallery-card-crate"
                     "red-sill"
                     "erin-muir"
                     "sami-park"))

(defn tag-place [w] (at-item w tag.id))
(defn card-place [w] (at-item w card))

(defn corner-state [w]
  (cond
    (in "fold-corner" w.story)
      "Sami saw a blue corner earlier. The corner is folded inside now; he has not seen the whole picture."
    (in "wrong-turn" w.story)
      "Sami can see a blue corner of the picture. He has not seen the whole picture."
    True
      "The card is folded. Sami has not seen the picture."))

(defn plan-state [w]
  (cond
    (in "choose-tray" w.story)
      "Erin chose the tray. The stock tag will mark that place."
    (in "choose-box" w.story)
      "Erin chose the open box. The stock tag will mark its separate lid."
    (in "compare-places" w.story)
      "Erin has two places in mind, but has not chosen either one."
    True
      "Erin has not chosen a place for the surprise."))

(defn help-state [w]
  (cond
    (in "fold-corner" w.story)
      "Sami knows which fold keeps the picture inside. He can help without seeing it."
    (in "need" w.story)
      "Sami needs to know which fold keeps the picture inside; he does not need to see the picture."
    (in "wrong-turn" w.story)
      "Sami tried a turn and saw a blue corner. He does not yet know which fold to use."
    True
      "Sami wants to help, but does not yet know which way to turn the card."))

(defn marker-state [w]
  (cond
    (in "mark-tray" w.story)
      "The plain wooden stock tag marks the tray beside the card."
    (in "mark-lid" w.story)
      "The plain wooden stock tag marks the separate lid beside the box."
    (in "show-tag" w.story)
      "The plain wooden stock tag is on the gray mat. It has no mark on either face."
    True
      "Erin has the gallery's plain wooden stock tag. It has no mark on either face."))

(setv story-type
  (connected-story
    "Erin's Plain Tag"
    street.id
    "A folded card slides across the paving on Red Sill and stops against Sami's shoe. Erin reaches for it, then stops short. ‘Don't open it! It's for Ron.’ Sami holds up both hands. ‘I wasn't going to. But which way does it go?’ Erin has brought the gallery's small stock tag from its high shelf; she has it in her hand. A tray, an open box, its separate lid and a gray mat wait nearby."
    "Help Erin keep Ron's surprise folded while Sami finds a way to recognize where it is."
    {"tray-end" #("tray-surprise" "The folded card and the stock tag remain together on the tray.")
     "box-end" #("box-surprise" "The folded card remains in the open box; the stock tag rests on its separate lid.")}
    #(
      (Beat "signal" "signal-sami" sami.id
        "You hold out a hand before Sami bends down. He stops with one boot beside the card, and the breeze lifts a pale edge. ‘I'm not trying to see it,’ he says. ‘I'm trying to stop it going under my other foot.’ Erin crouches on the other side. The card is still on the paving, between them, with its fold closed."
        "Sami stopped beside the folded card."
        :pattern "signal to ?thing")

      (Beat "wrong-turn" "turn-card" sami.id
        "You steady the tray while Sami lifts the card onto it. He turns the fold toward the middle, thinking that the plain face of Erin's tag will tell him which way is up. A blue corner slips out. ‘Oh,’ he says, holding very still. Erin reaches toward the corner but doesn't pull the card away. The rest of the picture is still inside."
        "Sami moved the card to the tray and exposed a blue corner."
        :after #("signal")
        :reveal #(#(card tray))
        :pattern "steady the tray for ?thing")

      (Beat "correction" "notice-fold" erin.id
        "‘That tag doesn't have an up side,’ Erin says. ‘Both faces are plain.’ Sami looks from her closed hand to the corner of blue paper. ‘I thought there was a mark on one face. I should have asked.’ Erin is the younger of the two, and her quick answer makes him stop guessing. She points to the fold, not the picture."
        "Erin corrected Sami's guess about the tag."
        :after #("wrong-turn")
        :pattern "ask ?thing what she noticed")

      (Beat "need" "hear-need" sami.id
        "Sami keeps his hands beside the tray. ‘Tell me which fold to use, and where you want it. You don't have to show me what's inside.’ His voice is bright again, although he watches the loose blue corner. Erin says she wants Ron to open the card himself. You can help with the fold while she handles the gallery tag."
        "Sami asked for the fold and a place, not the picture."
        :after #("correction")
        :pattern "ask ?thing what would help")

      (Beat "show-tag" "show-tag" erin.id
        "Erin opens her hand and lays the little oval tag on the gray mat. Its brown wood has a gray trim, and both faces are plain. She turns it once for Sami, then leaves it on the mat. ‘The gallery uses it to mark stock. I brought it from the high shelf. It can mark a place for a moment, but it can't tell you a fold.’"
        "Erin placed the gallery's plain stock tag on the mat."
        :after #("need")
        :reveal #(#(tag.id mat))
        :pattern "ask ?thing to show the tag")

      (Beat "fold-corner" "fold-corner" sami.id
        "Erin points to the narrow fold at the edge. You hold the tray steady; Sami slips the blue corner back inside and presses the fold with one finger. The card stays on the tray. ‘That was enough to tell me,’ he says. ‘I saw a bit of blue, but I still don't know the picture.’ Erin smiles. ‘Good. Ron gets the rest.’"
        "Sami folded the blue corner back inside the card."
        :after #("show-tag")
        :pattern "fold the corner with ?thing")

      (Beat "compare-places" "compare-places" erin.id
        "Erin points to the tray, then to the open box. ‘The tray is easy to see. The box has sides if the breeze comes back.’ Its lid lies separately beside it. Sami can find either place if the wooden tag is there to guide him. Erin wants to decide where the card will wait; neither the card nor the tag moves while she thinks."
        "Erin compared the tray with the open box."
        :after #("fold-corner")
        :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" erin.id
        "Erin touches the edge of the tray. ‘Here, I think. Ron can find it without reaching into anything.’ Sami likes that he can see the folded card from where he stands. You agree to help keep the tray steady while Erin places the tag. The card is still on the tray, and the tag is still on the mat."
        "Erin chose the tray without moving the tag."
        :after #("compare-places") :group "surprise-place"
        :pattern "choose the tray with ?thing")

      (Beat "mark-tray" "mark-tray" erin.id
        "You hold the tray while Erin lifts the wooden tag from the mat and sets it beside the folded card. The little oval makes a soft tap against the tray. Sami leans in far enough to see both things, but not the picture inside the card. ‘The tag is my sign for the tray,’ he says. ‘Not an instruction to turn the card.’"
        "Erin moved the stock tag from the mat to the tray."
        :after #("choose-tray")
        :reveal #(#(tag.id tray))
        :pattern "mark the tray with ?thing")

      (Beat "steady-tray" "steady-tray" sami.id
        "A breath of air lifts the edge of the card again. You and Sami hold the sides of the tray until it settles. The fold stays closed; the wooden tag doesn't move. ‘I nearly used the tag to decide which face went up,’ Sami says. He looks at Erin and grins. ‘Now I know what to ask before I touch anything.’"
        "You and Sami steadied the tray."
        :after #("mark-tray")
        :pattern "hold the tray with ?thing")

      (Beat "tray-view" "tray-view" sami.id
        "You step back with Sami and let him find the tray again. The brown oval is clear beside the pale folded card. He points to the tag rather than reaching for the card. ‘I can tell Ron where to look without opening it for him.’ Erin tries the view too, then leaves a little space beside the tray for Ron to stand."
        "Sami found the tray by its tag."
        :after #("steady-tray")
        :pattern "find the tray with ?thing")

      (Beat "tray-end" "finish-tray" erin.id
        "Erin leaves the card and tag on the tray. ‘When Ron comes, I want him to have the first good look,’ she says. Sami stands where he can see the tray and gives the card a little wave. ‘I'll show him the place, not the picture.’ The breeze passes over the closed fold, and the tag stays beside it."
        "The card and tag remain on the tray."
        :after #("tray-view")
        :pattern "leave the tray with ?thing")

      (Beat "choose-box" "choose-box" erin.id
        "Erin points to the open box. ‘I'd rather have sides around it if the air moves again.’ Sami picks out the separate lid with a glance. The tag could rest there without covering the box. You agree to hold the box steady while Sami moves the card. For now the card is still on the tray and the tag is still on the mat."
        "Erin chose the box without moving either object."
        :after #("compare-places") :group "surprise-place"
        :pattern "choose the box with ?thing")

      (Beat "box-card" "box-card" sami.id
        "You hold the open box while Sami lifts the folded card from the tray and lays it inside. The sides stand higher than the card, and the blue corner stays tucked in. ‘I can see the fold, not the picture,’ he says. Erin nods toward the lid beside the box. ‘We'll leave that separate, so Ron can reach the card easily.’"
        "Sami moved the folded card from the tray into the box."
        :after #("choose-box")
        :reveal #(#(card box))
        :pattern "set the card in the box with ?thing")

      (Beat "mark-lid" "mark-lid" erin.id
        "Erin takes the wooden tag from the gray mat and places it on the separate box lid. The lid stays beside the open box rather than covering it. You point out the brown oval from a little way back. ‘There,’ Sami says. ‘The lid tells me where to bring Ron, and he can lift the card out himself.’"
        "Erin moved the stock tag from the mat to the separate lid."
        :after #("box-card")
        :reveal #(#(tag.id lid))
        :pattern "mark the lid with ?thing")

      (Beat "box-view" "box-view" sami.id
        "Sami steps away, then finds the brown tag on the lid. He follows your pointing hand to the open box beside it. From there he can see that the card is still folded, but he can't see the picture. ‘The lid isn't on the box,’ he says. ‘That's easy enough to tell Ron.’ Erin lets him try the view without moving anything."
        "Sami found the open box by the tag on its lid."
        :after #("mark-lid")
        :pattern "find the box with ?thing")

      (Beat "box-end" "finish-box" erin.id
        "Erin leaves the card inside the open box and the tag on the lid beside it. ‘Ron can take it out when he gets here,’ she says. Sami looks at the empty tray and then back at the box. ‘I'll show him this one.’ The card rests below the rim, with its blue corner tucked away and the lid still separate."
        "The card remains in the box and the tag on its separate lid."
        :after #("box-view")
        :pattern "leave the box with ?thing")

      (Beat "tag-story" "tag-story" erin.id
        "Erin rubs her thumb against her palm as she talks about the tag. ‘It's light, but the edge is round enough for a good grip. It belongs to the gallery, not to me. I brought it from the Card Crate shelf because I can shift it, and I'll return it when we've finished here.’ Sami says the plain wood looks rather fine for so small a thing."
        "Erin described the gallery tag and where she brought it from."
        :after #("show-tag")
        :pattern "ask ?thing about the wood")

      (Beat "corner-memory" "corner-memory" sami.id
        "‘I saw a blue corner when I turned the card,’ Sami says. ‘That's all. I couldn't tell what the picture was, and I didn't try to pull it out.’ He holds up a finger and thumb a small distance apart. ‘About that much blue.’ Erin laughs. ‘Ron can tell you the rest if he wants to, after he opens it.’"
        "Sami described the corner he saw earlier."
        :after #("fold-corner")
        :pattern "ask ?thing about the blue")

      (Beat "ron-wish" "ron-wish" erin.id
        "‘Ron notices little things,’ Erin says. ‘I wanted him to find a card made for him, not hear me describe it first.’ She taps her own closed hand, keeping the picture to herself. ‘Sami can know where it is. He can even know which way the fold goes. He doesn't need the picture to help me give it to Ron.’"
        "Erin explained the surprise she wants Ron to open."
        :after #("need")
        :pattern "ask ?thing about ron")

      (Beat "sami-idea" "sami-idea" sami.id
        "Sami points to the separate lid and then curls his pointing finger back. ‘A tag can tell me a place,’ he says. ‘I was trying to make it tell me more than that.’ He gives Erin an easy smile. ‘Next time I can ask which side to leave alone. I don't have to guess just because someone wants a surprise.’"
        "Sami found a use for the tag that does not reveal the picture."
        :after #("compare-places")
        :pattern "hear the idea from ?thing")
      )
    :rooms [street.id]
    :cast {erin.id street.id sami.id street.id}
    :props {tag.id erin.id
            patch street.id tray street.id mat street.id
            box street.id lid street.id card patch}
    :local {
      patch (Entity "feature" "paving patch" #("patch")
                    "A clear patch of paving beside the gallery.")
      tray (Entity "feature" "card tray" #("tray")
                   "A shallow tray with room for a folded card and a small tag.")
      mat (Entity "feature" "gray mat" #("mat")
                  "A small gray mat on the paving.")
      box (Entity "feature" "open box" #("box")
                  "An open box with low sides and a separate lid.")
      lid (Entity "feature" "box lid" #("lid")
                  "A flat lid lying separately beside the box.")
      card (Entity "feature" "folded card" #("card")
                   "A pale card folded around a picture for Ron.")}
    :details {tag.id "A small, light oval of brown wood, with gray trim and two plain faces."}
    :aliases {erin.id #("erin") sami.id #("sami") tag.id #("stock tag" "tag")}
    :fixtures [tag.id patch tray mat box lid card]
    :open-holders {patch "on" tray "on" mat "on" box "in" lid "on"}
    :answers {"where is the stock tag" tag-place
              "where is the folded card" card-place
              "what did sami see" corner-state
              "what place did erin choose" plan-state
              "what does sami need" help-state
              "what does the tag mark" marker-state}
    :village v))

(setv common
  #("signal to sami park"
    "where is the folded card"
    "steady the tray for sami"
    "where is the folded card"
    "ask erin muir what she noticed"
    "ask sami what would help"
    "where is the stock tag"
    "ask erin to show the tag"
    "where is the stock tag"
    "fold the corner with sami"
    "compare the places with erin"))

(setv tray-route
  #("choose the tray with erin"
    "where is the stock tag"
    "mark the tray with erin"
    "where is the stock tag"
    "hold the tray with sami"
    "find the tray with sami"
    "leave the tray with erin"))

(setv box-route
  #("choose the box with erin"
    "where is the folded card"
    "set the card in the box with sami"
    "where is the folded card"
    "where is the stock tag"
    "mark the lid with erin"
    "where is the stock tag"
    "find the box with sami"
    "leave the box with erin"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "box-end" (+ common box-route)})

(setv optional-talk
  #("ask erin about the wood"
    "ask sami about the blue"
    "ask erin about ron"
    "hear the idea from sami"
    "what did sami see"
    "what does sami need"
    "what place did erin choose"
    "what does the tag mark"))

(setv optional-walkthroughs
  {"tray-end" (+ common optional-talk tray-route)
   "box-end" (+ common optional-talk box-route)})

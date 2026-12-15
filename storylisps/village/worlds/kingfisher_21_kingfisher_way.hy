"A blue bird and a stone outside 21 Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      beni (v.fact "beni-saab")
      salma (v.fact "salma-saab")
      fia (v.fact "fia-saab")
      picture "blue-bird-picture"
      patch "blue-bird-patch"
      tray "blue-bird-tray"
      board "blue-bird-board"
      stone "blue-bird-stone"
      strip "blue-bird-strip")

(assert (= (get home.fields "access") "family"))
(assert (= (home.attribute "step") "high"))
(assert (= (home.one "street") street.id))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get salma.fields "pronouns") "she")
             (= (get fia.fields "pronouns") "she")
             (in fia.id (beni.targets "child"))
             (in fia.id (salma.targets "child"))))

(setv entry-room street.id
      anchor-facts #("kingfisher-21-kingfisher-way" "kingfisher-way"
                     "beni-saab" "salma-saab" "fia-saab"))

(defn picture-place [w] (at-item w picture))
(defn stone-place [w] (at-item w stone))
(defn strip-place [w] (at-item w strip))

(defn ink-state [w]
  (cond
    (in "read-picture" w.story)
      "There is a blue smear at the edge of the picture. The bird and the blue door are still clear."
    (in "spot-blue" w.story)
      "Fia saw blue ink beside the stone. She has not yet seen the whole mark."
    (in "weight-picture" w.story)
      "Beni pressed the stone onto the picture. Nobody has checked beneath it yet."
    True
      "The picture has fallen onto the patch. Nobody has put the stone on it yet."))

(defn plan-state [w]
  (cond
    (in "tuck-strip" w.story)
      "Fia's picture is on the board with the folded strip holding it."
    (in "board-picture" w.story)
      "The picture is on the board. The folded strip has not been tucked in yet."
    (in "fold-strip" w.story)
      "The strip is folded for the board, but the picture is still on the patch."
    (in "choose-board" w.story)
      "Fia chose the board. The picture has not moved to it yet."
    (in "weight-corner" w.story)
      "The picture is on the tray, with the stone on its dry corner."
    (in "tray-picture" w.story)
      "The picture is on the tray, but the stone has not been set on its corner."
    (in "measure-edge" w.story)
      "Salma has used the strip to compare the picture with the tray. The picture is still on the patch."
    (in "choose-tray" w.story)
      "Fia chose the tray. The picture is still on the patch."
    (in "compare-places" w.story)
      "Fia can choose the tray or the board. The picture is still on the patch."
    True
      "Fia has not chosen a place for the picture."))

(defn beni-state [w]
  (cond
    (in "spot-blue" w.story)
      "Beni thought the ink was dry enough for the stone. Fia saw blue beside it, and he stopped pressing."
    (in "weight-picture" w.story)
      "Beni thought the ink was dry enough and pressed the stone onto it."
    True
      "Beni wants to keep the picture from blowing away. He has not tested the ink."))

(setv story-type
  (connected-story
    "Fia's Blue Bird at the Step"
    street.id
    "A sheet slips from Fia's hands and slides onto the pavement outside 21 Kingfisher Way. A blue bird looks up from it. Beni reaches for a stone on a tray; Salma catches her breath. Fia had meant to leave her picture where Salma could see it before setting off for work. The blue door and high step of their home are just behind them."
    "Help Fia find a place for her picture, using what she discovers about the wet blue ink."
    {"tray-end" #("picture-on-tray" "The picture stays flat on the tray, held at its dry corner.")
     "board-end" #("picture-on-board" "The picture stands on the board, held by the folded strip.")}
    #(
      (Beat "weight-picture" "weight-picture" beni.id
        "You hold the near edge while Beni takes the stone from the tray. ‘This is what I usually do with a loose sheet,’ he says. He presses it onto a dark blue corner. The paper stops moving, and for a moment he looks pleased. Fia leans close. ‘That blue was the last bit I painted,’ she says."
        "Beni pressed the stone onto the blue corner."
        :reveal #(#(stone picture))
        :pattern "steady the picture with ?thing")

      (Beat "spot-blue" "spot-blue" fia.id
        "Fia points to a thin blue line coming out from under the stone. ‘It wasn't there before. Please don't press any harder.’ Beni lifts his hand at once, leaving the stone where it is. Salma crouches beside you. The blue shines in the light; Beni admits he thought the paint had dried while Fia was drawing the door."
        "Fia noticed wet blue ink beside the stone."
        :after #("weight-picture")
        :pattern "follow the blue line with ?thing")

      (Beat "lift-stone" "lift-stone" beni.id
        "You and Beni lift the stone straight up, each holding one side, and set it on the patch beside the sheet. Blue marks its underside. ‘Oh,’ Beni says, very quietly. A small smear crosses the edge of Fia's picture. She puts a finger near it, then stops short. The sheet stays flat on the pavement."
        "The stone is beside the picture; it has blue on its underside."
        :after #("spot-blue")
        :reveal #(#(stone patch))
        :pattern "lift the stone with ?thing")

      (Beat "read-picture" "read-picture" fia.id
        "Fia points out the shape beneath the smear. The bird still has its long beak, and the blue door behind it is easy to see. ‘It was meant to be a kingfisher coming home,’ she says. The edge is not neat, but the bird has not lost a wing. Salma smiles. ‘I'd like to see it again before I go.’"
        "Fia found that the bird and door remain clear."
        :after #("lift-stone")
        :pattern "trace the bird with ?thing")

      (Beat "compare-places" "compare-places" salma.id
        "Salma points to the shallow tray and the little board beside it. Fia brought both outside with her drawing things. ‘The tray could hold it flat,’ Salma says. ‘We can compare the edge with this paper strip before we move it.’ Fia has another idea: fold the strip into a tab and stand the picture on the board instead."
        "Salma and Fia found two ways to display the picture."
        :after #("read-picture")
        :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" fia.id
        "Fia studies the tray. ‘Flat, please. I want the bird to dry without the blue running down its beak.’ Salma thinks the tray may be wide enough if the picture is set across it. Beni offers to hold the sheet while you compare the edge. Nobody moves it yet; its corners still rest on the patch."
        "Fia chose the tray; the picture remains on the patch."
        :after #("compare-places") :group "picture-choice"
        :pattern "choose the tray with ?thing")

      (Beat "measure-edge" "measure-edge" salma.id
        "Salma lays the paper strip along the dry edge of the picture and pinches the length between her fingers. You carry that length across to the tray with her, keeping the pinch in place. It fits between the sides, with a little room at each end. She puts the strip on the picture. ‘Across, not lengthwise,’ she says."
        "Salma compared the edge of the picture with the tray."
        :after #("choose-tray")
        :reveal #(#(strip picture))
        :pattern "measure the edge with ?thing")

      (Beat "tray-picture" "tray-picture" beni.id
        "You lift one dry corner while Beni lifts the other. Together you set the picture across the tray, just as Salma measured it. The strip comes with it. The sheet lies inside the rim instead of hanging over the side. Fia watches the blue bird settle. The stone remains on the patch, and the paper is not weighted yet."
        "You and Beni moved the picture onto the tray."
        :after #("measure-edge")
        :reveal #(#(picture tray))
        :pattern "set the picture across with ?thing")

      (Beat "weight-corner" "weight-corner" salma.id
        "Salma turns the stone so its blue underside faces up. You set its clean side on the dry corner she points out, well away from the bird. The paper stays flat when she lets go of the tray. Fia watches the corner instead of the sky. ‘That one isn't painted,’ she says. ‘I left it for my name.’"
        "The stone holds the dry corner of the picture on the tray."
        :after #("tray-picture")
        :reveal #(#(stone picture))
        :pattern "weight the dry corner with ?thing")

      (Beat "tray-end" "tray-end" fia.id
        "Fia bends to look across the tray. The bird faces the blue door, and the small smear sits at the edge where she can see it. ‘I'll write my name when that corner is free,’ she says. Salma has time for one more look before work. Beni offers Fia his arm as she stands, and she takes it."
        "Fia left the picture flat on the tray."
        :after #("weight-corner")
        :pattern "leave the bird flat with ?thing")

      (Beat "choose-board" "choose-board" fia.id
        "Fia holds her hand upright beside the little board. ‘I want Salma to see the bird from here, not only when she bends down.’ She chooses the board and the paper tab. Beni says a fold may hold the sheet without touching the wet bird. Fia points to the strip on the tray; the picture is still on the patch."
        "Fia chose the board; the picture remains on the patch."
        :after #("compare-places") :group "picture-choice"
        :pattern "choose the board with ?thing")

      (Beat "fold-strip" "fold-strip" fia.id
        "You fold the paper strip with Fia, bringing its ends together and pressing a short crease. She opens the ends a little. ‘Like a little tent,’ she says, setting it back on the tray. One end can tuck behind the picture and the other can rest against the board. Beni holds out his hands, ready to help with the sheet."
        "You and Fia folded the strip into a tab."
        :after #("choose-board")
        :pattern "fold the tab with ?thing")

      (Beat "board-picture" "board-picture" beni.id
        "You and Beni lift the picture by its dry edges and lean it against the little board. Fia can see the bird from where she stands. The sheet starts to slide, so Beni keeps a hand at its dry edge. The folded strip is still on the tray; it has not yet been tucked behind the picture."
        "You and Beni moved the picture onto the board."
        :after #("fold-strip")
        :reveal #(#(picture board))
        :pattern "lean the picture with ?thing")

      (Beat "tuck-strip" "tuck-strip" fia.id
        "Fia passes you the folded strip. You tuck one end behind the dry edge of the picture and set the other against the board. Beni slowly takes his hand away. The sheet stays upright, with the bird in sight and the wet edge clear of the tab. Fia gives the board a careful look from both sides."
        "The folded strip holds the picture on the board."
        :after #("board-picture")
        :reveal #(#(strip picture))
        :pattern "tuck the tab with ?thing")

      (Beat "board-end" "board-end" salma.id
        "Salma steps back along the pavement and sees the blue bird above the tray. ‘There you are,’ she says to it. Fia laughs and stands beside her to see the same view. The picture stays on its board; the stone, blue side showing, remains on the patch. Salma can enjoy the bird before she goes to work."
        "Fia left the picture standing on the board."
        :after #("tuck-strip")
        :pattern "view the standing bird with ?thing")

      (Beat "fia-wish" "fia-wish" fia.id
        "Fia says she drew the bird for Salma before she went to work. ‘I wanted you to see it outside, with the real blue door behind it.’ Salma looks from the picture toward the house and smiles. Fia says the bird is not a bird she saw today; she made this one up while she was drawing."
        "Fia explained why she drew the bird."
        :after #("weight-picture")
        :pattern "hear the birds story from ?thing")

      (Beat "beni-mistake" "beni-mistake" beni.id
        "Beni rubs his thumb against his other hand. ‘I saw a dark corner and thought it was dry. I should have asked Fia when she painted it.’ He does not pretend the blue line was part of the drawing. Fia says she is glad he stopped when she pointed it out. He thanks her for noticing."
        "Beni explained his mistake."
        :after #("spot-blue")
        :pattern "hear about the blue from ?thing")

      (Beat "salma-work" "salma-work" salma.id
        "Salma says she cooks at the tea stall and will leave for work after she has had a look at Fia's bird. ‘I don't need to carry the picture with me,’ she says. ‘I'd rather Fia kept it here while the blue dries.’ She notices the long beak and asks whether the bird is hungry. Fia says, ‘Always.’"
        "Salma wants to see the picture before work."
        :after #("read-picture")
        :pattern "hear about work from ?thing")

      (Beat "fia-door" "fia-door" fia.id
        "Fia points toward the blue trim of the house and then to the blue door in her picture. ‘I made the door much bigger so the bird could come in,’ she says. Beni asks whether the bird has a key. ‘No, it has a beak,’ Fia replies. Salma laughs and says she would open the door for it."
        "Fia explained the large blue door in her picture."
        :after #("read-picture")
        :pattern "ask about the painted door with ?thing")

      (Beat "salma-strip" "salma-strip" salma.id
        "Salma says the strip can do two different jobs. A straight edge can help compare lengths; a fold can make a little tab. ‘It can't tell us which picture Fia wants,’ she adds. Fia says she likes having both ideas. Beni lifts his hands as if to hold a sheet no one can see, then lets them fall when she grins."
        "Salma described two uses for the paper strip."
        :after #("compare-places")
        :pattern "discuss the paper strip with ?thing")

      (Beat "beni-step" "beni-step" beni.id
        "Beni glances back at the high front step. ‘I brought the tray and board out here so Fia could show us her picture in the light,’ he says. ‘I was in too much of a hurry to keep it from moving.’ Fia tells him the bird is still flying. He gives the bird a small, proper bow."
        "Beni remembered bringing the drawing things outside."
        :after #("read-picture")
        :pattern "hear about the step from ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {beni.id street.id salma.id street.id fia.id street.id}
    :props {picture patch patch street.id tray street.id board street.id
            stone tray strip tray}
    :local {
      picture (Entity "feature" "Fia's picture" #("picture" "sheet")
                "A sheet with Fia's blue bird and blue door on it.")
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch of pavement outside the house.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray with a rim.")
      board (Entity "feature" "the little board" #("board")
              "A little board that can support a sheet at an angle.")
      stone (Entity "feature" "the smooth stone" #("stone")
              "A small smooth stone.")
      strip (Entity "feature" "the paper strip" #("strip")
              "A strip of paper from Fia's drawing things.")}
    :fixtures [picture patch tray board stone strip]
    :open-holders {patch "on" tray "on" board "on" picture "on"}
    :aliases {beni.id #("beni") salma.id #("salma") fia.id #("fia")}
    :answers {
      "where is fias picture" picture-place
      "where is the stone" stone-place
      "where is the paper strip" strip-place
      "what happened to the picture" ink-state
      "what is fias plan" plan-state
      "what did beni think" beni-state}
    :village v))

(setv common #("steady the picture with beni"
               "follow the blue line with fia"
               "lift the stone with beni"
               "trace the bird with fia"
               "compare the places with salma"))

(setv walkthroughs
  {"tray-end"
   (+ common #("choose the tray with fia"
               "measure the edge with salma"
               "set the picture across with beni"
               "weight the dry corner with salma"
               "leave the bird flat with fia"))
   "board-end"
   (+ common #("choose the board with fia"
               "fold the tab with fia"
               "lean the picture with beni"
               "tuck the tab with fia"
               "view the standing bird with salma"))})

(setv optional-walkthroughs
  {"tray-end"
   (+ common #("hear the birds story from fia"
               "hear about the blue from beni"
               "hear about work from salma"
               "ask about the painted door with fia"
               "discuss the paper strip with salma"
               "hear about the step from beni"
               "choose the tray with fia"
               "measure the edge with salma"
               "set the picture across with beni"
               "weight the dry corner with salma"
               "leave the bird flat with fia"))
   "board-end"
   (+ common #("choose the board with fia"
               "fold the tab with fia"
               "lean the picture with beni"
               "tuck the tab with fia"
               "hear the birds story from fia"
               "hear about the blue from beni"
               "hear about work from salma"
               "ask about the painted door with fia"
               "discuss the paper strip with salma"
               "hear about the step from beni"
               "view the standing bird with salma"))})

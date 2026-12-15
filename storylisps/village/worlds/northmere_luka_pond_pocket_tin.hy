"A red curve under a sheet on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "luka-pond-pocket-tin")
      luka (v.fact "luka-pond")
      orla (v.fact "orla-finn")
      home (v.fact "northmere-27-basin-edge")
      street (v.fact "basin-edge")
      grate "luka-tin-grate"
      stone "luka-tin-stone"
      sheet "luka-tin-sheet"
      lid "luka-tin-lid"
      bead "luka-tin-bead"
      tray "luka-tin-tray"
      card "luka-tin-card")

(assert (and (= (tin.one "owner") luka.id)
             (tin.allowed? "shift" luka.id)))
(assert (and (= (tin.attribute "shape") "oval")
             (= (tin.attribute "hue") "red")
             (= (tin.attribute "mark") "none")))
(assert (and (= (get luka.fields "pronouns") "he")
             (= (get orla.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("luka-pond-pocket-tin" "luka-pond" "orla-finn"
                     "northmere-27-basin-edge" "basin-edge"))

(defn tin-place [w]
  (if (in "lift-sheet" w.story)
    (at-item w tin.id)
    "A red edge shows under the sheet on the grate."))

(defn sheet-place [w]
  (if (in "lift-sheet" w.story)
    "The sheet is on the stone beside the grate."
    "The sheet is on the grate, over most of the red tin."))

(defn lid-place [w]
  (cond
    (in "seal-tin" w.story) "The lid is back on the tin."
    (in "open-tin" w.story) "The lid is on the stone beside the sheet."
    (in "lift-sheet" w.story) "The lid is on the tin."
    True "The sheet hides the lid."))

(defn luka-claim [w]
  (cond
    (in "predictions" w.story)
      "Before the lid came off, Luka said there would be a blue bead inside."
    (in "luka-claim" w.story)
      "Luka said he had left a red tin near the grate."
    True "Luka has not yet said whose tin he thinks it is."))

(defn orla-claim [w]
  (cond
    (in "compare" w.story)
      "Orla saw the blue bead and said she had been thinking of a different tin."
    (in "predictions" w.story)
      "Before the lid came off, Orla expected folded yellow paper, not a blue bead."
    (in "orla-claim" w.story)
      "Orla thought the red tin might be one a friend had lent her."
    True "Orla has not yet made a claim about the tin."))

(defn tin-contents [w]
  (cond
    (in "seal-tin" w.story)
      "They saw a blue bead inside before Luka closed the lid. The lid hides it now."
    (in "open-tin" w.story)
      "A blue bead is visible inside the open tin."
    True "The lid is still on; nobody has looked inside during this visit."))

(defn decision [w]
  (cond
    (in "hand-over" w.story)
      "Luka has the closed tin in his hand."
    (in "tray-shift" w.story)
      "Luka moved the open tin onto the tray; the blue bead is visible."
    (in "choose-hand" w.story)
      "They chose to have Luka take the tin, but he has not picked it up yet."
    (in "choose-wait" w.story)
      "They chose the tray, but the tin is still on the grate."
    (in "compare" w.story)
      "They have compared the bead with both guesses. They have not chosen where to leave the tin."
    True "They have not yet compared both guesses with what is inside."))

(defn card-place [w]
  (if (in "write-card" w.story)
    (at-item w card)
    "There is no written card on the tray yet."))

(setv story-type
  (connected-story
    "Luka and the Red Curve"
    street.id
    "A sheet of paper hits the drain grate on Basin Edge. A red curve shows underneath. Luka makes a grab for the sheet, but a gust folds it over again. Orla catches one corner with her boot. ‘That looks like the tin that belongs to my friend,’ she says. ‘Mine was red too,’ Luka says. The grate gaps are narrow, but there is a dark space below them."
    "Remove the sheet from the red tin, test the two claims, and decide what happens to it."
    {"hand-end" #("luka-has-tin"
                  "Luka holds the closed tin while Orla goes to check on the one she borrowed.")
     "wait-end" #("tin-on-tray"
                  "The open tin and the written card remain on the tray while Orla checks elsewhere.")}

    #((Beat "notice-flutter" "notice-flutter" luka.id
        "Luka keeps his hands back as the paper flaps. ‘I left my tin somewhere here,’ he says, bright and quick, then lowers his voice. ‘I don't want it to go down there.’ Orla moves her boot from one corner to the other. The red edge stays on the grate. She asks you to hold the sheet still before anyone reaches underneath."
        "Luka noticed the red edge and asked for help with the sheet."
        :pattern "catch the flutter with ?thing")

      (Beat "lift-sheet" "lift-sheet" luka.id
        "You catch the sheet as it rises and lift it clear. Under it is a small red tin with a dull surface, oval and plain. You set the sheet on a flat stone beside the grate. Luka reaches toward the tin, then stops when Orla says, ‘Wait. The one I borrowed looked like that.’ The tin remains on the grate, with its lid shut."
        "The visitor moved the sheet from the grate to the stone."
        :after #("notice-flutter")
        :reveal #(#(sheet stone))
        :pattern "lift the sheet with ?thing")

      (Beat "luka-claim" "hear-luka-claim" luka.id
        "‘I had my tin out here,’ Luka says. ‘I set it down while I fixed my boot, and then the paper came over it.’ He points to the grate, not to the tin itself. ‘I thought I'd put it in my pocket. I didn't check.’ He wants to pick it up, but Orla is still looking at the plain lid."
        "Luka said he had left his tin near the grate."
        :after #("lift-sheet")
        :pattern "hear the first claim from ?thing")

      (Beat "orla-claim" "hear-orla-claim" orla.id
        "Orla bends to look without touching the tin. ‘A friend lent me a red tin. I remember a plain lid, and I was near this drain. I thought I'd lost it.’ She looks at Luka. ‘I don't want to take yours by mistake. But I don't want to leave the tin my friend lent me behind, either.’ Luka folds his arms and gives her room."
        "Orla said the tin looked like one a friend had lent her."
        :after #("luka-claim")
        :pattern "hear the other claim from ?thing")

      (Beat "predictions" "gather-predictions" luka.id
        "You ask what each expects to find inside before the lid comes off. Luka says, ‘A blue bead. Just one. I put it there because it kept rolling out of my pocket.’ Orla thinks a moment. ‘Folded yellow paper in the one I borrowed,’ she says. Neither answer changes the outside of the tin. Luka keeps his hand beside it, not on it."
        "Luka predicted a blue bead and Orla predicted folded yellow paper."
        :after #("orla-claim")
        :pattern "gather the guesses with ?thing")

      (Beat "open-tin" "open-tin" luka.id
        "At your suggestion, Luka holds the tin steady on the grate and works the lid loose. It comes away with a small click. He puts the lid on the stone beside the sheet. One blue bead sits inside the tin; no yellow paper is visible. Orla leans closer. ‘Oh,’ she says softly. Luka's hand stays beside the open tin."
        "Luka removed the lid, making the blue bead visible."
        :after #("predictions")
        :reveal #(#(lid stone))
        :pattern "open the tin with ?thing")

      (Beat "compare" "compare-guesses" orla.id
        "Orla looks from the bead to the stone. ‘I was sure it was the one I'd borrowed. I was wrong about the paper.’ Luka smiles, then waits. Orla says she may have left the tin her friend lent her somewhere else. The bead fits Luka's answer, though seeing one bead is not the same as seeing where every red tin has been. She asks what he would like to do."
        "Orla recognized that her guess did not fit the bead."
        :after #("open-tin")
        :pattern "compare the guesses with ?thing")

      (Beat "choose-hand" "choose-hand" luka.id
        "Luka wants to close the tin and keep it with him. ‘That bead is the one I was looking for,’ he says. Orla agrees that his answer fits what they found; she will look for the tin she borrowed elsewhere. You agree to help with the lid. The tin is still open on the grate, and Luka has not lifted it."
        "They chose for Luka to keep the tin; it has not moved."
        :after #("compare")
        :group "tin-destination"
        :pattern "choose lukas hand with ?thing")

      (Beat "seal-tin" "seal-tin" luka.id
        "You hold the paper still on the stone while Luka takes the lid from beside it. He lines up the edges, presses gently, and hears the click again. The blue bead disappears under the lid. ‘Now it can't roll out when I lift it,’ he says. The closed tin is still on the grate; his hand is beside it."
        "Luka put the lid back on the tin."
        :after #("choose-hand")
        :reveal #(#(lid tin.id))
        :pattern "close the lid with ?thing")

      (Beat "hand-over" "hand-over" luka.id
        "Luka curls his fingers around the closed tin and lifts it from the grate. A little dust remains where it stood. He keeps the tin in his hand rather than putting it in the pocket he thought he had used before. ‘I'll know where it is this time,’ he says. Orla steps back from the grate and lets the sheet lie on the stone."
        "Luka lifted and now holds his tin."
        :after #("seal-tin")
        :reveal #(#(tin.id luka.id))
        :pattern "recover the tin with ?thing")

      (Beat "hand-end" "finish-hand" luka.id
        "Luka turns the tin once in his hand, listening to the bead move. ‘There you are,’ he says, with a quick smile. Orla points along the street. She remembers stopping somewhere else with the tin her friend lent her and wants to check there. ‘I'm glad I didn't just pick this one up,’ she says. Luka gives her a small wave."
        "Luka kept the closed tin while Orla remembered another place to check."
        :after #("hand-over")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-wait" "choose-wait" luka.id
        "Luka looks at the open tin, then at Orla. ‘Could we leave it where we can both see it for a little while?’ he asks. He wants her to have time to think before he takes it away. Orla points to a shallow tray beside the stone. You agree. Nothing has been moved yet; the tin remains open on the grate."
        "They chose to leave the tin on the tray; it has not moved."
        :after #("compare")
        :group "tin-destination"
        :pattern "choose the waiting tray with ?thing")

      (Beat "tray-shift" "tray-shift" luka.id
        "You steady the tray while Luka lifts the open tin from the grate and sets it in the middle. The bead rolls a little, then rests against the side. ‘There,’ he says. ‘We can see it without it being over the gaps.’ Orla watches the bead settle. The lid stays on the stone beside the sheet; the tin is open."
        "Luka moved the open tin from the grate onto the tray."
        :after #("choose-wait")
        :reveal #(#(tin.id tray))
        :pattern "steady the tray with ?thing")

      (Beat "write-card" "write-card" orla.id
        "Orla takes a small card from her pocket and offers it to you. You write ‘Blue bead inside’ and set the card on the tray beside the tin. ‘That says what we saw,’ Orla says. ‘It doesn't say where the other tin is.’ Luka reads the words and nods. The bead remains visible in the open tin."
        "The visitor wrote a card and placed it on the tray."
        :after #("tray-shift")
        :reveal #(#(card tray))
        :pattern "write the card with ?thing")

      (Beat "wait-end" "finish-wait" orla.id
        "Orla stays beside the tray with Luka. ‘I can think here for a moment,’ she says. Then she remembers another place to look for the borrowed tin. Luka leaves his tin open on the tray while she makes ready to check, and the card stays beside it. The sheet gives a dry little rustle on the stone."
        "The open tin and card stayed on the tray while Orla prepared to check elsewhere."
        :after #("write-card")
        :pattern "finish the tray plan with ?thing")

      (Beat "wind-memory" "hear-wind-memory" luka.id
        "‘When the sheet came over, I thought it was going straight down the drain,’ Luka says. He holds two fingers apart to show the gap he saw. ‘I made a grab for the paper, not the tin, but the wind got there first.’ He laughs at his own quick hands. The sound of the sheet against the grate had made the red edge easy to miss."
        "Luka described his first attempt to catch the sheet."
        :after #("notice-flutter")
        :pattern "ask ?thing about the flutter")

      (Beat "shape-memory" "hear-shape-memory" luka.id
        "Luka draws an oval in the air. ‘When we lifted the sheet, I saw the shape before I saw the lid,’ he says. ‘Mine is round at the ends like that.’ He pauses. ‘But Orla's friend could have one that shape too.’ He is pleased to be asked, and just as pleased not to have to pretend the shape settles everything."
        "Luka described the shape he saw when the sheet was lifted."
        :after #("lift-sheet")
        :pattern "ask ?thing about the shape")

      (Beat "orla-memory" "hear-orla-memory" orla.id
        "‘My friend let me use the other tin for a folded bit of paper,’ Orla says. ‘I remember the red, not a name on the lid. I saw this one from a little way off and thought I'd found it.’ She rubs a thumb against her sleeve. ‘I should have said I thought so, not that I knew.’"
        "Orla explained why she first thought of the borrowed tin."
        :after #("orla-claim")
        :pattern "ask ?thing about the borrowed tin")

      (Beat "bead-memory" "hear-bead-memory" luka.id
        "Luka describes the bead he named before the tin was opened. ‘It kept getting away from me. I'd put it on a flat bit and it would find a slope.’ He tips his palm and follows an imagined roll with one finger. ‘So I put it in the tin.’ His account is of what he did earlier, not another look inside."
        "Luka described why he had put a bead in his tin."
        :after #("predictions")
        :pattern "ask ?thing about the bead")

      (Beat "mistake-memory" "hear-mistake-memory" orla.id
        "‘The outside sent me the wrong way,’ Orla says. ‘I saw a red curve and filled in the rest before I had a good look.’ She remembers expecting yellow paper and seeing a blue bead instead. ‘A plain lid didn't help me tell the tins apart. Asking first gave me a chance to notice my mistake.’"
        "Orla described how her first thought changed."
        :after #("compare")
        :pattern "ask ?thing about her mistake")

      (Beat "grate-memory" "hear-grate-memory" luka.id
        "Luka points out the narrow gaps he noticed under the tin when the sheet came off. ‘I could see dark below, but I couldn't see the bottom,’ he says. ‘That's why I didn't want to push it about while the paper was flapping.’ He pats his pocket, then smiles at you. He is talking about the earlier reach, not taking the tin now."
        "Luka explained why the gaps made him pause."
        :after #("lift-sheet")
        :pattern "ask ?thing about the gaps"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {luka.id street.id orla.id street.id}
    :props {tin.id grate
            grate street.id
            stone street.id
            sheet grate
            lid tin.id
            bead tin.id
            tray street.id
            card None}
    :local {grate (Entity "feature" "the drain grate" #("grate")
                    "A drain grate with narrow gaps beside the public path.")
            stone (Entity "feature" "the flat stone" #("stone")
                    "A flat stone beside the grate.")
            sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                    "A light sheet of paper.")
            lid (Entity "feature" "the tin lid" #("lid")
                  "The plain lid of the red tin.")
            bead (Entity "feature" "the blue bead" #("bead")
                   "One small blue bead.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the stone.")
            card (Entity "feature" "the written card" #("card")
                   "A card with the words ‘Blue bead inside’.")}
    :details {street.id "Basin Edge is a paved public street. A drain grate lies beside the path."
              home.id "A family home on Basin Edge."
              tin.id "A small red oval tin with a dull surface, a plain face and no mark."}
    :aliases {luka.id #("luka")
              orla.id #("orla")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id grate stone sheet lid bead tray card]
    :open-holders {grate "on" stone "on" tin.id "in" tray "on"}
    :holder-covers {grate sheet tin.id lid}
    :answers {"where is the tin" tin-place
              "where is the sheet" sheet-place
              "where is the lid" lid-place
              "what did luka say" luka-claim
              "what did orla say" orla-claim
              "what is in the tin" tin-contents
              "what have they decided" decision
              "where is the card" card-place}
    :village v))

(setv common
  #("catch the flutter with luka"
    "lift the sheet with luka"
    "hear the first claim from luka"
    "hear the other claim from orla"
    "gather the guesses with luka"
    "open the tin with luka"
    "compare the guesses with orla"))

(setv walkthroughs
  {"hand-end"
   (+ common #("choose lukas hand with luka"
               "close the lid with luka"
               "recover the tin with luka"
               "finish the hand plan with luka"))
   "wait-end"
   (+ common #("choose the waiting tray with luka"
               "steady the tray with luka"
               "write the card with orla"
               "finish the tray plan with orla"))})

(setv optional-common
  (+ common #("ask luka about the flutter"
              "ask luka about the shape"
              "ask orla about the borrowed tin"
              "ask luka about the bead"
              "ask orla about her mistake"
              "ask luka about the gaps")))

(setv optional-walkthroughs
  {"hand-end"
   (+ optional-common #("choose lukas hand with luka"
                        "close the lid with luka"
                        "recover the tin with luka"
                        "finish the hand plan with luka"))
   "wait-end"
   (+ optional-common #("choose the waiting tray with luka"
                        "steady the tray with luka"
                        "write the card with orla"
                        "finish the tray plan with orla"))})

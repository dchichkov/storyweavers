"Two colors for a folded surprise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "market-repair-shed-brass-tray-sorting-scoop")
      shed (v.fact "market-repair-shed")
      tray (v.fact "market-repair-shed-brass-tray")
      road (v.fact "market-walk")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      reem (v.fact "reem-moss")
      avenue "east-avenue"
      patch "folded-surprise-patch"
      mat "folded-surprise-mat"
      bowl "folded-surprise-bowl"
      board "folded-surprise-board"
      strip "folded-surprise-strip"
      red "folded-surprise-red"
      gray "folded-surprise-gray"
      card "folded-surprise-card")

(assert (and (= (scoop.attribute "base") "wood")
             (= (scoop.one "owner") shed.id)))
(assert (and (= (scoop.one "kept-at") tray.id)
             (scoop.allowed? "shift" enzo.id)
             (scoop.allowed? "lend" enzo.id)))
(assert (and (= (get shed.fields "access") "staff")
             (= (get tray.fields "access") "staff")))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))
(assert (in avenue (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("market-repair-shed-brass-tray-sorting-scoop"
                     "market-repair-shed"
                     "market-repair-shed-brass-tray"
                     "market-walk"
                     "enzo-lane"
                     "ciro-lane"
                     "reem-moss"))

(defn red-place [w] (at-item w red))
(defn gray-place [w] (at-item w gray))
(defn scoop-place [w] (at-item w scoop.id))
(defn card-place [w] (at-item w card))

(defn plan-state [w]
  (cond
    (in "paper-gray" w.story)
      "The red tile is on the board and the gray circle is on the paper strip beside it."
    (in "paper-red" w.story)
      "The red tile is on the board. The gray circle has not yet been guided onto the strip."
    (in "make-strip" w.story)
      "The paper strip is on the board. The two samples have not yet been placed there."
    (in "scoop-gray" w.story)
      "The red tile is in the bowl and the gray circle is on the board."
    (in "scoop-red" w.story)
      "The red tile is in the bowl. The gray circle is still on the mat."
    (in "fetch-scoop" w.story)
      "Enzo has brought out the scoop. The samples have not yet been sorted with it."
    (in "choose-paper" w.story)
      "Ciro chose a paper guide. The samples have not moved for that plan yet."
    (in "choose-scoop" w.story)
      "Ciro chose the scoop. Enzo has not brought it out yet."
    (in "compare" w.story)
      "Ciro can choose the scoop or a paper guide. Neither plan has been chosen."
    True
      "Ciro has not yet chosen a way to arrange the samples."))

(defn enzo-knows [w]
  (cond
    (in "clues" w.story)
      "Ciro told Enzo that the red square and gray circle are samples for a picture. Enzo has not seen the picture."
    (in "spill" w.story)
      "Enzo saw the red square and gray circle fall. Ciro has not yet explained what he wants done with them."
    True
      "Enzo has seen the folded card and a red corner, but Ciro has not shown him the picture."))

(defn surprise-state [w]
  (cond
    (or (in "scoop-end" w.story) (in "paper-end" w.story))
      "Reem opened the card and saw Ciro's picture of a boat. Enzo stayed on Market Walk."
    (or (in "scoop-pack" w.story) (in "paper-pack" w.story))
      "Ciro gave you the folded card for Reem. Its picture is still a surprise to her."
    True
      "Ciro is keeping the picture in his folded card for Reem. She has not seen it."))

(setv story-type
  (connected-story
    "Ciro's Two Colors and the Folded Boat"
    road.id
    "A red corner slips out of Ciro's folded card. He catches the fold against his coat, but something hard clicks inside. Enzo, beside him on Market Walk, reaches out and then stops. ‘Do you need a hand?’ Ciro looks toward East Avenue, where Reem is waiting. ‘Yes. But please don't show her the picture yet.’"
    "Help Ciro deal with the loose samples, then carry his folded card to Reem."
    {"scoop-end" #("samples-sorted"
                    "Back on Market Walk, the red tile is in the bowl and the gray circle is on the board.")
     "paper-end" #("samples-paired"
                    "Back on Market Walk, the red tile and gray circle are together on the board, with the circle on the paper strip.")}
    #(
      (Beat "opening" "hear-slip" ciro.id
        "Ciro holds the card by its folded edge. A red corner has caught between the two sides, and he is trying not to bend it. ‘It's for Reem,’ he says quietly. ‘I want her to see the picture first. The little pieces aren't the surprise, but I need them for choosing colors.’ He keeps the card turned toward his coat."
        "Ciro wants Reem to see his picture first."
        :pattern "ask ?thing what slipped")

      (Beat "need" "hear-need" enzo.id
        "Enzo keeps his hands in his pockets. ‘I can help, but I don't know what needs doing,’ he says, his voice bright even as he steps back from the card. ‘You don't have to tell me what the picture is. Are the pieces meant to stay together, or do you want them apart?’ Ciro looks down at the fold instead of answering at once."
        "Enzo needs to know what Ciro wants done with the pieces."
        :after #("opening")
        :pattern "ask ?thing what he needs")

      (Beat "spill" "try-fold" ciro.id
        "Ciro tries to catch both pieces by pressing the card shut. The red square slips out first. The gray circle follows it, hits the paving with a sharp clack and rolls toward the mat. ‘Oh! I thought the fold would hold them.’ He still has the card; the two samples have fallen onto the clear patch beside it. Enzo bends to watch the circle."
        "Ciro's attempt to close the fold spilled both samples."
        :after #("need")
        :reveal #(#(red patch) #(gray patch))
        :pattern "try the fold with ?thing")

      (Beat "study-red" "study-color" red
        "You crouch beside the red square. Its surface is dull, and one corner has a little gray mark from the fold. It is a small wooden sample, not part of the card. Ciro follows your finger with his eyes. ‘That was the red I wanted to try,’ he says. ‘I can tell it from the other one without seeing the picture.’"
        "You identified the red square as a separate color sample."
        :after #("spill")
        :pattern "study ?thing in the light")

      (Beat "stop-gray" "stop-rolling" gray
        "You stop the gray circle with the side of your hand and slide it onto the mat. It rocks once, then settles flat. Ciro lets out a breath. ‘I thought it would go right past us.’ The red square is still on the patch, while the folded card remains in his hand. Enzo watches the circle rather than reaching for it."
        "You stopped the gray circle on the mat."
        :after #("spill")
        :reveal #(#(gray mat))
        :pattern "stop ?thing at the mat")

      (Beat "clues" "agree-clues" ciro.id
        "Ciro holds the card closed and points to each sample in turn. ‘The square is red. The circle is gray. They're for a picture, and I want to keep them so I can use the colors again.’ Enzo nods. ‘That helps. I don't need to see the picture to move those.’ Ciro smiles, still keeping its folded sides together."
        "Ciro gave Enzo the colors and shapes without showing the picture."
        :after #("study-red" "stop-gray")
        :pattern "agree on the clues with ?thing")

      (Beat "compare" "compare-ways" enzo.id
        "Enzo sets a small bowl beside the board. ‘I can bring the sorting scoop out. You could use it to move the red square into the bowl, then move the circle onto the board.’ Ciro touches a spare strip of paper. ‘Or we could fold this into a guide and keep both samples together on the board.’ He considers the two, without moving either sample."
        "Enzo and Ciro offered a scoop sort or a paper guide."
        :after #("clues")
        :pattern "compare the ways with ?thing")

      (Beat "choose-scoop" "choose-scoop" ciro.id
        "‘The scoop,’ Ciro says. ‘I'd like the colors apart for now. Then I can find the red one quickly when I want it.’ He points to the bowl and the board, but leaves the pieces where they are. Enzo turns toward the shed. ‘I can bring it out and lend it for this little job,’ he says. ‘The round edge should suit the circle.’"
        "Ciro chose to sort the samples apart with the scoop."
        :after #("compare")
        :group "sample-choice"
        :pattern "choose the scoop with ?thing")

      (Beat "fetch-scoop" "fetch-scoop" enzo.id
        "Enzo goes into the shed and comes back with the small sorting scoop from the Brass Tray shelf. He rests it on the mat and offers you its handle for the job. Its wood is red and dull, with gray trim and a round edge. ‘It's light,’ he says. ‘Try the square first. I'll keep the bowl steady while you work.’"
        "Enzo brought out and lent the sorting scoop for this job."
        :after #("choose-scoop")
        :reveal #(#(scoop.id mat))
        :pattern "bring the sorting scoop with ?thing")

      (Beat "scoop-red" "scoop-square" scoop.id
        "You ease the round edge beneath the red square. For a moment the square catches on the paving; a smaller push gets it onto the scoop. Enzo holds the bowl while you tip the sample into it. It lands with a dry little tap. You return the scoop to the mat. ‘One color where I can find it,’ Ciro says."
        "You used the scoop to move the red square into the bowl."
        :after #("fetch-scoop")
        :reveal #(#(red bowl))
        :pattern "lift the square with ?thing")

      (Beat "scoop-gray" "scoop-disk" scoop.id
        "You turn the scoop sideways and guide the gray circle from the mat onto the board. It rolls a little, but the round edge follows it without catching. Enzo steadies the board with one hand. You leave the scoop resting on the mat again. The circle lies flat on the board, apart from the red square in the bowl. Ciro grins at the tidy gap."
        "You guided the gray circle onto the board with the scoop."
        :after #("scoop-red")
        :reveal #(#(gray board))
        :pattern "guide the disk with ?thing")

      (Beat "scoop-pack" "receive-scoop-card" ciro.id
        "Ciro checks the two places where the samples now rest. Then he holds out the folded card, keeping its picture inside. ‘Would you take this to Reem? She's waiting at the East Avenue corner. You can tell her I sorted the colors, but not what I drew.’ You accept the card. Enzo stays beside the bowl and board on Market Walk."
        "Ciro gave you the folded card after the scoop sort."
        :after #("scoop-gray")
        :reveal #(#(card "pack"))
        :pattern "receive the sorted card from ?thing")

      (Beat "scoop-end" "deliver-sorted" reem.id
        "Reem takes the card and opens it carefully. A boat with a red sail crosses gray water. ‘Ciro made this?’ she asks, and her soft voice rises. ‘Please tell him I want to show it to him from here.’ She holds the picture up toward Market Walk, though the bend hides him from view. The card stays in her hand."
        "Reem received and opened Ciro's boat picture."
        :after #("scoop-pack")
        :carry #(card)
        :reveal #(#(card reem.id))
        :pattern "deliver the sorted card to ?thing")

      (Beat "choose-paper" "choose-paper" ciro.id
        "‘The paper guide,’ Ciro says. ‘I'd rather see the colors next to each other. That may give me an idea for another picture.’ He holds the spare strip between his fingers, but has not folded it or moved either sample. Enzo looks at the board. ‘Then we need an edge that will stop the circle from running off again,’ he says."
        "Ciro chose a paper guide so the samples can stay together."
        :after #("compare")
        :group "sample-choice"
        :pattern "choose the paper with ?thing")

      (Beat "make-strip" "fold-guide" ciro.id
        "Ciro gives you the spare paper. Together you fold a long edge upward, pressing the crease with your thumbs. You place the strip on the board, with its raised edge facing the mat. Ciro taps the edge lightly. ‘A little wall for a little circle.’ The samples remain on the patch and mat; the guide is ready for them."
        "You and Ciro made a paper guide on the board."
        :after #("choose-paper")
        :reveal #(#(strip board))
        :pattern "fold a guide with ?thing")

      (Beat "paper-red" "slide-square" red
        "You slide the red square from the patch onto the board. It goes straight across the smooth surface and stops beside the paper guide. Ciro leans close, taking care to keep the card folded. ‘There. I can see the red without picking it up.’ Enzo moves his hand away from the board so there is room for the gray circle."
        "You placed the red square on the board beside the guide."
        :after #("make-strip")
        :reveal #(#(red board))
        :pattern "slide ?thing onto the board")

      (Beat "paper-gray" "roll-disk" gray
        "You give the gray circle a gentle push from the mat. It rolls onto the paper strip, meets the raised fold and falls flat beside the red square. Ciro laughs at the small sound. ‘The wall works.’ Enzo looks along the edge and nods. The two colors remain together on the board, with the paper under the circle."
        "You rolled the gray circle onto the paper guide beside the red square."
        :after #("paper-red")
        :reveal #(#(gray strip))
        :pattern "roll ?thing along the guide")

      (Beat "paper-pack" "receive-paired-card" ciro.id
        "Ciro looks from the red square to the gray circle. ‘They do look good together. I'll leave them there while I think about the next picture.’ He gives you the folded card for Reem, asking you not to open it on the way. ‘She's at the East Avenue corner.’ Enzo stays to watch the board while you carry the card."
        "Ciro gave you the folded card after the samples were paired."
        :after #("paper-gray")
        :reveal #(#(card "pack"))
        :pattern "receive the paired card from ?thing")

      (Beat "paper-end" "deliver-paired" reem.id
        "Reem takes the folded card in both hands. Inside is a boat with a red sail on gray water. She smiles at the colors. ‘He's put the little boat right in the middle. I like that.’ She turns the card toward the light, then folds it gently again. ‘Will you tell Ciro I'm keeping this?’ The card stays in her hand."
        "Reem received and opened Ciro's boat picture."
        :after #("paper-pack")
        :carry #(card)
        :reveal #(#(card reem.id))
        :pattern "deliver the paired card to ?thing")

      (Beat "scoop-detail" "discuss-tool" enzo.id
        "Enzo describes the sorting scoop with his hands: small, light, and rounded at the edge. ‘It lives at the Brass Tray in the shed. I can shift it and lend it,’ he says. ‘A scoop is useful when you want to lift a small piece without pinching its corners. A paper guide does a different job: it gives a rolling piece an edge to meet.’"
        "Enzo explained the two tools without moving either one."
        :after #("clues")
        :pattern "ask ?thing about the tools")

      (Beat "reem-waits" "speak-waiting" reem.id
        "Reem waits at the East Avenue corner, looking toward the bend in Market Walk. ‘Ciro asked me to wait here for a card,’ she says. ‘He had that look as if he knew something I didn't. I won't ask you to spoil it.’ She smiles and folds her hands. ‘I can wait. Tell him there's no need to hurry for me.’"
        "Reem is happy to wait for Ciro's card without hearing its secret."
        :pattern "ask ?thing about waiting")

      (Beat "color-detail" "discuss-colors" ciro.id
        "‘I was trying those two colors beside each other,’ Ciro says. ‘The red is bright, and the gray lets it stand out. The pieces are only samples; the picture is on the card.’ He keeps his voice low enough that someone at the next corner would not hear. ‘I might use the same colors again, so I don't want to lose either sample.’"
        "Ciro explained why he wants to keep the color samples."
        :after #("clues")
        :pattern "ask ?thing about the colors")
      )
    :rooms [road.id avenue shed.id tray.id]
    :closed [shed.id tray.id]
    :cast {enzo.id road.id ciro.id road.id reem.id avenue}
    :props {scoop.id tray.id
            patch road.id
            mat road.id
            bowl road.id
            board road.id
            strip None
            red ciro.id
            gray ciro.id
            card ciro.id}
    :local {
      patch (Entity "feature" "clear patch" #("patch")
              "A clear patch of paving beside the mat.")
      mat (Entity "feature" "small mat" #("mat")
            "A small mat spread beside the patch.")
      bowl (Entity "feature" "small bowl" #("bowl")
             "A shallow bowl with room for a small wooden sample.")
      board (Entity "feature" "flat board" #("board")
              "A flat board beside the mat, with room for the two samples.")
      strip (Entity "feature" "paper guide" #("guide" "strip")
              "A strip of paper with one long edge folded upward.")
      red (Entity "feature" "red tile" #("red tile" "red square")
            "A small dull red wooden square.")
      gray (Entity "feature" "gray disk" #("gray disk" "disk")
             "A small gray wooden circle with a round edge.")
      card (Entity "item" "folded card" #("card")
             "A folded card. Its picture is on the inside.")}
    :details {road.id "The paved walk bends toward East Avenue. The shed stands beside it."
              avenue "East Avenue meets Market Walk at the corner."
              shed.id "The wooden repair shed is closed to visitors."
              tray.id "The Brass Tray is a sorting place inside the shed."
              scoop.id "A small, light wooden scoop with a dull red face, gray trim and a round edge."
              enzo.id "Enzo has a quick smile and a bright voice."
              ciro.id "Ciro speaks quietly and watches the small pieces closely."
              reem.id "Reem has a soft voice and a quick smile."}
    :aliases {enzo.id #("enzo")
              ciro.id #("ciro")
              reem.id #("reem")
              scoop.id #("scoop" "sorting scoop")}
    :fixtures [scoop.id patch mat bowl board strip red gray]
    :open-holders {patch "on" mat "on" bowl "in" board "on" strip "on"}
    :answers {"where is the red tile" red-place
              "where is the gray disk" gray-place
              "where is the sorting scoop" scoop-place
              "where is the card" card-place
              "what is the plan" plan-state
              "what does enzo know" enzo-knows
              "what is the surprise" surprise-state}
    :village v))

(setv common-start
  #("ask ciro what slipped"
    "ask enzo what he needs"
    "where is the red tile"
    "where is the gray disk"
    "try the fold with ciro"
    "where is the red tile"
    "where is the gray disk"
    "study red tile in the light"
    "stop gray disk at the mat"
    "where is the gray disk"
    "agree on the clues with ciro"
    "what does enzo know"
    "compare the ways with enzo"
    "what is the plan"))

(setv scoop-route
  #("choose the scoop with ciro"
    "what is the plan"
    "where is the sorting scoop"
    "bring the sorting scoop with enzo"
    "where is the sorting scoop"
    "where is the red tile"
    "lift the square with sorting scoop"
    "where is the red tile"
    "where is the gray disk"
    "guide the disk with sorting scoop"
    "where is the gray disk"
    "where is the card"
    "receive the sorted card from ciro"
    "where is the card"
    "go to east avenue"
    "deliver the sorted card to reem"))

(setv paper-route
  #("choose the paper with ciro"
    "what is the plan"
    "fold a guide with ciro"
    "where is the red tile"
    "slide red tile onto the board"
    "where is the red tile"
    "where is the gray disk"
    "roll gray disk along the guide"
    "where is the gray disk"
    "where is the card"
    "receive the paired card from ciro"
    "where is the card"
    "go to east avenue"
    "deliver the paired card to reem"))

(setv walkthroughs
  {"scoop-end" (+ common-start scoop-route)
   "paper-end" (+ common-start paper-route)})

(setv optional-start
  #("ask ciro what slipped"
    "go to east avenue"
    "ask reem about waiting"
    "go to market walk"
    "ask enzo what he needs"
    "where is the red tile"
    "try the fold with ciro"
    "where is the red tile"
    "study red tile in the light"
    "where is the gray disk"
    "stop gray disk at the mat"
    "where is the gray disk"
    "agree on the clues with ciro"
    "ask enzo about the tools"
    "ask ciro about the colors"
    "what does enzo know"
    "what is the surprise"
    "compare the ways with enzo"
    "what is the plan"))

(setv optional-walkthroughs
  {"scoop-end" (+ optional-start scoop-route)
   "paper-end" (+ optional-start paper-route)})

"A paper corner and Step's hay basket."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "northmere-step-hay-basket")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      step (v.fact "northmere-step")
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      road (v.fact "basin-edge"))

(assert (= (basket.one "owner") orla.id))
(assert (basket.allowed? "lend" orla.id))
(assert (= (basket.attribute "base") "reed"))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (= (get step.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (in road.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("northmere-step-hay-basket" "orla-finn" "asha-finn"
                     "northmere-step" "northmere-25-dock-leaf"
                     "dock-leaf" "basin-edge")
      table "hay-corner-table"
      patch "hay-corner-patch"
      bundle "hay-corner-bundle"
      cloth "hay-corner-cloth"
      stone "hay-corner-stone"
      sheet "hay-corner-sheet"
      marker "hay-corner-marker")

(defn basket-place [w]
  (at-item w basket.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn cloth-place [w]
  (at-item w cloth))

(defn loan-state [w]
  (cond
    (in "extend-agree" w.story)
      "Orla agreed that Asha can keep the basket until the sheet is ready. She will get it afterward."
    (in "return-choice" w.story)
      "Asha has chosen to return the basket. Orla has not agreed to a longer loan."
    (in "extend-choice" w.story)
      "Asha wants to ask for more time. Orla has not agreed yet."
    (in "meet-orla" w.story)
      "Orla lent the basket to Asha, but wants it back for Step's hay. No longer loan has been agreed."
    True
      "Asha says Orla lent her the basket. The visitor has not yet spoken to Orla about when she needs it."))

(defn fall-state [w]
  (cond
    (in "rescue-sheet" w.story)
      "Asha's sheet fell beside the curb. The visitor picked it up; it is no longer on the patch."
    (in "rim-test" w.story)
      "Asha tried the rim, and the sheet fell onto the patch beside the curb."
    True
      "Asha has not tried resting the sheet on the basket's rim."))

(defn plan-state [w]
  (cond
    (in "return-finish" w.story)
      "The sheet is held on the cloth by the stone. Orla has the basket."
    (in "extend-finish" w.story)
      "The sheet is in the basket with the marker on it. Asha can finish before Orla takes the basket."
    (in "return-paper" w.story)
      "The sheet is on the cloth, beside the stone. Orla has the basket."
    (in "extend-marker" w.story)
      "The sheet is in the basket with the marker on it."
    (in "extend-paper" w.story)
      "The sheet is in the basket; the marker is not on it yet."
    (in "return-weight" w.story)
      "The stone is on the cloth, but the sheet is still separate."
    (in "return-spread" w.story)
      "The cloth is spread on the table, but the sheet is still separate."
    (in "return-choice" w.story)
      "Asha chose the cloth. She has not yet set the sheet on it."
    (in "extend-choice" w.story)
      "Asha wants more time with the basket. The sheet is still separate."
    True
      "Asha has not settled where to finish the sheet."))

(setv story-type
  (connected-story
    "A Corner of Paper for Step"
    street.id
    "A corner of paper sticks out of Step's hay basket in Asha's arms. From the bend, Orla calls, ‘I'll need that back for Step!’ Then she is out of sight along Basin Edge. Asha looks at the paper, the little table, and the way after her. ‘I haven't finished,’ she says. ‘Could you catch her for me?’"
    "Help Asha finish her sheet while Orla gets a clear answer about Step's basket."
    {"return-finish" #("basket-returned"
                       "Orla holds Step's basket while Asha works at the cloth-covered table.")
     "extend-finish" #("loan-extended"
                       "Asha's sheet rests in Step's basket for the agreed extra time.")}

    #((Beat "hear-asha" "hear-asha" asha.id
       "Asha turns the basket toward you. A clean sheet lies inside, its corner above the round rim. ‘I asked Mum to lend it to me. I thought it would keep my street sign flat while I made the last mark.’ She glances toward the bend. ‘Step needs hay, I know. I just didn't think she'd want the basket yet.’"
       "Asha asked the visitor to speak to Orla."
       :pattern "hear the trouble from ?thing")

      (Beat "meet-orla" "meet-orla" orla.id
       "You find Orla on Basin Edge. She listens, then gives a quick smile. ‘I lent Asha Step's basket for her sign. I need it for hay soon, though. Let me see how much she has left.’ Orla walks ahead toward Dock Leaf; her boots sound on the paving. The bend kept Asha from showing her the paper from here."
       "Orla came back toward Asha to see the unfinished sheet."
       :after #("hear-asha")
       :reveal #(#(orla.id street.id))
       :pattern "tell ?thing about the sheet")

      (Beat "rim-test" "rim-test" asha.id
       "Asha lifts the sheet and rests an edge on the basket's rim. ‘See? I can mark it like this.’ The paper bends, a breeze catches the loose corner, and the sheet slips onto a patch beside the curb. Asha's face goes red. ‘Oh. I thought the rim was wider.’ Orla reaches toward the paper, but you are nearer."
       "Asha's rim test sent the sheet onto the patch."
       :after #("meet-orla")
       :reveal #(#(sheet patch))
       :pattern "watch the rim test with ?thing")

      (Beat "rescue-sheet" "rescue-sheet" sheet
       "You lift the sheet by its dry edge before the breeze can turn it over. Asha clears a place on the little table, and you set the paper there. The last line is still blank; the rest is easy to read. ‘Thank you,’ she says. ‘I was going to put my hand right across the words.’ Orla looks at the bare corner."
       "The visitor moved the sheet from the patch to the table."
       :after #("rim-test")
       :reveal #(#(sheet table))
       :pattern "rescue ?thing from the curb")

      (Beat "discuss-orla" "discuss-orla" orla.id
       "Orla bends to see the sheet. ‘One mark, is it? I thought you were still making the whole sign.’ Asha says she also needs to keep it flat while the mark dries. Orla looks at the basket in Asha's arms. ‘I do want it for Step. But I can hear what you need before we settle it.’"
       "Orla learned that Asha has one mark left to make."
       :after #("rescue-sheet")
       :pattern "show the last line to ?thing")

      (Beat "compare-asha" "compare-asha" asha.id
       "Asha touches the folded cloth beside the paper. ‘I could give the basket back now and use this, if we can stop the cloth moving.’ She points into the basket. ‘Or I could ask Mum for a little longer and use the bottom, not the rim.’ Orla waits for Asha to choose what to ask; neither plan has moved anything."
       "Asha offered two ways to finish the sign."
       :after #("discuss-orla")
       :pattern "weigh the two plans with ?thing")

      (Beat "return-choice" "return-choice" asha.id
       "‘I'll give it back now,’ Asha says. She looks at the folded cloth and the small stone on the table. ‘We can make a place for the sheet with those.’ Orla holds out a hand, but Asha does not pass the basket yet. The sheet stays on the table while you make room for the exchange."
       "Asha chose to return the basket and use the cloth."
       :after #("compare-asha") :group "basket-plan"
       :pattern "choose the cloth with ?thing")

      (Beat "return-basket" "return-basket" orla.id
       "At your nod, Asha passes the empty basket to Orla. Orla takes it by its firm grip and holds it at her side. The reed base smells a little of wood. ‘I'll take this in for Step after we've got your paper settled,’ she says. Asha opens and closes her hands and turns to the folded cloth on the table."
       "Orla took the actual basket back from Asha."
       :after #("return-choice")
       :reveal #(#(basket.id orla.id))
       :pattern "return the basket to ?thing")

      (Beat "return-spread" "return-spread" cloth
       "You pull the cloth from its folded bundle and spread it across the table. One edge hangs a little over the side. Asha smooths a crease with her palm, then lifts her hand; the edge begins to move. ‘That's better than the bare table,’ she says, ‘but the breeze can still get under it.’ The sheet remains beside the cloth."
       "The visitor spread the cloth on the table."
       :after #("return-basket")
       :reveal #(#(cloth table))
       :pattern "spread ?thing across the table")

      (Beat "return-weight" "return-weight" stone
       "You set the small stone on the moving edge of the cloth. The cloth pulls once in the breeze, then stays. Asha tries the other edge with one finger and finds room for the sheet beside the weight. ‘There,’ she says. ‘We don't have to hold it down the whole time.’ Orla watches with the basket against her side."
       "The stone now holds an edge of the cloth."
       :after #("return-spread")
       :reveal #(#(stone cloth))
       :pattern "weight the cloth with ?thing")

      (Beat "return-paper" "return-paper" sheet
       "You slide the sheet onto the cloth, with one corner under the stone. Asha draws the paper straight without lifting the weight. It no longer hangs over an edge, and she can reach the blank line. ‘I can make the mark here,’ she says. Orla keeps hold of the basket; nothing has been put back inside it."
       "The visitor placed the sheet on the weighted cloth."
       :after #("return-weight")
       :reveal #(#(sheet cloth))
       :pattern "settle ?thing on the cloth")

      (Beat "return-finish" "return-finish" asha.id
       "Asha makes the last mark on the sheet, then keeps her hand clear while it dries. The stone holds the corner; the cloth hardly moves. Orla smiles at the mark and turns the basket in her hand. ‘I'll get Step's hay now.’ Asha grins. ‘And I won't try to balance paper on that rim again today.’"
       "Asha finished the sheet on the cloth while Orla held the basket."
       :after #("return-paper")
       :pattern "finish the cloth plan with ?thing")

      (Beat "extend-choice" "extend-choice" asha.id
       "Asha looks from the sheet to Orla. ‘I'd like to keep the basket just long enough to make the mark and let it dry. May I ask?’ Orla nods for her to go on. Asha is still holding the basket, and the sheet is still on the table. Her wish for more time has not made it hers to keep."
       "Asha chose to ask Orla for a longer loan."
       :after #("compare-asha") :group "basket-plan"
       :pattern "choose to ask for time with ?thing")

      (Beat "extend-agree" "extend-agree" orla.id
       "Asha asks for the time to make one mark and let it dry. Orla considers, then says, ‘Yes. Set the basket on the table so the paper can lie on its bottom. I'll wait here and take it for Step afterward.’ Asha's shoulders drop. ‘Thank you. I'll tell you when it's ready to come out.’"
       "Orla agreed to lend the basket until the mark dries."
       :after #("extend-choice")
       :pattern "ask ?thing for a little longer")

      (Beat "extend-basket" "extend-basket" asha.id
       "Asha sets the empty basket on the table, with its oval base flat. She presses a finger against the side; it stays steady. ‘The bottom's much wider than the rim,’ she says, looking at the sheet she dropped. Orla stands beside her, ready to take the basket when Asha has finished. The paper is still beside it."
       "Asha set Step's basket on the table."
       :after #("extend-agree")
       :reveal #(#(basket.id table))
       :pattern "set the basket with ?thing")

      (Beat "extend-paper" "extend-paper" sheet
       "You lift the sheet from the table and lower it into the basket. It lies on the reed base, with its blank line facing up. Asha turns it a little so she can reach the line without leaning on the rim. ‘That fits,’ she says. Orla looks inside too, then leaves Asha room to work."
       "The visitor placed the sheet inside the basket."
       :after #("extend-basket")
       :reveal #(#(sheet basket.id))
       :pattern "lower ?thing into the basket")

      (Beat "extend-marker" "extend-marker" marker
       "You set the small paper marker on the sheet, away from the blank line. Asha gives the basket a gentle touch; the sheet stays flat. ‘Now I can find my place without putting a thumb on the words,’ she says. Orla watches the corner that blew away before. It stays inside the round edge this time."
       "The marker now rests on the sheet in the basket."
       :after #("extend-paper")
       :reveal #(#(marker sheet))
       :pattern "mark the place with ?thing")

      (Beat "extend-finish" "extend-finish" asha.id
       "Asha makes the last mark and leaves the sheet in the basket to dry. ‘That's the bit I needed,’ she says. Orla leans close enough to see without touching it. ‘I'll wait until you can lift it out, then I'll take the basket to Step.’ Asha moves her hand away from the fresh mark and lets the paper rest."
       "Asha finished the mark during the agreed extra loan."
       :after #("extend-marker")
       :pattern "finish the basket plan with ?thing")

      (Beat "loan-story" "loan-story" asha.id
       "‘I asked before I took it,’ Asha says. ‘Mum brought it out from home for me, empty. I wanted something with sides because the paper kept turning over.’ She smiles at the memory, then looks toward the bend. ‘I should have asked when she wanted it back, too. I thought I knew, and I didn't.’"
       "Asha described how she borrowed the empty basket."
       :after #("hear-asha")
       :pattern "ask ?thing how she borrowed it")

      (Beat "step-story" "step-story" orla.id
       "Orla speaks softly about Step. ‘It's my rabbit. The basket is usually kept at home, and I use it for hay.’ She rubs her thumb against a finger. ‘Asha asked to borrow it empty for her paper, and I said yes. I want it back for its usual job, not because the paper has done anything bad to it.’"
       "Orla explained Step's usual use for the basket."
       :after #("meet-orla")
       :pattern "ask ?thing about step")

      (Beat "read-sheet" "read-sheet" sheet
       "You read the sheet aloud. It asks people to leave a little space on the path for those coming the other way. Asha listens with her head on one side. ‘That's what I meant,’ she says. ‘The last mark is just a small arrow.’ The paper's words were already there before the corner slipped from the rim."
       "The visitor read Asha's street sign aloud."
       :after #("rescue-sheet")
       :pattern "read ?thing aloud")

      (Beat "bend-story" "bend-story" orla.id
       "‘I heard Asha call after me, but I couldn't see what she was holding from the bend,’ Orla says. ‘When you came after me, I thought the whole sign was still to do.’ She smiles at Asha. ‘I'm glad I came back to look.’ Asha says the last line is smaller than it seemed from a distance."
       "Orla described what she could not see from the bend."
       :after #("discuss-orla")
       :pattern "ask ?thing about the bend"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {asha.id street.id orla.id road.id}
    :props {basket.id asha.id
            table street.id
            patch street.id
            bundle table
            cloth bundle
            stone table
            sheet basket.id
            marker table}
    :local {table (Entity "feature" "the little table" #("table")
                    "A small table Asha has set on the public street.")
            patch (Entity "feature" "the curb patch" #("patch")
                    "A dry patch of paving beside the curb.")
            bundle (Entity "feature" "the folded bundle" #("bundle")
                     "A small folded bundle on the table.")
            cloth (Entity "feature" "the cloth" #("cloth")
                    "A plain cloth, large enough for Asha's sheet.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A smooth, flat stone with enough weight to hold a corner.")
            sheet (Entity "feature" "the sign sheet" #("sheet" "sign")
                    "A sheet of paper with words and a space for a final mark.")
            marker (Entity "feature" "the paper marker" #("marker")
                     "A small paper marker for finding a place on the sheet.")}
    :fixtures [basket.id table patch bundle cloth stone sheet marker]
    :open-holders {table "on" patch "on" bundle "in" cloth "on"
                   basket.id "in" sheet "on"}
    :aliases {asha.id #("asha")
              orla.id #("orla")
              basket.id #("basket" "hay basket")}
    :answers {"where is the basket" basket-place
              "where is the sheet" sheet-place
              "where is the cloth" cloth-place
              "what did orla agree" loan-state
              "what happened at the rim" fall-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("hear the trouble from asha"
    "where is the basket"
    "where is the sheet"
    "go to basin edge"
    "tell orla about the sheet"
    "go to dock leaf"
    "where is the sheet"
    "watch the rim test with asha"
    "where is the sheet"
    "rescue sheet from the curb"
    "where is the sheet"
    "show the last line to orla"
    "weigh the two plans with asha"))

(setv return-route
  #("choose the cloth with asha"
    "where is the basket"
    "return the basket to orla"
    "where is the basket"
    "where is the cloth"
    "spread cloth across the table"
    "where is the cloth"
    "weight the cloth with stone"
    "where is the sheet"
    "settle sheet on the cloth"
    "where is the sheet"
    "finish the cloth plan with asha"))

(setv extend-route
  #("choose to ask for time with asha"
    "ask orla for a little longer"
    "where is the basket"
    "set the basket with asha"
    "where is the basket"
    "where is the sheet"
    "lower sheet into the basket"
    "where is the sheet"
    "mark the place with marker"
    "finish the basket plan with asha"))

(setv walkthroughs
  {"return-finish" (+ common return-route)
   "extend-finish" (+ common extend-route)})

(setv optional-walkthroughs
  {"return-finish"
     (+ common
        #("ask asha how she borrowed it"
          "ask orla about step"
          "read sheet aloud"
          "ask orla about the bend"
          "what happened at the rim"
          "what did orla agree")
        return-route)
   "extend-finish"
     (+ common
        #("ask asha how she borrowed it"
          "ask orla about step"
          "read sheet aloud"
          "ask orla about the bend"
          "what is the plan"
          "what did orla agree")
        extend-route)})

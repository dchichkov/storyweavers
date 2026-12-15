"Reem's Red Tin"
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brass (v.fact "market-repair-shed-brass-tray")
      walk (v.fact "market-walk")
      shed (v.fact "market-repair-shed")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      reem (v.fact "reem-moss")
      table "red-tin-street-table"
      tin "red-tin-borrowed-tin"
      paper "red-tin-paper"
      pins "red-tin-short-pins"
      screws "red-tin-long-screws"
      left-fold "red-tin-left-fold"
      right-fold "red-tin-right-fold"
      mark "red-tin-pencil-mark")

(assert (and (= (get brass.fields "access") "staff")
             (= (get brass.fields "setting") "inside")
             (= (get brass.fields "use") "sort")))
(assert (and (= (brass.one "building") shed.id)
             (= (brass.one "street") walk.id)))
(assert (in enzo.id (shed.targets "workers")))
(assert (= (walk.attribute "access") "open"))
(assert (= #((get enzo.fields "pronouns")
             (get ciro.fields "pronouns")
             (get reem.fields "pronouns"))
           #("he" "he" "she")))

(setv entry-room walk.id
      anchor-facts #("market-repair-shed-brass-tray"
                     "market-walk"
                     "market-repair-shed"
                     "enzo-lane"
                     "ciro-lane"
                     "reem-moss"))

(defn tin-place [w] (at-item w tin))
(defn pins-place [w] (at-item w pins True))
(defn screws-place [w] (at-item w screws True))

(defn reem-wish [w]
  (cond
    (in "return-end" w.story)
      "Reem has her tin back for her receipts."
    (in "loan-end" w.story)
      "Reem agreed that Ciro may keep the tin until he brings it back later."
    (in "agree-loan" w.story)
      "Reem has agreed to lend the tin a little longer, but it has not yet been given to Ciro."
    (in "choose-loan" w.story)
      "You have chosen to ask for more time. Reem has not yet agreed."
    (in "choose-return" w.story)
      "You have chosen to return the tin now. Reem has not yet received it."
    True
      "Reem wants her borrowed tin back now, before she goes on with her receipts."))

(defn ciro-wish [w]
  (cond
    (in "loan-end" w.story)
      "Ciro has the tin and the sorted pieces; he will bring the tin back later."
    (in "return-sort" w.story)
      "Ciro has the pieces sorted on the paper and wants the tin returned."
    (in "loan-sort" w.story)
      "Ciro has sorted the pieces into the tin; he has not yet received it."
    (in "spill" w.story)
      "Ciro wants to separate the short pins from the long screw fastenings after his mistake."
    True
      "Ciro wants to finish sorting the pieces for Enzo."))

(defn mistake-state [w]
  (if (in "spill" w.story)
    "Ciro tipped the tin too far. Pins and screw fastenings fell together onto the paper; he saw the two lengths mixed."
    "Ciro has not tipped the tin. The pins and screw fastenings are still inside it."))

(defn plan-state [w]
  (cond
    (in "return-end" w.story) "The paper holds the separated pieces, and Reem has the tin."
    (in "loan-end" w.story) "The tin holds the separated pieces, and Ciro has the tin on a longer loan."
    (in "return-sort" w.story) "The pieces are separated on the paper; the tin has not yet been returned."
    (in "loan-sort" w.story) "The pieces are in the tin; Ciro has not yet received it."
    (in "choose-return" w.story) "The plan is to return the tin and use folds in the paper."
    (in "choose-loan" w.story) "The plan is to ask Reem for more time with the tin."
    (in "options" w.story) "The paper or a longer loan might hold the pieces apart."
    True "No plan for the mixed pieces has been chosen."))

(setv story-type
 (connected-story
  "Reem's Red Tin"
  walk.id
  "A red tin rattles on a little table on Market Walk. Reem reaches for it just as Ciro says, ‘Wait, I'm not finished.’ Enzo has brought some small pieces out from the repair shed to sort. Reem lent them her tin and needs it back for her receipts. A square of paper lies beside it, lifting at one corner in the air."
  "Help the three settle the loan and sort the pieces, using either the paper or the tin."
  {"return-end" #("tin-returned" "Reem goes on with her tin; Ciro and Enzo have the paper folds for their pieces.")
   "loan-end" #("tin-lent-longer" "Ciro has the tin for a little longer, with Reem's agreement.")}

  #((Beat "hear" "hear-rattle" ciro.id
     "‘Those are the short pins and the long screw fastenings,’ Ciro says. He holds a finger above the red tin, listening to the little metal sounds. ‘I thought I could finish before Reem came back.’ Reem gives him a quick smile, but keeps her hand near the table. Enzo says he wants the two sizes apart before he takes the pieces back to his work."
     "Ciro explained why the pieces are in the borrowed tin."
     :pattern "listen to the rattle with ?thing")

    (Beat "spill" "catch-pieces" ciro.id
     "Ciro tries to tip a few pieces out for you to see. The tin goes farther than he means it to, and the pins and screw fastenings slide over its edge together. You pull the paper under them; metal taps and rolls across it. ‘Oh,’ Ciro says. ‘I thought they were in separate corners.’ The tin is empty, and the two lengths are mixed on the paper."
     "Ciro tipped the pieces together onto the paper."
     :after #("hear")
     :reveal #(#(pins paper) #(screws paper))
     :pattern "catch the pieces with ?thing")

    (Beat "see-lengths" "compare-lengths" enzo.id
     "Enzo bends beside you and points without touching the pieces. The short pins have smooth sides; the long screw fastenings have little lines around them. ‘I can tell them apart here,’ he says, ‘but not if they all roll back into one corner.’ Ciro looks at the paper and then at Reem's tin. He asks whether the paper could hold two separate groups."
     "Enzo showed the difference between pins and screw fastenings."
     :after #("spill")
     :pattern "compare the lengths with ?thing")

    (Beat "options" "discuss-options" reem.id
     "Reem turns the empty tin so its red edge catches the light. ‘I need somewhere for my receipts,’ she says, ‘but I could fold them into my folder for a little while.’ Ciro suggests making two folds in the paper instead. Enzo likes the sound of either plan. Reem asks you to choose which to try; nobody moves the tin as she speaks."
     "Reem offered to consider a longer loan or take the tin back now."
     :after #("see-lengths")
     :pattern "discuss the two ways with ?thing")

    (Beat "choose-return" "choose-paper" ciro.id
     "You point to the paper. ‘Let's give Reem her tin and make two places here.’ Ciro presses a corner flat with one finger. ‘I can fold it,’ he says, ‘and you can help me sort.’ Reem opens her hand, ready for the tin, while Enzo holds the other corner of the paper. The tin is still on the table."
     "You chose the paper plan; the tin remains on the table."
     :after #("options") :group "tin-plan"
     :pattern "choose the paper with ?thing")

    (Beat "return-lift" "lift-for-return" reem.id
     "You lift the red tin from the table. Its rolled edge is cool against your fingers, and it gives a small hollow sound when you turn it. Reem closes her folder around the receipts she already has. ‘I'll wait until you've made those folds,’ she says. You keep hold of the tin for now; she has not received it yet."
     "You lifted the empty tin and are holding it."
     :after #("choose-return")
     :reveal #(#(tin "pack"))
     :pattern "lift the tin for ?thing")

    (Beat "fold-paper" "fold-two-places" ciro.id
     "Ciro folds one side of the paper up, then makes a second low fold on the other side. You hold the middle flat while he presses the creases with his thumb. ‘Not as deep as the tin,’ he says, ‘but the pieces won't need to go far.’ The mixed pins and screw fastenings remain in the middle, between the two new folds."
     "Ciro made two folds around the mixed pieces."
     :after #("return-lift")
     :reveal #(#(left-fold paper) #(right-fold paper))
     :pattern "fold two places with ?thing")

    (Beat "return-sort" "sort-on-paper" enzo.id
     "You slide the short pins into one fold and the long screw fastenings into the other. A pin tries to roll back, and Enzo catches it with the side of his finger. Ciro presses the paper a little flatter. ‘There,’ Enzo says, looking from one group to the other. The two groups stay visible on the table, and you still hold Reem's tin."
     "You separated the pieces into the two paper folds."
     :after #("fold-paper")
     :reveal #(#(pins left-fold) #(screws right-fold))
     :pattern "sort the pieces on paper with ?thing")

    (Beat "return-end" "hand-back-tin" reem.id
     "You place the tin in Reem's hand. She opens it, slips her folded receipts inside and closes it with a soft click. ‘That will do well,’ she says. Ciro watches a short pin settle against its paper fold and smiles at Enzo. ‘I didn't know a bit of paper could do that job.’ Reem tucks the tin against her folder."
     "You returned the tin to Reem after sorting on paper."
     :after #("return-sort") :carry #(tin)
     :reveal #(#(tin reem.id))
     :pattern "hand back the tin to ?thing")

    (Beat "choose-loan" "choose-more-time" reem.id
     "You suggest asking for a little more time with the tin. Reem looks at her folder, then at the pieces on the paper. ‘Ask me what you need it for,’ she says. ‘I haven't said yes yet.’ Ciro stops with his hands at his sides, and Enzo lets the lifted corner of paper fall. The tin stays on the table."
     "You chose to ask for a longer loan; the tin has not moved."
     :after #("options") :group "tin-plan"
     :pattern "choose more time with ?thing")

    (Beat "agree-loan" "request-more-time" reem.id
     "You ask Reem whether Ciro may use her tin until he has sorted the pieces and brought it back later. She opens her folder and tests a receipt between two pages. It stays flat. ‘All right,’ she says. ‘I can use this for now. Ciro, bring the tin back to me later, please.’ Ciro agrees. The tin remains on the table."
     "Reem agreed to lend Ciro the tin for longer."
     :after #("choose-loan")
     :pattern "request more time from ?thing")

    (Beat "loan-lift" "lift-for-sorting" ciro.id
     "You lift the tin and turn it in your hands. It is wide enough for the two groups if they go at opposite ends. Ciro puts a fingertip on the red edge. ‘I can keep it level this time,’ he says. Enzo gives him a quick smile. For the moment you hold the tin; the pieces remain on the paper."
     "You lifted the tin for the agreed longer loan."
     :after #("agree-loan")
     :reveal #(#(tin "pack"))
     :pattern "lift the tin beside ?thing")

    (Beat "set-tin" "set-for-sorting" enzo.id
     "You set the empty tin back on the table, with its long sides across the paper's edge. Enzo holds the paper while you try the space between it and the tin. ‘We can slide each group in without tipping the whole sheet,’ he says. Ciro nods and puts a hand beside the tin to stop it moving while you work."
     "You set the tin on the table for sorting."
     :after #("loan-lift") :carry #(tin)
     :reveal #(#(tin table))
     :pattern "set the tin beside ?thing")

    (Beat "loan-sort" "sort-in-tin" ciro.id
     "You move the short pins into one end of the tin. Ciro guides the long screw fastenings into the other, one at a time, while Enzo holds the paper still. This time there is no sudden rattle across the table. ‘I can see the gap between them,’ Ciro says. The two groups rest at opposite ends of the open tin."
     "You and Ciro sorted the pieces into opposite ends of the tin."
     :after #("set-tin")
     :reveal #(#(pins tin) #(screws tin))
     :pattern "sort the pieces in the tin with ?thing")

    (Beat "loan-end" "lend-tin-to-ciro" ciro.id
     "You lift the level tin and place it in Ciro's hands. He holds it with both thumbs on the edge, looking down at the space between the two groups. Reem closes her folder. ‘Later, then,’ she says, and Ciro answers, ‘Later. I'll bring it to you.’ Enzo walks beside him, ready to help with the pieces."
     "You gave Ciro the tin on Reem's agreed longer loan."
     :after #("loan-sort")
     :reveal #(#(tin ciro.id))
     :pattern "lend the tin to ?thing")

    (Beat "ask-brass" "ask-about-brass" enzo.id
     "Enzo points toward the repair shed. ‘The Brass Tray is inside, where we sort things for the work,’ he says. ‘That's a staff place. I brought these pieces out because Ciro wanted to help, and Reem was passing with her tin.’ He looks at the little table. ‘It doesn't take much space to sort, if the pieces stay where you put them.’"
     "Enzo explained the Brass Tray and why the work is outside."
     :after #("hear")
     :pattern "ask ?thing about the brass tray")

    (Beat "ask-sound" "ask-about-sound" ciro.id
     "Ciro remembers the sound before he tipped the tin. ‘I heard one little rattle at each end. I thought that meant the two sorts were apart.’ He shakes his head. ‘I didn't look closely enough.’ Enzo says the sound was a good reason to look, even if it could not tell Ciro which pieces were where. Ciro gives him a small smile."
     "Ciro explained what he thought the earlier rattle meant."
     :after #("spill")
     :pattern "ask ?thing about the first sound")

    (Beat "ask-folder" "ask-about-folder" reem.id
     "Reem opens her folder just enough to show the flat pages. ‘My receipts fit in here for a short time,’ she says. ‘The tin is better when I'm moving about; its lid keeps the little ones together.’ She closes the folder again. ‘That's why I came for the tin. I didn't know Ciro still needed it until he called out.’"
     "Reem explained why she wanted the tin for her receipts."
     :after #("spill")
     :pattern "ask ?thing about the folder")

    (Beat "mark-paper" "mark-paper" ciro.id
     "Ciro draws a small line on the paper with his pencil, then adds a short line beside it. ‘Long and short,’ he says. ‘I nearly wrote the same word twice.’ You point to the difference between his marks, and he makes the short one a little darker. The pencil makes a dry sound against the paper; the pieces are not moved."
     "Ciro marked the paper to remember the two lengths."
     :after #("spill")
     :reveal #(#(mark paper))
     :pattern "mark the paper with ?thing"))

  :rooms [walk.id shed.id brass.id]
  :closed [shed.id brass.id]
  :cast {enzo.id walk.id ciro.id walk.id reem.id walk.id}
  :props {table walk.id
          tin table
          paper table
          pins tin
          screws tin
          left-fold None
          right-fold None
          mark None}
  :local {table (Entity "feature" "the little table" #("table")
                   "A little table standing on Market Walk.")
          tin (Entity "feature" "the red tin" #("tin")
                 "Reem's small red tin has a rolled edge and a lid.")
          paper (Entity "feature" "the square of paper" #("paper" "sheet")
                   "A square of paper, large enough for a few small pieces.")
          pins (Entity "feature" "the short pins" #("pins")
                  "The short pins have smooth sides.")
          screws (Entity "feature" "the long screws" #("screws")
                    "The long screw fastenings have little lines around their sides.")
          left-fold (Entity "feature" "the first paper fold" #("first fold")
                       "A low fold at one side of the paper.")
          right-fold (Entity "feature" "the second paper fold" #("second fold")
                        "A low fold at the other side of the paper.")
          mark (Entity "feature" "the pencil marks" #("marks")
                  "One long line and one darker short line.")}
  :fixtures [table tin paper pins screws left-fold right-fold mark]
  :open-holders {table "on" tin "in" paper "on"
                 left-fold "in" right-fold "in"}
  :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem")}
  :answers {"where is the red tin" tin-place
            "where are the pins" pins-place
            "where are the screws" screws-place
            "what does reem want" reem-wish
            "what does ciro want" ciro-wish
            "what happened when ciro tipped the tin" mistake-state
            "what is the plan" plan-state}
  :village v))

(setv common
 #("listen to the rattle with ciro"
   "where is the red tin"
   "where are the pins"
   "where are the screws"
   "catch the pieces with ciro"
   "where is the red tin"
   "where are the pins"
   "where are the screws"
   "compare the lengths with enzo"
   "discuss the two ways with reem"))

(setv return-route
 #("choose the paper with ciro"
   "where is the red tin"
   "lift the tin for reem"
   "where is the red tin"
   "where are the pins"
   "fold two places with ciro"
   "where are the pins"
   "where are the screws"
   "sort the pieces on paper with enzo"
   "where are the pins"
   "where are the screws"
   "where is the red tin"
   "hand back the tin to reem"))

(setv loan-route
 #("choose more time with reem"
   "request more time from reem"
   "where is the red tin"
   "lift the tin beside ciro"
   "where is the red tin"
   "set the tin beside enzo"
   "where is the red tin"
   "where are the pins"
   "where are the screws"
   "sort the pieces in the tin with ciro"
   "where are the pins"
   "where are the screws"
   "where is the red tin"
   "lend the tin to ciro"))

(setv walkthroughs
 {"return-end" (+ common return-route)
  "loan-end" (+ common loan-route)})

(setv optional-walkthroughs
 {"return-end"
  (+ common
     #("ask enzo about the brass tray"
       "ask ciro about the first sound"
       "ask reem about the folder"
       "mark the paper with ciro")
     return-route)
  "loan-end"
  (+ common
     #("ask enzo about the brass tray"
       "ask ciro about the first sound"
       "ask reem about the folder"
       "mark the paper with ciro")
     loan-route)})

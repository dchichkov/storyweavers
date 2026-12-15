"A paper sleeve gives way outside the bookbindery."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tab (v.fact "clock-lane-bookbindery-cloth-drawer-index-tab")
      bindery (v.fact "clock-lane-bookbindery")
      drawer (v.fact "clock-lane-bookbindery-cloth-drawer")
      road (v.fact "hazel-crescent")
      lena (v.fact "lena-vega")
      huw (v.fact "huw-lang")
      tray "sleeve-story-tray"
      sleeve "sleeve-story-sleeve"
      board "sleeve-story-board"
      card "sleeve-story-card")

(assert (= (tab.attribute "base") "card"))
(assert (and (= (tab.one "owner") bindery.id)
             (= (tab.one "kept-at") drawer.id)))
(assert (tab.allowed? "shift" lena.id))
(assert (and (in bindery.id (huw.targets "works-at"))
             (= (get lena.fields "pronouns") "she")
             (= (get huw.fields "pronouns") "he")))
(assert (in "clock-lane" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("clock-lane-bookbindery-cloth-drawer-index-tab"
                     "clock-lane-bookbindery"
                     "clock-lane-bookbindery-cloth-drawer"
                     "hazel-crescent"
                     "lena-vega"
                     "huw-lang"
                     "clock-lane"))

(defn tab-place [w]
  (at-item w tab.id))

(defn sleeve-place [w]
  (at-item w sleeve))

(defn sleeve-state [w]
  (cond
    (in "patch-sleeve" w.story)
      "Huw mended the torn paper sleeve with a patch. The old tear is covered."
    (in "tear-sleeve" w.story)
      "Huw pulled the sleeve and its paper edge split. The tear is still visible."
    (in "bring-tab" w.story)
      "Lena brought a paper sleeve outside. It has not torn."
    True
      "The paper sleeve has not been brought outside."))

(defn plan-state [w]
  (cond
    (in "keep-choice" w.story)
      "You chose to keep the torn sleeve as evidence and use the spare card for the tab."
    (in "mend-choice" w.story)
      "You chose to patch the sleeve now and fit the tab back inside."
    (in "compare" w.story)
      "You can choose a patch now or keep the tear visible."
    True
      "No plan for the sleeve has been chosen."))

(defn accident-state [w]
  (if (in "tear-sleeve" w.story)
    "Huw pulled the paper sleeve; its edge split and the tab slipped onto the tray."
    "Huw has not yet pulled the sleeve."))

(setv story-type
 (connected-story
  "The Sleeve That Spoke"
  road.id
  "The dry sound of paper tearing cuts through the sound of steps on Hazel Crescent. Huw comes out of the bookbindery with a loose paper edge in his hand. ‘That came off the sleeve, not the tab,’ he says. Lena is close behind him. The Cloth Drawer index tab is still inside, but its paper sleeve needs looking at."
  "Help Lena and Huw decide whether to mend the sleeve now or keep its torn edge visible."
  {"mend-end" #("sleeve-mended" "The sleeve with a patch holds the tab on the tray.")
   "keep-end" #("tear-kept" "The torn sleeve remains visible beside the tab on its spare card.")}
  #(
    (Beat "notice" "notice-trouble" huw.id
      "Huw holds up a little loose paper edge. ‘I was clearing a sleeve for the Cloth Drawer tab, and this came away in my hand.’ He sounds more surprised than pleased. He wants the tab ready for its shelf again. Lena looks at the edge and says she would like to know where the sleeve gave way first."
      "Huw found a loose paper edge and Lena wants to see it."
      :pattern "notice the trouble with ?thing")

    (Beat "ask-tab" "ask-about-tab" lena.id
      "Lena says the tab belongs to the bookbindery and is kept at the Cloth Drawer. ‘It's a plain tan card, with a round edge. The paper sleeve is separate.’ She can shift the tab herself. Huw sets a shallow tray outside and asks whether she can bring both out for a closer look."
      "Lena explained the tab and offered to handle it."
      :after #("notice") :pattern "ask ?thing about the tab")

    (Beat "bring-tab" "bring-tab-out" lena.id
      "Lena goes inside and returns holding the tab. She lays its paper sleeve on the shallow tray, keeping the card in her hand for the moment. The sleeve has a loose edge where the little piece came away. ‘I haven't put the tab in it yet,’ she says. Huw bends close, then waits for her."
      "Lena brought the tab and its sleeve outside."
      :after #("ask-tab") :reveal #(#(tab.id lena.id) #(sleeve tray))
      :pattern "invite ?thing to bring the tab")

    (Beat "settle-tab" "settle-tab-in" lena.id
      "At your suggestion, Lena slides the tab into the paper sleeve on the tray. Its plain face is still partly visible. Huw points to the loose edge without touching it. ‘It held when I put it there earlier,’ he says. Lena lets go of the tab and asks him to show you how he tested the sleeve."
      "Lena placed the tab in the sleeve."
      :after #("bring-tab") :reveal #(#(tab.id sleeve))
      :pattern "settle the tab with ?thing")

    (Beat "tear-sleeve" "test-paper-edge" huw.id
      "Huw takes the loose paper edge and gives it a small pull, expecting it to stay together. Instead, the sleeve tears farther and the tab slips out onto the tray. ‘Oh,’ he says, keeping his hand still. Lena peers at the torn edge. The tab is whole; the sleeve now shows exactly where the paper gave way."
      "Huw made a tear in the sleeve while testing it; the tab slipped onto the tray."
      :after #("settle-tab") :reveal #(#(tab.id tray))
      :pattern "test the sleeve with ?thing")

    (Beat "compare" "compare-paper-edges" lena.id
      "Lena holds her hand beside the tear without covering it. ‘We could patch the sleeve now and put the tab back. Or we could leave the tear open and set the tab on that spare card.’ Huw wants the sleeve ready; Lena wants the edge available to study. They ask you to choose before either moves anything."
      "Lena and Huw offered a patch or a visible tear."
      :after #("tear-sleeve") :pattern "compare the edges with ?thing")

    (Beat "mend-choice" "choose-sleeve-mending" lena.id
      "You choose to mend the sleeve now. Lena nods to Huw. ‘A patch first, then I'll fit the tab.’ Huw finds a small piece of paper for the work. The sleeve and the tab are still on the tray; choosing has not joined them or covered the torn edge. Lena waits while Huw gets ready."
      "The visitor chose a patch; nothing has moved yet."
      :after #("compare") :group "sleeve-choice"
      :pattern "choose a patch with ?thing")

    (Beat "patch-sleeve" "patch-paper-sleeve" huw.id
      "Huw lays a small paper patch over the torn edge and presses it down. His thumb moves slowly along the join. The loose edge no longer shows beneath the patch, though the sleeve's shape is still clear. ‘It'll hold for a try,’ he says. Lena keeps the tab on the tray while he finishes pressing."
      "Huw mended the sleeve with a patch, covering the tear."
      :after #("mend-choice") :pattern "patch the sleeve with ?thing")

    (Beat "fit-tab" "fit-tab-back" lena.id
      "Lena lifts the tab from the tray and slides it into the sleeve with a patch. She stops before the round edge meets the new patch, then eases the card the rest of the way. It fits. Huw leans close to see the join; Lena leaves the tab in the sleeve on the tray for him to check."
      "Lena put the tab back in the sleeve with a patch."
      :after #("patch-sleeve") :reveal #(#(tab.id sleeve))
      :pattern "fit the tab with ?thing")

    (Beat "mend-end" "finish-mended-sleeve" huw.id
      "Huw looks at the edge with a patch and gives a small nod. The tab remains in its sleeve on the tray. ‘We can take it in when we're ready,’ Lena says. Huw keeps his hands at his sides this time. ‘I've done enough testing for one morning,’ he says, so quietly that Lena has to lean closer."
      "The sleeve with a patch holds the tab on the tray."
      :after #("fit-tab") :pattern "finish the patch with ?thing")

    (Beat "keep-choice" "choose-open-tear" lena.id
      "You choose to keep the torn edge visible. Lena points to the flat board beside the tray. ‘The sleeve can go there, and the tab can rest on the spare card.’ Huw looks at the patch he had found, then puts it aside. Neither the sleeve nor the tab has moved yet; Lena waits for your next suggestion."
      "The visitor chose to keep the tear visible; nothing has moved yet."
      :after #("compare") :group "sleeve-choice"
      :pattern "choose the open tear with ?thing")

    (Beat "save-sleeve" "save-torn-sleeve" lena.id
      "Lena lifts the sleeve by its sound edge and sets it on the flat board. The torn side faces up. Huw bends down until his eyes are level with the paper. ‘I can see where my finger pulled,’ he says. The tab remains on the tray, separate from the sleeve, and the spare card is still clear."
      "Lena placed the torn sleeve on the board with its edge visible."
      :after #("keep-choice") :reveal #(#(sleeve board))
      :pattern "save the sleeve with ?thing")

    (Beat "set-tab" "set-tab-aside" lena.id
      "Lena picks up the tab and lays it on the spare card beside the sleeve. Its tan face is plain in the soft light. She leaves a little space between the two, so the card doesn't cover the tear. Huw points out the place where the paper first came loose, without putting his finger on it."
      "Lena placed the tab on the spare card beside the torn sleeve."
      :after #("save-sleeve") :reveal #(#(tab.id card))
      :pattern "set the tab aside with ?thing")

    (Beat "keep-end" "finish-open-evidence" huw.id
      "Huw looks from the sleeve to the tab on its spare card. ‘Now I can see both,’ he says. Lena leaves the torn edge facing up on the board. They can study it before deciding how to mend it. Huw folds his arms and adds, very softly, ‘My finger has been asked to wait outside.’"
      "The tear remains visible and the tab rests on the spare card."
      :after #("set-tab") :pattern "finish the open edge with ?thing")

    (Beat "edge-memory" "recall-first-edge" huw.id
      "Huw describes the little paper edge he carried outside. ‘It came away before you saw the sleeve. I thought the rest would stay together.’ He rubs his thumb against his finger. ‘Then I pulled, and it didn't.’ He is careful to describe what he felt at the time rather than guess what another pull might do."
      "Huw described the loose edge and his mistake."
      :after #("tear-sleeve") :pattern "ask ?thing about the first edge")

    (Beat "shelf-memory" "recall-tab-shelf" lena.id
      "Lena says the tab is an index for the Cloth Drawer and is normally kept there. The sleeve is a separate piece of paper, not the tan card itself. ‘I brought them out so we could see what was wrong,’ she says. She traces an oval in the air and smiles at Huw's careful hands."
      "Lena distinguished the index tab from its sleeve."
      :after #("tear-sleeve") :pattern "ask ?thing about the drawer")

    (Beat "tear-memory" "recall-paper-tear" huw.id
      "Huw shows you the direction of his earlier pull with two fingers in the air. ‘I expected the edge to hold. Instead, I heard it tear and saw the tab slip out.’ He lets his hands fall. ‘I should have looked before I pulled.’ Lena says a look can take less time than a patch."
      "Huw recalled the pull and the tab slipping out."
      :after #("tear-sleeve") :pattern "ask ?thing what he heard")
   )
  :rooms [road.id "clock-lane" bindery.id drawer.id]
  :closed [bindery.id drawer.id]
  :cast {lena.id road.id huw.id road.id}
  :props {tab.id drawer.id tray road.id sleeve None board road.id card board}
  :local {tray (Entity "feature" "the shallow tray" #("tray")
                 "A shallow tray stands outside on Hazel Crescent.")
          sleeve (Entity "feature" "the paper sleeve" #("sleeve")
                   "A paper sleeve made to hold the index tab.")
          board (Entity "feature" "the flat board" #("board")
                  "A flat board stands beside the tray.")
          card (Entity "feature" "the spare card" #("spare card")
                 "A spare card lies on the flat board.")}
  :fixtures [tab.id tray sleeve board card]
  :open-holders {tray "on" sleeve "in" board "on" card "on"}
  :aliases {lena.id #("lena") huw.id #("huw") tab.id #("tab" "index tab")}
  :answers {"where is the tab" tab-place
            "where is the sleeve" sleeve-place
            "what happened to the sleeve" sleeve-state
            "what is the plan" plan-state
            "what did huw do" accident-state}
  :village v))

(setv common
  #("notice the trouble with huw"
    "ask lena about the tab"
    "invite lena to bring the tab"
    "settle the tab with lena"
    "test the sleeve with huw"
    "compare the edges with lena"))

(setv walkthroughs
  {"mend-end"
    (+ common #("choose a patch with lena"
                "patch the sleeve with huw"
                "fit the tab with lena"
                "finish the patch with huw"))
   "keep-end"
    (+ common #("choose the open tear with lena"
                "save the sleeve with lena"
                "set the tab aside with lena"
                "finish the open edge with huw"))})

(setv optional-walkthroughs
  {"keep-end"
    (+ common #("ask huw about the first edge"
                "ask lena about the drawer"
                "choose the open tear with lena"
                "save the sleeve with lena"
                "set the tab aside with lena"
                "ask huw what he heard"
                "finish the open edge with huw"))})

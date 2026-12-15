"Zo chooses how much of a notebook to share outside the family home."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) home (v.fact "primrose-25-violet-row") road (v.one home.id "street") zo (v.fact "zo-webb") dian (v.fact "dian-webb") ella (v.fact "ella-webb") notebook (v.fact "zo-webb-notebook") mat (v.fact "primrose-25-violet-row-doormat")
 stand "webb-page-stand" board "webb-page-board" copy "webb-page-copy" copy-line "webb-page-copy-line" spoken-note "webb-page-spoken-note" copy-note "webb-page-copy-note" permission "webb-page-permission" test-card "webb-page-test-card")
(assert (= "family" (get home.fields "access")))
(assert (in zo.id (home.targets "residents")))
(assert (in dian.id (home.targets "residents")))
(assert (in ella.id (home.targets "residents")))
(assert (= dian.id (zo.one "parent")))
(assert (= ella.id (zo.one "grandparent")))
(assert (= zo.id (notebook.one "owner")))
(assert (= home.id (notebook.one "kept-at")))
(assert (notebook.allowed? "take" zo.id))
(assert (not (notebook.allowed? "take" dian.id)))
(assert (= home.id (mat.one "owner")))
(assert (not (mat.allowed? "shift" zo.id)))
(defn consent-answer [w] (cond (in "choose-copy" w.story) "Zo agreed to share a copy of one selected line; the rest of the notebook remains private." (in "choose-spoken" w.story) "Zo agreed to read one selected line aloud; the rest of the notebook remains private." (in "ask-private" w.story) "Zo wants to share one selected line but keep the rest of the notebook private; no method has been chosen." True "Zo has not yet explained what they want to share."))
(defn result-answer [w] (cond (in "finish-copy" w.story) "Ella has the separate copy of Zo's selected line on the public board; Zo's notebook is closed on its stand." (in "finish-spoken" w.story) "Zo read the selected line to Ella; the notebook is closed on its stand and no copy was made." (in "choose-copy" w.story) "Zo chose a separate copy; Ella has not yet checked it." (in "choose-spoken" w.story) "Zo chose to read aloud; Ella has not yet heard the line." True "Zo has not yet chosen how to share the line."))
(defn page-answer [w] (if (in "check-line" w.story) "Zo selected the line about a bird at the window and confirmed it can be shared; the other notebook pages remain private." "Zo has not yet selected a line to share."))
(setv story-type (connected-story "One Line From Zo" road.id
 "Outside 25 Violet Row, Zo wants to share a line from their notebook with Ella. Zo first offers the whole notebook, then remembers that other pages are private. Dian helps them compare making a separate copy with reading the selected line aloud, while Zo keeps control of the notebook and the family home stays closed."
 "Ask what Zo wants to share, check the selected line, and let Zo choose a copy or a spoken reading."
 {"finish-copy" #("finish-copy" "Ella checks the separate copy of Zo's selected line.") "finish-spoken" #("finish-spoken" "Ella hears Zo read the selected line aloud; no copy is made.")}
 #(
 (Beat "ask-zo" "ask-zo" zo.id
 "Zo holds their notebook and says they want Ella to hear a line about a bird at the window. ‘I was going to give you the whole book,’ they say, ‘but I remembered there are other pages I do not want to show.’ Ella asks Zo which part is meant for her instead of opening the notebook. Zo says they want to choose a way to share just that line."
 "Zo wants to share one line while keeping other notebook pages private." :pattern "ask ?thing about the notebook" :reveal #(#(notebook.id zo.id)))
 (Beat "ask-ella" "ask-ella" ella.id
 "Ella says she would enjoy hearing the line, but does not need to hold or search Zo's notebook. She can listen to Zo read or check a separate copy if Zo makes one. ‘You can say no to the rest,’ she tells Zo. Dian agrees that an offer of one line is not permission to turn other pages. Zo keeps the notebook in their own hands."
 "Ella accepts a reading or a separate copy without taking the notebook." :after #("ask-zo") :pattern "ask ?thing about the line")
 (Beat "ask-dian" "ask-dian" dian.id
 (+ "Dian, Ella and Zo live at " (get home.fields "address") ". The house is for family and remains closed to the visitor. The doormat is fixed at the entrance and cannot be shifted or taken. Dian offers a small stand and board outside, clear of the path, so Zo can set down the closed notebook and work on a separate sheet without inviting anyone indoors.")
 "Dian offers a clear outside work place while the home and fixed mat stay private." :after #("ask-ella") :pattern "ask ?thing about the work place")
 (Beat "check-path" "check-path" dian.id
 "Dian puts a low stand and separate board beside the path, away from the family door. Ella walks past and confirms she can pass without moving either. Zo sets the closed notebook on the stand; the board has room for a separate blank sheet. Dian does not take the notebook. The doormat remains at its place inside the family entrance."
 "The outside stand and board leave a clear path; Zo's notebook is closed on the stand." :after #("ask-dian") :pattern "check the family path with ?thing" :reveal #(#(stand road.id) #(board road.id) #(notebook.id stand)))
 (Beat "ask-private" "ask-private" zo.id
 "Zo explains the boundary: the bird line may be shared with Ella, but the other notebook pages are not for this visit. Ella repeats that she will not turn pages or ask to read the rest. Dian asks whether Zo wants the whole notebook handed over anyway. Zo says no. They will choose the line themselves and choose a method that preserves that boundary."
 "Zo permits sharing one chosen line but not the rest of the notebook." :after #("check-path") :pattern "ask ?thing about private pages")
 (Beat "check-line" "check-line" zo.id
 "Zo opens their own notebook toward themselves, finds the line ‘A bird waits by the window,’ and reads it quietly to check it is the one they meant. Ella looks away from the other pages. Zo closes the notebook on the stand again and tells the group the selected line is the one they are willing to share. No one else has looked through or taken the notebook."
 "Zo selected the bird-at-the-window line and closed the notebook again." :after #("ask-private") :pattern "check the selected line with ?thing" :reveal #(#(permission stand)))
 (Beat "prepare-copy" "prepare-copy" dian.id
 "Dian puts a separate blank sheet on the public board. Zo can copy only the selected line onto it if they choose; the sheet is not a page torn from the notebook. Ella tests where she can stand to read the sheet without leaning over the private notebook. The sheet remains blank while Zo considers both methods."
 "A separate blank sheet is ready without exposing the notebook." :after #("check-line") :pattern "prepare the separate sheet with ?thing" :reveal #(#(copy board)))
 (Beat "try-spoken" "try-spoken" ella.id
 "Ella and Zo practice the speaking arrangement without saying the private line yet. Zo will read the chosen words from the notebook while Ella listens from the checked place, then close it again. Ella says she can ask Zo to repeat the line rather than reaching for the book. Dian agrees that listening does not make a paper copy for anyone to keep."
 "Ella can listen and ask for a repeat without taking the notebook." :after #("prepare-copy") :pattern "try the listening plan with ?thing")
 (Beat "compare-plans" "compare-plans" zo.id
 "Zo compares the two options. A separate copy would let Ella read the selected line again after Zo closes the notebook. A spoken reading lets Ella hear it now without leaving a copy. Both keep the rest private, and Ella accepts either. Dian asks Zo to choose before any line is copied or spoken to Ella."
 "Zo can share a separate copy or read the selected line aloud." :after #("try-spoken") :pattern "compare the sharing plans with ?thing")
 (Beat "discuss-choice" "discuss-choice" zo.id
 "Zo says they like that Ella asked instead of taking the book. They want to decide whether Ella should have a line to look at afterward or hear it only during this visit. Ella says she will respect either answer and ask again before sharing it with anyone else. Dian will keep the path clear and will not handle Zo's notebook."
 "Zo chooses whether a separate copy remains after the visit." :after #("compare-plans") :pattern "discuss the sharing choice with ?thing")
 (Beat "choose-copy" "choose-copy" zo.id
 "Zo chooses the separate copy. They open their notebook toward themselves and write only the bird-at-the-window line on the blank sheet. They close the notebook and place it back on their stand. Dian writes ONE SHARED LINE on a separate note beside the copy. Ella can now read the actual copy without opening the notebook; she has not checked it yet."
 "Zo copies only the selected line and closes the notebook." :after #("discuss-choice") :group "choice" :pattern "choose the separate copy with ?thing" :reveal #(#(copy-line copy) #(copy-note board)))
 (Beat "finish-copy" "finish-copy" ella.id
 "Ella reads the actual separate copy: ‘A bird waits by the window.’ Zo confirms that is the line they chose and that no other page was copied. Ella agrees to ask before sharing the copy further. The copy and note remain on the public board for her to use, while Zo's notebook stays closed on its own stand. The family path remains clear."
 "Ella checked the separate copy; the rest of Zo's notebook remains private." :after #("choose-copy") :group "ending" :pattern "finish the copied line with ?thing")
 (Beat "choose-spoken" "choose-spoken" zo.id
 "Zo chooses to read the selected line aloud and leave no copy. They take their own notebook from the stand and find the chosen line while Ella waits without turning pages. Dian puts READ ALOUD, NO COPY on a separate note. The blank sheet remains on the board, and the line has not yet been spoken to Ella."
 "Zo chooses to read the line aloud; the sheet remains blank." :after #("discuss-choice") :group "choice" :pattern "choose the spoken line with ?thing" :reveal #(#(notebook.id zo.id) #(spoken-note board)))
 (Beat "finish-spoken" "finish-spoken" ella.id
 "Zo reads, ‘A bird waits by the window.’ Ella repeats the words and Zo confirms she heard the selected line. Zo closes their notebook and returns it to the stand. Ella agrees to ask before sharing the words further; the separate sheet remains blank. Dian checks the family path is clear, and no other notebook page has been shown."
 "Ella heard the selected line; Zo's notebook is closed and no copy was made." :after #("choose-spoken") :group "ending" :pattern "finish the spoken line with ?thing" :reveal #(#(notebook.id stand)))
 (Beat "ask-home" "ask-home" dian.id
 "Dian points to the family door and fixed doormat at 25 Violet Row. The visitor can take part from outside, but cannot enter the home. The doormat belongs to the house and may not be shifted or taken; it is not used as a reading board. The separate stand and board leave room for family and neighbors to pass."
 "The private home and fixed doormat stay outside the sharing task." :after #("ask-dian") :pattern "ask ?thing about the home")
 (Beat "ask-owner" "ask-owner" zo.id
 "Zo shows the closed notebook from their own stand. It belongs to them and is kept at the family home. Zo may take or lend it; Dian cannot take it without Zo's permission. Ella says she is not asking for a loan, only for the selected line Zo chooses to share. Zo keeps the right to close the book and stop the reading."
 "Zo owns the notebook and has not lent the rest of it to anyone." :after #("check-path") :pattern "ask ?thing about ownership")
 (Beat "ask-line" "ask-line" zo.id
 "Zo repeats what they selected: the line about a bird waiting by the window. They are willing to share that line with Ella, not the other pages. Dian says that selecting a line does not automatically make a copy or mean it has already been spoken. The method of sharing belongs to Zo’s choice."
 "Zo selected one line Zo will share without exposing other pages." :after #("check-line") :pattern "ask ?thing about the selected line")
 (Beat "ask-sheet" "ask-sheet" ella.id
 "Ella points to the separate sheet on the board. She says a copy would contain only the words Zo chooses, and she would ask before showing it to anyone else. If Zo reads aloud instead, the sheet can stay blank. Dian confirms that the sheet is not taken from the notebook and does not require the visitor to touch it."
 "The separate sheet can hold a chosen copy or remain blank." :after #("prepare-copy") :pattern "ask ?thing about the sheet")
 (Beat "ask-listen" "ask-listen" ella.id
 "Ella describes the listening plan: Zo reads the chosen line, Ella listens, and either can ask for a repeat. Ella need not take or turn the notebook. She says she can respect the same private boundary whether a copy is made or not. Dian will watch the path while the family talks outside."
 "Ella can listen without handling the notebook." :after #("try-spoken") :pattern "ask ?thing about listening")
 (Beat "ask-consent" "ask-consent" dian.id
 "Dian repeats Zo's boundary: one selected line may be shared with Ella; the rest of the notebook remains private. Zo's choice determines whether the selected line is copied or spoken. Ella agrees to ask before passing the words onward. The family can check the actual result without treating a single shared line as permission to search other pages."
 "The permission covers one line and the method Zo selects." :after #("discuss-choice") :pattern "ask ?thing about permission")
 ) :rooms [road.id home.id] :closed [home.id] :cast {zo.id road.id dian.id road.id ella.id road.id} :props {notebook.id home.id mat.id home.id stand None board None copy None copy-line None spoken-note None copy-note None permission None test-card None}
 :local {stand (Entity "feature" "Zo's notebook stand" #("notebook stand" "stand") "A separate stand for Zo's closed notebook outside the family home.") board (Entity "feature" "public copy board" #("board") "A separate board for a blank or copied sheet, clear of the path.") copy (Entity "feature" "separate copy sheet" #("copy sheet") "A separate sheet that begins blank and may hold only the selected line.") copy-line (Entity "item" "copied bird line" #("copied line") "A bird waits by the window.") spoken-note (Entity "item" "spoken sharing note" #("spoken note") "READ ALOUD, NO COPY.") copy-note (Entity "item" "copy sharing note" #("copy note") "ONE SHARED LINE; ask Zo before sharing farther.") permission (Entity "item" "one line permission note" #("permission note") "Zo permits sharing the selected bird line with Ella, not the other pages.") test-card (Entity "item" "listening practice card" #("practice card") "A separate card for discussing the listening position.")}
 :fixtures [notebook.id mat.id stand board copy copy-line spoken-note copy-note permission test-card] :open-holders {stand "on" board "on" copy "on"} :aliases {zo.id #("zo") dian.id #("dian") ella.id #("ella") notebook.id #("notebook") mat.id #("doormat")} :answers {"permission" consent-answer "result" result-answer "selected line" page-answer "where is the notebook" (fn [w] (at-item w notebook.id)) "where is the copy sheet" (fn [w] (at-item w copy))} :village v))
(setv entry-room road.id anchor-facts #("primrose-25-violet-row" "primrose-25-violet-row-doormat" "zo-webb" "zo-webb-notebook" "dian-webb" "ella-webb" "violet-row"))
(setv walkthroughs {"finish-copy" #("ask zo about the notebook" "ask ella about the line" "ask dian about the work place" "check the family path with dian" "ask zo about private pages" "check the selected line with zo" "prepare the separate sheet with dian" "try the listening plan with ella" "compare the sharing plans with zo" "discuss the sharing choice with zo" "choose the separate copy with zo" "finish the copied line with ella") "finish-spoken" #("ask zo about the notebook" "ask ella about the line" "ask dian about the work place" "check the family path with dian" "ask zo about private pages" "check the selected line with zo" "prepare the separate sheet with dian" "try the listening plan with ella" "compare the sharing plans with zo" "discuss the sharing choice with zo" "choose the spoken line with zo" "finish the spoken line with ella")})
(setv optional-walkthroughs {"finish-spoken" #("ask zo about the notebook" "ask ella about the line" "ask dian about the work place" "ask dian about the home" "check the family path with dian" "ask zo about ownership" "ask zo about private pages" "check the selected line with zo" "ask zo about the selected line" "prepare the separate sheet with dian" "ask ella about the sheet" "try the listening plan with ella" "ask ella about listening" "compare the sharing plans with zo" "discuss the sharing choice with zo" "ask dian about permission" "choose the spoken line with zo" "finish the spoken line with ella")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"One tool window, one owner, and two ways to help."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) window (village.fact "tool-window") marker (village.fact "tool-window-marker") trowel (village.fact "shed-trowel") bed (village.fact "bed-three") street (village.one window.id "street") salim (village.fact "salim-dari") mei (village.fact "mei-vale") ada (village.fact "ada-firth") soil "counter-practice-soil" tray "counter-soil-tray" note "counter-loan-note" paper "counter-paper-layout")
(assert (= (get window.fields "access") "public"))
(assert (= (marker.one "kept-at") window.id))
(assert (marker.allowed? "shift" salim.id))
(assert (= (trowel.one "owner") salim.id))
(assert (= (trowel.one "kept-at") window.id))
(assert (trowel.allowed? "lend" salim.id))
(assert (trowel.allowed? "borrow" mei.id))
(assert (trowel.allowed? "return" mei.id))
(assert (not (trowel.allowed? "borrow" ada.id)))
(assert (= (get bed.fields "access") "public"))
(setv entry-room street.id anchor-facts #("tool-window" "tool-window-marker" "shed-trowel" "bed-three" "alder-close" "salim-dari" "mei-vale" "ada-firth"))
(defn result [w] (cond (in "mei-end" w.story) "Mei borrowed Salim's trowel, moved soil in the practice tray, and returned it to the Tool Window. Ada waited for her own turn." (in "salim-end" w.story) "Salim used his own trowel to move soil for Ada and put it back at the Tool Window. Mei practiced the layout on paper." True "The group has not yet chosen how to use the trowel."))
(defn permission-answer [w] "Salim owns the trowel and may lend it; Mei has a recorded permission to borrow and return it. Ada has no recorded borrowing permission here.")
(setv story-type
 (connected-story "The Trowel at the Window" street.id
  "Salim's trowel is kept at the public Garden Tool Window on Alder Close. Mei wants to practice moving a little loose soil; Ada wants a small tray prepared for her own garden work. Salim owns the trowel, and Mei has permission to borrow and return it. Ada does not have that recorded permission. Salim can lend it to Mei for a turn, or use it himself to prepare Ada's tray while Mei practices a layout on paper."
  "Agree whose task comes first, carry out the work, and return the trowel to its place."
  {"mei-end" #("mei-borrowed" "Mei borrowed and returned the trowel.") "salim-end" #("salim-helped" "Salim prepared Ada's tray himself.")}
  #((Beat "heard" "ask-trowel" salim.id
      "Salim points to the trowel at the public Tool Window. ‘It is mine, and Mei may borrow and return it. Ada has asked for help, but she has no recorded permission to borrow it here. I can use my own tool for her instead.’ Mei says she would like to try it herself."
      "Salim explained ownership and Mei's borrowing permission." :reveal #(#(salim.id window.id) #(mei.id window.id) #(ada.id window.id)) :pattern "ask ?thing about the trowel")
    (Beat "heard-mei" "ask-practice" mei.id
      "Mei wants to move a little loose soil from one side of a practice tray to the other, without touching the planted bed. Ada needs a small tray prepared for her work. Both tasks use the one trowel, so the group can do one first. Salim says they should not give Ada the tool as if she had a borrowing permission she does not have."
      "Mei and Ada both need a turn with one tool." :after #("heard") :reveal #(#(tray window.id) #(soil tray)) :pattern "ask ?thing about the practice")
    (Beat "heard-ada" "ask-tray" ada.id
      "Ada says Salim may prepare the tray for her; she does not need to hold his trowel. She can wait if Mei practices first. Mei says a paper layout would still be useful if Salim helps Ada now, but she would not feel the tool in her hand today. Salim asks both to choose a first task."
      "Ada can accept Salim's help or wait while Mei borrows the tool." :after #("heard-mei") :pattern "ask ?thing about the tray")
    (Beat "detail-window" "detail-window" salim.id
      "Salim says the Garden Tool Window is public and is where his trowel is kept. The shed itself is a staff place, but this conversation and the handoff happen at the outside window. He brings the group there so the actual tool and its return place are visible."
      "The group discussed window." :after #("heard-ada") :pattern "ask ?thing about the tool window")
    (Beat "detail-marker" "detail-marker" salim.id
      "The window marker belongs to the shed and stays at the Tool Window. Salim may shift it, but has no need to move it for this turn. Mei points to the separate trowel so nobody mistakes the sign for the tool. Ada can find the counter without taking the marker."
      "The group discussed marker." :after #("heard-ada") :pattern "ask ?thing about the window marker")
    (Beat "detail-owner" "detail-owner" salim.id
      "Salim says the trowel is his, although it is kept at the public window. He may lend it, and Mei has a recorded permission to borrow and return it. Ada has no recorded borrowing permission here. Salim can use his own trowel to help her rather than invent a permission."
      "The group discussed owner." :after #("heard-ada") :pattern "ask ?thing who owns the trowel")
    (Beat "detail-mei" "detail-mei" mei.id
      "Mei wants to feel how the trowel moves loose soil. She may borrow and return it, and Salim offers a short turn if the group chooses that plan. She agrees to use the separate tray, not the planted bed, and to hand the trowel back to its window place afterward."
      "The group discussed mei." :after #("heard-ada") :pattern "ask ?thing about borrowing")
    (Beat "detail-ada" "detail-ada" ada.id
      "Ada would like the soil tray prepared now, but can wait while Mei has a short tool turn. If Salim does the work for her, she can point to the side she needs without borrowing his trowel. She asks that the note say whether her tray was actually prepared."
      "The group discussed ada." :after #("heard-ada") :pattern "ask ?thing about waiting")
    (Beat "detail-soil" "detail-soil" mei.id
      "Mei points to the little amount of loose soil in the separate tray. The practice is to move it from one side to the other. No seeds need to be taken from their tin and no soil in the planted bed is moved. Salim agrees the tray is enough for this lesson."
      "The group discussed soil." :after #("heard-ada") :pattern "ask ?thing about the loose soil")
    (Beat "detail-bed" "detail-bed" salim.id
      "Salim points toward public Garden Bed Three. It has its own work and should not be changed for this small practice. The separate tray keeps the task away from plants and seeds. Ada agrees to say “tray” when she describes what she needs."
      "The group discussed bed." :after #("heard-ada") :pattern "ask ?thing about bed three")
    (Beat "detail-paper" "detail-paper" mei.id
      "Mei can draw the two sides of a tray on separate paper and show the intended move with an arrow. The drawing can help her explain the task, but it does not give her the feel of the trowel or actually move soil. She may make the layout before choosing or keep it for a later lesson."
      "The group discussed paper." :after #("heard-ada") :pattern "ask ?thing about a paper layout")
    (Beat "detail-return" "detail-return" salim.id
      "Salim asks that the trowel go back to the Tool Window after either plan. Mei has permission to return it after borrowing; Salim can return his own tool if he uses it. A completed handoff should change its actual place, not only be written on a note."
      "The group discussed return." :after #("heard-ada") :pattern "ask ?thing about returning the trowel")
    (Beat "detail-choice" "detail-choice" ada.id
      "Ada says Mei’s turn gives Mei real tool practice but leaves Ada’s tray waiting. Salim’s help prepares the tray now while Mei uses a paper layout and waits for a later tool turn. Both agree they can accept either order. Salim asks them to choose one actual first task."
      "The group discussed choice." :after #("heard-ada") :pattern "ask ?thing what each first task costs")
    (Beat "detail-count" "detail-count" mei.id
      "Mei suggests a separate note naming who used the trowel and what remains to do. If she borrows it, Ada’s tray is still waiting. If Salim helps Ada, Mei’s paper is not the same as using the tool. Salim agrees to record the real result and return place."
      "The group discussed count." :after #("heard-ada") :pattern "ask ?thing about the turn note")
    (Beat "paper-first" "make-paper-first" mei.id
      "Mei draws the two sides of the practice tray on separate paper before either tool plan is chosen. She points from left to right to show the move she wants to try. Ada understands the intended direction, and Mei keeps the paper. This plan is useful either way, but drawing it has not moved any soil."
      "Mei made a paper layout before choosing a tool turn." :after #("heard-ada") :reveal #(#(paper mei.id)) :pattern "make a paper layout with ?thing")
    (Beat "check-window" "check-window" salim.id
      "Salim points to his trowel at the Tool Window and to the separate window marker. Mei names the trowel as the tool she may borrow and return; Ada names the marker as the place sign that stays. Salim sets a turn note at the window so the group can record the actual handoff."
      "The trowel and the window marker were identified separately." :after #("heard-ada") :reveal #(#(note window.id)) :pattern "check the window objects with ?thing")
    (Beat "mei-choice" "choose-mei" mei.id
      "Mei chooses to practice first. Salim lends her his trowel at the Tool Window. She carries it to the separate soil tray while Ada waits; no seeds or planted part of Bed Three are touched. Salim asks Mei to return the tool when the short turn is finished."
      "Salim lent the trowel to Mei for a short practice." :after #("heard-ada") :group "first" :reveal #(#(trowel.id mei.id)) :pattern "choose mei practice with ?thing")
    (Beat "mei-work" "work-mei" mei.id
      "Mei moves a small amount of loose soil from the left side of the tray to the right. She tries once more, leaving a clear space on the left. Ada watches and says she can wait for her own prepared tray. Mei describes where the soil went, rather than claiming the planted bed changed."
      "Mei moved the practice soil to one side of the tray." :after #("mei-choice") :pattern "move the practice soil with ?thing")
    (Beat "mei-end" "return-mei" mei.id
      "Mei returns Salim's trowel to its place at the Tool Window, as her permission allows. Salim checks the tool is back and writes a turn note. Ada has waited and her tray is not yet prepared; the soil in the practice tray has moved. The window marker remains in place and the planted bed was left alone."
      "Mei returned the trowel; Ada's task remains waiting." :after #("mei-work") :reveal #(#(trowel.id window.id) #(note salim.id)) :pattern "return the trowel with ?thing")
    (Beat "salim-choice" "choose-salim" ada.id
      "Ada chooses to have Salim prepare her tray now, and Mei agrees to use paper for her own layout. Salim takes his trowel from the window himself. Ada points to the side where she wants the loose practice soil; she does not borrow the tool. The planted bed and its seeds stay untouched."
      "Salim took his own trowel to prepare Ada's tray." :after #("heard-ada") :group "first" :reveal #(#(trowel.id salim.id)) :pattern "choose salim help with ?thing")
    (Beat "salim-work" "work-salim" salim.id
      "Salim moves a little loose soil to the side Ada indicates. Ada checks the clear space, while Mei draws two sides of a tray on separate paper. Mei points to where she would move soil but has not used the trowel. Salim puts the tool down only after checking that Ada's tray is ready."
      "Salim prepared Ada's tray and Mei made a paper layout." :after #("salim-choice") :reveal #(#(paper mei.id)) :pattern "prepare ada tray with ?thing")
    (Beat "salim-end" "return-salim" salim.id
      "Salim returns his trowel to its place at the Tool Window. Ada receives the prepared tray, and Mei records the turn and keeps her paper layout for a future tool lesson. Mei has not held the trowel today. The window marker remains in place, and no soil was moved in the planted bed."
      "Ada's tray is ready; the trowel is back and Mei has a paper plan." :after #("salim-work") :reveal #(#(trowel.id window.id) #(tray ada.id) #(note mei.id)) :pattern "finish the tray help with ?thing"))
  :rooms [street.id window.id bed.id] :cast {salim.id street.id mei.id street.id ada.id street.id}
  :props {marker.id window.id trowel.id window.id tray None soil None note None paper None}
  :local {paper (Entity "item" "Mei's paper layout" #("paper layout" "paper") "Mei's two-sided practice layout for moving soil.") tray (Entity "feature" "the loose-soil tray" #("tray") "A separate tray holding a little loose practice soil.") soil (Entity "feature" "the practice soil" #("soil") "Loose soil in the separate tray, away from the planted bed.") note (Entity "item" "the counter turn note" #("turn note" "note") "A separate note for the work completed or still waiting.")}
  :fixtures [marker.id trowel.id tray soil note paper] :open-holders {tray "on"} :aliases {salim.id #("salim") mei.id #("mei") ada.id #("ada")}
  :answers {"who may borrow the trowel" permission-answer "what work happened" result "where is the trowel" (fn [w] (at-item w trowel.id)) "where is the soil tray" (fn [w] (at-item w tray)) "where is the turn note" (fn [w] (at-item w note))} :village village))
(defclass CounterTrowel [story-type]
 (defn description [self item]
  (if (= item soil)
   (cond (in "mei-work" self.story) "Mei moved the loose practice soil to the right side of the tray." (in "salim-work" self.story) "Salim moved the loose practice soil to the side Ada requested." True (.description (super) item))
   (.description (super) item))))
(setv story-type CounterTrowel)
(setv walkthroughs {"mei-end" #("ask salim about the trowel" "go to garden tool window" "ask mei about the practice" "ask ada about the tray" "choose mei practice with mei" "move the practice soil with mei" "return the trowel with mei") "salim-end" #("ask salim about the trowel" "go to garden tool window" "ask mei about the practice" "ask ada about the tray" "choose salim help with ada" "prepare ada tray with salim" "finish the tray help with salim")})
(setv optional-walkthroughs {"salim-end" #("ask salim about the trowel" "go to garden tool window" "ask mei about the practice" "ask ada about the tray" "ask salim about the tool window" "ask salim about the window marker" "ask salim who owns the trowel" "ask mei about borrowing" "ask ada about waiting" "ask mei about the loose soil" "ask salim about bed three" "ask mei about a paper layout" "ask salim about returning the trowel" "ask ada what each first task costs" "ask mei about the turn note" "make a paper layout with mei" "check the window objects with salim" "choose salim help with ada" "prepare ada tray with salim" "finish the tray help with salim")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

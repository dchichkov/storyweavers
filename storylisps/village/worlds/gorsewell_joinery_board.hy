"One spare board can serve two different plans."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) shop (village.fact "well-steps-joinery") line (village.fact "well-steps-joinery-cutting-line") marker (village.fact "well-steps-joinery-cutting-line-location-marker") street (village.one shop.id "street") dev (village.fact "dev-patel") jemal (village.fact "jemal-kade") kiran (village.fact "kiran-patel") sena (village.fact "sena-yildiz") board "joinery-spare-board" first "joinery-first-marker" second "joinery-second-marker" plan "joinery-board-note")
(assert (= (get shop.fields "access") "staff"))
(assert (in dev.id (shop.targets "stewards")))
(assert (in jemal.id (shop.targets "workers")))
(assert (= (line.one "building") shop.id))
(assert (= (marker.one "kept-at") line.id))
(assert (marker.allowed? "shift" dev.id))
(assert (in kiran.id (dev.targets "child")))
(setv entry-room street.id anchor-facts #("well-steps-joinery" "well-steps-joinery-cutting-line" "well-steps-joinery-cutting-line-location-marker" "haw-lane" "dev-patel" "jemal-kade" "kiran-patel" "sena-yildiz"))
(defn result [w] (cond (in "whole-end" w.story) "Kiran took the one whole board for a sign. Sena waits for wood for her marker; the board was not cut." (in "split-end" w.story) "Jemal cut two shorter markers from the spare board. Kiran and Sena each took one, and the whole sign board is no longer one piece." True "The group has not yet decided how to use the spare board."))
(defn comparison [w] (if (in "tested" w.story) "The whole board fits Kiran's sign. A paper layout also leaves room for two short markers and the cuts, but those markers are too short for the whole sign." "The sign and marker layouts have not both been checked."))
(setv story-type
 (connected-story "One Board on the Bench" street.id
  "Dev manages the staff-only Well Steps Joinery. Kiran wants a whole spare board for a sign; Sena could use a shorter piece for a marker. Jemal can cut the board into two short markers if everyone agrees, but the whole sign piece would be gone. Dev offers a supervised visit and a paper layout so the group can compare what fits before choosing."
  "Check the board against both plans, hear each person, and choose whether to cut."
  {"whole-end" #("whole-sign" "Kiran took the whole board for a sign.") "split-end" #("two-markers" "The board became two short markers.")}
  #((Beat "invited" "ask-board" dev.id
      "Dev says the joinery is a staff place and invites the group inside for this check. ‘The spare board is ours to offer. Jemal will handle any cutting. Kiran wants a sign and Sena wants a marker, so we will compare the plans before deciding.’ Kiran and Sena agree to look without using the saw."
      "Dev invited the group to compare two plans for the board." :reveal #(#(dev.id shop.id) #(jemal.id shop.id) #(kiran.id shop.id) #(sena.id shop.id)) :pattern "ask ?thing about the board")
    (Beat "heard-kiran" "ask-sign" kiran.id
      "Kiran places a paper sign shape beside the whole spare board. It fits along the length, with a little room left. ‘I wanted this whole piece,’ Kiran says. Sena points to her shorter marker shape and asks whether two short pieces could come from it instead. Dev asks Jemal to check with a paper layout, allowing room for both cuts."
      "Kiran's sign shape fits the whole board." :after #("invited") :reveal #(#(board shop.id)) :pattern "ask ?thing about the sign")
    (Beat "tested" "test-layout" jemal.id
      "Jemal lays two short paper marker shapes along the spare board, leaving a visible gap at each intended cut. Both shapes fit with that space. He then lays the longer sign shape over one short marker: it reaches beyond the short piece. ‘The two short pieces will not make the original whole sign,’ he says. Kiran and Sena agree they can see the trade."
      "The board fits two short markers with cut space, or one whole sign." :after #("heard-kiran") :pattern "test the paper layout with ?thing")
    (Beat "heard-sena" "ask-needs" sena.id
      "Sena says a short marker would help her today; she can wait if Kiran keeps the whole sign board. Kiran would like the sign but can use a short marker for a smaller task if they cut the board. Dev says neither person must give up a plan without agreeing. Jemal will not cut until the group settles it."
      "Kiran and Sena can agree to a whole sign or two short markers." :after #("tested") :pattern "ask ?thing about the two needs")
    (Beat "detail-shop" "detail-shop" dev.id
      "Dev manages the staff joinery and invited the visitors in for this supervised comparison. They may watch and point to the paper shapes, but the saw and other tools remain for staff. Jemal is a worker here and will make any cuts. The invitation does not let visitors take other wood."
      "The group discussed shop." :after #("heard-sena") :pattern "ask ?thing about the joinery")
    (Beat "detail-owner" "detail-owner" dev.id
      "Dev says the spare board belongs to the joinery and he can offer it for one of these plans. It has not yet been promised to either Kiran or Sena. He will listen to both before deciding. The Cutting Line marker remains at its place and is not one of the requested pieces."
      "The group discussed owner." :after #("heard-sena") :pattern "ask ?thing about the spare board")
    (Beat "detail-sign" "detail-sign" kiran.id
      "Kiran lays the long paper sign shape along the whole board. It fits with some room at the end. Kiran wants that length in one piece for the original sign. A short marker would still be useful for a smaller task, but it would not be the long sign Kiran first planned."
      "The group discussed sign." :after #("heard-sena") :pattern "ask ?thing about the sign shape")
    (Beat "detail-marker" "detail-marker" sena.id
      "Sena needs a short piece for a marker. She can accept one of two short pieces if the board is cut, or wait for another piece if Kiran keeps the whole board. She asks Dev not to say she has what she needs unless she actually receives a piece."
      "The group discussed marker." :after #("heard-sena") :pattern "ask ?thing about her marker")
    (Beat "detail-cuts" "detail-cuts" jemal.id
      "Jemal points to the spaces left between the paper marker shapes and at the intended cut. The cutting tool removes a small amount, so they cannot treat two touching paper shapes as proof by themselves. In this layout both short shapes fit with the marked cut space included."
      "The group discussed cuts." :after #("heard-sena") :pattern "ask ?thing about room for cuts")
    (Beat "detail-length" "detail-length" kiran.id
      "Kiran places the long sign shape beside one short paper marker. The sign shape goes past its end. Jemal says putting two cut pieces next to each other would not make the original single board whole. Kiran can choose a marker today or keep the uncut sign piece."
      "The group discussed length." :after #("heard-sena") :pattern "ask ?thing about the whole length")
    (Beat "detail-need" "detail-need" sena.id
      "Sena says waiting means she leaves without a wood marker today and must find another piece later. Kiran says keeping the board would meet the sign need. Dev asks Sena whether she can accept that cost before giving the whole board away. She says she will choose with Kiran."
      "The group discussed need." :after #("heard-sena") :pattern "ask ?thing what waiting means")
    (Beat "detail-two" "detail-two" kiran.id
      "Kiran can use one short marker for a smaller task if the board is cut, and Sena can use the other. Kiran would still need another whole board for the original sign. Jemal says both people must agree before he makes the irreversible cuts."
      "The group discussed two." :after #("heard-sena") :pattern "ask ?thing about two short markers")
    (Beat "detail-paper" "detail-paper" jemal.id
      "Jemal uses paper shapes rather than cutting the board to see which plans fit. He keeps the lower ends together and leaves visible space for cuts. The paper can be lifted away without changing the wood. Kiran asks to compare the long shape with a short piece before any actual cut."
      "The group discussed paper." :after #("heard-sena") :pattern "ask ?thing about the paper layout")
    (Beat "detail-saw" "detail-saw" dev.id
      "Dev says only Jemal will handle the cutting tool for this job. Kiran and Sena can stand back and check the paper layout first. The public street is outside, and the staff shop is available to them only under Dev’s invitation. The decision does not require anyone else to use the saw."
      "The group discussed saw." :after #("heard-sena") :pattern "ask ?thing about the saw")
    (Beat "detail-mark" "detail-mark" jemal.id
      "The Cutting Line marker belongs to the joinery and is kept at the staff work place. Dev may shift it, but Jemal does not need to move it for this comparison. It is not a wooden marker for Sena. Sena points to the separate paper shape she has asked for."
      "The group discussed mark." :after #("heard-sena") :pattern "ask ?thing about the cutting line marker")
    (Beat "detail-agree" "detail-agree" sena.id
      "Sena says she does not want the whole board cut merely because she asked for a marker. Kiran says they do not want Sena promised a piece that the sign plan cannot give her. Dev asks both to state a choice and accept its cost before he gives or cuts the spare."
      "The group discussed agree." :after #("heard-sena") :pattern "ask ?thing about agreeing")
    (Beat "detail-note" "detail-note" dev.id
      "Dev will write what actually happened. If Kiran gets the whole board, the note can say Sena still needs a marker. If Jemal cuts two markers, it can say Kiran still needs a long sign board. It will not count a hoped-for later piece as one already received."
      "The group discussed note." :after #("heard-sena") :pattern "ask ?thing about the plan note")
    (Beat "detail-later" "detail-later" kiran.id
      "Kiran may ask for another board later if they choose two markers now. Dev cannot promise there will be one today. Sena may also look for a short piece later if Kiran keeps this board whole. The present choice changes what wood they actually leave with."
      "The group discussed later." :after #("heard-sena") :pattern "ask ?thing about finding another board")
    (Beat "detail-choice" "detail-choice" jemal.id
      "Jemal says a cut turns one whole board into separate pieces and removes a little wood. It cannot be undone by pushing the ends together. Kiran repeats the trade: a whole sign board for one person now, or two short markers for both. Sena asks to make the choice together."
      "The group discussed choice." :after #("heard-sena") :pattern "ask ?thing what each cut would mean")
    (Beat "whole-choice" "choose-whole" kiran.id
      "Kiran asks to keep the board whole for the sign. Sena agrees to wait for another piece for her marker. Dev offers the whole board to Kiran; Jemal leaves the cutting tools alone. The choice meets the sign need today but does not give Sena a wood marker."
      "Kiran and Sena agreed to keep the board whole." :after #("heard-sena") :group "board" :reveal #(#(board kiran.id) #(plan shop.id)) :pattern "choose the whole board with ?thing")
    (Beat "whole-check" "check-whole" sena.id
      "Sena checks the board with Kiran: it is still one piece and the sign shape fits. Kiran thanks her for waiting. Dev writes a note that Sena still needs a marker, rather than claiming she received one. Jemal keeps the Cutting Line marker at its place."
      "The whole board fits; Sena's marker remains a future need." :after #("whole-choice") :pattern "check the whole board with ?thing")
    (Beat "whole-end" "finish-whole" dev.id
      "Dev gives Kiran the whole board for the sign and keeps the note about Sena's waiting marker. Sena leaves without her piece today. Jemal has not cut the board, so Kiran keeps its full length. The staff joinery remains under Dev's care."
      "Kiran received the whole board and Sena waits." :after #("whole-check") :reveal #(#(plan dev.id)) :pattern "finish the whole board plan with ?thing")
    (Beat "split-choice" "choose-split" kiran.id
      "Kiran agrees to give up the whole sign piece and use a short marker instead. Sena agrees to take the other short marker. Dev approves the use of the spare board, and Jemal cuts at the checked lines while the visitors stand back. The board is now two separate short pieces; its whole length before the cuts cannot be recovered."
      "Jemal cut the whole board into two short markers." :after #("heard-sena") :group "board" :reveal #(#(board dev.id) #(first shop.id) #(second shop.id) #(plan shop.id)) :pattern "choose the two markers with ?thing")
    (Beat "split-check" "check-markers" sena.id
      "Sena compares each cut marker with the short paper shape. Both reach its end. Kiran lays the longer sign shape beside one and sees it extend past the end. Jemal puts the cutting tools away; Dev writes ‘two short markers, no whole sign board’ on the note."
      "Both markers match the short shape; neither is the whole sign piece." :after #("split-choice") :pattern "check the two markers with ?thing")
    (Beat "split-end" "finish-split" dev.id
      "Dev gives one marker to Kiran and one to Sena. Both have a useful short piece today; Kiran will need another whole board for the original sign. Jemal keeps the tools at the staff joinery. The cut was real and cannot be reversed by putting the pieces together."
      "Kiran and Sena each received one short marker." :after #("split-check") :reveal #(#(first kiran.id) #(second sena.id) #(plan dev.id)) :pattern "finish the two markers with ?thing"))
  :rooms [street.id shop.id line.id] :cast {dev.id street.id jemal.id street.id kiran.id street.id sena.id street.id}
  :props {marker.id line.id board None first None second None plan None}
  :local {board (Entity "item" "the spare whole board" #("board") "One whole spare board, long enough for Kiran's sign shape.") first (Entity "item" "Kiran's short marker" #("first marker") "One short marker cut from the spare board.") second (Entity "item" "Sena's short marker" #("second marker") "The other short marker cut from the spare board.") plan (Entity "item" "the board plan note" #("plan note" "note") "A note recording who received wood and what remains to be done.")}
  :fixtures [marker.id board first second plan] :aliases {dev.id #("dev") jemal.id #("jemal") kiran.id #("kiran") sena.id #("sena")}
  :answers {"what happened to the board" result "what did the layout show" comparison "where is the spare board" (fn [w] (at-item w board)) "where is the first marker" (fn [w] (at-item w first)) "where is the second marker" (fn [w] (at-item w second))} :village village))
(defclass BoardChoice [story-type]
 (defn before-travel [self room]
  (when (and (in room [shop.id line.id]) (not (in "invited" self.story)))
   (raise (RuleError "Dev manages the staff joinery. Ask for his invitation before entering.")))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item board)
   (cond (in "split-choice" self.story) "The spare board has been cut into two short markers; it is no longer one whole sign piece." (in "whole-choice" self.story) "The spare board remains whole for Kiran's sign." True (.description (super) item))
   (.description (super) item))))
(setv story-type BoardChoice)
(setv walkthroughs {"whole-end" #("ask dev about the board" "go to well steps joinery" "ask kiran about the sign" "test the paper layout with jemal" "ask sena about the two needs" "choose the whole board with kiran" "check the whole board with sena" "finish the whole board plan with dev") "split-end" #("ask dev about the board" "go to well steps joinery" "ask kiran about the sign" "test the paper layout with jemal" "ask sena about the two needs" "choose the two markers with kiran" "check the two markers with sena" "finish the two markers with dev")})
(setv optional-walkthroughs {"split-end" #("ask dev about the board" "go to well steps joinery" "ask kiran about the sign" "test the paper layout with jemal" "ask sena about the two needs" "ask dev about the joinery" "ask dev about the spare board" "ask kiran about the sign shape" "ask sena about her marker" "ask jemal about room for cuts" "ask kiran about the whole length" "ask sena what waiting means" "ask kiran about two short markers" "ask jemal about the paper layout" "ask dev about the saw" "ask jemal about the cutting line marker" "ask sena about agreeing" "ask dev about the plan note" "ask kiran about finding another board" "ask jemal what each cut would mean" "choose the two markers with kiran" "check the two markers with sena" "finish the two markers with dev")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

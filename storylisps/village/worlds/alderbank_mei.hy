"Mei makes a seed plan without opening the tin prematurely."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) mei (village.fact "mei-vale") mina (village.fact "mina-dari") salim (village.fact "salim-dari")
      tin (village.fact "seed-tin") bed (village.fact "bed-three") shed (village.fact "alderbank-garden-shed")
      street (village.one bed.id "street") paper "mei-seed-paper" row "mei-practice-row" card "mei-seed-plan")
(assert (= (tin.one "owner") mei.id))
(assert (= (get tin.fields "contents") "radish"))
(assert (= (get tin.fields "count") 12))
(assert (tin.allowed? "open" mei.id))
(assert (tin.allowed? "shift" mina.id))
(assert (= (get bed.fields "access") "public"))
(assert (= (get shed.fields "access") "staff"))
(assert (shed.allowed? "manage" salim.id))
(setv entry-room street.id anchor-facts #("mei-vale" "seed-tin" "bed-three" "alderbank-garden-shed" "mina-dari" "salim-dari" "alder-close"))
(defn outcome [w]
 (cond (in "row-finished" w.story) "Mei sowed six radish seeds in a short row and closed the tin with six left."
       (in "plan-finished" w.story) "Mei kept all twelve radish seeds in the closed tin and left a paper plan for a later sowing."
       True "Mei has not yet chosen whether to sow the row today."))
(defn seed-answer [w]
 (cond (in "row-finished" w.story) "Six seeds were sown; six remain in Mei's closed tin."
       (in "plan-finished" w.story) "All twelve seeds remain in Mei's closed tin."
       True "The tin starts with twelve radish seeds and remains closed during planning."))
(setv story-type
 (connected-story "Six Places in the Row" street.id
  "Mei has twelve radish seeds in her tin at Garden Bed Three. She wants to make a short row, but Mina suggests leaving the seeds closed until everyone agrees where the row can go. Salim looks after the staff garden shed; the bed itself is public. Mei can sow six seeds today or keep all twelve while leaving a clear paper plan."
  "Test the row on paper, agree how much of the bed to use, and let Mei decide whether to open her tin."
  {"row-finished" #("six-sown" "Mei sowed six seeds and kept six for later.") "plan-finished" #("plan-saved" "All twelve seeds remain closed with a paper plan.")}
  #((Beat "heard" "ask-seeds" mei.id
      "Mei says her tin holds twelve radish seeds and is on the dry ledge at the public bed. ‘I can open it, but I want to decide how many before I do.’ Mina suggests six places in a short row. Salim says the shed is staff space, but they can plan and work at the public bed without entering it."
      "Mei owns the tin and wants to decide before opening it." :pattern "ask ?thing about the seeds")
    (Beat "move" "walk-bed" mei.id
      "Mei leads the group from Alder Close to Garden Bed Three. She leaves her tin closed on the dry ledge. Mina brings paper for a practice row. Salim points out the bed marker, which belongs to the garden shed and stays where it is. The group can use the open bed without moving the marker or opening the shed."
      "The group reached the public bed and left the shed marker in place." :after #("heard") :reveal #(#(mei.id bed.id) #(mina.id bed.id) #(salim.id bed.id) #(paper bed.id) #(row bed.id) #(card bed.id)) :pattern "walk to the bed with ?thing")
    (Beat "test-row" "mark-places" paper
      "Mina marks six small circles on the paper, leaving a clear gap between each. Mei checks that she can point to each place without covering its neighbor. Salim asks her to count from either end. She gets six both ways. ‘This is a plan, not six seeds already planted,’ she says, and the tin stays closed."
      "The paper has six separate places; no seeds have been used." :after #("move") :pattern "mark six places on ?thing")
    (Beat "test-space" "check-row" row
      "Mei lays the paper beside the short part of the bed she wants to use. The row fits without reaching the shed marker or the path. Mina can reach each paper circle from the near side. Salim asks where the rest of the bed remains open. Mei points beyond the paper and leaves that space for a future plan."
      "A short six-place row fits while leaving the marker, path, and remaining bed clear." :after #("test-row") :pattern "check the space for ?thing")
    (Beat "ask-tin-detail" "ask-tin-detail" mei.id
      "Mei says the tin belongs to her and is kept on the dry ledge at the public bed. She can open it; Mina may shift it if needed, but the group will ask Mei before opening it. The tin starts with twelve radish seeds. Mei points out that the number is a starting count, not proof of how many will remain after sowing."
      "Mei owns and may open the tin; it starts with twelve radish seeds." :after #("test-space") :pattern "ask ?thing about the tin")
    (Beat "ask-marker-detail" "ask-marker-detail" salim.id
      "Salim says the marker belongs to the garden shed and he is allowed to shift it, but the short row can be planned without moving it. Mina checks the marker is visible from the path. Mei leaves space around it and decides her paper circles should not cover it. The shed itself remains staff space."
      "Salim kept the shed marker visible and in place." :after #("test-space") :pattern "ask ?thing about the bed marker")
    (Beat "ask-count-detail" "ask-count-detail" mina.id
      "Mina points to the six paper circles from left to right, then from right to left. The count stays six, but starting at either end may help someone notice a missed place. Mei asks whether that proves the circles are equally spaced. “No,” Mina says. “It checks the count; we still need to look at the gaps.”"
      "Counting both ways checks the number, not equal spacing." :after #("test-space") :pattern "ask ?thing about counting from both ends")
    (Beat "ask-gap-detail" "ask-gap-detail" mei.id
      "Mei points between two circles. She wants enough space to distinguish one place from the next. Salim asks if a paper gap guarantees how the plants will grow. Mei says no; it is a starting plan. They compare the gaps with their fingers and adjust one circle on the spare paper before using any seeds."
      "Mei adjusted a paper gap while keeping the seeds closed." :after #("test-space") :pattern "ask ?thing about the gaps")
    (Beat "ask-bed-detail" "ask-bed-detail" salim.id
      "Salim walks along the public bed and checks that the proposed row stays clear of the path. The dry ledge can hold the tin without putting it on damp soil. Mei asks whether the rest of the bed can stay available. Salim agrees to leave it for a later decision rather than treating the whole bed as used."
      "The short row leaves the path and remaining bed available." :after #("test-space") :pattern "ask ?thing about the bed space")
    (Beat "ask-half-detail" "ask-half-detail" mei.id
      "Mei chose six because it is half the twelve seeds in her tin, not because someone promised six plants. Mina asks what happens to the rest. “They stay in my tin for another decision,” Mei says. If no seeds are sown, all twelve remain. Salim writes the two possible counts on scrap paper so they can check later."
      "Six is half the starting count, not a promise of six plants." :after #("test-space") :pattern "ask ?thing why six")
    (Beat "ask-plan-detail" "ask-plan-detail" mina.id
      "Mina points to the circles. “Would someone think the seeds are in these already?” Mei suggests writing “not sown” and the date. “We'll check the bed again when we're ready,” she says."
      "The plan should say the seeds are still in the tin and the bed needs another check." :after #("test-space") :pattern "ask ?thing about a saved plan")
    (Beat "ask-open-detail" "ask-open-detail" mei.id
      "Only Mei may open her tin, and she wants to choose first. Mina can move it and leaves it on the dry ledge. “Tell me if you want it closer,” Mina says. She keeps the lid shut so the seeds stay inside while they practice."
      "Only Mei opens her tin, and the group leaves it closed during practice." :after #("test-space") :pattern "ask ?thing when to open the tin")
    (Beat "ask-weather-detail" "ask-weather-detail" salim.id
      "Salim checks that the ledge has cover for the closed tin. Paper can sit beside it without hiding the bed marker. Mina asks whether a saved plan will stay useful forever. “We should look at the bed again when we return,” Salim says. The ledge keeps the plan dry; it does not freeze the garden in time."
      "The covered ledge protects the tin and paper but the bed needs a later check." :after #("test-space") :pattern "ask ?thing about the dry ledge")
    (Beat "ask-choice-detail" "ask-choice-detail" mei.id
      "Mei weighs the closed tin in one hand. If she keeps all twelve seeds, she has more time to think and the bed stays empty today. If she sows six, the other six stay in the tin. “Which do you want now that you've seen the space?” Mina asks."
      "Mei named the cost of sowing or waiting." :after #("test-space") :pattern "ask ?thing what waiting costs")
    (Beat "ask-guide-detail" "ask-guide-detail" mei.id
      "Mei says she could draw a separate six-place guide for someone who wants to practice spacing without touching her seeds. Salim suggests making the circles easy to count from either end. Mina says the guide should describe a practice row, not claim that another bed needs the same spacing. Mei offers to make one if asked."
      "Mei can make a separate portable practice guide." :after #("test-space") :pattern "ask ?thing about a practice guide")
    (Beat "hear-choice" "ask-choice" mina.id
      "Mina says Mei can sow six today and keep six in the tin, or leave all twelve closed and save the paper plan. Salim can help mark the row if Mei chooses to sow. Mei says saving the plan would avoid committing seeds today, but she would not see a row started. The group asks Mei to decide as owner of the tin."
      "Mei can sow half the seeds or keep all twelve for later." :after #("test-space") :pattern "ask ?thing about the two plans")
    (Beat "row-choice" "choose-row" mei.id
      "Mei chooses to sow six. She opens her own tin and counts six radish seeds into her hand while Mina holds the paper. The other six stay in the tin. Salim makes six shallow places in the agreed short row without moving the shed marker. Mei asks everyone to check the count once more before she uses the seeds."
      "Mei opened her tin and counted six seeds for the row." :after #("hear-choice") :group "seeds" :pattern "choose to sow with ?thing")
    (Beat "row-check" "check-six" salim.id
      "Salim points to each of the six shallow places while Mei counts the six seeds in her hand. Mina checks that the paper still shows six circles. Mei can match one seed to each place; the six remaining in the tin have not been mixed with them. She says she is ready to sow."
      "The group checked six seeds against six places before sowing." :after #("row-choice") :pattern "check the six places with ?thing")
    (Beat "row-finished" "sow-six" mei.id
      "Mei puts one seed in each place and covers the row. She closes her tin with six seeds remaining and puts it back on the dry ledge. Mina writes ‘six sown’ on the local plan card. Salim checks that the shed marker has not moved. Six seeds are now in the bed rather than available in the tin."
      "Mei sowed six seeds and closed the tin with six remaining." :after #("row-check") :reveal #(#(card row) #(tin.id bed.id)) :pattern "sow the six seeds with ?thing")
    (Beat "plan-choice" "choose-plan" mei.id
      "Mei chooses to save the plan and keep all twelve seeds in her closed tin. Mina writes ‘not sown’ across the paper. Salim agrees to leave the bed clear. Mei has time to think and the seeds stay dry in the tin."
      "Mei kept the tin closed and chose a clearly labeled paper plan." :after #("hear-choice") :group "seeds" :pattern "choose to save the plan with ?thing")
    (Beat "plan-check" "check-plan" mina.id
      "Mina reads the paper back: six circles, a short row, and ‘not sown’. Mei adds that the tin holds twelve, not six, because none have been used. Salim checks that the paper can sit at the dry ledge without covering the marker. The group agrees to check the bed again before sowing on another day."
      "The paper shows six places, and all twelve seeds are still in the tin." :after #("plan-choice") :pattern "check the saved plan with ?thing")
    (Beat "plan-finished" "save-plan" mei.id
      "Mei leaves the labeled plan on the dry ledge beside her closed tin. All twelve radish seeds remain inside. Mina says a future gardener can see what was proposed but must ask Mei before opening her tin. Salim leaves the shed marker untouched and the bed available for the next decision."
      "Mei saved the plan and kept all twelve seeds in the closed tin." :after #("plan-check") :reveal #(#(card bed.id) #(tin.id bed.id)) :pattern "save the plan with ?thing"))
  :rooms [street.id bed.id] :cast {mei.id street.id mina.id street.id salim.id street.id}
  :props {tin.id None paper None row None card None}
  :local {paper (Entity "item" "the row paper" #("paper") "Paper with space for six practice circles.") row (Entity "feature" "the short row" #("row") "A short part of the public bed.") card (Entity "item" "the seed plan card" #("card") "A record of whether any seeds were sown.")}
  :fixtures [tin.id paper row card] :aliases {mei.id #("mei") mina.id #("mina") salim.id #("salim") bed.id #("garden bed" "bed")}
  :answers {"what happened to the seeds" outcome "how many seeds remain" seed-answer "where is the seed plan" (fn [w] (at-item w card)) "where is the tin" (fn [w] (at-item w tin.id))} :village village))
(defclass MeiSeed [story-type]
 (setv entities (| story-type.entities {"mei-row-guide" (Entity "item" "Mei's row guide" #("row guide" "guide") "Six separate circles in a short row, with space to count from either end.")})
       beats (+ story-type.beats #((Beat "make-row-guide" "make-row-guide" mei.id
        "Mei draws six separate circles on a second card and numbers the ends with small marks. She asks you to count from either side; you reach six both ways. ‘Someone can practice spacing without touching my seeds,’ she says, and gives you the separate guide. Her own tin and plan remain at the bed."
        "Mei gave you a portable six-place row guide." :after #("test-space") :reveal #(#("mei-row-guide" "pack")) :pattern "ask ?thing for a row guide")))
       answers (| story-type.answers {"what is on mei's row guide" (fn [w] (if (in "make-row-guide" w.story) "Mei drew six separate circles that can be counted from either end." "Mei has not made a row guide."))})))
(setv story-type MeiSeed)
(setv walkthroughs {"row-finished" #("ask mei about the seeds" "walk to the bed with mei" "go to garden bed three" "mark six places on paper" "check the space for row" "ask mina about the two plans" "choose to sow with mei" "check the six places with salim" "sow the six seeds with mei")
 "plan-finished" #("ask mei about the seeds" "walk to the bed with mei" "go to garden bed three" "mark six places on paper" "check the space for row" "ask mina about the two plans" "choose to save the plan with mei" "check the saved plan with mina" "save the plan with mei")})
(setv optional-walkthroughs {"plan-finished" #("ask mei about the seeds" "walk to the bed with mei" "go to garden bed three" "mark six places on paper" "check the space for row" "ask mei about the tin" "ask salim about the bed marker" "ask mina about counting from both ends" "ask mei about the gaps" "ask salim about the bed space" "ask mei why six" "ask mina about a saved plan" "ask mei when to open the tin" "ask salim about the dry ledge" "ask mei what waiting costs" "ask mei about a practice guide" "ask mei for a row guide" "ask mina about the two plans" "choose to save the plan with mei" "check the saved plan with mina" "save the plan with mei")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

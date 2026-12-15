"Enzo checks a sound on a cycle outside the repair shed."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) street (village.fact "market-walk") shed (village.fact "market-repair-shed")
      step (village.fact "market-repair-shed-wait-step") mat (village.fact "market-repair-shed-wait-step-grip-mat")
      enzo (village.fact "enzo-lane") ciro (village.fact "ciro-lane") reem (village.fact "reem-moss")
      cycle "market-test-cycle" tag "market-paper-tag" card "market-sound-card" gap "market-tag-gap" mark "market-walk-mark")
(assert (= (shed.one "street") street.id))
(assert (= (get shed.fields "access") "staff"))
(assert (= (get step.fields "access") "public"))
(assert (= (mat.one "owner") shed.id))
(assert (shed.allowed? "manage" enzo.id))
(assert (in enzo.id (ciro.targets "parent")))
(assert (in reem.id (enzo.targets "neighbor")))
(setv entry-room street.id anchor-facts #("market-walk" "market-repair-shed" "market-repair-shed-wait-step" "market-repair-shed-wait-step-grip-mat" "enzo-lane" "ciro-lane" "reem-moss"))
(defn outcome [w]
 (cond (in "spin-finished" w.story) "The wheel clicked while turning in place. After Enzo moved the paper tag clear, it turned quietly in the same test."
       (in "walk-finished" w.story) "The wheel clicked during the short walk. After Enzo moved the paper tag clear, it was quiet on the same stretch."
       True "The group has not yet finished a sound test."))
(defn evidence [w] (cond (or (in "spin-change" w.story) (in "walk-change" w.story)) "The paper tag touched a spoke; Enzo moved it clear and the gap remains." (in "seen-tag" w.story) "A loose paper tag touches a spoke as the wheel turns. Enzo has not moved it yet." True "The group has not yet found what touches the wheel."))
(setv story-type
 (connected-story "The Click on Market Walk" street.id
  "Outside Market Repair Shed, Enzo hears a light click from a cycle as its wheel moves. Ciro wants to find the sound; Reem asks the group to leave the public path clear. Enzo can turn the wheel in place or walk the cycle over a short stretch. Either test will be repeated after he moves a loose paper tag away from the wheel."
  "Find what touches the wheel, choose a repeatable test, and compare the sound before and after Enzo moves it."
  {"spin-finished" #("wheel-in-place" "The group compared the wheel turning in place.") "walk-finished" #("short-walk" "The group compared two walks over the same stretch.")}
  #((Beat "heard" "ask-click" enzo.id
      "Enzo holds the cycle still. ‘I hear a click when the wheel moves, but I don't want to name a cause before looking.’ Ciro offers to watch from the side. Reem points to a clear place on Market Walk where a person can pass. The shed is staff space; Enzo brought the cycle outside and the group can work on the public street."
      "Enzo brought the cycle outside and will look before naming a cause." :pattern "ask ?thing about the click")
    (Beat "seen-tag" "look-wheel" ciro.id
      "Ciro points to a loose paper tag near a spoke. Enzo turns the wheel a little by hand. The spoke brushes the tag and they hear a light click. ‘That is one thing touching,’ Ciro says. Reem asks whether moving it will change the sound. Enzo agrees to test that, while leaving the shed's grip mat at the public Wait Step untouched."
      "The paper tag touches a spoke and a click is heard." :after #("heard") :pattern "study the wheel with ?thing")
    (Beat "ask-shed-detail" "ask-shed-detail" enzo.id
      "Enzo works at the Market Repair Shed and can manage it. The shed itself is staff space, but the Wait Step outside is public. He brought the cycle onto Market Walk for this check. Ciro asks if they need to go inside for a tool. Enzo says not to move the paper tag; his hands are enough for this test."
      "Enzo brought the cycle outside rather than inviting visitors into staff space." :after #("seen-tag") :pattern "ask ?thing about the shed")
    (Beat "ask-mat-detail" "ask-mat-detail" enzo.id
      "Enzo points to the grip mat at the public Wait Step. It belongs to the shed. The sound test can use the clear street without moving or covering it. Reem checks that a person can still reach the step. Ciro agrees not to put the sound card on the mat."
      "The shed mat stays in place and clear." :after #("seen-tag") :pattern "ask ?thing about the step mat")
    (Beat "ask-tag-detail" "ask-tag-detail" ciro.id
      "Ciro watches a spoke touch the loose paper. He asks whether the tag is a part of the wheel. Enzo says it is paper hanging near it, not a spoke. They will stop the wheel before moving it. Ciro points from a safe distance and keeps his hands away while the wheel moves."
      "Ciro saw a spoke brush the loose paper tag." :after #("seen-tag") :pattern "ask ?thing about the paper tag")
    (Beat "ask-before-detail" "ask-before-detail" reem.id
      "Reem says she heard a light click when the spoke touched paper. Enzo asks whether she can tell from sound alone that no other part makes a noise. “No,” she says. “We can compare what we hear when the tag is clear.” Ciro leaves room on the card for both the first and second results."
      "The first sound alone does not rule out every other source." :after #("seen-tag") :pattern "ask ?thing about the first sound")
    (Beat "ask-after-detail" "ask-after-detail" enzo.id
      "Enzo proposes doing the same motion after moving only the paper tag. Ciro asks whether that guarantees a quiet wheel forever. Enzo says no; it can show what happens in this short test. They will say “quiet in this test” rather than promise there can never be another sound."
      "The second test compares the same motion after the tag is moved." :after #("seen-tag") :pattern "ask ?thing about the second test")
    (Beat "ask-spin-detail" "ask-spin-detail" ciro.id
      "Ciro likes the turn-in-place test because he can watch the spoke and tag without walking beside them. Reem says it uses little of the public path. Enzo adds that it does not show what happens while the cycle travels over the stretch. Ciro accepts that limit if the group chooses this test."
      "A turn in place is easy to watch but does not test a walk." :after #("seen-tag") :pattern "ask ?thing about turning in place")
    (Beat "ask-walk-detail" "ask-walk-detail" reem.id
      "Reem offers to listen from the end of a short clear stretch while Enzo walks the cycle. Ciro can watch without reaching into the wheel. The walk takes more time and space than one hand turn, so they will stop for anyone passing. Enzo says both walks must use the same stretch for a fair comparison."
      "A short walk tests movement along the street and uses more space." :after #("seen-tag") :pattern "ask ?thing about walking the cycle")
    (Beat "ask-space-detail" "ask-space-detail" reem.id
      "Reem walks the proposed area and moves her bag away from the public path. She asks Enzo to stop if anyone needs to pass, rather than treating the test as a reason to block the street. The group leaves the shed door and its public step clear. Ciro can see the wheel from one side."
      "The group will keep Market Walk and the public step clear." :after #("seen-tag") :pattern "ask ?thing about the path")
    (Beat "ask-card-detail" "ask-card-detail" ciro.id
      "Ciro divides the sound card into “before” and “after.” He will add which motion was used and what Enzo moved. Reem asks him not to write the second answer before hearing it. Ciro leaves that space blank; a plan to move the tag is not proof that the click will stop."
      "The card has separate before and after spaces." :after #("seen-tag") :pattern "ask ?thing what to write")
    (Beat "ask-stop-detail" "ask-stop-detail" enzo.id
      "Enzo says he will stop the wheel completely before touching the tag. Ciro offers to hold the cycle steady from a place away from the spokes, but Enzo will move the paper himself. Reem keeps the card clear of the wheel. They will not reach into a moving wheel for the test."
      "Enzo will stop the wheel before moving the paper." :after #("seen-tag") :pattern "ask ?thing when to stop the wheel")
    (Beat "ask-repeat-detail" "ask-repeat-detail" enzo.id
      "Enzo explains that a comparison is easier to read if the group changes one thing at a time. For the turn test he can turn the wheel by hand both times. For the walk he can use the same short stretch both times. Ciro asks him to say when the tag is moved so the card can name the change."
      "The group will repeat the chosen motion after moving the tag." :after #("seen-tag") :pattern "ask ?thing about using the same motion")
    (Beat "ask-taghome-detail" "ask-taghome-detail" enzo.id
      "Enzo says he will bend the loose paper clear, not tear it off or put it on the sound card. The tag stays with the cycle. Ciro asks how to see that it moved. Enzo will show him the gap while the wheel is stopped. The note on the card will describe the gap rather than become the tag."
      "The tag stays attached to the cycle, clear of the spoke." :after #("seen-tag") :pattern "ask ?thing where the tag stays")
    (Beat "ask-sound-detail" "ask-sound-detail" reem.id
      "Reem says “quiet” means the group did not hear that click during the repeated test. It does not mean the street is silent or that the cycle can never make another sound. Ciro repeats the shorter wording on his card. Enzo agrees to check again if the click returns later."
      "Quiet means the click was not heard in the repeated test." :after #("seen-tag") :pattern "ask ?thing what quiet means")
    (Beat "ask-choice-detail" "ask-choice-detail" ciro.id
      "Ciro says the in-place turn lets him watch the tag closely, while the walk tests the sound along the street. He cannot claim both results if the group does only one. Reem agrees the card must name the chosen motion. Enzo has time for either one repeated test before taking the cycle inside."
      "The card will name whichever motion the group repeats." :after #("seen-tag") :pattern "ask ?thing about the two choices")
    (Beat "ask-bike-detail" "ask-bike-detail" enzo.id
      "Enzo brought the cycle outside for this check and remains responsible for handling it. Ciro may ask questions and watch; he should not turn the wheel or move the tag without Enzo’s agreement. Reem asks whether the group needs to ride it. Enzo says no: both proposed tests can be done while walking or standing."
      "Enzo handles the cycle; neither test needs a ride." :after #("seen-tag") :pattern "ask ?thing about the cycle")
    (Beat "choice" "ask-choice" reem.id
      "Reem suggests either turning the wheel in place or walking the cycle along a short marked stretch. Enzo can do the same action before and after moving the tag. The first test needs less space but does not show the sound during a walk. The second uses a little more time and path, but tests the cycle while moving along it."
      "The group can compare turns in place or two short walks." :after #("seen-tag") :pattern "ask ?thing about the two tests")
    (Beat "spin-choice" "choose-spin" enzo.id
      "Enzo chooses to turn the wheel in place. Ciro stands where he can see the tag without reaching into the wheel. Reem waits to one side of the public path. Enzo turns the wheel once and the click is heard as the spoke brushes the paper. They mark that first result on a card."
      "The wheel clicked during the first turn in place." :after #("choice") :group "test" :reveal #(#(card street.id)) :pattern "choose the turn in place with ?thing")
    (Beat "spin-change" "move-tag-spin" enzo.id
      "Enzo stops the wheel and bends the loose paper tag away from the spoke. He does not change the spoke or move the shed mat. Ciro checks that a clear gap is visible. Reem asks Enzo to use the same hand turn for the second test, so the change they are watching is where the tag sits."
      "Enzo stopped the wheel and moved the paper tag clear." :after #("spin-choice") :reveal #(#(gap cycle)) :pattern "move the tag for the turn with ?thing")
    (Beat "spin-finished" "finish-spin" enzo.id
      "Enzo turns the wheel in place again. This time the spoke clears the paper and the group does not hear the click. Ciro writes ‘turn in place: click before, quiet after’ on the card. Enzo says that supports the tag as the source in this test; it does not prove every sound on a future ride has been found."
      "The repeated turn was quiet after the tag moved clear." :after #("spin-change") :reveal #(#(card ciro.id)) :pattern "finish the turn test with ?thing")
    (Beat "walk-choice" "choose-walk" enzo.id
      "Enzo chooses a short walk on the clear part of Market Walk. Reem stands at the end of the chosen stretch while Ciro watches the wheel from the side. Enzo walks the cycle once; the group hears the click as the tag brushes a spoke. Ciro marks the start and end on a card, not on the street."
      "The cycle clicked during the first short walk." :after #("choice") :group "test" :reveal #(#(card street.id) #(mark street.id)) :pattern "choose the short walk with ?thing")
    (Beat "walk-change" "move-tag-walk" enzo.id
      "Enzo stops the cycle and moves the paper tag away from the spoke. Ciro sees the gap. Reem returns to the same end of the stretch so she can listen from the same place. The group keeps the public path open and leaves the shed's grip mat at the Wait Step."
      "Enzo moved the paper tag clear before the second walk." :after #("walk-choice") :reveal #(#(gap cycle)) :pattern "move the tag for the walk with ?thing")
    (Beat "walk-finished" "finish-walk" enzo.id
      "Enzo walks the cycle over the same stretch again. The group does not hear the click. Ciro writes ‘short walk: click before, quiet after’ and notes that the tag was moved. Reem says the result is useful for this stretch, though the group has not checked every future ride. Enzo keeps the cycle and the adjusted tag."
      "The repeated walk was quiet after the tag moved clear." :after #("walk-change") :reveal #(#(card ciro.id) #(cycle enzo.id)) :pattern "finish the walk test with ?thing"))
  :rooms [street.id] :cast {enzo.id street.id ciro.id street.id reem.id street.id}
  :props {cycle street.id tag cycle card None gap None mark None}
  :local {cycle (Entity "feature" "the test cycle" #("cycle" "wheel") "A cycle Enzo brought outside for a sound test.") tag (Entity "item" "the paper tag" #("tag") "A loose tag near one spoke.") gap (Entity "feature" "the gap by the tag" #("gap") "A clear gap between the tag and the spoke.") card (Entity "item" "the sound test card" #("card") "A place for before and after sounds.") mark (Entity "item" "the walk note" #("note") "A note of the short stretch used for both walks.")}
  :fixtures [cycle tag card gap mark] :open-holders {cycle "on" card "on"} :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem")}
  :answers {"what happened to the click" outcome "what touched the wheel" evidence "where is the sound card" (fn [w] (at-item w card)) "where is the paper tag" (fn [w] (at-item w tag))} :village village))
(setv walkthroughs {"spin-finished" #("ask enzo about the click" "study the wheel with ciro" "ask reem about the two tests" "choose the turn in place with enzo" "move the tag for the turn with enzo" "finish the turn test with enzo")
 "walk-finished" #("ask enzo about the click" "study the wheel with ciro" "ask reem about the two tests" "choose the short walk with enzo" "move the tag for the walk with enzo" "finish the walk test with enzo")})
(setv optional-walkthroughs {"walk-finished" #("ask enzo about the click" "study the wheel with ciro" "ask enzo about the shed" "ask enzo about the step mat" "ask ciro about the paper tag" "ask reem about the first sound" "ask enzo about the second test" "ask ciro about turning in place" "ask reem about walking the cycle" "ask reem about the path" "ask ciro what to write" "ask enzo when to stop the wheel" "ask enzo about using the same motion" "ask enzo where the tag stays" "ask reem what quiet means" "ask ciro about the two choices" "ask enzo about the cycle" "ask reem about the two tests" "choose the short walk with enzo" "move the tag for the walk with enzo" "finish the walk test with enzo")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

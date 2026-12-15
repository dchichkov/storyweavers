"Ella asks for a favor without turning it into an unpaid promise."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) ella (v.fact "ella-webb") zo (v.fact "zo-webb") dian (v.fact "dian-webb")
 home (v.one ella.id "home") violet (v.one home.id "street") rose (v.fact "rose-bend")
 kiosk (v.fact "rose-bend-milk-kiosk") tari (v.one kiosk.id "stewards")
 crate (v.fact "rose-bend-milk-kiosk-doorstep-crate") tag (v.fact "rose-bend-milk-kiosk-doorstep-crate-stock-tag")
 board (v.fact "rose-bend-milk-kiosk-milk-board") notice (v.fact "rose-bend-milk-kiosk-milk-board-notice-card")
 slot (v.fact "rose-bend-milk-kiosk-change-slot") marker (v.fact "rose-bend-milk-kiosk-change-slot-location-marker")
 dish (v.fact "rose-bend-milk-kiosk-kit-change-dish") mat (v.fact "primrose-25-violet-row-doormat")
 bag "ella-favor-bag" list "ella-favor-list" seat "ella-favor-seat" card "ella-favor-card" tray "ella-favor-tray")
(assert (= (ella.one "child") dian.id)) (assert (= (ella.one "grandchild") zo.id))
(assert (= (dian.one "child") zo.id)) (assert (= (mat.one "owner") home.id))
(assert (in rose.id (violet.targets "joins"))) (assert (= (get kiosk.fields "access") "public"))
(assert (kiosk.allowed? "manage" tari.id))
(for [item [tag notice marker dish]] (assert (= (item.one "owner") kiosk.id))
 (assert (item.allowed? "shift" tari.id)) (assert (not (item.allowed? "take" zo.id))))

(defn favor-answer [w]
 (cond (in "help-now" w.story) "Zo helps Ella carry the separate bag now; Ella chooses the pace and takes it back at home."
       (in "help-later" w.story) "Ella and Zo agree a later time for the favor; Ella keeps the bag with her until then."
       (in "ella-manages" w.story) "Ella takes the lighter bag herself and Zo keeps time for their later talk."
       True "Ella and Zo have not decided when or how the favor will happen."))
(defn choice-answer [w]
 (cond (in "choose-ask" w.story) "Ella chose to ask Zo directly before making a plan."
       (in "choose-check" w.story) "Ella chose to check what the bag needed before asking Zo for help."
       True "Ella has not chosen what to do first."))
(defn consent-answer [w]
 (if (in "hear-zo" w.story) "Zo can offer a short carry now or a longer favor later; Ella may accept either or neither." "Zo has not yet described the time available."))
(setv story-type
 (connected-story "Ella Can Ask Again" violet.id
  (+ "Ella has a small bag to bring from the public milk kiosk to " (get home.fields "address") ". Zo has promised a story to a friend and is about to leave. Ella could ask for a hand with the bag, but she does not want Zo to miss the promise without knowing what help would take. Dian says the bag can be made lighter or the favor can wait. Ella chooses whether to speak to Zo first or check the bag first.")
  "Help Ella make a request Zo can answer, then choose help now, help later, or a lighter trip."
  {"help-now" #("a-short-carry-agreed" "Zo carries the bag as far as the agreed door and gives it back when Ella says she has it. Zo still reaches the story meeting on time, and Ella has had the help she asked for.")
   "help-later" #("a-favor-with-a-time" "Ella and Zo say the agreed time and place back to each other. Ella keeps the bag until then. A delayed favor is a real agreement because both know when to return.")
   "ella-manages" #("a-lighter-trip" "Ella takes the lighter bag at her own pace. Zo goes to the promised story and returns for their talk later. Neither has to pretend that the original bag was easy.")}
  #((Beat "ask-ella" "ask-about-the-favor" ella.id
     "‘I want a hand with the bag,’ Ella says, ‘but I haven't asked what Zo has time for.’ Zo explains that a friend is waiting for a story. Dian offers to check whether the bag can be made lighter. Ella says she can wait if the contents are safe where they are, but would rather hear the choices than have someone decide that she cannot carry anything."
     "Ella wants to request help without assuming Zo is free or giving up her own choice." :pattern "ask ?thing about the favor")
    (Beat "check-home" "check-the-home-path" mat.id
     "The doormat belongs at the family home and stays on its floor. Ella opens the door while the visitor stands on Violet Row. A bag placed on the mat catches the door; beside the path it leaves a clear way through. Dian marks the side place on a separate scrap. The family home remains private. Ella says any handoff should end at that clear place, not with the bag left across the doorway."
     "The family doormat and doorway remain clear; a bag can be handed over beside the path." :after #("ask-ella") :reveal #(#(bag violet.id)) :pattern "check the home path by ?thing")
    (Beat "choose-ask" "choose-to-ask-zo" ella.id
     "Ella chooses to ask Zo first. ‘How much time do you have before your story?’ she says. Zo offers a short carry now or a longer favor after the story. Ella thanks them and says she will not treat either offer as agreed until they name a place. Dian waits to check the bag until they have heard Zo. The bag-first route is set aside for this first part."
     "Ella chooses to ask Zo about available time before checking the bag." :after #("check-home") :group "first-choice" :pattern "choose to ask zo with ?thing")
    (Beat "choose-check" "choose-to-check-bag" ella.id
     "Ella chooses to check the bag before making a request. ‘If I know what needs carrying, Zo can answer a real question,’ she says. Dian offers to hold it while Ella checks the contents. Zo agrees to wait for that short check before describing the time available. The ask-first route is set aside for this first part, but the final request will still need Zo's answer."
     "Ella chooses to check the bag before asking Zo for a specific favor." :after #("check-home") :group "first-choice" :pattern "choose to check the bag with ?thing")
    (Beat "hear-zo-first" "hear-zos-time-first" zo.id
     "Zo says the story begins after a short walk. They can carry the bag to the family door now and still be there on time, but cannot stay for a long talk until afterward. Ella asks whether Zo is comfortable saying no. ‘Yes,’ Zo says. ‘And I can tell you when I am free later.’ Ella thanks them and agrees to check the bag next, so a short carry is not mistaken for an offer to do every errand."
     "Zo offers a short carry now or a longer favor later before the bag check." :after #("choose-ask") :pattern "hear zos time first from ?thing")
    (Beat "check-after-ask" "check-bag-after-asking" ella.id
     "Ella and Dian look at the bag after hearing Zo's time. It has a separate practice bottle and a folded list; removing the bottle makes it easier for Ella to lift. The list names the pickup, so they keep it with the bag. Ella checks the lighter handle in her own hand. She can carry it if she chooses, and the short help Zo offered remains available."
     "After asking Zo, Ella finds that moving one separate bottle makes the bag lighter." :after #("hear-zo-first") :pattern "check the bag after asking with ?thing")
    (Beat "check-bag-first" "check-the-bag-first" ella.id
     "Dian holds the bag while Ella looks inside. A separate practice bottle adds weight; the folded pickup list needs to remain with the bag. Ella removes the bottle and lifts the bag herself. It is lighter, though she still might welcome a short carry. She asks Dian not to tell Zo she is ‘all right’ on her behalf. ‘I'll say what I want to ask,’ Ella says."
     "Ella finds a way to make the bag lighter before asking Zo for help." :after #("choose-check") :pattern "check the bag first with ?thing")
    (Beat "hear-zo-after" "hear-zos-time-after-check" zo.id
     "After the bag check, Ella asks Zo how much time is available. Zo can carry it to the family door now or help for longer after the promised story. Ella explains that she can lift the lighter bag herself but has not yet decided whether to accept the short carry. Zo says either answer is fine and asks her to name the end of the favor if she does want help."
     "After the bag check, Zo offers a short carry now or a longer favor later." :after #("check-bag-first") :pattern "hear zos time after the check from ?thing")
    (Beat "hear-zo" "compare-the-offers" ella.id
     "Ella repeats the two offers: a short carry to the family door now, or a longer favor after Zo's story. She also names the lighter bag as a choice she can make herself. Zo confirms the story meeting time and says a later favor needs a time of its own. Dian asks Ella what she prefers rather than choosing a plan for her. Ella says she wants to see the kiosk path before deciding."
     "Ella compares Zo's two offers with carrying the lighter bag herself." :after #("check-home") :pattern "compare the offers with ?thing")
    (Beat "ask-tari" "ask-about-the-kiosk" tari.id
     (+ "Tari manages the public milk kiosk at " (get kiosk.fields "address") ". He says the family may check the pickup bag at the side, but the doorstep crate and milk board must stay available to customers. Ella asks whether the bag can wait while she decides. ‘For this short conversation, yes,’ Tari says, ‘as long as it is not across the counter or the path.’ Zo can still say no to the favor even though the bag is waiting.")
     "Tari permits a short bag check at the public kiosk while its work stays open." :after #("hear-zo") :reveal #(#(ella.id rose.id) #(zo.id rose.id) #(dian.id rose.id) #(bag rose.id)) :pattern "ask ?thing about the kiosk")
    (Beat "check-crate" "check-the-crate" tag.id
     (+ "The " (tag.attribute "hue" "spring-morning") " Doorstep Crate stock tag belongs to the kiosk and stays on its shelf. Ella sets the bag at the side while a customer reaches the crate. The customer does not have to move it. Tari asks that the bag not be stored in the crate; the crate has its own job. Zo points out a place where Ella can pick up the bag without blocking that job.")
     "The bag can wait beside the crate while the kiosk's stock tag remains available." :after #("ask-tari") :pattern "check the crate by ?thing")
    (Beat "check-board" "check-the-milk-board" notice.id
     "The milk board notice belongs to the kiosk and remains on its shelf. Ella reads it without covering the change slot. Zo offers to put the family list there so Ella will not forget it. Tari says the public board is for the kiosk notice; Ella keeps the personal list with her bag instead. She thanks Zo for the idea and says a private list need not become a public message to make the plan work."
     "The kiosk notice stays public while Ella keeps her own list with the bag." :after #("ask-tari") :pattern "check the milk board by ?thing")
    (Beat "check-change" "check-the-change-place" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " Change Slot location marker stays on its shelf. A person reaches the slot while Dian holds the separate tray at the side. There is space when the tray is not across the counter. Tari leaves the kiosk's change dish on its hook. Ella agrees that the favor can begin outside the customer route, so another person need not wait for their family discussion.")
     "The change slot, marker, and dish stay available during the family discussion." :after #("ask-tari") :reveal #(#(tray slot.id)) :pattern "check the change place by ?thing")
    (Beat "practice-handoff" "practice-the-carry" zo.id
     "With Ella's permission, Zo holds the empty bag for a trial. Ella says, ‘Please take it to the side of the family path.’ Zo answers, ‘I have it,’ before Ella lets go. At the agreed end Zo waits until Ella says she has the handle again. Dian watches the doorway. They do not leave the bag on the doormat, and Zo returns the empty bag after the practice."
     "Ella and Zo practice a named short carry and direct return without blocking the door." :after #("hear-zo") :pattern "practice the carry with ?thing")
    (Beat "agree-later" "agree-on-a-later-time" zo.id
     "Ella asks Zo whether a longer favor after the story would still fit. Zo checks the time and names a place beside the family path. Ella repeats both. If the story runs late, Zo will tell her before the agreed time rather than let her wait without an answer. They write the time on Ella's separate card. Ella keeps the bag until then; the agreement does not let anyone else take it."
     "Ella and Zo agree a time and place for a later favor, including what to do if plans change." :after #("hear-zo") :reveal #(#(card violet.id)) :pattern "agree on a later time with ?thing")
    (Beat "test-lighter" "test-the-lighter-bag" ella.id
     "Ella places the separate bottle on Dian's tray and keeps the folded pickup list in the bag. She lifts the bag to her side, takes two steps, and sets it down before anyone reaches for it. ‘I can carry this much,’ she says. Dian asks if that means Ella refuses help. ‘It means I have a choice,’ Ella replies. Zo offers to keep the promised later talk whether or not the short carry is needed."
     "Ella tests the lighter bag herself and keeps the choice of accepting help." :after #("hear-zo") :pattern "test the lighter bag with ?thing")
    (Beat "discuss-favor" "discuss-the-favor" ella.id
     "Ella names the three choices: Zo can carry the bag to the family door now, help at the agreed later time, or go to the story while Ella carries the lighter bag. Zo says the first fits before the story but leaves no time for a long talk. The second gives them more time later. Ella says she values being able to ask again without either of them treating a delayed favor as a refusal."
     "Ella compares a short favor now, a longer favor later, and a lighter independent trip." :after #("hear-zo" "ask-tari") :pattern "discuss the favor with ?thing")
    (Beat "help-now" "accept-the-short-carry" ella.id
     "Ella asks Zo to carry the bag to the side of the family path now. Zo says yes and takes the handle only after Ella releases it. At the door Zo waits until Ella says she has the bag before letting go. The doormat and door remain clear. Zo leaves for the promised story, and Ella thanks them for the short favor without adding another errand to it."
     "Zo carries the bag for the agreed short distance and returns it directly to Ella." :after #("discuss-favor" "practice-handoff") :group "favor-result" :reveal #(#(bag ella.id) #(ella.id violet.id) #(zo.id violet.id)) :pattern "accept the short carry with ?thing")
    (Beat "help-later" "keep-the-later-favor" zo.id
     "Ella chooses the longer favor after Zo's story. Zo repeats the time and the place beside the family path, and Ella keeps the bag until then. Dian keeps the separate bottle and tray out of the kiosk route. Tari leaves the milk notice, stock tag, and change dish in their places. The card records an agreement to meet, not a claim that the favor has already happened."
     "Ella and Zo keep a specific later favor while Ella retains the bag." :after #("discuss-favor" "agree-later") :group "favor-result" :reveal #(#(bag ella.id) #(card ella.id)) :pattern "keep the later favor with ?thing")
    (Beat "ella-manages" "carry-the-lighter-bag" ella.id
     "Ella chooses the lighter bag and lifts it herself after Dian takes the separate bottle. Zo goes to the promised story, and they agree to talk later without making that talk a condition of carrying. Ella pauses at the side of Violet Row, then takes the bag to the clear place beside the family door. The doormat remains free. She has accepted the option she tested rather than being told she must manage alone."
     "Ella carries the tested lighter bag herself while Zo keeps the story promise." :after #("discuss-favor" "test-lighter") :group "favor-result" :reveal #(#(bag ella.id) #(ella.id violet.id) #(tray dian.id)) :pattern "carry the lighter bag with ?thing"))
  :rooms [violet.id home.id rose.id kiosk.id crate.id board.id slot.id] :closed [home.id] :cast {ella.id violet.id zo.id violet.id dian.id violet.id tari.id rose.id}
  :props {mat.id violet.id tag.id None notice.id None marker.id None dish.id None bag None list None seat None card None tray None}
  :local {bag (Entity "item" "Ella's pickup bag" #("bag") "A small bag can be made lighter by removing a separate bottle.") list (Entity "item" "Ella's pickup list" #("list") "The list stays with Ella's bag.") seat (Entity "feature" "the side waiting seat" #("seat") "A place to wait without covering the kiosk route.") card (Entity "item" "the later favor card" #("card") "Ella and Zo name a time and place for a later favor.") tray (Entity "feature" "Dian's separate tray" #("tray") "The tray can hold a bottle away from the counter.")}
  :fixtures [mat.id tag.id notice.id marker.id dish.id bag list card] :open-holders {tray "on"}
  :aliases {ella.id #("ella") zo.id #("zo") dian.id #("dian") tari.id #("tari") mat.id #("doormat") tag.id #("stock tag") notice.id #("milk notice") marker.id #("change marker") dish.id #("change dish")}
  :answers {"what is the favor plan" favor-answer "what did ella do first" choice-answer "what did zo offer" consent-answer "where is ellas pickup bag" (fn [w] (at-item w bag)) "where is the milk notice" (fn [w] (at-item w notice.id))}
  :village v))
(defclass EllaFavor [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "hear-zo") (not (or (in "check-after-ask" self.story) (in "hear-zo-after" self.story)))) "Choose and complete the first conversation and bag check.")))
 (defn toward-beat [self id]
  (if (and (= id "hear-zo") (not (or (in "check-after-ask" self.story) (in "hear-zo-after" self.story))))
   (self.toward-beat (if (in "choose-check" self.story) "hear-zo-after" "check-after-ask")) (.toward-beat (super) id))))
(setv story-type EllaFavor entry-room violet.id anchor-facts #("ella-webb" "zo-webb" "dian-webb" "primrose-25-violet-row-doormat" "rose-bend-milk-kiosk" "tari-day" "rose-bend-milk-kiosk-doorstep-crate-stock-tag" "rose-bend-milk-kiosk-milk-board-notice-card" "rose-bend-milk-kiosk-change-slot-location-marker" "rose-bend-milk-kiosk-kit-change-dish"))
(setv walkthroughs {"help-now" #("Ask Ella Webb about the favor." "Check the home path by 25 Violet Row doormat." "Choose to ask zo with Ella Webb." "Hear zos time first from Zo Webb." "Check the bag after asking with Ella Webb." "Compare the offers with Ella Webb." "Go to Rose Bend." "Ask Tari Day about the kiosk." "Discuss the favor with Ella Webb." "Practice the carry with Zo Webb." "Accept the short carry with Ella Webb.")
 "help-later" #("Ask Ella Webb about the favor." "Check the home path by 25 Violet Row doormat." "Choose to ask zo with Ella Webb." "Hear zos time first from Zo Webb." "Check the bag after asking with Ella Webb." "Compare the offers with Ella Webb." "Go to Rose Bend." "Ask Tari Day about the kiosk." "Discuss the favor with Ella Webb." "Agree on a later time with Zo Webb." "Keep the later favor with Zo Webb.")
 "ella-manages" #("Ask Ella Webb about the favor." "Check the home path by 25 Violet Row doormat." "Choose to ask zo with Ella Webb." "Hear zos time first from Zo Webb." "Check the bag after asking with Ella Webb." "Compare the offers with Ella Webb." "Go to Rose Bend." "Ask Tari Day about the kiosk." "Discuss the favor with Ella Webb." "Test the lighter bag with Ella Webb." "Carry the lighter bag with Ella Webb.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"A circle on Acorn Row that is being argued about."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      loop (v.fact "red-sill-grocer-paper-bag-hook-loop")
      grocer (v.fact "red-sill-grocer")
      hook (v.fact "red-sill-grocer-paper-bag-hook")
      street (v.fact "acorn-row")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      ami (v.fact "ami-dan")
      patch "circle-game-paving"
      rin-stone "circle-game-rin-stone"
      ami-stone "circle-game-ami-stone"
      marker "circle-game-marker"
      rin-place "circle-game-rin-place"
      ami-place "circle-game-ami-place"
      tray "circle-game-tray")

(assert (= (loop.attribute "base") "cotton"))
(assert (and (= (loop.one "owner") grocer.id)
             (= (loop.one "kept-at") hook.id)))
(assert (and (loop.allowed? "lend" moss.id)
             (loop.allowed? "shift" moss.id)
             (not (loop.allowed? "take" moss.id))))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get ami.fields "pronouns") "she")))
(assert (and (= (get hook.fields "setting") "inside")
             (= (street.attribute "access") "open")
             (= (grocer.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("red-sill-grocer-paper-bag-hook-loop"
                     "red-sill-grocer"
                     "red-sill-grocer-paper-bag-hook"
                     "acorn-row"
                     "moss-dan"
                     "rin-dan"
                     "ami-dan"))

(defn loop-place [w]
  (at-item w loop.id))

(defn marker-place [w]
  (at-item w marker))

(defn stones-place [w]
  (+ (at-item w rin-stone) " " (at-item w ami-stone)))

(defn rule-state [w]
  (cond
    (in "choose-rest" w.story)
    "The resting rule is chosen: a stone must finish inside the loop."
    (in "choose-touch" w.story)
    "The touch rule is chosen: the first stone to touch the loop wins."
    (in "offer-rule" w.story)
    "The children have heard both the touch rule and the proposed resting rule. Neither has been chosen for this round."
    True
    "The game began with the touch rule. No new rule has been chosen."))

(defn winner-state [w]
  (cond
    (in "score-rest" w.story)
    "Ami won under the resting rule. The yellow marker is at her place."
    (in "score-touch" w.story)
    "Rin won under the touch rule. The yellow marker is at their place."
    (in "choose-rest" w.story)
    "The resting rule would give the round to Ami. The marker has not been moved yet."
    (in "choose-touch" w.story)
    "The touch rule would give the round to Rin. The marker has not been moved yet."
    True
    "The round has no settled winner yet."))

(defn promise-state [w]
  (cond
    (in "rin-agrees" w.story)
    "Moss promised not to shift the loop again until both children agreed where it could go. Both have agreed to either the hook or the tray, according to the winner's choice."
    (in "ami-agrees" w.story)
    "Ami has agreed to the two possible places. Moss is still waiting for Rin's agreement before shifting the loop."
    True
    "Moss promised not to shift the loop again until both children agreed where it could go."))

(setv story-type
  (connected-story
    "The Circle That Changed Its Winner"
    street.id
    "A pebble clicks against a green cotton loop and jumps out again. ‘Mine touched first!’ says Rin. Ami points to her own pebble, still inside the loop. ‘In,’ she says. On the paving outside the Red Sill Grocer, the two children have reached different answers to the same game. Moss stands beside them, watching the loop they brought out from the shop."
    "Help the children settle the round they disagree about and see where the winner asks Moss to place the loop."
    {"touch-end" #("rin-wins" "The yellow marker stays at Rin's place, and the loop is back at the Paper Bag Hook.")
     "rest-end" #("ami-wins" "The yellow marker stays at Ami's place, and the loop rests on the tray outside.")}
    #(
      (Beat "hear-promise" "hear-promise" moss.id
        "Moss crouches beside the paving, their voice low. ‘I brought the shop's loop out for our game. I promised not to shift it again until both children agreed where it could go.’ Rin's pebble lies outside the loop; Ami's is inside. Moss keeps their hands on their knees. ‘We can settle the game without moving either one yet.’"
        "Moss explained their promise before moving the loop again."
        :pattern "ask ?thing about the promise")
      (Beat "hear-touch" "hear-touch" rin.id
        "Rin points to the pebble outside the loop. ‘At the playground we said the first one to touch wins. Mine did touch. It went in, hit the far side and jumped out.’ They tap their own knee rather than the pebble. ‘Ami says hers is in. It is, but I thought we were playing touch.’"
        "Rin described the touch rule and how their pebble hit and jumped."
        :after #("hear-promise")
        :pattern "hear the touch rule from ?thing")
      (Beat "hear-ami" "hear-ami" ami.id
        "Ami holds one hand open above her pebble. ‘Mine in. Stay in,’ she says. Moss asks whether she saw Rin's pebble touch first. Ami nods, then points back to the middle. ‘But mine in.’ She wants the pebble that stays inside to win. She does not reach for the loop or either pebble while she explains."
        "Ami agreed Rin touched first but wants the resting place to count."
        :after #("hear-touch")
        :pattern "hear the resting place from ?thing")
      (Beat "trace-round" "trace-round" patch
        "You point from Rin's pebble to the far side of the loop, then to Ami's pebble inside it. The children follow your finger. Rin says, ‘Yes, mine hit and jumped out.’ Ami says, ‘Mine stayed.’ Moss asks them to leave the pebbles where they are for now. Both accounts fit what each child says happened; the argument is about which part should count."
        "The children compared how the pebble hit and jumped and the two resting places."
        :after #("hear-ami")
        :pattern "trace the round on ?thing")
      (Beat "offer-rule" "offer-rule" rin.id
        "You suggest a different rule for this round: a pebble wins by finishing inside the loop, not by touching it first. Rin looks at the two pebbles and catches their breath. ‘Then Ami wins, even though I touched first.’ They want their touch to count, but they also want an answer they can both see. Moss asks whether the children will let you choose between the two rules."
        "The visitor proposed a resting rule that would change the winner."
        :after #("trace-round")
        :pattern "offer the resting rule to ?thing")
      (Beat "ami-agrees" "ami-agrees" ami.id
        "Moss points to the hook inside the shop and to a small tray outside. ‘If Rin wins, they want the loop back at the hook. If you win, you want it on the tray for a little longer. May the winner choose?’ Ami nods. ‘Tray, or hook for Rin.’ She also agrees to let the visitor choose which rule settles this round."
        "Ami accepted either place and the visitor's choice of rule."
        :after #("offer-rule")
        :pattern "ask ?thing to agree to the places")
      (Beat "rin-agrees" "rin-agrees" rin.id
        "Rin studies the tray, then the shop door. ‘I still like touch,’ they say. ‘But yes. If Ami wins, the tray. If I win, the hook.’ They agree that you may choose the rule for this round, even if it gives the win to Ami. Moss lets out a breath. Their promise needed both answers, and now both children have spoken."
        "Rin accepted either place and the visitor's choice of rule."
        :after #("ami-agrees")
        :pattern "ask ?thing to agree to the choice")
      (Beat "ready-marker" "ready-marker" moss.id
        "Moss points to a yellow paper marker on the paving. ‘Please move that to the winner's place after you choose. It will help us remember which rule you used.’ The two small places are clear, one for Rin and one for Ami. The marker stays where it is for now. Moss waits beside the loop; agreeing to a place did not move it."
        "Moss offered the marker for the settled winner."
        :after #("rin-agrees")
        :pattern "prepare the marker with ?thing")

      (Beat "choose-touch" "choose-touch" moss.id
        "You choose the old touch rule for this round. Rin's pebble touched the loop first, so Rin will win. Ami looks at her pebble and says, ‘Still in.’ Moss nods. ‘It is still in. We are counting the first touch this time.’ The yellow marker has not moved yet, and the loop remains around Ami's pebble."
        "The visitor chose the touch rule; Rin will win."
        :after #("ready-marker") :group "round-rule"
        :pattern "keep the touch rule with ?thing")
      (Beat "score-touch" "score-touch" marker
        "You slide the yellow marker across the paving to Rin's place. Its paper edge catches for a moment, then lies flat. Rin grins and points to it. Ami puts a finger beside her own place, but leaves the marker alone. Moss says, ‘Rin's first touch won this round.’ Neither pebble has been moved while the winner was chosen."
        "The visitor moved the winner's marker to Rin's place."
        :after #("choose-touch")
        :reveal #(#(marker rin-place))
        :pattern "mark rins win with ?thing")
      (Beat "rin-selects" "rin-selects" rin.id
        "Rin looks from the marker to the green loop. ‘The hook, please. Then it is ready for the bags again.’ They do not pick it up. Ami remembers her own answer and points toward the shop. ‘Hook for Rin,’ she says, a little quietly. Moss thanks her for remembering and reaches toward the paving, but waits for you to give them room."
        "Rin chose the hook as the next place for the loop."
        :after #("score-touch")
        :pattern "hear the hook choice from ?thing")
      (Beat "return-loop" "return-loop" moss.id
        "You make room. Moss lifts the loop without lifting Ami's pebble, which stays on the paving, and carries the cotton circle inside to its Paper Bag Hook. Through the shop door you see their hand reach toward the high shelf. They come back empty-handed. Rin's marker remains at their place, and both pebbles are outside on the patch."
        "Moss returned the loop to the hook and left Ami's pebble on the paving."
        :after #("rin-selects")
        :reveal #(#(loop.id hook.id) #(ami-stone patch))
        :pattern "make room for ?thing to return the loop")
      (Beat "touch-end" "touch-end" rin.id
        "Rin holds out a hand to Ami. ‘Next time, shall we say the rule before we roll?’ Ami touches their hand and says, ‘In next time.’ Rin laughs. ‘Maybe. We can ask first.’ The yellow marker is still at Rin's place. Moss looks toward the shop, where the loop has gone back, and the children begin gathering their pebbles with their eyes."
        "Rin won the round and the loop was returned."
        :after #("return-loop")
        :pattern "finish the touch round with ?thing")

      (Beat "choose-rest" "choose-rest" moss.id
        "You choose the new resting rule for this round. Ami's pebble finished inside the loop, so Ami will win. Rin opens their mouth, then looks again at the two stones. ‘Mine did touch first,’ they say. ‘But it didn't stay.’ Moss nods. The yellow marker has not moved yet, and the loop remains around Ami's pebble."
        "The visitor chose the resting rule; Ami will win."
        :after #("ready-marker") :group "round-rule"
        :pattern "change to the resting rule with ?thing")
      (Beat "score-rest" "score-rest" marker
        "You slide the yellow marker across the paving to Ami's place. She presses its corner flat with one finger and gives Rin a quick smile. Rin watches the marker, then points to their own pebble outside the circle. ‘The jump after it hit changed it,’ they say. Moss answers, ‘It changed where it finished.’ Neither pebble has moved while the winner was chosen."
        "The visitor moved the winner's marker to Ami's place."
        :after #("choose-rest")
        :reveal #(#(marker ami-place))
        :pattern "mark amis win with ?thing")
      (Beat "ami-selects" "ami-selects" ami.id
        "Ami points to the little tray. ‘There, please. See it.’ She wants the green circle where she can still see it while the children stand outside. Rin remembers their answer and pushes the empty tray a little nearer with a boot, without moving it from its place. ‘Tray for Ami,’ they say. Moss waits for you to give them room."
        "Ami chose the outside tray as the next place for the loop."
        :after #("score-rest")
        :pattern "hear the tray choice from ?thing")
      (Beat "place-loop" "place-loop" moss.id
        "You make room. Moss lifts the loop without lifting Ami's pebble, which stays on the paving, and lays the cotton circle flat on the tray. Ami leans close enough to see its green edge against the pale surface. Rin looks at the empty patch within the old circle. The yellow marker remains at Ami's place; both pebbles are on the paving."
        "Moss placed the loop on the tray and left Ami's pebble on the paving."
        :after #("ami-selects")
        :reveal #(#(loop.id tray) #(ami-stone patch))
        :pattern "make room for ?thing to set the loop")
      (Beat "rest-end" "rest-end" ami.id
        "Ami points at the marker, then at the loop on its tray. ‘Mine stayed in,’ she says. Rin nods, though they still look a little disappointed. ‘Next time I might roll more slowly.’ Ami holds out her hand, and Rin touches it. Moss stays beside the tray, ready to return the shop's loop later, while the children look at their pebbles."
        "Ami won the round and the loop was placed on the tray."
        :after #("place-loop")
        :pattern "finish the resting round with ?thing")

      (Beat "shelf-story" "shelf-story" moss.id
        "Moss describes the high shelf at the Paper Bag Hook inside the shop. ‘The loop is for hanging. I can shift it, and I can lend it, but it belongs to the grocer.’ They rub a thumb over their palm. ‘I brought it out myself. I didn't promise the children they could keep it; I promised to hear them before I shifted it again.’"
        "Moss explained where the loop goes and their promise."
        :pattern "ask ?thing about the shelf")
      (Beat "bounce-story" "bounce-story" rin.id
        "Rin holds a finger up, then lets it jump sideways. ‘It went like that. I thought touching was enough, so I called out before it stopped.’ They smile at the memory of the little jump after it hit, though the call started the argument. ‘Ami was looking at where it ended. I was looking at the bit just before that.’"
        "Rin recalled calling the touch before their pebble stopped."
        :pattern "ask ?thing about the bounce")
      (Beat "tray-story" "tray-story" ami.id
        "Ami points to the tray and makes a circle with her hands. ‘Green there,’ she says. Moss asks if she likes seeing the loop against the pale tray. Ami nods. ‘Circle.’ She traces the shape in the air, then gives you a quick smile. She knows the hook is the other possible place; Rin likes the loop there."
        "Ami explained why she likes the tray."
        :pattern "ask ?thing about the tray")
      (Beat "test-edge" "test-edge" patch
        "You draw a circle in the air above the paving and stop your finger just past its edge. Rin copies you, then brings their finger back. ‘Touch, then out,’ they say. Ami holds her finger in the middle instead. ‘In.’ The little test uses no pebbles and moves nothing. Moss smiles at the two fingers showing two different moments."
        "The visitor tested the difference between touching and staying."
        :after #("trace-round")
        :pattern "test the circle above ?thing")
    )
    :rooms [street.id hook.id]
    :cast {moss.id street.id rin.id street.id ami.id street.id}
    :props {loop.id patch
            patch street.id
            rin-stone patch
            ami-stone loop.id
            marker patch
            rin-place street.id
            ami-place street.id
            tray street.id}
    :local {
      patch (Entity "feature" "the paving patch" #("patch")
              "A flat patch of paving outside the shop.")
      rin-stone (Entity "feature" "Rin's pebble" #("rin pebble")
                  "A small brown pebble used for Rin's roll.")
      ami-stone (Entity "feature" "Ami's pebble" #("ami pebble")
                  "A small pale pebble used for Ami's roll.")
      marker (Entity "feature" "the yellow marker" #("marker")
               "A small yellow paper marker for the winner.")
      rin-place (Entity "feature" "Rin's place" #("rin place")
                  "A clear place on the paving for Rin's marker.")
      ami-place (Entity "feature" "Ami's place" #("ami place")
                  "A clear place on the paving for Ami's marker.")
      tray (Entity "feature" "the pale tray" #("tray")
             "A small pale tray outside the shop.")}
    :details {loop.id "A small green cotton loop with a plain face and a round edge."
              street.id "The paved row runs past the Red Sill Grocer. A patch outside the shop has room for a small game."
              hook.id "The Paper Bag Hook is inside the shop. Its high shelf is kept for the keeper."}
    :aliases {moss.id #("moss")
              rin.id #("rin")
              ami.id #("ami")
              loop.id #("loop")}
    :fixtures [loop.id patch rin-stone ami-stone marker rin-place ami-place tray]
    :open-holders {patch "on" loop.id "in" rin-place "on" ami-place "on" tray "on"}
    :answers {"where is the loop" loop-place
              "where is the marker" marker-place
              "where are the pebbles" stones-place
              "what is the rule" rule-state
              "who has won" winner-state
              "what was promised" promise-state}
    :village v))

(setv common
  #("ask moss about the promise"
    "hear the touch rule from rin"
    "hear the resting place from ami"
    "trace the round on patch"
    "offer the resting rule to rin"
    "ask ami to agree to the places"
    "ask rin to agree to the choice"
    "prepare the marker with moss"
    "where is the loop"
    "who has won"))

(setv walkthroughs
  {"touch-end"
   (+ common
      #("keep the touch rule with moss"
        "who has won"
        "mark rins win with marker"
        "who has won"
        "hear the hook choice from rin"
        "where is the loop"
        "make room for moss to return the loop"
        "where is the loop"
        "finish the touch round with rin"))
   "rest-end"
   (+ common
      #("change to the resting rule with moss"
        "who has won"
        "mark amis win with marker"
        "who has won"
        "hear the tray choice from ami"
        "where is the loop"
        "make room for moss to set the loop"
        "where is the loop"
        "finish the resting round with ami"))})

(setv optional-walkthroughs
  {"rest-end"
   (+ common
      #("ask moss about the shelf"
        "ask rin about the bounce"
        "ask ami about the tray"
        "test the circle above patch"
        "change to the resting rule with moss"
        "mark amis win with marker"
        "hear the tray choice from ami"
        "make room for moss to set the loop"
        "where are the pebbles"
        "finish the resting round with ami"))})

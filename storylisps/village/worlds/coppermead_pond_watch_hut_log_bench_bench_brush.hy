"An imaginary ferry needs a ticket and a borrowed brush."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "pond-watch-hut-log-bench-bench-brush")
      hut (v.fact "pond-watch-hut")
      bench (v.fact "pond-watch-hut-log-bench")
      street (v.fact "bell-green")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      tray "ferry-play-tray"
      patch "ferry-play-patch"
      ticket "ferry-play-ticket")

(assert (and (= (brush.one "owner") hut.id)
             (= (brush.one "kept-at") bench.id)))
(assert (and (brush.allowed? "lend" june.id)
             (brush.allowed? "shift" june.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (get brush.fields "state") "ready")
             (= (get brush.fields "use") "sweep")))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")
             (in june.id (lew.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (= (get hut.fields "access") "public")
             (= (get bench.fields "access") "public")))

(setv entry-room street.id
      anchor-facts #("pond-watch-hut-log-bench-bench-brush"
                     "pond-watch-hut"
                     "pond-watch-hut-log-bench"
                     "bell-green"
                     "june-cope"
                     "lew-cope"))

(defn brush-place [w] (at-item w brush.id))
(defn ticket-place [w] (at-item w ticket))

(defn slip-state [w]
  (if (in "steady-tray" w.story)
      "You pressed the tray as Lew caught it. The ticket slid onto the paving; that was before anyone lifted it."
      "The ticket is on Lew's tray. Nobody has tried to steady the tray yet."))

(defn ferry-plan [w]
  (cond
    (in "lew-end" w.story) "June lent the brush to Lew for his sweeping job."
    (in "visitor-end" w.story) "June lent the brush to you for the tray."
    (in "agree-lew" w.story) "June agreed to lend Lew the brush, but has not handed it over."
    (in "agree-visitor" w.story) "June agreed to lend you the brush, but has not handed it over."
    (in "choose-lew" w.story) "You chose Lew to sweep the ferry way. June has not yet agreed to the loan."
    (in "choose-visitor" w.story) "You chose to sweep the tray yourself. June has not yet agreed to the loan."
    (in "compare-jobs" w.story) "Lew has offered two sweeping jobs; you have not chosen one."
    True "Lew has not yet offered the two sweeping jobs."))

(defn ticket-history [w]
  (cond
    (in "give-ticket" w.story) "You gave the ticket to Lew for the ferry way."
    (in "lay-ticket" w.story) "You laid the ticket back on the tray."
    (in "lift-ticket" w.story) "You lifted the ticket by its dry corner."
    (in "steady-tray" w.story) "The ticket slid off the tray onto the paving."
    True "Lew set the ticket on the tray before you met him."))

(defn brush-history [w]
  (cond
    (in "lew-end" w.story) "June handed the hut brush to Lew."
    (in "visitor-end" w.story) "June handed the hut brush to you."
    (in "brush-story" w.story) "June said she had brought the brush from its shelf. She had not lent it."
    True "June has not yet told you why she brought the brush outside."))

(setv story-type
  (connected-story
    "Lew's Ferry for One Brush"
    street.id
    "A pale ticket starts to slide across a tray on Bell Green. Lew calls, ‘Stop that passenger!’ June is beside him with the blue brush from the Pond Watch Hut. Lew has made a ferry out of a tray and a little paper ticket, but his first passenger may be about to escape. He wants you to have a part in the crossing."
    "Help Lew recover his ticket, then decide who will borrow the brush for the ferry."
    {"visitor-end" #("visitor-has-brush" "The brush is on loan to you, and the ticket is on the tray.")
     "lew-end" #("lew-has-brush" "The brush is on loan to Lew, and he has the ticket.")}
    #(
      (Beat "voyage" "hear-voyage" lew.id
        "Lew holds the edge of the tray with one finger. ‘This is the ferry. The ticket is for the first crossing, and you're the person who decides when we're ready.’ His voice is soft, but he gives the tray a deep little bow. June smiles over the blue brush. The ticket moves slowly nearer the edge, and Lew reaches for the other side."
        "Lew made the visitor the person in charge of the crossing."
        :pattern "ask ?thing about the voyage")

      (Beat "steady-tray" "steady-ferry" lew.id
        "You press the near edge of the tray while Lew catches the far side. The tray stops, but your hand tips it just enough for the ticket to slide off. It lands on the dry paving with a tiny clack. ‘Oh,’ Lew says. ‘I thought holding both sides would keep it in.’ June looks down; the ticket has not gone far."
        "The attempt to steady the tray sent the ticket onto the paving."
        :after #("voyage")
        :reveal #(#(ticket patch))
        :pattern "steady the tray with ?thing")

      (Beat "brush-story" "hear-brush" june.id
        "June turns the brush in her hand. Its blue back is plain, and the wooden base has a round edge. ‘I brought it from the Log Bench shelf to sweep,’ she says. ‘It belongs to the hut. I can lend it, but I haven't lent it yet.’ Lew looks at the brush as if it might be a very large ferry oar."
        "June brought the hut brush outside and can lend it."
        :after #("voyage")
        :pattern "ask ?thing about the blue brush")

      (Beat "lift-ticket" "lift-ticket" ticket
        "You lift the ticket by a dry corner. It is a little card, pale on both sides, with a blue line across one end. Lew bends to see it and lets out a breath. ‘The passenger can still travel,’ he says. A few grains remain on the paving where it fell. You keep the ticket in your hand while he steadies the tray himself."
        "The visitor lifted the ticket from the paving."
        :after #("steady-tray")
        :reveal #(#(ticket "pack"))
        :pattern "lift ?thing by the dry corner")

      (Beat "compare-jobs" "compare-jobs" lew.id
        "Lew points first to the tray, then to the paving. ‘You could sweep my ferry clean, and I could put the ticket back aboard. Or I could sweep a way for the passenger and hold the ticket until the crossing.’ June says she can lend the brush for either job. Lew gives you the choice; he will not move the brush while you decide."
        "Lew offered the visitor two different sweeping jobs."
        :after #("voyage" "brush-story" "lift-ticket")
        :pattern "discuss the two jobs with ?thing")

      (Beat "test-tray" "test-ferry" lew.id
        "Lew presses one corner of the tray, then another, while you hold its edge. It rocks on the uneven paving. You turn it a little, and it sits more steadily. ‘A ferry that needs a shore as well as a captain,’ he says. The ticket stays in your hand during the test. Now the tray could take it without another sudden tilt."
        "The visitor and Lew found a more stable angle for the tray."
        :after #("compare-jobs")
        :pattern "test the tray with ?thing")

      (Beat "choose-visitor" "choose-tray-job" lew.id
        "‘I'll sweep the ferry,’ you tell Lew. He gives you a quick, quiet nod. ‘Then I can be the passenger and the captain. That's two jobs, but I think I can manage.’ June waits with the brush still in her hand. Choosing the tray has not moved the ticket or the brush; Lew asks you to set the ticket aboard first."
        "The visitor chose to sweep the tray."
        :after #("test-tray")
        :group "ferry-job"
        :pattern "choose the tray job with ?thing")

      (Beat "lay-ticket" "board-ticket" tray
        "You lay the ticket flat on the steady tray, blue line toward Lew. It stays where you leave it. He puts one finger near the line, not on the card, and makes a low sound like a boat coming alongside. ‘Passenger aboard,’ he says. There is still room beside the ticket for a careful sweep once June has lent the brush."
        "The visitor placed the ticket on the tray."
        :after #("choose-visitor")
        :carry #(ticket)
        :reveal #(#(ticket tray))
        :pattern "board the ticket on ?thing")

      (Beat "agree-visitor" "arrange-visitor-loan" june.id
        "June studies the little space beside the ticket. ‘Yes, I'll lend it to you for the tray,’ she says. ‘I'll take it back to the hut afterward.’ She turns the handle toward you, but keeps it in her hand while Lew moves his finger away from the card. ‘Tell me when you're ready,’ she adds, with a quick smile."
        "June agreed to lend the brush to the visitor."
        :after #("lay-ticket")
        :pattern "arrange the tray loan with ?thing")

      (Beat "visitor-end" "receive-tray-brush" june.id
        "You say you are ready. June passes the brush handle into your hand and lets go. Its wooden back is light, and the grip sits firmly in your fingers. Lew watches from the other side of the tray. ‘Careful, captain,’ he tells himself, and lifts his hands clear. The ticket waits on the tray for your first sweep."
        "June lent the brush to the visitor."
        :after #("agree-visitor")
        :reveal #(#(brush.id "pack"))
        :pattern "receive the tray brush from ?thing")

      (Beat "choose-lew" "choose-way-job" lew.id
        "You ask Lew to sweep a way for the passenger instead. ‘A path to the ferry,’ he says, and traces an imaginary line above the paving with his finger. June still holds the brush. Lew offers his free hand for the ticket, but waits for you to give it to him. He will need June's agreement before he can borrow the hut's brush."
        "The visitor chose Lew to sweep a ferry way."
        :after #("test-tray")
        :group "ferry-job"
        :pattern "choose the ferry way with ?thing")

      (Beat "give-ticket" "hand-passenger" lew.id
        "You place the ticket in Lew's open hand. He curls his fingers around one edge, leaving the blue line showing. ‘One passenger, waiting for a clean way,’ he says. The tray stays where you set it, and the ticket is no longer in your hand. Lew looks from June's brush to the stretch of paving he has chosen for his little crossing."
        "The visitor handed the ticket to Lew."
        :after #("choose-lew")
        :carry #(ticket)
        :reveal #(#(ticket lew.id))
        :pattern "hand the passenger to ?thing")

      (Beat "agree-lew" "arrange-lew-loan" june.id
        "June looks at the way Lew has pointed out. ‘Yes, I'll lend him the brush for that,’ she says. ‘Then it comes back to the hut.’ Lew shifts the ticket into his other hand so that he has a hand free. June holds the brush a moment longer, waiting for him to tell her that he is ready to take it."
        "June agreed to lend the brush to Lew."
        :after #("give-ticket")
        :pattern "arrange the ferry loan with ?thing")

      (Beat "lew-end" "release-way-brush" june.id
        "Lew says he is ready. June places the brush handle in his free hand, and he closes his fingers around it. The ticket is in his other hand, its blue line still showing. He holds the brush above the paving, thinking about where to start. ‘The passenger gets the best way aboard,’ he says. June steps back to give him room."
        "June lent the brush to Lew."
        :after #("agree-lew")
        :reveal #(#(brush.id lew.id))
        :pattern "send the way brush with ?thing")

      (Beat "ferry-name" "name-ferry" lew.id
        "‘Every ferry needs a name,’ Lew says. He thinks for a moment, then says, ‘The Round Edge.’ He glances at June's brush and adds, ‘That's a good name for a boat too.’ June laughs quietly. Lew says the ferry can have a new name tomorrow if the captain finds a better one, but this name will do for the crossing today."
        "Lew named his imaginary ferry the Round Edge."
        :after #("voyage")
        :pattern "ask ?thing to name the ferry")

      (Beat "remember-slip" "remember-slip" lew.id
        "Lew holds his hands level, showing how he caught the tray. ‘I was watching my side and didn't see yours go down,’ he says. ‘Then the ticket slid right past me.’ He tries the movement again in the air and stops before his hands tilt. ‘That's a much better ferry,’ he says, though there is no tray between them."
        "Lew remembered how the ticket slid off."
        :after #("steady-tray")
        :pattern "ask ?thing about the slip")

      (Beat "shelf-story" "hear-shelf" june.id
        "June says she took the brush from the shelf at the Log Bench before coming outside. ‘I meant to do a little sweeping,’ she says. ‘Then Lew showed me his ferry.’ She smiles at him. ‘I didn't expect a crossing on the way to the work.’ Lew says that every good ferry needs someone who knows how to keep it clean."
        "June described bringing the brush from the Log Bench."
        :after #("brush-story")
        :pattern "ask ?thing about the shelf")

      (Beat "feel-edge" "feel-ferry-edge" lew.id
        "At Lew's invitation, you run a finger along the rim of the tray. One corner is a little higher than the others. ‘That can be the front,’ he says. You point out the lower corner, and he gives it another name: ‘The place where a passenger has to hold on.’ He makes a tiny bow toward the tray, pleased with both things he discovered."
        "The visitor and Lew found names for the tray's corners."
        :after #("test-tray")
        :pattern "feel the tray edge with ?thing")

      (Beat "fare" "hear-fare" lew.id
        "‘What's the price?’ Lew asks himself. He thinks, then holds up one finger. ‘One good name for something you can see.’ He offers ‘Round Edge’ as his own price and invites you to find another. June suggests ‘Blue Back’ for the brush. Lew accepts it with a quiet nod, though he says the captain might change the price next time."
        "Lew invented a price for his ferry."
        :after #("voyage")
        :pattern "ask ?thing about the fare")

      (Beat "wood" "hear-wood" june.id
        "June describes the wooden base of the brush. ‘It's light enough for a hand, and that round edge is easy to hold,’ she says. Lew asks whether it could be an oar in the game. ‘It can be an imaginary oar,’ she answers, ‘but it's made for sweeping.’ Lew considers that and says an imaginary oar can be as long as he likes."
        "June described the brush and its use."
        :after #("brush-story")
        :pattern "ask ?thing about the wood")

      (Beat "two-jobs" "hear-job-thoughts" june.id
        "‘The tray or the way,’ June says. ‘Either would give the brush a real job and Lew's passenger a place to go.’ She likes the sound of the little boat noises Lew makes, but she also likes his careful line along the paving. Lew tells her a ferry can have both a clean deck and a clean way, just not both at once today."
        "June considered both ferry jobs."
        :after #("compare-jobs")
        :pattern "ask ?thing about both jobs")
    )
    :rooms [street.id hut.id bench.id]
    :cast {june.id street.id lew.id street.id}
    :props {brush.id june.id tray street.id patch street.id ticket tray}
    :local {tray (Entity "feature" "the ferry tray" #("tray" "ferry")
                    "Lew's shallow tray has a raised rim.")
            patch (Entity "feature" "the dry patch" #("patch" "paving")
                    "A dry patch of paving beside the tray.")
            ticket (Entity "item" "the ferry ticket" #("ticket" "passenger")
                      "A pale card with a blue line across one end.")}
    :details {brush.id "A light blue brush with a plain wooden base and a round edge."
              street.id "Bell Green is paved, with a low curb and a wide view of the sky."
              hut.id "The Pond Watch Hut has brick walls, a tin roof and a deep porch."
              bench.id "The public Log Bench place is inside the hut."}
    :aliases {june.id #("june") lew.id #("lew") brush.id #("brush" "bench brush")}
    :fixtures [brush.id tray patch ticket]
    :open-holders {tray "on" patch "on"}
    :answers {"where is the brush" brush-place
              "where is the ticket" ticket-place
              "what happened to the ticket" ticket-history
              "what happened to the tray" slip-state
              "who will sweep" ferry-plan
              "what happened to the brush" brush-history}
    :village v))

(setv common
  #("ask lew about the voyage"
    "where is the ticket"
    "steady the tray with lew"
    "where is the ticket"
    "ask june about the blue brush"
    "where is the ticket"
    "lift the ferry ticket by the dry corner"
    "where is the ticket"
    "discuss the two jobs with lew"
    "test the tray with lew"))

(setv walkthroughs
  {"visitor-end"
   (+ common #("choose the tray job with lew"
               "where is the ticket"
               "board the ticket on the ferry tray"
               "where is the ticket"
               "arrange the tray loan with june"
               "where is the brush"
               "receive the tray brush from june"))
   "lew-end"
   (+ common #("choose the ferry way with lew"
               "where is the ticket"
               "hand the passenger to lew"
               "where is the ticket"
               "arrange the ferry loan with june"
               "where is the brush"
               "send the way brush with june"))})

(setv optional-walkthroughs
  {"visitor-end"
   (+ common #("ask lew to name the ferry"
               "ask lew about the slip"
               "ask june about the shelf"
               "feel the tray edge with lew"
               "ask lew about the fare"
               "ask june about the wood"
               "choose the tray job with lew"
               "where is the ticket"
               "board the ticket on the ferry tray"
               "where is the ticket"
               "arrange the tray loan with june"
               "ask june about both jobs"
               "where is the brush"
               "receive the tray brush from june"))
   "lew-end"
   (+ common #("ask lew to name the ferry"
               "ask lew about the slip"
               "ask june about the shelf"
               "feel the tray edge with lew"
               "ask lew about the fare"
               "ask june about the wood"
               "choose the ferry way with lew"
               "where is the ticket"
               "hand the passenger to lew"
               "where is the ticket"
               "arrange the ferry loan with june"
               "ask june about both jobs"
               "where is the brush"
               "send the way brush with june"))})

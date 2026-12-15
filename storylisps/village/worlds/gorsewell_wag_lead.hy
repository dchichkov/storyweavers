"Two ways to win on Haw Lane."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "gorsewell-wag-lead")
      osman (v.fact "osman-yildiz")
      wag (v.fact "gorsewell-wag")
      sena (v.fact "sena-yildiz")
      meera (v.fact "meera-patel")
      home (v.fact "gorsewell-25-haw-lane")
      road (v.fact "haw-lane"))

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.one "owner") osman.id)))
(assert (and (lead.allowed? "shift" osman.id)
             (= (lead.one "used-with") wag.id)))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (= (get meera.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "whitepath" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("gorsewell-wag-lead" "osman-yildiz" "gorsewell-wag"
                     "sena-yildiz" "meera-patel" "gorsewell-25-haw-lane"
                     "haw-lane")
      patch "turn-game-patch"
      line "turn-game-line"
      gravel "turn-game-gravel"
      rail "turn-game-rail"
      ledge "turn-game-ledge"
      target "turn-game-target"
      red "turn-game-red-counter"
      blue "turn-game-blue-counter"
      yellow "turn-game-yellow-counter")

(defn lead-place [w]
  (at-item w lead.id))

(defn blue-place [w]
  (at-item w blue))

(defn yellow-place [w]
  (at-item w yellow))

(defn rule-state [w]
  (cond
    (in "choose-balance" w.story)
      "The new game is to balance a counter on the ledge. A counter that stays there wins over one that falls."
    (in "choose-aim" w.story)
      "The new game is to aim a counter at the chalk target. A counter on the target wins over one outside it."
    (in "offer-games" w.story)
      "The first-across rule is in doubt. Meera has offered a balance game and a target game; you haven't chosen between them."
    True
      "The old rule was that the first counter across the line wins. There was no agreed word for starting."))

(defn winner-state [w]
  (cond
    (in "balance-try" w.story)
      "Meera's blue counter stayed on the ledge and Sena's red one fell. Meera wins the balance game."
    (in "aim-compare" w.story)
      "Your yellow counter is on the target. Sena's and Meera's counters missed; you win the target game."
    (in "choose-balance" w.story)
      "The balance game has been chosen, but its winner isn't known yet."
    (in "choose-aim" w.story)
      "The target game has been chosen, but its winner isn't known yet."
    True
      "Under the old first-across rule Sena claimed the win. Meera questions the turn; no new winner has been found."))

(defn turn-state [w]
  (if (in "flick-blue" w.story)
    "After Sena's early turn, Meera tried a quick flick. Her blue counter went onto the gravel instead of across the line."
    "Sena's red counter crossed the line before Meera was ready. Meera is about to try her turn."))

(defn signal-state [w]
  (if (in "test-signal" w.story)
    "You tested a ready word with Sena and Meera. They heard how a clear start could give both players the same beginning."
    "The players haven't tested a ready word yet."))

(setv story-type
  (connected-story
    "The Counter on the Ledge"
    road.id
    "A red counter clicks across a chalk line on Haw Lane. ‘I win,’ says Sena. ‘You started before I was ready,’ says Meera. Osman stands nearby with Wag and its brown lead; a blue counter waits at Meera's foot. The old rule says the first counter across the line wins, but nobody said when a turn should start."
    "Help the players settle the turn in question and choose a new game."
    {"balance-end" #("meera-balance" "Meera's blue counter remains on the ledge.")
     "aim-end" #("visitor-aim" "Your yellow counter remains on the chalk target.")}
    #(
      (Beat "flick-blue" "watch-flick" meera.id
        "Meera gives the blue counter a quick flick. It jumps past the chalk line, hits the edge of the path and lands among the gravel. ‘There,’ she says, then sees where it stopped. ‘Oh. I wanted it to cross, not leave the game.’ Sena's red counter is across the line; Meera's hurried answer has given her a different problem."
        "Meera's hurried flick sent her counter onto the gravel."
        :reveal #(#(blue gravel))
        :pattern "watch ?thing flick")

      (Beat "hear-claim" "hear-claim" sena.id
        "Sena points to the red counter. ‘First across wins. That's what we said, and mine crossed first.’ Her voice is quiet, but she doesn't move the counter back. She admits she sent it before Meera had put her hand down. ‘I didn't know I had to wait for your hand. We didn't say that part.’"
        "Sena claimed the old first-across win."
        :after #("flick-blue")
        :pattern "hear ?thing claim the turn")

      (Beat "hear-dispute" "hear-dispute" meera.id
        "‘You were already moving while I was getting ready,’ Meera says. She looks at her blue counter on the gravel and gives a short laugh. ‘And I made mine worse trying to catch you.’ She wants another game with a start both players can hear. She doesn't want to call Sena a cheat for a rule they never made."
        "Meera questioned the start and noticed her own mistake."
        :after #("hear-claim")
        :pattern "hear ?thing dispute the turn")

      (Beat "ask-osman" "ask-view" osman.id
        "Osman watches Wag, then the two players. ‘I saw the red one cross first,’ he says. ‘I also heard Meera say she wasn't ready. Those are two different things.’ He doesn't choose a winner for them. His quiet voice carries over a light scrape of boots, and Meera stops reaching toward the gravel long enough to listen."
        "Osman separated what he saw from the start in question."
        :after #("hear-dispute")
        :pattern "ask ?thing what he saw")

      (Beat "recover-blue" "recover-blue" meera.id
        "You point out the blue counter among the small gray stones. Meera crouches, picks it up and sets it back on the starting patch. A little grit comes with it; she brushes the grit away with one finger. ‘That's better. I can use it again.’ The red counter stays where Sena's first turn sent it."
        "Meera returned the blue counter to the starting patch."
        :after #("ask-osman")
        :reveal #(#(blue patch))
        :pattern "help ?thing recover the counter")

      (Beat "rest-lead" "rest-lead" osman.id
        "A loose length of Wag's lead lies close to the playing space. Osman unclips it, keeps a hand at Wag's collar and lays his brown nylon lead on the short rail. Wag turns its head toward him. ‘I'll hold you here,’ he says. The lead is now in sight on the rail, clear of the counters."
        "Osman moved his lead onto the rail while holding Wag's collar."
        :after #("recover-blue")
        :reveal #(#(lead.id rail))
        :pattern "ask ?thing to clear the lead")

      (Beat "test-signal" "test-signal" sena.id
        "You say, ‘Ready?’ Sena and Meera each answer, ‘Ready.’ Only then do you say, ‘Go.’ Both lift a finger at the same time, without sending a counter. Sena smiles. ‘I heard that start.’ Meera asks for the same word before the next game. Neither counter has moved during the test."
        "The players tested a shared start without moving a counter."
        :after #("rest-lead")
        :pattern "test the start with ?thing")

      (Beat "offer-games" "offer-games" meera.id
        "Meera points first to a low ledge, then to a clear place for a chalk target. ‘We could balance a counter on that edge, or aim at a target instead of racing across a line.’ Sena likes having something to beat, not just a turn to repeat. They ask you to choose which skill the new game will use."
        "Meera offered a balance game or a target game as the new game."
        :after #("test-signal")
        :pattern "hear the new games from ?thing")

      (Beat "choose-balance" "choose-balance" sena.id
        "You choose the ledge. Sena runs a finger just above its narrow top. ‘All right. A counter that stays on wins over one that falls.’ Meera agrees to use the ready word before they try. Sena's red counter is still at the line and Meera's blue one is still at the patch; choosing hasn't moved either one."
        "The players chose balance, without moving the counters."
        :after #("offer-games") :group "game-choice"
        :pattern "choose the balance game with ?thing")

      (Beat "set-balance" "set-balance" meera.id
        "At your ready word, Meera takes her blue counter from the patch. She sets it upright on the low ledge, then takes her hand away. It rocks once and stays. ‘That little edge is wider than it looks,’ she says, though she keeps her voice low until the rocking stops. The blue counter is visible on the ledge."
        "Meera balanced her blue counter on the ledge."
        :after #("choose-balance")
        :reveal #(#(blue ledge))
        :pattern "set the balance with ?thing")

      (Beat "balance-try" "balance-try" sena.id
        "Sena brings her red counter from the line. She waits for your ready word and sets it upright beside Meera's. For a moment both stand; then the red one tips and falls onto the starting patch. Sena watches it settle. ‘Oh, that's yours, Meera. Mine didn't stay.’ The blue counter remains on the ledge."
        "Sena's counter fell; Meera's stayed on the ledge."
        :after #("set-balance")
        :reveal #(#(red patch))
        :pattern "watch the balance try with ?thing")

      (Beat "balance-end" "balance-finish" meera.id
        "Meera bends close to the ledge without touching it. ‘I win this one!’ Sena gives her a quick smile and holds out a hand. Meera takes it, then points to the fallen red counter. ‘Want another try after this?’ Osman laughs softly; Wag looks up at him. The blue counter still stands where Meera left it."
        "Meera won the balance game."
        :after #("balance-try")
        :pattern "finish the balance game with ?thing")

      (Beat "choose-aim" "choose-aim" sena.id
        "You choose the chalk target. ‘Closest isn't enough,’ Sena says. ‘Let's say a counter has to finish on it.’ Meera agrees, and invites you to play too. They will use the ready word before anyone flicks. The choice doesn't move the red counter at the line or the blue counter at the starting patch."
        "The players chose the target game, without moving the counters."
        :after #("offer-games") :group "game-choice"
        :pattern "choose the aiming game with ?thing")

      (Beat "prepare-target" "prepare-target" meera.id
        "Meera draws a small chalk circle on a clear bit of path. She brings a yellow counter out of her pocket and places it on the starting patch for you. ‘You can play from here,’ she says. Sena looks from patch to circle. ‘A little further than the old line. Good.’ The new target and counter are ready."
        "Meera made the target and placed a counter for the visitor."
        :after #("choose-aim")
        :reveal #(#(target road.id) #(yellow patch))
        :pattern "prepare the target with ?thing")

      (Beat "aim-flick" "aim-flick" yellow
        "You wait for Sena and Meera to answer ‘Ready,’ then flick the yellow counter toward the circle. It slides over the path with a soft scrape and stops on the chalk target. Meera crouches to see the edge. ‘It's on,’ she says. Sena holds up her finger for her own turn, but doesn't touch your counter."
        "The visitor gave the yellow counter a flick, sending it onto the target."
        :after #("prepare-target")
        :reveal #(#(yellow target))
        :pattern "flick ?thing toward the target")

      (Beat "aim-compare" "aim-compare" meera.id
        "Sena flicks her red counter from the old line; it runs onto the gravel. Meera sends her blue counter from the patch, but it stops at the old line, short of the target. Neither touches your yellow counter. ‘You got it,’ Meera says. Sena nods. Under the new target game rule, your counter wins."
        "The red and blue counters missed; the yellow counter wins."
        :after #("aim-flick")
        :reveal #(#(red gravel) #(blue line))
        :pattern "compare the aiming turns with ?thing")

      (Beat "aim-end" "aim-finish" sena.id
        "Sena looks at the yellow counter on the circle and then at her red one among the stones. ‘First across would have been my win,’ she says. ‘This time you had to land on something.’ Meera offers you a hand and asks if you will play again. The yellow counter stays on the target while you answer."
        "The visitor won the target game."
        :after #("aim-compare")
        :pattern "finish the aiming game with ?thing")

      (Beat "lead-detail" "lead-detail" osman.id
        "‘That's Wag's lead,’ Osman says. ‘It's mine to handle, and I use it for our walks.’ He rubs a thumb over his hand. ‘It's brown nylon, not a piece of game string.’ He asks you to leave the handling to him. Wag watches his face, then looks toward the counters."
        "Osman explained that he handles Wag's lead."
        :after #("flick-blue")
        :pattern "ask ?thing about the lead")

      (Beat "line-detail" "line-detail" sena.id
        "Sena points toward the chalk. ‘When I sent the red counter, it crossed that line before Meera sent hers. That's what I saw.’ She folds her arms, then lets them fall. ‘I didn't check whether she was ready first.’ She is talking about that earlier turn, not claiming the counters are still in their old places."
        "Sena described the earlier crossing and its uncertain start."
        :after #("hear-claim")
        :pattern "ask ?thing about the crossing")

      (Beat "gravel-detail" "gravel-detail" meera.id
        "Meera holds out her fingers, showing a little grit. ‘I pushed too hard. I thought a fast flick would answer Sena, and it just ran away from the line.’ She brushes her fingers together. ‘The gravel caught it. I didn't know that would happen until I tried.’ She gives a small, sorry smile."
        "Meera explained how her hurried flick reached the gravel."
        :after #("flick-blue")
        :pattern "ask ?thing about the gravel")

      (Beat "wag-detail" "wag-detail" osman.id
        "Osman says, ‘Wag likes to chase a ball, so I'm watching it while the counters move.’ He says the dog's name and waits for it to look at him. Its ears move at his voice. He smiles without taking his attention away for long; the game has more than one thing that can move."
        "Osman watched Wag while the counters were in play."
        :after #("flick-blue")
        :pattern "ask ?thing about wag")

      (Beat "signal-detail" "signal-detail" sena.id
        "‘I liked hearing both answers before go,’ Sena says. She taps two fingers together. ‘I can be quick after that. I just don't have to guess when Meera is starting.’ She looks at Meera, who answers, ‘And I don't have to rush a bad flick to catch up.’ They both laugh."
        "Sena and Meera explained why they liked the tested start."
        :after #("test-signal")
        :pattern "ask ?thing about the ready word")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {osman.id road.id wag.id road.id sena.id road.id meera.id road.id}
    :props {lead.id osman.id
            patch road.id line road.id gravel road.id rail road.id ledge road.id
            target None red line blue patch yellow None}
    :local {
      patch (Entity "feature" "the starting patch" #("starting patch" "patch")
              "A clear patch of path where a player can start a counter.")
      line (Entity "feature" "the chalk line" #("chalk line" "line")
             "A short chalk line across the path.")
      gravel (Entity "feature" "the gravel edge" #("gravel edge" "gravel")
               "Small gray stones beside the paved path.")
      rail (Entity "feature" "the short rail" #("short rail" "rail")
             "A low rail beside the playing space.")
      ledge (Entity "feature" "the low ledge" #("low ledge" "ledge")
              "A narrow, level edge beside the path.")
      target (Entity "feature" "the chalk target" #("chalk target" "target")
               "A small chalk circle on the path.")
      red (Entity "feature" "the red counter" #("red counter")
            "Sena's small red counter.")
      blue (Entity "feature" "the blue counter" #("blue counter")
             "Meera's small blue counter.")
      yellow (Entity "feature" "the yellow counter" #("yellow counter")
               "A small yellow counter for your turn.")}
    :fixtures [lead.id patch line gravel rail ledge target red blue yellow]
    :open-holders {patch "on" line "on" gravel "on" rail "on" ledge "on" target "on"}
    :aliases {osman.id #("osman") sena.id #("sena") meera.id #("meera")
              wag.id #("wag") lead.id #("lead" "wags lead")}
    :answers {
      "where is wags lead" lead-place
      "where is the blue counter" blue-place
      "where is the yellow counter" yellow-place
      "what is the rule" rule-state
      "who wins" winner-state
      "what happened to the turn" turn-state
      "what was the ready word for" signal-state}
    :village v))

(setv common
  #("watch meera flick"
    "hear sena claim the turn"
    "hear meera dispute the turn"
    "ask osman what he saw"
    "help meera recover the counter"
    "ask osman to clear the lead"
    "test the start with sena"
    "hear the new games from meera"))

(setv balance-route
  #("choose the balance game with sena"
    "set the balance with meera"
    "watch the balance try with sena"
    "finish the balance game with meera"))

(setv aim-route
  #("choose the aiming game with sena"
    "prepare the target with meera"
    "flick yellow counter toward the target"
    "compare the aiming turns with meera"
    "finish the aiming game with sena"))

(setv walkthroughs {
  "balance-end" (+ common balance-route)
  "aim-end" (+ common aim-route)})

(setv optional-walkthroughs {
  "balance-end"
    (+ common
       #("ask osman about the lead"
         "ask sena about the crossing"
         "ask meera about the gravel"
         "ask osman about wag"
         "ask sena about the ready word")
       balance-route)
  "aim-end"
    (+ common
       #("ask osman about the lead"
         "ask sena about the crossing"
         "ask meera about the gravel"
         "ask osman about wag"
         "ask sena about the ready word")
       aim-route)})

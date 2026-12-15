"An interrupted game beside the pump house."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      cup (v.fact "gorse-pump-house-tap-stand-rinse-cup")
      pump (v.fact "gorse-pump-house")
      tap (v.fact "gorse-pump-house-tap-stand")
      road (v.fact "gorse-way")
      lou (v.fact "lou-hart")
      kit (v.fact "kit-hart")
      meera (v.fact "meera-patel"))

(assert (and (= (cup.attribute "base") "tin")
             (= (cup.one "owner") pump.id)
             (= (cup.one "kept-at") tap.id)))
(assert (and (cup.allowed? "lend" lou.id)
             (cup.allowed? "shift" lou.id)))
(assert (and (= (get pump.fields "access") "staff")
             (= (get tap.fields "access") "staff")))
(assert (and (= (road.attribute "access") "open")
             (= (get cup.fields "use") "rinse")))
(assert (and (= (get lou.fields "pronouns") "they")
             (= (get kit.fields "pronouns") "he")
             (= (get meera.fields "pronouns") "she")))

(setv entry-room road.id
      anchor-facts #("gorse-pump-house-tap-stand-rinse-cup"
                     "gorse-pump-house"
                     "gorse-pump-house-tap-stand"
                     "gorse-way"
                     "lou-hart"
                     "kit-hart"
                     "meera-patel")
      board "turn-cup-board"
      mat "turn-cup-mat"
      tray "turn-cup-tray"
      patch "turn-cup-patch"
      red "turn-cup-red-counter"
      white "turn-cup-white-counter")

(defn cup-place [w]
  (at-item w cup.id))

(defn red-place [w]
  (if (and (= (.get w.positions red) mat)
           (= (.get w.positions cup.id) mat))
    "Kit's red counter is under the cup on the mat. You can't see it now."
    (at-item w red)))

(defn white-place [w]
  (if (and (= (.get w.positions white) tray)
           (= (.get w.positions cup.id) tray))
    "Meera's white counter is under the cup on the tray. You can't see it now."
    (at-item w white)))

(defn interrupted-turn [w]
  (cond
    (in "settle-turn" w.story)
      "Kit's turn was interrupted before he covered his counter."
    (in "ask-lou" w.story)
      "Lou remembers holding the cup at the sound. You haven't settled the turn with Meera yet."
    (in "ask-meera" w.story)
      "Meera thought Kit had covered his counter, but she looked away before the sound."
    (in "ask-kit" w.story)
      "Kit says he was reaching for the cup. Meera hasn't told you what she saw."
    True
      "The two players haven't worked out whose turn was interrupted."))

(defn chosen-turn [w]
  (cond
    (in "fresh-choice" w.story)
      "Meera chose a fresh turn for herself."
    (in "restore-choice" w.story)
      "Meera chose to give Kit his interrupted turn."
    (in "settle-turn" w.story)
      "Meera knows Kit was interrupted, but she hasn't chosen how to resume."
    True
      "Meera hasn't chosen how to resume."))

(defn meera-memory [w]
  (cond
    (in "settle-turn" w.story)
      "Meera first thought Kit had covered the counter. After hearing Lou, she changed her mind: she had looked away before the sound."
    (in "ask-meera" w.story)
      "Meera thought Kit had covered the counter, though she looked away before the sound."
    True
      "Meera hasn't yet said what she remembers."))

(setv story-type
  (connected-story
    "The Cup Before the Clack"
    road.id
    "Clack! Kit's hand stops above a red counter, and Meera reaches for a gray cup. Lou catches the cup before it tips. The three are on Gorse Way beside a small game board. Kit says, ‘That was still my turn!’ Meera looks at the cup in Lou's hand. ‘Was it? I thought you'd finished.’"
    "Work out what happened before the sound, then let Meera choose how the game continues."
    {"restore-end" #("kit-turn" "The light shifts across the board.")
     "fresh-end" #("meera-turn" "A little breeze moves across the board.")}
    #(
      (Beat "slip" "steady-slip" kit.id
        "You steady the board as Kit reaches across it. His sleeve catches the red counter, and it slides off the mat onto a clear patch of pavement. ‘Oh, no,’ he says, watching it stop. Meera keeps her hands at her sides. Lou holds the cup and waits while Kit finds the words he wants."
        "Kit's red counter slipped onto the pavement."
        :reveal #(#(red patch))
        :pattern "steady ?thing after the clack")

      (Beat "ask-kit" "hear-kit" kit.id
        "Kit points to the empty mat. ‘I put the red one there. I was going to cover it, and then the noise came.’ He reaches toward Lou's hand, then stops short of the cup. ‘I didn't get it yet.’ His quiet voice grows firmer on the last word. Meera looks from his hand to the mat."
        "Kit said he had not yet covered his counter."
        :after #("slip")
        :pattern "ask ?thing what he was doing")

      (Beat "ask-meera" "hear-meera" meera.id
        "‘I thought I heard the cup go down,’ Meera says. ‘So I reached for it. I was ready to guess.’ She admits she had turned her head toward the pump house just before the clack. ‘I heard something, but I didn't actually see his hand put the cup down.’ Kit gives her a small nod."
        "Meera heard a sound but did not see the cup go down."
        :after #("ask-kit")
        :pattern "ask ?thing what she saw")

      (Beat "ask-lou" "hear-lou" lou.id
        "Lou lifts the gray cup a little. ‘I had this in my hand when the noise came,’ they say. ‘Kit was reaching for it. I think the board knocked against the paving when he moved.’ They tap its edge once: clack. Meera's eyes grow wider. The sound is close enough to have confused her from the side."
        "Lou held the cup at the sound and showed how the board could clack."
        :after #("ask-meera")
        :pattern "ask ?thing about the sound")

      (Beat "settle-turn" "settle-turn" meera.id
        "You put Kit's account beside Lou's. Meera presses a finger to her lip, then laughs at herself. ‘I was so ready to guess that I heard the wrong thing. Kit hadn't covered it.’ Kit lets out a breath. Meera still has to decide whether he should have that turn now or whether she should start a fresh one."
        "Meera accepted that Kit's turn was interrupted."
        :after #("ask-lou")
        :pattern "work out the turn with ?thing")

      (Beat "lend" "lend-cup" lou.id
        "You ask Lou about using the cup. ‘Yes, for this game,’ they say. ‘It's the rinse cup from the Tap Stand. I'll wipe it and take it back afterward.’ They set the light tin cup on the board. Its gray edge catches the soft light. Kit watches your hand, waiting for Meera to make her choice."
        "Lou lent the rinse cup and set it on the board."
        :after #("settle-turn")
        :reveal #(#(cup.id board))
        :pattern "ask ?thing to lend the cup")

      (Beat "shelf-story" "hear-shelf" lou.id
        "‘The cup has a high shelf at the Tap Stand,’ Lou says. ‘I brought it out, and I'll put it back after I've wiped it.’ They smile at the little board. ‘A cup can be useful for more than one minute of a day, as long as I remember where it needs to go next.’"
        "Lou explained where the rinse cup is kept."
        :after #("settle-turn")
        :pattern "ask ?thing about the shelf")

      (Beat "sound-test" "test-board" kit.id
        "Kit touches the edge of the board and makes another small clack. ‘That sounded bigger when I wasn't expecting it,’ he says. Meera puts a finger against the board and gives it a careful tap of her own. Her sound is almost silent. Kit tries her tap and grins. ‘That one couldn't fool anybody.’"
        "Kit and Meera compared two sounds from the board."
        :after #("settle-turn")
        :pattern "test the board with ?thing")

      (Beat "restore-choice" "choose-restore" meera.id
        "Meera looks at Kit. ‘You were in the middle of your turn. Let's give it back to you.’ Kit smiles, but leaves the counter where it fell. Meera points to the mat. ‘You can cover the red one there, and I'll guess. I already know its color, so I'll guess which side of the mat you picked.’"
        "Meera chose to restore Kit's interrupted turn."
        :after #("lend")
        :group "resume-choice"
        :pattern "choose kits turn with ?thing")

      (Beat "cover-red" "cover-red" kit.id
        "With Kit's agreement, you lift his red counter from the pavement and set it on one side of the mat. He points to the side he wants. You lower the cup over the counter, its round edge resting on the cloth. Kit watches closely. ‘Now it's my turn,’ he says. Meera covers her eyes for a moment, then opens them."
        "The cup covers Kit's red counter on the mat."
        :after #("restore-choice")
        :carry #(cup.id)
        :reveal #(#(red mat) #(cup.id mat))
        :pattern "cover the red counter with ?thing")

      (Beat "guess-red" "guess-red" meera.id
        "Meera bends until her eyes are level with the board. ‘The side near Kit,’ she says. He gives her a look that tells her nothing at all. She tries another look, then laughs. ‘You're better at that than I am.’ The cup stays over the counter; Kit wants to keep her waiting for his answer."
        "Meera guessed which side of the mat Kit chose."
        :after #("cover-red")
        :pattern "hear the red guess from ?thing")

      (Beat "restore-end" "finish-restore" kit.id
        "Kit lets the silence last just long enough. ‘You were right,’ he tells Meera. She lifts her hands in a small gesture of excitement, but he asks her to leave the cup where it is for one more moment. ‘I want to see if I can make this turn last until tomorrow,’ he says, almost under his breath."
        "Kit finished his turn with the red counter covered."
        :after #("guess-red")
        :pattern "finish kits turn with ?thing")

      (Beat "fresh-choice" "choose-fresh" meera.id
        "Meera considers the red counter, then turns to Kit. ‘Could we start fresh with mine? You can guess this time, and then I'll give you a turn.’ Kit thinks, then agrees. Neither player moves a counter yet. Meera points to the little tray beside the mat. ‘I'll use that, so it feels like a new round.’"
        "Meera chose a fresh turn for herself, with Kit's agreement."
        :after #("lend")
        :group "resume-choice"
        :pattern "choose a fresh turn with ?thing")

      (Beat "clear-red" "clear-red" kit.id
        "Kit picks his red counter up from the patch of pavement and sets it on the board, clear of the mat and tray. He rubs a little grit from his fingertips. ‘It can wait here,’ he says. Meera makes room for his hand, then reaches toward her white counter without moving it yet."
        "Kit moved his red counter from the pavement to the board."
        :after #("fresh-choice")
        :reveal #(#(red board))
        :pattern "clear the red counter with ?thing")

      (Beat "place-white" "place-white" meera.id
        "Meera takes the white counter from the board and places it on the little tray. She chooses the side nearest herself, then asks Kit to look away. He turns toward Lou, who gives him a nod with a straight face. ‘I won't tell you,’ they say. Meera holds her hands up, ready for you to cover the counter."
        "Meera placed her white counter on the tray."
        :after #("clear-red")
        :reveal #(#(white tray))
        :pattern "place the white counter with ?thing")

      (Beat "cover-white" "cover-white" meera.id
        "You lower the cup over Meera's white counter on the tray. The tin makes a soft sound against the tray, quite different from the board's clack on the paving. Meera waits until your hand is clear before telling Kit to turn back. He studies the cup, then the space around its edge."
        "The cup covers Meera's white counter on the tray."
        :after #("place-white")
        :carry #(cup.id)
        :reveal #(#(cup.id tray))
        :pattern "cover the white counter with ?thing")

      (Beat "guess-white" "guess-white" kit.id
        "Kit leans toward the tray without touching it. ‘The side near me,’ he says. Meera opens her eyes wide and says nothing. He looks at Lou, but they have folded their arms and are looking up at the sky. ‘That's not a clue,’ Kit says. Lou's quick smile tells him he is right about that."
        "Kit guessed which side of the tray Meera chose."
        :after #("cover-white")
        :pattern "hear the white guess from ?thing")

      (Beat "fresh-end" "finish-fresh" meera.id
        "‘The other side,’ Meera tells Kit. He makes a face, then asks for another guess. She leaves the cup over her counter and gives him time to study it. Lou watches the two of them across the board. Very quietly, Meera says, ‘Maybe the cup is better at keeping a secret than I am.’"
        "Meera finished her turn with the white counter covered."
        :after #("guess-white")
        :pattern "finish the fresh turn with ?thing")
      )
    :rooms [road.id pump.id tap.id]
    :closed [pump.id tap.id]
    :cast {lou.id road.id kit.id road.id meera.id road.id}
    :props {cup.id lou.id
            board road.id
            mat board
            tray board
            patch road.id
            red mat
            white board}
    :local {board (Entity "feature" "the game board" #("board")
                     "A small board rests beside the paved way.")
            mat (Entity "feature" "the game mat" #("mat")
                   "A small square of cloth lies on the board.")
            tray (Entity "feature" "the little tray" #("tray")
                    "A shallow tray has room for a counter and a cup.")
            patch (Entity "feature" "the pavement patch" #("patch")
                     "A clear patch of pavement beside the board.")
            red (Entity "feature" "the red counter" #("red counter")
                   "A small red counter belongs to the game.")
            white (Entity "feature" "the white counter" #("white counter")
                     "A small white counter belongs to the game.")}
    :details {cup.id "A gray tin cup, neither large nor small, with a round edge and a dull finish."}
    :aliases {lou.id #("lou")
              kit.id #("kit")
              meera.id #("meera")
              cup.id #("rinse cup" "cup")}
    :fixtures [board mat tray patch red white]
    :open-holders {board "on" mat "on" tray "on" patch "on"}
    :holder-covers {mat cup.id tray cup.id}
    :answers {"where is the cup" cup-place
              "where is the red counter" red-place
              "where is the white counter" white-place
              "whose turn was interrupted" interrupted-turn
              "what did meera choose" chosen-turn
              "what did meera remember" meera-memory}
    :village v))

(setv common
  #("steady kit after the clack"
    "ask kit what he was doing"
    "ask meera what she saw"
    "ask lou about the sound"
    "work out the turn with meera"
    "ask lou to lend the cup"))

(setv restore-route
  #("choose kits turn with meera"
    "take rinse cup"
    "cover the red counter with kit"
    "hear the red guess from meera"
    "finish kits turn with kit"))

(setv fresh-route
  #("choose a fresh turn with meera"
    "clear the red counter with kit"
    "place the white counter with meera"
    "take rinse cup"
    "cover the white counter with meera"
    "hear the white guess from kit"
    "finish the fresh turn with meera"))

(setv walkthroughs
  {"restore-end" (+ common restore-route)
   "fresh-end" (+ common fresh-route)})

(setv optional-walkthroughs
  {"restore-end" (+ common
                    #("ask lou about the shelf"
                      "test the board with kit")
                    restore-route)
   "fresh-end" (+ common
                  #("test the board with kit"
                    "ask lou about the shelf")
                  fresh-route)})

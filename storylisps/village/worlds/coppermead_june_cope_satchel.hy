"A missing tick on Bell Green."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "june-cope-satchel")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      selma (v.fact "selma-kaur")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      clock "june-cue-clock"
      card "june-cue-card"
      table "june-cue-table"
      crate "june-cue-crate"
      tray "june-cue-tray")

(assert (and (= (satchel.one "owner") june.id)
             (satchel.allowed? "shift" june.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (get satchel.fields "slot") "hook")))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")
             (= (get selma.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in "pond-walk" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("june-cope-satchel" "june-cope" "lew-cope"
                     "selma-kaur" "coppermead-23-bell-green"
                     "bell-green" "pond-walk"))

(defn satchel-place [w] (at-item w satchel.id))
(defn clock-place [w] (at-item w clock))
(defn card-place [w] (at-item w card))

(defn cue-choice [w]
  (cond
    (in "choose-sight" w.story)
      "June chose a card she can see beside the satchel."
    (in "choose-sound" w.story)
      "June chose to bring the tick of the clock out into the open."
    (in "compare-cues" w.story)
      "June has heard both ideas, but hasn't chosen one."
    True "June hasn't chosen a cue."))

(defn tick-state [w]
  (cond
    (in "hear-tray" w.story)
      "June heard the clock on the tray from a few steps away."
    (in "free-clock" w.story)
      "June took the clock from the satchel and can hear it close to her."
    (in "settle-clock" w.story)
      "The clock is on the tray; June hasn't yet tried listening from a few steps away."
    (in "lift-clock" w.story)
      "The clock is out of the satchel. June hasn't yet tried the tray."
    (in "miss-tick" w.story)
      "June couldn't hear the clock from a few steps away while it was in the satchel."
    (in "tuck-clock" w.story)
      "The clock is under the satchel flap; the listening test is still to come."
    (in "open-satchel" w.story)
      "June heard the clock close to the table. Lew's test from farther away is still to come."
    True "Lew's copy of the tick has stopped. June hasn't yet checked the clock."))

(defn lew-discovery [w]
  (cond
    (in "miss-tick" w.story)
      "Lew found that he couldn't hear the tick from a few steps away with the clock under the satchel flap."
    (in "tuck-clock" w.story)
      "Lew expects the clock to be loud enough inside the satchel. He hasn't tried it from a few steps away."
    (in "admit-joke" w.story)
      "Lew admitted that the first tick June heard was his copy of the tick."
    True "June doesn't yet know why the first tick stopped."))

(setv story-type
 (connected-story
  "Lew's Missing Tick"
  street.id
  "Tick, tick, tick. Then nothing. June stops on Bell Green with her tan satchel in her hand. ‘Oh, has it stopped?’ she asks. Lew presses his lips together, but his smile gives him away. Selma, beside a small folding table and a wooden crate, waits for his answer. June had wanted the sound of her little clock to help her find the satchel while they are outside."
  "Find out what happened to the tick, then help June choose a cue that works for her."
  {"sight-end" #("card-beside-satchel"
                 "The bright card and June's satchel remain together on the crate. June holds the little clock.")
   "sound-end" #("clock-on-tray"
                 "The little clock remains on the tray. June holds her satchel.")}
  #(
    (Beat "notice-tick" "notice-tick" june.id
     "June holds the satchel close and listens. From her house she is used to the sound of a clock while she picks up her bag; today she brought a little clock with her. ‘I thought I could hear it just now,’ she says. Lew looks at his boots. Selma gives him a long look. June's worried face makes his smile disappear."
     "June noticed that the tick stopped."
     :pattern "notice the missing tick with ?thing")

    (Beat "admit-joke" "admit-joke" lew.id
     "‘That was me,’ Lew says, and makes two small ticks with his tongue. ‘I thought it would be funny if I stopped.’ June lets out her breath, then gives him a look of her own. He says he heard the real clock earlier, before it went into her satchel. ‘I don't know if it's still going,’ he adds, more quietly."
     "Lew admitted that he made the first ticking sound."
     :after #("notice-tick") :pattern "hear the joke from ?thing")

    (Beat "open-satchel" "open-satchel" june.id
     "June sets her satchel on the folding table and opens the flap. She takes out the little clock and rests it beside the bag. There is a soft, steady tick. ‘There you are,’ she says. Lew leans close enough to hear it too. The table gives a little squeak under June's hand; Selma steadies one edge until it is still."
     "June put her satchel on the table and took out the running clock."
     :after #("admit-joke")
     :reveal #(#(satchel.id table) #(clock table))
     :pattern "invite ?thing to open the satchel")

    (Beat "near-tick" "near-tick" lew.id
     "Lew bends over the table, then stands up straight. ‘It's quite clear when I'm close,’ he says. A cart goes by on the paving and the tick disappears under the sound of its wheels. He waits until the cart has passed. June says she wants to find her bag from a few steps away, not only when her ear is next to it."
     "Lew heard the clock close to the table."
     :after #("open-satchel") :pattern "listen close with ?thing")

    (Beat "tuck-clock" "tuck-clock" lew.id
     "‘The clock can stay with the bag,’ Lew suggests. With June beside him, he slips it under the satchel flap. The cloth settles over it. He thinks the tick will still carry across the little space between the table and the curb. June agrees to try before deciding. Selma moves her hand from the table and waits with the bright card she brought."
     "Lew put the clock under the satchel flap for a test."
     :after #("near-tick") :reveal #(#(clock satchel.id))
     :pattern "try the flap with ?thing")

    (Beat "miss-tick" "miss-tick" june.id
     "You stand a few steps back with June. Lew stays by the table, listening without lifting the flap. June hears footsteps and Selma's sleeve against her coat, but no tick. Lew bends close and catches it through the cloth. ‘I was wrong,’ he says. ‘It's still going, but that doesn't help you hear where the bag is from here.’"
     "Lew's test showed that the tick was too quiet from a few steps away."
     :after #("tuck-clock") :pattern "test the hidden tick with ?thing")

    (Beat "compare-cues" "compare-cues" selma.id
     "Selma holds up her bright card. ‘You could set this beside the bag. I'd see it before I'd hear that little clock.’ Lew points to the shallow metal tray on the table: the clock might be easier to hear in the open. June considers both. She wants a cue from a few steps away, and asks you which one she should try."
     "Selma offered a card and Lew suggested the open tray."
     :after #("miss-tick") :pattern "weigh the two cues with ?thing")

    (Beat "choose-sight" "choose-sight" june.id
     "You suggest the bright card. June looks from it to her plain tan satchel. ‘Yes. I can look over while we talk, instead of listening for every little tick.’ Selma offers the card for the test. June hasn't moved the satchel, and the clock is still under its flap. Lew asks where they want to place the card."
     "June chose the card; nothing has moved yet."
     :after #("compare-cues") :group "cue-choice"
     :pattern "choose the bright card with ?thing")

    (Beat "raise-card" "raise-card" selma.id
     "Selma gives you the bright card. You set it upright against the back of the wooden crate, with its broad face toward the table. The color shows against the brown wood even in the soft light. Selma steps aside so June can see it. ‘There,’ she says. ‘Now the bag needs to be beside it, not behind it.’"
     "The visitor set Selma's card on the crate."
     :after #("choose-sight") :reveal #(#(card crate))
     :pattern "raise the card with ?thing")

    (Beat "shift-satchel" "shift-satchel" june.id
     "June lifts her own satchel from the table and puts it on the crate, beside the card. The round cloth edge rests against the wood; the card is still visible above it. The clock is under the flap where Lew left it. June takes her hand away slowly, making sure the bag sits flat rather than leaning against the card."
     "June moved her satchel beside the card."
     :after #("raise-card") :reveal #(#(satchel.id crate))
     :pattern "set the satchel beside the card with ?thing")

    (Beat "free-clock" "free-clock" june.id
     "June lifts the flap and takes the clock into her hand. Its tick is easy to hear this close. She leaves the satchel on the crate and settles the flap again. ‘I don't need to keep it in there for this test,’ she says. Lew watches the card rather than the clock; the bright face remains clear above the bag."
     "June took the clock out and holds it."
     :after #("shift-satchel") :reveal #(#(clock june.id))
     :pattern "free the little clock with ?thing")

    (Beat "test-sight" "test-sight" selma.id
     "You and Selma walk a few steps along the paving and turn back. The satchel is low against the crate, but the bright card shows at once. ‘I see it,’ June calls from beside the table. Selma shifts her head and can still see the card. Lew tries the same view, then moves aside so he isn't standing in front of it."
     "The card could be seen beside the satchel from a few steps away."
     :after #("free-clock") :pattern "test the bright view with ?thing")

    (Beat "sight-end" "finish-sight" june.id
     "June comes to stand with you for one more look. ‘That's the view I wanted,’ she says. She keeps the clock in her hand, ticking softly, and leaves her satchel beside the card for the moment. Selma smiles. Lew makes one very small tick with his tongue; June catches him at it and answers with two of her own."
     "June can see the card beside her satchel."
     :after #("test-sight") :pattern "finish the bright cue with ?thing")

    (Beat "choose-sound" "choose-sound" june.id
     "You suggest trying the clock in the open. June looks at the shallow metal tray. ‘I'd like to hear it without opening the bag each time,’ she says. Lew offers to help, but waits for her to take the clock out. The choice has not moved anything: the satchel is still on the table, with the clock under its flap."
     "June chose to try the tick in the open; nothing has moved yet."
     :after #("compare-cues") :group "cue-choice"
     :pattern "choose the open tick with ?thing")

    (Beat "lift-clock" "lift-clock" june.id
     "June opens the flap, takes out the clock and places it on the table. Its tick returns, small but clear to the people standing close. Lew puts his ear near it and grins. ‘The real one this time,’ he says. June closes the flap over her satchel. The tray is still beside the clock, waiting for the next part of the test."
     "June took the clock out and set it on the table."
     :after #("choose-sound") :reveal #(#(clock table))
     :pattern "lift the clock out with ?thing")

    (Beat "settle-clock" "settle-clock" lew.id
     "You lift the little clock and set it in the shallow metal tray. The base of the clock gives a light tap against the tray, then the steady ticking continues. Lew's smile disappears and he listens. ‘I can hear it here,’ he says, ‘but I said that before.’ He asks June to try from the same few steps away as the first time."
     "The visitor placed the clock on the metal tray."
     :after #("lift-clock") :reveal #(#(clock tray))
     :pattern "settle the clock on the tray with ?thing")

    (Beat "hold-satchel" "hold-satchel" june.id
     "June takes her satchel from the table and holds it by its firm grip. She wants the table clear around the tray so the clock is easy to see as well as hear. The clock stays on the metal, its face turned toward her. Selma moves the folding table a little with her hand, then lets it stand still."
     "June picked up her satchel; the clock remains on the tray."
     :after #("settle-clock") :reveal #(#(satchel.id june.id))
     :pattern "clear the table with ?thing")

    (Beat "hear-tray" "hear-tray" selma.id
     "You and Selma step back with June. There is a faint tick between the sounds of shoes on the paving. Lew stays by the table without making a sound of his own. June raises a hand when she hears the clock, and Selma nods a moment later. Another cart would be louder, June says, but just now the open tick reaches her."
     "June heard the clock on the tray from a few steps away."
     :after #("hold-satchel") :pattern "test the open tick with ?thing")

    (Beat "sound-end" "finish-sound" june.id
     "June holds her satchel at her side and listens once more. The clock ticks on the tray, not inside the bag. ‘That will do for now,’ she says. Lew starts to make his copy of the tick, then catches himself. Selma taps the edge of the table instead, and all three wait for the small, real sound to come through again."
     "June heard the clock in the open and holds her satchel."
     :after #("hear-tray") :pattern "finish the open cue with ?thing")

    (Beat "ask-home" "ask-home" june.id
     "‘There's a clock at home,’ June says. ‘I hear it when I collect my things. I didn't know how much I listened for it until I came outside.’ She smiles at Lew. ‘I like the sound, even when someone else is making it. I just don't like thinking my clock has stopped when it hasn't.’ Lew gives her a small nod."
     "June described the familiar clock sound at home."
     :after #("admit-joke") :pattern "ask ?thing about the familiar sound")

    (Beat "ask-joke" "ask-joke" lew.id
     "Lew shows you how he made the tick, pressing his tongue against the back of his teeth. ‘I thought she'd laugh straight away,’ he says. ‘I didn't think she'd be worried about the clock.’ He looks toward June. ‘I should have told her sooner.’ He tries a much softer tick, then stops without asking anyone to guess what it is."
     "Lew explained why his joke went wrong."
     :after #("admit-joke") :pattern "ask ?thing how he made the tick")

    (Beat "ask-card" "ask-card" selma.id
     "Selma says she brought the card because its bright face is easy for her to pick out against wood. ‘A plain bag can be hard to notice when I'm looking for something else,’ she says. She points to the broad face of the crate. ‘It has to face the person looking. The back of a card won't help much if that's all they can see.’"
     "Selma explained why she offered a bright card."
     :after #("compare-cues") :pattern "ask ?thing about the card")

    (Beat "ask-mistake" "ask-mistake" lew.id
     "Lew rubs his ear. ‘I could hear the clock when I bent close to the flap. I thought June would hear it from farther back too.’ He gives a short laugh. ‘That was a guess, not a test.’ He says he is glad June stood where she actually wanted to listen, rather than taking his word for it."
     "Lew described the difference between his guess and the test."
     :after #("miss-tick") :pattern "ask ?thing about his guess")
   )
  :rooms [street.id "pond-walk" home.id]
  :closed [home.id]
  :cast {june.id street.id lew.id street.id selma.id street.id}
  :props {satchel.id june.id clock satchel.id card selma.id
          table street.id crate street.id tray table}
  :local {clock (Entity "feature" "the little clock" #("clock")
                       "A small clock with a round face.")
          card (Entity "feature" "the bright card" #("card")
                      "A card with a broad, bright face.")
          table (Entity "feature" "the folding table" #("table")
                       "A small folding table standing on the paving.")
          crate (Entity "feature" "the wooden crate" #("crate")
                       "A wooden crate with a broad top.")
          tray (Entity "feature" "the metal tray" #("tray")
                      "A shallow metal tray.")}
  :details {satchel.id "June's small tan cloth satchel has gray trim and a firm grip."
            street.id "Bell Green is paved, with a low curb and open sight along the street."
            home.id "June's home stands beside Bell Green."}
  :aliases {june.id #("june") lew.id #("lew") selma.id #("selma")
            satchel.id #("satchel")}
  :fixtures [satchel.id clock card table crate tray]
  :open-holders {table "on" crate "on" tray "on"}
  :answers {"where is junes satchel" satchel-place
            "where is the clock" clock-place
            "where is the card" card-place
            "what cue did june choose" cue-choice
            "can june hear the clock" tick-state
            "what did lew discover" lew-discovery}
  :village v))

(setv common
 #("notice the missing tick with june"
   "where is junes satchel"
   "where is the clock"
   "can june hear the clock"
   "hear the joke from lew"
   "invite june to open the satchel"
   "where is junes satchel"
   "where is the clock"
   "can june hear the clock"
   "listen close with lew"
   "where is the clock"
   "try the flap with lew"
   "where is the clock"
   "test the hidden tick with june"
   "what did lew discover"
   "weigh the two cues with selma"
   "what cue did june choose"))

(setv sight-route
 #("choose the bright card with june"
   "what cue did june choose"
   "where is the card"
   "raise the card with selma"
   "where is the card"
   "where is junes satchel"
   "set the satchel beside the card with june"
   "where is junes satchel"
   "where is the clock"
   "free the little clock with june"
   "where is the clock"
   "can june hear the clock"
   "test the bright view with selma"
   "finish the bright cue with june"))

(setv sound-route
 #("choose the open tick with june"
   "what cue did june choose"
   "where is the clock"
   "lift the clock out with june"
   "where is the clock"
   "where is the clock"
   "settle the clock on the tray with lew"
   "where is the clock"
   "where is junes satchel"
   "clear the table with june"
   "where is junes satchel"
   "test the open tick with selma"
   "can june hear the clock"
   "finish the open cue with june"))

(setv walkthroughs
 {"sight-end" (+ common sight-route)
  "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
 {"sight-end"
  (+ common
     #("ask june about the familiar sound"
       "ask lew how he made the tick"
       "ask selma about the card"
       "ask lew about his guess"
       "go to pond walk"
       "go to bell green")
     sight-route)
  "sound-end"
  (+ common
     #("ask june about the familiar sound"
       "ask lew how he made the tick"
       "ask selma about the card"
       "ask lew about his guess")
     sound-route)})

"The Soup Bell Measure. Dev works out which promise can be kept at noon."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      brush (village.fact "gorse-pump-house-filter-bench-bench-brush")
      board (village.fact "gorse-pump-house-water-board")
      notice (village.fact "gorse-pump-house-water-board-notice-card")
      forecourt (village.fact "gorse-pump-house-gravel-forecourt")
      marker (village.fact "gorse-pump-house-gravel-forecourt-location-marker")
      gauge (village.fact "gorse-pump-house-kit-gauge")
      cafe (village.fact "haw-lane-lunch-room")
      counter (village.fact "haw-lane-lunch-room-soup-counter")
      token (village.fact "haw-lane-lunch-room-soup-counter-claim-token")
      table (village.fact "haw-lane-lunch-room-corner-table")
      bench (village.one brush.id "kept-at")
      pump (village.one gauge.id "kept-at")
      lou (village.one pump.id "stewards")
      dev (village.one pump.id "workers")
      usha (village.one cafe.id "stewards")
      meera (village.fact "meera-patel")
      gorse (village.one pump.id "street")
      steps (village.one cafe.id "street")
      period "winter-noon"
      time-card "noon-lunch-note"
      together-note "meera-waits-note"
      ahead-note "meera-goes-ahead-note"
      duty "second-reading-slip"
      dev-bowl "dev-soup"
      meera-bowl "meera-soup")

(assert (= (dev.one "works-at") pump.id))
(assert (<= #{usha.id dev.id} (set (meera.targets "parent"))))
(assert (pump.allowed? "manage" lou.id))
(assert (cafe.allowed? "manage" usha.id))
(assert (in steps.id (gorse.targets "joins")))
(for [room [bench board]]
  (assert (= (room.one "building") pump.id))
  (assert (= (get room.fields "access") "staff")))
(assert (= (forecourt.one "building") pump.id))
(assert (= (get forecourt.fields "access") "public"))
(for [room [counter table]]
  (assert (= (room.one "building") cafe.id))
  (assert (= (get room.fields "access") "public")))
(for [[item holder keeper slot] [[brush bench lou "shelf"] [notice board lou "shelf"]
                                 [marker forecourt lou "shelf"] [gauge pump lou "hook"]
                                 [token counter usha "shelf"]]]
  (assert (= (village.initial-placement item.id) #(holder.id slot)))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" meera.id))))
(assert (not (gauge.allowed? "shift" dev.id)))

(defn duty-answer [world]
  (cond
    (= (.get world.positions duty) lou.id) "Lou agreed to make the second reading."
    (= (.get world.positions duty) board.id) "Dev made the second reading and lodged the slip at the Water Board."
    True "Dev and Lou haven't settled who will make the second reading."))

(defn lunch-answer [world]
  (cond
    (and (in "share-the-corner-table" world.story)
         (= (.get world.positions meera.id) table.id)
         (= (.get world.positions meera-bowl) table.id))
      "Dev and Meera shared lunch at the corner table."
    (and (in "eat-after-the-check" world.story)
         (= (.get world.positions meera.id) steps.id)
         (= (.get world.positions dev-bowl) table.id))
      "Meera finished before leaving for rehearsal. Dev ate after posting the reading."
    True "No one has finished the lunch plan yet."))

(defn noon-answer [world]
  (cond
    (= (.get world.positions together-note) time-card) "It says NOON. Together."
    (= (.get world.positions ahead-note) time-card) "It says NOON. I'll go ahead."
    True "It says NOON, with a blank line below."))

(setv SoupBellMeasure
  (connected-story
    "The Soup Bell Measure" pump.id
    "You're Dev Patel. You told Meera you'd share soup at noon if your check at the pump was done. The sheet at the filter bench gives you two spaces for the gauge readings. You can't tell how long it will be until the second reading. Meera has rehearsal after lunch. She has put a note up outside that says NOON. You asked her to put it there, and now you wish you'd told her what might go in the line underneath."
    "Tell Meera what noon can mean today and settle who will make the next reading."
    {"share-the-corner-table" #("two-bowls-at-noon" "Meera tells you about the first line she has to say at rehearsal. You put your spoon down so she won't feel she has to say it fast.")
     "eat-after-the-check" #("a-bowl-after-the-reading" "Usha comes over to tell you Meera finished every drop. “She said to wait till you sat down,” she adds, and repeats Meera's first line for you. It doesn't sound much like a line you would say to a whole room.")}
    #((Beat "ready-the-filter-bench" "check-the-recording-space" brush.id
        (+ "Lou sweeps the working edge with the " (brush.attribute "hue" period) " brush. You wait until they have put it back before you lay out the sheet. "
           "One space is for the first reading and one is for the second. You leave both empty until Lou has the gauge ready.")
        "Lou swept the bench and Dev laid out the two-reading sheet."
        :pattern "get the recording space clear by ?thing")
      (Beat "make-the-first-reading" "read-the-gauge-with-lou" gauge.id
        "Lou takes the gauge down from the hook. You stay on the side where you can see the dial without leaning past them. You read the mark aloud for Lou and put it in the first space. The dial tells you the reading, but nothing about when the next one will be. Lou returns the gauge to its hook."
        "Lou handled the gauge and Dev recorded the first reading."
        :after #("ready-the-filter-bench") :reveal #(#(duty "pack") #(gauge.id pump.id))
        :pattern "read the mark with lou at ?thing")
      (Beat "read-the-second-line" "check-the-water-board" notice.id
        (+ "Under the " (notice.attribute "hue" period) " staff notice the rule for the second reading takes one line. "
           "It says to wait until you are called. “We can have soup first if one of us is free,” Lou says. "
           "You look at the empty second box and think of Meera reading that big word outside.")
        "The Water Board confirmed the next reading depends on the callback and needs a named worker."
        :after #("make-the-first-reading") :carry #(duty)
        :reveal #(#(lou.id forecourt.id)) :pattern "check the second reading under ?thing")
      (Beat "compare-the-two-noons" "read-the-public-lunch-note" marker.id
        (+ "In the open forecourt the " (marker.attribute "hue" period) " marker shelters one end of Meera's note. "
           "“It says noon, and the cafe is only round the corner,” she says. You let her tell you how many minutes she wants to have with her soup before you mention the second reading. "
           "She unfolds the bottom of the note, where there's room for another line.")
        "Dev and Meera compared the fixed lunch time with the call for a second reading."
        :after #("read-the-second-line") :pattern "read the lunch note by ?thing")
      (Beat "arrange-the-handover" "ask-lou-to-cover" lou.id
        "Lou asks you to read back the first number so they'll know which line to use. You check once against the slip, hand it over, and hear them say you'll find the second number at the board when you come back. Meera adds together below NOON and puts her pencil away. Lou takes the slip back inside."
        "Lou accepted the next reading from Dev, allowing Dev and Meera to leave together."
        :after #("compare-the-two-noons") :group "second-reading" :carry #(duty)
        :reveal #(#(duty lou.id) #(lou.id pump.id) #(meera.id cafe.id) #(together-note time-card))
        :pattern "ask ?thing to take the next reading")
      (Beat "claim-two-bowls" "ask-for-soup-together" token.id
        (+ "Usha holds out the " (token.attribute "hue" period) " claim token and Meera asks for two bowls. "
           "You both wait at the soup counter for Usha to put the token back before you move down to the table. "
           "“It's the first time you haven't made me guess if you're sitting,” Meera says.")
        "Usha served both bowls and Meera sat down before rehearsal."
        :after #("arrange-the-handover") :reveal #(#(dev-bowl table.id) #(meera-bowl table.id) #(meera.id table.id))
        :pattern "claim two bowls beside ?thing")
      (Beat "share-the-corner-table" "sit-with-meera" table.id
        "At the corner table you can see Meera's face without turning round to see how many people are behind her. “What we needed was to know who had the other number,” you say. She blows across her bowl and says, “What I needed was to know who had the other spoon.”"
        "Dev kept his promise to sit with Meera for lunch."
        :after #("claim-two-bowls") :pattern "sit down together at ?thing")
      (Beat "send-meera-ahead" "make-a-plan-for-separate-lunches" meera.id
        "You tell Meera to get her bowl while she can eat it slowly. She writes I'll go ahead in the empty part of the note. “You'll still have a spoon,” she says. “I might already know my line.” You watch her turn toward the cafe while Lou goes back in with you."
        "Meera went to the cafe first and Dev kept the second reading."
        :after #("compare-the-two-noons") :group "second-reading"
        :reveal #(#(meera.id cafe.id) #(lou.id pump.id) #(ahead-note time-card)) :pattern "send ?thing ahead to lunch")
      (Beat "post-the-second-reading" "record-the-later-number" notice.id
        "The call comes and Lou gets the gauge from its hook. You write down the second number where Lou can check it. The two boxes are finally full. Lou puts the gauge back while you leave the slip below the notice and make for the door."
        "Dev wrote the second reading and left the finished slip at the Water Board."
        :after #("send-meera-ahead") :carry #(duty)
        :reveal #(#(duty board.id) #(gauge.id pump.id))
        :pattern "post the second reading below ?thing")
      (Beat "claim-the-later-bowl" "ask-for-the-bowl-left" token.id
        "Usha shows you where Meera left the empty bowl. “She took the last sip on her feet,” she says. The claim token has gone back on its shelf. Usha serves your bowl and sets it out where you can take it. Through the window you see Meera on Well Steps, mouthing words to herself as she walks away."
        "Meera went to rehearsal after lunch and Dev picked up the bowl Usha kept for him."
        :after #("post-the-second-reading")
        :reveal #(#(meera.id steps.id) #(meera-bowl counter.id) #(dev-bowl table.id))
        :pattern "ask about the later bowl beside ?thing")
      (Beat "eat-after-the-check" "take-the-later-seat" table.id
        "From the corner table you can see the patch of Well Steps where Meera stood looking in before rehearsal. You raise the spoon a little. You wanted to get the second reading written yourself, and you also want to find time to ask her what that first line sounds like."
        "Dev sat for a later lunch after completing the pump record."
        :after #("claim-the-later-bowl") :pattern "sit down after the reading at ?thing"))
    :rooms [pump.id bench.id board.id forecourt.id gorse.id steps.id cafe.id counter.id table.id]
    :cast {lou.id pump.id usha.id counter.id meera.id forecourt.id}
    :props {brush.id None notice.id None marker.id None gauge.id None token.id None
            time-card marker.id together-note None ahead-note None duty None dev-bowl None meera-bowl None}
    :local {time-card (Entity "item" "Meera's noon note" #("noon note") "A big NOON across the top leaves a fold of paper underneath.")
            together-note (Entity "feature" "Meera's first addition" #() "Together.")
            ahead-note (Entity "feature" "Meera's second addition" #() "I'll go ahead.")
            duty (Entity "item" "the two-reading slip" #("slip") "Two separate lines record the pump readings.")
            dev-bowl (Entity "item" "Dev's bowl" #("bowl") "Usha set this bowl out for Dev.")
            meera-bowl (Entity "item" "Meera's bowl" #() "Meera will finish this bowl before rehearsal.")}
    :aliases {lou.id #("lou") meera.id #("meera") usha.id #("usha") notice.id #("water notice")
              token.id #("claim token") marker.id #("forecourt marker") gauge.id #("gauge")}
    :details {pump.id "Dev is inside the staff pump house on Gorse Way."
              forecourt.id "The open forecourt has a marker where a few people can wait without blocking the entrance."
              cafe.id "The lunch room is at 42 Well Steps. Usha is serving at the soup counter."
              table.id "The corner table looks back over Well Steps."}
    :fixtures [brush.id notice.id marker.id gauge.id token.id time-card duty dev-bowl meera-bowl]
    :open-holders {marker.id "on" time-card "on"}
    :answers {"who has the second reading" duty-answer
              "who shared lunch" lunch-answer
              "what does the noon note say" noon-answer
              "where is the gauge" (fn [world] (at-item world gauge.id))
              "where is the soup claim token" (fn [world] (at-item world token.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SoupBellMeasure
    {"share-the-corner-table" [["Who has the second reading?" "Lou agreed"]
                               ["Who shared lunch?" "Dev and Meera shared lunch"]
                               ["What does the noon note say?" "NOON. Together"]
                               ["Where is the gauge?" "at Gorse Pump House"]
                               ["Where is the soup claim token?" "at Soup Counter"]]
     "eat-after-the-check" [["Who has the second reading?" "Dev made the second reading"]
                           ["Who shared lunch?" "Meera finished before leaving"]
                           ["What does the noon note say?" "NOON. I'll go ahead"]
                           ["Where is the gauge?" "at Gorse Pump House"]
                           ["Where is the soup claim token?" "at Soup Counter"]]}))

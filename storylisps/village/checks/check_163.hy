"The Shadow at the Vote, a small watch demonstration around the use of one lamp."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      vote-marker (village.fact "meadow-board-room-vote-table-place-marker")
      queue (village.fact "meadow-board-room-queue-rail")
      clip (village.fact "meadow-board-room-queue-rail-spring-clip")
      lamp (village.fact "meadow-board-room-front-lamp")
      ring (village.fact "meadow-board-room-front-lamp-shade-ring")
      booking (village.fact "meadow-board-room-kit-booking-slate")
      shop (village.fact "violet-watchmaker")
      springs (village.fact "violet-watchmaker-tiny-spring-tray")
      scoop (village.fact "violet-watchmaker-tiny-spring-tray-sorting-scoop")
      bell (village.fact "violet-watchmaker-glass-bell")
      board-room (village.one booking.id "kept-at")
      vote (village.one vote-marker.id "kept-at")
      farah (village.one board-room.id "stewards")
      dian (village.one shop.id "stewards")
      abel (village.one shop.id "workers")
      zo (village.one dian.id "child")
      tariq (village.one farah.id "child")
      meadow (village.one board-room.id "street")
      violet (village.one shop.id "street")
      sample "watchmaker-benched-coil"
      model "zo-large-paper-coil"
      note "zo-shadow-demo-notice"
      vote-heading "farah-vote-heading"
      light "front-lamp-light"
      screen "board-room-shadow-screen"
      shop-window "watchmaker-public-window")

(assert (= "zo-webb" zo.id))
(assert (= "tariq-bakr" tariq.id))
(assert (= "watchmaker" (get abel.fields "role")))
(assert (= shop.id (abel.one "works-at")))
(assert (and (shop.allowed? "manage" dian.id) (board-room.allowed? "manage" farah.id)))
(assert (in violet.id (meadow.targets "joins")))
(for [room [vote queue lamp]]
  (assert (= board-room.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(for [room [shop springs bell]] (assert (= "staff" (get room.fields "access"))))
(for [room [springs bell]] (assert (= shop.id (room.one "building"))))
(for [[thing owner room slot keeper] [[vote-marker board-room vote "shelf" farah] [clip board-room queue "shelf" farah]
                                     [ring board-room lamp "shelf" farah] [booking board-room board-room "hook" farah]
                                     [scoop shop springs "shelf" dian]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" keeper.id)))
(assert (not (scoop.allowed? "shift" abel.id)))

(defn demonstration-answer [world]
  (cond
    (in "show-wall-shadow" world.story)
      "Zo moved the large coil against the screen in a short slot before the vote. Farah turned the lamp back afterward."
    (in "show-window-coil" world.story)
      "Tariq brought the queue to Abel's window in small groups. Abel showed the real coil under glass while Farah kept the lamp on the vote table."
    True "Zo is working out how to show the tiny coil without losing the light for the vote."))

(setv ShadowAtVote
  (connected-story
    "The Shadow at the Vote" violet.id
    "You are Zo Webb. Abel's watch part is too small to show to everyone waiting at the Meadow Board Room. You made a larger paper coil so the little gaps might show on a wall. Farah has the Front Lamp ready for the group voting on where to put a spare table next weekend. She needs people to be able to read the choices."
    "Try a way to show the coil and leave the vote with enough light to read."
    {"show-wall-shadow" #("the-coil-on-the-wall" "Tariq points to the gap before the shadow goes away. Then he walks straight to the table and reads both choices out loud.")
     "show-window-coil" #("the-light-stays-on-the-table" "Abel waits while the last two people find the gap under glass. From the next street Farah can start her vote on time.")}
    #((Beat "saw-real-coil" "ask-watchmaker" abel.id
         "Dian uses the little scoop to set a spare coil apart in the Tiny Spring Tray, then puts the scoop back. Abel lays the spare on a white card under the Glass Bell. From outside he points to a space between two turns. When you back up half a step, it looks like a single dark spot."
         "Dian selected the spare. Abel showed that the gap in the real coil is visible up close beneath glass."
         :reveal #(#(sample bell.id)) :pattern "ask ?thing what the tiny coil shows")
      (Beat "made-paper-coil" "compare-to-model" shop-window
         "You hold your larger paper coil against the wall under the window. The gap between its turns stays visible a few paces farther back. Abel says he can stay here to show the real part to two people at a time. If you use a lamp, you can show your enlarged version to the whole room."
         "The model works for a large shadow, and the real piece works for a close look at the watchmaker's window."
         :after #("saw-real-coil") :reveal #(#(model "pack") #(note "pack")) :pattern "compare the paper coil at ?thing")
      (Beat "checked-booking" "ask-vote-time" farah.id
         "Farah checks the booking slate against the time at the Vote Table marker. “I'll keep all the ballots here until we have the light where people can read. We have a small gap before that. If we turn the lamp, do the whole demonstration in that gap.”"
         "Farah confirmed a short slot before voting and kept the Vote Table for the ballots."
         :after #("made-paper-coil") :reveal #(#(vote-heading vote.id)) :pattern "ask ?thing when the vote needs the lamp")
      (Beat "found-the-light" "check-lamp-angle" lamp.id
         "Farah steadies the shade ring and turns the Front Lamp toward the side screen. Your coil casts a clear line. Tariq reads the first heading at the Vote Table and can't make out the second. Farah turns the lamp back. “One way or the other,” she says. “It won't light both evenly.”"
         "The lamp can light the shadow screen or the voting headings. Farah restored it to the table after the trial."
         :after #("checked-booking") :carry #(model) :pattern "check both light angles by ?thing")
      (Beat "asked-tariq" "check-queue-space" tariq.id
         "Tariq points to the spring clip on the Queue Rail. “If we put the time here, I can keep people back till you've shown them. Or give me a card for the window and I'll take two people at a time. They can come back to read the vote while the others are looking.”"
         "Tariq agreed to announce a short room demonstration or guide small groups to Abel's window."
         :after #("found-the-light") :pattern "ask ?thing how people can take turns")
      (Beat "made-live-slot" "book-shadow-demo" farah.id
         "You ask to show the large shadow. Farah marks the short slot on the slate and clips its time to the Queue Rail. Then she turns the shade ring toward the screen. Tariq stands at the rail while you lay the paper coil flat where people can see its shadow."
         "Farah booked the short live demo, clipped its time and aimed the lamp at the screen."
         :after #("asked-tariq") :group "demo-format" :carry #(note model)
         :reveal #(#(note clip.id) #(model screen) #(light screen)) :pattern "ask ?thing for the live shadow slot")
      (Beat "show-wall-shadow" "show-coil-shadow" screen
         "You move the paper coil down until the gap falls inside the square of light. Tariq holds a hand out to stop the front row coming too close. After everybody has seen the space between the turns, you lower the model and Farah turns the lamp back. You move the coil to the side of the queue so the Vote Table stays clear."
         "Zo operated the shadow demo and Farah restored the lamp before voting. The model now rests at the Queue Rail."
         :after #("made-live-slot") :reveal #(#(model queue.id) #(light vote.id))
         :pattern "show the open gap on ?thing")
      (Beat "made-window-route" "prepare-window-demo" farah.id
         "You ask Farah to keep the lamp where the votes go. She clips the window directions to the Queue Rail. Tariq takes the paper model to show what to look for before the real coil. He says he'll bring the first two people to Abel and meet you at the glass."
         "Farah kept the light on the ballot headings and Tariq escorted the first group to Violet Row."
         :after #("asked-tariq") :group "demo-format" :carry #(note model)
         :reveal #(#(note clip.id) #(model tariq.id) #(tariq.id violet.id))
         :pattern "ask ?thing to use the watchmaker window")
      (Beat "show-window-coil" "show-glass-coil" shop-window
         "Tariq holds up your large model while Abel turns the white card a little under the glass. The first person finds the opening in the real coil. They step back and say what to look for to the next one. Abel keeps the real part under glass, and Tariq keeps the model to bring back after the vote."
         "Abel showed the original through the window. Tariq kept the paper model for guiding the next group."
         :after #("made-window-route") :pattern "compare the real coil at ?thing"))
    :rooms [violet.id meadow.id board-room.id vote.id queue.id lamp.id shop.id springs.id bell.id]
    :cast {abel.id violet.id farah.id board-room.id tariq.id queue.id}
    :props {vote-marker.id None clip.id None ring.id None booking.id None scoop.id None
            sample None model None note None vote-heading None light vote.id screen lamp.id shop-window violet.id}
    :local {sample (Entity "item" "the actual watch coil" #("watch coil") "A small watch part showing a gap between the turns.")
            model (Entity "item" "the large paper coil" #("paper coil") "A model Zo can cast a shadow with.")
            note (Entity "item" "the demonstration notice" #("notice") "Farah can clip the time or the window route here.")
            vote-heading (Entity "item" "the vote headings" #("headings") "The two possible table positions, in small print.")
            light (Entity "feature" "the lamp light" #("light") "Light from the Front Lamp.")
            screen (Entity "feature" "the side shadow screen" #("screen") "The light can reach either this screen or the Vote Table.")
            shop-window (Entity "feature" "the watchmaker's public window" #("window") "A close view of the coil under glass from the pavement.")}
    :aliases {abel.id #("abel") farah.id #("farah") tariq.id #("tariq")}
    :fixtures [vote-marker.id clip.id ring.id booking.id scoop.id sample]
    :closed [shop.id springs.id bell.id]
    :open-holders {clip.id "on" screen "on"}
    :answers {"how did people see the coil" demonstration-answer
              "where is the paper coil" (fn [world] (at-item world model))
              "where is the watch coil" (fn [world] (at-item world sample))
              "where is the demonstration notice" (fn [world] (at-item world note))
              "where is tariq" (fn [world] (at-item world tariq.id))
              "where is the lamp aimed" (fn [world] (at-item world light))
              "where is the shade ring" (fn [world] (at-item world ring.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ShadowAtVote
    {"show-wall-shadow" [["How did people see the coil?" "Zo moved the large coil"]
                         ["Where is the paper coil?" "at Queue Rail"]
                         ["Where is the watch coil?" "at Glass Bell"]
                         ["Where is the demonstration notice?" "on Queue Rail spring clip"]
                         ["Where is Tariq?" "at Queue Rail"]
                         ["Where is the lamp aimed?" "at Vote Table"]
                         ["Where is the shade ring?" "at Front Lamp"]]
     "show-window-coil" [["How did people see the coil?" "Abel showed the real coil"]
                         ["Where is the paper coil?" "Tariq Bakr has"]
                         ["Where is the watch coil?" "at Glass Bell"]
                         ["Where is the demonstration notice?" "on Queue Rail spring clip"]
                         ["Where is Tariq?" "at Violet Row"]
                         ["Where is the lamp aimed?" "at Vote Table"]
                         ["Where is the shade ring?" "at Front Lamp"]]}))

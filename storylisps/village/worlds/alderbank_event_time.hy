"A public event time becomes easier to read."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) event (village.fact "alderbank-event-card") board (village.fact "alderbank-notice-board") hall (village.fact "alderbank-hall") street (village.one board.id "street") ida (village.fact "ida-vale") kit (village.fact "kit-vale") nora (village.fact "nora-vale") large "hall-large-time-card" low "hall-lower-card-place")
(assert (= (get event.fields "event") "mending"))
(assert (= (get event.fields "day") "saturday"))
(assert (= (get event.fields "hour") 14))
(assert (= (get event.fields "minute") 0))
(assert (= (event.one "kept-at") board.id))
(assert (event.allowed? "shift" ida.id))
(assert (in ida.id (hall.targets "stewards")))
(assert (in kit.id (ida.targets "grandchild")))
(setv entry-room street.id anchor-facts #("alderbank-event-card" "alderbank-notice-board" "alderbank-hall" "wren-lane" "ida-vale" "kit-vale" "nora-vale"))
(defn time-answer [w] "The hall event card says mending on Saturday at 14:00, or two in the afternoon.")
(defn result [w] (cond (in "lower-end" w.story) "Ida moved the original event card to a lower place that Kit could read; there is no large copy." (in "copy-end" w.story) "Ida left the original card in place and posted a separate large copy of the same day and time." True "Ida has not yet settled how to make the event time easier to read."))
(defn read-answer [w] (if (in "checked-time" w.story) "Kit read Saturday at 14:00 and confirmed that means two in the afternoon, not twelve." "Kit has not yet checked the event time with Ida."))
(setv story-type
 (connected-story "Saturday at Two" street.id
  "Ida tends the hall event card on the public notice board outside Alderbank Hall. Kit wants to come to the mending event but is unsure of the small time on the card. Nora says people need a clear day and time before they make a journey. Ida can shift the original card lower, or leave it in place and post a separate large copy. Either way, the event itself remains Saturday at two in the afternoon."
  "Read the original event card, test what Kit can see, and choose how to make the time clear."
  {"lower-end" #("lower-original" "Ida moved the original card to a readable place.") "copy-end" #("large-copy" "Ida posted a separate large time card.")}
  #((Beat "heard" "ask-event" ida.id
      "Ida points to the hall event card. ‘I tend this card, and it says mending on Saturday at 14:00. That is two in the afternoon.’ Kit had thought the small figures said twelve. Nora asks them to check what can be read from where Kit stands before they change the display. Ida may shift the original card."
      "Ida identified the Saturday mending event at 14:00." :pattern "ask ?thing about the event")
    (Beat "checked-time" "read-card" kit.id
      "Kit comes close enough to read the original. ‘Saturday, one four zero zero,’ he says. Ida asks what that means on the afternoon clock. ‘Two,’ Kit says, and Nora checks that the day is Saturday. Kit changes his first answer from twelve to two. The card gives the time of the event; it does not say the hall is open for the event now."
      "Kit checked Saturday at two in the afternoon on the original." :after #("heard") :pattern "read the event card with ?thing")
    (Beat "test-view" "test-view" nora.id
      "Nora asks Kit to step back to his first place. From there the figures are too small for him to read comfortably. Ida tries holding the card lower with her hand, without removing it yet; Kit can see it there. Nora suggests a larger separate copy as another way. Both must preserve the original day and time."
      "Kit can read the original lower down, or use a large copy." :after #("checked-time") :pattern "test the view with ?thing")
    (Beat "detail-day" "detail-day" kit.id
      "Kit points to Saturday on the original event card. Nora asks him to read the word as well as the number, because the same time on another day would send someone to the hall at the wrong moment. He reads Saturday aloud. Ida says the card is for mending, not for every event at the hall."
      "The group discussed day." :after #("test-view") :pattern "ask ?thing about the day")
    (Beat "detail-hour" "detail-hour" ida.id
      "Ida writes 14:00 on a scrap, then writes two in the afternoon beside it. Kit asks whether the two zero figures mean extra minutes. Ida says they mean the hour has no extra minutes here. Nora asks him to check the original, and he finds the same figures there."
      "The group discussed hour." :after #("test-view") :pattern "ask ?thing about fourteen")
    (Beat "detail-twelve" "detail-twelve" kit.id
      "Kit says he saw the small figures from a distance and thought they said twelve. Ida asks him to come close and read every figure. He finds 14:00 and corrects himself. Nora says the wrong first reading tells them the display needs a better view; it is not a reason to hide the correction."
      "The group discussed twelve." :after #("test-view") :pattern "ask ?thing about twelve")
    (Beat "detail-event" "detail-event" ida.id
      "Ida says the card names a mending event at the hall on Saturday at two in the afternoon. The card names the event and time; it does not promise that every possible repair can be completed. Kit wants to bring a torn bag. Ida says he can ask the people running the event what help is available."
      "The group discussed event." :after #("test-view") :pattern "ask ?thing about the mending")
    (Beat "detail-hall" "detail-hall" nora.id
      "Nora points to Alderbank Hall beside the public board. The hall is a booked place; the notice gives the time of this event, not permission to enter whenever the card is visible. Ida tends the card and can help people understand the notice while they are outside."
      "The group discussed hall." :after #("test-view") :pattern "ask ?thing about the hall")
    (Beat "detail-original" "detail-original" ida.id
      "Ida tends the hall card and may shift it on the board. She will not give it away or change the printed event time. If she moves it lower, she will check that it is still visible and does not cover another notice. The card continues to belong to the hall."
      "The group discussed original." :after #("test-view") :pattern "ask ?thing about the original card")
    (Beat "detail-lower" "detail-lower" kit.id
      "Kit says the same small figures are easier to read when Ida holds the card lower. He asks her not to cover the other notice below it. Ida finds a clear place on the board and offers to shift the card there if that is their choice. People who need larger figures may still need help."
      "The group discussed lower." :after #("test-view") :pattern "ask ?thing about the lower place")
    (Beat "detail-copy" "detail-copy" nora.id
      "Nora suggests a separate piece of paper with larger figures. Ida can post it without moving the original. Kit asks whether they should copy the day and event as well as the time. Nora says yes: a large “two” alone would not say when or why to come."
      "The group discussed copy." :after #("test-view") :pattern "ask ?thing about the large copy")
    (Beat "detail-check" "detail-check" kit.id
      "Kit offers to read the copy while Nora reads the original. He will compare the event, day, and time one at a time. Ida says they can correct the separate copy before posting it if a word or figure differs. A large wrong answer would be easier to read but still wrong."
      "The group discussed check." :after #("test-view") :pattern "ask ?thing how to check a copy")
    (Beat "detail-space" "detail-space" ida.id
      "Ida looks at the other notices. There is one clear lower place for the original and a separate clear place beside it for a copy. She does not move the hall’s spare clip, which she is not offered permission to shift. Either arrangement must leave the other notices readable."
      "The group discussed space." :after #("test-view") :pattern "ask ?thing about the board space")
    (Beat "detail-cost" "detail-cost" nora.id
      "Nora says moving the original uses no extra paper, but does not make the figures bigger. Making a large copy takes a separate sheet and time to check every part. Kit says he can read either from his first place. Ida asks him which result would help him and other visitors most."
      "The group discussed cost." :after #("test-view") :pattern "ask ?thing what each plan costs")
    (Beat "detail-print" "detail-print" kit.id
      "Kit points to the small figures again. He can read them close up, but loses the line when he moves back. He asks for either a lower position or larger figures. Nora does not assume which would work; she asks him to test the first place again after the change."
      "The group discussed print." :after #("test-view") :pattern "ask ?thing about the figures")
    (Beat "detail-date" "detail-date" ida.id
      "Ida says the card tells them the day of the event, not what day it is now. Kit should check the day or ask someone who knows before setting off. The group will not change the card based on a guess about today. Nora likes keeping the event time and the present day separate."
      "The group discussed date." :after #("test-view") :pattern "ask ?thing whether today is saturday")
    (Beat "detail-bag" "detail-bag" kit.id
      "Kit wants to bring a bag with a tear to the mending event. Nora asks him to keep it until the booked time rather than leave it at the closed hall. Ida agrees that the notice does not receive items. Kit can bring the bag and ask what help the event can offer."
      "The group discussed bag." :after #("test-view") :pattern "ask ?thing about the bag")
    (Beat "detail-notice" "detail-notice" ida.id
      "Ida checks the neighboring notices before choosing a place. Another person needs to read those too. She can shift the event card or post a separate copy only in clear space, with the day and time visible. Kit offers to stand back and check the whole board after the change."
      "The group discussed notice." :after #("test-view") :pattern "ask ?thing about other notices")
    (Beat "detail-choice" "detail-choice" kit.id
      "Kit can read the original lower down, while larger figures on a second card might help someone standing farther back. He knows the second option takes a sheet and a careful comparison. Ida says she can do either and waits for him to decide after the view test."
      "The group discussed choice." :after #("test-view") :pattern "ask ?thing which display he wants")
    (Beat "lower-choice" "choose-lower" kit.id
      "Kit chooses the lower place. Ida shifts the hall's original event card there; she is allowed to tend and move it. Nora checks that it remains on the public notice board and does not cover another notice. The original is easier for Kit to see, but there will be no larger separate copy for someone who needs bigger figures."
      "Ida moved the original event card to a lower place." :after #("test-view") :group "display" :reveal #(#(event.id low)) :pattern "choose the lower card with ?thing")
    (Beat "lower-check" "check-lower" kit.id
      "Kit stands back again and reads the day and time from the lower card: Saturday, 14:00, two in the afternoon. Ida asks whether he can also see that it is a mending event. He can. Nora notes that the original card is still on the board, in a different position; the event has not changed."
      "Kit read the lowered original from his first place." :after #("lower-choice") :pattern "check the lower card with ?thing")
    (Beat "lower-end" "finish-lower" ida.id
      "Ida leaves the original card in its lower place. Kit knows when to come and can read the day again without asking. Nora says a person needing larger print may still need help; today the group moved the original, rather than making a large copy. The booked hall has not been opened early."
      "The original is lower, and no large copy was made." :after #("lower-check") :pattern "finish the lower card with ?thing")
    (Beat "copy-choice" "choose-copy" kit.id
      "Kit chooses a large separate copy. Ida leaves the original event card in its place and writes ‘Mending — Saturday — 14:00, two in the afternoon’ on a second card. She posts the copy beside it without covering the original. This takes a little more time and paper, but gives people larger figures to read."
      "Ida posted a large copy and left the original in place." :after #("test-view") :group "display" :reveal #(#(large board.id)) :pattern "choose the large copy with ?thing")
    (Beat "copy-check" "check-copy" kit.id
      "Kit reads the large copy from his first place. Nora reads the original aloud, and Kit compares each part: mending, Saturday, 14:00. Ida asks him to point out the afternoon meaning. He points to ‘two in the afternoon.’ The cards agree; the copy is not a new booking or a changed time."
      "The large copy matches the original event card." :after #("copy-choice") :pattern "check the large copy with ?thing")
    (Beat "copy-end" "finish-copy" ida.id
      "Ida leaves both cards visible on the notice board. Kit can read the large one from where he stands; the original remains where it was. They used a separate piece of paper and checked every part against the source. The booked hall has not been opened early, and the event remains Saturday at two."
      "The large copy and original agree on the event." :after #("copy-check") :pattern "finish the large copy with ?thing"))
  :rooms [street.id board.id] :cast {ida.id street.id kit.id street.id nora.id street.id}
  :props {event.id board.id large None low board.id}
  :local {large (Entity "item" "the large event copy" #("large copy" "copy") "A separate card: mending, Saturday, 14:00, two in the afternoon.") low (Entity "feature" "the lower card place" #("lower place") "A lower place on the public notice board.")}
  :fixtures [event.id large low] :aliases {ida.id #("ida") kit.id #("kit") nora.id #("nora") board.id #("board")}
  :answers {"when is the mending event" time-answer "what did they change" result "what did kit read" read-answer "where is the event card" (fn [w] (at-item w event.id)) "where is the large copy" (fn [w] (at-item w large))} :village village))
(setv walkthroughs {"lower-end" #("ask ida about the event" "read the event card with kit" "test the view with nora" "choose the lower card with kit" "check the lower card with kit" "finish the lower card with ida") "copy-end" #("ask ida about the event" "read the event card with kit" "test the view with nora" "choose the large copy with kit" "check the large copy with kit" "finish the large copy with ida")})
(setv optional-walkthroughs {"copy-end" #("ask ida about the event" "read the event card with kit" "test the view with nora" "ask kit about the day" "ask ida about fourteen" "ask kit about twelve" "ask ida about the mending" "ask nora about the hall" "ask ida about the original card" "ask kit about the lower place" "ask nora about the large copy" "ask kit how to check a copy" "ask ida about the board space" "ask nora what each plan costs" "ask kit about the figures" "ask ida whether today is saturday" "ask kit about the bag" "ask ida about other notices" "ask kit which display he wants" "choose the large copy with kit" "check the large copy with kit" "finish the large copy with ida")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

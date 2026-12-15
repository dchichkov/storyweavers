"A weather observation with a gap between readings."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) hut (v.fact "meadow-weather-hut") road (v.one hut.id "street") will (v.one hut.id "stewards")
 step (v.fact "meadow-weather-hut-reading-step") mat (v.fact "meadow-weather-hut-reading-step-grip-mat")
 dial (v.fact "meadow-weather-hut-wind-dial") dial-marker (v.fact "meadow-weather-hut-wind-dial-location-marker")
 scale (v.fact "meadow-weather-hut-rain-scale") weight (v.fact "meadow-weather-hut-rain-scale-check-weight")
 gauge (v.fact "meadow-weather-hut-kit-gauge") tari (v.fact "tari-day")
 sheet "weather-two-readings-sheet" clock "weather-two-readings-clock" card "weather-two-readings-card" board "weather-two-readings-board" marker "weather-two-readings-mark")
(assert (= (get hut.fields "access") "staff"))
(assert (= (get step.fields "access") "public"))
(assert (hut.allowed? "manage" will.id))
(assert (in tari.id (will.targets "housemate")))
(for [item [mat dial-marker weight gauge]] (assert (= (item.one "owner") hut.id))
 (assert (item.allowed? "shift" will.id)) (assert (not (item.allowed? "take" tari.id))))
(assert (= (v.initial-placement mat.id) #(step.id "shelf")))
(assert (= (v.initial-placement gauge.id) #(hut.id "hook")))

(defn report-answer [w]
 (cond (in "report-two" w.story) "Will posts two readings with their times and leaves the interval between them blank."
       (in "watch-through" w.story) "Will and Tari watch one short interval together and record when the dial changes."
       (in "wait-later" w.story) "Will keeps the first two readings as notes and arranges a later continuous watch."
       True "Will has not yet chosen how to report the readings."))
(defn interval-answer [w]
 (if (in "compare-readings" w.story) "The dial pointed left at the first time and right at the second. Nobody watched between, so the time or number of changes is unknown." "The two readings have not yet been compared."))
(defn mat-answer [w]
 (if (in "check-step" w.story) "The grip mat stays at Reading Step; a visitor can stand there without entering the staff hut." "Will has not yet checked the public reading position."))
(setv story-type
 (connected-story "Between Two Readings" road.id
  (+ "Will has two notes outside " (get hut.fields "address") ". At the first time he saw the wind dial point left; at the second, it pointed right. He was inside the staff hut between the two checks. Tari asks when the wind changed. Will looks at the blank space on the sheet. ‘I know what I saw at each end,’ he says. ‘I don't know what happened in the middle.’ They want to make a useful report without filling the gap with a guess.")
  "Help Will check the two observations and decide whether to report them, watch again, or wait."
  {"report-two" #("two-times-with-a-gap" "A visitor reads both times and asks about the blank space. Will says nobody watched then. The visitor nods and reads the two observations again, this time without joining them into one imagined movement.")
   "watch-through" #("a-short-watch-together" "Tari calls the change while Will writes the time. They compare the call and the line on the sheet before posting it. This time the interval has a watcher from beginning to end.")
   "wait-later" #("notes-kept-for-later" "Will folds the two notes into the weather folder and leaves the report space blank. Tari will return for a short watch when both have time. The missing interval remains missing.")}
  #((Beat "ask-will" "ask-about-notes" will.id
     "‘I looked once before I went inside and once after I came out,’ Will says. ‘The first arrow pointed left, the second right. I didn't see it move.’ Tari asks whether it might have moved back and forth. ‘It might,’ Will says. ‘It might also have moved once. Those notes don't tell us.’ He offers to show the two times before anyone writes a sentence about a change."
     "Will saw the dial at two times but did not watch the interval between them." :pattern "ask ?thing about the notes")
    (Beat "ask-access" "ask-about-hut" will.id
     (+ "Will points to " hut.name ". ‘The hut and the dial are staff spaces. Please stay on the public side; I can check the dial and tell you what I see.’ He leaves the gauge on its hook inside. The public Reading Step has a grip mat kept on its shelf. Will says he may move the mat, but visitors cannot take it. Tari asks to see the notes from the step rather than enter the hut.")
     "Will keeps the staff hut closed and offers the public Reading Step for examining the notes." :after #("ask-will") :pattern "ask ?thing about the hut")
    (Beat "check-step" "check-reading-step" mat.id
     (+ "The " (mat.attribute "hue" "spring-morning") " grip mat belongs to the hut and remains on its shelf at Reading Step. Will checks the ground and leaves room for a visitor to stand without leaning against the staff door. Tari stands on the public side and reads the times from a separate sheet. ‘I can see the writing here,’ he says. Will keeps the mat available for its proper use and does not lend it for holding paper.")
     "The public step gives Tari a reading position while the grip mat stays at its shelf." :after #("ask-access") :reveal #(#(sheet step.id)) :pattern "check the reading step by ?thing")
    (Beat "read-first" "read-first-note" sheet
     "The first line says LEFT and a time. Tari asks whether left is a direction on the dial or a direction from where Will stood. Will points to the fixed left mark on a small drawing, not to his own shoulder. ‘That is the mark I used,’ he says. He adds FROM THE MARKED SIDE to the sheet so someone reading later can understand the position without guessing where he stood."
     "The first note records the left dial mark and identifies the side from which Will read it." :after #("check-step") :pattern "read the first note on ?thing")
    (Beat "read-second" "read-second-note" will.id
     "Will reads the second line: RIGHT and a later time. Tari asks whether Will checked the same marks. He did. They place the two lines in time order and leave a space between them. Tari draws an arrow across the space, then stops. ‘That looks like we watched it travel,’ he says. Will folds the scrap with the arrow away. The two separate lines stay on the sheet."
     "The second note uses the same marks at a later time; an arrow would imply an unwatched movement." :after #("read-first") :pattern "read the second note with ?thing")
    (Beat "compare-readings" "compare-the-times" will.id
     "You ask what could fit between LEFT and RIGHT. Tari suggests one change. Will suggests several changes ending at the same place. Both fit the two notes. ‘And neither is something I saw,’ Will says. They write NOT WATCHED between the times. Tari reads the sheet back without adding a path for the arrow. The result is less tidy than a single line, but another observer can tell exactly where the evidence stops."
     "The two readings do not determine when or how often the dial changed." :after #("read-second") :pattern "compare the times with ?thing")
    (Beat "check-dial" "ask-about-dial" will.id
     (+ "Will checks the " (dial-marker.attribute "hue" "spring-morning") " location marker at Wind Dial inside the staff hut. It belongs to the hut and stays on its shelf. He returns to the public side and confirms that the left and right marks have not been moved. Tari asks whether the marker should go on the report. ‘It identifies the place,’ Will says, ‘but we don't take it outside. I'll write the place name on our own card.’")
     "Will checks the staff dial marker without lending or shifting it; the report uses a separate place name." :after #("compare-readings") :pattern "ask ?thing about the dial")
    (Beat "check-scale" "ask-about-rain-scale" will.id
     "Tari notices the rain scale through the open staff doorway and asks whether it can fill the wind gap. Will says the scale measures a different thing. He checks its weight on the staff shelf and leaves both in place. ‘A useful rain check would still not tell us when the wind dial moved,’ he says. Tari agrees to keep that observation separate rather than use an available number to answer the wrong question."
     "The rain scale and its check weight cannot establish what happened to the wind dial." :after #("compare-readings") :pattern "ask ?thing about the rain scale")
    (Beat "check-gauge" "ask-about-gauge" will.id
     (+ "The hut's " (gauge.attribute "hue" "spring-morning") " gauge hangs on its staff hook. Will may move it, but Tari cannot take it. Will says they can make the report from the notes without borrowing the gauge. ‘If we use it for another measurement, we'll name that measurement separately.’ He leaves it on the hook and brings only a blank card to the public step.")
     "The staff gauge remains on its hook; the report uses a separate blank card." :after #("compare-readings") :reveal #(#(card step.id)) :pattern "ask ?thing about the gauge")
    (Beat "practice-watch" "practice-a-watch" tari.id
     "Tari watches a small paper arrow while Will looks away and then looks back. Tari moves it twice before Will's second look. Will correctly says the starting and ending marks, but misses both movements. They repeat while Tari calls ‘change’ at each move and Will writes a mark. This time the number of changes is known because someone watched throughout. They agree to use the real dial only while Will is responsible for the staff hut."
     "A short practice shows why a continuous watcher can record changes that two checks miss." :after #("compare-readings") :reveal #(#(marker step.id)) :pattern "practice a watch with ?thing")
    (Beat "check-time" "check-time-for-watch" tari.id
     "Tari checks the time he has before his next task. He can watch for a short agreed interval, not indefinitely. Will can read and record at the end while Tari calls each change. They test a handoff: Tari says when the watch starts; Will writes that time; Tari says when he must stop. ‘If one of us leaves early,’ Tari adds, ‘we write that down too.’ A short complete interval is more useful than an uncertain long one."
     "Tari can watch for a short agreed interval, with start and stop recorded." :after #("practice-watch") :reveal #(#(clock step.id)) :pattern "check the watch time with ?thing")
    (Beat "prepare-report" "write-two-reading-card" will.id
     "Will writes the first time and LEFT on one line, the second time and RIGHT on another, and NOT WATCHED BETWEEN below them. Tari reads it without having heard the earlier conversation. He can identify both observations and the gap. Will adds the place name, Wind Dial, on the separate card. The hut's gauge and markers remain inside, and the public step stays clear for a visitor."
     "A separate card records two timed observations and explicitly marks the unobserved interval." :after #("compare-readings") :reveal #(#(card step.id)) :pattern "write a two reading card with ?thing")
    (Beat "discuss-report" "discuss-the-report" will.id
     "Will lays the two notes beside the blank report. ‘We can publish the two timed readings with the gap, watch a new short interval together, or keep the notes and return later,’ he says. Tari asks which one answers his original question. ‘Only a watched interval can tell us what happens during that interval,’ Will replies. ‘It won't tell us what happened earlier.’ They choose a plan without making the old gap disappear."
     "Will offers two timed readings, a new continuous watch, or a later watch without claiming the old interval was observed." :after #("compare-readings") :pattern "discuss the report with ?thing")
    (Beat "report-two" "post-two-readings" will.id
     "Will puts the separate card beside the public step, clear of the grip mat and staff door. It shows LEFT at the first time, RIGHT at the second, and NOT WATCHED BETWEEN. Tari reads it and asks whether the dial changed once. Will points to the blank interval. ‘We don't know.’ Tari says the card answers the question he can ask, even though it does not answer every question he wanted to ask."
     "Will posts the two timed readings with the unobserved interval clearly marked." :after #("discuss-report" "prepare-report") :group "report" :reveal #(#(card step.id) #(sheet step.id)) :pattern "post the two readings with ?thing")
    (Beat "watch-through" "watch-a-new-interval" tari.id
     "Will records the agreed start time while Tari watches from the public side. When the dial changes, Tari calls ‘change’ and Will marks the time. They continue until the agreed stop, then compare the marks and write the start and end beside them. Will labels this as a new watch, not a reconstruction of the earlier gap. The staff equipment stays with Will; the public step and grip mat remain clear for visitors."
     "Tari watches a new complete interval while Will records its start, changes, and stop." :after #("discuss-report" "check-time") :group "report" :reveal #(#(sheet step.id) #(clock step.id) #(tari.id step.id) #(will.id step.id)) :pattern "watch a new interval with ?thing")
    (Beat "wait-later" "arrange-a-later-watch" tari.id
     "Tari has another task and chooses to return when he can watch for a full interval. Will folds the two original readings into the weather folder, with NOT WATCHED BETWEEN still visible. They agree on a time and who will call the start, but do not add a reading that has not happened. Will returns the separate card and leaves the gauge and check weight in the staff hut."
     "Will keeps the two notes with their gap and arranges a later complete watch with Tari." :after #("discuss-report") :group "report" :reveal #(#(sheet hut.id) #(card hut.id)) :pattern "arrange a later watch with ?thing"))
  :rooms [road.id hut.id step.id dial.id scale.id] :closed [hut.id dial.id scale.id] :cast {will.id road.id tari.id step.id}
  :props {mat.id None dial-marker.id None weight.id None gauge.id None sheet None clock None card None board None marker None}
  :local {sheet (Entity "item" "the timed observation sheet" #("sheet") "Two observations are separated by an unobserved interval.") clock (Entity "feature" "the watch time card" #("time card") "The card marks the start and end of an agreed watch.") card (Entity "item" "the separate report card" #("report card") "A card can report two observations without inventing the interval.") board (Entity "feature" "the weather board" #("board") "A place for a report clear of the staff doorway.") marker (Entity "feature" "the paper practice arrow" #("paper arrow") "A small arrow for testing what a watcher can miss.")}
  :fixtures [mat.id dial-marker.id weight.id gauge.id sheet card] :open-holders {board "on"}
  :aliases {will.id #("will") tari.id #("tari") mat.id #("grip mat") dial-marker.id #("dial marker") weight.id #("check weight") gauge.id #("gauge")}
  :answers {"what is the report plan" report-answer "what happened between the readings" interval-answer "where can a visitor read" mat-answer "where is the observation sheet" (fn [w] (at-item w sheet)) "where is the hut gauge" (fn [w] (at-item w gauge.id))}
  :village v))
(setv entry-room road.id anchor-facts #("meadow-weather-hut" "meadow-weather-hut-reading-step-grip-mat" "meadow-weather-hut-wind-dial-location-marker" "meadow-weather-hut-rain-scale-check-weight" "meadow-weather-hut-kit-gauge" "will-day" "tari-day"))
(setv walkthroughs {"report-two" #("Ask Will Day about the notes." "Ask Will Day about the hut." "Go to Reading Step." "Check the reading step by Reading Step grip mat." "Read the first note on the timed observation sheet." "Go to Primrose Road." "Read the second note with Will Day." "Compare the times with Will Day." "Discuss the report with Will Day." "Write a two reading card with Will Day." "Post the two readings with Will Day.")
 "watch-through" #("Ask Will Day about the notes." "Ask Will Day about the hut." "Go to Reading Step." "Check the reading step by Reading Step grip mat." "Read the first note on the timed observation sheet." "Go to Primrose Road." "Read the second note with Will Day." "Compare the times with Will Day." "Discuss the report with Will Day." "Go to Reading Step." "Practice a watch with Tari Day." "Check the watch time with Tari Day." "Watch a new interval with Tari Day.")
 "wait-later" #("Ask Will Day about the notes." "Ask Will Day about the hut." "Go to Reading Step." "Check the reading step by Reading Step grip mat." "Read the first note on the timed observation sheet." "Go to Primrose Road." "Read the second note with Will Day." "Compare the times with Will Day." "Discuss the report with Will Day." "Go to Reading Step." "Arrange a later watch with Tari Day.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

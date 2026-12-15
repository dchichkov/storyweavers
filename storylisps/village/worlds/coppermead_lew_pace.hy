"Mira chooses when a story line can continue."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) lew (village.fact "lew-cope") mira (village.fact "mira-kaur") june (village.fact "june-cope") chalk (village.fact "lew-cope-chalk-box") home (village.one lew.id "home") street (village.one home.id "street") story-card "pace-story-card" record "pace-round-record" spoken-mark "pace-spoken-mark" cue-mark "pace-cue-mark" table "pace-reading-table")
(assert (in lew.id (june.targets "child")))
(assert (= (chalk.one "owner") lew.id))
(assert (chalk.allowed? "lend" lew.id))
(assert (not (chalk.allowed? "take" mira.id)))
(assert (= (get mira.fields "age") 8))
(setv entry-room street.id anchor-facts #("lew-cope" "lew-cope-chalk-box" "mira-kaur" "june-cope" "coppermead-23-bell-green" "bell-green"))
(defn result [w] (cond (in "mira-end" w.story) "Mira chose to read the short line herself; Lew waited for her chosen signal." (in "lew-end" w.story) "Mira asked Lew to read the short line, and he waited for her chosen signal before continuing." True "Mira and Lew have not finished the reading round."))
(defn method [w] (cond (in "cue-rehearsal" w.story) "Mira turned Anwar's cue to WAIT and READY herself; Lew stopped and continued only when she changed her signal." (in "spoken-rehearsal" w.story) "Mira said wait and ready herself; Lew stopped and continued only when she changed her signal." (in "used-anwar-cue" w.story) "Mira practiced turning Anwar's WAIT and READY cue; the reading line has not yet been rehearsed." (in "spoken-method" w.story) "Mira practiced saying wait and ready; the reading line has not yet been rehearsed." True "Mira has not yet chosen a way to signal her pace."))
(setv story-type
 (connected-story "Mira Sets the Pace" street.id
  "Lew and Mira are preparing a short reading on Bell Green. Lew wants to help the words move along; Mira wants time to think before the next line. June suggests a way for Mira to say wait and ready so Lew can follow her pace. They can practice the words aloud, or use a suitable two-sided cue if one is available. Mira will choose who reads the final line."
  "Practice a signal Mira controls, rehearse stopping and continuing, and choose who reads."
  {"mira-end" #("mira-reads" "Mira read the line at her own pace.") "lew-end" #("lew-reads" "Lew read the line after Mira's signal.")}
  #((Beat "heard" "ask-reading" lew.id
      "Lew says, ‘I want to help Mira practice a short story line, but I sometimes start the next words too soon.’ June asks him to let Mira choose when he continues. Lew keeps his own chalk box beside him; the reading can use a separate story card without taking his chalk."
      "Lew wants to follow Mira's pace instead of starting too soon." :pattern "ask ?thing about the reading")
    (Beat "heard-mira" "ask-pace" mira.id
      "Mira says, ‘When I need time, please stop. When I am ready, I can tell you.’ Lew asks whether she wants to say the words or use a sign. June says either can work if Mira controls it herself; no sign can speak for her without her choice."
      "Mira wants to control the wait and the restart." :after #("heard") :reveal #(#(story-card street.id) #(record street.id)) :pattern "ask ?thing about the pace")
    (Beat "detail-need" "detail-need" mira.id
      "Mira says waiting gives her time to find the words without someone starting the next line for her. She wants to say when she is ready. Lew asks how he will know. Mira says they can agree on a signal and practice following it before they choose a reader."
      "The group discussed need." :after #("heard-mira") :pattern "ask ?thing what waiting gives her")
    (Beat "detail-listen" "detail-listen" lew.id
      "Lew says he sometimes fills a pause because he thinks he is helping. June asks him to wait when Mira signals WAIT instead. Lew agrees to stop and not restart until Mira gives READY. He wants to practice once so Mira can see whether he actually follows her."
      "The group discussed listen." :after #("heard-mira") :pattern "ask ?thing about stopping")
    (Beat "detail-spoken" "detail-spoken" mira.id
      "Mira can say “wait” and later say “ready.” Lew can hear those words and practice stopping and continuing. She chooses when to say each word; they are not a promise that she will always be ready quickly. June can mark the spoken method on the record."
      "The group discussed spoken." :after #("heard-mira") :pattern "ask ?thing about spoken signals")
    (Beat "detail-cue" "detail-cue" mira.id
      "Mira says a cue with WAIT on one side and READY on the other could show which signal she chooses. The holder must turn it herself; a card held by someone else does not decide for her. If no matching cue is carried, the spoken method remains available."
      "The group discussed cue." :after #("heard-mira") :pattern "ask ?thing about a two sided cue")
    (Beat "detail-first" "detail-first" june.id
      "June asks them to try one wait and one restart before choosing who reads. That shows whether Lew follows Mira’s pace, not whether Mira is required to read. A later practice line can use the same method. The final reader remains Mira’s choice after that work."
      "The group discussed first." :after #("heard-mira") :pattern "ask ?thing why they practice first")
    (Beat "detail-words" "detail-words" lew.id
      "Lew shows the separate card: “The boat reached the bank.” The words are short enough to practice a pause without completing a whole performance. Mira can hold the card if she chooses to read, or ask Lew to hold it. Lew’s chalk box stays his."
      "The group discussed words." :after #("heard-mira") :pattern "ask ?thing about the story line")
    (Beat "detail-control" "detail-control" mira.id
      "Mira says she decides when WAIT changes to READY. Lew can ask if she wants to continue, but cannot treat a silence or a card in his own hand as her answer. June agrees and asks him to wait for Mira’s actual word or action."
      "The group discussed control." :after #("heard-mira") :pattern "ask ?thing who changes the signal")
    (Beat "detail-record" "detail-record" june.id
      "June has a separate record with room for one method mark. The spoken mark records that Mira used words; the cue mark records that she used Anwar’s card if the visitor brings it. The record should describe what was actually rehearsed, not say that Mira agreed to every later line."
      "The group discussed record." :after #("heard-mira") :pattern "ask ?thing about the pace record")
    (Beat "detail-choice" "detail-choice" mira.id
      "Mira says she might read the final line herself, or ask Lew to read when she is ready. She wants to try the stop and restart first. Lew says offering help does not mean he must be the reader. June will ask Mira after the practice rather than choose for her."
      "The group discussed choice." :after #("heard-mira") :pattern "ask ?thing about choosing the reader")
    (Beat "detail-pause" "detail-pause" lew.id
      "Lew says he can stop speaking, keep his place on the card, and wait. He does not need to fill the quiet with another sentence. Mira asks him to resume only after she gives her ready signal. June will watch whether the practice follows that agreement."
      "The group discussed pause." :after #("heard-mira") :pattern "ask ?thing what happens during a pause")
    (Beat "detail-chalk" "detail-chalk" lew.id
      "Lew owns his chalk box and can lend it, but the group does not need chalk for this reading. He keeps it beside him. Mira can point to the separate story card without taking the box. The pace record is another separate item."
      "The group discussed chalk." :after #("heard-mira") :pattern "ask ?thing about the chalk box")
    (Beat "detail-table" "detail-table" june.id
      "June offers a clear table for the story card and pace record. She can put both there before they practice so each person can see them. Placing the card does not start the reading. Mira still chooses the signal method and the final reader."
      "The group discussed table." :after #("heard-mira") :pattern "ask ?thing about the reading table")
    (Beat "detail-later" "detail-later" mira.id
      "Mira says a signal for this short round does not decide whether she wants another line afterward. Lew agrees to ask and stop if she says not yet. June says the record is about this practice, not permission to continue a whole story without asking."
      "The group discussed later." :after #("heard-mira") :pattern "ask ?thing about another line")
    (Beat "set-reading" "set-reading" june.id
      "June moves the separate story card and pace record onto the clear table. Mira points to the short line; Lew confirms the record is not a command to read it yet. Both objects are visible and can be seen while the group chooses a signal method."
      "June placed the story card and record on the reading table." :after #("heard-mira") :reveal #(#(story-card table) #(record table)) :pattern "set the reading table with ?thing")
    (Beat "spoken-method" "practice-spoken" mira.id
      "Mira chooses the spoken practice. She says ‘wait,’ and Lew stops before the next line. After a moment she says ‘ready,’ and he waits for her to finish the word before continuing. June marks ‘spoken’ on the separate record. Mira can change her signal herself; Lew does not guess it for her."
      "Mira practiced the spoken wait and ready signals." :after #("heard-mira") :group "signal-method" :reveal #(#(spoken-mark record)) :pattern "practice spoken signals with ?thing")
    (Beat "spoken-rehearsal" "rehearse-spoken" lew.id
      "Lew begins the practice line. Mira says ‘wait,’ and he stops. She takes a moment, then says ‘ready.’ He continues with ‘the boat reached the bank.’ June asks who decided when the words continued. ‘I did,’ Mira says. The record keeps the spoken mark."
      "Mira used spoken signals while Lew rehearsed a line." :after #("spoken-method") :pattern "rehearse the spoken line with ?thing")
    (Beat "choose-reader" "ask-reader" mira.id
      "June asks Mira who should read the final line. Mira can read it herself while Lew waits, or ask Lew to read when she signals ready. Lew says he is happy with either. The earlier practice does not mean Mira has agreed to one reader; she chooses now."
      "Mira can read the final line or ask Lew to read it." :after #("heard-mira") :pattern "ask ?thing who should read")
    (Beat "mira-choice" "choose-mira" mira.id
      "Mira chooses to read. Lew gives her the separate story card and agrees to wait while she finds the words. June keeps the pace record. The line belongs to this round; choosing to read now does not require Mira to read every later line."
      "Mira chose to read the final line herself." :after #("choose-reader") :group "reader" :reveal #(#(story-card mira.id)) :pattern "choose mira to read with ?thing")
    (Beat "mira-end" "finish-mira" mira.id
      "Mira takes a moment, then reads, ‘The boat reached the bank.’ Lew waits until she finishes. June asks whether she wants another line; Mira says not yet, and the round stops. Mira keeps the story card and June keeps the pace record."
      "Mira read the line herself and chose to stop the round." :after #("mira-choice") :reveal #(#(record june.id)) :pattern "finish mira reading with ?thing")
    (Beat "lew-choice" "choose-lew" mira.id
      "Mira asks Lew to read the final line when she is ready. Lew keeps the story card but does not begin immediately. June keeps the separate pace record. Mira's choice to have Lew read this line does not give him control over when she wants to continue."
      "Mira asked Lew to read after her signal." :after #("choose-reader") :group "reader" :reveal #(#(story-card lew.id)) :pattern "choose lew to read with ?thing")
    (Beat "lew-end" "finish-lew" lew.id
      "Mira says she is ready, and Lew reads, ‘The boat reached the bank.’ She then says the round can stop. June keeps the record and Lew holds the story card. The line was spoken by Lew, but Mira chose its start and end."
      "Lew read after Mira's ready signal and stopped when she asked." :after #("lew-choice") :reveal #(#(record june.id)) :pattern "finish lew reading with ?thing"))
  :rooms [street.id] :cast {lew.id street.id mira.id street.id june.id street.id}
  :props {chalk.id lew.id story-card None record None spoken-mark None cue-mark None table street.id}
  :local {table (Entity "feature" "the reading table" #("table") "A clear table for the story card and pace record.") story-card (Entity "item" "the short story card" #("story card") "A separate card with the line: The boat reached the bank.") record (Entity "item" "the pace practice record" #("pace record" "record") "A record of the signal method used in this round.") spoken-mark (Entity "item" "the spoken-signal mark" #("spoken mark") "A mark showing that Mira practiced the words wait and ready.") cue-mark (Entity "item" "the cue-signal mark" #("cue mark") "A mark showing that Mira used Anwar's two-sided cue.")}
  :fixtures [chalk.id story-card record spoken-mark cue-mark table] :open-holders {record "on" table "on"} :aliases {lew.id #("lew") mira.id #("mira") june.id #("june")}
  :answers {"how did mira signal" method "who read the final line" result "where is the pace record" (fn [w] (at-item w record)) "where is the spoken mark" (fn [w] (at-item w spoken-mark)) "where is the cue mark" (fn [w] (at-item w cue-mark))} :village village))
(defclass ReadingPace [story-type]
 (setv import-views {#("birchfield-anwar-cue" "anwar-ready-wait-cue") (ItemView "borrowed-ready-cue" (Entity "item" "Anwar's ready and wait cue" #("ready wait cue" "cue") "A small two-sided paper cue: READY on one side, WAIT on the other. Its holder chooses which side to show."))}
  beats (+ story-type.beats #((Beat "used-anwar-cue" "use-anwar-cue" mira.id
    "You offer Anwar's two-sided cue to Mira. She turns it to WAIT herself, and Lew stops. When she is ready, she turns it to READY; Lew continues. June marks ‘cue’ on the record and Mira returns the cue to you. The card reports Mira's own signal, not agreement on anyone else's behalf."
    "Mira used Anwar's cue to practice WAIT and READY." :after #("heard-mira") :group "signal-method" :carry #("borrowed-ready-cue") :reveal #(#(cue-mark record)) :pattern "show the ready wait cue to ?thing")
   (Beat "cue-rehearsal" "rehearse-cue" lew.id
    "You offer the cue again for the reading practice. Mira shows WAIT, so Lew stops. After a moment she turns it to READY, and he continues with ‘the boat reached the bank.’ She returns the cue to you. June notes that Mira chose both signals; the card did not make the choice for her."
    "Mira used Anwar's cue while Lew rehearsed a line." :after #("used-anwar-cue") :carry #("borrowed-ready-cue") :pattern "rehearse the cue line with ?thing")))
  answers (| story-type.answers {"how did anwar's cue help" (fn [w] (if (in "cue-rehearsal" w.story) "Mira turned the cue to WAIT and READY herself during Lew's practice; he followed her chosen pace." "Anwar's cue has not yet been used for the reading practice."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "choose-reader") (not (or (in "spoken-rehearsal" self.story) (in "cue-rehearsal" self.story))))
    "Practice and rehearse a spoken signal, or use and rehearse with Anwar's cue first.")))
 (defn toward-beat [self id]
  (if (and (= id "choose-reader") (in "heard-mira" self.story) (not (or (in "spoken-rehearsal" self.story) (in "cue-rehearsal" self.story))))
   (self.toward-beat (cond (in "spoken-method" self.story) "spoken-rehearsal" (in "used-anwar-cue" self.story) "cue-rehearsal" (self.carried? "borrowed-ready-cue") "cue-rehearsal" True "spoken-rehearsal"))
   (.toward-beat (super) id))))
(setv story-type ReadingPace)
(setv walkthroughs {"mira-end" #("ask lew about the reading" "ask mira about the pace" "practice spoken signals with mira" "rehearse the spoken line with lew" "ask mira who should read" "choose mira to read with mira" "finish mira reading with mira") "lew-end" #("ask lew about the reading" "ask mira about the pace" "practice spoken signals with mira" "rehearse the spoken line with lew" "ask mira who should read" "choose lew to read with mira" "finish lew reading with lew")})
(setv optional-walkthroughs {"mira-end" #("ask lew about the reading" "ask mira about the pace" "ask mira what waiting gives her" "ask lew about stopping" "ask mira about spoken signals" "ask mira about a two sided cue" "ask june why they practice first" "ask lew about the story line" "ask mira who changes the signal" "ask june about the pace record" "ask mira about choosing the reader" "ask lew what happens during a pause" "ask lew about the chalk box" "ask june about the reading table" "ask mira about another line" "set the reading table with june" "practice spoken signals with mira" "rehearse the spoken line with lew" "ask mira who should read" "choose mira to read with mira" "finish mira reading with mira")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

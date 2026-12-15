"Blythe Threads One Needle"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) case (v.fact "blythe-pope-needle-case") blythe (v.one case.id "owner") home (v.one case.id "kept-at") road (v.one home.id "street") other (v.fact "primrose-road") sacha (v.fact "sacha-noel") abel (v.fact "abel-nunn") table "blythe-thread-table" tray "blythe-thread-tray" rest "blythe-thread-rest" needle "blythe-thread-needle" eye "blythe-thread-eye" thread "blythe-thread-thread" note "blythe-thread-note")
(assert (= "family" (get home.fields "access"))) (assert (case.allowed? "shift" blythe.id)) (assert (case.allowed? "lend" blythe.id)) (assert (not (case.allowed? "take" sacha.id))) (assert (= #(home.id "shelf") (v.initial-placement case.id))) (assert (in other.id (road.targets "joins"))) (assert (in abel.id (blythe.targets "neighbor")))
(defn case-answer [w] (if (= (.get w.positions case.id) table) (if (and (in "open" w.story) (not (or (in "close-empty" w.story) (in "store-own" w.story)))) "Blythe's needle case is open and empty on the public table." "Blythe's closed needle case is on the public table.") "Blythe's needle case is at her family home."))
(defn needle-answer [w] (cond (= (.get w.positions needle) case.id) "Blythe's needle is inside her closed case." (= (.get w.positions needle) tray) "Blythe's needle is on the work tray." (= (.get w.positions needle) sacha.id) "Sacha holds Blythe's needle under the short loan." (= (.get w.positions needle) blythe.id) "Blythe holds her returned needle." (= (.get w.positions needle) rest) "Blythe's threaded needle is on the visible rest." True "Blythe has not set out the needle."))
(defn permission-answer [w] (cond (in "return-help" w.story) "Sacha returned Blythe's needle; the short loan ended." (in "choose-help" w.story) "Blythe allowed Sacha one supervised threading with a direct return." (in "choose-own" w.story) "Blythe chose to thread her own needle and did not lend it." (in "open" w.story) "Sacha may look; Blythe has not allowed use of the needle yet." True "Blythe has not yet offered a needle use."))
(defn abel-answer [w] (cond (in "report-help" w.story) "Blythe told Abel that Sacha threaded and returned the needle; Abel saw the later arrangement, not the work." (in "report-own" w.story) "Blythe told Abel she threaded her needle and put it in the case; he did not watch the work." (in "look-case" w.story) "Abel saw the closed case before leaving but has not yet heard who threaded the needle." True "Abel has not yet looked over the case."))
(setv base (connected-story "Blythe Threads One Needle" road.id
 "Blythe brings her own closed needle case outside. She can lend the needle to Sacha for one supervised threading and direct return, or thread it herself and put it back in the case. Abel goes away during the work and learns the result from Blythe afterward."
 "Ask before using the needle, carry out Blythe's choice and report the actual result to Abel."
 {"finish-help" #("finish-help" "Sacha threads and returns the needle; Blythe sets it on the rest.") "finish-own" #("finish-own" "Blythe threads her needle and puts it in her closed case.")}
 #(
 (Beat "ask-blythe" "ask-blythe" blythe.id
  "Blythe keeps her own wooden needle case on a shelf at her family home. She wants to prepare one needle with thread for a later piece of sewing. She can do it herself or let Sacha help for one short task. The visitor may look but may not take her case or needle."
  "Blythe keeps her own wooden needle case on a shelf at her family home." :pattern "ask ?thing about her needle case")
 (Beat "ask-sacha" "ask-sacha" sacha.id
  "Sacha would like to help put the thread through the eye of the needle, but will ask before handling Blythe’s needle. They say Blythe can say no to help and still have the same thread ready. Blythe says she will choose after showing the closed case and the separate thread."
  "Sacha would like to help put the thread through the eye of the needle, but will ask before handling Blythe’s needle." :pattern "ask ?thing about the thread" :after #("ask-blythe"))
 (Beat "ask-abel" "ask-abel" abel.id
  "Abel offers to look at the closed case before he goes to Primrose Road for a brief errand. He will not see what happens while he is away. Blythe says she can tell him afterward who threaded the needle and where she put it, without claiming he saw the work."
  "Abel offers to look at the closed case before he goes to Primrose Road for a brief errand." :pattern "ask ?thing about watching" :after #("ask-sacha"))
 (Beat "bring" "bring" blythe.id
  "Blythe brings her actual closed case from her family home to a public table on Low Meadow. One needle is inside the case, with its eye part on the needle. A separate thread, work tray and clear rest are on the table. Sacha and Abel may look; Blythe has not lent the needle or case."
  "Blythe brings her actual closed case from her family home to a public table on Low Meadow." :pattern "bring the needle case outside with ?thing" :after #("ask-abel") :reveal #(#(table road.id) #(tray table) #(rest table) #(case.id table) #(needle case.id) #(eye needle) #(thread table) #(note table)))
 (Beat "look-case" "look-case" abel.id
  "Abel sees Blythe’s closed case and the separate thread. He cannot see the needle inside through the closed case. Blythe says she can open her own case after he leaves. Abel agrees that a closed case and thread do not show who will do the threading."
  "Abel sees Blythe’s closed case and the separate thread." :pattern "look over the closed case with ?thing" :after #("bring"))
 (Beat "abel-leaves" "abel-leaves" abel.id
  "Abel walks to the actual public Primrose Road for his errand. Blythe and Sacha stay on Low Meadow with the closed case and thread. Abel saw the case before leaving but cannot see the later work from there."
  "Abel walks to the actual public Primrose Road for his errand." :pattern "leave for primrose road with ?thing" :after #("look-case") :reveal #(#(abel.id other.id)))
 (Beat "open" "open" blythe.id
  "Blythe opens her own case and places the actual needle on the separate work tray. The eye of the needle is part of that needle; the thread stays on the table. Sacha may look but has not been offered the needle. The visitor remains outside the family home."
  "Blythe opens her own case and places the actual needle on the separate work tray." :pattern "open the needle case with ?thing" :after #("abel-leaves") :reveal #(#(needle tray)))
 (Beat "check-eye" "check-eye" sacha.id
  "Sacha points to the eye on Blythe’s actual needle and to the separate thread. The two have not been joined. Blythe says she can put the thread through herself, or lend the needle to Sacha for one supervised threading if she chooses. The case stays on the table."
  "Sacha points to the eye on Blythe’s actual needle and to the separate thread." :pattern "check the needle eye with ?thing" :after #("open"))
 (Beat "discuss" "discuss" blythe.id
  "Blythe compares the plans. She can lend Sacha the needle for one threading and have it returned to her before placing it on the visible rest. Or she can thread it herself and put the threaded needle into her closed case. The thread will be part of the actual needle arrangement, and Abel will need a report."
  "Blythe compares the plans." :pattern "discuss the threading with ?thing" :after #("check-eye"))
 (Beat "choose-help" "choose-help" blythe.id
  "Blythe explicitly agrees to lend Sacha her needle for one supervised threading, to be returned immediately afterward. Sacha accepts those limits. The needle remains on the tray until Blythe actually gives it to them; the thread is still separate."
  "Blythe explicitly agrees to lend Sacha her needle for one supervised threading, to be returned immediately afterward." :pattern "allow sacha one threading with ?thing" :after #("discuss") :group "choice")
 (Beat "lend" "lend" blythe.id
  "Blythe gives the actual needle to Sacha and they accept the short loan. The eye stays on the needle, and the thread remains on the table. Blythe owns both her needle and case; the visitor has not been offered either."
  "Blythe gives the actual needle to Sacha and they accept the short loan." :pattern "lend the needle to sacha with ?thing" :after #("choose-help") :reveal #(#(needle sacha.id)))
 (Beat "set-help" "set-help" sacha.id
  "Sacha places the actual borrowed needle on the work tray, with its eye visible. Blythe watches. The thread is still separate, and the one threading has not yet happened. The short loan remains in effect."
  "Sacha places the actual borrowed needle on the work tray, with its eye visible." :pattern "set the borrowed needle on the tray with ?thing" :after #("lend") :reveal #(#(needle tray)))
 (Beat "thread-help" "thread-help" sacha.id
  "Sacha puts the actual thread through the eye of Blythe’s needle while she watches. The thread is now at the eye, which remains on the needle on the tray. This is one threading, not a claim about any sewing being complete. Sacha still needs to return the needle."
  "Sacha puts the actual thread through the eye of Blythe’s needle while she watches." :pattern "thread the needle with ?thing" :after #("set-help") :reveal #(#(thread eye)))
 (Beat "return-help" "return-help" sacha.id
  "Sacha lifts the actual threaded needle from the tray and gives it to Blythe, who accepts it. The thread remains through the eye. The supervised needle loan has ended; Blythe holds her own needle before setting it down."
  "Sacha lifts the actual threaded needle from the tray and gives it to Blythe, who accepts it." :pattern "return the needle to blythe with ?thing" :after #("thread-help") :reveal #(#(needle blythe.id)))
 (Beat "rest-help" "rest-help" blythe.id
  "Blythe places the actual threaded needle on the separate visible rest at the public table. The eye and thread remain on the needle. Her empty case stays open on the table until she closes it. No sewing has happened."
  "Blythe places the actual threaded needle on the separate visible rest at the public table." :pattern "set the threaded needle on the rest with ?thing" :after #("return-help") :reveal #(#(needle rest)))
 (Beat "choose-own" "choose-own" blythe.id
  "Blythe chooses to thread her own needle herself and does not lend it to Sacha. Sacha agrees to watch. The needle is still on the tray and the thread is still separate until Blythe acts."
  "Blythe chooses to thread her own needle herself and does not lend it to Sacha." :pattern "choose to thread it herself with ?thing" :after #("discuss") :group "choice")
 (Beat "thread-own" "thread-own" blythe.id
  "Blythe puts the actual thread through the eye of her needle on the tray. The thread is now at the eye, which remains on that needle. Sacha watches without handling the needle. This prepares a needle; it does not claim that any sewing has been done."
  "Blythe puts the actual thread through the eye of her needle on the tray." :pattern "thread her own needle with ?thing" :after #("choose-own") :reveal #(#(thread eye)))
 (Beat "store-own" "store-own" blythe.id
  "Blythe places the actual threaded needle inside her wooden case and closes it. The eye and thread remain with the needle inside the case; the case stays on the public table. Sacha has not borrowed it. The visible rest remains empty."
  "Blythe places the actual threaded needle inside her wooden case and closes it." :pattern "put the threaded needle in the case with ?thing" :after #("thread-own") :reveal #(#(needle case.id)))
 (Beat "close-empty" "close-empty" blythe.id
  "Blythe closes her empty needle case on the public table. Her needle with its thread remains on the separate visible rest. Closing the case does not move the needle into it. Abel has not returned yet."
  "Blythe closed the empty case while the needle remained on the rest." :pattern "close the empty case with ?thing" :after #("rest-help"))
 (Beat "return-abel-help" "return-abel-help" blythe.id
  "Abel returns from Primrose Road to Low Meadow after his errand. Blythe and Sacha are by the table. Abel has not yet heard who threaded the needle; the threaded needle is on the visible rest."
  "Abel returns from Primrose Road to Low Meadow after his errand." :pattern "welcome abel after the help with ?thing" :after #("close-empty") :reveal #(#(abel.id road.id)))
 (Beat "report-help" "report-help" blythe.id
  "Blythe tells Abel that Sacha threaded her needle under a short loan, returned it, and she put it on the visible rest. Abel looks at the present arrangement and repeats her report. He does not claim to have watched the threading."
  "Blythe tells Abel that Sacha threaded her needle under a short loan, returned it, and she put it on the visible rest." :pattern "tell abel about the help with ?thing" :after #("return-abel-help"))
 (Beat "finish-help" "finish-help" abel.id
  "Blythe’s threaded needle remains on the visible rest at the public table. Her case remains closed beside it. Sacha returned the needle, and Abel knows the work from Blythe’s report and his later look."
  "Blythe’s threaded needle remains on the visible rest at the public table." :pattern "finish the helped threading with ?thing" :after #("report-help") :group "ending")
 (Beat "return-abel-own" "return-abel-own" blythe.id
  "Abel returns from Primrose Road to Low Meadow after his errand. Blythe and Sacha are by the table. Abel has not yet heard who threaded the needle; the closed case is on the table with the needle and thread inside."
  "Abel returns from Primrose Road to Low Meadow after his errand." :pattern "welcome abel after her work with ?thing" :after #("store-own") :reveal #(#(abel.id road.id)))
 (Beat "report-own" "report-own" blythe.id
  "Blythe tells Abel that she threaded her own needle and put it into her closed case. Abel sees the closed case but does not claim to see through it or to have watched the threading. Sacha confirms that the needle was not lent to them."
  "Blythe tells Abel that she threaded her own needle and put it into her closed case." :pattern "tell abel about her threading with ?thing" :after #("return-abel-own"))
 (Beat "finish-own" "finish-own" abel.id
  "Blythe’s threaded needle remains inside her closed case on the public table. The visible rest is empty. Abel knows who did the work from Blythe’s report, not from watching the threading."
  "Blythe’s threaded needle remains inside her closed case on the public table." :pattern "finish the own threading with ?thing" :after #("report-own") :group "ending")
 (Beat "ask-case" "ask-case" blythe.id
  "Blythe says her case is on the table."
  "Blythe says her case is on the table.." :pattern "ask ?thing where her case is" :after #("bring"))
 (Beat "ask-needle" "ask-needle" sacha.id
  "Sacha says the needle is on the tray."
  "Sacha says the needle is on the tray.." :pattern "ask ?thing where the needle is" :after #("open"))
 (Beat "ask-permission" "ask-permission" blythe.id
  "Blythe says Sacha may look but not yet use the needle."
  "Blythe says Sacha may look but not yet use the needle.." :pattern "ask ?thing what sacha may do" :after #("open"))
 (Beat "ask-abel-result" "ask-abel-result" abel.id
  "Abel saw the closed case."
  "Abel saw the closed case.." :pattern "ask ?thing what he knows" :after #("look-case"))
 ) :rooms [road.id other.id home.id] :closed [home.id] :cast {blythe.id road.id sacha.id road.id abel.id road.id} :props {case.id home.id table None tray None rest None needle None eye None thread None note None}
 :local {table (Entity "feature" "the needle work table" #("needle table" "table") "A public table for Blythe's needle work.") tray (Entity "feature" "the needle work tray" #("work tray" "tray") "A separate tray for the needle.") rest (Entity "feature" "the visible needle rest" #("needle rest" "rest") "A separate rest at the public table.") needle (Entity "feature" "the sewing needle" #("needle") "Blythe's separate needle.") eye (Entity "feature" "the needle eye" #("needle eye" "eye") "The eye on Blythe's needle.") thread (Entity "feature" "the sewing thread" #("thread") "A separate length of thread.") note (Entity "feature" "the needle work note" #("work note") "A separate blank note.")}
 :fixtures [case.id table tray rest needle eye thread note] :open-holders {table "on" tray "on" rest "on" needle "on" eye "on"} :aliases {blythe.id #("blythe") sacha.id #("sacha") abel.id #("abel") case.id #("needle case" "case")} :answers {"where is blythes case" case-answer "where is the needle" needle-answer "what may sacha do" permission-answer "what does abel know" abel-answer} :village v))
(defclass BlytheThread [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "lend") (not (in "choose-help" self.story))) "Blythe has not allowed Sacha to use her needle." ) (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-case") (.play-beat (super) (beat._replace :reply (case-answer self))) (= beat.id "ask-needle") (.play-beat (super) (beat._replace :reply (needle-answer self))) (= beat.id "ask-permission") (.play-beat (super) (beat._replace :reply (permission-answer self))) (= beat.id "ask-abel-result") (.play-beat (super) (beat._replace :reply (abel-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item case.id) (case-answer self) (= item needle) (needle-answer self) True (.description (super) item))))
(setv story-type BlytheThread entry-room road.id anchor-facts #("blythe-pope-needle-case" "blythe-pope" "primrose-31-low-meadow" "low-meadow" "primrose-road" "sacha-noel" "abel-nunn") walkthroughs {"finish-help" #("ask blythe about her needle case" "ask sacha about the thread" "ask abel about watching" "bring the needle case outside with blythe" "look over the closed case with abel" "leave for primrose road with abel" "open the needle case with blythe" "check the needle eye with sacha" "discuss the threading with blythe" "allow sacha one threading with blythe" "lend the needle to sacha with blythe" "set the borrowed needle on the tray with sacha" "thread the needle with sacha" "return the needle to blythe with sacha" "set the threaded needle on the rest with blythe" "close the empty case with blythe" "welcome abel after the help with blythe" "tell abel about the help with blythe" "finish the helped threading with abel") "finish-own" #("ask blythe about her needle case" "ask sacha about the thread" "ask abel about watching" "bring the needle case outside with blythe" "look over the closed case with abel" "leave for primrose road with abel" "open the needle case with blythe" "check the needle eye with sacha" "discuss the threading with blythe" "choose to thread it herself with blythe" "thread her own needle with blythe" "put the threaded needle in the case with blythe" "welcome abel after her work with blythe" "tell abel about her threading with blythe" "finish the own threading with abel")})
(setv optional-walkthroughs {"finish-own" #("ask blythe about her needle case" "ask sacha about the thread" "ask abel about watching" "bring the needle case outside with blythe" "ask blythe where her case is" "look over the closed case with abel" "ask abel what he knows" "leave for primrose road with abel" "open the needle case with blythe" "ask sacha where the needle is" "ask blythe what sacha may do" "check the needle eye with sacha" "discuss the threading with blythe" "choose to thread it herself with blythe" "thread her own needle with blythe" "put the threaded needle in the case with blythe" "welcome abel after her work with blythe" "tell abel about her threading with blythe" "finish the own threading with abel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"A hall booking reminder depends on what its owner agrees to show."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) slate (v.fact "dove-parish-hall-kit-booking-slate") hall (v.fact "dove-parish-hall") road (v.one hall.id "street") nell (v.fact "nell-reed") em (v.fact "em-daw") billy (v.fact "billy-dean"))
(assert (= (slate.one "owner") hall.id))
(assert (= (slate.one "kept-at") hall.id))
(assert (slate.allowed? "shift" nell.id))
(assert (not (slate.allowed? "take" em.id)))
(assert (hall.allowed? "manage" nell.id))
(assert (= (get hall.fields "access") "public"))
(setv entry-room road.id anchor-facts #("dove-parish-hall-kit-booking-slate" "dove-parish-hall" "dove-street" "nell-reed" "em-daw" "billy-dean"))
(setv table "slate-reminder-table" hook "slate-reminder-hook" cover "slate-reminder-cover" rest "slate-reminder-cover-rest" slip "slate-reminder-slip" hidden "slate-reminder-hidden" visible "slate-reminder-visible" message "slate-reminder-message" waiting "slate-reminder-wait" note "slate-reminder-note")
(defn view-answer [w] (cond (in "cover-slip" w.story) "Em's slip is covered; Billy remembers what he saw but cannot read it now." (in "show-slip" w.story) "Em's slip is visible at the public table for the agreed check." (in "prepare" w.story) "Em's slip is under its cover and has not been shown." True "Em has not set out her slip."))
(defn memory-answer [w] (cond (in "cover-slip" w.story) "Billy saw Em's slip while it was open. He remembers the words on her note, but the slip is covered now." (in "observe" w.story) "Billy saw Em's slip and can still read it while it is open." True "Billy has not yet reported seeing Em's slip."))
(defn plan-answer [w] (cond (in "write-summary" w.story) "Em chose a short public reminder; Nell wrote it on the slate while the private slip stayed covered." (in "return-slate" w.story) "Em chose no public reminder; Nell returned the blank slate to its hook and the slip stayed covered." (in "choose-summary" w.story) "Em chose a public reminder; Nell has not written on the slate yet." (in "choose-private" w.story) "Em chose no public reminder; the slate has not yet been returned." True "Em has not yet chosen what the public slate should show."))
(setv story-type (connected-story "A Reminder Em Can Choose" road.id
 "Em has a separate note for a reading at the public Dove Parish Hall. Nell manages the hall and its booking slate; Billy offers to check a reminder. Em wants to decide what, if anything, goes on the public slate after Billy has seen her note. The group can write a short agreed reminder or leave the slate blank and put it away."
 "Let Em show her note, hear Billy's observation, and carry out her choice for the slate."
 {"finish-summary" #("short-reminder" "Nell leaves a short agreed reminder on the hall slate.") "finish-private" #("private-note" "The hall slate is blank and back at its hook; Em keeps her note covered.")}
 #((Beat "ask" "ask-reminder" nell.id
 "On Dove Street, Em tells Nell she has a note for a reading at the public hall. She would like people to know a reading is planned, but has not decided whether her own note should be visible to everyone. Billy offers to check a short reminder with her. Nell manages the hall and its slate, and says Em can decide what she agrees to show."
 "Nell offered Em a choice about a hall reminder." :pattern "ask ?thing about the reading reminder")
 (Beat "prepare" "prepare-slate" nell.id
 "Nell brings Em and Billy into the public hall, moves the hall's actual booking slate from its hook to a public table, and leaves it blank for this practice. Em puts her own separate note under a cover nearby. Nell may shift the hall slate; the visitor may look but may not take it. Nothing about another booking is erased or changed."
 "The blank hall slate and Em's covered note are at the public table." :after #("ask") :pattern "prepare the hall slate with ?thing" :reveal #(#(nell.id hall.id) #(em.id hall.id) #(billy.id hall.id) #(hook hall.id) #(table hall.id) #(slate.id table) #(cover table) #(rest table) #(slip hidden) #(hidden cover) #(visible table) #(waiting table)))
 (Beat "ask-show" "ask-show" em.id
 "Em asks Billy to check her own note with her, just once at the table. ‘Please wait until I lift the cover,’ she says. Billy agrees not to guess the words or move the paper. Nell points out that agreeing to this check is not the same as agreeing to copy the note onto the public slate. Em keeps control of her separate paper."
 "Em agreed to one check of her note, not to public copying." :after #("prepare") :pattern "agree to show the note with ?thing")
 (Beat "show-slip" "show-slip" em.id
 "Em lifts the cover and puts it at the separate rest. Her note is visible: READING AT TWO. Billy and Nell can look at it now. The hall slate is still blank. Em says these are the words on her own note for this practice; she has not yet chosen any public wording."
 "Em showed the note for the agreed check." :after #("ask-show") :pattern "show the reading note with ?thing" :reveal #(#(cover rest) #(slip visible)))
 (Beat "observe" "observe-slip" billy.id
 "Billy reads ‘READING AT TWO’ on Em's note. He says he has seen those words, then asks whether Em wants them on the public slate. Em says she wants to cover the note again before thinking about that choice. Nell agrees that Billy can remember what he saw without claiming he can still read a covered note later."
 "Billy read the visible note and asked before any public copy." :after #("show-slip") :pattern "ask ?thing what he read")
 (Beat "cover-slip" "cover-slip" em.id
 "Em returns the cover over her own note. The words are no longer visible at the table. Billy says he remembers reading ‘READING AT TWO’ when Em showed him; he does not claim he can see through the cover. Nell's booking slate remains blank. Em is ready to decide whether a shorter public reminder would help."
 "Em covered the note; Billy remembers the earlier view." :after #("observe") :pattern "cover the reading note with ?thing" :reveal #(#(cover table) #(slip hidden)))
 (Beat "offer" "offer-reminder" nell.id
 "Nell offers two plans. With Em's agreement, Nell can write READING AT TWO on the hall slate as a short public reminder. Or Nell can return the blank slate to its hook while Em keeps the note covered. The note itself stays Em's separate paper in either plan. Billy says he will respect her choice instead of copying from memory."
 "Nell offered a short public reminder or a blank slate." :after #("cover-slip") :pattern "ask ?thing about the slate plans")
 (Beat "choose-summary" "choose-summary" em.id
 "Em chooses the public reminder. ‘People can see those three words, but my separate note stays covered,’ she says. Nell agrees to write only those words on the slate. The slate is still blank and the note is still covered while Nell gets ready; Em's decision has not yet written anything."
 "Em agreed to a short reminder; the slate remains blank for now." :after #("offer") :group "plan" :pattern "choose the public reminder with ?thing")
 (Beat "write-summary" "write-summary" nell.id
 "Nell writes READING AT TWO on the actual hall slate and leaves it on the public table. Em checks the words match what she agreed to show. Billy can read the slate, while Em's separate note stays under its cover. Nell does not add a personal detail or change any other booking."
 "The agreed reminder is written on the public hall slate." :after #("choose-summary") :pattern "write the public reminder with ?thing" :reveal #(#(message slate.id)))
 (Beat "finish-summary" "finish-summary" billy.id
 "Billy reads the short reminder on the hall slate. He remembers Em's earlier note, but cannot read that covered paper now. Em says the public words are the ones she agreed to show. Nell remains responsible for the hall slate, which stays on the table for the reminder."
 "The agreed reminder is visible while Em's note remains covered." :after #("write-summary") :pattern "finish the public reminder with ?thing")
 (Beat "choose-private" "choose-private" em.id
 "Em chooses not to put a reminder on the slate today. ‘Billy has checked my note, and I can tell someone myself if I want to,’ she says. Nell agrees to return the blank slate to its hook. It is still on the table for now; the choice has not moved it or uncovered Em's note."
 "Em chose no public reminder; the blank slate has not yet moved." :after #("offer") :group "plan" :pattern "choose the private note with ?thing")
 (Beat "return-slate" "return-slate" nell.id
 "Nell carries the blank hall slate from the table back to its hook in the public hall. Em keeps her covered note at the waiting place. Billy says he remembers the words Em showed him, but will not write them publicly without her agreement. No one has changed another booking."
 "The blank slate is on its hook and Em's note remains covered." :after #("choose-private") :pattern "return the blank slate with ?thing" :reveal #(#(slate.id hook) #(cover waiting) #(hidden cover)))
 (Beat "finish-private" "finish-private" billy.id
 "Billy sees the blank hall slate at its hook and the covered note at the waiting place. He remembers the earlier view and accepts Em's decision not to put a public reminder up today. Nell remains responsible for the slate, and Em decides whether to tell anyone else herself."
 "The blank slate is back at its hook and Em's note stays covered." :after #("return-slate") :pattern "finish the private note with ?thing")
 (Beat "detail-hall" "detail-hall" nell.id
 "Nell manages the public Dove Parish Hall and the booking slate belongs to the hall. Nell may shift the slate from its hook for a supervised check, but visitors cannot take it away. The hall is open to the public, which means people can see a reminder left on the table. It does not make Em's separate note public paper."
 "Nell described the public hall and its slate." :after #("prepare") :pattern "ask ?thing about the hall slate")
 (Beat "detail-memory" "detail-memory" billy.id
 "Billy says he read ‘READING AT TWO’ while Em had shown her note. After she put the cover back, he could remember those words but could not see through the cover. He agreed not to copy them onto the slate unless Em chose that plan. His memory is evidence of the earlier view, not permission to publish her paper."
 "Billy distinguished memory from the covered view." :after #("cover-slip") :pattern "ask ?thing what he remembers")
 (Beat "detail-cover" "detail-cover" em.id
 "Em says the cover gives her a way to show her note for the agreed check and then hide it again. Billy was invited to read it once; the invitation did not give him the paper. Em can agree to a short reminder or keep it off the slate. In either case the actual note stays separate from the hall's equipment."
 "Em described her control of the note." :after #("cover-slip") :pattern "ask ?thing about the note cover")
 (Beat "detail-choice" "detail-choice" em.id
 "Em compares the plans. A public reminder lets anyone at the table read the three agreed words on Nell's slate. Keeping the slate blank means she can speak to someone herself without posting those words here. Billy saw the note during the agreed check, but she still decides whether it is repeated publicly. Neither plan gives the note to someone else."
 "Em compared the public and private plans." :after #("offer") :pattern "ask ?thing about choosing the reminder")
 (Beat "detail-words" "detail-words" nell.id
 "Nell says a public reminder needs words its owner has agreed to show. READING AT TWO is the short wording Em considered; it does not require putting her separate note on the slate. Nell can also leave the slate blank. They will not treat an offer to write as a completed mark before Em chooses and Nell acts."
 "Nell described the proposed words." :after #("offer") :pattern "ask ?thing about the reminder words")
 (Beat "detail-blank" "detail-blank" nell.id
 "Nell says the hall slate started blank for this separate practice. They are not wiping an existing booking or changing another group's arrangement. If Em chooses a reminder, Nell writes the agreed words; if she chooses no reminder, Nell can return the blank slate to its hook. Looking at the slate does not give a visitor permission to carry it away."
 "Nell described the blank slate." :after #("prepare") :pattern "ask ?thing about the blank slate")
 (Beat "detail-check" "detail-check" billy.id
 "Billy says Em asked him to read her note once at the table and he agreed not to move or copy it. He saw the three words while the cover was off. That check helps him compare a proposed reminder, but it does not decide what she wants posted. When the cover is back, he can describe the earlier view without claiming a new one."
 "Billy described the agreed check." :after #("cover-slip") :pattern "ask ?thing about checking the note")
 (Beat "detail-paper" "detail-paper" em.id
 "Em says the note is her own separate paper, not the hall booking slate. She can put it beneath its cover and decide when to show it. The hall slate belongs to the hall and Nell handles it. The objects can be side by side on one public table while still having different owners and different rules about who can move them."
 "Em described the separate paper." :after #("prepare") :pattern "ask ?thing about the separate paper")
 (Beat "detail-table" "detail-table" nell.id
 "Nell points to the public table and the hall hook. The table is where the group can compare a public reminder with Em's permission; the hook is where the hall slate can wait blank. Em's note has its own cover and waiting place. Nell will carry out the chosen plan rather than treating a spoken decision as a physical move."
 "Nell described the table and hook." :after #("offer") :pattern "ask ?thing about the hall table")
 (Beat "detail-respect" "detail-respect" billy.id
 "Billy says remembering a note is not the same as having it or having permission to show it. He can answer Em about what he read during their agreed check, then follow her decision about the public slate. If a short reminder is written, it is there because Em agreed and Nell wrote it, not because Billy repeated it first."
 "Billy described the limit of his permission." :after #("cover-slip") :pattern "ask ?thing about the permission")
 ) :rooms [road.id hall.id] :cast {nell.id road.id em.id road.id billy.id road.id}
 :props {slate.id hall.id table None hook None cover None rest None slip None hidden None visible None message None waiting None note None}
 :local {table (Entity "feature" "the public reminder table" #("reminder table" "table") "A public table inside Dove Parish Hall.") hook (Entity "feature" "the hall slate hook" #("slate hook" "hook") "The hall hook for its booking slate.") cover (Entity "feature" "the note cover" #("note cover" "cover") "A cover for Em's separate note.") rest (Entity "feature" "the cover rest" #("cover rest") "A separate rest for the cover.") slip (Entity "feature" "Em's reading note" #("reading note" "note") "READING AT TWO.") hidden (Entity "feature" "the covered note place" #("covered place") "The covered place for Em's note.") visible (Entity "feature" "the note checking place" #("checking place") "A place for Em's note during the agreed check.") message (Entity "feature" "the slate reminder" #("slate reminder" "reminder") "READING AT TWO.") waiting (Entity "feature" "the note waiting place" #("waiting place") "A place for Em's covered note.") note (Entity "feature" "the plan note" #("plan note") "A separate plan note.")}
 :fixtures [slate.id table hook cover rest slip hidden visible message waiting note] :open-holders {table "on" hook "on" rest "on" visible "on" waiting "on" slate.id "on"} :aliases {slate.id #("hall slate" "booking slate") nell.id #("nell") em.id #("em") billy.id #("billy")}
 :answers {"what can billy see" view-answer "what does billy remember" memory-answer "what did em choose" plan-answer "where is the hall slate" (fn [w] (at-item w slate.id))} :village v))
(defclass SlateReminder [story-type]
 (defn here? [self id] (if (and (= id slip) (= (.get self.positions slip) hidden)) False (.here? (super) id)))
 (defn description [self id] (cond (and (= id slate.id) (in "write-summary" self.story)) "The hall slate reads READING AT TWO." (and (= id slate.id) (in "prepare" self.story)) "The hall slate is blank." True (.description (super) id))))
(setv story-type SlateReminder)
(setv common #("ask nell about the reading reminder" "prepare the hall slate with nell" "go to dove parish hall" "agree to show the note with em" "show the reading note with em" "ask billy what he read" "cover the reading note with em" "ask nell about the slate plans"))
(setv walkthroughs {"finish-summary" (+ common #("choose the public reminder with em" "write the public reminder with nell" "finish the public reminder with billy")) "finish-private" (+ common #("choose the private note with em" "return the blank slate with nell" "finish the private note with billy"))})
(setv optional-walkthroughs {"finish-summary" (+ common #("ask nell about the hall slate" "ask billy what he remembers" "ask em about the note cover" "ask em about choosing the reminder" "ask nell about the reminder words" "ask nell about the blank slate" "ask billy about checking the note" "ask em about the separate paper" "ask nell about the hall table" "ask billy about the permission" "choose the public reminder with em" "write the public reminder with nell" "finish the public reminder with billy"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

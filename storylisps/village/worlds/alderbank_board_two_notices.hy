"Two Notices, One Covered End"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) board (v.fact "alderbank-notice-board") hall (v.one board.id "building") road (v.one board.id "street") ida (v.fact "ida-vale") jules (v.fact "jules-penn") nora (v.fact "nora-vale") event (v.fact "alderbank-event-card") clip (v.fact "alderbank-notice-board-clip") open-end "board-open-end" covered "board-covered-end" dry "board-dry-tray" jules-page "board-jules-notice" nora-page "board-nora-notice" holder "board-paper-band" test-sheet "board-test-sheet" note "board-choice-note" offer "jules-porch-holding-offer")
(assert (= "public" (get board.fields "access")))
(assert (hall.allowed? "post-notice" ida.id))
(assert (= board.id (get (v.initial-placement event.id) 0)))
(assert (= board.id (get (v.initial-placement clip.id) 0)))
(assert (not (clip.allowed? "shift" ida.id)))
(defn outcome-answer [w] (cond (in "finish-jules" w.story) "Jules's notice is at the covered end; Nora's is held at the open end by the separate band." (in "finish-nora" w.story) "Nora's notice is at the covered end; Jules's is held at the open end by the separate band." True "Ida has not chosen which notice goes at the covered end."))
(defn test-answer [w] (if (in "test-open" w.story) "The separate band held the test sheet at the open end during this brief breeze check; it is not a promise about all weather." "The group has not yet tested the separate band at the open end."))
(defn offer-answer [w] (if (in "give-offer" w.story) "Jules signed a separate offer: Nora may hold one small practice drawing for him at Boat Porch if its owner agrees. It gives no right to change or show it and does not claim later delivery." "Jules has not yet given the visitor the separate porch offer."))
(setv story-type (connected-story "Two Notices, One Covered End" road.id
 "At the public Alderbank Notice Board, Jules and Nora each have a separate notice to post. The board has an open end and a covered end; today a breeze reaches the open end. Ida can post both, but only one can have the more sheltered place. A separate band may keep the other in place for this brief check."
 "Ask the notice owners, test the open end, and let them agree an arrangement."
 {"finish-jules" #("finish-jules" "Jules's notice goes under cover and Nora's is secured at the open end.") "finish-nora" #("finish-nora" "Nora's notice goes under cover and Jules's is secured at the open end.")}
 #((Beat "ask-ida" "ask-ida" ida.id
  "Ida looks after the notices on the public board outside Alderbank Hall. ‘There is room for two separate notices, but the ends are not the same today,’ she says. ‘One end is covered and the other catches the breeze. I can post notices here; the hall's event card and spare clip have their own places and we will not take them.’"
  "Ida offered to arrange two separate notices on the public board." :pattern "ask ?thing about the board")
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules has a small notice asking people to bring practice drawings to the Boat Porch to discuss with him when he is there. He does not promise that a drawing left without its owner will reach him. He would like the page to remain readable, but says Nora's page matters too. He agrees to hear her needs before choosing an end."
  "Jules described his practice-drawing notice and its limited invitation." :pattern "ask ?thing about the drawing notice" :after #("ask-ida"))
 (Beat "ask-nora" "ask-nora" nora.id
  "Nora shows her own small notice inviting people to ask her about a short shared walk. It does not name a fixed day or promise she will be present at every hour. She wants the paper to stay on the board long enough to be read. She can accept either end if Ida checks how the open end holds a page."
  "Nora described her walk notice and asked for an open-end check." :pattern "ask ?thing about the walk notice" :after #("ask-jules"))
 (Beat "visit-board" "visit-board" ida.id
  "Ida leads everyone to the public board. She points out its covered end and its open end, then places both new notices face up on a separate dry tray. Her own soft paper band and a test sheet are beside them. The hall's event card and spare clip remain at the board; she does not offer the clip or open the locked space."
  "Ida prepared two notices and a separate band at the public board." :pattern "visit the board with ?thing" :after #("ask-nora") :reveal #(#(ida.id board.id) #(jules.id board.id) #(nora.id board.id) #(open-end board.id) #(covered board.id) #(dry board.id) #(jules-page dry) #(nora-page dry) #(holder dry) #(test-sheet dry) #(note dry) #(event.id board.id) #(clip.id board.id)))
 (Beat "check-ends" "check-ends" nora.id
  "Nora stands at the open end and feels the current light breeze; at the covered end it is still for this check. The group can place one of the two pages under the cover. Ida says that does not by itself show what happens to a page at the open end, so she will try a separate test sheet before anyone commits an owner's notice."
  "Nora checked the different conditions at the two board ends." :pattern "check the board ends with ?thing" :after #("visit-board"))
 (Beat "check-band" "check-band" ida.id
  "Ida shows the soft band she brought for the exercise. It fits around the open display rail and can be opened without tearing paper. She will test it with a separate sheet first; it is not the hall's spare clip. Jules says a brief test can support today's choice without promising the paper through a hard wind."
  "Ida showed a separate removable band for the open display rail." :pattern "check the paper band with ?thing" :after #("check-ends"))
 (Beat "prepare-test" "prepare-test" ida.id
  "Ida places the separate test sheet at the open end and fits her band around it and the rail. Both are visible at the open end; the two owners' notices remain on the dry tray. Jules is ready to watch the test before either page is posted."
  "Ida placed the test sheet and band at the open end." :pattern "place the test sheet with ?thing" :after #("check-band") :reveal #(#(test-sheet open-end) #(holder test-sheet)))
 (Beat "test-open" "test-open" jules.id
  "Jules watches during the present light breeze: the sheet stays in place for this short check. Ida removes the test sheet and band without tearing the paper, then returns the band to the dry tray. Neither owner's notice has moved yet."
  "The test sheet stayed under the band during the present brief breeze." :pattern "test the open end with ?thing" :after #("prepare-test") :reveal #(#(test-sheet dry) #(holder dry)))
 (Beat "check-words" "check-words" nora.id
  "Nora reads her own notice and Jules reads his. Their words describe different offers and neither gives a fixed appointment. Ida says she will not change either person's wording to make it fit. Jules confirms his notice is an invitation to speak to him when he is at the porch, not permission to leave any drawing unattended."
  "The owners checked their separate notice words before posting." :pattern "check the notice words with ?thing" :after #("test-open"))
 (Beat "compare" "compare" ida.id
  "Ida compares the arrangements. Jules's notice may go at the covered end while Nora's goes at the tested open end under the band, or the two owners may exchange those places. Both pages stay readable from the public side. She asks the owners to agree which page receives the covered place today."
  "Ida compared the two possible notice positions after the band test." :pattern "compare the board places with ?thing" :after #("check-words"))
 (Beat "choose-jules" "choose-jules" nora.id
  "Nora offers Jules the covered end today. Jules accepts and agrees her notice may go at the open end under Ida's tested band. Both owners can read the words before Ida fixes the pages. They are choosing today's arrangement, not giving up control of the notices or changing their offers."
  "Nora and Jules agreed that Jules's page gets the covered end." :pattern "choose cover for jules with ?thing" :after #("compare") :group "choice")
 (Beat "post-jules" "post-jules" ida.id
  "With both owners' agreement, Ida places Jules's notice at the covered end. She places Nora's notice at the open end and fits the separate band around it and the rail. Both pages face the public side. Ida keeps the hall event card and spare clip at their own board places."
  "Ida posted Jules under cover and secured Nora at the open end." :pattern "post jules under cover with ?thing" :after #("choose-jules") :reveal #(#(jules-page covered) #(nora-page open-end) #(holder nora-page)))
 (Beat "finish-jules" "finish-jules" jules.id
  "Jules and Nora each read their own posted notice. Jules's is at the covered end, Nora's at the open end under the tested band. Ida writes the arrangement on the separate note and leaves it on the dry tray. The brief test says what happened in this breeze; the group will check again if the weather changes."
  "The two agreed notices were posted with Jules at the covered end." :pattern "finish jules covered with ?thing" :after #("post-jules") :group "ending")
 (Beat "choose-nora" "choose-nora" jules.id
  "Jules offers Nora the covered end today. Nora accepts and agrees his notice may go at the open end under Ida's tested band. Both owners can read the words before Ida fixes the pages. They are choosing today's arrangement, not giving up control of the notices or changing their offers."
  "Jules and Nora agreed that Nora's page gets the covered end." :pattern "choose cover for nora with ?thing" :after #("compare") :group "choice")
 (Beat "post-nora" "post-nora" ida.id
  "With both owners' agreement, Ida places Nora's notice at the covered end. She places Jules's notice at the open end and fits the separate band around it and the rail. Both pages face the public side. Ida keeps the hall event card and spare clip at their own board places."
  "Ida posted Nora under cover and secured Jules at the open end." :pattern "post nora under cover with ?thing" :after #("choose-nora") :reveal #(#(nora-page covered) #(jules-page open-end) #(holder jules-page)))
 (Beat "finish-nora" "finish-nora" nora.id
  "Nora and Jules each read their own posted notice. Nora's is at the covered end, Jules's at the open end under the tested band. Ida writes the arrangement on the separate note and leaves it on the dry tray. The brief test says what happened in this breeze; the group will check again if the weather changes."
  "The two agreed notices were posted with Nora at the covered end." :pattern "finish nora covered with ?thing" :after #("post-nora") :group "ending")
 (Beat "give-offer" "give-offer" jules.id
  "Jules writes and signs a separate offer for the visitor to carry to Boat Porch on Wren Lane. ‘Nora may hold one small practice drawing for me there if the owner of the drawing agrees,’ he writes. ‘I am the person it is meant for later. This does not let Nora change or show it, and it does not say I have received it.’ Nora says she is willing to hold one on those terms. Jules gives you the signed offer; the board notice stays here."
  "Jules signed and gave a limited offer for Nora to hold one drawing for him at Boat Porch." :pattern "ask ?thing for the porch offer" :after #("check-words") :reveal #(#(offer "pack")))
 (Beat "ask-clip" "ask-clip" ida.id
  "Ida points to the hall's spare board clip. Its record gives no permission to shift or lend it for this new arrangement, so it stays at the board. Ida's separate band is available for the open-end test; using that band does not change the event card or the locked space."
  "Ida left the hall's restricted spare clip at the board." :pattern "ask ?thing about the clip" :after #("visit-board"))
 (Beat "ask-cover" "ask-cover" nora.id
  "Nora points to the covered end, where the air is still for the present check. The cover is part of the public board; it can hold one of their notices without forcing either owner to give it up. She will read her own page again after Ida posts it."
  "Nora described the covered end and retained control of her words." :pattern "ask ?thing about the cover" :after #("check-ends"))
 (Beat "ask-breeze" "ask-breeze" jules.id
  "Jules says the test sheet stayed in place during the breeze they actually observed. It does not prove the band will hold in all later weather. Ida can check the board again if conditions change, and the owners can take down or revise their own separate notices by agreement."
  "Jules limited the band result to the observed breeze." :pattern "ask ?thing about the breeze" :after #("test-open"))
 (Beat "ask-porch" "ask-porch" jules.id
  "Jules says the public Boat Porch is also on Wren Lane. He can talk about a practice drawing there when he is present, but the notice itself does not transfer anyone's drawing. Nora can decide whether she is willing to hold a drawing, and the owner of the drawing must agree before giving it to her."
  "Jules distinguished the porch invitation from an actual drawing handoff." :pattern "ask ?thing about the porch" :after #("check-words"))
 (Beat "ask-note" "ask-note" ida.id
  "Ida says her separate note can name which page went under cover and which is held at the open end. It will not replace the notices or claim that a later weather check has happened. The owners will each read their page after posting."
  "Ida will record the chosen arrangement without inventing a later test." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id hall.id board.id] :closed [hall.id] :cast {ida.id road.id jules.id road.id nora.id road.id}
 :props {event.id board.id clip.id board.id open-end None covered None dry None jules-page None nora-page None holder None test-sheet None note None offer None}
 :local {open-end (Entity "feature" "the open board end" #("open end") "The public board end exposed to the present breeze.") covered (Entity "feature" "the covered board end" #("covered end") "The more sheltered end of the public board.") dry (Entity "feature" "Ida's dry tray" #("dry tray" "tray") "A separate tray for the notices and band.") jules-page (Entity "feature" "Jules's drawing notice" #("drawing notice") "Jules invites people to speak with him about practice drawings at Boat Porch when he is there.") nora-page (Entity "feature" "Nora's walk notice" #("walk notice") "Nora invites people to ask her about a short shared walk.") holder (Entity "feature" "Ida's paper band" #("paper band" "band") "A separate soft band for the open display rail.") test-sheet (Entity "feature" "the separate test sheet" #("test sheet") "A sheet Ida can use to test the band without moving either notice.") note (Entity "feature" "Ida's arrangement note" #("note") "A note for the agreed board arrangement.") offer (Entity "item" "Jules's signed porch offer" #("porch offer" "signed offer") "Jules agrees Nora may hold one small practice drawing for him at Boat Porch if its owner agrees; it gives no permission to change or show it and does not establish delivery.")}
 :fixtures [event.id clip.id open-end covered dry jules-page nora-page holder test-sheet note] :open-holders {open-end "on" covered "on" dry "on" jules-page "on" nora-page "on" test-sheet "on"} :aliases {ida.id #("ida") jules.id #("jules") nora.id #("nora")}
 :answers {"where are the notices" outcome-answer "what did the band test show" test-answer "what did jules offer" offer-answer} :village v))
(defclass BoardNotices [story-type]
 (defn description [self item]
  (if (= item note)
   (cond (in "finish-jules" self.story) "Ida's note says Jules's notice is covered and Nora's is at the open end under the band."
         (in "finish-nora" self.story) "Ida's note says Nora's notice is covered and Jules's is at the open end under the band."
         True "Ida's note is ready for the agreed board arrangement.")
   (.description (super) item))))
(setv story-type BoardNotices entry-room road.id anchor-facts #("alderbank-notice-board" "alderbank-notice-board-clip" "alderbank-event-card" "alderbank-hall" "wren-lane" "ida-vale" "jules-penn" "nora-vale")
 walkthroughs {"finish-jules" #("ask ida about the board" "ask jules about the drawing notice" "ask nora about the walk notice" "visit the board with ida" "go to alderbank notice board" "check the board ends with nora" "check the paper band with ida" "place the test sheet with ida" "test the open end with jules" "check the notice words with nora" "compare the board places with ida" "choose cover for jules with nora" "post jules under cover with ida" "finish jules covered with jules")
 "finish-nora" #("ask ida about the board" "ask jules about the drawing notice" "ask nora about the walk notice" "visit the board with ida" "go to alderbank notice board" "check the board ends with nora" "check the paper band with ida" "place the test sheet with ida" "test the open end with jules" "check the notice words with nora" "compare the board places with ida" "choose cover for nora with jules" "post nora under cover with ida" "finish nora covered with nora")})
(setv optional-walkthroughs {"finish-jules" #("ask ida about the board" "ask jules about the drawing notice" "ask nora about the walk notice" "visit the board with ida" "go to alderbank notice board" "ask ida about the clip" "check the board ends with nora" "ask nora about the cover" "check the paper band with ida" "place the test sheet with ida" "test the open end with jules" "ask jules about the breeze" "check the notice words with nora" "ask jules about the porch" "ask jules for the porch offer" "compare the board places with ida" "ask ida about the note" "choose cover for jules with nora" "post jules under cover with ida" "finish jules covered with jules")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"Ren decides whether Selma may witness a covered mark before Ula cleans."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) bench (v.fact "copper-notice-room-long-bench") room (v.one bench.id "building") road (v.one room.id "street") brush (v.fact "copper-notice-room-long-bench-bench-brush") ula (v.one room.id "stewards") ren (v.fact "ren-tan") selma (v.fact "selma-kaur") place "brush-witness-mark-place" other "brush-witness-other-place" hook "brush-witness-hook" rest "brush-witness-rest" tray "brush-witness-tray" side "brush-witness-cover-side" cover "brush-witness-cover" chalk "brush-witness-chalk" mark "brush-witness-mark" dust "brush-witness-dust" note-a "brush-witness-seen-note" note-b "brush-witness-wait-note")
(assert (= "public" (get room.fields "access")))
(assert (= "public" (get bench.fields "access")))
(assert (room.allowed? "manage" ula.id))
(assert (= room.id (brush.one "owner")))
(assert (= bench.id (brush.one "kept-at")))
(assert (= #(bench.id "shelf") (v.initial-placement brush.id)))
(assert (brush.allowed? "shift" ula.id))
(assert (brush.allowed? "lend" ula.id))
(assert (not (brush.allowed? "take" ren.id)))
(assert (not (brush.allowed? "take" selma.id)))
(assert (in ren.id (ula.targets "neighbor")))
(assert (in selma.id (ula.targets "neighbor")))
(defn mark-answer [w]
 (cond (= (.get w.positions mark) tray) "Ren's mark was brushed away; its loose chalk remains in the collection tray." (and (= (.get w.positions mark) place) (= (.get w.positions cover) place)) "Ren's temporary chalk mark remains covered at the bench; its shape is not visible." (= (.get w.positions mark) place) "Ren's temporary chalk mark is visible at the bench." True "Ren has not yet made the temporary mark."))
(defn witness-answer [w]
 (cond (in "see-mark" w.story) "Ren allowed Selma to look; she saw two short lines meet at a corner and said so while the mark was still there." (in "choose-wait" w.story) "Ren chose to keep the mark covered for a later witness. Selma has not seen its shape." (in "show-mark" w.story) "Ren uncovered the mark and Selma is looking; she has not yet described it." (in "choose-share" w.story) "Ren agreed to show Selma, but she has not yet seen the covered mark." True "Selma has not seen Ren's covered mark or been asked to describe its shape."))
(defn brush-answer [w]
 (cond (= (.get w.positions brush.id) rest) "Ula's room brush is paused at the separate work rest." (= (.get w.positions brush.id) hook) "The Notice Room's brush is at its bench hook." (= (.get w.positions brush.id) bench.id) "The Notice Room's brush is at the Long Bench." True "The brush is not yet set out for the visit."))
(defn plan-answer [w]
 (cond (in "finish-seen" w.story) "Selma saw the mark before Ula brushed it away with Ren's permission; the witness note and chalk remain at the bench." (in "finish-wait" w.story) "Ren kept the mark covered for a later witness; Ula cleaned the separate open place and returned the brush." (in "return-seen" w.story) "Selma saw the mark, Ula brushed it away and returned the brush; the final note remains." (in "return-wait" w.story) "The mark remains covered, the other place was cleaned, and the brush is back; the final note remains." (in "brush-mark" w.story) "Ula brushed away the shown mark; its chalk is in the tray and the brush still needs to be returned." (in "brush-other" w.story) "Ula cleaned the separate open place; Ren's mark remains covered." (in "see-mark" w.story) "Selma saw and described the mark. Ula has not yet brushed it away." (in "show-mark" w.story) "Ren uncovered the mark; Selma has not yet described it." (in "choose-share" w.story) "Ren agreed to show Selma; the cover has not yet been lifted." (in "choose-wait" w.story) "Ren chose to keep the mark covered; the separate cleaning has not yet happened." True "Ren has not chosen whether Selma may see the mark."))
(setv base (connected-story "Before the Brush Moves" road.id
 "Ren has permission to make a temporary chalk mark at the public Long Bench. He covers it while deciding whether Selma may witness it. Ula pauses the Notice Room's own bench brush at his request. Ren can show Selma and then authorize the mark to be cleared, or keep it covered while Ula cleans a separate place."
 "Keep the brush still while Ren decides, then carry out his chosen witness and cleaning plan."
 {"finish-seen" #("finish-seen" "Selma sees Ren's mark before Ula clears it with permission.") "finish-wait" #("finish-wait" "Ren keeps the mark covered while Ula cleans a separate place.")}
 #(
 (Beat "ask-ula" "ask-ula" ula.id
 "Ula manages the public Copper Notice Room on Bell Green. She plans to use the room's bench brush to clear a little loose dust at the Long Bench. Her neighbor Ren asks whether he can make one temporary chalk mark there before she begins. ‘Yes, if we agree what happens before I brush it away,’ Ula says. She leaves the brush at its normal place for now."
 "Ula permits one temporary mark and asks to agree before brushing it away." :pattern "ask ?thing about the bench brush")
 (Beat "ask-ren" "ask-ren" ren.id
 "Ren says he wants to make a small chalk mark and decide afterward whether Selma may see it. ‘I don't want a witness assumed just because the bench is public,’ he says. Ula agrees that he can cover his mark while he decides. The room is public, so they will not claim a cover makes a conversation private."
 "Ren wants to choose whether to show his temporary mark." :after #("ask-ula") :pattern "ask ?thing about the mark")
 (Beat "ask-selma" "ask-selma" selma.id
 "Selma, another neighbor of Ula's, says she can wait nearby. ‘If Ren wants me to look, I can tell him what I actually see,’ she says. ‘If not, I won't guess the mark from the outside of a cover.’ Ren thanks her. He has not yet drawn the mark or asked her to witness it."
 "Selma offers to witness only if Ren asks." :after #("ask-ren") :pattern "ask ?thing about witnessing")
 (Beat "ask-owner" "ask-owner" ula.id
 "Ula says the small gray wooden brush belongs to the Notice Room and is kept at the Long Bench. She may shift or lend it, but has not offered it to Ren, Selma or the visitor to take. She will handle it for the room work and put it back afterward. The brush is not a sign that Ren has given permission to clear his mark."
 "Ula will handle and return the room's original brush." :after #("ask-selma") :pattern "ask ?thing who owns the brush")
 (Beat "visit" "visit" ula.id
 "Ula leads Ren and Selma through the public room to the Long Bench. She shows a clear mark place, a separate open place with loose dry dust, a collection tray and a work rest. The actual room brush stays at its bench hook. Ren sets his chalk and a plain cover nearby. Selma stays back while he prepares; there is no mark yet."
 "The group reaches the bench with the original brush still at its hook." :after #("ask-owner") :pattern "visit the long bench with ?thing" :reveal #(#(ula.id bench.id) #(ren.id bench.id) #(selma.id bench.id) #(place bench.id) #(other bench.id) #(hook bench.id) #(rest bench.id) #(tray bench.id) #(side bench.id) #(brush.id hook) #(cover side) #(chalk bench.id) #(dust other)))
 (Beat "check-places" "check-places" selma.id
 "Selma points to the clean place Ren may use and the separate open place where Ula saw loose dry dust. The two are apart on the same bench. Ula says she can later brush the open place without touching a mark at Ren's place. Ren checks that his cover can lie over his mark place without covering the work rest or the collection tray."
 "The temporary mark place and dusty open place are separate." :after #("visit") :pattern "check the two bench places with ?thing")
 (Beat "agree-turn" "agree-turn" ren.id
 "Ren asks Selma and the visitor to look toward the door while he makes and covers his mark. Ula agrees to keep the brush on its hook during that moment. Selma says she will wait for Ren's invitation before looking underneath. He thanks them and keeps his chalk in hand; the mark has not yet been made."
 "The group agrees to look away while Ren makes and covers the mark." :after #("check-places") :pattern "agree to look away with ?thing")
 (Beat "make-mark" "make-mark" ren.id
 "While the others look away, Ren makes one temporary chalk mark at his agreed bench place and lays the plain cover over it. He puts his chalk beside the bench. ‘You can turn back now,’ he says. Selma looks at the outside of the cover, not the covered mark. The brush is still at its hook; none of the others has seen the shape of the mark."
 "Ren made and covered a mark while the others looked away." :after #("agree-turn") :pattern "make the covered mark with ?thing" :reveal #(#(mark place) #(cover place)))
 (Beat "request-pause" "request-pause" ren.id
 "Ren asks Ula to wait before sweeping the covered place. ‘I might ask Selma to witness it, but I haven't decided,’ he says. Ula agrees and puts the original brush on the separate work rest rather than brushing under his cover. The mark stays covered, and the loose dust at the other place has not moved."
 "Ula agreed to pause the brush while Ren decides." :after #("make-mark") :pattern "ask for the brush to wait with ?thing" :reveal #(#(brush.id rest)))
 (Beat "check-pause" "check-pause" selma.id
 "Selma points to the brush resting away from Ren's covered mark. She can see the cover, not the chalk underneath. Ula confirms she has not swept either the mark place or the separate open place during this pause. Ren says having the brush still gives him time to choose without someone making the choice for him."
 "The brush is paused and the mark remains covered." :after #("request-pause") :pattern "check the paused brush with ?thing")
 (Beat "ask-boundary" "ask-boundary" ren.id
 "Ren says showing Selma the mark and clearing it are separate decisions. If he asks her to look, he can then tell Ula whether to brush the chalk away. If he wants another witness later, the cover can stay and Ula can clean only the separate open place. Selma agrees that she will not describe a shape she has not seen."
 "Ren separates permission to look from permission to clear." :after #("check-pause") :pattern "ask ?thing about the two choices")
 (Beat "check-tool" "check-tool" ula.id
 "Ula points to the actual Notice Room brush on its rest and the empty collection tray. She can brush loose chalk from the mark place only after Ren permits that specific action, or brush the separate dusty place without lifting his cover. The brush will go back to its hook afterward. Nothing has yet been moved into the tray."
 "Ula identifies the two possible jobs and the empty collection tray." :after #("ask-boundary") :pattern "check the brush and tray with ?thing")
 (Beat "discuss" "discuss" ren.id
 "Ren considers the two plans. He can invite Selma to see the mark, hear her describe it while it is still present, and then permit Ula to brush it away. Or he can keep it covered for another witness and ask Ula to clean only the separate dusty place. Ula says the brush can wait for his answer. Selma says either answer is his to give."
 "Ren can invite a witness now or keep the mark covered for later." :after #("check-tool") :pattern "discuss the witness choice with ?thing")
 (Beat "choose-share" "choose-share" ren.id
 "Ren asks Selma to look at his mark and tell him what she sees. She agrees. He says he will decide about clearing it after she has seen it; Ula does not pick up the brush. The cover still lies over the mark, so Selma has not yet seen its shape."
 "Ren invited Selma to look, but the mark remains covered." :after #("discuss") :group "choice" :pattern "invite selma to witness with ?thing")
 (Beat "show-mark" "show-mark" ren.id
 "Ren lifts his own cover and puts it at the side. Two short chalk lines meeting at a corner are now visible at the mark place. The actual mark remains on the bench, and the brush stays at rest. Selma looks while the cover is at the side; she has not yet described what she sees."
 "The uncovered mark remains at the bench for Selma to inspect." :after #("choose-share") :pattern "show the mark to selma with ?thing" :reveal #(#(cover side)))
 (Beat "see-mark" "see-mark" selma.id
 "Selma points to the actual chalk: ‘Two short lines meet at a corner.’ Ren checks her words against the mark and agrees that is what he drew. She saw it before any brushing; the mark remains there. Ula asks Ren separately whether he wants the chalk cleared now."
 "Selma described the visible mark before it was cleared." :after #("show-mark") :pattern "describe the visible mark with ?thing")
 (Beat "permit-clear" "permit-clear" ren.id
 "Ren says Ula may brush away the shown chalk mark now. Selma hears him and asks to keep a note that she saw two short lines meet; Ren agrees to that note. Ula repeats that she will collect the chalk in the tray and return the brush. The mark remains intact until she actually brushes it."
 "Ren allowed Ula to clear the shown mark and allowed a note." :after #("see-mark") :pattern "permit the mark to be cleared with ?thing")
 (Beat "brush-mark" "brush-mark" ula.id
 "Ula takes the room's actual brush from its rest and guides the chalk from Ren's mark place into the collection tray. The two-line mark is no longer on the bench; loose chalk remains in the tray. She returns the brush to the work rest for inspection. Selma says she saw the mark before it moved, and Ren confirms he asked Ula to clear it."
 "Ula brushed the shown mark into the tray under Ren's permission." :after #("permit-clear") :pattern "brush the shown mark with ?thing" :reveal #(#(mark tray)))
 (Beat "return-seen" "return-seen" ula.id
 "Ula returns the original Notice Room brush from the rest to its bench hook. The chalk from Ren's mark stays in the collection tray, the cover remains at the side, and the mark place is clear. The group can inspect the actual brush, tray and empty mark place before Selma writes her note."
 "The brush is back at its hook and the shown mark is cleared." :after #("brush-mark") :pattern "return the brush after the witness with ?thing" :reveal #(#(brush.id hook)))
 (Beat "finish-seen" "finish-seen" selma.id
 "Selma writes I SAW TWO SHORT LINES MEET AT A CORNER BEFORE ULA CLEARED THEM on a note at the bench. Ren reads it and agrees it describes her actual observation. The original brush stays on its hook, and the chalk remains in the tray. The note is a record of this mark, not permission to claim another witness saw it."
 "Selma's description is recorded after the agreed clear." :after #("return-seen") :pattern "finish the shown mark with ?thing" :reveal #(#(note-a tray)))
 (Beat "choose-wait" "choose-wait" ren.id
 "Ren decides to keep the mark covered and ask another witness on a later visit. He asks Ula to clean only the separate open place today. Selma accepts that she has not seen the mark and does not ask for its shape. Ula agrees to leave the cover and the chalk beneath it alone; the brush is still at rest."
 "Ren keeps the mark covered and asks for only the separate place to be cleaned." :after #("discuss") :group "choice" :pattern "keep the mark for later with ?thing")
 (Beat "brush-other" "brush-other" ula.id
 "Ula takes the actual room brush from its rest and guides the loose dust from the separate open place into the collection tray. She sets the brush back on its rest. Ren's cover stays over his mark at the other place; nobody lifts it. Selma checks that the open place is clear and says she still has not seen the mark."
 "Ula cleaned the separate place while Ren's mark stayed covered." :after #("choose-wait") :pattern "brush the separate place with ?thing" :reveal #(#(dust tray)))
 (Beat "return-wait" "return-wait" ula.id
 "Ula returns the original Notice Room brush to its bench hook. The collected dust stays in the tray. Ren's mark remains under his cover at the mark place, separate from the cleaned area. Selma can inspect the covered position and the returned brush without knowing the shape of the mark."
 "The brush is back; Ren's mark remains covered." :after #("brush-other") :pattern "return the brush while the mark waits with ?thing" :reveal #(#(brush.id hook)))
 (Beat "finish-wait" "finish-wait" ren.id
 "Ren writes COVERED MARK; ASK REN BEFORE CLEARING on a note and places it on his cover. Selma reads the note and agrees it does not describe a shape she has not seen. The mark remains under the cover, the separate dust remains in the tray, and the original brush is back on the room hook. Ren has not promised that another witness will come."
 "The covered mark is marked for Ren's later decision." :after #("return-wait") :pattern "finish the waiting mark with ?thing" :reveal #(#(note-b cover)))
 (Beat "ask-pause-late" "ask-pause-late" ren.id
 "Ren recalls asking Ula to wait while he decided whether to invite a witness. Ula set the room brush at its rest instead of brushing under his cover. ‘That gave me time to choose,’ he says. His request was about the covered mark; he did not say the whole bench had to remain dusty."
 "Ren recalls asking for a pause before choosing." :after #("discuss") :pattern "ask ?thing about the first pause")
 (Beat "ask-owner-late" "ask-owner-late" ula.id
 "Ula says the small gray brush belongs to the Notice Room and normally stays at the Long Bench. She may shift or lend it, but has not offered it to Ren, Selma or the visitor to take. She is responsible for its room work and return. The brush does not give anyone permission to clear Ren's temporary mark."
 "Ula recalls the brush ownership and its separate permission." :after #("discuss") :pattern "ask ?thing about brush ownership")
 (Beat "ask-first-late" "ask-first-late" selma.id
 "Selma recalls looking toward the door while Ren made and covered his temporary mark. She waited for him to decide whether to invite her to look. ‘At that point I had not seen its shape,’ she says. A later invitation or a later decision to keep it covered does not change what she knew at that earlier moment."
 "Selma recalls the initial covered mark without claiming an early view." :after #("discuss") :pattern "ask ?thing about the first wait")
 ) :rooms [road.id room.id bench.id] :cast {ula.id road.id ren.id road.id selma.id road.id}
 :props {brush.id bench.id place None other None hook None rest None tray None side None cover None chalk None mark None dust None note-a None note-b None}
 :local {place (Entity "feature" "temporary mark place" #("mark place") "The agreed bench place for Ren's temporary chalk mark.") other (Entity "feature" "separate open bench place" #("open place" "other place") "The separate place where Ula saw loose dry dust.") hook (Entity "feature" "room brush hook" #("brush hook" "hook") "The normal bench hook for the Notice Room brush.") rest (Entity "feature" "brush work rest" #("brush rest" "work rest") "The separate place where Ula pauses the brush.") tray (Entity "feature" "chalk collection tray" #("collection tray" "tray") "A tray for material Ula collects with the brush.") side (Entity "feature" "cover side place" #("side place") "A separate place for Ren's cover when he lifts it.") cover (Entity "feature" "Ren's plain cover" #("cover") "The plain cover can be placed over Ren's temporary mark.") chalk (Entity "item" "Ren's chalk" #("chalk") "The chalk Ren uses for a temporary mark.") mark (Entity "item" "Ren's chalk mark" #("mark" "chalk mark") "Two short chalk lines meet at a corner.") dust (Entity "item" "separate loose dust" #("loose dust" "dust") "The loose dry dust first seen at the open bench place.") note-a (Entity "item" "witness note" #("witness note") "I SAW TWO SHORT LINES MEET AT A CORNER BEFORE ULA CLEARED THEM.") note-b (Entity "item" "covered mark note" #("waiting note") "COVERED MARK; ASK REN BEFORE CLEARING.")}
 :fixtures [brush.id place other hook rest tray side cover chalk mark dust note-a note-b] :open-holders {place "on" other "on" hook "on" rest "on" tray "in" side "on" cover "on"} :aliases {ula.id #("ula") ren.id #("ren") selma.id #("selma") brush.id #("brush" "bench brush")} :answers {"mark" mark-answer "witness" witness-answer "brush" brush-answer "plan" plan-answer "where is the brush" (fn [w] (at-item w brush.id))} :village v))
(defclass BrushWitness [base]
 (defn here? [self id]
  (if (and (= id mark) (= (.get self.positions mark) place) (= (.get self.positions cover) place)) False (.here? (super) id)))
 (defn description [self id]
  (if (and (= id mark) (= (.get self.positions mark) tray)) "Loose chalk from the cleared mark is in the collection tray; the lines are no longer intact." (.description (super) id))))
(setv story-type BrushWitness entry-room road.id anchor-facts #("copper-notice-room-long-bench-bench-brush" "copper-notice-room-long-bench" "copper-notice-room" "bell-green" "ula-dunn" "ren-tan" "selma-kaur"))
(setv common #("ask ula about the bench brush" "ask ren about the mark" "ask selma about witnessing" "ask ula who owns the brush" "visit the long bench with ula" "go to copper notice room" "go to long bench" "check the two bench places with selma" "agree to look away with ren" "make the covered mark with ren" "ask for the brush to wait with ren" "check the paused brush with selma" "ask ren about the two choices" "check the brush and tray with ula" "discuss the witness choice with ren"))
(setv walkthroughs {"finish-seen" (+ common #("invite selma to witness with ren" "show the mark to selma with ren" "describe the visible mark with selma" "permit the mark to be cleared with ren" "brush the shown mark with ula" "return the brush after the witness with ula" "finish the shown mark with selma")) "finish-wait" (+ common #("keep the mark for later with ren" "brush the separate place with ula" "return the brush while the mark waits with ula" "finish the waiting mark with ren"))})
(setv optional-walkthroughs {"finish-seen" (+ common #("ask ren about the first pause" "ask ula about brush ownership" "ask selma about the first wait" "invite selma to witness with ren" "show the mark to selma with ren" "describe the visible mark with selma" "permit the mark to be cleared with ren" "brush the shown mark with ula" "return the brush after the witness with ula" "finish the shown mark with selma"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

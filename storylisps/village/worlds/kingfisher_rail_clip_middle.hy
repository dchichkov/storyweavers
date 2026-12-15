"The Clip Holds the Middle"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) clip (v.fact "kingfisher-bird-hide-reed-rail-spring-clip") rail (v.one clip.id "kept-at") hide (v.one clip.id "owner") road (v.one hide.id "street") salma (v.one hide.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") board "rail-clip-board" cord "rail-clip-cord" end-a "rail-clip-end-a" end-b "rail-clip-end-b" left "rail-clip-left" right "rail-clip-right" middle "rail-clip-middle" knot "rail-clip-knot" note "rail-clip-note" practice "rail-clip-practice-card")
(assert (= "public" (get hide.fields "access"))) (assert (= "public" (get rail.fields "access"))) (assert (= hide.id (rail.one "building"))) (assert (hide.allowed? "manage" salma.id)) (assert (clip.allowed? "shift" salma.id)) (assert (not (clip.allowed? "take" fia.id))) (assert (= #(rail.id "shelf") (v.initial-placement clip.id)))
(setv spare "fia-spare-stage-loop"
      spare-detail "Fia made a spare soft loop at the Reed Rail. Its ends are tied, and she offered it for the small stage at Kingfisher Way.")
(defn clip-answer [w] (cond (or (in "release-loop" w.story) (in "release-straight" w.story)) "Salma returned the hide spring clip to the Reed Rail shelf." (in "clip" w.story) "Salma's temporary hold uses the hide clip on the board; the cord middle is in it." True "The hide spring clip remains on the Reed Rail shelf."))
(defn ends-answer [w] (cond (in "tie" w.story) "Fia tied both ends together at the knot." (in "separate" w.story) "The two ends are apart at their separate cards; no knot was made." (in "test" w.story) "The two ends are together at the middle card but are not tied." (in "prepare" w.story) "The ends are apart; no knot was made." True "Fia has not yet set out the cord."))
(defn note-answer [w] (cond (in "release-loop" w.story) "The plan card says LOOP TIED; CLIP RETURNED." (in "release-straight" w.story) "The plan card says STRAIGHT CORD; CLIP RETURNED." (in "prepare" w.story) "The plan card is blank." True "The plan card has not yet been set out."))
(setv base (connected-story "The Clip Holds the Middle" road.id
 "Fia wants to bring the ends of her practice cord together, but its middle slides away. Salma can temporarily hold the middle with the hide's spring clip. Fia can then make a hanging loop or keep the cord straight, and Salma returns the clip."
 "Test the temporary hold, decide what to make, and return the hide clip."
 {"finish-loop" #("finish-loop" "Fia makes a loop for her card and Salma returns the clip.") "finish-straight" #("finish-straight" "Fia keeps a straight cord and Salma returns the clip.")}
 #(
 (Beat "ask-salma" "ask-salma" salma.id
  "Salma manages the public bird hide. Its red spring clip is kept on the high shelf at Reed Rail. She can shift or lend it, but it is not offered to the visitor. Fia wants to make a small loop from her own practice cord without holding both ends and the middle at once."
  "Salma manages the public bird hide." :pattern "ask ?thing about the rail clip")
 (Beat "ask-fia" "ask-fia" fia.id
  "Fia says the little cord is hers for this practice. She can pull its two ends together, but the middle slides away while she tries to make the loop. She wants either a tied loop for hanging a card or a straight length she can use again. She has not decided which she needs."
  "Fia says the little cord is hers for this practice." :pattern "ask ?thing about the cord" :after #("ask-salma"))
 (Beat "ask-rami" "ask-rami" rami.id
  "Rami offers to watch the two loose ends while Fia works. He suggests fixing the middle temporarily, then trying whether both ends can be brought together. Salma says she can use the hide clip to hold that middle for the check and will return the clip afterward. A temporary hold does not tie the ends."
  "Rami offers to watch the two loose ends while Fia works." :pattern "ask ?thing about the ends" :after #("ask-fia"))
 (Beat "visit" "visit" salma.id
  "Salma brings the group to the public Reed Rail inside the bird hide. Fia carries her own separate practice cord. Salma leaves the hide spring clip at its shelf until she chooses to move it. Rami carries two small end cards and a clear practice board; they are not part of the clip."
  "Salma brings the group to the public Reed Rail inside the bird hide." :pattern "visit the rail clip with ?thing" :after #("ask-rami") :reveal #(#(salma.id rail.id) #(fia.id rail.id) #(rami.id rail.id)))
 (Beat "prepare" "prepare" fia.id
  "Fia puts the actual practice cord on the board and lays its two ends at separate end cards. The ends are separate parts of the one cord. Rami places a blank plan card nearby. Salma points to the middle of the cord, which is still free to slide."
  "Fia puts the actual practice cord on the board and lays its two ends at separate end cards." :pattern "set out the practice cord with ?thing" :after #("visit") :reveal #(#(board rail.id) #(cord board) #(left board) #(right board) #(end-a left) #(end-b right) #(note board) #(practice board)))
 (Beat "try-loose" "try-loose" fia.id
  "Fia brings the two ends toward each other. The middle moves along the board as she lets go of it, and the ends separate again when she reaches for the middle. Rami does not say the cord is tied. Fia asks Salma whether the rail clip can hold the middle for a second attempt."
  "Fia brings the two ends toward each other." :pattern "try the loose cord with ?thing" :after #("prepare"))
 (Beat "ask-clip" "ask-clip" salma.id
  "Salma agrees to shift the hide spring clip for this one check. It still belongs to the hide. She will attach it to the middle of Fia’s cord on the board, then remove and return it to its Reed Rail shelf when the group finishes the check. She has not yet moved it."
  "Salma agrees to shift the hide spring clip for this one check." :pattern "ask ?thing to hold the middle" :after #("try-loose"))
 (Beat "clip" "clip" salma.id
  "Salma moves the actual hide spring clip from its shelf to the practice board and closes it over the middle of Fia’s cord. The cord is held by the clip; both ends remain separate on their end cards. Fia can now bring the ends together without the middle sliding."
  "Salma moves the actual hide spring clip from its shelf to the practice board and closes it over the middle of Fia’s cord." :pattern "clip the cord middle with ?thing" :after #("ask-clip") :reveal #(#(clip.id board) #(cord clip.id)))
 (Beat "test" "test" fia.id
  "Fia brings both actual ends together at the middle card while the clip holds the cord. Rami points to the two ends beside one another and says they are still separate: touching does not make a knot. Fia lets them rest together for the next decision. The hide clip still holds the middle."
  "Fia brings both actual ends together at the middle card while the clip holds the cord." :pattern "bring the ends together with ?thing" :after #("clip") :reveal #(#(end-a middle) #(end-b middle) #(middle board)))
 (Beat "ask-rami-test" "ask-rami-test" rami.id
  "Rami says the clip held the middle in one place while Fia brought the two ends together. It did not join the ends or make a loop. Fia can tie them, or pull them apart again and keep the cord straight. Salma will remove the clip in either plan."
  "Rami says the clip held the middle in one place while Fia brought the two ends together." :pattern "ask ?thing what the clip did" :after #("test"))
 (Beat "discuss" "discuss" fia.id
  "Fia says a tied loop would let her hang her small practice card. A straight length would be ready for a different use and would not hold the card as a loop. Rami says he can help hold the ends while she ties, or lay them apart if she chooses straight. The ends are not tied yet."
  "Fia says a tied loop would let her hang her small practice card." :pattern "discuss the cord plans with ?thing" :after #("ask-rami-test"))
 (Beat "choose-loop" "choose-loop" fia.id
  "Fia chooses to tie the ends into a loop for her practice card. Rami holds the two ends together for her. The knot is not there yet, and the hide clip still holds the middle. Salma waits until the actual tie before removing it."
  "Fia chooses to tie the ends into a loop for her practice card." :pattern "choose the loop with ?thing" :after #("discuss") :group "choice")
 (Beat "tie" "tie" fia.id
  "Fia ties the actual ends together. The two end markers now sit together at the new knot, making one loop from her cord. Rami checks the join with her. The separate hide clip still holds the middle; it did not become part of the knot."
  "Fia ties the actual ends together." :pattern "tie the cord ends with ?thing" :after #("choose-loop") :reveal #(#(knot board) #(end-a knot) #(end-b knot)))
 (Beat "hang" "hang" fia.id
  "Fia hangs her separate practice card on the tied loop. The card is now on the loop; the joined ends remain at the knot. She and Rami can point to the knot as the connection. Salma will remove the temporary clip and return it to the rail shelf."
  "Fia hangs her separate practice card on the tied loop." :pattern "hang the practice card with ?thing" :after #("tie") :reveal #(#(practice cord)))
 (Beat "release-loop" "release-loop" salma.id
  "Salma opens the clip, frees the tied cord and returns the actual clip to the Reed Rail shelf. Fia’s loop stays on the board with the practice card on it and the ends joined. Rami writes LOOP TIED; CLIP RETURNED on the separate plan card."
  "Salma opens the clip, frees the tied cord and returns the actual clip to the Reed Rail shelf." :pattern "return the clip after the loop with ?thing" :after #("hang") :reveal #(#(cord board) #(clip.id rail.id)))
 (Beat "offer-stage-loop" "offer-stage-loop" fia.id
  "Fia leaves her hanging card on its own loop. She ties a separate soft loop from spare cord. ‘On my paper stage we could lift a picture back out through the top,’ she tells Rami. She gives you the spare for a test at Kingfisher Way. Salma leaves the hide clip on its shelf."
  "Fia gave the visitor a separate loop for her paper stage." :after #("release-loop") :pattern "ask ?thing for a stage loop" :reveal #(#(spare "pack")))
 (Beat "finish-loop" "finish-loop" fia.id
  "Fia leaves her tied loop and hanging practice card on the board. Both ends remain at the knot. The hide clip is back at Reed Rail, and the plan card records the loop. The visitor has not been offered the clip."
  "Fia leaves her tied loop and hanging practice card on the board." :pattern "finish the hanging loop with ?thing" :after #("release-loop") :group "ending")
 (Beat "choose-straight" "choose-straight" fia.id
  "Fia chooses to keep her cord straight for another use. She and Rami will separate its ends again before Salma removes the clip. No knot has been made, and the practice card will stay separate on the board."
  "Fia chooses to keep her cord straight for another use." :pattern "choose the straight cord with ?thing" :after #("discuss") :group "choice")
 (Beat "separate" "separate" fia.id
  "Fia and Rami move the two actual ends apart to their separate end cards. The cord is still held at the middle by the hide clip, but its ends are no longer together. The practice card remains separate; there is no knot."
  "Fia and Rami move the two actual ends apart to their separate end cards." :pattern "separate the cord ends with ?thing" :after #("choose-straight") :reveal #(#(end-a left) #(end-b right)))
 (Beat "release-straight" "release-straight" salma.id
  "Salma opens the spring clip, frees Fia’s straight cord and returns the actual clip to the Reed Rail shelf. The ends remain at separate cards. Rami writes STRAIGHT CORD; CLIP RETURNED on the plan card. Fia keeps the practice card separate."
  "Salma opens the spring clip, frees Fia’s straight cord and returns the actual clip to the Reed Rail shelf." :pattern "return the clip after the straight cord with ?thing" :after #("separate") :reveal #(#(cord board) #(clip.id rail.id)))
 (Beat "finish-straight" "finish-straight" fia.id
  "Fia leaves her straight cord on the board, its two ends apart and the practice card beside it. The hide clip is back at Reed Rail, and the plan card records the straight setup. No knot or hanging loop has been made."
  "Fia leaves her straight cord on the board, its two ends apart and the practice card beside it." :pattern "finish the straight cord with ?thing" :after #("release-straight") :group "ending")
 (Beat "ask-owner" "ask-owner" salma.id
  "Salma says the spring clip belongs to the bird hide. She can shift or lend it, but has not offered it to the visitor. She will return it after this check."
  "Salma says the spring clip belongs to the bird hide." :pattern "ask ?thing who owns the clip" :after #("prepare"))
 (Beat "ask-ends" "ask-ends" rami.id
  "Rami says the two ends are together but not yet tied. The clip holds only the middle."
  "Rami says the two ends are together but not yet tied." :pattern "ask ?thing about the cord ends" :after #("test"))
 ) :rooms [road.id hide.id rail.id] :cast {salma.id road.id fia.id road.id rami.id road.id} :props {clip.id rail.id board None cord None end-a None end-b None left None right None middle None knot None note None practice None spare None}
 :local {spare (Entity "item" "Fia's spare stage loop" #("stage loop" "spare loop") spare-detail)
         board (Entity "feature" "the cord practice board" #("practice board" "board") "A board for Fia's cord practice.") cord (Entity "feature" "Fia's practice cord" #("practice cord" "cord") "Fia's own cord with two ends.") end-a (Entity "feature" "the first cord end" #("first end") "One end of Fia's cord.") end-b (Entity "feature" "the second cord end" #("second end") "One end of Fia's cord.") left (Entity "feature" "the first end card" #("first end card") "The place for the first end.") right (Entity "feature" "the second end card" #("second end card") "The place for the second end.") middle (Entity "feature" "the middle card" #("middle card") "A place for comparing the two ends.") knot (Entity "feature" "the cord knot" #("cord knot" "knot") "The joined ends of Fia's cord.") note (Entity "feature" "the cord plan card" #("plan card") "A separate record of Fia's choice.") practice (Entity "feature" "Fia's hanging card" #("hanging card") "Fia's small practice card.")}
 :fixtures [clip.id board cord end-a end-b left right middle knot note practice] :open-holders {board "on" clip.id "in" cord "on" left "on" right "on" middle "on" knot "on"} :aliases {salma.id #("salma") fia.id #("fia") rami.id #("rami") clip.id #("spring clip" "clip")} :answers {"where is the spring clip" clip-answer "what happened to the cord ends" ends-answer "what does the cord plan say" note-answer "where is the first end" (fn [w] (at-item w end-a)) "where is the second end" (fn [w] (at-item w end-b))} :village v))
(defclass RailClip [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "tie") (not (in "choose-loop" self.story))) "Fia has not chosen to tie the ends.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-owner") (.play-beat (super) (beat._replace :reply (+ "The clip belongs to the hide. " (clip-answer self)))) (= beat.id "ask-ends") (.play-beat (super) (beat._replace :reply (ends-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item clip.id) (clip-answer self) (= item cord) (ends-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type RailClip entry-room road.id anchor-facts #("kingfisher-bird-hide-reed-rail-spring-clip" "kingfisher-bird-hide-reed-rail" "kingfisher-bird-hide" "leat-road" "salma-saab" "fia-saab" "rami-saab") walkthroughs {"finish-loop" #("ask salma about the rail clip" "ask fia about the cord" "ask rami about the ends" "visit the rail clip with salma" "go to kingfisher bird hide" "go to reed rail" "set out the practice cord with fia" "try the loose cord with fia" "ask salma to hold the middle" "clip the cord middle with salma" "bring the ends together with fia" "ask rami what the clip did" "discuss the cord plans with fia" "choose the loop with fia" "tie the cord ends with fia" "hang the practice card with fia" "return the clip after the loop with salma" "finish the hanging loop with fia") "finish-straight" #("ask salma about the rail clip" "ask fia about the cord" "ask rami about the ends" "visit the rail clip with salma" "go to kingfisher bird hide" "go to reed rail" "set out the practice cord with fia" "try the loose cord with fia" "ask salma to hold the middle" "clip the cord middle with salma" "bring the ends together with fia" "ask rami what the clip did" "discuss the cord plans with fia" "choose the straight cord with fia" "separate the cord ends with fia" "return the clip after the straight cord with salma" "finish the straight cord with fia")})
(setv optional-walkthroughs {"finish-loop" #("ask salma about the rail clip" "ask fia about the cord" "ask rami about the ends" "visit the rail clip with salma" "go to kingfisher bird hide" "go to reed rail" "set out the practice cord with fia" "ask salma who owns the clip" "try the loose cord with fia" "ask salma to hold the middle" "clip the cord middle with salma" "bring the ends together with fia" "ask rami about the cord ends" "ask rami what the clip did" "discuss the cord plans with fia" "choose the loop with fia" "tie the cord ends with fia" "hang the practice card with fia" "return the clip after the loop with salma" "finish the hanging loop with fia")})
(setv loop-route (get optional-walkthroughs "finish-loop")
      (get optional-walkthroughs "finish-loop") (+ (cut loop-route None -1) #("ask fia for a stage loop" (get loop-route -1))))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

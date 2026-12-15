"The Hanger on the Side"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) shop (v.fact "pear-row-frame-shop") street (v.one shop.id "street") billy (v.one shop.id "stewards") tari (v.fact "tari-okoro") rail (v.fact "pear-row-frame-shop-hanging-rail") clip (v.fact "pear-row-frame-shop-hanging-rail-spring-clip") frame "orientation-tari-frame" picture "orientation-tari-picture" hanger "orientation-frame-hanger" side "orientation-side-edge" top "orientation-top-edge" stand "orientation-small-stand" wall "orientation-test-wall" bench "orientation-work-place" note "orientation-return-note")
(assert (= "staff" (get shop.fields "access") (get rail.fields "access")))
(assert (shop.allowed? "manage" billy.id))
(assert (in tari.id (billy.targets "neighbor")))
(assert (= rail.id (get (v.initial-placement clip.id) 0)))
(setv spare-stop "billy-corner-stop")
(defn result-answer [w] (cond (in "finish-hang" w.story) "Billy moved the hanger to the top edge with Tari's agreement; Tari's frame hangs with the arrow upright." (in "finish-stand" w.story) "Tari's frame stands upright on a separate support; its original side hanger remains in place." True "Tari has not finished choosing how to display the frame."))
(defn evidence-answer [w] (if (in "test-hanger" w.story) "The frame hung from its existing side hanger turns the picture sideways; the arrow points to the side." "The group has not tested how the existing hanger turns the picture."))
(defn access-answer [w] "Pear Row Frame Shop and the Hanging Rail are for staff. Billy may work inside; the visitor and Tari stay on Dove Street.")
(setv story-type (connected-story "The Hanger on the Side" street.id
 "Tari has a small frame with a picture whose arrow should point up. The existing hanger is on the side edge, so Tari asks their neighbor Billy to check how it will hang. Billy can move the hanger inside his staff frame shop with Tari's agreement, or Tari can use a separate standing support and leave the hanger where it is."
 "Test the existing hanger and choose either a changed hanger or a separate stand."
 {"finish-hang" #("finish-hang" "Billy moves the hanger and the frame hangs upright.") "finish-stand" #("finish-stand" "The frame stands upright with its side hanger unchanged.")}
 #((Beat "ask-tari" "ask-tari" tari.id
   "Tari brings a small frame to Dove Street. The picture inside has an arrow, and Tari wants the arrow to point up when it is displayed. The small hanger is fixed to one side edge of the frame. ‘I don't know how it will sit from that hanger,’ Tari says. The frame and picture belong to Tari."
   "Tari wants the arrow in their frame upright and has a hanger on one side." :pattern "ask ?thing about the frame" :reveal #(#(frame street.id) #(picture frame) #(side frame) #(top frame) #(hanger side) #(stand street.id) #(wall street.id) #(bench street.id) #(note tari.id)))
   (Beat "ask-billy" "ask-billy" billy.id
   "Billy manages the staff Pear Row Frame Shop. He agrees to help his neighbor Tari outside. ‘We can try the current hanger first,’ he says. ‘If you want it moved, I can do that inside with your permission. Or we can use a separate support and leave your frame alone.’ The visitor cannot enter the staff workshop."
   "Billy offered a test, a staff hanger change, or a separate stand." :pattern "ask ?thing about the hanger" :after #("ask-tari"))
   (Beat "check-arrow" "check-arrow" tari.id
   "Tari turns the frame so the arrow on the picture points upward. In this position the hanger is on the right side edge, not at the top. Billy asks Tari to name the chosen top before the test; Tari points to the edge above the arrow. They leave the picture inside the frame."
   "Tari identified the chosen top and the existing side hanger." :pattern "check the arrow with ?thing" :after #("ask-billy"))
   (Beat "check-wall" "check-wall" billy.id
   "Billy puts a small temporary test point at a low, clear place on the outside wall. The light frame can be lifted onto it for a brief check and returned to the work place. He asks Tari to keep hold of the frame while they try it and to keep the street path clear. The shop's spring clip stays inside at the staff Hanging Rail."
   "Billy prepared a separate low test point outside while retaining the staff clip." :pattern "check the test point with ?thing" :after #("check-arrow"))
   (Beat "test-hanger" "test-hanger" tari.id
   "Tari lifts the frame by its existing side hanger onto the test point while Billy steadies it. Once that side edge is above the picture, the arrow points sideways. Tari turns the frame back upright and takes it off the point; the hanger has not moved. The group has tested this actual frame, not guessed from a picture of it."
   "The side hanger made Tari's arrow point sideways during the test." :pattern "test the side hanger with ?thing" :after #("check-wall") :reveal #(#(frame bench)))
   (Beat "compare" "compare" billy.id
   "Billy shows Tari the two choices. He can move the hanger to the edge Tari named as top, then test it again. That changes Tari's frame and requires Tari's permission. Or Tari can stand the frame upright on a separate support, leaving the side hanger in place. Tari asks to decide after seeing the support."
   "Billy compared a changed hanger with a separate standing support." :pattern "compare the two displays with ?thing" :after #("test-hanger"))
   (Beat "test-support" "test-support" tari.id
   "Tari sets the upright frame on the separate low support while Billy steadies it. The support holds the frame with the arrow pointing up, and the side hanger is untouched. Tari lifts the frame back to the work place. Both choices need a final check after the group makes its selection."
   "Tari tested a separate support without moving the hanger." :pattern "test the support with ?thing" :after #("compare"))
   (Beat "choose-hang" "choose-hang" tari.id
   "Tari chooses to hang the picture and gives Billy permission to move this frame's hanger to the named top edge. Billy repeats that he will change the hanger, not the picture. The separate support stays outside. Tari asks Billy to bring the frame back out for a test rather than describing the move as finished."
   "Tari agreed that Billy may move the hanger to the top edge." :pattern "choose the hanger change with ?thing" :after #("test-support") :group "method")
   (Beat "take-inside" "take-inside" billy.id
   "Billy takes Tari's frame into the staff workshop. He removes the small hanger from the side edge and fixes it at the named top edge, then brings the frame back outside to Tari. The picture remains in the frame. The shop's spring clip remains on its staff Hanging Rail; Billy used the frame's own hanger."
   "Billy moved the frame's own hanger to the top edge and returned the frame outside." :pattern "move the hanger with ?thing" :after #("choose-hang") :reveal #(#(hanger top) #(frame bench)))
   (Beat "check-top" "check-top" tari.id
   "Tari lifts the frame by its moved hanger onto the low test point while Billy steadies it. This time the named top edge is above the picture, and the arrow points up. Tari checks the picture has not been taken out. The frame is now on the wall at the test point; the separate stand remains free."
   "Tari checked the moved hanger and saw the arrow upright on the wall." :pattern "check the top hanger with ?thing" :after #("take-inside") :reveal #(#(frame wall)))
   (Beat "finish-hang" "finish-hang" billy.id
   "Tari chooses to leave the light frame hanging at the low display point for this visit. Billy writes that the hanger was moved from the side to the top and gives Tari the note. Tari keeps the frame and picture, with the arrow upright; the separate support is not used. The visitor has stayed outside the staff shop."
   "The frame hangs upright with its hanger at the top, and Tari keeps the note." :pattern "finish the hanging display with ?thing" :after #("check-top") :group "ending" :reveal #(#(note tari.id)))
   (Beat "choose-stand" "choose-stand" tari.id
   "Tari chooses the separate support and does not give permission to change the hanger. Billy leaves the side hanger attached. The frame will stand at the low work place, not hang from the wall. Tari asks to check it is steady before leaving it there."
   "Tari chose the support and kept the original side hanger." :pattern "choose the support with ?thing" :after #("test-support") :group "method")
   (Beat "set-support" "set-support" tari.id
   "Tari sets the separate support flat on the low work place and seats the frame upright against it. Billy steadies the frame while Tari lets go slowly; it remains on the support, with the arrow pointing up. The support does not use or change the side hanger."
   "Tari set and checked the upright frame on its separate support." :pattern "set the frame on the support with ?thing" :after #("choose-stand") :reveal #(#(frame stand)))
   (Beat "check-stand" "check-stand" billy.id
   "Billy looks at the supported frame from the front with Tari. The arrow points up, and the original side hanger is still attached at the same edge. They leave the low stand away from the walking path. Billy writes on the note that the frame was stood, not changed, and gives it to Tari."
   "Billy checked the upright stand and the unchanged side hanger." :pattern "check the standing display with ?thing" :after #("set-support") :reveal #(#(note tari.id)))
   (Beat "lend-stop" "lend-corner-stop" billy.id
   "Billy slides a spare corner stop across the work place. Two short edges meet around an open space for a light sample. He presses the stop flat with one hand and slides a scrap against both edges with the other. A sample can rest there while something above it turns. ‘Take this spare to Dian if it will help,’ he says. ‘It sits against a board. It does not hold a frame up.’ Tari's own frame stays on its stand."
   "Billy gave you a spare corner stop for holding a sample still on a board."
   :pattern "ask ?thing for the corner stop" :after #("check-stand") :reveal #(#(spare-stop "pack")))
   (Beat "finish-stand" "finish-stand" tari.id
   "Tari leaves the frame on its separate low support for this visit and keeps Billy's note. The arrow points up and the side hanger remains where it started. Billy keeps the staff shop clip at the Hanging Rail. No one claims the frame is hanging or that the hanger was moved."
   "The frame stands upright on the support with the side hanger unchanged." :pattern "finish the standing display with ?thing" :after #("check-stand") :group "ending")
   (Beat "ask-owner" "ask-owner" tari.id
   "Tari owns the frame and the picture. Billy can offer his work, but cannot decide to change Tari's hanger for them. Tari can agree to a move or say no and still use a separate support. The picture stays in the frame under either plan."
   "Tari retained the decision about a change to their own frame." :pattern "ask ?thing about the frame owner" :after #("ask-billy"))
   (Beat "ask-staff" "ask-staff" billy.id
   "Billy says the frame shop and its Hanging Rail are for staff. He can take a customer's frame inside to work with permission and bring it back, but Tari and the visitor will wait on Dove Street. A separate outside test point does not make the shop a public room."
   "Billy explained how he can do the hanger work while visitors remain outside." :pattern "ask ?thing about the shop" :after #("ask-billy"))
   (Beat "ask-clip" "ask-clip" billy.id
   "The spring clip belongs at the staff Hanging Rail. Billy may manage the shop, but it is not the hanger on Tari's frame and he has not offered it as a gift. He leaves it in place. The small hanger attached to Tari's frame is the part that would move if Tari chooses that work."
   "Billy kept the shop clip at the staff Hanging Rail." :pattern "ask ?thing about the shop clip" :after #("check-wall"))
   (Beat "ask-arrow" "ask-arrow" tari.id
   "Tari points to the arrow in the picture. When it points up, this edge of the frame is the top. Tari wants that orientation for the display; another owner might choose a different direction, but Billy will use Tari's stated preference rather than decide for them."
   "Tari identified the chosen upright direction of the picture." :pattern "ask ?thing about the arrow" :after #("check-arrow"))
   (Beat "ask-turn" "ask-turn" billy.id
   "Billy asks what happens if the frame is hung by an edge. That edge becomes the upper edge as the frame settles under its own weight. With Tari's current side hanger, the arrow turns sideways. They will check again after any change instead of assuming a moved hanger has fixed the display."
   "Billy explained the observed sideways turn from the existing hanger." :pattern "ask ?thing about the turn" :after #("test-hanger"))
   (Beat "ask-work" "ask-work" billy.id
   "Billy says moving the hanger changes the frame, even if the picture stays untouched. He will ask Tari for permission before taking it inside. If Tari instead chooses the stand, he will leave the hanger at the side and use a separate support. Neither choice gives Billy ownership of the frame."
   "Billy distinguished a change to Tari's frame from a separate support." :pattern "ask ?thing about changing the frame" :after #("compare"))
   (Beat "ask-support" "ask-support" tari.id
   "Tari says the separate support makes the picture upright without moving the side hanger. It needs a clear low place to stand, while a moved hanger uses the wall point. The two plans leave different things in use; Tari can choose the one that suits this visit."
   "Tari compared the low support with the wall display." :pattern "ask ?thing about the support" :after #("test-support"))
   (Beat "ask-note" "ask-note" billy.id
   "Billy offers to write which arrangement they actually leave. A note saying the hanger moved would be wrong if Tari chooses the stand; a note saying it stayed at the side would be wrong if Billy moves it. Tari can keep the note with the frame after the check."
   "Billy will record the chosen arrangement after checking it." :pattern "ask ?thing about the note" :after #("test-support"))
   (Beat "ask-low" "ask-low" tari.id
   "Tari and Billy keep their demonstration low and away from the public walking path. Billy steadies the frame during each lift, and Tari decides whether it may be left on the stand or test point. This visit checks a light frame at these places; it does not certify a different wall or a heavier frame."
   "Tari limited the demonstration to this light frame and the tested places." :pattern "ask ?thing about the low places" :after #("check-wall")))
 :rooms [street.id shop.id rail.id] :cast {billy.id street.id tari.id street.id}
 :props {clip.id None frame None picture None hanger None side None top None stand None wall None bench None note None spare-stop None}
 :local {spare-stop (Entity "item" "Billy's corner stop" #("corner stop" "spare stop") "Two short edges meeting around an open place for a light sample. Billy offered this spare to Dian.")
         frame (Entity "feature" "Tari's light frame" #("frame") "A small frame holding Tari's arrow picture.") picture (Entity "feature" "Tari's arrow picture" #("picture" "arrow") "A picture with an arrow Tari wants pointing up.") hanger (Entity "feature" "the frame hanger" #("hanger") "The small hanger attached to Tari's frame.") side (Entity "feature" "the frame's side edge" #("side edge") "The edge where the hanger starts.") top (Entity "feature" "the frame's top edge" #("top edge") "The edge above the upright arrow.") stand (Entity "feature" "the separate standing support" #("support" "stand") "A low support for Tari's frame without moving its hanger.") wall (Entity "feature" "the low wall point" #("wall point" "test point") "A temporary low point for checking the light frame.") bench (Entity "feature" "the outside work place" #("work place") "A low outside place for the frame and support.") note (Entity "feature" "Billy's display note" #("note") "A note of whether the frame was hung or stood and whether its hanger moved.")}
 :fixtures [clip.id frame picture hanger side top stand wall bench note] :closed [shop.id rail.id] :open-holders {frame "in" side "on" top "on" stand "on" wall "on" bench "on"} :aliases {billy.id #("billy") tari.id #("tari")}
 :answers {"how is tari's frame displayed" result-answer "what did the side hanger show" evidence-answer "who may enter the frame shop" access-answer} :village v))
(setv entry-room street.id anchor-facts #("pear-row-frame-shop" "pear-row-frame-shop-hanging-rail" "pear-row-frame-shop-hanging-rail-spring-clip" "dove-street" "billy-dean" "tari-okoro")
 walkthroughs {"finish-hang" #("ask tari about the frame" "ask billy about the hanger" "check the arrow with tari" "check the test point with billy" "test the side hanger with tari" "compare the two displays with billy" "test the support with tari" "choose the hanger change with tari" "move the hanger with billy" "check the top hanger with tari" "finish the hanging display with billy") "finish-stand" #("ask tari about the frame" "ask billy about the hanger" "check the arrow with tari" "check the test point with billy" "test the side hanger with tari" "compare the two displays with billy" "test the support with tari" "choose the support with tari" "set the frame on the support with tari" "check the standing display with billy" "finish the standing display with tari")})
(setv optional-walkthroughs {"finish-hang" #("ask tari about the frame" "ask billy about the hanger" "ask tari about the frame owner" "ask billy about the shop" "check the arrow with tari" "ask tari about the arrow" "check the test point with billy" "ask billy about the shop clip" "ask tari about the low places" "test the side hanger with tari" "ask billy about the turn" "compare the two displays with billy" "ask billy about changing the frame" "test the support with tari" "ask tari about the support" "ask billy about the note" "choose the hanger change with tari" "move the hanger with billy" "check the top hanger with tari" "finish the hanging display with billy")})
(setv stand-route (get walkthroughs "finish-stand")
      (get optional-walkthroughs "finish-stand")
        (+ (cut stand-route None -1) #("ask billy for the corner stop") (cut stand-route -1 None)))
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

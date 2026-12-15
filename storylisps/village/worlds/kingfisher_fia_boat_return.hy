"Fia and Rami decide where her boat can make a return."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) boat (v.fact "fia-saab-toy-boat") fia (v.one boat.id "owner") rami (v.fact "rami-saab") beni (v.fact "beni-saab")
 home (v.one fia.id "home") way (v.one home.id "street") workshop (v.fact "leat-boat-workshop")
 jetty (v.fact "leat-boat-workshop-short-jetty") marker (v.fact "leat-boat-workshop-short-jetty-location-marker")
 ropes (v.fact "leat-boat-workshop-rope-shelf") slip (v.fact "leat-boat-workshop-rope-shelf-stock-slip")
 oars (v.fact "leat-boat-workshop-oar-stand") oar-marker (v.fact "leat-boat-workshop-oar-stand-location-marker")
 keel (v.fact "leat-boat-workshop-keel-bay") keel-marker (v.fact "leat-boat-workshop-keel-bay-location-marker")
 key (v.fact "leat-boat-workshop-kit-bench-key")
 basin "fia-return-basin" tray "fia-return-tray" float-mark "fia-return-water-mark" box "fia-return-box" card "fia-return-card")
(assert (= (boat.one "owner") fia.id)) (assert (boat.allowed? "lend" fia.id))
(assert (not (boat.allowed? "take" rami.id))) (assert (= (v.initial-placement boat.id) #(home.id "shelf")))
(assert (= (fia.one "sibling") rami.id)) (assert (in beni.id (fia.targets "parent")))
(assert (= (get workshop.fields "access") "staff")) (assert (workshop.allowed? "manage" beni.id))
(assert (= (get jetty.fields "access") "public")) (assert (= (jetty.one "building") workshop.id))
(for [item [marker slip oar-marker keel-marker key]] (assert (= (item.one "owner") workshop.id))
 (assert (item.allowed? "shift" beni.id)) (assert (not (item.allowed? "take" fia.id))))

(defn result-answer [w]
 (cond (in "basin-return" w.story) "Fia lends Rami the boat for one basin turn; he returns it to her hand after the agreed stop."
       (in "watch-and-wait" w.story) "Fia keeps the boat in its box and waits for another day to look at the jetty water again."
       (in "carry-together" w.story) "Fia keeps the boat while Rami carries the empty tray; they take it home without a water turn."
       True "Fia has not chosen how the boat will return."))
(defn choice-answer [w]
 (cond (in "choose-water" w.story) "Fia chose to observe the jetty water before trying the boat in the basin."
       (in "choose-basin" w.story) "Fia chose to test the boat in a separate basin before observing the jetty water."
       True "Fia has not chosen which observation comes first."))
(defn water-answer [w]
 (if (in "compare-water" w.story) "The mark was visible in both checks, but water moved across it differently. Two looks do not promise what it will do next." "The two views of the jetty water have not yet been compared."))
(setv story-type
 (connected-story "Fia's Boat Comes Back" way.id
  (str "Fia brings her toy boat from its shelf at home to the public Short Jetty. Rami wants a turn, and Fia wants to know how the boat will come back to her hand. The water at the jetty moves across a fixed mark, then settles. Beni says the real workshop and its equipment stay under staff care. He offers a separate basin for a short test, but Fia chooses whether to watch the changing jetty water first or test her boat in the basin first.")
  "Help Fia compare the water and agree how Rami may use her boat."
  {"basin-return" #("a-turn-returned-to-fia" "Rami lets the boat move across the small basin and stops it at the agreed place. He gives it back to Fia's waiting hand. A short turn can end clearly without either child needing to grab.")
   "watch-and-wait" #("a-boat-kept-for-another-day" "Fia closes the box with the boat inside and looks once more at the mark in the water. The view has changed again. Waiting gives her a later choice rather than a promise about water she cannot control.")
   "carry-together" #("a-return-without-a-launch" "Fia carries the boxed boat while Rami carries the empty tray. They walk back together and talk about the basin turn. The boat returns home without needing to enter the changing water.")}
  #((Beat "ask-fia" "ask-about-the-boat" fia.id
     (+ "Fia's " (boat.attribute "hue" "spring-morning") " toy boat belongs to her. Rami asks to hold it, and she says he may look while she keeps it in her hands. ‘I want a turn too,’ he says. ‘I want it back when the turn ends,’ Fia answers. Beni suggests agreeing where and when the boat returns before it enters any water. Rami agrees that a turn is not permission to keep it.")
     "Fia owns the boat; Rami asks for a turn and agrees it must return to her." :pattern "ask ?thing about the boat")
    (Beat "ask-beni" "ask-about-the-jetty" beni.id
     (+ "Beni manages the staff workshop at " (get workshop.fields "address") ". Short Jetty outside is public. Its location marker belongs to the workshop and stays on its shelf; Fia cannot take it. Beni offers a separate basin and tray at the side, away from the route. ‘We can watch the water from the marked top place without leaning out or letting the boat go there,’ he says.")
     "Beni offers a separate basin at the public jetty and keeps staff equipment in place." :after #("ask-fia") :reveal #(#(basin jetty.id) #(tray jetty.id)) :pattern "ask ?thing about the jetty")
    (Beat "check-marker" "check-the-jetty-marker" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " marker identifies the public Short Jetty. It stays on its shelf. Fia and Rami stand at the side and let a visitor pass; neither needs to step down to see the fixed mark at the edge of the water. Beni puts the basin on the separate tray away from the passage. Fia keeps the boat with her until she decides who may hold it.")
     "The group can watch a fixed water mark while keeping the public passage clear." :after #("ask-beni") :reveal #(#(fia.id jetty.id) #(rami.id jetty.id) #(beni.id jetty.id) #(boat.id jetty.id)) :pattern "check the jetty marker by ?thing")
    (Beat "choose-water" "choose-water-first" fia.id
     "Fia chooses to watch the water first. ‘I want to know what it is doing before we even put my boat in the basin,’ she says. Rami agrees to wait with the empty tray. Beni asks them to describe two looks at the same fixed mark rather than promise what the next wave will do. The basin-first route is set aside for the first part of the test."
     "Fia chooses a water observation before the separate basin test." :after #("check-marker") :group "first-choice" :pattern "choose water first with ?thing")
    (Beat "choose-basin" "choose-basin-first" fia.id
     "Fia chooses to test the boat in the separate basin first. Rami asks if he may put it in; she says she will do the first turn and may lend it afterward. Beni agrees to watch the tray while she places the boat. They set aside the water-first route for the first part and will check the jetty mark afterward."
     "Fia chooses a basin test first and keeps the first handling turn." :after #("check-marker") :group "first-choice" :pattern "choose the basin first with ?thing")
    (Beat "water-first" "watch-water-first" fia.id
     "Fia watches the fixed mark at the edge of the water. A little water moves across its lower part, then draws back. Rami points when the same mark is visible again. They keep their feet at the public top place and do not put the boat in the water. Beni says the next look may differ; the mark shows a position at a moment, not a promise that the water will stay there."
     "Fia observes water moving across the fixed mark before the basin test." :after #("choose-water") :reveal #(#(float-mark jetty.id)) :pattern "watch the water first with ?thing")
    (Beat "basin-first" "test-the-basin-first" fia.id
     "Fia places her boat in the separate basin and gives it a small push. It moves a short distance and touches the far side. She lifts it out herself and keeps it. Rami asks whether the jetty water will do the same. ‘The basin has sides and this water is still,’ she says. ‘Let's look at the mark before we answer.’ Beni keeps the tray clear of the public path."
     "Fia handles her boat for a short basin test before looking at the jetty water." :after #("choose-basin") :reveal #(#(boat.id fia.id)) :pattern "test the basin first with ?thing")
    (Beat "basin-after-water" "test-basin-after-water" fia.id
     "After watching the mark, Fia places her boat in the separate basin herself. A small push sends it to the far side, where she lifts it out. Rami notes that the basin stops it but the open water has no basin wall at that point. Fia agrees not to treat the basin result as a prediction of where the jetty water would carry it. She keeps the boat in her hands."
     "After watching the water, Fia tests her boat in the basin with sides and keeps it." :after #("water-first") :reveal #(#(boat.id fia.id)) :pattern "test the basin after water with ?thing")
    (Beat "water-after-basin" "watch-water-after-basin" fia.id
     "After the basin turn, Fia watches the fixed jetty mark. Water moves across its lower part and draws back. Rami points when the same mark is visible again. They remain at the public top place and do not put the boat in the moving water. Fia says the basin wall stopped the boat, but the jetty view is a different situation. Beni agrees to keep the two observations separate."
     "After the basin test, Fia observes the moving water at the fixed jetty mark." :after #("basin-first") :reveal #(#(float-mark jetty.id)) :pattern "watch the water after the basin with ?thing")
    (Beat "compare-water" "compare-the-water-views" rami.id
     "Rami and Fia look at the same mark again after a short pause. Water crosses a little more of it, then falls back. They can say what they saw at the first and second looks, but neither can promise the next movement. Beni keeps the basin on the tray and asks them not to turn the mark into a reason to chase the boat. Fia says the paper card should say TWO LOOKS, not SAFE FOREVER."
     "Two views show different movement at the mark and do not predict the next movement." :after #("check-marker") :pattern "compare the water views with ?thing")
    (Beat "check-oars" "ask-about-oar-stand" beni.id
     (+ "The " (oar-marker.attribute "hue" "spring-morning") " oar-stand marker belongs to the workshop and stays inside on its shelf. Beni says real oars are for the staff work, not for pulling a toy back from the water. Rami agrees that their game needs a return within reach rather than a plan to borrow equipment after the boat drifts away. Fia keeps the boat and the group remains at the public jetty.")
     "The staff oars and marker stay inside; a toy turn needs an agreed return within reach." :after #("compare-water") :pattern "ask ?thing about the oar stand")
    (Beat "check-rope" "ask-about-rope-shelf" beni.id
     (+ "Beni checks the Rope Shelf stock slip inside; it lists " (str (get slip.fields "count")) " items and stays on its shelf. Rami asks to tie a real workshop rope to the boat. Beni says the rope is for work and the children can make a short basin turn without it. Fia agrees not to borrow the rope; they leave the staff door and stock available for the next job.")
     "The staff rope and stock slip remain inside; the basin test needs no workshop rope." :after #("compare-water") :pattern "ask ?thing about the rope shelf")
    (Beat "check-keel" "ask-about-keel-bay" beni.id
     "Beni points to the Keel Bay marker through the staff doorway. It belongs to the workshop and remains on its shelf. Fia asks if she can leave her boat there while deciding. Beni offers a separate box at the public side instead; a personal toy should not be mixed into a staff work area. Fia puts the boat in the box herself and can take it out again when she chooses."
     "Fia can keep her personal boat in a separate box, not in the staff work bay." :after #("compare-water") :reveal #(#(box jetty.id) #(boat.id box)) :pattern "ask ?thing about keel bay")
    (Beat "agree-loan" "agree-on-one-turn" fia.id
     "Rami asks Fia if he may use her boat for one basin turn. She says yes, if he stops it at the near side and returns it directly to her hand. He repeats the place and asks what happens if she wants it back sooner. ‘I'll say stop, and you stop,’ she says. Beni confirms he can steady the tray without holding the boat. Fia's agreement is for this one basin turn, not a loan of the boat for the day."
     "Fia agrees to one basin turn for Rami with a direct return and an early stop on request." :after #("compare-water") :pattern "agree on one turn with ?thing")
    (Beat "practice-return" "practice-the-return" rami.id
     "Rami practices with an empty paper shape first. He moves it across the basin and stops at the near side when Fia says ‘stop.’ He places it in her open hand rather than setting it on the wet edge. Fia asks him to wait until her hand is ready before releasing it. They repeat the handoff once. Beni keeps the tray still and the public path open."
     "Rami practices stopping and returning a separate paper shape directly to Fia's ready hand." :after #("agree-loan") :pattern "practice the return with ?thing")
    (Beat "prepare-box" "prepare-a-boat-box" fia.id
     "Fia checks a separate box for her boat. It fits without pressing on the top, and she can close it herself. Rami asks whether he may carry the box. Fia says she wants to carry the boat; he can carry the empty tray for Beni. They agree that helping does not require taking the object from its owner. The workshop's bench key stays on its staff hook."
     "Fia chooses to carry her own boxed boat while Rami may carry the separate tray." :after #("compare-water") :reveal #(#(box jetty.id)) :pattern "prepare a boat box with ?thing")
    (Beat "discuss-return" "discuss-the-return" fia.id
     "Fia compares the choices. Rami can have one agreed basin turn and return the boat directly; she can box it and wait for another day; or she can carry it home while Rami helps with the empty tray. Beni says neither basin observation nor two looks at the water promise what an open-water launch would do next. Fia chooses what happens to her own boat."
     "Fia chooses a timed basin turn, a later water look, or a shared carry without a launch." :after #("compare-water") :pattern "discuss the return with ?thing")
    (Beat "basin-return" "give-rami-a-basin-turn" fia.id
     "Fia gives Rami the boat for the agreed basin turn. Beni steadies the separate tray. Rami moves the boat gently to the near side, stops when Fia says ‘stop,’ and waits for her open hand before releasing it. Fia takes the boat back. The turn does not extend to open water or the rest of the day, and the staff rope, oars, and bench key remain inside."
     "Rami uses the boat for one agreed basin turn and returns it directly to Fia." :after #("discuss-return" "practice-return") :group "boat-result" :reveal #(#(boat.id fia.id) #(fia.id jetty.id) #(rami.id jetty.id)) :pattern "give rami a basin turn with ?thing")
    (Beat "watch-and-wait" "save-boat-for-later" fia.id
     "Fia puts her boat in the separate box and closes it herself. She checks the fixed mark one more time; the water moves over it differently again. ‘I want another day for the jetty,’ she says. Rami accepts that waiting is not a promise that the next day will be calm. Beni will return the empty basin and tray; Fia keeps her boxed boat."
     "Fia keeps the boat boxed and chooses another day for a water look." :after #("discuss-return" "prepare-box") :group "boat-result" :reveal #(#(boat.id box) #(box fia.id) #(basin jetty.id)) :pattern "save the boat for later with ?thing")
    (Beat "carry-together" "carry-home-together" fia.id
     "Fia puts her boat in the box and carries it herself. Rami carries Beni's empty tray as far as the staff door with Beni's permission, then gives it back. They return along Kingfisher Way without putting the toy in open water. The workroom key and markers stay in place, and the box reaches the family home with its owner."
     "Fia carries her boxed boat home while Rami returns the separate tray to Beni." :after #("discuss-return" "prepare-box") :group "boat-result" :reveal #(#(boat.id box) #(box fia.id) #(tray workshop.id) #(fia.id home.id) #(rami.id home.id)) :pattern "carry home together with ?thing"))
  :rooms [way.id home.id workshop.id jetty.id ropes.id oars.id keel.id] :closed [home.id workshop.id ropes.id oars.id keel.id]
  :cast {fia.id way.id rami.id way.id beni.id way.id}
  :props {boat.id way.id marker.id None slip.id None oar-marker.id None keel-marker.id None key.id None basin None tray None float-mark None box None card None}
  :local {basin (Entity "feature" "the separate basin" #("basin") "A small basin on the tray stops a short toy-boat turn.") tray (Entity "feature" "the public test tray" #("tray") "Beni brings a separate tray to the jetty side.") float-mark (Entity "feature" "the fixed water mark" #("water mark") "The same fixed mark can be checked at two moments.") box (Entity "feature" "Fia's boat box" #("box") "A separate box holds Fia's boat without pressing its top.") card (Entity "item" "the two looks card" #("card") "A card distinguishes two observations from a promise about the next one.")}
  :fixtures [boat.id marker.id slip.id oar-marker.id keel-marker.id key.id card] :open-holders {box "in" tray "on"}
  :aliases {fia.id #("fia") rami.id #("rami") beni.id #("beni") boat.id #("toy boat") marker.id #("jetty marker") slip.id #("rope slip") oar-marker.id #("oar marker") keel-marker.id #("keel marker") key.id #("bench key")}
  :answers {"where does the boat return" result-answer "what did fia check first" choice-answer "what did the water views show" water-answer "where is fia's toy boat" (fn [w] (at-item w boat.id)) "where is the workshop key" (fn [w] (at-item w key.id))}
  :village v))
(defclass BoatReturn [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (= beat.id "compare-water") (not (or (in "basin-after-water" self.story) (in "water-after-basin" self.story)))) "Choose and complete both first observations before comparing the water.")))
 (defn toward-beat [self id]
  (if (and (= id "compare-water") (not (or (in "basin-after-water" self.story) (in "water-after-basin" self.story))))
   (self.toward-beat (if (in "choose-basin" self.story) "water-after-basin" "basin-after-water")) (.toward-beat (super) id))))
(setv story-type BoatReturn entry-room way.id anchor-facts #("fia-saab-toy-boat" "fia-saab" "rami-saab" "beni-saab" "leat-boat-workshop" "leat-boat-workshop-short-jetty-location-marker" "leat-boat-workshop-rope-shelf-stock-slip" "leat-boat-workshop-oar-stand-location-marker" "leat-boat-workshop-keel-bay-location-marker" "leat-boat-workshop-kit-bench-key"))
(setv walkthroughs {"basin-return" #("Ask Fia Saab about the boat." "Ask Beni Saab about the jetty." "Go to Short Jetty." "Check the jetty marker by Short Jetty location marker." "Choose water first with Fia Saab." "Watch the water first with Fia Saab." "Test the basin after water with Fia Saab." "Compare the water views with Rami Saab." "Discuss the return with Fia Saab." "Agree on one turn with Fia Saab." "Practice the return with Rami Saab." "Give rami a basin turn with Fia Saab.")
 "watch-and-wait" #("Ask Fia Saab about the boat." "Ask Beni Saab about the jetty." "Go to Short Jetty." "Check the jetty marker by Short Jetty location marker." "Choose water first with Fia Saab." "Watch the water first with Fia Saab." "Test the basin after water with Fia Saab." "Compare the water views with Rami Saab." "Discuss the return with Fia Saab." "Prepare a boat box with Fia Saab." "Save the boat for later with Fia Saab.")
 "carry-together" #("Ask Fia Saab about the boat." "Ask Beni Saab about the jetty." "Go to Short Jetty." "Check the jetty marker by Short Jetty location marker." "Choose water first with Fia Saab." "Watch the water first with Fia Saab." "Test the basin after water with Fia Saab." "Compare the water views with Rami Saab." "Discuss the return with Fia Saab." "Prepare a boat box with Fia Saab." "Carry home together with Fia Saab.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

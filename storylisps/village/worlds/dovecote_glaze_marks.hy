"Jo chooses which practice mark to keep while cleaning a tile."
(import sys)
(import storylisps.adventures.runtime [Beat Entity RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) sink (v.fact "pear-tree-kiln-glaze-sink") marker (v.fact "pear-tree-kiln-glaze-sink-location-marker") kiln (v.one sink.id "building") road (v.one kiln.id "street") hamid (v.fact "hamid-reed") jo (v.fact "jo-reed") tari (v.fact "tari-okoro") table "glaze-mark-table" tile "glaze-practice-tile" front "glaze-first-face" back "glaze-second-face" cross "glaze-cross-mark" line "glaze-line-mark" cloth "glaze-clean-cloth" cup "glaze-rinse-cup" water "glaze-rinse-water" rest "glaze-tile-rest" tray "glaze-cloth-tray" note "glaze-mark-note")
(assert (= (get sink.fields "access") "staff"))
(assert (= (get kiln.fields "access") "staff"))
(assert (= (marker.one "owner") kiln.id))
(assert (= (marker.one "kept-at") sink.id))
(assert (marker.allowed? "shift" hamid.id))
(assert (kiln.allowed? "manage" hamid.id))
(assert (in jo.id (hamid.targets "child")))
(assert (in tari.id (kiln.targets "workers")))
(setv entry-room road.id anchor-facts #("pear-tree-kiln-glaze-sink" "pear-tree-kiln-glaze-sink-location-marker" "pear-tree-kiln" "church-spinney" "hamid-reed" "jo-reed" "tari-okoro"))
(defn mark-answer [w] (cond (in "keep-cross-clean" w.story) "Jo wiped the line from the second face; the cross remains on the first face." (in "keep-line-clean" w.story) "Jo wiped the cross from the first face; the line remains on the second face." (in "keep-cross" w.story) "Jo chose to keep the cross and clean the line, but has not wiped it yet." (in "keep-line" w.story) "Jo chose to keep the line and clean the cross, but has not wiped it yet." (in "hear-marks" w.story) "The practice tile has a cross on one face and a line on the other." True "Jo has not yet shown the practice marks."))
(defn stage-answer [w] (cond (or (in "cross-return" w.story) (in "line-return" w.story)) "Jo finished the clean and separate rinse, and the tile is back at its rest place." (or (in "cross-rinse" w.story) (in "line-rinse" w.story)) "Jo rinsed the cleaned face with water from the separate cup; the tile is still at the sink." (or (in "keep-cross-clean" w.story) (in "keep-line-clean" w.story)) "Jo wiped the chosen face; the separate rinse has not happened yet." True "Jo has not yet wiped a chosen face or rinsed it."))
(setv story-type (connected-story "One Mark for Tomorrow" road.id
 "At Pear Tree Kiln, Jo has a practice tile with a cross on one face and a line on the other. They want a clean face for a new practice while keeping one mark for reference. Hamid invites a supervised visit to the staff Glaze Sink. Jo chooses which mark to keep, wipes the other face, then rinses that cleaned face with water from a separate cup."
 "Inspect both marks, follow Jo's choice and keep the clean and rinse steps separate."
 {"cross-end" #("cross-kept-line-cleaned" "Jo keeps the cross and cleans the line face.") "line-end" #("line-kept-cross-cleaned" "Jo keeps the line and cleans the cross face.")}
 #((Beat "invite" "invite" hamid.id
 "On Church Spinney, Hamid says Jo has a practice tile to prepare at the staff Glaze Sink. Jo wants to keep one of its two marks for another day. Hamid manages Pear Tree Kiln and invites you in with him for this supervised visit. Tari will help Jo keep the cleaning and rinse steps apart."
 "Hamid invited you for a supervised sink visit." :reveal #(#(hamid.id kiln.id) #(jo.id kiln.id) #(tari.id kiln.id) #(table kiln.id) #(rest table) #(tray table) #(tile rest) #(front tile) #(back tile) #(cross front) #(line back) #(cloth tray) #(cup tray) #(water cup)) :pattern "ask ?thing about the practice marks")
 (Beat "hear-marks" "hear-marks" jo.id
 "Inside, Jo shows the practice tile at its rest place. A cross is on one face and a line is on the other. 'I want one clean face for a new mark, but I would like to keep one of these,' they say. Tari asks Jo to choose which face to clean before anyone wets it."
 "Jo showed the cross and line on separate faces." :after #("invite") :pattern "ask ?thing about the two marks")
 (Beat "hear-stages" "hear-stages" tari.id
 "Tari points to the damp cleaning cloth and the separate cup of clean rinse water. First Jo will wipe the chosen water-based practice mark from its face at the Glaze Sink. Then Jo will rinse that same face with the cup. The other face will remain away from the water and keep its mark."
 "Tari explained a wipe followed by a separate rinse." :after #("hear-marks") :pattern "ask ?thing about the clean and rinse")
 (Beat "ask-plans" "ask-plans" jo.id
 "Jo compares the marks. The cross will remind them how its two lines meet; the single line will remind them of its long edge. They have room to keep one face unchanged and clean the other for a new practice. Hamid says the tile belongs to Jo for this exercise, so Jo chooses."
 "Jo considered which practice mark to keep." :after #("hear-stages") :pattern "ask ?thing about keeping a mark")
 (Beat "keep-cross" "choose-cross" jo.id
 "Jo chooses to keep the cross and clean the line face. They lift the tile to the Glaze Sink with the line facing up and the cross away from the water. Both marks are still on the tile; choosing has not wiped or rinsed either face."
 "Jo chose to keep the cross." :after #("ask-plans") :group "plan" :reveal #(#(tile sink.id)) :pattern "keep the cross with ?thing")
 (Beat "keep-cross-clean" "clean-line" jo.id
 "Jo wipes the line face with the damp cloth. The water-based line comes away; the cross on the other face remains. Jo leaves the tile at the sink and puts the cloth back in its tray. The separate clean-water rinse has not yet happened."
 "Jo cleaned the line from the chosen face." :after #("keep-cross") :reveal #(#(line None)) :pattern "wipe the line face with ?thing")
 (Beat "cross-rinse" "rinse-line" tari.id
 "Tari pours clean water from the separate cup over the face Jo wiped. Jo keeps the cross face away from the rinse. The cleaned face is rinsed and the cup is empty; the tile remains at the sink for a separate return step."
 "Tari rinsed the cleaned line face." :after #("keep-cross-clean") :reveal #(#(water None) #(cup sink.id)) :pattern "rinse the line face with ?thing")
 (Beat "cross-return" "return-cross" jo.id
 "Jo returns the practice tile to its table rest. The cross remains on one face and the other face is clean after the wipe and rinse. Tari sets the empty cup back in the tray. Jo has not added a new mark yet."
 "Jo returned the tile with its cross kept." :after #("cross-rinse") :reveal #(#(tile rest) #(cup tray)) :pattern "return the cross tile with ?thing")
 (Beat "cross-end" "finish-cross" hamid.id
 "Hamid writes that Jo kept the cross and cleaned and rinsed the other face. Jo says the crossing lines are the part they want to remember. The tile stays at the rest place; the Glaze Sink marker remains at the staff sink."
 "Jo kept the cross and prepared the other face." :after #("cross-return") :reveal #(#(note table)) :pattern "finish the cross choice with ?thing")
 (Beat "keep-line" "choose-line" jo.id
 "Jo chooses to keep the line and clean the cross face. They lift the tile to the Glaze Sink with the cross facing up and the line away from the water. Both marks are still on the tile; choosing has not wiped or rinsed either face."
 "Jo chose to keep the line." :after #("ask-plans") :group "plan" :reveal #(#(tile sink.id)) :pattern "keep the line with ?thing")
 (Beat "keep-line-clean" "clean-cross" jo.id
 "Jo wipes the cross face with the damp cloth. The water-based cross comes away; the line on the other face remains. Jo leaves the tile at the sink and puts the cloth back in its tray. The separate clean-water rinse has not yet happened."
 "Jo cleaned the cross from the chosen face." :after #("keep-line") :reveal #(#(cross None)) :pattern "wipe the cross face with ?thing")
 (Beat "line-rinse" "rinse-cross" tari.id
 "Tari pours clean water from the separate cup over the face Jo wiped. Jo keeps the line face away from the rinse. The cleaned face is rinsed and the cup is empty; the tile remains at the sink for a separate return step."
 "Tari rinsed the cleaned cross face." :after #("keep-line-clean") :reveal #(#(water None) #(cup sink.id)) :pattern "rinse the cross face with ?thing")
 (Beat "line-return" "return-line" jo.id
 "Jo returns the practice tile to its table rest. The line remains on one face and the other face is clean after the wipe and rinse. Tari sets the empty cup back in the tray. Jo has not added a new mark yet."
 "Jo returned the tile with its line kept." :after #("line-rinse") :reveal #(#(tile rest) #(cup tray)) :pattern "return the line tile with ?thing")
 (Beat "line-end" "finish-line" hamid.id
 "Hamid writes that Jo kept the line and cleaned and rinsed the other face. Jo says the long edge is the part they want to remember. The tile stays at the rest place; the Glaze Sink marker remains at the staff sink."
 "Jo kept the line and prepared the other face." :after #("line-return") :reveal #(#(note table)) :pattern "finish the line choice with ?thing")
 (Beat "detail-sink" "detail-sink" hamid.id "Hamid manages the staff Pear Tree Kiln. The Glaze Sink is inside the staff room. He invited you for this supervised visit; Jo and Tari do the work, and the sink remains the kiln's place. When you leave, another visit needs another invitation." "Hamid described the staff sink and visit." :after #("ask-plans") :pattern "ask ?thing about the glaze sink")
 (Beat "detail-marker" "detail-marker" hamid.id "The Glaze Sink location marker belongs to the kiln and is kept at the sink. Hamid may shift, take or lend it for kiln work, but has not offered it here. The practice tile, cloth and cup are separate things; the marker stays at the sink." "Hamid described the sink marker." :after #("ask-plans") :pattern "ask ?thing about the sink marker")
 (Beat "detail-tile" "detail-tile" jo.id "Jo says the practice tile is theirs for this exercise. It has one mark on each face, so they can clean one and keep the other. Jo handles the tile and chooses which mark matters for the next practice. The visitor has not been offered the tile to take." "Jo described the practice tile." :after #("ask-plans") :pattern "ask ?thing about the tile")
 (Beat "detail-cross" "detail-cross" jo.id "Jo remembers the cross on the first face. They like the way its two lines meet. Keeping it means cleaning the line on the other face; cleaning it means preserving the single line instead. Jo wanted to decide before touching either mark with the cloth." "Jo described the cross." :after #("ask-plans") :pattern "ask ?thing about the cross")
 (Beat "detail-line" "detail-line" jo.id "Jo remembers the single line on the second face. They like its long edge. Keeping it means cleaning the cross on the other face; cleaning it means preserving the cross instead. The two marks are on separate faces of the same practice tile." "Jo described the line." :after #("ask-plans") :pattern "ask ?thing about the line")
 (Beat "detail-cloth" "detail-cloth" tari.id "Tari shows the damp cleaning cloth in its own tray. Jo can wipe the chosen water-based practice mark with it at the sink. The cloth is for the first cleaning step; the separate cup is for a later rinse of the cleaned face." "Tari described the cloth." :after #("ask-plans") :pattern "ask ?thing about the cleaning cloth")
 (Beat "detail-cup" "detail-cup" tari.id "Tari points to the separate cup of clean rinse water. The cup is not the cloth and the rinse comes after Jo wipes the chosen face. Tari pours only over that face while Jo keeps the chosen mark away from the water." "Tari described the rinse cup." :after #("ask-plans") :pattern "ask ?thing about the rinse cup")
 (Beat "detail-return" "detail-return" hamid.id "Hamid points to the table rest. After the wipe and rinse, Jo can return the tile there for a later practice. The cup can go back to its tray empty. A clean face is a place for a new mark, not a claim that a new mark has already been made." "Hamid described the rest place." :after #("ask-plans") :pattern "ask ?thing about the tile rest")
 (Beat "detail-choice" "detail-choice" tari.id "Tari compares the plans. Keeping the cross leaves its two meeting lines for Jo and makes the single-line face available for a new mark. Keeping the line saves that edge and makes the cross face available. Either plan deliberately removes one practice mark." "Tari compared the two choices." :after #("ask-plans") :pattern "ask ?thing what the choices change")
 (Beat "detail-water" "detail-water" tari.id "Tari says these are Jo's water-based practice marks on a practice tile. The cloth removes the chosen mark, and the separate cup rinses the cleaned face. The group is describing this exercise, not making a rule about every mark or surface at the kiln." "Tari described this practice." :after #("ask-plans") :pattern "ask ?thing about the practice water")
 (Beat "detail-note" "detail-note" hamid.id "Hamid can write which mark Jo kept after the wipe and rinse. The note should name the two actual steps and the face that remains marked. It should not say a new mark has been made when Jo has only prepared a clean face." "Hamid described the note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-visit" "detail-visit" hamid.id "Hamid says this staff room is not open for general entry. He invited you for one supervised visit with the group. Once you leave, that visit is over; another entry needs a new invitation. The sink and its marker belong to the kiln." "Hamid described the one visit." :after #("ask-plans") :pattern "ask ?thing about the visit")
 ) :rooms [road.id kiln.id] :cast {hamid.id road.id jo.id road.id tari.id road.id} :props {sink.id kiln.id marker.id sink.id table None rest None tray None tile None front None back None cross None line None cloth None cup None water None note None}
 :local {sink.id (Entity "feature" "the Glaze Sink" #("glaze sink" "sink") "The kiln's staff sink for this supervised practice.") table (Entity "feature" "the practice tile table" #("tile table" "table") "A table with a rest place for Jo's tile.") rest (Entity "feature" "the tile rest place" #("tile rest" "rest place") "The table place for the practice tile.") tray (Entity "feature" "the cleaning tray" #("cleaning tray" "tray") "A tray for the cleaning cloth and rinse cup.") tile (Entity "feature" "Jo's practice tile" #("practice tile" "tile") "Jo's tile has a separate face for each practice mark.") front (Entity "feature" "the first tile face" #("first face") "One face of Jo's practice tile.") back (Entity "feature" "the second tile face" #("second face") "The other face of Jo's practice tile.") cross (Entity "feature" "the cross practice mark" #("cross mark" "cross") "Jo's cross of two meeting lines.") line (Entity "feature" "the line practice mark" #("line mark" "line") "Jo's separate single line.") cloth (Entity "feature" "the damp cleaning cloth" #("cleaning cloth" "cloth") "A damp cloth for wiping the chosen practice face.") cup (Entity "feature" "the clean rinse cup" #("rinse cup" "cup") "A separate cup for the rinse step.") water (Entity "feature" "the clean rinse water" #("rinse water") "Clean water in the separate rinse cup.") note (Entity "feature" "the practice mark note" #("mark note" "note") "Hamid's note of the kept mark and cleaning steps.")}
 :fixtures [sink.id marker.id table rest tray tile front back cross line cloth cup water note] :open-holders {sink.id "in" table "on" rest "on" tray "in" tile "on" front "on" back "on" cup "in"} :aliases {hamid.id #("hamid") jo.id #("jo") tari.id #("tari")}
 :answers {"which practice mark remains" mark-answer "what happened at the glaze sink" stage-answer "where is the practice tile" (fn [w] (at-item w tile)) "where is the rinse cup" (fn [w] (at-item w cup)) "where is the sink marker" (fn [w] (at-item w marker.id))} :village v))
(defclass GlazeMarks [story-type]
 (defn before-travel [self room]
  (when (and (= room kiln.id) (not (in "invite" self.story))) (raise (RuleError "This is a staff room. Ask Hamid before entering.")))
  (when (and (= room kiln.id) (in kiln.id self.visited)) (raise (RuleError "That supervised visit ended when you left. Ask Hamid for another visit another day.")))
  (.before-travel (super) room))
 (defn description [self item]
  (cond (and (= item tile) (in "keep-cross-clean" self.story)) "Jo's tile keeps the cross; the line has been wiped from the other face."
        (and (= item tile) (in "keep-line-clean" self.story)) "Jo's tile keeps the line; the cross has been wiped from the other face."
        (and (= item cup) (or (in "cross-rinse" self.story) (in "line-rinse" self.story))) "The separate rinse cup is empty after the rinse."
        (and (= item note) (in "cross-end" self.story)) "Jo kept the cross and wiped and rinsed the other face."
        (and (= item note) (in "line-end" self.story)) "Jo kept the line and wiped and rinsed the other face."
        True (.description (super) item))))
(setv story-type GlazeMarks)
(setv walkthroughs {"cross-end" #("ask hamid about the practice marks" "go to pear tree kiln" "ask jo about the two marks" "ask tari about the clean and rinse" "ask jo about keeping a mark" "keep the cross with jo" "wipe the line face with jo" "rinse the line face with tari" "return the cross tile with jo" "finish the cross choice with hamid") "line-end" #("ask hamid about the practice marks" "go to pear tree kiln" "ask jo about the two marks" "ask tari about the clean and rinse" "ask jo about keeping a mark" "keep the line with jo" "wipe the cross face with jo" "rinse the cross face with tari" "return the line tile with jo" "finish the line choice with hamid")})
(setv optional-walkthroughs {"line-end" #("ask hamid about the practice marks" "go to pear tree kiln" "ask jo about the two marks" "ask tari about the clean and rinse" "ask jo about keeping a mark" "ask hamid about the glaze sink" "ask hamid about the sink marker" "ask jo about the tile" "ask jo about the cross" "ask jo about the line" "ask tari about the cleaning cloth" "ask tari about the rinse cup" "ask hamid about the tile rest" "ask tari what the choices change" "ask tari about the practice water" "ask hamid about the note" "ask hamid about the visit" "keep the line with jo" "wipe the cross face with jo" "rinse the cross face with tari" "return the line tile with jo" "finish the line choice with hamid")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

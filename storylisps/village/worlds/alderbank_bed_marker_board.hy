"A Place for the Bed Marker"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) marker (v.fact "bed-three-marker") bed (v.one marker.id "kept-at") shed (v.one marker.id "owner") road (v.one bed.id "street") salim (v.one shed.id "stewards") ada (v.fact "ada-firth") mei (v.fact "mei-vale") near "bed-marker-near" far "bed-marker-far" ledge "bed-marker-ledge" bench "bed-marker-bench" board "bed-marker-board" note "bed-marker-choice-card")
(assert (= "public" (get bed.fields "access"))) (assert (= "staff" (get shed.fields "access"))) (assert (shed.allowed? "manage" salim.id)) (assert (marker.allowed? "shift" salim.id)) (assert (not (marker.allowed? "take" mei.id))) (assert (= bed.id (get (v.initial-placement marker.id) 0)))
(defn marker-answer [w] (cond (= (.get w.positions marker.id) far) "Salim moved the shed marker to the far end of Bed Three." (= (.get w.positions marker.id) near) "The shed marker is at the near end of Bed Three." True "The shed marker is at Bed Three; the group has not set out the two ends."))
(defn board-answer [w] (cond (= (.get w.positions board) near) "Ada's drawing board is at the near end of Bed Three." (= (.get w.positions board) ledge) "Ada's drawing board is on the dry ledge." (= (.get w.positions board) bench) "Ada's drawing board is on the bench rest." True "Ada has not yet set out the board."))
(defn ledge-answer [w] (if (= (.get w.positions board) ledge) "Ada's drawing board occupies the dry ledge." "The dry ledge is clear of Ada's board."))
(defn note-answer [w] (cond (in "set-near" w.story) "The choice card says MARKER FAR; BOARD NEAR." (in "set-ledge" w.story) "The choice card says MARKER NEAR; BOARD ON LEDGE." (in "prepare" w.story) "The choice card is blank." True "The choice card has not been set out."))
(setv base (connected-story "A Place for the Bed Marker" road.id
 "Ada wants to display a garden drawing at public Bed Three. Her board covers the bed marker at one end. Salim may move the shed marker to the other end or leave it in place while Ada uses the covered dry ledge. Mei helps check the actual places before they agree."
 "Test the board, keep the bed marker visible, and agree where both objects stay."
 {"finish-far" #("finish-far" "The marker moves to the far end and the drawing board stands near.") "finish-near" #("finish-near" "The marker stays near and the drawing board occupies the dry ledge.")}
 #(
 (Beat "ask-salim" "ask-salim" salim.id
  "Salim looks after the staff garden shed and its marker for public Bed Three. He can shift the marker within the bed, but the visitor may not take it. Ada and Mei want to set out a small board for their garden drawing. They need to keep the marker marking the bed and leave the public path clear."
  "Salim looks after the staff garden shed and its marker for public Bed Three." :pattern "ask ?thing about the bed marker")
 (Beat "ask-ada" "ask-ada" ada.id
  "Ada wants to leave a board with a garden drawing where another visitor can see it. She would like the covered dry ledge free for Mei’s things if possible. A place beside the bed could hold the board, but Ada notices that the bed marker is at that end. She asks to test the actual board before deciding."
  "Ada wants to leave a board with a garden drawing where another visitor can see it." :pattern "ask ?thing about the drawing board" :after #("ask-salim"))
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei knows the bed marker at its usual near end and would prefer it not to disappear behind a board. She is willing to use the dry ledge for the board if the marker stays at the near end. Salim says the marker could also stand at the far end of the same bed, if the group checks the path and his move."
  "Mei knows the bed marker at its usual near end and would prefer it not to disappear behind a board." :pattern "ask ?thing about the marker place" :after #("ask-ada"))
 (Beat "visit" "visit" salim.id
  "Salim leads everyone to public Garden Bed Three on Alder Close. The garden shed is staff space and the visitor remains outside. Ada carries her drawing board. Salim points to the shed’s actual bed marker at the near end; Mei points to a separate far end and the covered dry ledge."
  "Salim leads everyone to public Garden Bed Three on Alder Close." :pattern "visit bed three with ?thing" :after #("ask-mei") :reveal #(#(salim.id bed.id) #(ada.id bed.id) #(mei.id bed.id)))
 (Beat "prepare" "prepare" ada.id
  "Ada sets her drawing board on a separate bench-side rest at the bed. Salim shows the marker at the near end, and Mei sets a blank choice card beside the bench. The far bed end and dry ledge are empty. The marker identifies the whole bed, not a particular seed or plant."
  "Ada sets her drawing board on a separate bench-side rest at the bed." :pattern "set out the board places with ?thing" :after #("visit") :reveal #(#(near bed.id) #(far bed.id) #(ledge bed.id) #(bench bed.id) #(marker.id near) #(board bench) #(note bench)))
 (Beat "check-marker" "check-marker" salim.id
  "Salim points to the shed marker at the near end of Bed Three. He says it belongs to the garden shed, and he may shift it along this same bed. The visitor has no permission to take it. Mei asks him to tell them before moving it, so she can follow the change."
  "Salim points to the shed marker at the near end of Bed Three." :pattern "check the bed marker with ?thing" :after #("prepare"))
 (Beat "try-board" "try-board" ada.id
  "Ada moves the actual board from the bench rest to the near end. From the path the board covers the marker at that place. Mei points to the board and says the marker is still behind it; covering it has not moved it. They will not leave that arrangement as the final display."
  "Ada moves the actual board from the bench rest to the near end." :pattern "try the board at the near end with ?thing" :after #("check-marker") :reveal #(#(board near)))
 (Beat "clear-board" "clear-board" ada.id
  "Ada lifts the actual board back to the bench rest. The marker is visible again at its near end. Nothing was planted or moved in the bed. Salim asks the group to compare the far marker place with the dry ledge before choosing a final arrangement."
  "Ada lifts the actual board back to the bench rest." :pattern "clear the marker with ?thing" :after #("try-board") :reveal #(#(board bench)))
 (Beat "check-far" "check-far" salim.id
  "Salim checks the far end of the same bed and its edge beside the public path. He says the marker can stand there without leaving the bed or obstructing the path. He has not moved it yet. Ada can then use the near end for her board if Mei agrees."
  "Salim checks the far end of the same bed and its edge beside the public path." :pattern "check the far end with ?thing" :after #("clear-board"))
 (Beat "check-ledge" "check-ledge" mei.id
  "Mei checks that the separate covered dry ledge is clear for Ada’s small board. The board would not cover the marker from there, and the marker could stay at the near end. The ledge would be occupied by the board rather than free for another item. The board is still on the bench rest."
  "Mei checks that the separate covered dry ledge is clear for Ada’s small board." :pattern "check the dry ledge with ?thing" :after #("check-far"))
 (Beat "discuss" "discuss" salim.id
  "Salim compares the actual choices. He can shift the shed marker to the far end of Bed Three and Ada can put her board at the near end, leaving the dry ledge clear. Or the marker can stay near and Ada can place the board on the ledge. Both leave the public path clear and keep the marker at this bed."
  "Salim compares the actual choices." :pattern "discuss the two places with ?thing" :after #("check-ledge"))
 (Beat "choose-far" "choose-far" mei.id
  "Mei agrees that Salim may shift the marker to the far end of the same bed. Ada will place the board at the near end after he has moved the marker. Nothing has moved yet. Mei asks Salim to show her the marker in its new place before the drawing is set out."
  "Mei agrees that Salim may shift the marker to the far end of the same bed." :pattern "choose the far marker place with ?thing" :after #("discuss") :group "choice")
 (Beat "move-marker" "move-marker" salim.id
  "Salim moves the actual shed marker from the near end to the far end of Bed Three. Mei follows the move and confirms that it still identifies this bed. The near end is now clear for Ada’s board. The dry ledge remains empty and the visitor has not taken the marker."
  "Salim moves the actual shed marker from the near end to the far end of Bed Three." :pattern "move the marker to the far end with ?thing" :after #("choose-far") :reveal #(#(marker.id far)))
 (Beat "set-near" "set-near" ada.id
  "Ada moves the actual board from the bench rest to the cleared near end. Salim checks that the board does not cover the marker at the far end. Mei writes MARKER FAR; BOARD NEAR on the separate choice card. The dry ledge remains empty and the path is clear."
  "Ada moves the actual board from the bench rest to the cleared near end." :pattern "set the board at the near end with ?thing" :after #("move-marker") :reveal #(#(board near)))
 (Beat "finish-far" "finish-far" mei.id
  "Mei checks the marker at the far end and Ada’s board at the near end of the same bed. The choice card records those positions, and the dry ledge remains clear. Salim has shifted the shed marker within Bed Three; nobody has taken it away."
  "Mei checks the marker at the far end and Ada’s board at the near end of the same bed." :pattern "finish the far marker plan with ?thing" :after #("set-near") :group "ending")
 (Beat "choose-near" "choose-near" mei.id
  "Mei chooses to keep the marker at the near end and use the dry ledge for Ada’s board. Salim agrees to leave his shed marker where it is. Ada has not yet moved the board from the bench rest, so the ledge is still clear."
  "Mei chooses to keep the marker at the near end and use the dry ledge for Ada’s board." :pattern "choose the near marker place with ?thing" :after #("discuss") :group "choice")
 (Beat "set-ledge" "set-ledge" ada.id
  "Ada moves the actual board from the bench rest onto the separate dry ledge. The marker remains at the near end and is no longer covered by the board. Mei writes MARKER NEAR; BOARD ON LEDGE on the choice card. The board now occupies the ledge."
  "Ada moves the actual board from the bench rest onto the separate dry ledge." :pattern "set the board on the dry ledge with ?thing" :after #("choose-near") :reveal #(#(board ledge)))
 (Beat "check-near" "check-near" salim.id
  "Salim points to the actual marker still at the near end and Ada’s board on the dry ledge. Mei can identify the bed without the board covering the marker. The public path remains clear. The ledge is occupied by the board, not available as empty space."
  "Salim points to the actual marker still at the near end and Ada’s board on the dry ledge." :pattern "check the near marker plan with ?thing" :after #("set-ledge"))
 (Beat "finish-near" "finish-near" mei.id
  "Mei checks the marker at the near end and the board on the dry ledge. The choice card records those positions, and the ledge is occupied. Salim has left the shed marker at Bed Three; nobody has taken it away."
  "Mei checks the marker at the near end and the board on the dry ledge." :pattern "finish the near marker plan with ?thing" :after #("check-near") :group "ending")
 (Beat "ask-marker" "ask-marker" salim.id
  "Salim says the shed marker is at the near end of Bed Three."
  "Salim says the shed marker is at the near end of Bed Three.." :pattern "ask ?thing where the marker is" :after #("prepare"))
 (Beat "ask-board" "ask-board" ada.id
  "Ada says the board is on the bench rest."
  "Ada says the board is on the bench rest.." :pattern "ask ?thing where the board is" :after #("prepare"))
 (Beat "ask-ledge" "ask-ledge" mei.id
  "Mei says the dry ledge is empty."
  "Mei says the dry ledge is empty.." :pattern "ask ?thing about the dry ledge" :after #("prepare"))
 ) :rooms [road.id shed.id bed.id] :closed [shed.id] :cast {salim.id road.id ada.id road.id mei.id road.id} :props {marker.id bed.id near None far None ledge None bench None board None note None}
 :local {near (Entity "feature" "the near bed end" #("near end") "A place at the near end of Bed Three.") far (Entity "feature" "the far bed end" #("far end") "A place at the far end of the same bed.") ledge (Entity "feature" "the covered dry ledge" #("dry ledge" "ledge") "The separate covered dry ledge at Bed Three.") bench (Entity "feature" "the bench rest" #("bench rest") "A separate resting place for the drawing board.") board (Entity "feature" "Ada's drawing board" #("drawing board" "board") "Ada's small board with a garden drawing.") note (Entity "feature" "the bed choice card" #("choice card") "A separate record of the agreed places.")}
 :fixtures [marker.id near far ledge bench board note] :open-holders {near "on" far "on" ledge "on" bench "on"} :aliases {salim.id #("salim") ada.id #("ada") mei.id #("mei") marker.id #("bed marker" "marker")} :answers {"where is the bed marker" marker-answer "where is the drawing board" board-answer "is the dry ledge clear" ledge-answer "what does the choice card say" note-answer} :village v))
(defclass BedMarker [base]
 (defn covered-marker? [self item] (and (= item marker.id) (= (.get self.positions marker.id) near) (= (.get self.positions board) near)))
 (defn here? [self item] (and (not (self.covered-marker? item)) (.here? (super) item)))
 (defn accessible? [self item] (and (not (self.covered-marker? item)) (.accessible? (super) item)))
 (defn beat-blocker [self beat] (or (when (and (= beat.id "move-marker") (not (in "choose-far" self.story))) "Mei and Salim have not agreed to move the marker to the far end.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-marker") (.play-beat (super) (beat._replace :reply (marker-answer self))) (= beat.id "ask-board") (.play-beat (super) (beat._replace :reply (board-answer self))) (= beat.id "ask-ledge") (.play-beat (super) (beat._replace :reply (ledge-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (marker-answer self) (= item board) (board-answer self) (= item ledge) (ledge-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type BedMarker entry-room road.id anchor-facts #("bed-three-marker" "bed-three" "alderbank-garden-shed" "alder-close" "salim-dari" "ada-firth" "mei-vale") walkthroughs {"finish-far" #("ask salim about the bed marker" "ask ada about the drawing board" "ask mei about the marker place" "visit bed three with salim" "go to garden bed three" "set out the board places with ada" "check the bed marker with salim" "try the board at the near end with ada" "clear the marker with ada" "check the far end with salim" "check the dry ledge with mei" "discuss the two places with salim" "choose the far marker place with mei" "move the marker to the far end with salim" "set the board at the near end with ada" "finish the far marker plan with mei") "finish-near" #("ask salim about the bed marker" "ask ada about the drawing board" "ask mei about the marker place" "visit bed three with salim" "go to garden bed three" "set out the board places with ada" "check the bed marker with salim" "try the board at the near end with ada" "clear the marker with ada" "check the far end with salim" "check the dry ledge with mei" "discuss the two places with salim" "choose the near marker place with mei" "set the board on the dry ledge with ada" "check the near marker plan with salim" "finish the near marker plan with mei")})
(setv optional-walkthroughs {"finish-far" #("ask salim about the bed marker" "ask ada about the drawing board" "ask mei about the marker place" "visit bed three with salim" "go to garden bed three" "set out the board places with ada" "ask salim where the marker is" "ask ada where the board is" "ask mei about the dry ledge" "check the bed marker with salim" "try the board at the near end with ada" "clear the marker with ada" "check the far end with salim" "check the dry ledge with mei" "discuss the two places with salim" "choose the far marker place with mei" "move the marker to the far end with salim" "set the board at the near end with ada" "finish the far marker plan with mei")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

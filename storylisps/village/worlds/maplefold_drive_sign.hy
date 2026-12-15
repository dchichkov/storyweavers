"A meeting sign is checked from both sides of Maple Drive."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) drive (v.fact "maple-drive") red (v.fact "red-sill") elm (v.fact "elm-turn") dock (v.fact "dock-end") shop (v.fact "maplefold-menswear") room (v.fact "maple-first-aid-room") sami (v.fact "sami-park") erin (v.fact "erin-muir") ron (v.fact "ron-ford") board "drive-meeting-board" face-a "drive-red-face" face-b "drive-dock-face" front "drive-red-card" back "drive-dock-card" base "drive-board-place" table "drive-sign-table" note "drive-sign-note" mark-a "drive-red-check" mark-b "drive-dock-check" home-card "drive-room-card")
(assert (in red.id (drive.targets "joins")))
(assert (in elm.id (drive.targets "joins")))
(assert (in dock.id (drive.targets "joins")))
(assert (= (shop.one "street") drive.id))
(assert (= (room.one "street") drive.id))
(assert (= (get room.fields "access") "public"))
(assert (room.allowed? "manage" sami.id))
(setv entry-room drive.id anchor-facts #("maple-drive" "red-sill" "elm-turn" "dock-end" "maplefold-menswear" "maple-first-aid-room" "sami-park" "erin-muir" "ron-ford"))
(setv copy-here "taos-join-copy-here" elm-view "drive-elm-view" elm-stand "drive-elm-stand" elm-sign "drive-elm-notice")
(defn test-answer [w] (cond (in "check-two" w.story) "The Dock End face was blank at first. After Erin added the second card, Ron read the room name from both checked places." (in "checked-dock" w.story) "From the Red Sill side, Ron read the room name; from the Dock End side, the board had no room name yet." (in "checked-red" w.story) "Ron read the room name from the Red Sill side; the Dock End side has not yet been checked." True "Ron has not yet checked either side of the meeting board."))
(defn plan-answer [w] (cond (in "two-choice" w.story) "The group chose to add a room card to the blank side and check both sides again." (in "room-choice" w.story) "The group chose to take the board to the public room; Ron will tell people at the checked street side." True "The group has not yet chosen what to do about the blank side."))
(defn elm-answer [w]
 (cond
  (in "finish-elm" w.story) "Ron could read the separate notice from Elm Turn. He could see only the edge of the original board from there."
  (in "place-elm-notice" w.story) "Erin put a separate notice by the Elm Turn join. Ron has not yet read it from his check place."
  (in "check-elm-edge" w.story) "Ron saw only the edge of the original board from Elm Turn. He could not read the room name there."
  (in "walk-elm" w.story) "Ron is at the checked join with Elm Turn. He has not yet looked at the board from there."
  True "Ron has not checked the Elm Turn approach."))
(setv story-type (connected-story "Both Sides of Maple Drive" drive.id
 "Erin wants a small meeting notice visible to people approaching on Maple Drive. The drive joins Red Sill, Elm Turn and Dock End. A board at a checked place has the public First Aid Room's name on one face. Ron and Sami test the two opposite faces: one can be read from the Red Sill side, while the Dock End side is blank. They can add and check a second card or move the board to the public room and explain the change to people on the street."
 "Check both actual faces, then choose a two-sided notice or a room meeting with a spoken explanation."
 {"two-end" #("both-faces-named" "Both checked faces name the public room.") "room-end" #("board-at-room" "The board is at the public room and Ron explains the change.")}
 #((Beat "heard" "ask-board" erin.id
 "On Maple Drive, Erin says a small group plans to meet at the public First Aid Room. Ron worries that someone approaching from the other direction might see a blank side of the board. Sami tends the room and agrees to check the notice with him before anyone assumes it can be read both ways."
 "Erin offered a board and Ron asked for a two-side check." :reveal #(#(board base) #(base drive.id) #(face-a board) #(face-b board) #(front face-a) #(table drive.id) #("drive-red-view" drive.id) #("drive-dock-view" drive.id)) :pattern "ask ?thing about the meeting board")
 (Beat "hear-ron" "ask-ron" ron.id
 "Ron points toward the Red Sill join and the Dock End join. The drive also joins Elm Turn, but this test will check just two opposite approaches to the board. Sami agrees the board's street place leaves the public path clear. The room name is on the face toward Red Sill; the other face needs a look."
 "Ron identified two sides to check, without claiming every approach." :after #("heard") :pattern "ask ?thing about the board sides")
 (Beat "walk-red" "walk-red" ron.id
 "Ron walks to a short check place toward the Red Sill side and turns toward the board. Erin can see him there while he is ready to read the first face. The group has not yet recorded whether the name can be read."
 "Ron moved to the Red Sill side check place." :after #("hear-ron") :reveal #(#(ron.id "drive-red-view")) :pattern "walk to the red check place with ?thing")
 (Beat "checked-red" "check-red" ron.id
 "From the Red Sill side check place, Ron looks at the board. From his checked place he can read 'Maple First Aid Room' on that face. He returns to Sami and puts a Red Sill check mark on the table. That result says nothing yet about the other face."
 "Ron read the room name from the Red Sill side." :after #("walk-red") :reveal #(#(mark-a table) #(ron.id drive.id)) :pattern "check the red sill side with ?thing")
 (Beat "walk-dock" "walk-dock" ron.id
 "Ron walks to the short check place toward Dock End and turns toward the opposite face. Erin sees him there before he reads it. The group has not yet recorded what that face shows."
 "Ron moved to the Dock End side check place." :after #("checked-red") :reveal #(#(ron.id "drive-dock-view")) :pattern "walk to the dock check place with ?thing")
 (Beat "checked-dock" "check-dock" ron.id
 "From the Dock End check place, Ron looks at the other face. It is blank: he cannot read a room name there. He returns and puts a separate Dock End check mark on the table. Erin says the blank face is an actual problem to solve, not proof that people at that end know where to go."
 "Ron found the Dock End face blank." :after #("walk-dock") :reveal #(#(mark-b table) #(ron.id drive.id)) :pattern "check the dock end side with ?thing")
 (Beat "ask-plans" "ask-plans" sami.id
 "Sami offers two plans. Erin can add a second room-name card to the blank face and Ron can check each side again. Or Sami can take the board into the public First Aid Room while Ron tells people at the checked street side that the meeting is inside. Ron agrees to that limited offer; no one claims he has spoken to everyone passing."
 "Sami compared a second checked face and a room plan." :after #("checked-dock") :pattern "ask ?thing about the sign plans")
 (Beat "two-choice" "choose-two" erin.id
 "Erin chooses the two-sided board. She writes a separate card naming the public First Aid Room and attaches it to the face that was blank. The first card remains on the Red Sill face. Ron says he will check both actual sides again; the new card has been placed but not yet checked from Dock End."
 "Erin attached a second room-name card." :after #("ask-plans") :group "plan" :reveal #(#(back face-b)) :pattern "add the second face with ?thing")
 (Beat "check-two" "check-two" ron.id
 "Ron checks from the two short approach places again. He reads the room name on each face: Red Sill side and Dock End side. Sami says that proves only what Ron could read from those two places now, not every point on every joining street. The board stays at its checked street place."
 "Ron read both faces from the two checked places." :after #("two-choice") :pattern "check both faces with ?thing")
 (Beat "two-end" "finish-two" sami.id
 "Sami writes that both faces named the public room from Ron's two checked places. The two separate cards remain on the board and the check marks stay on the table. Erin can leave the board at the street place without claiming the Elm Turn approach was tested."
 "Both checked board faces name the room." :after #("check-two") :reveal #(#(note table)) :pattern "finish the two side notice with ?thing")
 (Beat "room-choice" "choose-room" erin.id
 "Erin chooses to move the board into the public room rather than add the second face. Sami takes it there; the existing room-name card stays on the board and the other face remains blank. Ron stays at the checked street place, ready to explain the change to a person who asks."
 "Sami moved the one-sided board into the public room." :after #("ask-plans") :group "plan" :reveal #(#(board room.id) #(sami.id room.id)) :pattern "move the board to the room with ?thing")
 (Beat "tell-ron" "explain-place" ron.id
 "A visitor asks Ron at the checked street place where the meeting notice went. Ron says the board is inside the public First Aid Room and points toward the door. Erin hears the explanation. The visitor thanks him; one actual person heard the change, but Ron does not claim every approach has been covered."
 "Ron explained the room location to one visitor." :after #("room-choice") :reveal #(#(home-card table) #("drive-asking-visitor" drive.id)) :pattern "explain the room location with ?thing")
 (Beat "room-end" "finish-room" erin.id
 "Erin writes that Sami moved the one-sided board inside and Ron explained the location to one visitor. The board remains in the room, the second face has no card, and the check marks remain at the street table. No one says a second side was checked or that everyone passing was told."
 "The room board and one spoken explanation are recorded." :after #("tell-ron") :reveal #(#(note table)) :pattern "finish the room notice with ?thing")
 (Beat "detail-drive" "detail-drive" erin.id "Erin points out that Maple Drive joins Red Sill, Elm Turn and Dock End. The public First Aid Room and Menswear shop are on the drive. Ron's two checks concern the board's opposite faces from two short places; they do not cover every route into the street or every doorway." "Erin described Maple Drive." :after #("ask-plans") :pattern "ask ?thing about maple drive")
 (Beat "detail-red" "detail-red" ron.id "Ron says he could read the First Aid Room name from the Red Sill side during the first check. He looked from one short place, then came back. That observation does not establish what a person at every point on Red Sill can see. The card remains on the board's first face." "Ron described the first side." :after #("ask-plans") :pattern "ask ?thing about the red side")
 (Beat "detail-dock" "detail-dock" ron.id "Ron says the face toward Dock End was blank at the first check. He could not read a room name there. The group considered adding a card for another check or moving the board inside. The first blank result remains true for that earlier look." "Ron described the blank side." :after #("ask-plans") :pattern "ask ?thing about the dock side")
 (Beat "detail-elm" "detail-elm" sami.id "Sami says Elm Turn also joins Maple Drive, but Ron's two short checks were from the Red Sill and Dock End sides. They have not checked what a person approaching from Elm Turn can read. Sami would rather name the two actual checks than claim all three approaches are covered." "Sami described the unchecked join." :after #("ask-plans") :pattern "ask ?thing about elm turn")
 (Beat "detail-room" "detail-room" sami.id "Sami tends the public Maple First Aid Room on Maple Drive. The meeting is planned there, but the two side checks are about the board, not the contents of the room. Sami can put the board inside if the group chooses that plan. Ron has offered to explain the change to someone who asks at the street place." "Sami described the public room." :after #("ask-plans") :pattern "ask ?thing about the room")
 (Beat "detail-shop" "detail-shop" erin.id "Erin says Maplefold Menswear is another public building on the drive. This notice names the First Aid Room, not the shop. The group should write the actual meeting place rather than assume all buildings on the street are the same. The checked sign is for this one meeting." "Erin distinguished the shop and room." :after #("ask-plans") :pattern "ask ?thing about the shop")
 (Beat "detail-board" "detail-board" erin.id "Erin shows the board's two opposite faces. One already has the First Aid Room name; the other was blank during Ron's first check. A second separate card could be attached there, or the whole board could move into the public room. A blank side does not tell a person the room name." "Erin described the board faces." :after #("ask-plans") :pattern "ask ?thing about the board")
 (Beat "detail-card" "detail-card" sami.id "Sami says a second card can name the First Aid Room on the face that was blank. Erin would need to attach it before Ron checks the Dock End side again. The first card stays on its own face. The board has not become two-sided merely because someone has suggested a second card." "Sami described the second card." :after #("ask-plans") :pattern "ask ?thing about the second card")
 (Beat "detail-explain" "detail-explain" ron.id "Ron offers to tell a person who asks at the checked street place that the board moved into the public room. He cannot promise to meet everyone coming from Red Sill, Elm Turn or Dock End. The group can record each actual explanation without treating one conversation as a notice read by everyone." "Ron described the spoken offer." :after #("ask-plans") :pattern "ask ?thing about explaining")
 (Beat "detail-marks" "detail-marks" ron.id "Ron shows two separate check marks on the table, one for each side he tested. They help him remember where he looked. The marks are not directions for a person passing or proof that the blank face had a name. A second card needs its own reading from the checked places." "Ron described the check marks." :after #("ask-plans") :pattern "ask ?thing about the check marks")
 (Beat "detail-note" "detail-note" sami.id "Sami can write a note after the group acts. It can say Ron read both faces after a card was added, or that he explained the room location to one visitor after the board moved. A note should not claim either event before it happens or extend two checked places to the whole street." "Sami described the plan note." :after #("ask-plans") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" erin.id "Erin compares the plans. With a second card, the board can stay outside and Ron can check both faces. With the room plan, the whole board goes inside and Ron can tell a visitor on the street where it went." "Erin compared the sign plans." :after #("ask-plans") :pattern "ask ?thing what the sign plans change")
 ) :rooms [drive.id red.id elm.id dock.id room.id shop.id] :cast {sami.id drive.id erin.id drive.id ron.id drive.id}
 :props {board None face-a None face-b None front None back None base None table None note None mark-a None mark-b None home-card None "drive-asking-visitor" None "drive-red-view" None "drive-dock-view" None elm-view None elm-stand None elm-sign None}
 :local {"drive-asking-visitor" (Entity "person" "the asking visitor" #("asking visitor") "A visitor who asked Ron where the notice went.") board (Entity "feature" "the meeting board" #("meeting board" "board") "A small board with two opposite faces.") face-a (Entity "feature" "the Red Sill face" #("red face") "The face Ron checks from the Red Sill side.") face-b (Entity "feature" "the Dock End face" #("dock face") "The opposite face Ron checks from the Dock End side.") front (Entity "item" "the first room card" #("first room card" "first card") "Maple First Aid Room.") back (Entity "item" "the second room card" #("second room card" "second card") "Maple First Aid Room.") base (Entity "feature" "the checked board place" #("board place") "A street-edge place clear of the public path.") table (Entity "feature" "the sign check table" #("sign table" "table") "A table for the check marks and note.") note (Entity "item" "the meeting sign note" #("sign note" "note") "A note of the chosen board plan.") mark-a (Entity "item" "the Red Sill check mark" #("red check") "Ron checked the board from this side.") mark-b (Entity "item" "the Dock End check mark" #("dock check") "Ron checked the opposite side.") home-card (Entity "item" "the spoken location card" #("location card") "Ron explained the room location to one visitor.") "drive-red-view" (Entity "feature" "the Red Sill side check place" #("red check place") "A short place from which Ron checks the first board face.") "drive-dock-view" (Entity "feature" "the Dock End side check place" #("dock check place") "A short place from which Ron checks the opposite board face.")
         elm-view (Entity "feature" "the Elm Turn check place" #("elm check place") "A clear place beside the join to Maple Drive.")
         elm-stand (Entity "feature" "the low stand at the join" #("elm stand") "A low stand beside the path on Elm Turn.")
         elm-sign (Entity "item" "the Elm Turn notice" #("elm notice") "MAPLE FIRST AID ROOM, THIS WAY. The arrow points to Maple Drive.")}
 :fixtures [board face-a face-b front back base table note mark-a mark-b home-card "drive-red-view" "drive-dock-view" elm-view elm-stand elm-sign] :open-holders {board "on" face-a "on" face-b "on" base "on" table "on" "drive-red-view" "on" "drive-dock-view" "on" elm-view "on" elm-stand "on"} :aliases {sami.id #("sami") erin.id #("erin") ron.id #("ron")}
 :answers {"what did ron see from both sides" test-answer "what did they choose for the board" plan-answer "where is the meeting board" (fn [w] (at-item w board)) "where is the second room card" (fn [w] (at-item w back)) "where is ron" (fn [w] (at-item w ron.id))} :village v))
(defclass DriveSign [story-type]
 (setv import-views {#("maplefold-elm-two-walks" "taos-maple-join-copy")
          (ItemView copy-here (Entity "item" "Tao's Maple join copy" #("join copy" "maple join copy") "The checked join from Elm Turn to Maple Drive."))}
       linked-outcomes {"story" {"finish-elm" #("three-checked-places" "The original board serves two checked sides. A separate notice can be read from the Elm Turn check place.")}}
       answers (| story-type.answers {"what could ron read from elm turn" elm-answer})
       beats (+ story-type.beats #(
 (Beat "walk-elm" "walk-elm" ron.id
  "You show Ron Tao's copy of the join. ‘We checked Red Sill and Dock End,’ he says. ‘This shows where people from Elm Turn reach the drive.’ Ron follows the checked join in reverse and stops just off the path on Elm Turn. He has yet to look back at the board. You keep Tao's copy."
  "Tao's copy gave Ron the approach to check." :after #("check-two") :carry #(copy-here)
  :reveal #(#(ron.id elm-view) #(elm-view elm.id)) :pattern "follow the join copy with ?thing")
 (Beat "check-elm-edge" "check-elm-edge" ron.id
  "From the Elm Turn place, Ron looks toward the board. He can see its thin edge. Neither room card faces him there. ‘The two names are still on the board,’ he calls. ‘I'd have to walk farther to read one.’ Erin hears him from the drive."
  "The Elm Turn approach shows the edge, with neither room name readable there." :after #("walk-elm")
  :pattern "check the board from elm with ?thing")
 (Beat "place-elm-notice" "place-elm-notice" ron.id
  "Ron points to a low stand just beside the path. Erin walks to the turn and sets a separate card there facing his check place. The card reads MAPLE FIRST AID ROOM, THIS WAY, with an arrow toward Maple Drive. The two cards on the original board have stayed in place. Erin asks Ron to read the new one from where he stood."
  "Erin put a third, separate notice at the Elm Turn approach." :after #("check-elm-edge")
  :reveal #(#(erin.id elm.id) #(elm-stand elm.id) #(elm-sign elm-stand)) :pattern "ask ?thing for the elm notice")
 (Beat "finish-elm" "finish-elm" ron.id
  "Ron stays at his place on Elm Turn and reads the new notice aloud. Erin checks that the arrow points into Maple Drive. The original board still names the room on both of its tested sides. Erin asks Sami to put a note about all three checks beside the first two marks."
  "The new Elm Turn notice can be read from Ron's checked place." :after #("place-elm-notice")
  :reveal #(#(note table)) :pattern "read the elm notice with ?thing"))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "two-end") (in "place-elm-notice" self.story))
       "Ask Ron to read the notice from Elm Turn before finishing.")))
 (defn description [self item]
  (cond
   (= item face-b) (if (= (.get self.positions back) face-b)
     "The second card on this face reads MAPLE FIRST AID ROOM."
     "This face is blank.")
   (and (= item note) (in "two-end" self.story)) "Ron read the room name from the two checked sides after the second card was added."
   (and (= item note) (in "room-end" self.story)) "The one-sided board moved inside; Ron explained its location to one visitor."
   (and (= item note) (in "finish-elm" self.story)) "Ron checked both faces of the original board and the separate notice for Elm Turn."
   True (.description (super) item))))
(setv story-type DriveSign)
(setv walkthroughs {"two-end" #("ask erin about the meeting board" "ask ron about the board sides" "walk to the red check place with ron" "check the red sill side with ron" "walk to the dock check place with ron" "check the dock end side with ron" "ask sami about the sign plans" "add the second face with erin" "check both faces with ron" "finish the two side notice with sami") "room-end" #("ask erin about the meeting board" "ask ron about the board sides" "walk to the red check place with ron" "check the red sill side with ron" "walk to the dock check place with ron" "check the dock end side with ron" "ask sami about the sign plans" "move the board to the room with erin" "explain the room location with ron" "finish the room notice with erin")})
(setv optional-walkthroughs {"two-end" #("ask erin about the meeting board" "ask ron about the board sides" "walk to the red check place with ron" "check the red sill side with ron" "walk to the dock check place with ron" "check the dock end side with ron" "ask sami about the sign plans" "ask erin about maple drive" "ask ron about the red side" "ask ron about the dock side" "ask sami about elm turn" "ask sami about the room" "ask erin about the shop" "ask erin about the board" "ask sami about the second card" "ask ron about explaining" "ask ron about the check marks" "ask sami about the note" "ask erin what the sign plans change" "add the second face with erin" "check both faces with ron" "finish the two side notice with sami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

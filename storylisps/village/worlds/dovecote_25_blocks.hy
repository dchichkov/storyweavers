"Cora and Anna make room at their home table."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) home (v.fact "dovecote-25-pear-tree-row") mat (v.fact "dovecote-25-pear-tree-row-doormat") anna (v.fact "anna-yu") cora (v.fact "cora-yu") billy (v.fact "billy-dean") road (v.one home.id "street") inside "home-family-table" outside "home-block-table" arch "home-cora-arch" a "home-first-block" b "home-second-block" c "home-top-block" box "home-arch-box" shelf "home-family-shelf" tray "home-game-tray" left "home-game-left" right "home-game-right" note "home-block-note" sketch "home-arch-sketch")
(assert (= (get home.fields "access") "family"))
(assert (= (anna.one "home") home.id))
(assert (= (cora.one "home") home.id))
(assert (in anna.id (cora.targets "parent")))
(assert (= (mat.one "owner") home.id))
(assert (= (mat.one "kept-at") home.id))
(assert (in billy.id (anna.targets "neighbor")))
(setv entry-room road.id anchor-facts #("dovecote-25-pear-tree-row" "dovecote-25-pear-tree-row-doormat" "anna-yu" "cora-yu" "billy-dean" "pear-tree-row"))
(defn result [w] (cond (in "keep-end" w.story) "Cora kept her three-block arch whole in a box on the family shelf; the home table is clear." (in "play-end" w.story) "Cora took her arch apart and used the three blocks for a new game outside; the home table is clear." True "Cora has not yet chosen what to do with her arch."))
(defn boundary [w] "The family home is private. Anna and Cora bring the arch outside; the visitor does not enter or move the home doormat.")
(setv story-type (connected-story "Room for Cora's Arch" road.id
 "Cora has made a three-block arch on her family table. Anna needs the table clear for a meal, while Cora would like to keep her work. Anna and Cora can bring the arch outside and decide together: keep it whole in a box on a family shelf, or take it apart for a new game with Billy. The visitor stays on the public side."
 "Hear both needs, check the arch, and help Cora choose what happens to her blocks."
 {"keep-end" #("arch-kept" "The whole arch was kept in a box.") "play-end" #("blocks-used-again" "The arch was taken apart for a new game.")}
 #((Beat "heard" "ask-table" anna.id
 "On Pear Tree Row, Anna says she needs the family table for a meal. Cora made a three-block arch there and is not ready for anyone else to move it. Billy offers to help outside. Anna says their home is private, so Cora can decide whether she wants to bring the arch out to show the group."
 "Anna needs the table; Cora controls her own arch." :reveal #(#(inside home.id) #(shelf home.id) #(arch inside) #(a arch) #(b arch) #(c arch) #(outside road.id) #(box road.id) #(tray road.id) #(left tray) #(right tray)) :pattern "ask ?thing about the family table")
 (Beat "heard-cora" "ask-cora" cora.id
 "Cora says she wants her arch respected and is willing to bring it to the outside table with Anna. She does not yet agree to take it apart. Anna says clearing the home table matters too. Billy will wait on Pear Tree Row rather than enter the family home."
 "Cora agreed to show the arch outside without choosing its final use." :after #("heard") :pattern "ask ?thing about her arch")
 (Beat "bring-arch" "bring-arch" cora.id
 "Cora and Anna carry the three-block arch out together and set it on the outside table. Its two side blocks support a top block. The family table inside is now clear. Billy points to each block but waits for Cora's decision before touching the model."
 "Cora and Anna brought the whole arch outside." :after #("heard-cora") :reveal #(#(arch outside) #(a arch) #(b arch) #(c arch)) :pattern "bring the arch outside with ?thing")
 (Beat "hear-choice" "ask-choice" billy.id
 "Billy says Cora can keep the arch whole in a box on the family shelf, leaving it ready for another day. Or she can take it apart and use the three blocks for a new game outside. Anna says either plan keeps the home table clear. Cora will decide about her own blocks."
 "Cora can keep the arch or use the blocks again." :after #("bring-arch") :pattern "ask ?thing about the two plans")
 (Beat "sketch-arch" "sketch-arch" cora.id
 "Cora draws the two side blocks and the top block on a separate card. Billy points to the model while she checks the drawing. She keeps the card on the outside table. If she takes the arch apart, the card will show this earlier arrangement; it does not put the blocks back together."
 "Cora recorded the arch before choosing what to do." :after #("hear-choice") :reveal #(#(sketch outside)) :pattern "draw the arch plan with ?thing")
 (Beat "keep-choice" "choose-keep" cora.id
 "Cora chooses to keep the arch whole. Anna sets an empty box beside it. Billy asks before helping, and Cora says yes: they can lift the model together without taking the top block off. The new game tray stays empty."
 "Cora chose to keep the arch whole." :after #("hear-choice") :group "plan" :pattern "keep the arch with ?thing")
 (Beat "box-arch" "box-arch" cora.id
 "Cora and Billy lift the arch into the box. The first and second blocks remain its sides and the third remains on top. Anna checks the box can sit on the family shelf. Cora says she wants to find it whole another day."
 "Cora and Billy put the whole arch in the box." :after #("keep-choice") :reveal #(#(arch box)) :pattern "box the whole arch with ?thing")
 (Beat "keep-end" "finish-keep" anna.id
 "Anna carries the box with Cora's whole arch to the family shelf inside. Cora agrees that it may stay there; the home table remains clear for the meal. Billy stays outside. Anna leaves a note at the outside table saying the arch was kept whole, not taken apart."
 "The whole arch went to the family shelf." :after #("box-arch") :reveal #(#(box shelf) #(note outside)) :pattern "finish the kept arch with ?thing")
 (Beat "play-choice" "choose-play" cora.id
 "Cora chooses to take her arch apart for a new game with Billy. Anna checks that Cora is ready before any block moves. Cora lifts the top block and puts it on the separate game tray; the two side blocks remain together for the moment."
 "Cora lifted the top block for the new game." :after #("hear-choice") :group "plan" :reveal #(#(c tray)) :pattern "start a new block game with ?thing")
 (Beat "move-sides" "move-sides" cora.id
 "Cora moves the first side block to the left game place and the second side block to the right game place. Billy leaves them there for her. The top block is separate on the tray; the arch is no longer assembled. The family table remains clear."
 "Cora separated the two side blocks for the game." :after #("play-choice") :reveal #(#(a left) #(b right)) :pattern "set the game blocks with ?thing")
 (Beat "play-end" "finish-play" billy.id
 "Billy asks Cora where the top block should go next. She leaves it on the tray for another turn. Anna writes that Cora chose to take the arch apart and start a new game; the empty box remains outside. The three blocks have distinct places, and no one says the old arch is still assembled."
 "Cora kept the separate blocks for the new game." :after #("move-sides") :reveal #(#(note outside)) :pattern "finish the new block game with ?thing")
 (Beat "detail-home" "detail-home" anna.id "Anna says 25 Pear Tree Row is their family home. She and Cora can carry the model out themselves; Billy and the visitor stay on the public side unless invited. The home doormat stays in its usual place. Clearing the table does not give a visitor access to the home." "They discussed home." :after #("hear-choice") :pattern "ask ?thing about the family home")
 (Beat "detail-arch" "detail-arch" cora.id "Cora points to the first and second blocks holding the top block. She made it and wants to decide whether it stays together. Anna says she needs the family table clear but does not need Cora to take the arch apart. Billy will ask before helping with any block." "They discussed arch." :after #("hear-choice") :pattern "ask ?thing about the arch")
 (Beat "detail-table" "detail-table" anna.id "Anna needs the family table clear for a meal. Cora and Anna brought the arch outside, so that need is already met before the group chooses its final use. A shelf inside can hold a box, while the separate outside table can hold a game." "They discussed table." :after #("hear-choice") :pattern "ask ?thing about the table")
 (Beat "detail-box" "detail-box" billy.id "Billy says the separate box can hold the whole arch if Cora wants to preserve it. He will lift only with Cora's agreement. Anna can carry the box to the family shelf afterward. The box is not needed if Cora chooses to use the blocks separately." "They discussed box." :after #("hear-choice") :pattern "ask ?thing about the box")
 (Beat "detail-shelf" "detail-shelf" anna.id "Anna says there is a family shelf where the box can sit without using the table needed for the meal. She can carry the box inside herself. Cora wants to find the arch whole if they choose that plan. Visitors do not need to enter to place it there." "They discussed shelf." :after #("hear-choice") :pattern "ask ?thing about the family shelf")
 (Beat "detail-game" "detail-game" cora.id "Cora says the new game uses the same three blocks in separate places. She can lift the top one to a tray and set the other two at left and right. The old arch will no longer be assembled. Billy can play with her without taking the blocks away." "They discussed game." :after #("hear-choice") :pattern "ask ?thing about the new game")
 (Beat "detail-blocks" "detail-blocks" billy.id "Billy points to the two side blocks and the top block in Cora's arch. Keeping the model means the three stay in that arrangement. Starting the game moves them to separate places. He says Cora can choose either; the blocks remain hers." "They discussed blocks." :after #("hear-choice") :pattern "ask ?thing about the three blocks")
 (Beat "detail-mat" "detail-mat" anna.id "Anna says the home doormat belongs at the family home and has no permission for a visitor to shift it. It is not a game board or a place to store Cora's model. The group uses the separate outside table and leaves the mat where it is." "They discussed mat." :after #("hear-choice") :pattern "ask ?thing about the doormat")
 (Beat "detail-help" "detail-help" cora.id "Cora says Billy may help lift the whole arch only if she chooses the box and asks him. If she chooses the new game, she will move her own blocks first. Anna says needing the family table does not let someone else decide what happens to Cora's work." "They discussed help." :after #("hear-choice") :pattern "ask ?thing about help")
 (Beat "detail-later" "detail-later" anna.id "Anna says keeping the arch in its box lets Cora find that arrangement later. Taking it apart gives her three pieces for a game now, and she can decide whether to make it again later. Neither plan promises she will make the same arch again." "They discussed later." :after #("hear-choice") :pattern "ask ?thing about another day")
 (Beat "detail-note" "detail-note" billy.id "Billy says Anna can write which plan Cora chose. The note should say the arch stayed whole in the box or that the blocks were separated for a game. It should not say visitors may enter the family home or that the blocks were given away." "They discussed note." :after #("hear-choice") :pattern "ask ?thing about the note")
 (Beat "detail-choice" "detail-choice" cora.id "Cora says the box plan keeps the three blocks assembled and puts them on the family shelf. The game plan separates the top and side blocks into new places outside. Both leave the family table clear, but one preserves the arch and the other gives her a new activity now." "They discussed choice." :after #("hear-choice") :pattern "ask ?thing what each plan changes")
 ) :rooms [road.id home.id] :closed [home.id] :cast {anna.id road.id cora.id road.id billy.id road.id}
 :props {mat.id home.id inside None outside None arch None a None b None c None box None shelf None tray None left None right None note None sketch None}
 :local {sketch (Entity "item" "Cora's arch drawing" #("arch drawing" "sketch") "A separate drawing of the two sides and top of Cora's original arch.") inside (Entity "feature" "the family table" #("family table") "The home table Anna needs for a meal.") outside (Entity "feature" "the outside block table" #("outside table") "A separate table on the public side of Pear Tree Row.") arch (Entity "feature" "Cora's block arch" #("arch") "A three-block arch Cora made.") a (Entity "item" "the first side block" #("first block") "The first side block of Cora's arch.") b (Entity "item" "the second side block" #("second block") "The second side block of Cora's arch.") c (Entity "item" "the top block" #("top block") "The block Cora placed on top of the arch.") box (Entity "feature" "the arch box" #("box") "A separate box that can hold the whole arch.") shelf (Entity "feature" "the family shelf" #("family shelf") "A shelf inside the private family home.") tray (Entity "feature" "the new game tray" #("game tray" "tray") "A tray for Cora's separate blocks.") left (Entity "feature" "the left game place" #("left game place") "The left place on the new game tray.") right (Entity "feature" "the right game place" #("right game place") "The right place on the new game tray.") note (Entity "item" "the arch plan note" #("plan note" "note") "Anna's note about Cora's chosen plan.")}
 :fixtures [mat.id inside outside arch a b c box shelf tray left right note sketch] :open-holders {outside "on" arch "on" box "in" tray "on" left "on" right "on"} :aliases {anna.id #("anna") cora.id #("cora") billy.id #("billy")}
 :answers {"what happened to the arch" result "who may enter the family home" boundary "where is the first block" (fn [w] (at-item w a)) "where is the top block" (fn [w] (at-item w c)) "where is the arch box" (fn [w] (at-item w box))} :village v))
(defclass PearHome [story-type]
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "sketch-arch")
                 (or (in "keep-choice" self.story) (in "play-choice" self.story)))
       "Cora has already chosen what to do with the arch.")))
 (defn description [self item]
  (cond (and (= item note) (in "keep-end" self.story)) "Anna wrote that Cora kept the whole arch in its box."
        (and (= item note) (in "play-end" self.story)) "Anna wrote that Cora separated the blocks for a new game."
        (and (= item arch) (in "play-choice" self.story)) "Cora removed the top block for her new game."
        True (.description (super) item))))
(setv story-type PearHome)
(setv walkthroughs {"keep-end" #("ask anna about the family table" "ask cora about her arch" "bring the arch outside with cora" "ask billy about the two plans" "keep the arch with cora" "box the whole arch with cora" "finish the kept arch with anna") "play-end" #("ask anna about the family table" "ask cora about her arch" "bring the arch outside with cora" "ask billy about the two plans" "start a new block game with cora" "set the game blocks with cora" "finish the new block game with billy")})
(setv optional-walkthroughs {"play-end" #("ask anna about the family table" "ask cora about her arch" "bring the arch outside with cora" "ask billy about the two plans" "ask anna about the family home" "ask cora about the arch" "ask anna about the table" "ask billy about the box" "ask anna about the family shelf" "ask cora about the new game" "ask billy about the three blocks" "ask anna about the doormat" "ask cora about help" "ask anna about another day" "ask billy about the note" "ask cora what each plan changes" "draw the arch plan with cora" "start a new block game with cora" "set the game blocks with cora" "finish the new block game with billy")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

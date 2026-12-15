"Mina turns a drawing into a game that leaves a path clear."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) mina (v.fact "mina-dari") rope (v.fact "mina-dari-jump-rope") salim (v.fact "salim-dari") mei (v.fact "mei-vale") bed (v.fact "bed-three") street (v.one bed.id "street") home (v.fact "six-alder-close") road (v.fact "miller-row") table "mina-rope-table" paper "mina-rope-paper" sketch "mina-rope-sketch" ground "mina-rope-ground" side "mina-rope-side" loop "mina-rope-loop" open-shape "mina-rope-open" marker "mina-rope-marker" note "mina-rope-note")
(assert (= (rope.one "owner") mina.id))
(assert (rope.allowed? "shift" mina.id))
(assert (rope.allowed? "lend" mina.id))
(assert (in salim.id (mina.targets "parent")))
(assert (= (get bed.fields "access") "public"))
(assert (= (bed.one "street") street.id))
(assert (in road.id (street.targets "joins")))
(setv entry-room street.id anchor-facts #("mina-dari" "mina-dari-jump-rope" "salim-dari" "mei-vale" "bed-three" "alder-close" "miller-row"))
(defn rope-place [w] (at-item w rope.id))
(defn permission [w] (cond (in "bring-rope" w.story) "Mina brought her rope for the shape game; she has not lent it to the visitor." (in "ask-rope" w.story) "Mina agreed to bring her rope and to move it herself; she has not brought it yet." True "Mina has not agreed to use her rope for the game."))
(defn selection [w] (cond (in "make-loop" w.story) "Mina chose the closed loop and has laid it on the side place." (in "make-open" w.story) "Mina chose the open shape and has laid it on the side place." (in "choose-loop" w.story) "Mina chose the closed loop; her rope has not yet been laid in that shape." (in "choose-open" w.story) "Mina chose the open shape; her rope has not yet been laid in that shape." True "Mina has not chosen a shape for the rope."))
(defn result [w] (cond (in "end-loop" w.story) "The closed loop is on the side place for a game of stepping around it; the path remains clear." (in "end-open" w.story) "The open shape is on the side place for a game of following its ends; the path remains clear." (in "check-loop" w.story) "Salim checked the path beside the loop; Mina has not started the game yet." (in "check-open" w.story) "Salim checked the path beside the open shape; Mina has not started the game yet." True "The group has not yet checked a finished shape and started the game."))
(setv story-type (connected-story "A Shape for Mina's Rope" street.id
 "Mina likes drawing and wants to make one of her shapes large enough for Mei to follow on the ground. Her jump rope could make the line, if she agrees to use it. Salim needs the public path beside Garden Bed Three to stay clear. The shape Mina chooses changes the game Mei can play, and they must test its real position before beginning."
 "Draw and compare two shapes, ask Mina about her rope, then set and test the shape she chooses."
 {"end-loop" #("a-closed-loop" "Mina leaves a closed loop at the side for a game of going around.") "end-open" #("two-open-ends" "Mina leaves an open shape at the side for a game of following the line.")}
 #((Beat "ask-mina" "ask-mina" mina.id
 "Mina draws a line in the air with one finger. ‘I can draw a small shape on paper, but I want Mei to walk around a big one,’ she says. Mei asks whether the line has to meet itself. ‘It could, or it could have two ends,’ Mina says. Salim points toward the garden path: there must still be room for other people to pass."
 "Mina wants to turn a drawing into a ground game." :pattern "ask ?thing about the shape game")
 (Beat "ask-mei" "ask-mei" mei.id
 "Mei says she would enjoy two different games. Around a closed line she could keep going until Mina says stop. Along an open line she could start at either end and find the other. ‘I don't want to walk through the garden bed to play,’ she adds. Mina agrees the game must stay beside the bed."
 "Mei described a game for each kind of line." :after #("ask-mina") :pattern "ask ?thing about the two games")
 (Beat "ask-rope" "ask-rope" mina.id
 "Mina says her jump rope is at home. ‘It is mine, and I can bring it out and move it myself,’ she tells you. ‘Please don't take it from me. I want to decide what shape it makes.’ Salim says he can watch the path, and Mei says she will wait while Mina brings the rope. Mina agrees to use it for this game, not to give it away."
 "Mina agreed to bring and control her rope." :after #("ask-mei") :pattern "ask ?thing about her rope")
 (Beat "bring-rope" "bring-rope" mina.id
 "Mina goes to her family home and returns carrying the rope. She lays it beside a small table outside the public garden bed, without stretching it across the path. Salim brings paper and a pencil; Mei leaves the way to the bed open. ‘I want to draw first,’ Mina says. ‘Then I can see which game I am asking you to play.’"
 "Mina brought her rope and set out drawing paper." :after #("ask-rope") :reveal #(#(rope.id side) #(table street.id) #(paper table) #(ground street.id) #(side street.id) #(note table)) :pattern "prepare the shape game with ?thing")
 (Beat "draw" "draw" mina.id
 "Mina draws two small lines on the paper. One bends round until its ends meet; the other bends but leaves its ends apart. She points to each rather than saying that one is better. Mei follows the first line with a finger, then the second. Salim asks them to keep the paper away from the planted bed. Mina turns the sheet so both can see."
 "Mina drew a closed line and an open line." :after #("bring-rope") :reveal #(#(sketch paper)) :pattern "draw the two shapes with ?thing")
 (Beat "compare" "compare" mei.id
 "Mei traces the closed line and comes back to her starting point. On the open line, her finger reaches an end and must turn back or stop. ‘The rope could show the same difference,’ she says. Mina notices that a drawing does not tell them whether there is space on the ground. Salim offers to test the path after Mina sets a real shape."
 "Mei compared going around a loop with following a line to an end." :after #("draw") :pattern "compare the drawn lines with ?thing")
 (Beat "space" "space" salim.id
 "Salim marks a side place for the game, separate from the path to the garden bed. He walks the path once while Mina holds her rope clear. Mei watches his feet and points out the space he used. ‘We will check again after the rope is down,’ Salim says. A space that is clear now may not be clear if they lay the rope across it."
 "Salim checked the path before the rope is laid out." :after #("compare") :pattern "check the empty path with ?thing")
 (Beat "choose-loop" "choose-loop" mina.id
 "Mina chooses the closed loop. ‘Mei can walk around it and come back to the place she began,’ she says. Mei wants to see whether the loop can fit entirely on the side place. The rope is still where Mina set it; Mina has not yet made the loop. Salim waits before testing the path again."
 "Mina chose a closed loop but has not made it yet." :after #("space") :group "shape" :pattern "choose the closed loop with ?thing")
 (Beat "make-loop" "make-loop" mina.id
 "Mina takes her own rope and lays it in a rounded loop on the side place, bringing the handles together. Mei points to the place where the ends meet. ‘Now I can go round and reach this point again,’ she says. Mina asks Salim to check the path before she starts the game. The rope is down, but the check has not happened yet."
 "Mina laid her rope in a closed loop at the side." :after #("choose-loop") :reveal #(#(rope.id side) #(loop rope.id)) :pattern "make the closed loop with ?thing")
 (Beat "check-loop" "check-loop" salim.id
 "Salim walks the public path beside the loop, leaving the rope and the planted bed untouched. He can pass without stepping over Mina's line. Mei watches his whole route and agrees there is room for this game. Mina asks him to say if someone needs more space later; she can pick up her rope rather than make a passerby wait."
 "Salim checked that the path stays clear beside the loop." :after #("make-loop") :pattern "check the path beside the loop with ?thing")
 (Beat "end-loop" "end-loop" mei.id
 "Mei walks around Mina's loop and comes back to the meeting ends. Mina says, ‘That was one round,’ and Mei laughs because she can keep going until they decide to stop. Salim stays by the clear path. The loop remains at the side; Mina keeps control of her rope and agrees to move it if someone needs that space."
 "Mei played one round around the loop." :after #("check-loop") :reveal #(#(marker loop) #(note side)) :pattern "play around the loop with ?thing")
 (Beat "choose-open" "choose-open" mina.id
 "Mina chooses the open line. ‘Mei can follow from one handle to the other and choose where to begin,’ she says. Mei wants to see whether the line can fit entirely on the side place. The rope is still where Mina set it; Mina has not yet made the open shape. Salim waits before testing the path again."
 "Mina chose an open line but has not made it yet." :after #("space") :group "shape" :pattern "choose the open line with ?thing")
 (Beat "make-open" "make-open" mina.id
 "Mina takes her own rope and lays it in a long bend on the side place, leaving its handles apart. Mei points to each end. ‘I can start at either one and stop at the other,’ she says. Mina asks Salim to check the path before she starts the game. The rope is down, but the check has not happened yet."
 "Mina laid her rope in an open line at the side." :after #("choose-open") :reveal #(#(rope.id side) #(open-shape rope.id)) :pattern "make the open line with ?thing")
 (Beat "check-open" "check-open" salim.id
 "Salim walks the public path beside the open line, leaving the rope and the planted bed untouched. He can pass without stepping over Mina's line. Mei watches his whole route and agrees there is room for this game. Mina asks him to say if someone needs more space later; she can pick up her rope rather than make a passerby wait."
 "Salim checked that the path stays clear beside the open line." :after #("make-open") :pattern "check the path beside the line with ?thing")
 (Beat "end-open" "end-open" mei.id
 "Mei follows Mina's line from one handle to the other. She stops at the far end, turns around, and asks to start there next time. Mina agrees: ‘Both ends can be the start.’ Salim stays by the clear path. The line remains at the side; Mina keeps control of her rope and agrees to move it if someone needs the space."
 "Mei followed the open line to its far end." :after #("check-open") :reveal #(#(marker open-shape) #(note side)) :pattern "play along the line with ?thing")
 (Beat "detail-owner" "detail-owner" mina.id "Mina says the rope is hers. She brought it for this game and will move it herself. A visitor may ask, but she has not lent it or given it away." "Mina explained who controls the rope." :after #("bring-rope") :pattern "ask ?thing who controls the rope")
 (Beat "detail-sketch" "detail-sketch" mina.id "Mina says the paper lets her compare two ideas before putting the rope down. A small drawing cannot prove that the larger line fits on the ground; that is why Salim checks the real path." "Mina explained the drawing and the real check." :after #("draw") :pattern "ask ?thing about the drawing")
 (Beat "detail-path" "detail-path" salim.id "Salim says a clear path matters while the game is happening, not only before it starts. If somebody needs the space, Mina can lift her own rope and let them pass." "Salim explained the continuing path agreement." :after #("space") :pattern "ask ?thing about the path")
 (Beat "detail-choice" "detail-choice" mei.id "Mei says the closed line supports going around and returning; the open line supports following between ends. Mina's choice determines which game they can actually play." "Mei explained how the choice changes the game." :after #("compare") :pattern "ask ?thing how the games differ")
 (Beat "detail-bed" "detail-bed" salim.id "Salim points to the public garden bed. The planted area is not part of the game, and the children can play beside it without stepping on the soil. He does not promise that the path will always be empty." "Salim explained the edge of the play space." :after #("ask-mina") :pattern "ask ?thing about the garden bed")
 (Beat "detail-stop" "detail-stop" mina.id "Mina says Mei can stop whenever she likes. A game of going around does not require a fixed number of rounds; a game with ends does not require walking in only one direction. Both players can talk about what they want before another turn." "Mina explained how the players can stop or change a turn." :after #("compare") :pattern "ask ?thing about stopping")
 (Beat "detail-mei" "detail-mei" mei.id "Mei says she wants Mina to choose the shape because the rope is Mina's. She still gets to say whether she wants to play the game Mina chooses. ‘Asking is part of playing together,’ she tells Mina, who nods and keeps her pencil in her own hand." "Mei explained the two players' choices." :after #("ask-rope") :pattern "ask ?thing about choosing")
 ) :rooms [street.id road.id home.id bed.id] :closed [home.id] :cast {mina.id street.id salim.id street.id mei.id street.id} :props {rope.id home.id table None paper None sketch None ground None side None loop None open-shape None marker None note None}
 :local {table (Entity "feature" "the drawing table" #("table") "A small table beside the garden path.") paper (Entity "feature" "the drawing paper" #("paper") "A sheet for Mina's shapes.") sketch (Entity "feature" "Mina's two drawn shapes" #("drawn shapes" "shapes") "A closed line and an open line drawn by Mina.") ground (Entity "feature" "the public path" #("path") "The path beside the bed must remain clear.") side (Entity "feature" "the side place" #("side place") "A place for the rope beside the public path.") loop (Entity "feature" "the closed rope loop" #("loop") "The rope's handles meet to close the line.") open-shape (Entity "feature" "the open rope line" #("open line") "The rope's handles remain apart at the ends.") marker (Entity "feature" "the game mark" #("game mark") "A mark for the game Mina and Mei chose.") note (Entity "feature" "the game note" #("note") "A note of the game and clear path.")}
 :fixtures [rope.id table paper sketch ground side loop open-shape marker note] :open-holders {table "on" paper "on" side "on" rope.id "on" loop "on" open-shape "on"} :aliases {mina.id #("mina") salim.id #("salim") mei.id #("mei") rope.id #("rope")}
 :answers {"where is minas rope" rope-place "what did mina agree" permission "which shape did mina choose" selection "what game is ready" result} :village v))
(defclass MinaRopeShape [story-type]
 (defn play-beat [self beat] (cond (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ (permission self) " " (rope-place self)))) (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (selection self) " " (result self)))) True (.play-beat (super) beat))))
(setv sheet-detail "Mina drew two bent lines. The ends of one line meet. The other line has two ends apart.")
(defn drawing-place [w]
 (cond
  (= (.get w.positions paper) table) "Mina's drawing is on the table."
  (= (.get w.positions paper) "pack") "Mina asked you to show her drawing to Blythe and bring it back."
  (in "lend-shapes" w.story) "Mina sent the drawing to Blythe. The rope stayed here."
  True "Mina has not yet set out the drawing."))
(defclass MinaWithSheet [MinaRopeShape]
 (setv entities (| MinaRopeShape.entities
         {paper (Entity "item" "Mina's shape drawing" #("shape drawing" "drawing paper" "paper") "A sheet for Mina's shapes.")})
       fixtures (- MinaRopeShape.fixtures #{paper})
       answers (| MinaRopeShape.answers {"where is the shape drawing" drawing-place})
       linked-epilogues #{"return-shapes"}
       beats (+ MinaRopeShape.beats #(
         (Beat "lend-shapes" "lend-shapes" mina.id
          "Mina gives you the sheet with the two lines she drew. ‘Show Blythe what I meant by “a bend”,’ she says. ‘Both lines bend. Let her use it for a round, then bring it back.’ Mina leaves her rope beside the path for Mei's turn."
          "Mina sent her actual drawing to Blythe and kept her rope at the side place."
          :after #("check-open") :pattern "ask ?thing to send her drawing to blythe"
          :reveal #(#(paper "pack")))
         (Beat "return-shapes" "return-shapes" mina.id
          "Mina takes back her drawing and puts it on the table. Mei traces the open line with one finger. ‘I did that with my feet,’ she says. Mina leaves the loop drawing visible too."
          "Mina put the same sheet back where she and Mei can read it."
          :after #("end-open" "lend-shapes") :carry #(paper)
          :pattern "return the shape drawing to ?thing" :reveal #(#(paper table))))))
 (defn take [self item]
  (when (and (= item paper) (= (.get self.positions item) table))
    (raise (RuleError "Ask Mina before taking her drawing.")))
  (.take (super) item))
 (defn description [self item]
  (if (and (= item paper) (in "draw" self.story)) sheet-detail (.description (super) item))))
(setv story-type MinaWithSheet)
(setv walkthroughs {"end-loop" #("ask mina about the shape game" "ask mei about the two games" "ask mina about her rope" "prepare the shape game with mina" "draw the two shapes with mina" "compare the drawn lines with mei" "check the empty path with salim" "choose the closed loop with mina" "make the closed loop with mina" "check the path beside the loop with salim" "play around the loop with mei") "end-open" #("ask mina about the shape game" "ask mei about the two games" "ask mina about her rope" "prepare the shape game with mina" "draw the two shapes with mina" "compare the drawn lines with mei" "check the empty path with salim" "choose the open line with mina" "make the open line with mina" "check the path beside the line with salim" "play along the line with mei")})
(setv open-steps (get walkthroughs "end-open")
      optional-walkthroughs {"end-open" (+ (cut open-steps None -1)
        #("ask mina to send her drawing to blythe" (get open-steps -1)))})
(when (= __name__ "__main__") (when (in "--play" sys.argv) (play-connected story-type)))

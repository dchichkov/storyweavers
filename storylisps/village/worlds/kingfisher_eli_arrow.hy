"Eli's Two Arrows"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "dock-end") home (village.fact "kingfisher-27-dock-end") eli (village.fact "eli-fay") zora (village.fact "zora-fay") vik (village.fact "vik-crow") chalk (village.fact "eli-fay-chalk-box") board "eli-arrow-board" original "eli-arrow-original" stray "eli-arrow-stray" cloth "eli-arrow-cloth" new "eli-arrow-new" cross "eli-arrow-cross" note-clean "eli-arrow-clean-note" note-cross "eli-arrow-cross-note" erased "eli-arrow-erased-place" boat "eli-arrow-paper-boat")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= zora.id (eli.one "parent")))
(assert (in vik.id (zora.targets "neighbor")))
(assert (= eli.id (chalk.one "owner")))
(assert (= home.id (chalk.one "kept-at")))
(assert (chalk.allowed? "shift" eli.id))
(defn arrow-answer [w] (cond (in "finish-clean" w.story) "Eli wiped the stray line and redrew one arrow toward the toy boat." (in "finish-cross" w.story) "Eli kept both lines, crossed out the stray one, and added a note explaining the remaining arrow." (in "test-reading" w.story) "Vik could not tell which of the two lines Eli meant as the arrow." True "Vik has not yet tried to read Eli's drawing."))
(defn chalk-answer [w] "Eli owns the chalk box and decides who may use its chalk; he makes the changes himself.")
(defn choice-answer [w] (cond (in "choose-clean" w.story) "Eli chose to wipe the stray line and redraw the arrow." (in "choose-cross" w.story) "Eli chose to keep the lines and cross out the stray one with an explanation." True "Eli has not chosen how to make clear the drawing."))
(setv story-type (connected-story "Eli's Two Arrows" road.id
 "Outside their home on Dock End, Eli is drawing a sign to point to his paper boat. A stray chalk line now looks like a second arrow. Zora asks Vik to read the sign before Eli decides how to make his meaning clear."
 "Let Vik test the drawing, then help Eli choose and check a change."
 {"finish-clean" #("finish-clean" "Eli wipes the stray line and draws one clear arrow.") "finish-cross" #("finish-cross" "Eli crosses out the stray line and explains the remaining arrow.")}
 #(
 (Beat "ask-eli" "ask-eli" eli.id
 "Eli sets his chalk box beside a separate board outside the family home. ‘I drew an arrow to my paper boat,’ he says. ‘Then my hand made another line. I know which one I meant, but I do not know whether someone else can tell.’ Zora suggests asking Vik to read the drawing before changing it. Eli agrees, and keeps his own chalk while Vik looks."
 "Eli wants to know whether another person can tell which arrow he meant." :pattern "ask ?thing about the drawing" :reveal #(#(chalk.id eli.id)))
 (Beat "ask-zora" "ask-zora" zora.id
 "Zora points out that both lines remain visible on the board. ‘I saw Eli make them, so I know which one came first,’ she says. ‘Vik did not see that. Let him tell us what the board says to him.’ Eli asks Vik not to move or wipe either line during the test. Vik agrees to read what is there and leave the decision about the drawing to Eli."
 "Zora asks Vik to read without using her memory of how the lines were made." :pattern "ask ?thing about the lines" :after #("ask-eli"))
 (Beat "test-reading" "test-reading" vik.id
 "Vik looks at the board and points first along one line, then the other. ‘Both look like they could be the arrow,’ he says. ‘I cannot tell which one you meant from here.’ Eli points to the line toward his paper boat. Zora thanks Vik for saying what he could and could not tell. The test has shown an unclear drawing, not a mistake Vik must guess his way around."
 "Vik cannot distinguish Eli's intended arrow from the stray line." :pattern "test the drawing with ?thing" :after #("ask-zora"))
 (Beat "ask-options" "ask-options" eli.id
 "Eli offers two changes. He can wipe the stray line and redraw one arrow toward the boat. Or he can keep both lines, cross out the stray one, and add a note saying which line to follow. Vik says he can test either version without knowing in advance which Eli chose. Zora asks Eli to choose the change himself, since the drawing and chalk are his."
 "Eli can redraw one arrow or keep both lines with a crossed-out line and note." :pattern "ask ?thing about the changes" :after #("test-reading"))
 (Beat "choose-clean" "choose-clean" eli.id
 "Eli chooses to wipe the stray line. He uses the cloth on that line, then redraws one arrow toward the paper boat with his chalk. Zora holds the board still without touching the drawing. Eli checks that the stray line is gone and asks Vik to read the changed board. His chalk box stays beside him, and the cloth goes back to the table."
 "Eli wipes the stray line and draws one arrow toward the boat." :pattern "choose to redraw with ?thing" :after #("ask-options") :group "choice" :reveal #(#(stray erased) #(original erased) #(new board) #(note-clean board)))
 (Beat "choose-cross" "choose-cross" eli.id
 "Eli chooses to keep the lines. He crosses the stray one and writes a small note: ‘Follow the line without the cross.’ Zora holds the board still without making the mark for him. Eli leaves both original lines visible and asks Vik to read the changed board. His chalk box stays beside him, and the note is part of the instruction rather than a claim that the stray line was gone."
 "Eli crosses the stray line and adds a note explaining which line to follow." :pattern "choose the cross with ?thing" :after #("ask-options") :group "choice" :reveal #(#(cross stray) #(note-cross board)))
 (Beat "finish-clean" "finish-clean" vik.id
 "Vik looks again and follows the one arrow toward the paper boat. Eli says that was the direction he intended. Zora asks what happened to the stray line; Eli points to the cloth and says he wiped it before drawing again. The board now has one arrow, and Eli keeps his chalk. Vik knows where the sign points without needing to know how the first drawing looked."
 "Vik followed the new arrow to the boat; the stray line was wiped." :pattern "finish the new sign with ?thing" :after #("choose-clean") :group "ending")
 (Beat "finish-cross" "finish-cross" vik.id
 "Vik reads the note, ignores the crossed-out line, and follows the remaining arrow toward the paper boat. Eli says that was the direction he intended. Zora points out that the stray line is still visible beneath the cross; the note tells a reader what to do with it. Eli keeps his chalk. Vik could follow this version because the mark and the explanation were both present."
 "Vik followed the other arrow using Eli's note; both original lines remain." :pattern "finish the crossed sign with ?thing" :after #("choose-cross") :group "ending")
 (Beat "ask-home" "ask-home" zora.id
 "You ask whether the family has another board inside. Zora says the home is private and Eli brought this separate board and his chalk box outside. The board is enough to test the sign without drawing on the public path or entering the house. Vik agrees to stand where Eli invites him and keep the path clear while reading."
 "Eli uses a separate board outside while the family home remains private." :pattern "ask ?thing about the home" :after #("ask-eli"))
 (Beat "ask-chalk" "ask-chalk" eli.id
 "Eli opens his chalk box and shows a short piece. It belongs to him. Vik asks if he may draw an arrow for Eli; Eli says he wants to make the change himself, but Vik can read it afterward. Zora agrees and leaves the box in Eli's care. The cloth is separate and can wipe the board if Eli chooses that plan."
 "Eli keeps his chalk and chooses to make the change himself." :pattern "ask ?thing about the chalk" :after #("ask-zora"))
 (Beat "ask-intent" "ask-intent" eli.id
 "Eli points from the intended line toward his paper boat. He says the stray line came when his hand moved away from the board. Vik asks if he should remember that history for the second reading. Eli says no: the changed sign should show him what to do on its own. Zora agrees to turn the board back toward Vik only after Eli has finished the chosen change."
 "Eli wants the changed sign to make sense without knowing the history of the drawing." :pattern "ask ?thing about the intended line" :after #("test-reading"))
 (Beat "ask-boat" "ask-boat" eli.id
 "Eli points to the paper boat beside the board. The sign is a practice for showing someone where the boat is, not a direction to enter a house or cross the road. Vik can reach the boat from his reading place without blocking the path. Zora asks Eli to keep it in the same place for both readings so the group changes the sign rather than the destination. Eli agrees."
 "The paper boat stays in one place while Eli changes the sign." :pattern "ask ?thing about the boat" :after #("ask-zora"))
 (Beat "ask-reader" "ask-reader" vik.id
 "Vik says he will not ask Zora which line she saw Eli draw first. He will read the board as if he arrived after it was made. Eli asks him to point only when he has decided what the drawing tells him. Vik agrees, and will say if he cannot tell instead of choosing a direction without a reason. The first test is a way to learn what a reader needs, not a test Eli can fail."
 "Vik will read the sign without using Zora's memory of how it was drawn." :pattern "ask ?thing about reading" :after #("ask-zora"))
 (Beat "ask-why" "ask-why" zora.id
 "Zora asks Eli whether the stray line bothers him or only makes the sign unclear. Eli says he likes the first arrow but does not mind changing it if Vik needs help. He can keep both lines with an explanation, or wipe and draw a fresh arrow. Zora says both are real choices and promises not to wipe before Eli decides. Vik waits with his hands away from the board."
 "Eli chooses how to change his drawing after hearing what Vik could not tell." :pattern "ask ?thing about the choice" :after #("test-reading"))
 (Beat "ask-wipe" "ask-wipe" eli.id
 "Eli tests the cloth on a small separate patch of chalk at the board edge. It removes that mark without moving the board. Zora asks whether he wants her to wipe the stray line. ‘No, I can do it if I choose that way,’ Eli says. He puts the cloth down. The two main lines are still on the board while he considers the other option."
 "The cloth removed a separate test mark; Eli has not yet changed the two lines." :pattern "ask ?thing about wiping" :after #("ask-options"))
 (Beat "ask-note" "ask-note" zora.id
 "Zora reads Eli's proposed words: ‘Follow the line without the cross.’ She asks him to place them where Vik can see them with both lines. Eli points to space beside the drawing. Vik says he will use both the words and the mark if Eli chooses this plan. Zora says the cross does not remove the stray line; the note explains why the reader should leave it alone."
 "The note would explain the cross while keeping both original lines visible." :pattern "ask ?thing about the note" :after #("ask-options"))
 (Beat "ask-check" "ask-check" vik.id
 "Vik agrees to read again after Eli makes the change. He will say which line he follows and where it leads, rather than just say the board looks better. Eli asks him not to move the boat during the check. Vik agrees. Zora says a successful check means the sign gives the intended direction to this reader; another reader can still ask if the instruction is unclear."
 "Vik will follow the changed sign and name where it leads." :pattern "ask ?thing about checking again" :after #("ask-options"))
 (Beat "ask-hands" "ask-hands" eli.id
 "Eli shows how he will hold the chalk while Zora steadies the board. Vik asks whether he can make the cross if Eli chooses that plan. Eli says he would rather make it himself. Zora asks if he wants the cloth nearby as well. He says yes, but asks everyone to leave both lines alone until he chooses. The chalk box stays with Eli, and Vik's job is to read the result."
 "Eli will make the change himself while Zora steadies the board and Vik reads." :pattern "ask ?thing about making the change" :after #("ask-options"))
 (Beat "ask-cross" "ask-cross" vik.id
 "Vik asks whether a cross alone will be enough. Eli says he can also write ‘follow the line without the cross,’ so the instruction has words as well as a mark. Zora suggests checking that Vik can see the note from his reading place. Eli agrees. If he wipes instead, he can leave one arrow and ask Vik to read that version without the note."
 "The crossed-line plan uses a cross with a readable instruction." :pattern "ask ?thing about the cross" :after #("ask-options")))
 :rooms [road.id] :cast {eli.id road.id zora.id road.id vik.id road.id} :props {chalk.id eli.id board road.id original board stray board cloth board new None cross None note-clean None note-cross None erased None boat road.id}
 :local {boat (Entity "feature" "paper boat" #("paper boat") "Eli's paper boat is the destination of the sign.") board (Entity "feature" "Eli's sign board" #("board") "A separate board with Eli's chalk sign.") original (Entity "item" "intended arrow" #("intended arrow") "Eli's line toward the paper boat.") stray (Entity "feature" "stray line" #("stray line") "An extra line that looks like another arrow.") cloth (Entity "feature" "wiping cloth" #("cloth") "A cloth Eli can use if he chooses to redraw.") new (Entity "item" "new arrow" #("arrow") "One arrow toward the paper boat.") cross (Entity "item" "cross mark" #("cross") "A cross on the stray line.") note-clean (Entity "item" "redraw note" #("note") "The stray line was wiped and one arrow new.") note-cross (Entity "item" "cross instruction" #("instruction") "Follow the line without the cross.") erased (Entity "feature" "wiped marks" #("wiped marks") "The earlier marks were wiped from the board.")}
 :fixtures [chalk.id board original stray cloth new cross note-clean note-cross erased] :open-holders {board "on" stray "on"} :aliases {eli.id #("eli") zora.id #("zora") vik.id #("vik") chalk.id #("chalk")}
 :answers {"arrow" arrow-answer "chalk" chalk-answer "choice" choice-answer} :village village))
(setv entry-room road.id anchor-facts #("dock-end" "kingfisher-27-dock-end" "eli-fay" "zora-fay" "vik-crow" "eli-fay-chalk-box") walkthroughs {"finish-clean" #("ask eli about the drawing" "ask zora about the lines" "test the drawing with vik" "ask eli about the changes" "choose to redraw with eli" "finish the new sign with vik") "finish-cross" #("ask eli about the drawing" "ask zora about the lines" "test the drawing with vik" "ask eli about the changes" "choose the cross with eli" "finish the crossed sign with vik")})
(setv optional-walkthroughs {"finish-cross" #("ask eli about the drawing" "ask zora about the home" "ask zora about the lines" "ask eli about the chalk" "ask eli about the boat" "ask vik about reading" "test the drawing with vik" "ask eli about the intended line" "ask zora about the choice" "ask eli about the changes" "ask vik about the cross" "ask eli about wiping" "ask eli about making the change" "ask zora about the note" "ask vik about checking again" "choose the cross with eli" "finish the crossed sign with vik")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

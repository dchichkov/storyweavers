"A Turn at the Step"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      step (village.fact "market-repair-shed-wait-step") shed (village.one step.id "building")
      mat (village.fact "market-repair-shed-wait-step-grip-mat") enzo (village.one shed.id "stewards")
      ciro (village.fact "ciro-lane") ned (village.fact "ned-lloyd") market (village.one shed.id "street")
      milk (village.fact "milk-row") dairy (village.fact "milk-row-dairy") lia (village.one dairy.id "stewards"))
(assert (= "public" (get step.fields "access")))
(assert (= "outside" (get step.fields "setting")))
(assert (= shed.id (mat.one "owner") (step.one "building")))
(assert (= (get (village.initial-placement mat.id) 0) step.id))
(assert (mat.allowed? "shift" enzo.id))
(assert (shed.allowed? "manage" enzo.id))
(assert (= enzo.id (ciro.one "parent")))
(assert (in milk.id (market.targets "joins")))
(setv reem (village.fact "reem-moss") meeting-copy "step-reem-meeting-copy"
      copy-place "step-meeting-copy-place" quiet-seat "step-quiet-seat"
      model-stand "step-model-stand" model "step-reem-model" model-face "step-model-face")
(defn meeting-answer [w]
 (cond
  (in "finish-quiet-show" w.story) "Reem showed her model quietly at three while Ned rested. Enzo returned her signed copy to the visitor."
  (in "open-later-model" w.story) "Reem and Enzo have seen the open model. Ned is resting, and the signed copy is still beside the step."
  (in "meet-at-three" w.story) "Reem and Enzo met at three. The model is still folded."
  (in "read-before-three" w.story) "Ciro's short reading is over and Ned is resting. Reem has yet to arrive with the model."
  (in "agree-before-three" w.story) "Ned agreed to hear a short part before three, then rest. Neither part of that plan has happened yet."
  (in "read-meeting-copy" w.story) "Reem's signed copy names Enzo, three, and the Wait Step. The showing has yet to happen."
  True "The group has not confirmed a model showing here."))
(defn mat-detail [w]
  (+ "The grip mat is " (mat.attribute "base" "spring-afternoon") ". It belongs to the shed and remains at the Wait Step."))
(defn time-answer [w]
  (cond (in "read-meeting-copy" w.story) (meeting-answer w) (in "full-turn" w.story) "Ciro practiced the whole talk first; Ned returned to rest in quiet." (in "shared-turn" w.story) "Ned listened to a short part, then called for quiet." (in "heard-options" w.story) "Ned can choose a full practice before his rest or a short shared listening turn." True "The neighbors have not agreed how to use the time."))
(defn mat-answer [w]
  (cond (in "check-mat" w.story) "Enzo kept the grip mat in its usual place and the group left room around it." True "The grip mat remains at the Wait Step."))
(defn signal-answer [w]
  (cond (in "ask-cue" w.story) "Ned chose the spoken word pause, and Ciro practiced responding to it." (in "shared-turn" w.story) "Ned used the word pause to begin his rest." True "No stop signal has been practiced."))
(defn talk-answer [w]
  (cond (in "read-before-three" w.story) "Ciro read to the fold and closed the page when Ned asked for quiet." (in "hear-opening" w.story) "Ciro changed his opening to explain what the wheel does before naming its parts." (in "tested-voice" w.story) "Ciro found that his ordinary speaking voice carries to the shed door." True "Ciro has not tried the talk at the step."))

(setv story-type
 (connected-story "A Turn at the Step" step.id
 "At the Wait Step outside Market Repair Shed, Ciro is ready to practice a talk. Ned has come to sit quietly after his walk. Both arrived expecting to use the same public place. Enzo is working inside, but he can spare a few minutes to listen. Nobody has decided whose time comes first."
 "Help Ciro and Ned agree how to use the step."
 {"full-turn" #("full-turn" "Ciro gets a full practice, followed by Ned’s uninterrupted rest.") "shared-turn" #("shared-turn" "Ned hears a short part and calls the start of his own quiet rest.")}
 #(
  (Beat "heard-ciro" "heard-ciro" ciro.id
   "Ciro is outside the repair shed with a page of notes. ‘I promised to practice my talk where people can hear me,’ he says. ‘The Wait Step has a good wall behind it. But Ned says he comes here for a quiet rest. I don't want to send him away just so I can talk loudly.’ You ask when the talk is due. ‘Tomorrow. I need to try it aloud today, but I don't need the whole afternoon.’"
   "Ciro wants to practice a talk aloud without driving Ned away." :pattern "ask ?thing about the talk")
  (Beat "heard-ned" "heard-ned" ned.id
   "Ned sits at the outside edge of the step. ‘I don't own the place,’ he says. ‘I come here after my walk because I can hear the street without having to speak. If Ciro talks beside me for an hour, I will go home instead of resting.’ You ask whether a short practice would be different. ‘Perhaps. I'd want to know when it begins and ends, and I'd like to hear what he needs too.’"
   "Ned wants a quiet rest and a clear beginning and end to any practice." :pattern "ask ?thing about the rest" :after #("heard-ciro"))
  (Beat "heard-enzo" "heard-enzo" enzo.id
   "Enzo comes out of the shed when Ciro calls him. He looks at the grip mat in its usual place on the step. ‘I look after this place, but I don't decide who gets to speak,’ he says. ‘Keep the entrance clear, and ask before shifting anything that belongs to the shed.’ You ask if he has time to listen. ‘I can listen to one version now. Then I must go back to work. You three can decide what to do after that.’"
   "Enzo will hear one version and asks the group to keep the shed entrance clear." :pattern "ask ?thing about the step" :after #("heard-ned"))
  (Beat "tested-voice" "tested-voice" ciro.id
   "Ciro gives the first part of his talk from the far end of the step. The wall sends his words toward Market Walk. Ned can hear each word even when Ciro speaks more softly. ‘I thought I needed to shout,’ Ciro says. Enzo replies, ‘I heard you at the door when you spoke in your ordinary voice.’ Ned says that a lower voice is easier, but he still wants some time without words. Ciro folds his page to mark where he stopped."
   "Ciro learned he can be heard at an ordinary speaking volume; Ned still wants quiet." :pattern "try the first part with ?thing" :after #("heard-enzo"))
  (Beat "heard-options" "heard-options" ned.id
   "You put the two needs side by side. ‘Ciro needs a listener for a short practice. You need time without talking.’ Ned considers. ‘He could speak first while I take a short walk, then I could sit here in quiet. Or I could listen to a small piece and tell him when I need the rest to begin.’ Ciro says both would help, but the first gives him a full run and the second gives him a real listener. You agree that neither plan begins until Ned chooses."
   "Ned offered a full practice followed by quiet or a short shared listening turn." :pattern "discuss the time with ?thing" :after #("tested-voice"))
  (Beat "test-distance" "test-distance" ciro.id
   "You walk to the edge of the step while Ciro reads the first sentence. At the doorway, Enzo can still hear him, but Ciro has to turn his face toward the listener. Ned points out that the open path needs to stay clear. You try one place closer to the wall and another at the edge. The first leaves room for someone to pass and lets Enzo hear without a shout. Ciro marks that place in his notes as a suggestion for the practice, not a claim on it."
   "Ciro found a place to speak at an ordinary volume while leaving a path open." :pattern "test the distance with ?thing" :after #("tested-voice"))
  (Beat "ask-quiet" "ask-quiet" ned.id
   "You ask Ned whether he needs everyone to leave for his rest. ‘No,’ he says. ‘I like seeing people go past. I just don't want to feel I must listen and answer for the whole time.’ Ciro asks if he has to apologize for practicing. Ned shakes his head. ‘Only tell me the plan. Then I can choose whether to listen or take my walk first.’ Ciro repeats that back to him. The two needs sound less like a contest when both have been said aloud."
   "Ned likes company nearby but needs a period without a conversation to follow." :pattern "ask ?thing what quiet means" :after #("heard-ned"))
  (Beat "check-clock" "check-clock" enzo.id
   "You ask how long Enzo can listen before returning to work. He checks the clock just inside the door and says he can stay for one run or one short piece, not both. Ciro wants to know if that means he must hurry. ‘No,’ says Enzo. ‘Speak at the pace you want people to hear. I can tell you when I have to go.’ Ned says a clear end will help him choose too. Enzo agrees to say when he is leaving instead of simply disappearing inside."
   "Enzo can listen to one run or one piece and will say when he must leave." :pattern "ask ?thing how long he can listen" :after #("heard-enzo"))
  (Beat "try-response" "try-response" ned.id
   "Ciro asks Ned what kind of comment would be useful after a short piece. Ned says he can repeat what he understood, but does not want to judge the whole talk from one paragraph. You listen as Ciro says the opening once. Ned tells him which part he remembers. Ciro notices that the point he meant to make came last. He turns the page around and draws a line beside that sentence. The practice has produced a concrete change without making Ned responsible for the whole talk."
   "Ned offered to say what he understood, and Ciro marked the point he wants to make earlier." :pattern "try a response with ?thing" :after #("heard-options"))
  (Beat "ask-finish" "ask-finish" ciro.id
   "You ask Ciro what he will do with a comment he does not agree with. ‘I can thank the listener and still decide for myself,’ he says. He shows you the top of his page, where he has left space for one note. Ned says he would prefer that to having every word corrected while Ciro speaks. They agree to wait until a piece is finished before discussing it. That gives Ciro a chance to hear the shape of his own sentences and Ned a clear moment to say he has had enough."
   "Ciro and Ned agreed to discuss a piece after it ends rather than interrupting it." :pattern "ask ?thing how to use a comment" :after #("heard-options"))
  (Beat "check-door" "check-door" enzo.id
   "Enzo opens the shed door and lets it swing to its usual stopping place. Everyone steps aside to see where it reaches. No one needs to cross the grip mat or stand in the doorway for the practice. ‘If someone comes to collect a repair, we'll let them through first,’ he says. Ciro moves his page against the wall and Ned checks that he can still get to the seat. The arrangement leaves the ordinary work of the shed going on around their talk."
   "The group checked the door swing and kept the public way through clear." :pattern "check the door with ?thing" :after #("heard-enzo"))
  (Beat "ask-lia-listen" "ask-lia-listen" lia.id
   "On Milk Row, Lia hears why Ciro is looking for a listener. ‘A short piece can still tell you a lot,’ she says. ‘When someone explains a task to me, I ask them to stop after the first part and tell me what they want me to do. If I can repeat it, we know where we are.’ You ask whether stopping early is rude. ‘Not if you agree to it first. Then stopping is part of the work.’ She says you can carry that suggestion back to the step, but she has a dairy task and cannot take Ned's place as a listener today."
   "Lia suggested agreeing where a short listening turn ends; she cannot take Ned's place today." :pattern "ask ?thing about listening" :after #("heard-options"))
  (Beat "report-lia" "report-lia" ciro.id
   "Back at the Wait Step, you tell Ciro what Lia said. He reads to the fold and asks you to tell him the point in your own words. You can say what the wheel does, but not why the gate needs it. Ciro adds a sentence connecting the two. ‘That was one piece, not the whole talk,’ he says. Ned agrees that hearing a piece might be useful, provided he can choose when his quiet time begins. The decision between the two plans still belongs to him."
   "Ciro tried Lia's method and added the reason the gate needs the wheel." :pattern "tell ?thing the listening idea" :after #("ask-lia-listen"))
  (Beat "full-turn" "full-turn" ciro.id
   "Ned chooses a short walk before his rest. Ciro speaks the whole talk once to you while Enzo listens from the door. When Ciro finishes, he folds the page. Ned returns and takes the step in quiet; Ciro and Enzo carry their discussion down Market Walk. Ciro got a full run, but Ned did not hear it. He has the uninterrupted rest he wanted, and no one has claimed the step for the rest of the afternoon."
   "Ciro practiced the whole talk first; Ned returned for a quiet rest." :pattern "give the first turn to ?thing" :after #("heard-options") :group "time")
  (Beat "shared-turn" "shared-turn" ned.id
   "Ned chooses to hear the short piece. Ciro asks him to say ‘pause’ when he has heard enough. He reads to the fold, and Ned says, ‘I understood the part about the wheel because you told me what it was for before you named it.’ Ciro writes that down. Ned says ‘pause’ and Ciro closes the page at once. They sit without speaking for a while. Ciro has a useful listener, though he will need another time for the whole talk."
   "Ned listened to a short piece, then began his quiet rest on his own cue." :pattern "offer a short turn to ?thing" :after #("heard-options") :group "time")
  (Beat "check-mat" "check-mat" enzo.id
   "You point to the grip mat and ask Enzo whether it should be moved for the talk. ‘It belongs to the shed and stays at the step,’ he says. He shows you where it is normally kept and how it helps someone get a sure footing. You all move your feet rather than the mat, leaving both the entrance and the place to sit clear. Ned tries getting up and sitting down again. ‘That's enough space for me,’ he says."
   "Enzo kept the shed mat in place and the group tested the clear space." :pattern "ask ?thing about the mat" :after #("heard-enzo"))
  (Beat "hear-opening" "hear-opening" ciro.id
   "You ask to hear the opening again. Ciro begins with a list of parts, then stops when you cannot picture what he means. ‘The wheel opens a gate,’ he explains. You ask him to say that first. He tries it, and the list suddenly has somewhere to go. ‘That is why I need a listener,’ he says. He adds one short line at the top of the page. You have helped without asking Ned to give up his whole rest."
   "Ciro changed his opening after a listener asked what the wheel was for." :pattern "ask ?thing to try the opening" :after #("tested-voice"))
  (Beat "ask-cue" "ask-cue" ned.id
   "‘How will Ciro know that you want quiet?’ you ask. Ned considers a raised hand, then lowers it. ‘I'd rather say pause. I can say it without explaining all over again.’ Ciro repeats the word and closes his page when Ned says it as a test. Ned smiles. ‘That's the whole signal. It doesn't need a speech of its own.’ They agree that either person can ask again if they miss it."
   "Ned chose the spoken word pause as a clear signal." :pattern "ask ?thing about a signal" :after #("heard-options"))
  (Beat "ask-after" "ask-after" ciro.id
   "Ciro looks at the part of the page below the fold. ‘If we do the short version, I can ask Enzo to hear the rest after work,’ he says. ‘If we do the full version now, I can make my changes later at home.’ You ask him to tell Ned both possibilities, and he does. Ned says he likes knowing that either choice leaves Ciro a way to finish. The plan remains open until Ned picks a turn."
   "Ciro has a later way to finish his talk under either arrangement." :pattern "ask ?thing about the rest of the talk" :after #("heard-options"))
  (Beat "listen-street" "listen-street" step.id
   "For one minute you all listen to Market Walk. A bicycle passes, then a door opens, then there is a space with only a low sound from inside the shed. Ned says he does not need the street to be silent; he likes knowing what is happening around him. What tires him is having to follow someone speaking beside him. Ciro says that helps him understand why a quiet rest can still be taken outdoors."
   "Ned explained the difference between street sounds and having to follow speech." :pattern "listen from ?thing" :after #("heard-ned"))
  (Beat "check-ending" "check-ending" enzo.id
   "You ask Enzo how the group will know when his listening turn is over. ‘When Ciro closes the page, I'll go back inside,’ he says. ‘If Ned is using the step then, I won't stand in the doorway calling out my notes.’ He offers to give Ciro one comment before leaving. Ciro asks for the clearest thing he heard, rather than a list of everything to fix. Enzo agrees, and the end of his part is now as clear as its start."
   "Enzo agreed to give one comment and leave the doorway clear afterward." :pattern "ask ?thing about finishing" :after #("heard-options")))
 :rooms [step.id market.id milk.id dairy.id]
 :cast {enzo.id step.id ciro.id step.id ned.id step.id lia.id milk.id reem.id market.id}
 :props {mat.id None copy-place None quiet-seat None model-stand None model None model-face None}
 :local {copy-place (Entity "feature" "meeting copy place" #("copy place") "A dry place to set the signed copy by the step.")
         quiet-seat (Entity "feature" "the quiet seat" #("quiet seat") "Ned's resting place at the outside edge of the step.")
         model-stand (Entity "feature" "the far model stand" #("far stand") "A separate stand on the far side of the step, clear of the entrance.")
         model (Entity "item" "Reem's paper model" #("paper model" "model") "The model Reem brought to show Enzo.")
         model-face (Entity "feature" "the inner model fold" #("inner fold") "A small folded gate that swings open when Reem lifts the paper side.")}
 :fixtures [mat.id copy-place quiet-seat model-stand model model-face]
 :open-holders {copy-place "on" quiet-seat "on" model-stand "on" model "on"}
 :aliases {enzo.id #("enzo") ciro.id #("ciro") ned.id #("ned") lia.id #("lia") reem.id #("reem") step.id #("wait step" "step")}
 :answers {"what is the mat like" mat-detail "time" time-answer "mat" mat-answer "signal" signal-answer "talk" talk-answer
           "what happened at three" meeting-answer}
 :village village))
(defclass WaitStep [story-type]
 (setv import-views {#("eastgate-wolf-care-time" "reem-signed-meeting-copy")
        (ItemView meeting-copy (Entity "item" "Reem's signed meeting copy" #("meeting copy")
         "Reem Moss agrees to meet Enzo Lane at the public Wait Step at three, after his short turn with Wolf. Reem brings her own model."))}
       linked-outcomes {"story" {"finish-quiet-show" #("quiet-model-after-reading"
         "Ciro reads a short part before three. Reem shows the model quietly while Ned rests.")}}
       beats (+ story-type.beats #(
        (Beat "read-meeting-copy" "read-meeting-copy" enzo.id
         "You show Enzo Reem's signed copy. He sets it on the dry ledge and reads the time back. ‘Three,’ he says. ‘My turn keeping Wolf company has ended. Reem was going to meet me here after it.’ Ned asks whether they can make room for the showing and still leave him a quiet rest. Ciro holds his folded talk page."
         "Enzo read the signed time and place. The model showing still lies ahead."
         :pattern "read reems meeting copy with ?thing" :after #("heard-options") :carry #(meeting-copy) :group "time"
         :reveal #(#(copy-place step.id) #(meeting-copy copy-place)))
        (Beat "agree-before-three" "agree-before-three" ned.id
         "Ned agrees to hear just the part of Ciro's talk above the fold now. Then he can rest in his usual seat. He is happy for Reem to show the paper model at the far stand during his rest, if she and Enzo do it quietly. Ciro says one part is enough to decide what to change. Enzo agrees to ask Reem when she arrives."
         "Ned agreed to a short reading now and a quiet showing later."
         :pattern "agree to the short reading with ?thing" :after #("read-meeting-copy")
         :reveal #(#(quiet-seat step.id) #(model-stand step.id)))
        (Beat "read-before-three" "read-before-three" ciro.id
         "Ciro reads the part above the fold. Ned says he understood why the gate needs a wheel. He asks for quiet, and Ciro closes his page and steps away onto Market Walk to work on the rest. Ned takes his seat. The far stand is empty and the signed copy stays on the ledge."
         "Ciro finished his short reading and Ned began his rest."
         :pattern "read to the fold with ?thing" :after #("agree-before-three")
         :reveal #(#(ned.id quiet-seat) #(ciro.id market.id)))
        (Beat "meet-at-three" "meet-at-three" enzo.id
         "They wait until the clock by the shed door shows three. Reem comes up from Market Walk with her folded paper model. Enzo points to Ned's seat and asks if she can show it at the far stand. ‘I can show the fold with my hands,’ she says quietly. She puts the still folded model on the stand."
         "Reem met Enzo at three and placed the folded model on the far stand."
         :pattern "meet reem at three with ?thing" :after #("read-before-three")
         :reveal #(#(reem.id step.id) #(model model-stand)))
        (Beat "open-later-model" "open-later-model" reem.id
         "Reem lifts one paper side so the small gate inside swings open. Enzo bends to look and points back to the fold that lets it move. Reem nods. Neither needs to call out. The model remains open for them to inspect, and Ned keeps his seat."
         "Reem quietly showed how the inner fold lets the gate open."
         :pattern "open the model quietly with ?thing" :after #("meet-at-three")
         :reveal #(#(model-face model)))
        (Beat "finish-quiet-show" "finish-quiet-show" enzo.id
         "Enzo returns Reem's signed copy to you. Reem keeps her model open on the far stand while Enzo looks once more. Ned continues his quiet rest at the other end of the step, and the grip mat remains where it belongs."
         "Reem showed the model quietly while Ned rested, and the visitor got the signed copy back."
         :pattern "finish the quiet showing with ?thing" :after #("open-later-model")
         :reveal #(#(meeting-copy "pack"))))))
 (defn take [self item]
  (when (and (= item meeting-copy) (= (.get self.positions item) copy-place))
   (raise (RuleError "Enzo is keeping the copy beside the step until the showing is finished.")))
  (.take (super) item))
 (defn description [self item]
  (if (= item model)
   (if (in "open-later-model" self.story) "Reem's model is open on the far stand and shows its inner fold."
    "Reem's model is folded shut on the far stand.")
   (.description (super) item))))
(setv story-type WaitStep)
(setv entry-room step.id anchor-facts #("market-repair-shed-wait-step" "market-repair-shed-wait-step-grip-mat" "market-repair-shed" "enzo-lane" "ciro-lane" "ned-lloyd" "market-walk" "milk-row" "milk-row-dairy" "lia-kent")
 walkthroughs {"full-turn" #("ask ciro about the talk" "ask ned about the rest" "ask enzo about the step" "try the first part with ciro" "discuss the time with ned" "give the first turn to ciro") "shared-turn" #("ask ciro about the talk" "ask ned about the rest" "ask enzo about the step" "try the first part with ciro" "discuss the time with ned" "offer a short turn to ned")})
(setv optional-walkthroughs {"shared-turn" #("ask ciro about the talk" "ask ned about the rest" "ask ned what quiet means" "listen from wait step" "ask enzo about the step" "ask enzo about the mat" "ask enzo how long he can listen" "check the door with enzo" "try the first part with ciro" "test the distance with ciro" "ask ciro to try the opening" "discuss the time with ned" "go to market walk" "go to milk row" "ask lia about listening" "go to market walk" "go to wait step" "tell ciro the listening idea" "ask ned about a signal" "ask ciro about the rest of the talk" "ask enzo about finishing" "try a response with ned" "ask ciro how to use a comment" "offer a short turn to ned")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

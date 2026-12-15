"Ewan decides when Beth may see his folded picture."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) hat (v.fact "ewan-knox-rain-hat") ewan (v.one hat.id "owner") home (v.one hat.id "kept-at") road (v.one home.id "street") beth (v.fact "beth-knox") table "ewan-hat-picture-table" paper "ewan-hat-folded-paper" rest "ewan-hat-picture-rest" sleeve "ewan-hat-closed-sleeve" note "ewan-hat-choice-note" note-rest "ewan-hat-note-rest")
(assert (= home.id (ewan.one "home"))) (assert (in beth.id (ewan.targets "parent")))
(assert (= #(home.id "hook") (v.initial-placement hat.id))) (assert (hat.allowed? "take" ewan.id))
(assert (hat.allowed? "lend" ewan.id)) (assert (not (hat.allowed? "take" beth.id)))
(defn hat-answer [w] (cond (= (.get w.positions hat.id) table) "Ewan's own rain hat is on the table over the folded paper." (= (.get w.positions hat.id) ewan.id) (if (or (in "wear-again" w.story) (in "wear-wait" w.story)) "Ewan has put his own rain hat back on." "Ewan holds his own rain hat.") (= (.get w.positions hat.id) home.id) "Ewan's rain hat remains on its hook at home." True "Ewan's rain hat is not set out."))
(defn paper-answer [w] (cond (= (.get w.positions paper) sleeve) "Ewan's folded picture is inside his closed sleeve; its face is not visible." (= (.get w.positions paper) hat.id) "Ewan's folded picture is under his hat; its face is not visible." (= (.get w.positions paper) rest) (if (in "show-beth" w.story) "Ewan's picture is open on the rest, and its blue sun is visible." "The folded paper is on the picture rest; its inside is not visible.") (= (.get w.positions paper) ewan.id) "Ewan holds his folded paper." True "Ewan has not brought out his folded paper."))
(defn beth-answer [w] (cond (in "show-beth" w.story) "Beth saw the blue sun when Ewan opened his picture for her." (in "tell-beth" w.story) "Ewan told Beth he made a picture, but he has not shown her its inside." True "Beth has not been told about Ewan's picture."))
(defn ewan-answer [w] (if (in "check-picture" w.story) "Ewan saw a blue sun inside his own picture and then folded it." "Ewan has not yet opened his picture for the check."))
(defn choice-answer [w] (cond (in "show-beth" w.story) "Ewan opened his picture so Beth could see the blue sun." (in "seal-picture" w.story) "Ewan put his folded picture in the closed sleeve for later." (in "lift-show" w.story) "Ewan lifted the hat; he has not yet opened the folded picture for Beth." (in "choose-show" w.story) "Ewan chose to show Beth, but the picture is still covered until he lifts the hat." (in "lift-wait" w.story) "Ewan lifted the hat; the picture is still folded on the rest until he puts it in the sleeve." (in "choose-wait" w.story) "Ewan chose to keep the picture for later, but it is still under the hat until he moves it." True "Ewan has not decided whether to show the picture now."))
(defn note-answer [w] (cond (in "show-beth" w.story) "The note says BETH SAW THE PICTURE WITH EWAN'S AGREEMENT." (in "seal-picture" w.story) "The note says EWAN KEPT THE PICTURE CLOSED FOR LATER." (in "prepare" w.story) "The separate choice note is blank." True "The choice note has not been set out."))
(setv base (connected-story "What Ewan Keeps Under His Hat" road.id
 "On Bracken Hill, Ewan has made a small folded picture. He wants to decide whether to show it to Beth now or keep it for a later visit with Miles. A little rain begins, and Ewan brings his own rain hat outside. Beth is not yet with him; she cannot know what the picture shows unless Ewan chooses to show or tell her."
 "Help Ewan check and cover his picture, then follow his choice about whether Beth sees it."
 {"finish-show" #("beth-sees-the-blue-sun" "Ewan opens his picture for Beth, who sees the blue sun.") "finish-wait" #("ewan-keeps-the-picture-closed" "Ewan keeps his folded picture in a closed sleeve for later.")}
 #(
 (Beat "ask-ewan" "ask-ewan" ewan.id
 "Ewan says he has made a picture for a later visit with Miles. He is thinking about showing it to Beth first, but has not decided. ‘I can tell her I made something without showing it,’ he says. He asks the visitor to help him keep the picture folded until he makes up his mind. His rain hat belongs to him and is still at home."
 "Ewan has made a folded picture and has not decided who may see it." :pattern "ask ?thing about the picture")
 (Beat "ask-hat" "ask-hat" ewan.id
 "Ewan says his own rain hat is on its hook inside his home. He may bring it out himself; he has not offered it to the visitor or Beth. The rain has just begun, and he wants to keep the folded paper out of sight while he thinks. He says he can use the hat briefly over the folded paper, then put it back on after choosing."
 "Ewan controls his rain hat and plans to bring it outside himself." :after #("ask-ewan") :pattern "ask ?thing about the rain hat")
 (Beat "bring" "bring" ewan.id
 "Ewan goes inside his own home and comes back to Bracken Hill holding his actual gray rain hat and folded paper. He does not invite the visitor inside. He keeps both in his hands. Beth is elsewhere for the moment, and the paper remains folded; the visitor cannot see the inside merely because Ewan has brought it out."
 "Ewan brings his own hat and folded paper outside while Beth is away." :after #("ask-hat") :pattern "bring the hat and paper with ?thing" :reveal #(#(hat.id ewan.id) #(paper ewan.id)))
 (Beat "prepare" "prepare" ewan.id
 "Ewan sets a small table beside the public road, leaving room to pass. He places a picture rest, a separate closed sleeve and a blank choice note on the table. The note has its own rest. He puts the folded paper on the picture rest and keeps the hat in his hand. The sleeve is empty and Beth has not arrived."
 "Ewan sets out the folded paper, an empty sleeve and a blank note while holding his hat." :after #("bring") :pattern "prepare the picture place with ?thing" :reveal #(#(table road.id) #(rest table) #(sleeve table) #(note-rest table) #(note note-rest) #(paper rest)))
 (Beat "check-picture" "check-picture" ewan.id
 "Ewan unfolds his own picture on the rest for a moment. Inside is a blue sun over a line of trees. He points to the blue sun and says he chose it for Miles. The visitor and Ewan can see it now; Beth is not present. Ewan folds the picture again before anyone else arrives. The earlier view is something the visitor saw, not a reason to claim the folded inside remains visible."
 "Ewan and the visitor saw a blue sun, and Ewan folded the picture again." :after #("prepare") :pattern "check the picture with ?thing")
 (Beat "ask-cover" "ask-cover" ewan.id
 "Ewan says the small rain has made him think about where to put his hat while the picture stays private. He asks the visitor to let him place his own hat over the folded paper for a short wait. The hat is his, and using it as a cover does not give anyone permission to take it. He has not put it down yet."
 "Ewan decides to cover the folded picture with his own hat, but has not placed it yet." :after #("check-picture") :pattern "discuss the cover with ?thing")
 (Beat "cover" "cover" ewan.id
 "Ewan sets his actual rain hat over the folded picture on the table. The folded paper is underneath the hat, and its inside is not visible. He leaves the brim resting on the table and keeps the empty closed sleeve nearby. Ewan can lift his own hat whenever he chooses; the visitor has not been offered it."
 "Ewan places his own hat over the folded picture for the short wait." :after #("ask-cover") :pattern "cover the folded picture with ?thing" :reveal #(#(hat.id table) #(paper hat.id)))
 (Beat "check-cover" "check-cover" ewan.id
 "Ewan looks at the hat on the table. From here he can see the outside of the hat, not the inside of the folded picture beneath it. ‘We saw the blue sun before I folded it,’ he says, ‘but we can't see it now.’ He does not lift the hat for this check. Beth has still not arrived and has not seen the picture."
 "Ewan distinguishes the earlier view of the blue sun from what is visible under the hat now." :after #("cover") :pattern "check the covered picture with ?thing")
 (Beat "call-beth" "call-beth" ewan.id
 "Ewan sees Beth on Bracken Hill and asks her to come to the table. She joins him outside. He does not lift the hat or open the picture as she arrives. Beth sees the hat and the closed sleeve, but she has not seen the inside of the folded picture and does not claim to know what it shows."
 "Beth comes to the public table without seeing under the hat." :after #("check-cover") :pattern "call beth to the table with ?thing" :reveal #(#(beth.id road.id)))
 (Beat "tell-beth" "tell-beth" ewan.id
 "Ewan tells Beth that he made a folded picture for a later visit with Miles. He does not describe the blue sun. Beth says she would be pleased to see it if he wants to show her, and equally happy to wait if he wants to keep it as a surprise. ‘I know you made a picture because you told me,’ she says. ‘I don't know what is inside.’"
 "Ewan tells Beth he made a picture without telling her what it shows." :after #("call-beth") :pattern "tell beth about the picture with ?thing")
 (Beat "ask-beth" "ask-beth" beth.id
 "Beth asks how Ewan wants her to help. He says he has not made the decision yet. ‘You can wait while I choose. If I show you, please look with me before saying anything to Miles. If I keep it closed, please don't open the sleeve.’ Beth agrees to both limits. Neither limit gives her custody or permission to lift the hat from the picture now."
 "Beth agrees to wait for Ewan's choice and not open a closed sleeve." :after #("tell-beth") :pattern "ask ?thing about waiting")
 (Beat "discuss" "discuss" ewan.id
 "Ewan considers showing Beth the picture now, or putting it in his own closed sleeve for the later visit. He says either way he will lift his own hat and put it back on afterward. Beth says the choice belongs to him: she will not treat a chance to help as permission to look. The hat still covers the folded picture, and the choice note is blank."
 "Ewan considers showing Beth or keeping the picture closed for later." :after #("ask-beth") :pattern "discuss the picture choice with ?thing")
 (Beat "choose-show" "choose-show" ewan.id
 "Ewan decides he wants Beth to see his picture now. Beth agrees to look with him and not speak for him about a later surprise. The actual hat still covers the folded picture. Choosing to show is permission for the coming action, not the action itself: Beth has not yet seen the blue sun."
 "Ewan chooses to show Beth, but the picture remains covered for now." :after #("discuss") :group "choice" :pattern "choose to show beth with ?thing")
 (Beat "lift-show" "lift-show" ewan.id
 "Ewan lifts his own rain hat from the folded picture and holds it. The folded paper remains on the picture rest. Beth can see the folded outside, but Ewan has not opened it and she still cannot see the blue sun inside. The separate choice note is blank until the actual showing."
 "Ewan lifts his hat; Beth can see only the folded outside of the picture." :after #("choose-show") :pattern "lift the hat for showing with ?thing" :reveal #(#(hat.id ewan.id) #(paper rest)))
 (Beat "show-beth" "show-beth" ewan.id
 "Ewan opens his actual picture on the rest so Beth can see the blue sun over the line of trees. Beth looks and says, ‘I see the blue sun now.’ Ewan confirms she may enjoy it with him but asks her to let him decide what Miles sees later. She agrees. Ewan writes BETH SAW THE PICTURE WITH EWAN'S AGREEMENT on the separate note."
 "Ewan opens the picture and Beth sees the blue sun with his agreement." :after #("lift-show") :pattern "show the picture to beth with ?thing")
 (Beat "check-show" "check-show" beth.id
 "Beth points to the visible blue sun on the open picture and says she saw it only when Ewan opened it. She checks the note and asks whether he wants her to carry the picture. ‘No, I'll keep it here for now,’ Ewan says. Beth leaves the actual picture on the rest and does not take the sleeve or his hat."
 "Beth checks the open picture and leaves it on the rest at Ewan's request." :after #("show-beth") :pattern "check the shown picture with ?thing")
 (Beat "wear-again" "wear-again" ewan.id
 "Ewan puts his own rain hat back on. His picture remains open on the rest with the blue sun visible to Beth, and the separate note records that he chose to show her. The sleeve remains empty. Neither Beth nor the visitor has taken the hat."
 "Ewan puts his own hat back on after showing the picture." :after #("check-show") :pattern "put the hat back on after showing with ?thing")
 (Beat "finish-show" "finish-show" beth.id
 "Beth has seen the blue sun because Ewan chose to open the picture for her. The actual picture remains open on the rest, the choice note records the showing, and Ewan wears his own rain hat. Beth has agreed to let Ewan decide how Miles sees the picture later."
 "Beth saw the open picture and Ewan wears his own hat." :after #("wear-again") :pattern "finish the showing with ?thing" :group "ending")
 (Beat "choose-wait" "choose-wait" ewan.id
 "Ewan decides to keep the picture closed for the later visit with Miles. Beth agrees not to look under the hat or open the sleeve. The actual picture is still beneath the hat at this point; deciding to keep it has not yet put it into the sleeve. Ewan will move his own things."
 "Ewan chooses to keep the picture for later, but it is still under his hat." :after #("discuss") :group "choice" :pattern "choose to keep the picture with ?thing")
 (Beat "lift-wait" "lift-wait" ewan.id
 "Ewan lifts his own rain hat and holds it. The folded paper stays on the rest with its inside closed. Beth sees only the folded outside; Ewan does not describe the blue sun. The separate sleeve remains empty until Ewan puts the picture in it."
 "Ewan lifts his hat while keeping the picture folded." :after #("choose-wait") :pattern "lift the hat for keeping with ?thing" :reveal #(#(hat.id ewan.id) #(paper rest)))
 (Beat "seal-picture" "seal-picture" ewan.id
 "Ewan puts his actual folded picture into his own sleeve and closes it. He writes EWAN KEPT THE PICTURE CLOSED FOR LATER on the separate choice note. Beth sees the closed sleeve, not the blue sun. Ewan keeps control of the sleeve and has made no promise about when Miles will see its contents."
 "Ewan closes his folded picture in the separate sleeve for later." :after #("lift-wait") :pattern "put the picture in the sleeve with ?thing" :reveal #(#(paper sleeve)))
 (Beat "take-sleeve" "take-sleeve" ewan.id
 "Ewan takes the closed sleeve containing his own folded picture and holds it. Beth checks that the note says the picture was kept closed. She does not open the sleeve or claim to have seen its inside. Ewan keeps his rain hat in his other hand for the moment."
 "Ewan takes his closed sleeve while Beth follows the choice to wait." :after #("seal-picture") :pattern "carry the closed sleeve with ?thing" :reveal #(#(sleeve ewan.id)))
 (Beat "wear-wait" "wear-wait" ewan.id
 "Ewan puts his own rain hat back on and keeps the closed sleeve in his hand. Beth says she can wait for him to decide when to share the picture with Miles. The visitor remembers seeing the blue sun before the cover, but Beth still has not seen it."
 "Ewan wears his own hat and holds the closed sleeve." :after #("take-sleeve") :pattern "put the hat back on for waiting with ?thing")
 (Beat "finish-wait" "finish-wait" beth.id
 "Ewan holds the closed sleeve with his folded picture inside and wears his own rain hat. Beth knows he made a picture but has not seen its inside. The note records his choice to keep it closed for later; it does not invent a time for the later visit."
 "Ewan keeps the picture closed for later and Beth has not seen it." :after #("wear-wait") :pattern "finish keeping the picture with ?thing" :group "ending")
 (Beat "ask-hat-place" "ask-hat-place" ewan.id "Ewan answers about his hat." "Ewan answers about his hat." :after #("bring") :pattern "ask ?thing where the hat is")
 (Beat "ask-paper-place" "ask-paper-place" ewan.id "Ewan answers about his picture." "Ewan answers about his picture." :after #("prepare") :pattern "ask ?thing where the picture is")
 (Beat "ask-beth-knowledge" "ask-beth-knowledge" beth.id "Beth answers about the picture." "Beth answers about the picture." :after #("call-beth") :pattern "ask ?thing what she saw")
 (Beat "ask-choice" "ask-choice" ewan.id "Ewan answers about his decision." "Ewan answers about his decision." :after #("discuss") :pattern "ask ?thing what he decided")
 ) :rooms [road.id home.id] :closed [home.id] :cast {ewan.id road.id beth.id home.id} :props {hat.id home.id paper None table None rest None sleeve None note None note-rest None}
 :local {table (Entity "feature" "the picture table" #("picture table" "table") "A small table beside Bracken Hill.") rest (Entity "feature" "the picture rest" #("picture rest" "rest") "A rest for Ewan's folded picture.") paper (Entity "feature" "the folded picture" #("folded picture" "picture") "Ewan's own folded paper.") sleeve (Entity "feature" "the closed picture sleeve" #("picture sleeve" "sleeve") "A separate sleeve for Ewan's picture.") note-rest (Entity "feature" "the choice note rest" #("note rest") "A separate rest for the choice note.") note (Entity "feature" "the choice note" #("choice note" "note") "A note of Ewan's actual choice.")}
 :fixtures [hat.id paper table rest sleeve note note-rest] :open-holders {table "on" rest "on" note-rest "on"} :aliases {ewan.id #("ewan") beth.id #("beth") hat.id #("rain hat" "hat")} :answers {"where is ewans hat" hat-answer "where is the picture" paper-answer "what did beth see" beth-answer "what did ewan see" ewan-answer "what did ewan decide" choice-answer "what does the choice note say" note-answer} :village v))
(defclass EwanHat [base]
 (defn play-beat [self beat] (cond (= beat.id "ask-hat-place") (.play-beat (super) (beat._replace :reply (hat-answer self))) (= beat.id "ask-paper-place") (.play-beat (super) (beat._replace :reply (paper-answer self))) (= beat.id "ask-beth-knowledge") (.play-beat (super) (beat._replace :reply (beth-answer self))) (= beat.id "ask-choice") (.play-beat (super) (beat._replace :reply (choice-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item hat.id) (hat-answer self) (= item paper) (paper-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type EwanHat entry-room road.id anchor-facts #("ewan-knox-rain-hat" "ewan-knox" "beth-knox" "fernwick-27-bracken-hill" "bracken-hill")
 walkthroughs {"finish-show" #("ask ewan about the picture" "ask ewan about the rain hat" "bring the hat and paper with ewan" "prepare the picture place with ewan" "check the picture with ewan" "discuss the cover with ewan" "cover the folded picture with ewan" "check the covered picture with ewan" "call beth to the table with ewan" "tell beth about the picture with ewan" "ask beth about waiting" "discuss the picture choice with ewan" "choose to show beth with ewan" "lift the hat for showing with ewan" "show the picture to beth with ewan" "check the shown picture with beth" "put the hat back on after showing with ewan" "finish the showing with beth")
 "finish-wait" #("ask ewan about the picture" "ask ewan about the rain hat" "bring the hat and paper with ewan" "prepare the picture place with ewan" "check the picture with ewan" "discuss the cover with ewan" "cover the folded picture with ewan" "check the covered picture with ewan" "call beth to the table with ewan" "tell beth about the picture with ewan" "ask beth about waiting" "discuss the picture choice with ewan" "choose to keep the picture with ewan" "lift the hat for keeping with ewan" "put the picture in the sleeve with ewan" "carry the closed sleeve with ewan" "put the hat back on for waiting with ewan" "finish keeping the picture with beth")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

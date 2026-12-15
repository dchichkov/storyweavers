"Flake's Two Views"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "milk-row") home (village.fact "eastgate-25-milk-row") flake (village.fact "eastgate-flake") bowl (village.fact "eastgate-flake-hay-bowl") lia (village.fact "lia-kent") mel (village.fact "mel-kent") hutch "flake-view-hutch" tunnel "flake-view-tunnel" side "flake-view-side" front "flake-view-front" drawing "flake-view-drawing" front-card "flake-front-card" side-card "flake-side-card")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= "guinea" (get flake.fields "species")))
(assert (= lia.id (flake.one "owner")))
(assert (= home.id (flake.one "home")))
(assert (= lia.id (bowl.one "owner")))
(assert (= flake.id (bowl.one "used-with")))
(assert (bowl.allowed? "shift" lia.id))
(assert (= lia.id (mel.one "parent")))
(assert (= "hide" (flake.attribute "play" "baseline")))
(defn view-answer [w] (cond (in "finish-front" w.story) "Mel's drawing marks the front view: the tunnel hides Flake, but the bowl can be seen." (in "finish-side" w.story) "Mel's drawing marks the side view: Flake can be seen at the tunnel opening while the bowl is partly hidden." (in "check-side" w.story) "From the front the tunnel hides Flake; from the side Mel can see Flake at the opening." True "The two views have not yet been compared."))
(defn animal-answer [w] "Flake is Lia's guinea pig. Lia handles the hay bowl, and the group watches without reaching into the tunnel.")
(defn drawing-answer [w] (cond (in "finish-front" w.story) "Mel kept the front-view card with the drawing." (in "finish-side" w.story) "Mel kept the side-view card with the drawing." True "Mel has not chosen which view to record for the drawing."))
(setv story-type (connected-story "Flake's Two Views" road.id
 "On Milk Row, Lia has invited you to a view through the open doorway of her family home. Flake is resting in its hutch near a tunnel. Mel is drawing the view and wonders why the bowl is visible from one place while Flake is easier to see from another."
 "Compare two views without disturbing Flake, then help Mel record one clearly."
 {"finish-front" #("finish-front" "Mel records the front view.") "finish-side" #("finish-side" "Mel records the side view.")}
 #(
 (Beat "ask-lia" "ask-lia" lia.id
 "Lia welcomes you to the open doorway, where Flake's hutch is in view. ‘Flake likes to hide in the tunnel,’ she says. ‘We can look from here and from the side without reaching in or calling it out.’ Mel has a drawing and wants to show what can be seen from one place. Lia handles Flake's hay bowl herself and asks everyone to leave the way into the tunnel clear."
 "Lia invites a quiet view from the doorway and will handle Flake's bowl." :pattern "ask ?thing about flake")
 (Beat "ask-mel" "ask-mel" mel.id
 "Mel holds up a drawing of the hutch with a tunnel and a bowl. ‘I can see the bowl from here, but not Flake,’ they say. ‘Does that mean Flake is not in the tunnel?’ Lia asks Mel to check another view before deciding. Mel agrees to mark where each observation was made so the drawing does not pretend both views were visible from the same place."
 "Mel wants to distinguish what each view shows from what it hides." :pattern "ask ?thing about the drawing" :after #("ask-lia"))
 (Beat "check-front" "check-front" mel.id
 "You stand beside Mel at the front view. The hay bowl is visible; the tunnel blocks the place where Flake is resting. Mel draws a small circle for the bowl but leaves the hidden part blank. ‘I cannot see Flake from here,’ they say. Lia agrees that this is an observation, not proof that Flake has left. She keeps the bowl and tunnel where they are for the next view."
 "The front view shows the bowl but hides Flake behind the tunnel." :pattern "check the front with ?thing" :after #("ask-mel"))
 (Beat "check-side" "check-side" mel.id
 "You move with Mel to the side view Lia offered. From here Flake can be seen at the tunnel opening, while part of the bowl is hidden by the tunnel. Mel points out that Flake has not had to move for the view to change. Lia asks them to return to the doorway before choosing what to draw. Mel says the drawing can show one view clearly and include a note about the other."
 "The side view shows Flake at the tunnel opening but hides part of the bowl." :pattern "check the side with ?thing" :after #("check-front"))
 (Beat "ask-choice" "ask-choice" lia.id
 "Lia compares the two observations with Mel. The front shows the whole bowl and leaves Flake hidden; the side shows Flake at the opening and only part of the bowl. Mel can draw either view, as long as the note names the position. ‘We do not have to move Flake or the bowl to make the picture complete,’ Lia says. Mel agrees and asks you to choose which view to record first."
 "Either view can be recorded if the note says where Mel stood." :pattern "ask ?thing about the views" :after #("check-side"))
 (Beat "choose-front" "choose-front" mel.id
 "You suggest the front view. Mel marks the bowl on the drawing and leaves the area behind the tunnel blank. On a small card they write that Flake was not visible from the front, and that the side view showed Flake at the opening. Lia checks the words: they do not say Flake was gone. Mel places the card with the drawing."
 "Mel records the front view and notes what the side view revealed." :pattern "choose the front with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(front-card drawing)))
 (Beat "choose-side" "choose-side" mel.id
 "You suggest the side view. Mel draws Flake at the tunnel opening and only the visible part of the bowl. On a small card they write that the front view showed the whole bowl but did not show Flake. Lia checks the words: they do not claim the bowl disappeared. Mel places the card with the drawing."
 "Mel records the side view and notes what the front view revealed." :pattern "choose the side with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(side-card drawing)))
 (Beat "finish-front" "finish-front" lia.id
 "Lia reads Mel's front-view card beside the drawing. Flake remains in the tunnel, and the bowl has stayed in its place. Mel points to the blank space and says it means ‘not visible from here,’ not ‘nothing there.’ Lia agrees. The card lets another visitor understand which view was drawn without asking anyone to move Flake."
 "Mel's front-view drawing leaves Flake hidden and records the side observation." :pattern "finish the front view with ?thing" :after #("choose-front") :group "ending")
 (Beat "finish-side" "finish-side" lia.id
 "Lia reads Mel's side-view card beside the drawing. Flake remains in the tunnel, and the bowl has stayed in its place. Mel points to the partly hidden bowl and says the drawing shows what was visible from this side, not a smaller bowl. Lia agrees. The card lets another visitor understand which view was drawn without asking anyone to move Flake."
 "Mel's side-view drawing shows Flake and records that part of the bowl was hidden." :pattern "finish the side view with ?thing" :after #("choose-side") :group "ending")
 (Beat "ask-home" "ask-home" lia.id
 "You ask whether you can go inside to look more closely. Lia says this is the family's home and invites you only to the doorway views she has offered. She has arranged the hutch where it can be seen from there. Mel asks whether the visitor may touch the bowl. Lia says she owns and handles it; looking is enough for the drawing. Everyone agrees to remain in the offered places."
 "Lia keeps the family home private and handles Flake's bowl herself." :pattern "ask ?thing about the doorway" :after #("ask-lia"))
 (Beat "ask-tunnel" "ask-tunnel" mel.id
 "Mel points to the tunnel without reaching toward Flake. Lia says hiding there is one of Flake's familiar ways to play and rest. A hidden animal is not necessarily missing, and the group should not pull the tunnel away just to complete a drawing. Mel says they can mark the tunnel as the thing blocking the front view. Lia agrees to keep it in the same place while they compare."
 "The tunnel blocks the front view and stays in place for the comparison." :pattern "ask ?thing about the tunnel" :after #("ask-mel"))
 (Beat "ask-bowl" "ask-bowl" lia.id
 "Lia shows where Flake's hay bowl sits in the hutch. She owns it and can move it, but will leave it where it is during this test so the change in view comes from where the group stands. Mel asks whether the bowl can be drawn as a whole from the side. Lia says only part is visible from there; Mel can note what is hidden rather than guess its shape."
 "Lia leaves the hay bowl in place while the group changes views." :pattern "ask ?thing about the bowl" :after #("ask-mel"))
 (Beat "ask-calm" "ask-calm" lia.id
 "Lia asks the group to speak quietly while Flake rests. Mel wonders whether a sound would make Flake come out. ‘It might make Flake move, but then we would not be comparing the same arrangement,’ Lia says. ‘We can learn plenty from the two views without trying to change what Flake does.’ Mel agrees to leave the tunnel and bowl alone while they look."
 "Lia keeps the arrangement and the quiet the same while the views change." :pattern "ask ?thing about staying quiet" :after #("ask-lia"))
 (Beat "ask-places" "ask-places" mel.id
 "Mel points to the front and side places Lia has offered. From both, the group can see the hutch without entering the private home. The side place is not a second hutch or a second bowl; it is another way to look at the same things. Mel draws two small marks beside the page so they can label which place each observation came from. Lia checks that neither place blocks the door."
 "Mel marks two offered viewing places for the same hutch." :pattern "ask ?thing about the viewing places" :after #("ask-mel"))
 (Beat "ask-front-bowl" "ask-front-bowl" lia.id
 "Lia asks Mel to describe the bowl from the front without adding anything from memory. Mel can see its round edge and where it sits beside the tunnel. ‘Can you see behind the tunnel?’ Lia asks. Mel says no and leaves that part of the page empty. Lia says they can write down what the view does show as well as what it does not show. The bowl remains where she placed it."
 "From the front Mel can see the bowl but not the space behind the tunnel." :pattern "ask ?thing about the front bowl" :after #("check-front"))
 (Beat "ask-side-bowl" "ask-side-bowl" mel.id
 "Mel points from the side place to the part of the bowl behind the tunnel. They can see enough of its edge to recognize it, but not the whole bowl. ‘I should not draw the hidden part as if I saw it from here,’ Mel says. Lia suggests a note instead: the front view showed the whole bowl. Mel writes that idea beside the page without moving the bowl."
 "From the side Mel recognizes the bowl but cannot see all of it." :pattern "ask ?thing about the side bowl" :after #("check-side"))
 (Beat "ask-same" "ask-same" lia.id
 "You ask Lia how the group knows this is the same arrangement. She says she has left the hutch, tunnel, and bowl where they were, and Mel watched them while the group changed places. Flake is still at the tunnel opening. ‘We can say what we observed during this short check,’ Lia adds. ‘We should not claim Flake never moves at other times.’ Mel writes ‘today’ at the top of the drawing."
 "The hutch and bowl stayed put during this short comparison; Flake may move later." :pattern "ask ?thing about the same arrangement" :after #("check-side"))
 (Beat "ask-card" "ask-card" mel.id
 "Mel asks how another person will know which place the drawing shows. Lia suggests a short card beside the picture. If Mel chooses the front, the card can say the bowl is visible and the tunnel hides Flake. If Mel chooses the side, it can say Flake is visible at the opening and part of the bowl is hidden. In either case the card can mention the other view without mixing it into the picture."
 "A card will identify the selected view and mention what the other view adds." :pattern "ask ?thing about the card" :after #("ask-choice"))
 (Beat "ask-return" "ask-return" lia.id
 "You ask what happens when the group finishes looking. Lia says Flake can remain in the hutch with the tunnel and bowl where they are. Mel can keep the drawing and card outside the home to show another visitor. ‘We do not need to repeat the view by moving the animal,’ Lia says. Mel agrees to tell anyone who reads the card that it records this short observation."
 "The drawing records this visit while Flake and the hutch remain undisturbed." :pattern "ask ?thing about finishing" :after #("ask-choice"))
 (Beat "ask-inference" "ask-inference" mel.id
 "Mel says, ‘I saw no Flake from the front.’ You ask whether that means Flake was not there. Mel looks at the tunnel, then says the tunnel covered that place. Lia agrees: not seeing through a cover is different from checking an empty space. The side view can add information, but Mel should still name where each observation was made."
 "The front view alone cannot establish that Flake left the tunnel." :pattern "ask ?thing about what was hidden" :after #("check-front")))
 :rooms [road.id] :cast {lia.id road.id mel.id road.id flake.id tunnel} :props {hutch road.id tunnel hutch bowl.id hutch front road.id side road.id drawing mel.id front-card None side-card None}
 :local {hutch (Entity "feature" "Flake's hutch" #("hutch") "A hutch visible from Lia's offered doorway views.") tunnel (Entity "feature" "Flake's tunnel" #("tunnel") "A tunnel where Flake can hide, visible from the side.") front (Entity "feature" "front view" #("front view") "From here the bowl is visible and the tunnel hides Flake.") side (Entity "feature" "side view" #("side view") "From here Flake is visible at the opening and the bowl is partly hidden.") drawing (Entity "feature" "Mel's drawing" #("drawing") "A drawing of one view of Flake's hutch.") front-card (Entity "item" "front view card" #("card") "From the front the bowl is visible and Flake is hidden; the side showed Flake at the opening.") side-card (Entity "item" "side view card" #("card") "From the side Flake is visible and part of the bowl is hidden; the front showed the bowl.")}
 :fixtures [hutch tunnel bowl.id front side drawing front-card side-card] :open-holders {hutch "in" tunnel "in" drawing "on"} :aliases {lia.id #("lia") mel.id #("mel") flake.id #("flake")}
 :answers {"view" view-answer "flake" animal-answer "drawing" drawing-answer} :village village))
(setv entry-room road.id anchor-facts #("milk-row" "eastgate-25-milk-row" "eastgate-flake" "eastgate-flake-hay-bowl" "lia-kent" "mel-kent") walkthroughs {"finish-front" #("ask lia about flake" "ask mel about the drawing" "check the front with mel" "check the side with mel" "ask mel about the side bowl" "ask lia about the same arrangement" "ask lia about the views" "ask mel about the card" "ask lia about finishing" "choose the front with mel" "finish the front view with lia") "finish-side" #("ask lia about flake" "ask mel about the drawing" "check the front with mel" "check the side with mel" "ask mel about the side bowl" "ask lia about the same arrangement" "ask lia about the views" "ask mel about the card" "ask lia about finishing" "choose the side with mel" "finish the side view with lia")})
(setv optional-walkthroughs {"finish-side" #("ask lia about flake" "ask lia about the doorway" "ask lia about staying quiet" "ask mel about the drawing" "ask mel about the tunnel" "ask mel about the viewing places" "ask lia about the bowl" "check the front with mel" "ask mel about what was hidden" "ask lia about the front bowl" "check the side with mel" "ask mel about the side bowl" "ask lia about the same arrangement" "ask lia about the views" "ask mel about the card" "ask lia about finishing" "choose the side with mel" "finish the side view with lia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

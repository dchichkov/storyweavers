"A paper frame changes what Ivy can see without changing the picture."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) alcove (v.fact "cress-steps-library-picture-alcove") library (v.one alcove.id "building") road (v.one alcove.id "street") marker (v.fact "cress-steps-library-picture-alcove-location-marker") sam (v.fact "sam-flint") hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") drawer (v.fact "cress-steps-library-label-drawer") tab (v.fact "cress-steps-library-label-drawer-index-tab") slot (v.fact "cress-steps-library-return-slot") slotmark (v.fact "cress-steps-library-return-slot-location-marker") stamp (v.fact "cress-steps-library-kit-return-stamp") picture "alcove-picture" frame "alcove-view-frame" spare "alcove-spare-view-frame" mat "alcove-picture-mat")
(assert (= (get alcove.fields "access") "public")) (assert (= (get alcove.fields "setting") "inside")) (assert (= (get library.fields "access") "public")) (assert (library.allowed? "manage" sam.id)) (assert (in hal.id (library.targets "workers"))) (assert (= (ivy.one "parent") hal.id)) (assert (= (marker.one "owner") library.id)) (assert (marker.allowed? "shift" sam.id)) (assert (not (marker.allowed? "take" ivy.id)))
(setv caption "alcove-tao-reading-copy" cards "alcove-two-card-place"
      seen-card "alcove-seen-card" story-card "alcove-ivy-path-story")
(defn first-answer [w] (cond (in "choose-bird" w.story) "Ivy looks at the bird part of the picture first." (in "choose-house" w.story) "Ivy looks at the house part of the picture first." True "Ivy has not chosen which part to frame first."))
(defn view-answer [w] (if (in "compare-views" w.story) "The frame shows one part at a time; the bird and house remain together on the whole picture." "Ivy has not yet compared the two views through the frame."))
(defn finish-answer [w] (cond (in "finish-two-cards" w.story) "Ivy left what she saw and what she made up on separate cards, with Tao named for his words." (in "tell-path-story" w.story) "Ivy has told her path story. Sam has yet to set out the two cards together." (in "read-tao-words" w.story) "Ivy heard Tao's words and plans to keep her story separate from what she saw." (in "tell-bird" w.story) "Ivy tells a bird story from her chosen view and leaves the picture in the alcove." (in "tell-house" w.story) "Ivy and Hal take turns adding to a house story and leave the picture in the alcove." (in "quiet-look" w.story) "Ivy looks at the whole picture quietly and saves her story for another day." True "Ivy has not chosen how to finish her picture game."))
(setv story-type (connected-story "Ivy's Picture Window" road.id
 "Ivy and Hal are visiting the public Picture Alcove at Cress Steps Library. A picture shows a bird and a house together, but Ivy wants to look at just one part at a time. Hal has made a small paper frame from his own spare paper. Sam, who manages the library, says the wide alcove can be shared as long as the way stays open. Ivy can choose which part to look at first, then decide what story, if any, she wants to tell."
 "Help Ivy compare two views of the same picture and choose how to share what she sees."
 {"tell-bird" #("ivys-bird-story" "Ivy tells a short bird story. She shows the whole picture afterward so everyone can see that the house was still there.") "tell-house" #("a-house-story-together" "Ivy starts a house story and Hal adds a line when she asks. The whole picture stays in the public alcove.") "quiet-look" #("a-quiet-picture" "Ivy chooses to look quietly at the whole picture and save her story for another day.")}
 #((Beat "ask-ivy" "ask-about-the-picture" ivy.id
    "Ivy points to a bird and a house in the same picture. ‘Bird first,’ she says, then looks at the house and changes her mind. Hal says either choice is fine; the other part will not go away. Ivy wants a little window she can move over the picture so she can look at one part without covering it with her hand. Sam says the picture belongs in the public alcove and should stay there for others."
    "Ivy wants to look at one part of a picture at a time without changing it." :pattern "ask ?thing about the picture")
   (Beat "ask-hal" "ask-about-the-frame" hal.id
    "Hal, Ivy's father and a library worker, folds his own spare paper into a small frame with an open middle. He holds it above the picture without touching the page. Ivy can see one patch through the opening. ‘It is my paper, not a library marker,’ Hal says. He asks Ivy to point where she wants the opening rather than pulling at the picture. She points at the bird, then at the house."
    "Hal makes a separate paper frame and asks Ivy where to place its opening." :after #("ask-ivy") :pattern "ask ?thing about the frame")
   (Beat "ask-sam" "ask-about-the-alcove" sam.id
    (+ "Sam manages the public library at " (get library.fields "address") ". The Picture Alcove is a wide public place inside it, with a clear way in and out. Sam says Ivy may look at the picture there while other visitors can still pass. The alcove location marker belongs to the library and stays at the alcove; Hal's paper frame is separate. Sam asks them to keep the picture on its mat and the way clear.")
    "Sam welcomes the game in the public alcove while keeping the library marker in place." :after #("ask-hal") :pattern "ask ?thing about the alcove")
   (Beat "visit-alcove" "visit-the-picture-alcove" ivy.id
    "Ivy and Hal go into the library and reach the Picture Alcove with Sam. The picture rests on a low mat where Ivy can see it. The open floor is wide, and Sam asks them to leave a clear way for another visitor. Hal places his paper frame beside the picture and lets Ivy point to the first view. The bird and house are both visible before the frame goes over either one."
    "Ivy reaches the public alcove and sees the whole picture before looking through the frame." :after #("ask-sam") :reveal #(#(ivy.id alcove.id) #(hal.id alcove.id) #(sam.id alcove.id) #(mat alcove.id) #(picture mat) #(frame alcove.id)) :pattern "visit the picture alcove with ?thing")
   (Beat "choose-bird" "look-at-the-bird-first" ivy.id
    "Ivy points to the bird. Hal holds the frame above that part so the bird appears in the opening and the house falls outside it. ‘The house is gone,’ Ivy says. Hal lifts the frame and asks her to look again. She sees the house on the same page. ‘It was hiding outside my window,’ she says. Hal asks whether she wants to try the house next."
    "Ivy frames the bird first and sees the house again when the frame lifts." :after #("visit-alcove") :group "first-view" :pattern "frame the bird first with ?thing")
   (Beat "choose-house" "look-at-the-house-first" ivy.id
    "Ivy points to the house. Hal holds the frame above that part so the house appears in the opening and the bird falls outside it. ‘The bird flew,’ Ivy says. Hal lifts the frame and asks her to look again. She sees the bird on the same page. ‘It was outside my window,’ she says. Hal asks whether she wants to try the bird next."
    "Ivy frames the house first and sees the bird again when the frame lifts." :after #("visit-alcove") :group "first-view" :pattern "frame the house first with ?thing")
   (Beat "house-after-bird" "look-at-house-after-bird" ivy.id
    "After looking at the bird, Ivy points to the house. Hal moves the paper frame without sliding the picture. The house fills the opening, and the bird is outside it. Ivy asks Hal to lift the frame once more. Both are still on the page. She says she can make a bird story or a house story without pretending that the other part was erased. Hal says that is a good way to tell what they saw."
    "Ivy sees the house after the bird and checks both remain on the page." :after #("choose-bird") :pattern "frame the house after the bird with ?thing")
   (Beat "bird-after-house" "look-at-bird-after-house" ivy.id
    "After looking at the house, Ivy points to the bird. Hal moves the paper frame without sliding the picture. The bird fills the opening, and the house is outside it. Ivy asks Hal to lift the frame once more. Both are still on the page. She says she can make a house story or a bird story without pretending that the other part was erased. Hal says that is a good way to tell what they saw."
    "Ivy sees the bird after the house and checks both remain on the page." :after #("choose-house") :pattern "frame the bird after the house with ?thing")
   (Beat "compare-views" "compare-the-picture-views" ivy.id
    "Ivy points to the whole picture with the frame lifted. She finds the bird, then the house. Hal holds the frame over each in turn and asks what has changed. ‘My window moved,’ Ivy says. ‘The bird and house did not.’ Sam asks whether someone looking only through the window would know what was outside it. Ivy says they could ask to see the whole page before deciding."
    "The moving frame changes the view, while the whole picture remains the same." :after #("visit-alcove") :pattern "compare the picture views with ?thing")
   (Beat "check-marker" "ask-about-the-alcove-marker" sam.id
    "Ivy asks if the Picture Alcove location marker can be her picture window. Sam says the marker belongs to the library and marks this place; Sam can shift it for library work, but it is not paper for a game. Hal's separate frame already has an opening and can move without moving the marker. Ivy points to each in turn and says which one stays and which one can move."
    "The library marker stays in the alcove while Hal's separate frame can move." :after #("compare-views") :pattern "ask ?thing about the alcove marker")
   (Beat "check-drawer" "ask-about-the-label-drawer" sam.id
    "Hal asks whether the Label Drawer index tab might help name the bird. Sam says the tab belongs with the library drawer and is for finding labels, not for covering a part of the picture. Ivy can name the bird in her story without taking a library tab. Hal agrees to leave the tab at the drawer and write a story word on his own paper if Ivy wants one."
    "The library index tab stays at the drawer; Ivy can name the bird without it." :after #("compare-views") :pattern "ask ?thing about the label drawer")
   (Beat "check-return" "ask-about-the-return-slot" sam.id
    "Ivy asks whether the picture should go into the Return Slot after the game. Sam says the slot and its marker have a job for returned library items; this separate alcove picture is to remain on its mat for the next viewer. Hal says he will not put his personal paper frame through the slot either. Ivy points to the mat as the place for the picture and leaves the way to the slot open."
    "The picture remains on its alcove mat and the Return Slot stays clear." :after #("compare-views") :pattern "ask ?thing about the return slot")
   (Beat "check-stamp" "ask-about-the-return-stamp" sam.id
    "Hal says the library return stamp belongs to the library and is kept for return work. Ivy asks for a mark on the picture. Sam offers a separate blank piece of paper instead, because the picture is for other people too. Ivy agrees that her own mark can go on separate paper while the shared picture stays as it is. Hal keeps the paper frame clear of the library stamp."
    "The shared picture stays unmarked and the library stamp remains for return work." :after #("compare-views") :pattern "ask ?thing about the return stamp")
   (Beat "check-path" "check-the-alcove-path" sam.id
    "Sam walks from the library into the alcove while Hal and Ivy stand beside the low mat. There is room to pass without stepping over the picture. Ivy wants to put the paper frame on the floor; Hal asks her to keep it beside the mat, out of the path. She moves it there herself. Sam says the wide alcove can hold their game and another visitor when the way stays clear."
    "Ivy moves the separate frame beside the mat, leaving the alcove path clear." :after #("compare-views") :reveal #(#(frame alcove.id)) :pattern "check the alcove path with ?thing")
   (Beat "try-bird-story" "try-a-bird-line" ivy.id
    "Ivy points to the bird through the paper opening and says, ‘The bird is looking for a friend.’ Hal asks if the friend is in the picture. Ivy lifts the frame and points to the house. ‘Maybe the friend is there,’ she says. Hal says that is her story idea; the picture shows the bird and house but does not tell them who lives inside. Ivy likes having both the picture and her own idea."
    "Ivy offers a bird story while distinguishing her idea from what the picture shows." :after #("check-path") :pattern "try a bird line with ?thing")
   (Beat "try-house-story" "try-a-house-line" ivy.id
    "Ivy points to the house and says, ‘Someone is making tea.’ Hal asks whether they can see the person. Ivy lifts the frame and looks at the whole page. ‘No. I made that bit,’ she says. Hal asks if she would like him to add a line. Ivy says only if she can say stop. He agrees to wait for her invitation before adding anything to her story."
    "Ivy offers a house story and asks Hal to wait until invited to add a line." :after #("check-path") :pattern "try a house line with ?thing")
   (Beat "same-patch" "compare-the-same-patch" ivy.id
    "Ivy puts the frame over the bird and remembers where its lower corner meets a mark on the picture mat. Hal asks her to lift it, look elsewhere, and put it back at that same mark. The opening shows the same patch again. Ivy says she can compare two looks without mistaking a new patch for a change in the bird. Hal says the frame can help with a small patch of a plant too, as long as its position is remembered."
    "Ivy returns the frame to the same mark so two looks show the same patch." :after #("compare-views" "check-path") :pattern "compare the same patch with ?thing")
   (Beat "offer-spare" "ask-for-the-spare-frame" hal.id
    "You ask Hal about a second paper frame made from his own spare paper. He gives you the small frame to keep. It has an open middle and can be held over a picture or a small patch of a plant to compare what is inside the opening with what is outside. Ivy keeps the first frame for her game, and the library's alcove marker stays in place. Hal puts the spare paper frame in your pack."
    "Hal gives the visitor his spare paper viewing frame to keep." :after #("same-patch") :reveal #(#(spare "pack")) :pattern "ask ?thing for the spare frame")
   (Beat "discuss-story" "discuss-the-picture-game" ivy.id
    "Hal asks Ivy whether she wants to tell the bird story herself, invite him into the house story, or look quietly and save a story for later. Ivy says the frame can show a small part even if she does not tell anyone a story. Sam adds that the picture and the first frame can remain beside the mat while Ivy decides. The way through the public alcove stays clear for other visitors."
    "Ivy can tell her own bird story, invite Hal into the house story, or look quietly." :after #("check-path" "check-marker") :pattern "discuss the picture game with ?thing")
   (Beat "tell-bird" "tell-the-bird-story" ivy.id
    "Ivy looks at the bird through the frame and tells her short story. Hal listens without adding someone to it. When she finishes, she lifts the frame and points to the house too. ‘That was outside my window,’ she says. Sam leaves the shared picture on its mat and Ivy puts the first frame beside it. Another visitor can use the clear alcove path; Ivy has told only the story she chose."
    "Ivy tells her own bird story and leaves the whole picture on the mat." :after #("discuss-story" "try-bird-story") :group "finish" :reveal #(#(picture mat) #(frame alcove.id)) :pattern "tell the bird story with ?thing")
   (Beat "tell-house" "tell-the-house-story" ivy.id
    "Ivy frames the house and says someone inside is making tea. She invites Hal to add one line. He says a bird waits outside, and she says stop because she wants the next part to be hers. Hal stops. Ivy lifts the frame to show both bird and house on the page, then puts the first frame beside the mat. Sam thanks them for leaving the shared picture and the public path ready for the next visitor."
    "Ivy invites one line from Hal, then keeps control of the house story." :after #("discuss-story" "try-house-story") :group "finish" :reveal #(#(picture mat) #(frame alcove.id)) :pattern "tell the house story with ?thing")
   (Beat "quiet-look" "look-quietly-at-the-picture" ivy.id
    "Ivy lifts the frame away and looks at the whole picture without telling a story. Hal waits beside her. After a while she says she may tell the bird story another day, but today she wants to see both things at once. Sam leaves the picture on its mat, and Ivy puts the first frame beside it. The public path is clear and there is no need to fill the quiet with an answer."
    "Ivy looks at the whole picture quietly and saves a story for later." :after #("discuss-story") :group "finish" :reveal #(#(picture mat) #(frame alcove.id)) :pattern "view the whole picture quietly with ?thing"))
 :rooms [road.id library.id alcove.id drawer.id slot.id] :cast {ivy.id road.id hal.id road.id sam.id road.id} :props {marker.id None tab.id None slotmark.id None stamp.id None picture None frame None spare None mat None cards None seen-card None story-card None}
 :local {picture (Entity "feature" "the shared bird and house picture" #("picture") "A picture of a bird and a house together.") frame (Entity "feature" "Hal's first paper viewing frame" #("paper frame") "A paper frame with an open middle for showing part of the picture.") spare (Entity "item" "Hal's spare paper viewing frame" #("spare frame" "viewing frame") "A small paper frame with an open middle, given by Hal for comparing a chosen patch.") mat (Entity "feature" "the low picture mat" #("picture mat") "A low mat where the shared picture stays.")
  cards (Entity "feature" "the two card place" #("card place") "A clear place beside the shared picture.")
  seen-card (Entity "feature" "the seen card" #("seen card") "WHAT WE SAW: A bird and a house.")
  story-card (Entity "feature" "Ivy's path story" #("path story") "MY STORY: The bird left the house, followed a path, and found a friend under a tree. Words for the tree and path by Tao Park.")}
 :fixtures [marker.id tab.id slotmark.id stamp.id cards seen-card story-card] :open-holders {mat "on" cards "on"} :aliases {ivy.id #("ivy") hal.id #("hal") sam.id #("sam")}
 :answers {"what did ivy look at first" first-answer "what changed when the frame moved" view-answer "how did ivy finish the game" finish-answer "where is hals spare frame" (fn [w] (at-item w spare)) "where is the picture" (fn [w] (at-item w picture))} :village v))
(defclass PictureFrame [story-type]
 (setv import-views {#("maplefold-crate-contributions" "tao-crate-reading-copy")
        (ItemView caption (Entity "item" "Tao's library reading copy" #("library reading copy")
         "A tree beside the path. Words by Tao Park. Tao offers this separate copy for reading at Cress Steps Library."))}
       linked-outcomes {"story" {"finish-two-cards" #("two-cards-for-the-next-reader" "Ivy leaves a card for what she saw and a separate story with Tao named for his words.")}}
       beats (+ story-type.beats #(
        (Beat "read-tao-words" "read-tao-words" ivy.id
         "You lend Tao's reading copy to Ivy. Hal reads ‘A tree beside the path’ and points to Tao's name. Ivy looks back at the shared picture. ‘It has a bird and a house. I can make a path for the bird in my story,’ she says. She puts the reading copy in the clear card place."
         "Ivy heard Tao's words and kept them separate from what the picture shows."
         :after #("discuss-story") :carry #(caption) :group "finish" :pattern "read taos words with ?thing"
         :reveal #(#(cards alcove.id) #(caption cards)))
        (Beat "record-seen" "record-seen" hal.id
         "Ivy asks Hal to write what both can see on the whole page. He writes A BIRD AND A HOUSE on a separate card. Ivy asks him to leave room beside it for her story. The shared picture stays on its mat."
         "Hal wrote the two things they can see on a separate card."
         :after #("read-tao-words") :pattern "write what they see with ?thing" :reveal #(#(seen-card mat)))
        (Beat "tell-path-story" "tell-path-story" ivy.id
         "Ivy says, ‘The bird left the house, followed a path, and found a friend under a tree.’ Then she asks Hal to write her story on a second card. ‘The tree and the path came from Tao's words,’ she adds. Hal puts Ivy's story and Tao's name on the second card."
         "Ivy told a new path story and named Tao for the words she used."
         :after #("record-seen") :pattern "tell the path story with ?thing" :reveal #(#(story-card ivy.id)))
        (Beat "finish-two-cards" "finish-two-cards" sam.id
         "Sam sets both cards in the clear place beside the picture, each with its own heading. Ivy reads WHAT WE SAW and MY STORY. Sam gives you back Tao's original reading copy. The next visitor can read either card with the picture still on its mat."
         "Both accounts are available at the alcove, and the reading copy is back with the visitor."
         :after #("tell-path-story") :pattern "leave the two cards with ?thing"
         :reveal #(#(seen-card cards) #(story-card cards) #(caption "pack"))))))
 (defn take [self item]
  (when (and (= item caption) (= (.get self.positions item) cards))
   (raise (RuleError "Ivy is using the reading copy until Sam sets out both cards.")))
  (.take (super) item))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "compare-views") (not (or (in "house-after-bird" self.story) (in "bird-after-house" self.story)))) "Look at both parts before comparing the views.")))
 (defn toward-beat [self id] (if (and (= id "compare-views") (not (or (in "house-after-bird" self.story) (in "bird-after-house" self.story)))) (self.toward-beat (if (in "choose-house" self.story) "bird-after-house" "house-after-bird")) (.toward-beat (super) id))))
(setv story-type PictureFrame entry-room road.id anchor-facts #("cress-steps-library-picture-alcove" "cress-steps-library" "cress-steps-library-picture-alcove-location-marker" "sam-flint" "hal-amin" "ivy-amin" "cress-steps-library-label-drawer-index-tab" "cress-steps-library-return-slot-location-marker" "cress-steps-library-kit-return-stamp"))
(setv walkthroughs {"tell-bird" #("Ask Ivy Amin about the picture." "Ask Hal Amin about the frame." "Ask Sam Flint about the alcove." "Visit the picture alcove with Ivy Amin." "Go to Cress Steps Library." "Go to Picture Alcove." "Frame the bird first with Ivy Amin." "Frame the house after the bird with Ivy Amin." "Compare the picture views with Ivy Amin." "Check the alcove path with Sam Flint." "Ask Sam Flint about the alcove marker." "Discuss the picture game with Ivy Amin." "Try a bird line with Ivy Amin." "Tell the bird story with Ivy Amin.")
 "tell-house" #("Ask Ivy Amin about the picture." "Ask Hal Amin about the frame." "Ask Sam Flint about the alcove." "Visit the picture alcove with Ivy Amin." "Go to Cress Steps Library." "Go to Picture Alcove." "Frame the bird first with Ivy Amin." "Frame the house after the bird with Ivy Amin." "Compare the picture views with Ivy Amin." "Check the alcove path with Sam Flint." "Ask Sam Flint about the alcove marker." "Discuss the picture game with Ivy Amin." "Try a house line with Ivy Amin." "Tell the house story with Ivy Amin.")
 "quiet-look" #("Ask Ivy Amin about the picture." "Ask Hal Amin about the frame." "Ask Sam Flint about the alcove." "Visit the picture alcove with Ivy Amin." "Go to Cress Steps Library." "Go to Picture Alcove." "Frame the bird first with Ivy Amin." "Frame the house after the bird with Ivy Amin." "Compare the picture views with Ivy Amin." "Check the alcove path with Sam Flint." "Ask Sam Flint about the alcove marker." "Discuss the picture game with Ivy Amin." "View the whole picture quietly with Ivy Amin.")})
(setv optional-walkthroughs {"quiet-look" #("Ask Ivy Amin about the picture." "Ask Hal Amin about the frame." "Ask Sam Flint about the alcove." "Visit the picture alcove with Ivy Amin." "Go to Cress Steps Library." "Go to Picture Alcove." "Frame the bird first with Ivy Amin." "Frame the house after the bird with Ivy Amin." "Compare the picture views with Ivy Amin." "Check the alcove path with Sam Flint." "Compare the same patch with Ivy Amin." "Ask Hal Amin for the spare frame." "Ask Sam Flint about the alcove marker." "Discuss the picture game with Ivy Amin." "View the whole picture quietly with Ivy Amin.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

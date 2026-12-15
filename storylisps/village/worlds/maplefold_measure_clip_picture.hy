"The Two-Turn Picture"
(import sys)
(import storylisps.adventures.network [ItemView])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(import storylisps.village.worlds.dovecote-em-tin-agreement [asking-detail])
(setv v (Village) clip (v.fact "maplefold-menswear-measure-rail-spring-clip") rail (v.one clip.id "kept-at") shop (v.one clip.id "owner") road (v.one rail.id "street") tom (v.one shop.id "stewards") ray (v.fact "ray-soto") mina (v.fact "mina-soto") board "measure-picture-board" original "measure-picture-original" copy "measure-picture-copy" first "measure-picture-first-turn" second "measure-picture-second-turn" pencil "measure-picture-pencil" note "measure-picture-plan")
(assert (= "public" (get shop.fields "access"))) (assert (= "public" (get rail.fields "access"))) (assert (= shop.id (rail.one "building"))) (assert (shop.allowed? "manage" tom.id)) (assert (clip.allowed? "shift" tom.id)) (assert (not (clip.allowed? "take" ray.id))) (assert (= #(rail.id "shelf") (v.initial-placement clip.id))) (assert (in ray.id (tom.targets "child")))
(defn original-answer [w] (cond (= (.get w.positions original) mina.id) "Mina holds Ray's original picture." (= (.get w.positions original) ray.id) "Ray has his original picture back." (= (.get w.positions original) clip.id) "Ray's original picture is clipped at the public rail." (= (.get w.positions original) board) "Ray's original picture is on the board." True "Ray has not set out his original picture."))
(defn copy-answer [w] (cond (= (.get w.positions copy) mina.id) "Mina holds Ray's checked copy." (= (.get w.positions copy) clip.id) "Ray's checked copy is clipped at the public rail." (= (.get w.positions copy) board) (cond (in "check-copy" w.story) "Ray's checked copy is on the board." (in "draw-second" w.story) "The copy with two turns is on the board; Mina has not checked it yet." (in "draw-first" w.story) "The copy with one turn is on the board." True "The blank copy is on the board.") True "Ray has not set out the copy."))
(defn clip-answer [w] (if (= (.get w.positions clip.id) board) "Tom set the shop clip on the board at the public rail." "The shop clip is at its rail shelf."))
(defn note-answer [w] (cond (in "give-copy" w.story) "The plan card says COPY TO MINA; ORIGINAL AT RAIL." (in "give-original" w.story) "The plan card says ORIGINAL TO MINA; COPY AT RAIL." (in "private-handoff" w.story) "The plan card says COPY TO MINA; ORIGINAL TO RAY." (in "visit" w.story) "The plan card is blank." True "The plan card has not been set out."))
(setv base (connected-story "The Two-Turn Picture" road.id
 "Ray wants Mina to have a two-turn picture while one version stays for the next visitor. Tom uses the shop's Measure Rail clip to hold Ray's original still while Ray makes a separate copy. Mina checks both turns, and Ray chooses which sheet she actually receives."
 "Fix the picture for the copy, check both turns, and let Ray choose the handoff."
 {"finish-copy" #("finish-copy" "Mina receives the checked copy and the original stays on display.") "finish-original" #("finish-original" "Mina receives the original and the checked copy stays on display.")}
 #(
 (Beat "ask-ray" "ask-ray" ray.id
  "Ray has drawn a small path picture with two turns. Mina wants to take a copy to remind her of the path they agreed to use for a family walk. Ray would also like one version to stay at Tom’s public Measure Rail for the next visitor to see. The picture is Ray’s; he will decide which version Mina receives."
  "Ray has drawn a small path picture with two turns." :pattern "ask ?thing about the path picture")
 (Beat "ask-mina" "ask-mina" mina.id
  "Mina says the two turns matter more to her than which sheet she holds. She would be happy with Ray’s original or with a copy after they check both turns. She does not need the visitor to guess a route through the village: this is a small invented picture, not a map or an instruction about actual streets."
  "Mina says the two turns matter more to her than which sheet she holds." :pattern "ask ?thing about the picture" :after #("ask-ray"))
 (Beat "ask-tom" "ask-tom" tom.id
  "Tom manages the public menswear shop. He can shift its Measure Rail spring clip for a short drawing practice, but the visitor and Ray may not take it. Ray says the paper has been sliding when he tries to trace it. Tom offers to hold the original still with the shop clip while Ray makes a separate copy."
  "Tom manages the public menswear shop." :pattern "ask ?thing about holding the picture" :after #("ask-mina"))
 (Beat "visit" "visit" tom.id
  "Tom brings Mina and Ray to the public Measure Rail. He sets out a work board, Ray’s original picture, a blank separate copy sheet, a pencil and a small plan card. The shop clip is at its own rail shelf. No copy has been drawn and Mina has not received either sheet."
  "Tom brings Mina and Ray to the public Measure Rail." :pattern "visit the picture rail with ?thing" :after #("ask-tom") :reveal #(#(tom.id rail.id) #(ray.id rail.id) #(mina.id rail.id) #(board rail.id) #(original board) #(copy board) #(pencil board) #(note board)))
 (Beat "show-original" "show-original" ray.id
  "Ray shows the original picture: a line turns once, then turns a second time. Mina points to each turn in order. Ray says he wants his copy to preserve both turns, not invent a claim about where either line leads. Tom asks Ray to compare the actual sheets after drawing."
  "Ray shows the original picture: a line turns once, then turns a second time." :pattern "show the path picture with ?thing" :after #("visit"))
 (Beat "try-free" "try-free" ray.id
  "Ray tries to follow the first turn with the picture loose on the board. The sheet slides under his hand, so he stops before drawing a complete copy. Mina holds her hand back and asks whether a fixed picture would help. The original and the blank copy stay separate on the board."
  "Ray tries to follow the first turn with the picture loose on the board." :pattern "try the loose picture with ?thing" :after #("show-original"))
 (Beat "ask-clip" "ask-clip" tom.id
  "Tom agrees to shift the shop spring clip for this practice. He will clip Ray’s original to the board without giving the clip away. Ray agrees to let Mina see the picture during the check and to decide afterward which sheet to give her. The clip itself is not permission for anyone to keep Ray’s work."
  "Tom agrees to shift the shop spring clip for this practice." :pattern "ask ?thing to hold the picture" :after #("try-free"))
 (Beat "clip" "clip" tom.id
  "Tom moves the actual spring clip from its rail shelf to the board and clips Ray’s original picture in place. The blank copy is still separate on the board. Ray can follow the original without holding its edge, and Tom keeps responsibility for the shop clip."
  "Tom moves the actual spring clip from its rail shelf to the board and clips Ray’s original picture in place." :pattern "clip the original picture with ?thing" :after #("ask-clip") :reveal #(#(clip.id board) #(original clip.id)))
 (Beat "draw-first" "draw-first" ray.id
  "Ray follows the fixed original and draws the first turn on the separate copy. Mina checks it against the first turn on the original. The copy does not yet have the second turn, and neither sheet has been given to her."
  "Ray follows the fixed original and draws the first turn on the separate copy." :pattern "draw the first turn with ?thing" :after #("clip") :reveal #(#(first copy)))
 (Beat "draw-second" "draw-second" ray.id
  "Ray follows the original again and adds the second turn to the actual copy. The two separate turn marks now sit on that copy. Tom keeps the original fixed with the clip. Mina asks to compare both turns before she receives a sheet."
  "Ray follows the original again and adds the second turn to the actual copy." :pattern "draw the second turn with ?thing" :after #("draw-first") :reveal #(#(second copy)))
 (Beat "check-copy" "check-copy" mina.id
  "Mina points to the first turn on the original and the first on the copy, then does the same for the second turn. The order matches in this small picture. She says that a checked copy would serve her walk reminder; this check does not make the picture a map of actual streets."
  "Mina points to the first turn on the original and the first on the copy, then does the same for the second turn." :pattern "compare both picture turns with ?thing" :after #("draw-second"))
 (Beat "discuss" "discuss" ray.id
  "Ray compares the two physical sheets. He can give Mina the checked copy and leave his original clipped at the rail, or give Mina his original and allow the checked copy to remain clipped for the next visitor. Mina says either one is useful. Ray will say which sheet may stay before Tom changes the display."
  "Ray compares the two physical sheets." :pattern "discuss which picture to give with ?thing" :after #("check-copy"))
 (Beat "choose-copy" "choose-copy" ray.id
  "Ray chooses to give Mina the checked copy and permits his original to remain at the public rail for the next visitor. Mina agrees to take the copy. The copy remains on the board until Ray actually hands it to her; the original is still clipped."
  "Ray chooses to give Mina the checked copy and permits his original to remain at the public rail for the next visitor." :pattern "choose to give mina the copy with ?thing" :after #("discuss") :group "choice")
 (Beat "give-copy" "give-copy" ray.id
  "Ray gives Mina the actual checked copy and she accepts it. Its two turn marks remain on that sheet. Ray’s original stays in the shop clip at the rail. Tom writes COPY TO MINA; ORIGINAL AT RAIL on the separate plan card."
  "Ray gives Mina the actual checked copy and she accepts it." :pattern "give the copy to mina with ?thing" :after #("choose-copy") :reveal #(#(copy mina.id)))
 (Beat "check-copy-plan" "check-copy-plan" tom.id
  "Tom points to Mina holding the checked copy and Ray’s original still clipped at the rail. Mina confirms she has received the copy, not merely been promised it. Ray confirms the original may stay at the public rail for the next visitor. The clip still belongs to the shop."
  "Tom points to Mina holding the checked copy and Ray’s original still clipped at the rail." :pattern "check the copy handoff with ?thing" :after #("give-copy"))
 (Beat "finish-copy" "finish-copy" mina.id
  "Mina holds the checked copy with both turns. Ray’s original remains clipped at the public rail under his permission, and the plan card records who has which sheet. Tom retains responsibility for the shop clip; nobody has taken it away."
  "Mina holds the checked copy with both turns." :pattern "finish the copy handoff with ?thing" :after #("check-copy-plan") :group "ending")
 (Beat "choose-original" "choose-original" ray.id
  "Ray chooses to give Mina his original and permits the checked copy to remain at the public rail for the next visitor. Mina agrees. Tom must actually exchange the sheets in the clip before Ray can hand her the original; neither action has happened yet."
  "Ray chooses to give Mina his original and permits the checked copy to remain at the public rail for the next visitor." :pattern "choose to give mina the original with ?thing" :after #("discuss") :group "choice")
 (Beat "exchange" "exchange" tom.id
  "Tom removes Ray’s original from the clip and places it on the board. He puts the actual checked copy, with both turn marks, in the same shop clip. The original is not yet in Mina’s hands. Ray has allowed the copy to stay at the public rail."
  "Tom removes Ray’s original from the clip and places it on the board." :pattern "exchange the picture sheets with ?thing" :after #("choose-original") :reveal #(#(original board) #(copy clip.id)))
 (Beat "give-original" "give-original" ray.id
  "Ray gives Mina the actual original picture and she accepts it. The checked copy with both turn marks remains clipped at the rail. Tom writes ORIGINAL TO MINA; COPY AT RAIL on the separate plan card. The shop clip remains under Tom’s care."
  "Ray gives Mina the actual original picture and she accepts it." :pattern "give the original to mina with ?thing" :after #("exchange") :reveal #(#(original mina.id)))
 (Beat "check-original-plan" "check-original-plan" tom.id
  "Tom points to Mina holding Ray’s original and the checked copy in the clip. Mina confirms she has received the original. Ray confirms the copy may stay at the public rail for the next visitor. The shop clip has not been lent or taken away."
  "Tom points to Mina holding Ray’s original and the checked copy in the clip." :pattern "check the original handoff with ?thing" :after #("give-original"))
 (Beat "finish-original" "finish-original" mina.id
  "Mina holds Ray’s original picture. The checked copy with both turn marks remains clipped at the public rail under Ray’s permission, and the plan card records who has which sheet. Tom retains responsibility for the shop clip."
  "Mina holds Ray’s original picture." :pattern "finish the original handoff with ?thing" :after #("check-original-plan") :group "ending")
 (Beat "ask-original" "ask-original" ray.id
  "Ray says his original is on the work board."
  "Ray says his original is on the work board.." :pattern "ask ?thing where the original is" :after #("visit"))
 (Beat "ask-copy" "ask-copy" mina.id
  "Mina says the blank copy is on the work board."
  "Mina says the blank copy is on the work board.." :pattern "ask ?thing where the copy is" :after #("visit"))
 (Beat "ask-clip-place" "ask-clip-place" tom.id
  "Tom says the shop clip is on its rail shelf."
  "Tom says the shop clip is on its rail shelf.." :pattern "ask ?thing where the shop clip is" :after #("visit"))
 ) :rooms [road.id shop.id rail.id] :cast {tom.id road.id ray.id road.id mina.id road.id} :props {clip.id rail.id board None original None copy None first None second None pencil None note None}
 :local {board (Entity "feature" "the picture work board" #("picture board" "board") "A board for Ray's picture and copy.") original (Entity "feature" "Ray's original picture" #("original picture" "original") "Ray's drawing with two turns.") copy (Entity "feature" "Ray's copy sheet" #("copy sheet" "copy") "A separate sheet for Ray's copy.") first (Entity "feature" "the copied first turn" #("first turn") "The first turn drawn on the copy.") second (Entity "feature" "the copied second turn" #("second turn") "The second turn drawn on the copy.") pencil (Entity "feature" "the picture pencil" #("picture pencil" "pencil") "A pencil for the separate copy.") note (Entity "feature" "the picture plan card" #("plan card") "A separate record of the handoff.")}
 :fixtures [clip.id board original copy first second pencil note] :open-holders {board "on" clip.id "on" copy "on"} :aliases {tom.id #("tom") ray.id #("ray") mina.id #("mina") clip.id #("spring clip" "clip")} :answers {"where is the original picture" original-answer "where is the copy sheet" copy-answer "where is the shop clip" clip-answer "what does the picture plan say" note-answer} :village v))
(defclass MeasurePicture [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "give-original") (not (in "exchange" self.story))) "Tom must first exchange the sheets, after Ray chooses that handoff.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-original") (.play-beat (super) (beat._replace :reply (original-answer self))) (= beat.id "ask-copy") (.play-beat (super) (beat._replace :reply (copy-answer self))) (= beat.id "ask-clip-place") (.play-beat (super) (beat._replace :reply (clip-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item original) (original-answer self) (= item copy) (copy-answer self) (= item clip.id) (clip-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv asking-here "measure-picture-borrowed-asking-card" strip "measure-picture-public-turn-strip"
      strip-first "measure-picture-public-first" strip-second "measure-picture-public-second")
(defn showing-answer [w]
 (cond (in "finish-strip" w.story) "Ray and Mina agreed what to show. Two plain turn marks stay on a separate strip at the rail."
       (in "finish-spoken" w.story) "Ray and Mina agreed what to show. They said the two turns in order and kept their sheets."
       (in "mark-strip" w.story) "The new strip has two marks, and Ray has yet to leave it at the rail."
       (in "private-handoff" w.story) "Ray has his original. Mina has the checked copy. They can still choose how to share the turns."
       (in "ask-with-card" w.story) "Ray and Mina agreed that each would keep a sheet. Both sheets are still at the work board."
       True "Ray and Mina have yet to use the asking card."))
(defclass PictureWithPermission [MeasurePicture]
 (setv import-views {#("dovecote-em-tin-agreement" "nell-owner-asking-card")
                     (ItemView asking-here (Entity "item" "Nell's asking card" #("asking card") asking-detail))}
       answers (| MeasurePicture.answers {"what did the asking card change" showing-answer})
       entities (| MeasurePicture.entities
                   {strip (Entity "feature" "plain turn strip" #("turn strip") "A separate strip for the two turn marks Ray agreed to share.")
                    strip-first (Entity "feature" "first mark on the strip" #("first strip mark") "The first turn from Ray's picture.")
                    strip-second (Entity "feature" "second mark on the strip" #("second strip mark") "The turn that follows the first.")})
       starting-positions (| MeasurePicture.starting-positions {strip None strip-first None strip-second None})
       open-holders (| MeasurePicture.open-holders {strip "on"})
       linked-outcomes {"story" {"finish-strip" #("turn-strip-on-the-rail" "Ray leaves a separate turn strip at the rail.")
                                 "finish-spoken" #("two-turns-said-aloud" "Ray and Mina share the turns aloud and keep their own sheets.")}}
       beats (+ MeasurePicture.beats #(
        (Beat "ask-with-card" "ask-with-card" ray.id
         "Tom puts Nell's asking card on the board and reads it aloud. Ray considers both pictures. ‘I'd like my own one back,’ he says. He offers Mina the checked copy to keep. Mina agrees and asks what she can share here. ‘The order of the turns,’ says Ray. ‘We can leave two marks or say them now.’ The sheets have yet to move."
         "Ray and Mina agreed that they would keep their own sheets." :after #("discuss") :carry #(asking-here) :group "choice"
         :pattern "agree what to show with ?thing" :reveal #(#(asking-here board)))
        (Beat "private-handoff" "private-handoff" tom.id
         "Tom releases the shop clip and gives Ray his original. Ray hands the checked copy to Mina, who accepts it. Tom returns the clip to the rail shelf and writes who has each sheet on the plan card. Ray and Mina can still decide how to share the two turns."
         "Tom returned the original to Ray, and Mina accepted the checked copy." :after #("ask-with-card")
         :pattern "give both sheets to their readers with ?thing"
         :reveal #(#(original ray.id) #(copy mina.id) #(clip.id rail.id)))
        (Beat "mark-strip" "mark-strip" ray.id
         "Ray asks Mina to check a small separate strip. He puts the first turn mark on it, then the second. Mina reads those marks in the same order from her copy. ‘Those two can stay for the next visitor,’ Ray says. They keep their sheets in hand while the strip lies on the board."
         "Ray made two plain marks on the separate strip." :after #("private-handoff") :group "share-turns"
         :pattern "make a plain turn strip with ?thing" :reveal #(#(strip board) #(strip-first strip) #(strip-second strip)))
        (Beat "finish-strip" "finish-strip" tom.id
         "Ray sets his plain strip at the public rail. Mina points to both marks and keeps her checked copy. Tom gives Nell's asking card back to you."
         "Only the separate strip stays at the public rail." :after #("mark-strip") :pattern "leave the turn strip with ?thing"
         :reveal #(#(strip rail.id) #(asking-here "pack")))
        (Beat "finish-spoken" "finish-spoken" ray.id
         "‘First turn here,’ Ray says, pointing to the turn on his sheet. Mina points to the turn that comes next on her copy and says it is second. Tom asks if they want to leave a strip. Ray would like to leave the rail clear. Mina agrees and Tom gives back Nell's card."
         "Ray and Mina said the two turns in order and left the rail clear of their work." :after #("private-handoff") :group "share-turns"
         :pattern "say the two turns with ?thing" :reveal #(#(asking-here "pack"))))))
 (defn take [self item]
  (when (and (= item asking-here) (= (.get self.positions item) board))
   (raise (RuleError "Tom will give back Nell's card after they share the turns.")))
  (.take (super) item)))
(setv story-type PictureWithPermission entry-room road.id anchor-facts #("maplefold-menswear-measure-rail-spring-clip" "maplefold-menswear-measure-rail" "maplefold-menswear" "maple-drive" "tom-soto" "ray-soto" "mina-soto") walkthroughs {"finish-copy" #("ask ray about the path picture" "ask mina about the picture" "ask tom about holding the picture" "visit the picture rail with tom" "go to maplefold menswear" "go to measure rail" "show the path picture with ray" "try the loose picture with ray" "ask tom to hold the picture" "clip the original picture with tom" "draw the first turn with ray" "draw the second turn with ray" "compare both picture turns with mina" "discuss which picture to give with ray" "choose to give mina the copy with ray" "give the copy to mina with ray" "check the copy handoff with tom" "finish the copy handoff with mina") "finish-original" #("ask ray about the path picture" "ask mina about the picture" "ask tom about holding the picture" "visit the picture rail with tom" "go to maplefold menswear" "go to measure rail" "show the path picture with ray" "try the loose picture with ray" "ask tom to hold the picture" "clip the original picture with tom" "draw the first turn with ray" "draw the second turn with ray" "compare both picture turns with mina" "discuss which picture to give with ray" "choose to give mina the original with ray" "exchange the picture sheets with tom" "give the original to mina with ray" "check the original handoff with tom" "finish the original handoff with mina")})
(setv optional-walkthroughs {"finish-copy" #("ask ray about the path picture" "ask mina about the picture" "ask tom about holding the picture" "visit the picture rail with tom" "go to maplefold menswear" "go to measure rail" "ask ray where the original is" "ask mina where the copy is" "ask tom where the shop clip is" "show the path picture with ray" "try the loose picture with ray" "ask tom to hold the picture" "clip the original picture with tom" "draw the first turn with ray" "draw the second turn with ray" "compare both picture turns with mina" "discuss which picture to give with ray" "choose to give mina the copy with ray" "give the copy to mina with ray" "check the copy handoff with tom" "finish the copy handoff with mina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

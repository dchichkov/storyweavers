"Ask Ron About the Cuff"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) step (v.fact "maplefold-menswear-fitting-step") shop (v.one step.id "building") road (v.one shop.id "street") tom (v.one shop.id "stewards") ray (v.fact "ray-soto") ron (v.fact "ron-ford") mat (v.fact "maplefold-menswear-fitting-step-grip-mat") coat "fitting-ask-coat" cuff "fitting-ask-cuff" fold "fitting-ask-fold-place" clip "fitting-ask-clip" tray "fitting-ask-tray" card "fitting-ask-card" view "fitting-ask-visible-cuff")
(assert (= "public" (get step.fields "access"))) (assert (= "outside" (get step.fields "setting"))) (assert (shop.allowed? "manage" tom.id)) (assert (in tom.id (ray.targets "parent"))) (assert (in ron.id (tom.targets "neighbor"))) (assert (= shop.id (mat.one "owner"))) (assert (= step.id (get (v.initial-placement mat.id) 0)))
(defn permission [w] (cond (in "choose-fold" w.story) "Ron asked Tom for the specific temporary cuff fold; that is not permission to sew or cut." (in "choose-note" w.story) "Ron asked Ray for a note and did not permit a cuff fold." (in "ask-help" w.story) "Ron wants to be asked before anyone touches his coat and has not yet chosen a plan." True "Ron has not yet explained what help he wants."))
(defn cuff-answer [w] (cond (in "fold-cuff" w.story) "Tom made Ron's requested temporary cuff fold and put the removable clip on it." (in "set-up" w.story) "Ron's cuff remains unfolded; no one has made a fold." True "Ron has not yet shown the cuff."))
(defn note-answer [w] (cond (in "write-note" w.story) "Ray wrote Ron's wish to consider a cuff fold later; Ron holds that card." (in "set-up" w.story) "The separate card is blank." True "The note card has not yet been set out."))
(setv base (connected-story "Ask Ron About the Cuff" road.id
 "Ron wants to consider the cuff of his coat at the public Fitting Step. He asks to be consulted before anyone touches it. Tom can make a temporary fold with Ron's permission, or Ray can write Ron's wish for a later visit while the cuff stays unchanged."
 "Ask Ron what help he wants and carry out only the fitting choice he permits."
 {"finish-fold" #("finish-fold" "Ron keeps the temporary fold with its removable clip.") "finish-note" #("finish-note" "Ron keeps the cuff unfolded and takes his own fitting note.")}
 #(
 (Beat "ask-ron" "ask-ron" ron.id
  "Ron brings his own coat to the public Fitting Step at Maplefold Menswear. He is wearing it over his clothes and wants to consider its long cuff. He says he can move his arm, but would like to be asked before anyone touches or changes the coat. Tom and Ray listen; no repair has been agreed."
  "Ron brings his own coat to the public Fitting Step at Maplefold Menswear." :pattern "ask ?thing about the fitting")
 (Beat "ask-tom" "ask-tom" tom.id
  "Tom manages the shop. He can make a temporary cuff fold if Ron asks him to, or keep his hands off while Ron describes a later change on a separate card. Tom says either choice belongs to Ron. The grip mat belongs to the shop and stays at the public step; it is not a visitor's mat to take."
  "Tom manages the shop." :pattern "ask ?thing about fitting help" :after #("ask-ron"))
 (Beat "ask-ray" "ask-ray" ray.id
  "Ray offers to write Ron's own words on a small card if Ron wants to leave the cuff as it is today. Ray will read the words back and let Ron decide what they mean. He will not touch the coat or treat a note as permission for Tom to sew. Ron says he wants to hear both options first."
  "Ray offers to write Ron's own words on a small card if Ron wants to leave the cuff as it is today." :pattern "ask ?thing about the card" :after #("ask-tom"))
 (Beat "visit" "visit" tom.id
  "Tom brings Ron and Ray to the public Fitting Step outside the shop. The shop grip mat stays in its usual place; the group stands at a clear side place without moving it or blocking the path. Ron keeps his coat on over his clothes. A separate waiting tray and blank card are nearby."
  "Tom brings Ron and Ray to the public Fitting Step outside the shop." :pattern "visit the fitting step with ?thing" :after #("ask-ray") :reveal #(#(tom.id step.id) #(ray.id step.id) #(ron.id step.id)))
 (Beat "set-up" "set-up" ron.id
  "Ron holds out the cuff of his own coat for the others to see. The cuff is unfolded and no one else touches it. Tom places a small removable clip on the separate tray, alongside the blank card. Ron can ask Tom for a temporary fold, or ask Ray to write a note and leave the cuff unchanged."
  "Ron holds out the cuff of his own coat for the others to see." :pattern "show the coat cuff with ?thing" :after #("visit") :reveal #(#(coat ron.id) #(cuff coat) #(fold coat) #(tray step.id) #(clip tray) #(card tray) #(view step.id)))
 (Beat "check-movement" "check-movement" ron.id
  "Ron bends and straightens his own arm while wearing the coat. The long cuff moves with it, and Ron says he can show where he might want it folded. Tom watches without touching. This is Ron's report about this coat today, not a general claim about how a coat should fit."
  "Ron bends and straightens his own arm while wearing the coat." :pattern "move the coat sleeve with ?thing" :after #("set-up"))
 (Beat "ask-help" "ask-help" ron.id
  "Ron says, ‘Please ask before touching.’ He would accept Tom making one temporary fold and holding it with the removable clip, but only if he chooses that help. He could instead leave the cuff unfolded and ask Ray to write down his wish for a later visit. He has not yet given permission for either action."
  "Ron says, ‘Please ask before touching." :pattern "ask ?thing what help he wants" :after #("check-movement"))
 (Beat "hear-tom" "hear-tom" tom.id
  "Tom explains that the fold would be temporary: he would turn the cuff only where Ron points and hold it with the separate removable clip. He would not cut or sew the coat. Ron can ask him to stop. If Ron chooses the note, Tom will leave the cuff and clip untouched."
  "Tom explains that the fold would be temporary: he would turn the cuff only where Ron points and hold it with the separate removable clip." :pattern "ask ?thing about the temporary fold" :after #("ask-help"))
 (Beat "hear-ray" "hear-ray" ray.id
  "Ray says he can write ‘Ron wants to consider a cuff fold later’ on the card and read it back. The note does not authorize a fold or sewing today. Ron can keep wearing the coat with the cuff unfolded and can bring the card back if he chooses. Tom agrees not to treat a note as an order."
  "Ray says he can write ‘Ron wants to consider a cuff fold later’ on the card and read it back." :pattern "ask ?thing about the later note" :after #("hear-tom"))
 (Beat "discuss" "discuss" ron.id
  "Ron repeats the difference. Tom can touch and temporarily fold this cuff only after Ron asks, leaving the removable clip on it. Or Ray can write Ron's wish while everyone leaves the cuff as it is. Ron owns the coat and may choose either. The group has not yet made a fold or written a plan."
  "Ron repeats the difference." :pattern "discuss the fitting choices with ?thing" :after #("hear-ray"))
 (Beat "choose-fold" "choose-fold" ron.id
  "Ron chooses the temporary fold and asks Tom to touch his cuff for that purpose. He points to the place he wants turned. Tom repeats that the clip is removable and waits for Ron to say yes. Ron agrees to this fold, not to cutting, sewing, or a different change. The cuff is still unfolded until Tom moves it."
  "Ron chooses the temporary fold and asks Tom to touch his cuff for that purpose." :pattern "choose toms temporary fold with ?thing" :after #("discuss") :group "choice")
 (Beat "fold-cuff" "fold-cuff" tom.id
  "Tom turns the actual cuff at the place Ron pointed to and puts the separate removable clip on the fold. Ron keeps wearing the coat and checks his arm can move as he wants. He says the temporary fold is the help he requested. The blank note remains on the tray; nothing has been sewn or cut."
  "Tom turns the actual cuff at the place Ron pointed to and puts the separate removable clip on the fold." :pattern "fold rons cuff with ?thing" :after #("choose-fold") :reveal #(#(cuff fold) #(clip cuff)))
 (Beat "check-fold" "check-fold" ron.id
  "Ron bends and straightens his arm again and looks at the actual folded cuff and removable clip. He says he wants to keep the fold for now. Tom agrees not to turn this limited permission into a repair order. Ray leaves the blank card on the tray. The shop grip mat remains at the step."
  "Ron bends and straightens his arm again and looks at the actual folded cuff and removable clip." :pattern "check the temporary cuff with ?thing" :after #("fold-cuff"))
 (Beat "finish-fold" "finish-fold" tom.id
  "Ron finishes the fitting with his coat cuff temporarily folded and the removable clip holding it. Tom records no sewing order. Ray's card stays blank on the tray. Ron may decide later whether to remove the clip or ask for a different change; that later action has not happened."
  "Ron finishes the fitting with his coat cuff temporarily folded and the removable clip holding it." :pattern "finish the temporary fitting with ?thing" :after #("check-fold") :group "ending")
 (Beat "choose-note" "choose-note" ron.id
  "Ron chooses to leave his cuff unfolded and asks Ray to write his wish for a later visit. Tom agrees not to touch the cuff. The removable clip stays on its tray, and the card is still blank until Ray writes. Ron's choice does not authorize a fold, sewing, or any other change."
  "Ron chooses to leave his cuff unfolded and asks Ray to write his wish for a later visit." :pattern "choose the later fitting note with ?thing" :after #("discuss") :group "choice")
 (Beat "write-note" "write-note" ray.id
  "Ray writes on the separate card: ‘Ron wants to consider a cuff fold later.’ He reads it back. Ron says the words describe his wish and takes the card. His actual cuff remains unfolded, and the removable clip remains on the tray. Tom has not touched or changed the coat."
  "Ray writes on the separate card: ‘Ron wants to consider a cuff fold later." :pattern "write rons fitting note with ?thing" :after #("choose-note") :reveal #(#(card ron.id)))
 (Beat "check-note" "check-note" ron.id
  "Ron reads the card in his hand and checks his cuff is still unfolded. Ray confirms he wrote only what Ron asked him to write. Tom says the note is for a future conversation, not an order to sew or to fold the cuff. The shop mat stays in place and the clip stays on its tray."
  "Ron reads the card in his hand and checks his cuff is still unfolded." :pattern "check the fitting note with ?thing" :after #("write-note"))
 (Beat "finish-note" "finish-note" tom.id
  "Ron keeps the separate note and wears his coat with its cuff unfolded. The removable clip remains unused on the tray. Tom has not touched, cut or sewn the coat. Ray wrote Ron's words, and a later fitting remains Ron's choice rather than a promised appointment."
  "Ron keeps the separate note and wears his coat with its cuff unfolded." :pattern "finish the later fitting note with ?thing" :after #("check-note") :group "ending")
 (Beat "ask-mat" "ask-mat" tom.id
  "Tom says the Fitting Step grip mat belongs to the shop. He may shift or lend it, but has not offered it here. It stays at the step while Ron and the others use a clear side place. The visitor cannot take it, and neither fitting plan needs the mat to be moved."
  "Tom says the Fitting Step grip mat belongs to the shop." :pattern "ask ?thing about the fitting mat" :after #("visit"))
 (Beat "ask-touch" "ask-touch" ron.id
  "Ron says he wants to be asked before anyone touches his coat. He can permit a specific temporary fold or choose a note instead. Permission to look at the cuff is not permission to fold or sew it. He has not yet made his choice."
  "Ron says he wants to be asked before anyone touches his coat." :pattern "ask ?thing about touching the cuff" :after #("ask-help"))
 ) :rooms [road.id shop.id step.id] :cast {tom.id road.id ray.id road.id ron.id road.id} :props {mat.id step.id coat None cuff None fold None clip None tray None card None view None}
 :local {coat (Entity "feature" "Ron's coat" #("ron coat" "coat") "Ron's own coat, worn over his clothes.") cuff (Entity "feature" "Ron's coat cuff" #("coat cuff" "cuff") "The cuff Ron is thinking about.") fold (Entity "feature" "the temporary fold place" #("fold place") "The place Ron may ask Tom to fold.") clip (Entity "feature" "the removable cuff clip" #("cuff clip" "clip") "A separate removable clip for a temporary fold.") tray (Entity "feature" "the fitting tray" #("fitting tray" "tray") "A separate tray for the clip and card.") view (Entity "feature" "the visible cuff view" #("visible cuff" "cuff view") "A view of the cuff Ron is wearing, not a separate cuff.") card (Entity "feature" "Ron's fitting note" #("fitting note" "note") "A separate card for Ron's own words.")}
 :fixtures [mat.id coat cuff fold clip tray card view] :open-holders {coat "on" cuff "on" fold "on" tray "on"} :aliases {tom.id #("tom") ray.id #("ray") ron.id #("ron") mat.id #("grip mat")} :answers {"what help did ron permit" permission "what happened to rons cuff" cuff-answer "what does the fitting note say" note-answer "where is the grip mat" (fn [w] (at-item w mat.id))} :village v))
(defclass FittingAsk [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "fold-cuff") (not (in "choose-fold" self.story))) "Ron has not asked Tom to touch and fold the cuff.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-touch") (or (in "choose-fold" self.story) (in "choose-note" self.story))) (.play-beat (super) (beat._replace :reply (permission self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item view) (cuff-answer self) (= item cuff) (cuff-answer self) (= item card) (note-answer self) True (.description (super) item))))
(setv story-type FittingAsk entry-room road.id anchor-facts #("maplefold-menswear-fitting-step" "maplefold-menswear-fitting-step-grip-mat" "maplefold-menswear" "maple-drive" "tom-soto" "ray-soto" "ron-ford")
 walkthroughs {"finish-fold" #("ask ron about the fitting" "ask tom about fitting help" "ask ray about the card" "visit the fitting step with tom" "go to fitting step" "show the coat cuff with ron" "move the coat sleeve with ron" "ask ron what help he wants" "ask tom about the temporary fold" "ask ray about the later note" "discuss the fitting choices with ron" "choose toms temporary fold with ron" "fold rons cuff with tom" "check the temporary cuff with ron" "finish the temporary fitting with tom") "finish-note" #("ask ron about the fitting" "ask tom about fitting help" "ask ray about the card" "visit the fitting step with tom" "go to fitting step" "show the coat cuff with ron" "move the coat sleeve with ron" "ask ron what help he wants" "ask tom about the temporary fold" "ask ray about the later note" "discuss the fitting choices with ron" "choose the later fitting note with ron" "write rons fitting note with ray" "check the fitting note with ron" "finish the later fitting note with tom")})
(setv optional-walkthroughs {"finish-note" #("ask ron about the fitting" "ask tom about fitting help" "ask ray about the card" "visit the fitting step with tom" "go to fitting step" "ask tom about the fitting mat" "show the coat cuff with ron" "move the coat sleeve with ron" "ask ron what help he wants" "ask ron about touching the cuff" "ask tom about the temporary fold" "ask ray about the later note" "discuss the fitting choices with ron" "choose the later fitting note with ron" "write rons fitting note with ray" "check the fitting note with ron" "finish the later fitting note with tom")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

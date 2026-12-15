"The Paper Under the Scraps"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) brush (v.fact "elm-turn-shelter-corner-bench-bench-brush") bench (v.one brush.id "kept-at") shelter (v.one brush.id "owner") road (v.one bench.id "street") lise (v.one shelter.id "stewards") sami (v.fact "sami-park") tao (v.fact "tao-park") table "brush-find-table" tray "brush-find-tray" wait "brush-find-wait" sleeve "brush-find-sleeve" note "brush-find-note" scraps "brush-find-scraps" drawing "brush-find-drawing")
(assert (= "public" (get shelter.fields "access"))) (assert (= "public" (get bench.fields "access"))) (assert (= shelter.id (bench.one "building"))) (assert (shelter.allowed? "manage" lise.id)) (assert (brush.allowed? "lend" lise.id)) (assert (not (brush.allowed? "take" sami.id))) (assert (= #(bench.id "shelf") (v.initial-placement brush.id)))
(defn brush-answer [w] (cond (= (.get w.positions brush.id) sami.id) "Sami holds the shelter brush under the short loan." (= (.get w.positions brush.id) lise.id) "Lise holds the returned brush before putting it away." (= (.get w.positions brush.id) bench.id) (if (in "stow" w.story) "Lise returned the shelter brush to the Corner Bench shelf." "The shelter brush is at the Corner Bench shelf.") True "The shelter brush has not been set out."))
(defn paper-answer [w] (cond (= (.get w.positions drawing) tao.id) "Tao holds his own folded drawing." (= (.get w.positions drawing) sleeve) "Tao's folded drawing is in the closed sleeve under Lise's agreed care." (= (.get w.positions drawing) wait) "The folded paper is at the waiting place." (in "visit" w.story) "No separate folded paper has been found yet." True "The paper has not been set out."))
(defn scraps-answer [w] (if (= (.get w.positions scraps) tray) "The loose scraps are in the tray." "The loose scraps are on the bench."))
(defn result-answer [w] (cond (in "give" w.story) "Tao received his folded drawing directly from Lise." (in "sleeve" w.story) "Tao asked Lise to keep his folded drawing in the closed sleeve until he asks." (in "identify" w.story) "Tao identified his folded drawing but has not yet chosen the handoff." True "Tao has not yet identified a drawing."))
(defn note-answer [w] (cond (in "give" w.story) "The note says TAO HAS HIS DRAWING; SCRAPS IN TRAY." (in "sleeve" w.story) "The note says TAO DRAWING IN SLEEVE; LISE KEEPS IT UNTIL ASKED." (in "visit" w.story) "The note is blank." True "The note has not been set out."))
(setv base (connected-story "The Paper Under the Scraps" road.id
 "Sami borrows the shelter's bench brush to clear loose scraps, but stops when a folded paper appears underneath. Tao identifies it as his drawing and decides whether to collect it or ask Lise to keep it closed for him."
 "Clear only the loose scraps, return the brush and follow Tao's choice for his drawing."
 {"finish-take" #("finish-take" "Tao receives his folded drawing directly.") "finish-keep" #("finish-keep" "Lise keeps Tao's drawing in a closed sleeve until he asks.")}
 #(
 (Beat "ask-lise" "ask-lise" lise.id
  "Lise manages the public Elm Turn Shelter. Its Corner Bench brush belongs to the shelter and is kept at the bench. Loose paper scraps are on the bench, and Sami offers to clear them into a separate tray. Lise may lend him the brush for that one job; the visitor may not take it."
  "Lise manages the public Elm Turn Shelter." :pattern "ask ?thing about the bench brush")
 (Beat "ask-sami" "ask-sami" sami.id
  "Sami says he can sweep loose scraps without throwing them away before Lise checks them. He will stop if he finds a separate item among them. Lise says a clean bench does not matter more than returning someone’s paper. Sami has not yet borrowed the brush."
  "Sami says he can sweep loose scraps without throwing them away before Lise checks them." :pattern "ask ?thing about clearing the bench" :after #("ask-lise"))
 (Beat "visit" "visit" lise.id
  "Lise brings Sami to the public Corner Bench inside the shelter. Tao remains outside on Elm Turn for now. Lise sets a work table and empty scrap tray beside the bench. The shelter brush remains at its keeper shelf until Lise lends it."
  "Lise brings Sami to the public Corner Bench inside the shelter." :pattern "visit the corner bench with ?thing" :after #("ask-sami") :reveal #(#(lise.id bench.id) #(sami.id bench.id) #(table bench.id) #(tray table) #(wait table) #(sleeve table) #(note table) #(scraps bench.id) #(drawing scraps)))
 (Beat "check-scraps" "check-scraps" sami.id
  "Sami sees a small loose pile of paper scraps on the bench. The folded item underneath is not visible yet. He says he will move the pile into the tray gently and stop if another item appears. Lise keeps the shelter brush at its shelf until he asks for the short loan."
  "Sami sees a small loose pile of paper scraps on the bench." :pattern "check the loose scraps with ?thing" :after #("visit"))
 (Beat "ask-loan" "ask-loan" sami.id
  "Sami asks Lise to lend the shelter brush for this one clearing job. Lise agrees and asks him to return it directly to her afterward. The brush remains at the Corner Bench shelf until she actually hands it to him. The visitor has not been offered it."
  "Sami asks Lise to lend the shelter brush for this one clearing job." :pattern "ask lise for the brush with ?thing" :after #("check-scraps"))
 (Beat "lend" "lend" lise.id
  "Lise gives Sami the actual shelter brush for the agreed clearing job, and he accepts it. The pile remains on the bench. The brush is now in Sami’s care under a short loan; Lise still manages the shelter and expects it back."
  "Lise gives Sami the actual shelter brush for the agreed clearing job, and he accepts it." :pattern "lend the bench brush to sami with ?thing" :after #("ask-loan") :reveal #(#(brush.id sami.id)))
 (Beat "sweep" "sweep" sami.id
  "Sami uses the actual brush to move the loose scraps into the tray. A separate folded piece of paper is exposed on the bench. He stops rather than brush it away, and sets the folded piece at the waiting place without opening it. Sami still holds the borrowed brush; nobody has identified the paper yet."
  "Sami uses the actual brush to move the loose scraps into the tray." :pattern "sweep the loose scraps with ?thing" :after #("lend") :reveal #(#(scraps tray) #(drawing wait)))
 (Beat "check-paper" "check-paper" lise.id
  "Lise sees a small sun drawn on the outside of the folded paper. It is not one of the loose scraps, but the sun alone does not identify its owner. Sami says he will return the brush and they can ask Tao, who is outside. The folded paper stays closed at the waiting place."
  "Lise sees a small sun drawn on the outside of the folded paper." :pattern "check the folded paper with ?thing" :after #("sweep"))
 (Beat "return-brush" "return-brush" sami.id
  "Sami gives the actual shelter brush back to Lise and she accepts it. The short loan has ended. She holds the brush until she puts it back at the Corner Bench shelf. The loose scraps remain in the tray and the folded paper remains separate."
  "Sami gives the actual shelter brush back to Lise and she accepts it." :pattern "return the brush to lise with ?thing" :after #("check-paper") :reveal #(#(brush.id lise.id)))
 (Beat "stow" "stow" lise.id
  "Lise returns the actual shelter brush to its keeper shelf at the Corner Bench. Sami stays by the folded paper and tray. Tao is still outside and has not yet been told about the find."
  "Lise returns the actual shelter brush to its keeper shelf at the Corner Bench." :pattern "put the returned brush away with ?thing" :after #("return-brush") :reveal #(#(brush.id bench.id)))
 (Beat "call-tao" "call-tao" lise.id
  "Lise calls Tao from Elm Turn into the public Corner Bench. Tao comes inside. Lise tells him they found a folded paper with a sun on the outside; she does not open it or say it is his before he answers."
  "Lise calls Tao from Elm Turn into the public Corner Bench." :pattern "ask tao to come to the bench with ?thing" :after #("stow") :reveal #(#(tao.id bench.id)))
 (Beat "identify" "identify" tao.id
  "Tao says the folded drawing is his: he drew the small sun on its outside and left it at the shelter. He can choose to take it now or ask Lise to keep it closed for a short wait. Lise agrees to either, but has not taken custody of the paper yet."
  "Tao says the folded drawing is his: he drew the small sun on its outside and left it at the shelter." :pattern "ask ?thing about the folded paper" :after #("call-tao"))
 (Beat "discuss" "discuss" lise.id
  "Lise asks Tao whether he wants his folded drawing now or wants her to keep it in a separate closed sleeve at the bench until he asks for it. Tao says he can choose. Sami points out that the scraps are already in the tray and the shelter brush is back; neither fact decides ownership of Tao’s drawing."
  "Lise asks Tao whether he wants his folded drawing now or wants her to keep it in a separate closed sleeve at the bench until he asks for it." :pattern "discuss the drawing handoff with ?thing" :after #("identify"))
 (Beat "choose-take" "choose-take" tao.id
  "Tao chooses to take his folded drawing now. Lise agrees to hand it to him. The actual paper remains at the waiting place until she moves it. The sleeve remains empty and the drawing stays folded."
  "Tao chooses to take his folded drawing now." :pattern "choose to take the drawing with ?thing" :after #("discuss") :group "choice")
 (Beat "give" "give" lise.id
  "Lise gives the actual folded drawing to Tao and he accepts it. He keeps it closed in his hand. Sami writes a separate note: TAO HAS HIS DRAWING; SCRAPS IN TRAY. The shelter brush remains at its keeper shelf."
  "Lise gives the actual folded drawing to Tao and he accepts it." :pattern "give the drawing to tao with ?thing" :after #("choose-take") :reveal #(#(drawing tao.id)))
 (Beat "check-take" "check-take" sami.id
  "Sami points to Tao holding his own folded drawing and the separate scraps in the tray. Tao confirms he has received his paper. Lise says the brush has already been returned; the note does not say anything about the inside of the drawing."
  "Sami points to Tao holding his own folded drawing and the separate scraps in the tray." :pattern "check the direct drawing handoff with ?thing" :after #("give"))
 (Beat "finish-take" "finish-take" tao.id
  "Tao holds his own folded drawing. The loose scraps remain in the tray and the shelter brush is at its Corner Bench shelf. The separate note records the actual handoff; nobody has opened the drawing."
  "Tao holds his own folded drawing." :pattern "finish taking the drawing with ?thing" :after #("check-take") :group "ending")
 (Beat "choose-keep" "choose-keep" tao.id
  "Tao asks Lise to keep his folded drawing at the bench until he asks for it, and she agrees. The paper is still at the waiting place until she actually puts it in the sleeve. The agreement is temporary care, not a gift to the shelter."
  "Tao asks Lise to keep his folded drawing at the bench until he asks for it, and she agrees." :pattern "ask lise to keep the drawing with ?thing" :after #("discuss") :group "choice")
 (Beat "sleeve" "sleeve" lise.id
  "Lise puts Tao’s actual folded drawing into the separate closed sleeve at the table. Sami writes TAO DRAWING IN SLEEVE; LISE KEEPS IT UNTIL ASKED on the note. Lise accepts responsibility for the sleeve at the bench; the shelter brush remains at its shelf."
  "Lise puts Tao’s actual folded drawing into the separate closed sleeve at the table." :pattern "put the drawing in the sleeve with ?thing" :after #("choose-keep") :reveal #(#(drawing sleeve)))
 (Beat "check-keep" "check-keep" sami.id
  "Sami points to the closed sleeve on the table and reads the separate keeping note. Tao confirms he asked Lise to keep his folded drawing, not to open it or take ownership. The scraps remain in the tray and the brush remains returned."
  "Sami points to the closed sleeve on the table and reads the separate keeping note." :pattern "check the kept drawing plan with ?thing" :after #("sleeve"))
 (Beat "finish-keep" "finish-keep" tao.id
  "Tao’s folded drawing remains in the closed sleeve at the bench under Lise’s agreed temporary care. The scraps remain in the tray and the shelter brush is at its Corner Bench shelf. No one has opened the drawing."
  "Tao’s folded drawing remains in the closed sleeve at the bench under Lise’s agreed temporary care." :pattern "finish the kept drawing plan with ?thing" :after #("check-keep") :group "ending")
 (Beat "ask-brush" "ask-brush" lise.id
  "Lise says the brush is at the shelf."
  "Lise says the brush is at the shelf.." :pattern "ask ?thing where the brush is" :after #("visit"))
 (Beat "ask-paper" "ask-paper" sami.id
  "Sami says the paper is at the waiting place."
  "Sami says the paper is at the waiting place.." :pattern "ask ?thing where the folded paper is" :after #("sweep"))
 (Beat "ask-result" "ask-result" tao.id
  "Tao says he has not chosen a handoff."
  "Tao says he has not chosen a handoff.." :pattern "ask ?thing what happened to his drawing" :after #("identify"))
 (Beat "ask-scraps" "ask-scraps" sami.id
  "Sami says the scraps are on the bench."
  "Sami says the scraps are on the bench.." :pattern "ask ?thing where the scraps are" :after #("visit"))
 ) :rooms [road.id shelter.id bench.id] :cast {lise.id road.id sami.id road.id tao.id road.id} :props {brush.id bench.id table None tray None wait None sleeve None note None scraps None drawing None}
 :local {table (Entity "feature" "the bench work table" #("work table" "table") "A table for the tray and the drawing place.") tray (Entity "feature" "the scrap tray" #("scrap tray" "tray") "A separate tray for the loose scraps.") wait (Entity "feature" "the paper waiting place" #("waiting place") "A separate place for the folded paper.") sleeve (Entity "feature" "the closed drawing sleeve" #("drawing sleeve" "sleeve") "A separate sleeve Lise can use for temporary care.") note (Entity "feature" "the drawing handoff note" #("handoff note") "A separate note of Tao's choice.") scraps (Entity "feature" "the loose paper scraps" #("paper scraps" "scraps") "A small pile of loose scraps.") drawing (Entity "feature" "the folded paper" #("folded drawing" "folded paper" "drawing") "Tao's folded drawing, with a small sun outside.")}
 :fixtures [brush.id table tray wait sleeve note scraps drawing] :open-holders {table "on" tray "on" wait "on"} :aliases {lise.id #("lise") sami.id #("sami") tao.id #("tao") brush.id #("bench brush" "brush")} :answers {"where is the bench brush" brush-answer "where is the folded paper" paper-answer "where are the scraps" scraps-answer "what happened to taos drawing" result-answer "what does the handoff note say" note-answer} :village v))
(defclass ShelterBrush [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "lend") (not (in "ask-loan" self.story))) "Sami and Lise have not agreed to the short brush loan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-brush") (.play-beat (super) (beat._replace :reply (brush-answer self))) (= beat.id "ask-paper") (.play-beat (super) (beat._replace :reply (paper-answer self))) (= beat.id "ask-result") (.play-beat (super) (beat._replace :reply (result-answer self))) (= beat.id "ask-scraps") (.play-beat (super) (beat._replace :reply (scraps-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item brush.id) (brush-answer self) (= item drawing) (paper-answer self) (= item note) (note-answer self) True (.description (super) item))))
(setv story-type ShelterBrush entry-room road.id anchor-facts #("elm-turn-shelter-corner-bench-bench-brush" "elm-turn-shelter-corner-bench" "elm-turn-shelter" "elm-turn" "lise-clay" "sami-park" "tao-park") walkthroughs {"finish-take" #("ask lise about the bench brush" "ask sami about clearing the bench" "visit the corner bench with lise" "go to elm turn shelter" "go to corner bench" "check the loose scraps with sami" "ask lise for the brush with sami" "lend the bench brush to sami with lise" "sweep the loose scraps with sami" "check the folded paper with lise" "return the brush to lise with sami" "put the returned brush away with lise" "ask tao to come to the bench with lise" "ask tao about the folded paper" "discuss the drawing handoff with lise" "choose to take the drawing with tao" "give the drawing to tao with lise" "check the direct drawing handoff with sami" "finish taking the drawing with tao") "finish-keep" #("ask lise about the bench brush" "ask sami about clearing the bench" "visit the corner bench with lise" "go to elm turn shelter" "go to corner bench" "check the loose scraps with sami" "ask lise for the brush with sami" "lend the bench brush to sami with lise" "sweep the loose scraps with sami" "check the folded paper with lise" "return the brush to lise with sami" "put the returned brush away with lise" "ask tao to come to the bench with lise" "ask tao about the folded paper" "discuss the drawing handoff with lise" "ask lise to keep the drawing with tao" "put the drawing in the sleeve with lise" "check the kept drawing plan with sami" "finish the kept drawing plan with tao")})
(setv optional-walkthroughs {"finish-take" #("ask lise about the bench brush" "ask sami about clearing the bench" "visit the corner bench with lise" "go to elm turn shelter" "go to corner bench" "ask lise where the brush is" "ask sami where the scraps are" "check the loose scraps with sami" "ask lise for the brush with sami" "lend the bench brush to sami with lise" "sweep the loose scraps with sami" "check the folded paper with lise" "ask sami where the folded paper is" "return the brush to lise with sami" "put the returned brush away with lise" "ask tao to come to the bench with lise" "ask tao about the folded paper" "discuss the drawing handoff with lise" "ask tao what happened to his drawing" "choose to take the drawing with tao" "give the drawing to tao with lise" "check the direct drawing handoff with sami" "finish taking the drawing with tao")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

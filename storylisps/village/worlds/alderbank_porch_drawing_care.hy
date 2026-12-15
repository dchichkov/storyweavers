"The Drawing While Jules Works"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) porch (v.fact "alder-boat-store-boat-porch") store (v.one porch.id "building") road (v.one store.id "street") jules (v.one store.id "stewards") kit (v.fact "kit-vale") nora (v.fact "nora-vale") marker (v.fact "alder-boat-store-boat-porch-location-marker") drawing "porch-kit-practice-drawing" folder "porch-nora-flat-folder" table "porch-drawing-table" note "porch-drawing-note")
(assert (= "public" (get porch.fields "access")))
(assert (store.allowed? "manage" jules.id))
(assert (marker.allowed? "shift" jules.id))
(assert (= porch.id (get (v.initial-placement marker.id) 0)))
(assert (in kit.id (nora.targets "child")))
(defn result-answer [w]
 (cond
  (in "hand-nora" w.story) "Kit agreed to give the drawing to Nora to hold for Jules; Nora holds it in her folder at the porch. Jules has not received it."
  (in "choose-nora" w.story) "Kit chose to give the drawing to Nora to hold for Jules. Kit still holds it until he gives it to her."
  (in "choose-kit" w.story) "Kit kept the drawing; Nora's folder remains empty and Jules has not received the drawing."
  True "Kit has not yet made the final custody choice."))
(defn person-answer [w]
 (cond
  (= (.get w.positions folder) nora.id) "Nora is the current holder. Jules is the person meant to receive it later, not the current holder."
  (= (.get w.positions drawing) folder) "The drawing is in the open folder on the table for the fit check. Kit has not given it to Nora."
  True "Kit is the current holder. Jules is the person meant to receive it later."))
(defn scope-answer [w] "The offer is for Nora to hold one small practice drawing for Jules if its owner agrees. It does not allow changes or showing, and it does not prove delivery to Jules.")
(setv story-type (connected-story "The Drawing While Jules Works" road.id
 "At the public Boat Porch, Kit has a small practice drawing he may want to show Jules later. Jules is occupied with a separate job. Nora can offer her flat folder and hold the drawing for him if Jules agrees and Kit chooses to let her hold it. Kit can also keep it himself. A present handoff to Nora and a later delivery to Jules are separate events."
 "Check the drawing and folder, establish the limited permission, and let Kit decide who holds the page."
 {"finish-nora" #("finish-nora" "Kit gives the drawing to Nora to hold for Jules, without claiming later delivery.") "finish-kit" #("finish-kit" "Kit keeps his drawing while Jules continues his work.")}
 #((Beat "ask-kit" "ask-kit" kit.id
  "Kit holds his own small practice drawing on Wren Lane. ‘I might want Jules to look at it later,’ he says. ‘But I want to decide where it waits. Please don't put it in someone else's hands just because his name is on a note.’ Nora agrees to ask before touching it."
  "Kit identified his drawing and retained the choice of its present holder." :pattern "ask ?thing about the drawing")
 (Beat "ask-nora" "ask-nora" nora.id
  "Nora offers a flat folder that belongs to her. If Kit wants her to hold the page for Jules, she can keep it closed in the folder and give it to Jules later. She will not change or show Kit's drawing. She says Jules's agreement matters too, and the handoff to her would not mean Jules had already received it."
  "Nora offered a flat folder and limited care for Kit's drawing." :pattern "ask ?thing about holding the drawing" :after #("ask-kit"))
 (Beat "visit-porch" "visit-porch" nora.id
  "Nora takes Kit and the visitor to the public Boat Porch. Jules is here working on a separate piece at his own place; he can answer a brief question but cannot take the drawing during this check. Nora sets her empty folder on a clear table. Kit keeps the page in his own hand, and the porch marker stays at its place."
  "The group reached the public porch with Kit's drawing and Nora's empty folder." :pattern "visit the porch with ?thing" :after #("ask-nora") :reveal #(#(kit.id porch.id) #(nora.id porch.id) #(jules.id porch.id) #(table porch.id) #(drawing kit.id) #(folder table) #(marker.id porch.id) #(note table)))
 (Beat "check-page" "check-page" kit.id
  "Kit points out the edges of his small drawing and says which side carries his marks. He wants the page kept flat and does not ask Nora to add or remove anything. Jules is the intended person to see it later, but Kit has not yet chosen whether Nora will hold it. Nora waits for Kit's permission to try the folder."
  "Kit described the drawing and kept control of its use." :pattern "check the drawing with ?thing" :after #("visit-porch"))
 (Beat "check-folder" "check-folder" nora.id
  "Nora opens her own flat folder on the table. It has room for a small page and can close without a clip touching the middle of a drawing. Kit says they can try his actual page in it briefly while he watches, provided it comes back to him before he makes his decision."
  "Nora opened her folder and Kit agreed to a temporary fit check." :pattern "check the folder with ?thing" :after #("check-page"))
 (Beat "fit-page" "fit-page" kit.id
  "Kit places his own drawing inside Nora's open folder and checks that the whole page fits without folding an edge. Nora closes the folder lightly and opens it again while Kit watches. This is a fit check, not a handoff for later care; Kit has not yet decided who will hold the page."
  "Kit tested the actual drawing inside Nora's folder." :pattern "fit the drawing with ?thing" :after #("check-folder") :reveal #(#(drawing folder)))
 (Beat "return-page" "return-page" nora.id
  "Nora lifts the folder open for Kit, and Kit takes his own drawing back into his hand. He checks that the marks and edges are unchanged. The folder remains open and empty on the table. The successful fit only shows that this drawing fitted this folder; it does not decide its custody."
  "Kit took his drawing back after the folder fit check." :pattern "return the drawing to kit with ?thing" :after #("fit-page") :reveal #(#(drawing kit.id)))
 (Beat "ask-jules" "ask-jules" jules.id
  "Jules pauses his separate work long enough to answer Kit. ‘Nora may hold one small practice drawing for me here if its owner agrees,’ he says. ‘I am the person you mean to give it to later. Nora must not change it or show it on my behalf, and I have not received it while it is with her.’ Nora says she is willing to follow those terms."
  "Jules agreed that Nora may hold one drawing for him if Kit agrees." :pattern "ask ?thing about nora holding it" :after #("return-page"))
 (Beat "compare" "compare" kit.id
  "Kit compares the possible next steps. He can keep his own drawing while Jules works, or give it to Nora in her tested folder for her to hold for Jules if Jules agrees. Nora will not open it to show anyone. Kit says the present holder should be recorded, and any later handoff to Jules must happen separately."
  "Kit compared keeping his page with an agreed temporary hold by Nora." :pattern "compare the drawing plans with ?thing" :after #("return-page"))
 (Beat "choose-nora" "choose-nora" kit.id
  "Kit chooses to give Nora his drawing to hold for Jules. He repeats the limits: it stays unchanged in her folder and is intended for Jules later. Nora agrees and holds the empty folder ready. The choice is not yet the actual handoff, and Jules has not received the page."
  "Kit chose Nora to hold the drawing for Jules under the stated limits." :pattern "choose nora to hold it with ?thing" :after #("compare") :group "choice")
 (Beat "hand-nora" "hand-nora" kit.id
  "Kit puts his drawing into Nora's folder and gives the folder to her. Nora takes it and closes it; she now holds the page for Jules. Jules continues his separate work and has not taken the drawing. Kit and Nora write the present holder and person meant to receive it on the separate note."
  "Kit physically gave the drawing in the folder to Nora, not Jules." :pattern "give the drawing to nora with ?thing" :after #("choose-nora") :reveal #(#(drawing folder) #(folder nora.id)))
 (Beat "finish-nora" "finish-nora" nora.id
  "Nora holds her closed folder containing Kit's drawing at Boat Porch. Kit agreed to this hold, and Jules is the person meant to receive it later. The note says Nora holds it now; it does not claim Jules has received it. Any later transfer will need to happen as a separate event."
  "Nora holds Kit's drawing for Jules; later delivery remains undone." :pattern "finish noras hold with ?thing" :after #("hand-nora") :group "ending")
 (Beat "choose-kit" "choose-kit" kit.id
  "Kit chooses to keep his drawing himself while Jules works. Nora agrees and leaves her empty folder open on the table. Jules's possible agreement to a hold does not require Kit to give the page away. Kit can decide later whether to show it to Jules."
  "Kit chose to keep his own drawing for now." :pattern "choose to keep the drawing with ?thing" :after #("compare") :group "choice")
 (Beat "record-kit" "record-kit" nora.id
  "Nora writes on the separate note that Kit keeps the drawing and Jules is the intended person to see it later. Kit checks the words and keeps the page in his hand. The tested folder is empty on the table. The note records this decision without claiming a handoff."
  "Nora recorded that Kit remains the holder." :pattern "record kits choice with ?thing" :after #("choose-kit"))
 (Beat "finish-kit" "finish-kit" kit.id
  "Kit still holds his practice drawing at the public porch. Nora's folder remains empty on the table and Jules continues his separate work. The note says Kit kept the page; nobody claims that Nora or Jules received it. Kit thanks Nora for letting him choose after the fit check."
  "Kit kept his drawing and the folder remains empty." :pattern "finish kits choice with ?thing" :after #("record-kit") :group "ending")
 (Beat "ask-marker" "ask-marker" jules.id
  "Jules points to the Boat Porch location marker. It belongs to the boat store and identifies the public place; it is not part of Kit's drawing or Nora's folder. Although he may shift it as steward, the group leaves it at the porch while making the separate custody decision."
  "Jules kept the porch marker separate from the drawing." :pattern "ask ?thing about the marker" :after #("visit-porch"))
 (Beat "ask-change" "ask-change" kit.id
  "Kit says his drawing is a practice page, but it still belongs to him. He has not invited anyone to add marks or show it to another person. A plan to hold it for Jules is narrower than permission to change it, and Kit may keep it instead."
  "Kit retained control over changes and showing his own page." :pattern "ask ?thing about changes" :after #("check-page"))
 (Beat "ask-later" "ask-later" nora.id
  "Nora says that if Kit gives her the page, she will hold it for Jules, not claim he already has it. She can tell him she is holding it when his separate work allows. A later physical transfer would need another step, and the note will not invent that step."
  "Nora distinguished holding a page from a later transfer to Jules." :pattern "ask ?thing about later" :after #("return-page"))
 (Beat "ask-fit" "ask-fit" kit.id
  "Kit says he checked his actual drawing in this actual folder and took it back afterward. That showed the edges could lie flat during the check. It did not give the folder to him or give the drawing to Nora; both objects returned to their earlier holders before his choice."
  "Kit distinguished a fit test from a custody handoff." :pattern "ask ?thing about the fit" :after #("return-page"))
 (Beat "ask-note" "ask-note" nora.id
  "Nora says the note can name Kit as the owner, Jules as the person meant to receive it, and either Kit or Nora as the actual present holder. It should not say that Jules received the drawing while he is still occupied with the separate job. Kit agrees to check the words after choosing."
  "Nora explained how the note will distinguish owner, holder, and person meant to receive it." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id store.id porch.id] :cast {kit.id road.id nora.id road.id jules.id road.id}
 :props {marker.id None drawing None folder None table None note None}
 :local {drawing (Entity "feature" "Kit's practice drawing" #("drawing" "page") "Kit's own small practice drawing, intended for Jules if Kit chooses.") folder (Entity "feature" "Nora's flat folder" #("folder") "Nora's folder for holding a small page flat.") table (Entity "feature" "the porch drawing table" #("table") "A clear table for the folder check.") note (Entity "feature" "the drawing holder note" #("note") "A note for the owner, present holder, and person meant to receive it later.")}
 :fixtures [marker.id drawing folder table note] :open-holders {folder "in" table "on"} :aliases {kit.id #("kit") nora.id #("nora") jules.id #("jules")}
 :answers {"who holds the drawing" person-answer "what did kit decide" result-answer "what does the offer allow" scope-answer} :village v))
(defclass PorchDrawing [story-type]
 (setv import-views {#("alderbank-board-two-notices" "jules-porch-holding-offer") (ItemView "jules-offer" (Entity "item" "Jules's signed porch offer" #("porch offer" "signed offer") "Jules's separate signed offer allows Nora to hold one small practice drawing for him at Boat Porch only with its owner's agreement; it does not allow changes, showing, or claim delivery."))}
  beats (+ story-type.beats #((Beat "read-offer" "read-offer" kit.id
   "You show Jules's signed offer to Kit and Nora. Kit reads that Jules, the person meant to receive it later, allows Nora to hold one small practice drawing for him at Boat Porch if its owner agrees. Nora confirms she is still willing to hold it without changing or showing it. Kit keeps the drawing while he decides; the signed offer does not claim Jules already has it. You keep the offer."
   "Kit read Jules's limited signed offer and Nora confirmed she remains willing." :pattern "read the porch offer with ?thing" :after #("return-page") :carry #("jules-offer"))))
  answers (| story-type.answers {"how was jules permission checked" (fn [w] (cond (in "read-offer" w.story) "Kit read Jules's signed offer and Nora confirmed she remained willing." (in "ask-jules" w.story) "Kit asked Jules directly and Nora confirmed she was willing." True "Jules's permission has not yet been checked for Nora's hold."))}))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (= beat.id "read-offer") (or (in "choose-nora" self.story) (in "choose-kit" self.story))) "Kit has already chosen the present holder; read the offer before that choice.")
      (when (and (= beat.id "choose-nora") (not (or (in "ask-jules" self.story) (in "read-offer" self.story)))) "First ask Jules directly or read his signed porch offer, then let Kit decide.")))
 (defn toward-beat [self id]
  (if (and (= id "choose-nora") (in "return-page" self.story) (not (or (in "ask-jules" self.story) (in "read-offer" self.story)))) (self.toward-beat "ask-jules") (.toward-beat (super) id)))
 (defn description [self item]
  (if (= item note)
   (cond (in "hand-nora" self.story) "The note says Kit owns the drawing, Nora holds it for Jules, and Jules has not received it."
         (in "record-kit" self.story) "The note says Kit owns and holds the drawing; Jules is the person meant to receive it later."
         True "The note is ready for the owner, actual holder and person meant to receive it.")
   (.description (super) item))))
(setv story-type PorchDrawing entry-room road.id anchor-facts #("alder-boat-store-boat-porch" "alder-boat-store-boat-porch-location-marker" "alder-boat-store" "wren-lane" "jules-penn" "kit-vale" "nora-vale")
 walkthroughs {"finish-nora" #("ask kit about the drawing" "ask nora about holding the drawing" "visit the porch with nora" "go to alder boat store" "go to boat porch" "check the drawing with kit" "check the folder with nora" "fit the drawing with kit" "return the drawing to kit with nora" "ask jules about nora holding it" "compare the drawing plans with kit" "choose nora to hold it with kit" "give the drawing to nora with kit" "finish noras hold with nora")
 "finish-kit" #("ask kit about the drawing" "ask nora about holding the drawing" "visit the porch with nora" "go to alder boat store" "go to boat porch" "check the drawing with kit" "check the folder with nora" "fit the drawing with kit" "return the drawing to kit with nora" "compare the drawing plans with kit" "choose to keep the drawing with kit" "record kits choice with nora" "finish kits choice with kit")})
(setv optional-walkthroughs {"finish-kit" #("ask kit about the drawing" "ask nora about holding the drawing" "visit the porch with nora" "go to alder boat store" "go to boat porch" "ask jules about the marker" "check the drawing with kit" "ask kit about changes" "check the folder with nora" "fit the drawing with kit" "return the drawing to kit with nora" "ask nora about later" "ask kit about the fit" "ask jules about nora holding it" "compare the drawing plans with kit" "ask nora about the note" "choose to keep the drawing with kit" "record kits choice with nora" "finish kits choice with kit")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

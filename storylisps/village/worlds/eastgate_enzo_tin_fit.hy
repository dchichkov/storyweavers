"Enzo tests what can be kept in his tin before Reem chooses a sample."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) tin (v.fact "enzo-lane-pocket-tin") enzo (v.one tin.id "owner") home (v.one tin.id "kept-at") road (v.one home.id "street") avenue (v.fact "east-avenue") shed (v.fact "market-repair-shed") ciro (v.fact "ciro-lane") reem (v.fact "reem-moss") table "enzo-tin-fit-table" tray "enzo-tin-fit-tray" inside "enzo-tin-fit-inside" lid "enzo-tin-fit-lid" narrow "enzo-tin-fit-narrow" wide "enzo-tin-fit-wide" edge "enzo-tin-fit-edge" note "enzo-tin-fit-note" chosen "enzo-tin-fit-choice")
(assert (= (get home.fields "access") "family"))
(assert (= (get shed.fields "access") "staff"))
(assert (= (tin.one "owner") enzo.id))
(assert (tin.allowed? "shift" enzo.id))
(assert (in ciro.id (enzo.targets "child")))
(assert (in reem.id (enzo.targets "neighbor")))
(assert (in avenue.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("enzo-lane-pocket-tin" "enzo-lane" "ciro-lane" "reem-moss" "eastgate-23-market-walk" "market-walk" "east-avenue" "market-repair-shed"))
(defn tin-place [w] (at-item w tin.id))
(defn check-state [w] (cond (in "wide-checked" w.story) "Enzo and Ciro saw the narrow sample below the edge of the tin and the wide sample reaching past it. They did not close the lid over the wide sample." (in "wide-in" w.story) "The wide sample is in the open tin for a check; its edge has not yet been discussed." (in "narrow-checked" w.story) "Enzo and Ciro saw the narrow sample below the edge of the tin; the wide sample has not yet been checked." (in "narrow-in" w.story) "The narrow sample is in the open tin for a check; its position has not yet been discussed." True "Enzo has not yet checked either sample in the tin."))
(defn reem-knows [w] (cond (in "tell-reem" w.story) "The visitor told Reem that the narrow sample sat below the edge and the wide sample reached past it; Enzo did not close the lid over the wide sample." (in "ask-before" w.story) "Reem said she was on East Avenue and had not watched Enzo's checks." True "Reem has not yet been asked what she knows about the checks."))
(defn choice [w] (cond (in "choose-pack" w.story) "Reem chose the narrow sample for a later talk, and Enzo agreed to keep it in his tin." (in "choose-wait" w.story) "Reem chose to wait and look at the wide sample flat on the table; Enzo agreed not to force it into his tin." (in "options" w.story) "Reem is choosing between the narrow sample in the tin and leaving the wide sample flat." True "Reem has not yet chosen after hearing the checks."))
(defn outcome [w] (cond (in "packed" w.story) "Enzo placed the narrow sample inside and closed his tin; the wide sample remains on the tray." (in "wide-flat" w.story) "Enzo placed the wide sample flat on the table and left his tin open and empty." True "Enzo has not yet carried out the chosen arrangement."))
(setv story-type (connected-story "Enzo's Tin and Two Samples" road.id
 "Enzo has a small tin and two separate sample pieces for a talk with his neighbor Reem. He and Ciro test each piece on Market Walk while Reem waits on East Avenue. The visitor reports the observed fit, then Reem chooses what would help her and Enzo decides how to use his own tin. The family home and staff repair shed are not part of the visit."
 "Watch each placement, report the observed check, and help Enzo and Reem carry out their agreed choice."
 {"packed-end" #("narrow-sample-in-tin" "Enzo closes his tin around the narrow sample.") "wait-end" #("wide-sample-left-flat" "The wide sample stays flat and Enzo's tin remains open.")}
 #((Beat "ask-enzo" "ask-enzo" enzo.id
 "On Market Walk, Enzo holds his own small green tin. 'Reem wants to talk about two sample pieces,' he says. 'I want to know what I can keep in this tin before I offer a plan.' His home is private and the nearby repair shed is for staff. This check will happen outside."
 "Enzo wants to check two samples against his own tin." :pattern "ask ?thing about the tin")
 (Beat "ask-ciro" "ask-ciro" ciro.id
 "Ciro offers to watch the edges while Enzo places each sample. 'I can say what I see,' he says, 'but I will not press the lid down over anything that sticks out.' Enzo agrees to move his own tin and let Ciro check before either plan is offered."
 "Ciro offered to watch the edges without forcing the lid." :after #("ask-enzo") :pattern "ask ?thing about the check")
 (Beat "set-out" "set-out" enzo.id
 "Enzo sets a small table and tray on Market Walk, clear of the path. He puts his closed tin and the two separate sample pieces on the tray. The narrow and wide pieces are Enzo's examples for their talk. Enzo keeps control of his tin; the visitor may look but has not been offered it to take."
 "Enzo set the closed tin and both samples on the outside tray." :after #("ask-ciro") :reveal #(#(table road.id) #(tray table) #(tin.id tray) #(narrow tray) #(wide tray)) :pattern "set out the tin and samples with ?thing")
 (Beat "open-tin" "open-tin" enzo.id
 "Enzo opens his tin and places its lid beside it on the tray. The empty inside can be seen. Ciro points to the rim and says they should check the samples one at a time. No sample is inside yet, and no fit has been claimed."
 "Enzo opened his empty tin for the first check." :after #("set-out") :reveal #(#(inside tin.id) #(lid tray) #(edge tin.id)) :pattern "open the tin with ?thing")
 (Beat "narrow-in" "narrow-in" enzo.id
 "Enzo places the narrow sample inside the open tin. It stays there for Ciro and the visitor to inspect before Ciro reports where its edge lies. The wide sample remains on the tray. Enzo has not closed the lid or chosen what to keep."
 "Enzo put the narrow sample in his open tin." :after #("open-tin") :reveal #(#(narrow inside)) :pattern "place the narrow sample with ?thing")
 (Beat "narrow-checked" "narrow-checked" ciro.id
 "Ciro looks across the rim. The narrow sample lies below the edge of the tin. Enzo agrees that they can see the full piece inside at this position. They have not yet checked whether the lid closes or whether any other sample fits."
 "Ciro checked the narrow sample below the edge." :after #("narrow-in") :pattern "check the narrow sample with ?thing")
 (Beat "clear-narrow" "clear-narrow" enzo.id
 "Enzo takes the narrow sample back out and puts it on the tray. The tin is open and empty again. Ciro says this makes a separate test of the wide sample possible without stacking the pieces or confusing their edges."
 "Enzo returned the narrow sample to the tray." :after #("narrow-checked") :reveal #(#(narrow tray)) :pattern "clear the narrow sample with ?thing")
 (Beat "wide-in" "wide-in" enzo.id
 "Enzo puts the wide sample into the open tin. Part of it reaches beyond the rim. He leaves it there for Ciro and the visitor to inspect. The lid stays on the tray; nobody presses it against the sample."
 "Enzo put the wide sample in the open tin for a check." :after #("clear-narrow") :reveal #(#(wide inside)) :pattern "place the wide sample with ?thing")
 (Beat "wide-checked" "wide-checked" ciro.id
 "Ciro points to the part of the wide sample beyond the edge of the tin. Enzo agrees that the sample is not fully below the rim in this position. 'We did not close the lid on it,' he says. 'Please report what we saw, not that it could never fit in any other place.'"
 "Ciro checked the wide sample beyond the rim." :after #("wide-in") :pattern "check the wide sample with ?thing")
 (Beat "clear-wide" "clear-wide" enzo.id
 "Enzo lifts the wide sample out and puts it back on the tray. The tin remains open and empty. Ciro keeps a separate note of the two observations on the table; the note is not a promise about another tin or another position."
 "Enzo cleared the wide sample and left the tin open." :after #("wide-checked") :reveal #(#(wide tray) #(note table)) :pattern "clear the wide sample with ?thing")
 (Beat "ask-before" "ask-before" reem.id
 "On East Avenue, Reem says she has not seen Enzo's test. 'I knew he planned to compare the pieces,' she says, 'but I was here, so I do not know what happened.' She asks the visitor to describe only what was actually checked."
 "Reem said she did not see the sample checks." :after #("clear-wide") :pattern "ask ?thing what she saw")
 (Beat "tell-reem" "tell-reem" reem.id
 "You tell Reem that Ciro saw the narrow sample below the edge of the tin and the wide sample reach beyond it in its tested position. You add that nobody closed the lid over the wide sample. Reem says she heard this from you; she has not seen the tin herself."
 "The visitor reported both observed positions to Reem." :after #("ask-before") :pattern "tell ?thing the sample check")
 (Beat "ask-after" "ask-after" reem.id
 "Reem repeats, 'Narrow below the edge; wide beyond it, and no lid test on wide.' She says she learned this from the visitor rather than by watching. She would like to see Enzo's samples before choosing which would help her conversation."
 "Reem repeated the report of the check and named its source." :after #("tell-reem") :pattern "ask ?thing what she knows now")
 (Beat "join" "join" reem.id
 "Reem walks with you from East Avenue to Market Walk. Enzo and Ciro wait by the outside table with the open, empty tin and both samples on the tray. Reem says what she heard; Ciro confirms that it matches the two positions he saw. Reem has not chosen a sample yet."
 "Reem joined Enzo and Ciro after hearing the report." :after #("ask-after") :reveal #(#(reem.id road.id)) :pattern "join enzo at the table with ?thing")
 (Beat "options" "options" reem.id
 "Reem says the narrow piece could serve as a small example for their later talk. The wide piece would show a different edge more clearly, but she would rather leave it flat than bend it to fit. Enzo offers to keep the narrow piece in his tin if she chooses it, or leave the wide one on the table while they wait. He controls his own tin and samples."
 "Reem and Enzo compared keeping the narrow piece or leaving the wide one flat." :after #("join") :pattern "discuss the sample choices with ?thing")
 (Beat "choose-pack" "choose-pack" reem.id
 "Reem chooses the narrow piece for their later talk. Enzo agrees to put it in his tin and test the lid gently. Ciro agrees to watch. The sample remains on the tray until Enzo moves it; their agreement does not transfer the tin to Reem."
 "Reem chose the narrow sample and Enzo agreed to pack it." :after #("options") :group "choice" :pattern "choose the narrow sample with ?thing")
 (Beat "pack-narrow" "pack-narrow" enzo.id
 "Enzo places the narrow sample inside his open tin. Ciro checks that it lies below the rim as it did before. The lid stays on the tray for a separate closing step, and the wide piece remains outside."
 "Enzo placed the chosen narrow sample inside the tin." :after #("choose-pack") :reveal #(#(narrow inside)) :pattern "pack the narrow sample with ?thing")
 (Beat "packed" "packed" enzo.id
 "Enzo brings the lid down gently over the narrow sample and closes his tin. Nothing catches at the rim. Ciro says this closing was tested with the narrow sample only. Reem can use it as the example they agreed on later; she does not take the tin."
 "Enzo closed his tin around the narrow sample." :after #("pack-narrow") :reveal #(#(lid tin.id)) :pattern "close the tin over the narrow sample with ?thing")
 (Beat "packed-end" "packed-end" ciro.id
 "Ciro checks the chosen arrangement with Enzo and Reem. Enzo's closed tin sits on the tray with the narrow sample inside; the wide sample remains outside on the tray. Reem thanks him for saying what was checked rather than promising that the wide piece would fit."
 "The narrow sample is kept in Enzo's closed tin." :after #("packed") :reveal #(#(chosen table)) :pattern "finish with the narrow sample with ?thing")
 (Beat "choose-wait" "choose-wait" reem.id
 "Reem chooses the wide piece as the one she wants to discuss and agrees it should stay flat. Enzo says he will not bend it or force the tin shut. They will wait to decide how to carry it; the narrow piece remains on the tray."
 "Reem chose the wide sample and Enzo agreed to leave it flat." :after #("options") :group "choice" :pattern "choose the wide sample with ?thing")
 (Beat "wide-flat" "wide-flat" enzo.id
 "Enzo lifts the wide sample from the tray and lays it flat on the table beside his open, empty tin. Reem looks at the edge she wanted to discuss. The lid and narrow piece remain on the tray, and Enzo has not claimed the wide piece fits inside."
 "Enzo placed the wide sample flat and left the tin empty." :after #("choose-wait") :reveal #(#(wide table)) :pattern "leave the wide sample flat with ?thing")
 (Beat "wait-end" "wait-end" ciro.id
 "Ciro checks the table with Reem and Enzo. The wide sample is flat beside the open tin; the narrow one and lid are on the tray. Reem says waiting for a carrying plan is better than forcing the tin shut. Enzo retains his own tin and both samples."
 "The wide sample stays flat while the carrying plan waits." :after #("wide-flat") :reveal #(#(chosen table)) :pattern "finish with the wide sample waiting with ?thing")
 (Beat "detail-owner" "detail-owner" enzo.id "Enzo says the green tin is his and he has not lent it. He can let others inspect it while he moves the samples himself. His nearby home and the staff repair shed remain closed to visitors." "Enzo explained control of the tin." :after #("set-out") :pattern "ask ?thing who moves the tin")
 (Beat "detail-narrow" "detail-narrow" ciro.id "Ciro says the narrow sample was below the rim during the first check. They returned it to the tray before checking the wide one. That first look did not itself close the lid." "Ciro recalled the narrow check." :after #("clear-narrow") :pattern "ask ?thing about the narrow check")
 (Beat "detail-wide" "detail-wide" ciro.id "Ciro says part of the wide sample reached beyond the rim in its tested position. Nobody tried to close the lid over it. He does not claim that every tin would behave the same way." "Ciro recalled the wide check." :after #("clear-wide") :pattern "ask ?thing about the wide check")
 (Beat "detail-reem" "detail-reem" reem.id "Reem says she was on East Avenue during the check. She heard the two observations from the visitor and can ask Ciro whether the report matches what he saw." "Reem explained how she learned about the check." :after #("tell-reem") :pattern "ask ?thing about the report")
 (Beat "detail-choice" "detail-choice" reem.id "Reem says the narrow piece can be kept in the tin if Enzo agrees, while the wide piece can be left flat. The samples remain Enzo's; she is choosing which would help their talk, not taking either one." "Reem explained her choice." :after #("options") :pattern "ask ?thing what the choice changes")
 (Beat "detail-lid" "detail-lid" enzo.id "Enzo says the lid should be moved gently by him. It was not closed over the wide sample, and a piece reaching beyond the rim is a reason to stop rather than press it down." "Enzo explained the lid check." :after #("clear-wide") :pattern "ask ?thing about the lid")
 ) :rooms [road.id avenue.id home.id shed.id] :closed [home.id shed.id] :cast {enzo.id road.id ciro.id road.id reem.id avenue.id} :props {tin.id enzo.id table None tray None inside None lid None narrow None wide None edge None note None chosen None}
 :local {table (Entity "feature" "the outside sample table" #("table") "A table on Market Walk, clear of the path.") tray (Entity "feature" "the sample tray" #("tray") "Enzo's outside tray for the tin and samples.") inside (Entity "feature" "the tin inside" #("tin inside") "The inside of Enzo's pocket tin.") lid (Entity "feature" "the tin lid" #("tin lid" "lid") "Enzo's tin lid, moved by Enzo.") narrow (Entity "feature" "the narrow sample" #("narrow sample") "A separate sample for the fit check.") wide (Entity "feature" "the wide sample" #("wide sample") "A separate sample for the fit check.") edge (Entity "feature" "the tin edge" #("tin edge") "The rim used for the two checks.") note (Entity "feature" "the check note" #("check note") "Ciro's note of the two observations.") chosen (Entity "feature" "the sample plan" #("sample plan") "The plan Enzo and Reem chose.")}
 :fixtures [tin.id table tray inside lid narrow wide edge note chosen] :open-holders {table "on" tray "on" tin.id "in" inside "in"} :holder-covers {tin.id lid} :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem") tin.id #("pocket tin" "tin")}
 :answers {"where is enzos tin" tin-place "what did the sample checks show" check-state "what did reem hear" reem-knows "what did reem choose" choice "what happened to the samples" outcome "where is the narrow sample" (fn [w] (at-item w narrow)) "where is the wide sample" (fn [w] (at-item w wide))} :village v))
(defclass EnzoTinFit [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-owner") (.play-beat (super) (beat._replace :reply (+ "Enzo says the tin is his and he has not lent it. " (tin-place self))))
   (= beat.id "detail-reem") (.play-beat (super) (beat._replace :reply (+ (reem-knows self) (if (in "join" self.story) " Ciro confirmed the report when Reem joined him." " Reem has not yet asked Ciro to confirm it."))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (choice self) " " (outcome self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (and (= item narrow) (= (.get self.positions narrow) inside)) "The narrow sample lies below the rim of the open tin." (and (= item wide) (= (.get self.positions wide) inside)) "Part of the wide sample reaches beyond the rim of the open tin." (= item tin.id) (+ (if (in "packed" self.story) "Enzo's green tin is closed. " (if (in "open-tin" self.story) "Enzo's green tin is open. " "Enzo's green tin is closed. ")) (tin-place self)) (= item note) (check-state self) True (.description (super) item))))
(setv story-type EnzoTinFit)
(setv walkthroughs {"packed-end" #("ask enzo about the tin" "ask ciro about the check" "set out the tin and samples with enzo" "open the tin with enzo" "place the narrow sample with enzo" "check the narrow sample with ciro" "clear the narrow sample with enzo" "place the wide sample with enzo" "check the wide sample with ciro" "clear the wide sample with enzo" "go to east avenue" "ask reem what she saw" "tell reem the sample check" "ask reem what she knows now" "join enzo at the table with reem" "go to market walk" "discuss the sample choices with reem" "choose the narrow sample with reem" "pack the narrow sample with enzo" "close the tin over the narrow sample with enzo" "finish with the narrow sample with ciro") "wait-end" #("ask enzo about the tin" "ask ciro about the check" "set out the tin and samples with enzo" "open the tin with enzo" "place the narrow sample with enzo" "check the narrow sample with ciro" "clear the narrow sample with enzo" "place the wide sample with enzo" "check the wide sample with ciro" "clear the wide sample with enzo" "go to east avenue" "ask reem what she saw" "tell reem the sample check" "ask reem what she knows now" "join enzo at the table with reem" "go to market walk" "discuss the sample choices with reem" "choose the wide sample with reem" "leave the wide sample flat with enzo" "finish with the wide sample waiting with ciro")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

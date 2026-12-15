"Lena Stops the Setup"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) clip (v.fact "hazel-stage-store-costume-rail-spring-clip") rail (v.one clip.id "kept-at") store (v.one clip.id "owner") road (v.one rail.id "street") femi (v.one store.id "stewards") deniz (v.fact "deniz-lowe") lena (v.fact "lena-vega") table "costume-stop-table" stand "costume-stop-stand" board "costume-stop-board" panel "costume-stop-panel" pattern "costume-stop-pattern" bag "costume-stop-bag" note "costume-stop-result" mark "costume-stop-paper-mark")
(assert (= "staff" (get store.fields "access"))) (assert (= "staff" (get rail.fields "access"))) (assert (= store.id (rail.one "building"))) (assert (store.allowed? "manage" femi.id)) (assert (clip.allowed? "take" femi.id)) (assert (not (clip.allowed? "take" deniz.id))) (assert (= #(rail.id "shelf") (v.initial-placement clip.id))) (assert (in deniz.id (store.targets "workers")))
(defn permission-answer [w] (cond (in "choose-flat" w.story) "Lena separately allowed one flat comparison without the clip." (in "choose-stop" w.story) "Lena ended the work and did not allow another comparison." (in "withdraw" w.story) "Lena stopped the clipped setup and asked for her panel back." (in "notice" w.story) "Lena asked them to stop; the setup has not yet been released." (in "ask-allow" w.story) "Lena allowed the paper-only clip setup and may still ask to stop." True "Lena has not yet allowed the setup."))
(defn panel-answer [w] (cond (= (.get w.positions panel) lena.id) "Lena holds her own panel." (= (.get w.positions panel) stand) "Lena's panel is on the stand beside the paper pattern." (= (.get w.positions panel) board) "Lena's panel is on the flat board for the allowed check." (= (.get w.positions panel) bag) "Lena's panel is in her own bag." (= (.get w.positions panel) table) "Lena's panel is on the outside table." True "Lena has not set out her panel."))
(defn clip-answer [w] (cond (= (.get w.positions clip.id) stand) "The shop clip is on the stand holding the paper pattern, not the cloth." (= (.get w.positions clip.id) table) "The shop clip is separate on the outside table." (= (.get w.positions clip.id) rail.id) (if (or (in "return-flat" w.story) (in "return-stop" w.story)) "Femi returned the shop clip to the staff Costume Rail." "The shop clip is at the staff Costume Rail.") True "The shop clip has not been set out."))
(defn result-answer [w] (if (in "mark-paper" w.story) "Deniz made one mark on the separate result card during the flat comparison." "No final flat comparison mark has been made."))
(setv base (connected-story "Lena Stops the Setup" road.id
 "Lena allows a paper-only clipped setup for a costume comparison, then changes her mind while it is in progress. Femi and Deniz stop, release the clip and return her panel. Lena can then permit a separate flat check or end the work."
 "Follow Lena's changed permission and carry out only the next step she chooses."
 {"finish-flat" #("finish-flat" "Lena separately allows a flat comparison and a paper mark.") "finish-stop" #("finish-stop" "Lena ends the work and keeps her panel in her bag.")}
 #(
 (Beat "ask-lena" "ask-lena" lena.id
  "Lena has brought her own small cloth panel for a costume idea. Deniz would like to compare it with a paper pattern. Lena says she may change her mind while they work: permission for one setup does not stop her asking them to stop. She has not yet agreed to any clip or to leaving the cloth behind."
  "Lena has brought her own small cloth panel for a costume idea." :pattern "ask ?thing about her costume panel")
 (Beat "ask-deniz" "ask-deniz" deniz.id
  "Deniz says the paper pattern slides when they hold it up. They would like Femi to clip the paper to a stand while Lena’s separate cloth panel rests beside it. The clip would touch paper, not Lena’s cloth. Deniz agrees to stop and release the setup if Lena asks, even after work begins."
  "Deniz says the paper pattern slides when they hold it up." :pattern "ask ?thing about the pattern" :after #("ask-lena"))
 (Beat "ask-femi" "ask-femi" femi.id
  "Femi manages the staff Hazel Stage Store. Its Costume Rail spring clip belongs to the store; he may take or shift it, while Deniz and the visitor may not take it. He can bring the clip outside for the paper pattern. The staff rail remains closed, and Lena decides what happens to her panel."
  "Femi manages the staff Hazel Stage Store." :pattern "ask ?thing about the costume clip" :after #("ask-deniz"))
 (Beat "bring" "bring" femi.id
  "Femi brings the actual store clip from the staff Costume Rail to a public work table on Hazel Crescent. Lena places her own panel on the table; Deniz sets a separate paper pattern, stand and blank result card there. A bag for Lena’s panel is separate. The clip has not been attached, and Lena has not yet allowed the setup."
  "Femi brings the actual store clip from the staff Costume Rail to a public work table on Hazel Crescent." :pattern "set out the costume comparison with ?thing" :after #("ask-femi") :reveal #(#(table road.id) #(stand table) #(board table) #(panel table) #(pattern table) #(clip.id table) #(bag table) #(note table)))
 (Beat "ask-allow" "ask-allow" deniz.id
  "Deniz asks Lena whether the paper may be clipped to the stand while her panel rests separately beside it. Lena agrees to this specific comparison and says the clip must touch the paper only. She can still ask to stop. Femi keeps the store clip until he actually sets it on the stand."
  "Deniz asks Lena whether the paper may be clipped to the stand while her panel rests separately beside it." :pattern "ask lena about the clip setup with ?thing" :after #("bring"))
 (Beat "clip-paper" "clip-paper" femi.id
  "Femi sets the actual store clip on the stand and uses it to hold the paper pattern. Lena’s panel rests separately on the stand beside the paper; the clip touches the pattern, not the cloth. Deniz starts comparing the two edges. Lena’s permission is for this setup and can change."
  "Femi sets the actual store clip on the stand and uses it to hold the paper pattern." :pattern "clip the paper pattern with ?thing" :after #("ask-allow") :reveal #(#(clip.id stand) #(pattern clip.id) #(panel stand)))
 (Beat "notice" "notice" lena.id
  "Lena sees Deniz beginning to compare her panel with the fixed paper. She says she wants to stop this setup now. She does not need to explain why. Deniz stops pointing and Femi prepares to release the clip; for the moment the paper is still clipped and the panel is still on the stand."
  "Lena sees Deniz beginning to compare her panel with the fixed paper." :pattern "check the comparison with ?thing" :after #("clip-paper"))
 (Beat "withdraw" "withdraw" lena.id
  "Lena clearly withdraws permission for the current comparison and asks for her panel back. Femi and Deniz acknowledge the change. The paper remains in the clip and the panel remains on the stand until Femi actually releases and returns them. No further comparison is authorized in this interval."
  "Lena clearly withdraws permission for the current comparison and asks for her panel back." :pattern "withdraw the setup permission with ?thing" :after #("notice"))
 (Beat "release" "release" femi.id
  "Femi opens the actual store clip and puts it and the paper pattern back on the table. The clip no longer holds the pattern. Lena’s panel remains on the stand until it is handed back. Deniz waits; stopping the work is separate from returning the panel."
  "Femi opens the actual store clip and puts it and the paper pattern back on the table." :pattern "release the paper clip with ?thing" :after #("withdraw") :reveal #(#(clip.id table) #(pattern table)))
 (Beat "return-panel" "return-panel" deniz.id
  "Deniz lifts Lena’s actual panel from the stand and gives it to her. Lena accepts it. The stopped setup has ended, and she holds her own cloth. Femi still has the shop clip on the outside table and will return it to the staff rail."
  "Deniz lifts Lena’s actual panel from the stand and gives it to her." :pattern "return the panel to lena with ?thing" :after #("release") :reveal #(#(panel lena.id)))
 (Beat "discuss" "discuss" lena.id
  "Lena says she can end the work and put her panel in her bag, or separately allow Deniz to place it on a flat board beside the paper for one comparison without the clip. The earlier permission is not restored automatically. Deniz says they will follow whichever new choice Lena makes."
  "Lena says she can end the work and put her panel in her bag, or separately allow Deniz to place it on a flat board beside the paper for one comparison without the clip." :pattern "discuss the next costume step with ?thing" :after #("return-panel"))
 (Beat "choose-flat" "choose-flat" lena.id
  "Lena explicitly allows Deniz to place her panel on the flat board for one comparison without the clip. Deniz agrees to that limit. Lena still holds the panel until she actually hands it over; the result card is blank and the clip remains on the table."
  "Lena explicitly allows Deniz to place her panel on the flat board for one comparison without the clip." :pattern "allow a flat comparison with ?thing" :after #("discuss") :group "choice")
 (Beat "place-flat" "place-flat" lena.id
  "Lena gives her actual panel to Deniz for the agreed flat check. Deniz places it on the separate board next to the loose paper pattern. The clip stays on the table and does not touch either item. Lena watches and can still ask to stop."
  "Lena gives her actual panel to Deniz for the agreed flat check." :pattern "give the panel for the flat check with ?thing" :after #("choose-flat") :reveal #(#(panel board)))
 (Beat "mark-paper" "mark-paper" deniz.id
  "Deniz points to the aligned panel and paper pattern, then makes one small mark on the separate result card. The mark is on paper, not on Lena’s cloth. Lena confirms this is the comparison she allowed. The panel stays on the board and the clip stays separate."
  "Deniz points to the aligned panel and paper pattern, then makes one small mark on the separate result card." :pattern "mark the paper comparison with ?thing" :after #("place-flat") :reveal #(#(mark note)))
 (Beat "return-flat" "return-flat" femi.id
  "Femi carries the actual store clip back to its staff Costume Rail. Lena’s panel remains on the outside board for the agreed comparison, and the result card has one paper mark. The clip has not been lent to the visitor or attached to the cloth."
  "Femi carries the actual store clip back to its staff Costume Rail." :pattern "return the clip after the flat check with ?thing" :after #("mark-paper") :reveal #(#(clip.id rail.id)))
 (Beat "finish-flat" "finish-flat" lena.id
  "Lena’s panel rests on the flat board under her later, specific permission, and the result card has one paper mark. The store clip is back at the staff Costume Rail. The earlier clipped setup was stopped and did not become continuing permission."
  "Lena’s panel rests on the flat board under her later, specific permission, and the result card has one paper mark." :pattern "finish the flat comparison with ?thing" :after #("return-flat") :group "ending")
 (Beat "choose-stop" "choose-stop" lena.id
  "Lena chooses to end the costume work for now. She has not allowed a flat comparison or another clipped setup. Her panel remains in her hands until she actually puts it in her bag. Deniz agrees not to add a comparison mark."
  "Lena chooses to end the costume work for now." :pattern "end the costume work with ?thing" :after #("discuss") :group "choice")
 (Beat "bag-panel" "bag-panel" lena.id
  "Lena places her actual cloth panel into her own bag. The paper pattern stays on the table, and the result card remains blank. Deniz has not continued the comparison. Femi still has to return the separate shop clip."
  "Lena places her actual cloth panel into her own bag." :pattern "put the panel in her bag with ?thing" :after #("choose-stop") :reveal #(#(panel bag)))
 (Beat "return-stop" "return-stop" femi.id
  "Femi carries the actual store clip back to its staff Costume Rail. Lena’s panel remains in her bag; the paper pattern and blank result card stay on the outside table. No later comparison is claimed."
  "Femi carries the actual store clip back to its staff Costume Rail." :pattern "return the clip after stopping with ?thing" :after #("bag-panel") :reveal #(#(clip.id rail.id)))
 (Beat "finish-stop" "finish-stop" lena.id
  "Lena keeps her panel in her own bag and the result card is blank. The store clip is back at the staff Costume Rail. Deniz and Femi stopped when she asked to stop, and no new comparison was made."
  "Lena keeps her panel in her own bag and the result card is blank." :pattern "finish the stopped costume work with ?thing" :after #("return-stop") :group "ending")
 (Beat "ask-permission" "ask-permission" lena.id
  "Lena has not yet allowed the setup."
  "Lena has not yet allowed the setup.." :pattern "ask ?thing what she allows" :after #("bring"))
 (Beat "ask-panel" "ask-panel" deniz.id
  "Deniz says the panel is on the table."
  "Deniz says the panel is on the table.." :pattern "ask ?thing where the panel is" :after #("bring"))
 (Beat "ask-clip" "ask-clip" femi.id
  "Femi says the clip is on the table."
  "Femi says the clip is on the table.." :pattern "ask ?thing where the store clip is" :after #("bring"))
 (Beat "ask-result" "ask-result" deniz.id
  "Deniz says no final flat comparison has been recorded."
  "Deniz says no final flat comparison has been recorded.." :pattern "ask ?thing what was compared" :after #("bring"))
 ) :rooms [road.id store.id rail.id] :closed [store.id rail.id] :cast {femi.id road.id deniz.id road.id lena.id road.id} :props {clip.id rail.id table None stand None board None panel None pattern None bag None note None mark None}
 :local {table (Entity "feature" "the costume work table" #("costume table" "table") "A public table for the costume comparison.") stand (Entity "feature" "the paper pattern stand" #("pattern stand" "stand") "A stand for the paper and separate panel.") board (Entity "feature" "the flat comparison board" #("flat board" "board") "A board for a separately allowed flat comparison.") panel (Entity "feature" "Lena's cloth panel" #("cloth panel" "panel") "Lena's own small costume panel.") pattern (Entity "feature" "the paper costume pattern" #("paper pattern" "pattern") "A paper pattern separate from Lena's cloth.") bag (Entity "feature" "Lena's panel bag" #("panel bag" "bag") "Lena's own bag for her panel.") note (Entity "feature" "the comparison result card" #("result card") "A separate paper card for a possible mark.") mark (Entity "feature" "the paper comparison mark" #("comparison mark" "mark") "A mark on the result card, not the cloth.")}
 :fixtures [clip.id table stand board panel pattern bag note mark] :open-holders {table "on" stand "on" board "on" clip.id "on" bag "in" note "on"} :aliases {femi.id #("femi") deniz.id #("deniz") lena.id #("lena") clip.id #("costume clip" "spring clip" "clip")} :answers {"what does lena allow" permission-answer "where is lenas panel" panel-answer "where is the costume clip" clip-answer "what comparison was recorded" result-answer} :village v))
(defclass CostumeStop [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "place-flat") (not (in "choose-flat" self.story))) "Lena has not separately allowed a flat comparison.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-permission") (.play-beat (super) (beat._replace :reply (permission-answer self))) (= beat.id "ask-panel") (.play-beat (super) (beat._replace :reply (panel-answer self))) (= beat.id "ask-clip") (.play-beat (super) (beat._replace :reply (clip-answer self))) (= beat.id "ask-result") (.play-beat (super) (beat._replace :reply (result-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item clip.id) (clip-answer self) (= item panel) (panel-answer self) (= item note) (result-answer self) True (.description (super) item))))
(setv story-type CostumeStop entry-room road.id anchor-facts #("hazel-stage-store-costume-rail-spring-clip" "hazel-stage-store-costume-rail" "hazel-stage-store" "hazel-crescent" "femi-blake" "deniz-lowe" "lena-vega") walkthroughs {"finish-flat" #("ask lena about her costume panel" "ask deniz about the pattern" "ask femi about the costume clip" "set out the costume comparison with femi" "ask lena about the clip setup with deniz" "clip the paper pattern with femi" "check the comparison with lena" "withdraw the setup permission with lena" "release the paper clip with femi" "return the panel to lena with deniz" "discuss the next costume step with lena" "allow a flat comparison with lena" "give the panel for the flat check with lena" "mark the paper comparison with deniz" "return the clip after the flat check with femi" "finish the flat comparison with lena") "finish-stop" #("ask lena about her costume panel" "ask deniz about the pattern" "ask femi about the costume clip" "set out the costume comparison with femi" "ask lena about the clip setup with deniz" "clip the paper pattern with femi" "check the comparison with lena" "withdraw the setup permission with lena" "release the paper clip with femi" "return the panel to lena with deniz" "discuss the next costume step with lena" "end the costume work with lena" "put the panel in her bag with lena" "return the clip after stopping with femi" "finish the stopped costume work with lena")})
(setv optional-walkthroughs {"finish-stop" #("ask lena about her costume panel" "ask deniz about the pattern" "ask femi about the costume clip" "set out the costume comparison with femi" "ask lena what she allows" "ask deniz where the panel is" "ask femi where the store clip is" "ask deniz what was compared" "ask lena about the clip setup with deniz" "clip the paper pattern with femi" "check the comparison with lena" "withdraw the setup permission with lena" "release the paper clip with femi" "return the panel to lena with deniz" "discuss the next costume step with lena" "end the costume work with lena" "put the panel in her bag with lena" "return the clip after stopping with femi" "finish the stopped costume work with lena")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

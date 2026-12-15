"Tess adjusts a public work stand after two neighbors test its use."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) key (v.fact "birch-tool-loan-kit-bench-key") shop (v.one key.id "owner") road (v.one shop.id "street") tess (v.fact "tess-lark") noel (v.fact "noel-kim") edna (v.fact "edna-marsh") bench (v.fact "birch-tool-loan-marking-bench") window (v.fact "birch-tool-loan-loan-window") stand "bench-height-stand" high "bench-height-high" low "bench-height-low" top "bench-height-top" key-place "bench-height-key-place" key-hook "bench-height-key-hook" paper "bench-height-paper" pen "bench-height-pencil" tray "bench-height-tray" mark "bench-height-mark" board "bench-height-board")
(assert (= (get shop.fields "access") "staff"))
(assert (= (get bench.fields "access") "staff"))
(assert (shop.allowed? "manage" tess.id))
(assert (key.allowed? "shift" tess.id))
(assert (= (key.one "owner") shop.id))
(assert (in noel.id (tess.targets "neighbor")))
(assert (in edna.id (tess.targets "neighbor")))
(setv entry-room road.id anchor-facts #("birch-tool-loan-kit-bench-key" "birch-tool-loan" "kite-rise" "tess-lark" "noel-kim" "edna-marsh" "birch-tool-loan-marking-bench" "birch-tool-loan-loan-window"))
(defn key-place-answer [w] (at-item w key.id))
(defn checked [w] (cond (in "low-check" w.story) "Edna tried the lower position and said she could reach her paper there; Noel steadied the stand during the adjustment." (in "table-check" w.story) "Edna tried the separate table and said she could reach the middle of her paper there." (in "high-check" w.story) "Edna said she could not reach the middle of the paper comfortably at the high stand." (in "high-try" w.story) "Edna's paper is on the high stand for a reach check; she has not yet reported what she can reach." True "Edna has not yet tried her paper on the stand."))
(defn decision [w] (cond (in "lower" w.story) "Tess and Edna agreed to use the lower stand; Noel steadied it while Tess adjusted it." (in "choose-low" w.story) "Tess and Edna agreed to use the lower stand, with Noel holding it still while Tess adjusts it." (in "choose-table" w.story) "Tess and Edna agreed to use the separate table instead, leaving the stand high." (in "plans" w.story) "Tess offered a lower stand with Noel's help or a separate table; Edna has not chosen yet." True "Tess has not yet offered the two arrangements."))
(defn result [w] (cond (in "low-paper" w.story) "Edna's paper is on the lowered stand and she has made a mark there." (in "table-paper" w.story) "Edna's paper is on the separate table and she has made a mark there; the stand remains high." (in "low-check" w.story) "Edna checked the lowered stand; she has not yet made her mark." True "Edna has not yet made her mark."))
(setv story-type (connected-story "A Stand for Edna's Paper" road.id
 "Tess brings a small work stand outside Birch Tool Loan for Edna's paper. Noel offers to steady it, and Edna tries the high position before choosing what she needs. Tess can use the shop's bench key to adjust this separate stand, or Edna can use a separate table while the stand remains high. The workshop and its marking bench are staff-only."
 "Help the neighbors check Edna's reach and carry out the arrangement they agree."
 {"lower-end" #("lower-stand-used" "Edna uses the lower stand, steadied by Noel during the adjustment.") "table-end" #("separate-table-used" "Edna uses the separate table while the stand remains high.")}
 #((Beat "ask-tess" "ask-tess" tess.id
 "On Kite Rise, Tess says Edna wants a place to mark a sheet of paper. 'I can bring a small stand outside,' she says. 'My shop and its marking bench are staff places, so please stay here while I fetch it.' The stand is separate from the shop's own marking bench. Tess manages the shop and controls its bench key."
 "Tess offered a separate stand outside the staff workshop." :pattern "ask ?thing about the stand")
 (Beat "ask-edna" "ask-edna" edna.id
 "Edna holds her paper. 'I want to reach the middle without pulling the sheet off the edge,' she says. 'I would like to try a place before I decide.' She does not ask Tess to lower anything yet. Noel listens beside the public path."
 "Edna wants to check her reach before choosing a place." :after #("ask-tess") :pattern "ask ?thing about her paper")
 (Beat "ask-noel" "ask-noel" noel.id
 "Noel offers to steady a stand if Tess wants to adjust it. 'I can hold it still while you use the key,' he says. 'I will not turn the key or choose the height for Edna.' Tess thanks him and says she will ask him when she needs that help."
 "Noel offered to steady the stand while Tess uses the key." :after #("ask-edna") :pattern "ask ?thing about helping")
 (Beat "bring" "bring" tess.id
 "Tess brings a separate small stand and the shop's bench key from the staff workshop to Kite Rise. She sets the stand in its high position, clear of the walking path, and keeps the key in her hand. She also places a separate table nearby. Edna's paper remains in Edna's hand until she is ready to try it."
 "Tess brought the stand, table and key outside." :after #("ask-noel") :reveal #(#(stand road.id) #(high stand) #(low stand) #(top high) #(key.id tess.id) #(tray road.id) #(board road.id)) :pattern "bring the stand outside with ?thing")
 (Beat "show-key" "show-key" tess.id
 "Tess sets the bench key on a small tray beside the stand so the group can inspect it. 'This is the shop's adjustment key,' she says. 'I may shift or lend it, but today I will use it myself. It is not a key for opening the staff workshop to visitors.' The stand is still high."
 "Tess showed the adjustment key on a separate tray." :after #("bring") :reveal #(#(key.id tray)) :pattern "show the bench key with ?thing")
 (Beat "check-stand" "check-stand" noel.id
 "Noel points out the high and low positions on the separate stand. The top is at the high position now. He tests that the stand is still before Edna places her paper and offers to steady it if Tess later chooses to adjust it. The key remains on the tray; no adjustment has happened."
 "Noel checked the stand before Edna's reach test." :after #("show-key") :pattern "check the stand with ?thing")
 (Beat "high-try" "high-try" edna.id
 "Edna places her own sheet on the high stand. It lies flat with the pencil beside it. She reaches toward the middle and pauses; the sheet remains there for everyone to inspect before she says what she found. The visitor can look at the paper and stand without moving them."
 "Edna placed her paper on the high stand for a reach check." :after #("check-stand") :reveal #(#(paper top) #(pen top)) :pattern "try the high stand with ?thing")
 (Beat "high-check" "high-check" edna.id
 "Edna reaches for the middle again. 'I can touch it, but I have to lean and the paper moves,' she says. Noel confirms that he saw the sheet move; he does not claim to know how Edna's reach feels. Edna picks her paper up. Tess says they can consider another position or the separate table."
 "Edna reported that the high stand is awkward for her." :after #("high-try") :reveal #(#(paper edna.id)) :pattern "check ednas reach with ?thing")
 (Beat "plans" "plans" tess.id
 "Tess offers two arrangements. She can lower the stand with the shop key while Noel steadies it, then Edna can try the lower position. Or Edna can use the separate table and leave the stand high. Noel agrees to steady it if asked; Edna says she would like to choose. The high test did not already decide for her."
 "Tess offered a lower stand or the separate table." :after #("high-check") :pattern "discuss the work places with ?thing")
 (Beat "choose-low" "choose-low" edna.id
 "Edna chooses to try the lower stand. Noel agrees to hold it still, and Tess agrees to use the key herself. The stand is still high until they make the adjustment. Edna keeps her paper in her hand while they work."
 "Edna chose the lower stand; Noel and Tess agreed to their parts." :after #("plans") :group "choice" :pattern "choose the lower stand with ?thing")
 (Beat "steady" "steady" noel.id
 "Noel takes hold of the separate stand and says he is ready to steady it. Tess picks up the bench key from the tray. Edna waits with her paper. The top remains high; holding the stand and taking up the key have not yet moved it."
 "Noel steadies the stand and Tess holds the key." :after #("choose-low") :reveal #(#(key.id tess.id)) :pattern "steady the stand with ?thing")
 (Beat "lower" "lower" tess.id
 "With Noel holding the stand, Tess uses the shop's bench key to move its top to the lower position. She sets the key back on the tray. The top stays at the lower position, but Edna has not yet checked whether it suits her. Noel keeps his hands on the stand until Tess says the adjustment is done."
 "Tess used the key and moved the top to the lower position." :after #("steady") :reveal #(#(top low) #(key.id tray)) :pattern "lower the stand with ?thing")
 (Beat "low-try" "low-try" edna.id
 "Edna puts her paper on the lowered top and reaches for the middle. Noel steps back after Tess says the stand is set. Edna's sheet stays on the stand while she checks; she has not yet made a mark or reported that it works."
 "Edna placed her paper on the lower stand for a reach check." :after #("lower") :reveal #(#(paper top)) :pattern "try the lower stand with ?thing")
 (Beat "low-check" "low-check" edna.id
 "Edna reaches across the sheet. 'I can reach the middle without leaning now,' she says. Noel says he saw the sheet stay in place; Edna is the person who can say whether her reach feels comfortable. Tess asks her to make a mark when she is ready."
 "Edna said the lower stand works for her reach." :after #("low-try") :pattern "check the lower reach with ?thing")
 (Beat "low-paper" "low-paper" edna.id
 "Edna takes the pencil and makes one mark in the middle of her paper on the lowered stand. The sheet remains there. She thanks Noel for holding the stand and Tess for waiting for her answer instead of guessing which height she needed."
 "Edna made a mark on her paper at the lower stand." :after #("low-check") :reveal #(#(mark paper)) :pattern "mark the paper on the stand with ?thing")
 (Beat "lower-end" "lower-end" tess.id
 "Tess takes the bench key back to its hook inside the staff workshop and returns outside. Edna's marked paper remains on the lower stand. Noel has released the stand. The group used the outside stand for this visit; the workshop's marking bench stayed inside."
 "The key is returned and Edna's marked paper is on the lower stand." :after #("low-paper") :reveal #(#(key.id key-hook) #(board road.id)) :pattern "finish with the lower stand with ?thing")
 (Beat "choose-table" "choose-table" edna.id
 "Edna chooses the separate table instead of changing the stand. Tess agrees to leave the stand high, and Noel offers to place the table where Edna can use it without blocking the path. The key remains on the tray; nobody has adjusted the stand."
 "Edna chose the table and the stand will remain high." :after #("plans") :group "choice" :pattern "choose the separate table with ?thing")
 (Beat "table-set" "table-set" noel.id
 "Noel places the separate table on a clear part of the street beside Edna. Tess checks that it leaves room for people to pass. The stand remains in its high position and the bench key remains on the tray. Edna still holds her paper."
 "Noel set the separate table clear of the path." :after #("choose-table") :reveal #(#(board road.id)) :pattern "set the separate table with ?thing")
 (Beat "table-try" "table-try" edna.id
 "Edna takes the pencil from the stand, places it and her paper on the table, and reaches toward its middle. She pauses with the sheet there so the others can see the arrangement before she says whether she can use it. Noel does not move her paper for her."
 "Edna placed her paper on the separate table for a check." :after #("table-set") :reveal #(#(paper board) #(pen board)) :pattern "try the separate table with ?thing")
 (Beat "table-check" "table-check" edna.id
 "Edna says she can reach the middle of the sheet from the table. Tess asks whether she would like to use it now; Edna says yes. The high stand and its adjustment key have not been used for this choice."
 "Edna said the table works for her reach." :after #("table-try") :pattern "check the table reach with ?thing")
 (Beat "table-paper" "table-paper" edna.id
 "Edna makes one mark in the middle of her paper on the separate table. The sheet remains there. She thanks Noel for placing the table and Tess for offering a choice without requiring her to use the stand."
 "Edna made a mark on her paper at the table." :after #("table-check") :reveal #(#(mark paper)) :pattern "mark the paper on the table with ?thing")
 (Beat "table-end" "table-end" tess.id
 "Tess takes the unused bench key back to its hook inside the staff workshop and returns outside. Edna's marked paper remains on the separate table. The stand stays high; Noel did not need to hold it for an adjustment. The workshop's marking bench stayed inside."
 "The unused key is returned and Edna's marked paper is on the table." :after #("table-paper") :reveal #(#(key.id key-hook)) :pattern "finish with the separate table with ?thing")
 (Beat "detail-key" "detail-key" tess.id "Tess says the bench key belongs to the shop. She can take, lend or shift it, but has not lent it for this visit. It adjusts the separate stand and does not grant entry to the staff workshop." "Tess explained control of the key." :after #("show-key") :pattern "ask ?thing about the key")
 (Beat "detail-edna" "detail-edna" edna.id "Edna says she wants to reach the middle of her paper without leaning or moving the sheet. She can report how a position feels; someone else can describe what they saw but cannot feel her reach for her." "Edna explained the reach check." :after #("show-key") :pattern "ask ?thing about reaching")
 (Beat "detail-noel" "detail-noel" noel.id "Noel says he can steady a stand for Tess or set a separate table. He will ask before touching Edna's paper and will not use the shop key without Tess's permission." "Noel explained his offer." :after #("show-key") :pattern "ask ?thing what help means")
 (Beat "detail-high" "detail-high" edna.id "Edna says she could touch the middle at the high stand but had to lean and the sheet moved. That was her report from the test; it did not make either later plan required." "Edna recalled the high reach test." :after #("high-check") :pattern "ask ?thing what the high test showed")
 (Beat "detail-plans" "detail-plans" tess.id "Tess says lowering the separate stand needs her key and Noel's help to hold it still. Using the table leaves the stand high. Edna can choose after the high test; an offer is not an adjustment." "Tess compared the work places." :after #("plans") :pattern "ask ?thing what the plans change")
 (Beat "detail-bench" "detail-bench" tess.id "Tess says the shop's own marking bench remains in the staff workshop. This outside stand is a separate piece for the visit. The visitor has no invitation to enter the workshop or move its bench." "Tess distinguished the staff bench from the outside stand." :after #("show-key") :pattern "ask ?thing about the marking bench")
 ) :rooms [road.id shop.id] :closed [shop.id] :cast {tess.id road.id noel.id road.id edna.id road.id} :props {key.id key-hook key-hook shop.id stand None high None low None top None key-place None paper None pen None tray None mark None board None}
 :local {key-hook (Entity "feature" "the staff key hook" #("key hook") "The workshop hook for the bench key.") stand (Entity "feature" "the outside stand" #("stand") "A separate stand with two positions for its top.") high (Entity "feature" "the high position" #("high position") "The high position on the separate stand.") low (Entity "feature" "the lower position" #("lower position") "The lower position on the separate stand.") top (Entity "feature" "the stand top" #("stand top" "top") "The top of the separate stand for Edna's paper.") key-place (Entity "feature" "the key place" #("key place") "A place for the bench key.") paper (Entity "feature" "Edna's paper" #("ednas paper" "paper") "Edna's own sheet for a mark.") pen (Entity "feature" "the pencil" #("pencil") "A pencil for Edna's mark.") tray (Entity "feature" "the key tray" #("key tray" "tray") "A separate tray for showing the shop's key.") mark (Entity "feature" "Edna's paper mark" #("paper mark") "The mark Edna made on her paper.") board (Entity "feature" "the separate table" #("table") "A separate table offered for Edna's paper.")}
 :fixtures [key.id key-hook stand high low top key-place paper pen tray mark board] :open-holders {key-hook "on" stand "on" high "on" low "on" top "on" tray "on" paper "on" board "on"} :aliases {tess.id #("tess") noel.id #("noel") edna.id #("edna") key.id #("bench key" "key")}
 :answers {"where is the bench key" key-place-answer "what did edna find" checked "what did the neighbors agree" decision "what happened to ednas paper" result "where is ednas paper" (fn [w] (at-item w paper)) "where is the stand top" (fn [w] (at-item w top))} :village v))
(defclass TessBenchHeight [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-key") (.play-beat (super) (beat._replace :reply (+ "Tess says the key belongs to the shop and she has not lent it for this visit. " (key-place-answer self))))
   (= beat.id "detail-noel") (.play-beat (super) (beat._replace :reply (+ "Noel says he will ask before touching Edna's paper. " (decision self))))
   (= beat.id "detail-plans") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (result self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item key.id) (+ "The shop's bench adjustment key. " (key-place-answer self)) (= item top) (+ "The separate stand top. " (at-item self top)) (= item paper) (+ "Edna's sheet. " (result self)) True (.description (super) item))))
(setv story-type TessBenchHeight)
(setv walkthroughs {"lower-end" #("ask tess about the stand" "ask edna about her paper" "ask noel about helping" "bring the stand outside with tess" "show the bench key with tess" "check the stand with noel" "try the high stand with edna" "check ednas reach with edna" "discuss the work places with tess" "choose the lower stand with edna" "steady the stand with noel" "lower the stand with tess" "try the lower stand with edna" "check the lower reach with edna" "mark the paper on the stand with edna" "finish with the lower stand with tess") "table-end" #("ask tess about the stand" "ask edna about her paper" "ask noel about helping" "bring the stand outside with tess" "show the bench key with tess" "check the stand with noel" "try the high stand with edna" "check ednas reach with edna" "discuss the work places with tess" "choose the separate table with edna" "set the separate table with noel" "try the separate table with edna" "check the table reach with edna" "mark the paper on the table with edna" "finish with the separate table with tess")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"Blythe and Abel choose when and where to share a line."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) bag (v.fact "blythe-pope-satchel") blythe (v.one bag.id "owner") home (v.one bag.id "kept-at") road (v.one home.id "street") primrose (v.fact "primrose-road") abel (v.fact "abel-nunn") sacha (v.fact "sacha-noel") shop (v.fact "primrose-cake-shop") table "blythe-satchel-outside-table" tray "blythe-satchel-outside-tray" flap "blythe-satchel-folded-top" sheet "blythe-satchel-folded-sheet" line "blythe-satchel-shared-line" card "blythe-satchel-visit-card" note "blythe-satchel-plan")
(assert (= (get home.fields "access") "family"))
(assert (= (get shop.fields "access") "public"))
(assert (= (bag.one "owner") blythe.id))
(assert (bag.allowed? "shift" blythe.id))
(assert (in abel.id (blythe.targets "neighbor")))
(assert (in sacha.id (blythe.targets "neighbor")))
(assert (in primrose.id (road.targets "joins")))
(setv entry-room road.id anchor-facts #("blythe-pope-satchel" "blythe-pope" "abel-nunn" "sacha-noel" "primrose-31-low-meadow" "low-meadow" "primrose-road" "primrose-cake-shop"))
(defn bag-place [w] (at-item w bag.id))
(defn decision [w] (cond (in "choose-read" w.story) "Blythe and Abel agreed to hear one line on Low Meadow before walking." (in "choose-walk" w.story) "Blythe and Abel agreed to walk to Primrose Road first and leave the line for later." (in "plans" w.story) "Blythe and Abel are choosing whether to hear the line now or walk first." True "Blythe and Abel have not yet compared the two plans."))
(defn line-state [w] (cond (in "read-line" w.story) "Blythe read her chosen line aloud to Abel and Sacha; she still holds her own sheet." (in "unfold-sheet" w.story) "Blythe unfolded her own sheet; she has not yet read its line aloud." (in "choose-read" w.story) "Blythe chose to read now, but her sheet is still folded inside the satchel." (in "walk-together" w.story) "Blythe and Abel reached Primrose Road with her sheet still folded inside her closed satchel; she has not read the line." (in "close-for-walk" w.story) "Blythe closed her satchel over the folded sheet; they have not yet walked." (in "choose-walk" w.story) "Blythe chose to walk first; the sheet is still folded inside the open satchel and they have not walked." True "Blythe has not yet chosen when to share a line."))
(defn heard [w] (cond (in "read-line" w.story) "Abel heard the line Blythe read; he did not read the rest of her sheet." (in "choose-walk" w.story) "Abel agreed to walk first and has not heard Blythe read the line." True "Abel has not heard Blythe read the line."))
(setv story-type (connected-story "Blythe's Line Before the Walk" road.id
 "Blythe has a folded sheet in her own satchel and wants to share one line with her neighbor Abel. Abel would like to walk with her toward Primrose Road. They can pause on Low Meadow for Blythe to read the line now, or walk first with the sheet still in her closed satchel and leave the reading for later."
 "Help Blythe and Abel choose when to share the line, then carry out that plan."
 {"read-end" #("line-heard-on-meadow" "Blythe reads the chosen line on Low Meadow.") "walk-end" #("line-waits-on-walk" "Blythe and Abel walk first while the folded sheet remains in her satchel.")}
 #((Beat "ask-blythe" "ask-blythe" blythe.id
 "On Low Meadow, Blythe holds her own closed satchel. 'I have a line I would like Abel to hear,' she says. 'I brought the sheet with me, but I want to decide when to unfold it.' Her family home is private. She has not offered the satchel or its contents for the visitor to take."
 "Blythe wants Abel to hear a line and controls her own satchel." :pattern "ask ?thing about the satchel")
 (Beat "ask-abel" "ask-abel" abel.id
 "Abel says he would like to walk with his neighbor toward Primrose Road. 'I can listen now or we can walk first,' he says. 'I don't want you to hurry a line just to keep up with me.' Blythe says she appreciates the choice and will decide after checking her sheet."
 "Abel wants to walk and is willing to listen now or later." :after #("ask-blythe") :pattern "ask ?thing about the walk")
 (Beat "ask-sacha" "ask-sacha" sacha.id
 "Sacha offers a small table on Low Meadow, clear of the public path. 'You can put the satchel here while you decide,' they say. 'The cake shop on Primrose Road is public if you go that way.' Blythe thanks Sacha but keeps her own satchel in her hand until she sets it down."
 "Sacha offered a clear table and named the public shop." :after #("ask-abel") :pattern "ask ?thing about a place")
 (Beat "set-bag" "set-bag" blythe.id
 "Blythe sets the closed satchel on a tray on Sacha's outside table. Its top remains folded over. A separate blank visit card lies beside it. Abel can see the closed bag and card; the folded sheet inside is not visible yet. Blythe remains responsible for her own things."
 "Blythe set the closed satchel on the outside tray." :after #("ask-sacha") :reveal #(#(table road.id) #(tray table) #(bag.id tray) #(flap bag.id) #(sheet bag.id) #(card table)) :pattern "set out the satchel with ?thing")
 (Beat "check-closed" "check-closed" abel.id
 "Abel points to the folded top. 'I can see your satchel but not the sheet inside,' he says. Blythe says he is right and thanks him for asking rather than opening it. Sacha says the separate visit card is blank and cannot tell them when Blythe will read."
 "Abel checked that the satchel is still closed." :after #("set-bag") :pattern "check the closed satchel with ?thing")
 (Beat "open-bag" "open-bag" blythe.id
 "Blythe unfolds the top of her own satchel and lays it back on the tray. The folded sheet inside becomes visible. Its words remain folded inward. Abel and Sacha may look at the arrangement, but Blythe has not invited anyone else to take or unfold the sheet."
 "Blythe opened her satchel and exposed the folded sheet." :after #("check-closed") :reveal #(#(flap tray)) :pattern "open the satchel with ?thing")
 (Beat "show-sheet" "show-sheet" blythe.id
 "Blythe points to the folded sheet inside the open satchel. 'It is here,' she says, 'and I will read only the line I choose.' Abel sees the folded sheet but not its words. Sacha asks whether they should move the visit card; Blythe says not until the group chooses a plan."
 "Blythe showed the folded sheet without reading its words." :after #("open-bag") :pattern "show the folded sheet with ?thing")
 (Beat "plans" "plans" abel.id
 "Abel compares the choices. Blythe could read one line here, taking a little time before their walk. Or they could walk to Primrose Road first and leave the sheet folded for later. Sacha says either plan is welcome. Blythe says she will choose when to read; Abel will not decide for her."
 "Blythe and Abel considered reading now or walking first." :after #("show-sheet") :pattern "discuss the line and walk with ?thing")
 (Beat "choose-read" "choose-read" blythe.id
 "Blythe chooses to read one line here before walking. Abel agrees to wait and listen. The sheet is still folded inside the open satchel; the choice has not unfolded it or made the line audible. Sacha leaves the blank visit card alone."
 "Blythe chose to read one line now and Abel agreed to listen." :after #("plans") :group "choice" :pattern "choose to read before walking with ?thing")
 (Beat "unfold-sheet" "unfold-sheet" blythe.id
 "Blythe lifts her own sheet from the satchel and unfolds enough to find her chosen line. She keeps it in her hand. Abel and Sacha wait; the line has not been read aloud yet, and Blythe has not handed the sheet to anyone."
 "Blythe unfolded her sheet but has not read aloud." :after #("choose-read") :reveal #(#(sheet blythe.id)) :pattern "unfold the sheet with ?thing")
 (Beat "read-line" "read-line" blythe.id
 "Blythe reads, 'There was room for one more voice.' Abel thanks her for letting him hear that line. Sacha says they heard it too. Blythe still holds her own sheet, and hearing this line does not mean the others have read its remaining words."
 "Blythe read her chosen line to Abel and Sacha." :after #("unfold-sheet") :reveal #(#(line table)) :pattern "read the chosen line with ?thing")
 (Beat "read-end" "read-end" abel.id
 "Abel says he is glad to have paused. Blythe keeps her sheet in her hand and her open satchel on the tray. They have not yet walked to Primrose Road; Abel says the walk can wait. Sacha leaves the separate visit card blank on the table."
 "Abel heard the line and the walk has not yet happened." :after #("read-line") :reveal #(#(note table)) :pattern "finish the line before walking with ?thing")
 (Beat "choose-walk" "choose-walk" blythe.id
 "Blythe chooses to walk with Abel first and leave the line for later. Abel agrees not to ask her to read on the way. Her sheet is still folded inside the open satchel; neither closing the bag nor the walk has happened yet."
 "Blythe chose the walk first and Abel agreed to wait for the line." :after #("plans") :group "choice" :pattern "choose to walk before reading with ?thing")
 (Beat "close-for-walk" "close-for-walk" blythe.id
 "Blythe folds the top of her satchel closed over the folded sheet and picks up the satchel herself. The sheet is no longer visible through the closed top. Abel waits beside her; they have not yet left Low Meadow. The blank visit card stays on Sacha's table."
 "Blythe closed her satchel around the folded sheet." :after #("choose-walk") :reveal #(#(flap bag.id) #(bag.id blythe.id)) :pattern "close the satchel for the walk with ?thing")
 (Beat "walk-together" "walk-together" blythe.id
 "Blythe and Abel walk with you from Low Meadow to Primrose Road. Blythe carries her closed satchel with the folded sheet inside. Abel has not heard the line, and neither has Sacha, who stayed by the table. They have reached the road, not a particular shop or a reading time."
 "Blythe and Abel reached Primrose Road without reading the line." :after #("close-for-walk") :reveal #(#(blythe.id primrose.id) #(abel.id primrose.id)) :pattern "walk to primrose road with ?thing")
 (Beat "walk-end" "walk-end" abel.id
 "Abel thanks Blythe for walking with him. She still carries the closed satchel and says she will decide later when to read her line. Abel agrees that the walk did not promise a time or give him access to her sheet. They have enjoyed the walk they chose together."
 "They walked first and the folded sheet stays in Blythe's satchel." :after #("walk-together") :reveal #(#(note primrose.id)) :pattern "finish the walk before reading with ?thing")
 (Beat "detail-bag" "detail-bag" blythe.id "Blythe says the satchel is hers and she has not lent it. She decides when to open it or move its contents. A public table does not give visitors permission to take it." "Blythe explained control of her satchel." :after #("set-bag") :pattern "ask ?thing who moves the satchel")
 (Beat "detail-abel" "detail-abel" abel.id "Abel says a walk and a line can both matter without happening in the same order. He will listen only if Blythe chooses to read and will not take her sheet." "Abel explained why he can wait." :after #("show-sheet") :pattern "ask ?thing about waiting")
 (Beat "detail-sheet" "detail-sheet" blythe.id "Blythe says the sheet is hers and she will share only the line she chooses. Showing a folded sheet is not permission to read its words." "Blythe explained the folded sheet." :after #("show-sheet") :pattern "ask ?thing about the folded sheet")
 (Beat "detail-card" "detail-card" sacha.id "Sacha says the separate visit card is blank. It is not the folded sheet and does not already contain a reading time or a promise." "Sacha explained the separate card." :after #("set-bag") :pattern "ask ?thing about the visit card")
 (Beat "detail-choice" "detail-choice" blythe.id "Blythe says reading now uses time before the walk, while walking first leaves the line for later. She wants Abel to have company without losing her own say over the sheet." "Blythe compared the two plans." :after #("plans") :pattern "ask ?thing what the plans change")
 (Beat "detail-heard" "detail-heard" abel.id "Abel says he has not yet heard Blythe read the line. He can ask, but she decides whether and when to share it." "Abel explained what he has heard." :after #("plans") :pattern "ask ?thing what he heard")
 ) :rooms [road.id primrose.id home.id] :closed [home.id] :cast {blythe.id road.id abel.id road.id sacha.id road.id} :props {bag.id blythe.id table None tray None flap None sheet None line None card None note None}
 :local {table (Entity "feature" "the outside table" #("table") "Sacha's small table on Low Meadow.") tray (Entity "feature" "the satchel tray" #("tray") "A tray for Blythe's satchel.") flap (Entity "feature" "the satchel top" #("satchel top" "top") "The folded top of Blythe's satchel.") sheet (Entity "feature" "the folded sheet" #("folded sheet" "sheet") "Blythe's own sheet; she chooses what to read.") line (Entity "feature" "the shared line" #("shared line") "The line Blythe chose to read aloud.") card (Entity "feature" "the blank visit card" #("visit card" "card") "A separate blank card from Sacha.") note (Entity "feature" "the line plan" #("line plan") "A note of Blythe and Abel's chosen plan.")}
 :fixtures [bag.id table tray flap sheet line card note] :open-holders {table "on" tray "on" bag.id "in"} :holder-covers {bag.id flap} :aliases {blythe.id #("blythe") abel.id #("abel") sacha.id #("sacha") bag.id #("satchel")}
 :answers {"where is blythes satchel" bag-place "what did blythe and abel agree" decision "what happened to the line" line-state "what did abel hear" heard "where is the folded sheet" (fn [w] (at-item w sheet)) "where is the visit card" (fn [w] (at-item w card))} :village v))
(defclass BlytheSatchelLine [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-bag") (.play-beat (super) (beat._replace :reply (+ "Blythe says the satchel is hers and she has not lent it. " (bag-place self))))
   (= beat.id "detail-abel") (.play-beat (super) (beat._replace :reply (+ "Abel says he will not take Blythe's sheet. " (heard self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (line-state self))))
   (= beat.id "detail-heard") (.play-beat (super) (beat._replace :reply (heard self)))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item bag.id) (+ (if (= (.get self.positions flap) bag.id) "Blythe's satchel is closed. " "Blythe's satchel is open. ") (bag-place self)) (= item sheet) (line-state self) (= item note) (+ (decision self) " " (line-state self)) True (.description (super) item))))
(setv story-type BlytheSatchelLine)
(setv walkthroughs {"read-end" #("ask blythe about the satchel" "ask abel about the walk" "ask sacha about a place" "set out the satchel with blythe" "check the closed satchel with abel" "open the satchel with blythe" "show the folded sheet with blythe" "discuss the line and walk with abel" "choose to read before walking with blythe" "unfold the sheet with blythe" "read the chosen line with blythe" "finish the line before walking with abel") "walk-end" #("ask blythe about the satchel" "ask abel about the walk" "ask sacha about a place" "set out the satchel with blythe" "check the closed satchel with abel" "open the satchel with blythe" "show the folded sheet with blythe" "discuss the line and walk with abel" "choose to walk before reading with blythe" "close the satchel for the walk with blythe" "walk to primrose road with blythe" "go to primrose road" "finish the walk before reading with abel")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

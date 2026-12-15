"Edna chooses how much of her own note to share with Iona."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) tin (v.fact "edna-marsh-pocket-tin") edna (v.one tin.id "owner") home (v.one tin.id "kept-at") road (v.one home.id "street") walk (v.fact "birch-walk") room (v.fact "birchfield-reading-room") iona (v.fact "iona-bell") tess (v.fact "tess-lark") outside "edna-tin-outside-table" tray "edna-tin-outside-tray" note "edna-tin-private-note" lid "edna-tin-lid" inside "edna-tin-inside" reading "edna-tin-reading-table" blank "edna-tin-blank-card" shared "edna-tin-shared-mark" record "edna-tin-choice-record")
(assert (= (get home.fields "access") "family"))
(assert (= (get room.fields "access") "public"))
(assert (= (tin.one "owner") edna.id))
(assert (tin.allowed? "shift" edna.id))
(assert (in iona.id (edna.targets "neighbor")))
(assert (in tess.id (edna.targets "neighbor")))
(assert (room.allowed? "manage" iona.id))
(setv blank-detail "The blank card Iona and Edna sent to the Map Drawer. It is a separate card for writing together.")
(setv entry-room road.id anchor-facts #("edna-marsh-pocket-tin" "edna-marsh" "birchfield-31-kite-rise" "kite-rise" "birch-walk" "birchfield-reading-room" "iona-bell" "tess-lark"))
(defn tin-place [w] (at-item w tin.id))
(defn note-state [w] (cond (in "read-note" w.story) "Edna read one line from her note to Iona and still holds the note herself." (in "keep-note" w.story) "Edna chose to keep her folded note inside her tin and gave Iona a separate blank card." (in "note-in" w.story) "Edna placed her folded note inside her tin; she has not shared its words." True "Edna has not yet put her note inside the tin."))
(defn iona-knows [w] (cond (in "read-note" w.story) "Iona heard the line Edna chose to read from her note." (in "keep-note" w.story) "Iona knows Edna kept the note private; she received a separate blank card, not its words." (in "give-blank" w.story) "Iona accepted a blank card; Edna said she would keep her note private." (in "choose-private" w.story) "Edna told Iona she will keep her note private." (in "choose-read" w.story) "Edna told Iona she wants to read one line; Iona has not yet heard it." (in "tell-iona" w.story) "Edna told Iona she has a folded note and has not yet chosen whether to read from it." True "Iona has not yet heard Edna describe her note during this visit."))
(defn decision [w] (cond (in "choose-read" w.story) "Edna chose to read one line herself while retaining her note." (in "choose-private" w.story) "Edna chose to keep the note private and offer Iona a blank card for another visit." (in "discuss" w.story) "Edna is choosing between reading one line or keeping the note private." True "Edna has not yet chosen what to share."))
(setv story-type (connected-story "Edna's Note in the Tin" road.id
 "Edna brings her own pocket tin outside with a folded note she wrote. She wants Iona's company at the public Reading Room, but has not decided whether to read the note aloud. Tess helps Edna put the note safely inside the tin for the walk. At the room, Edna can read one line herself or keep the note private and offer Iona a separate blank card for another visit."
 "Help Edna prepare her own tin, reach the Reading Room, and follow her choice about the note."
 {"read-end" #("edna-reads-one-line" "Edna reads one line while holding her note.") "private-end" #("edna-keeps-note-private" "Edna keeps her note in the tin and gives Iona a blank card.")}
 #((Beat "ask-edna" "ask-edna" edna.id
 "On Kite Rise, Edna holds a small pocket tin and a folded note. 'I wrote this for myself,' she says. 'I would like Iona's company, but I have not decided whether to read any of it.' The tin is hers, and her family home is private. She asks you to wait outside while Tess helps her prepare."
 "Edna has her own tin and has not decided whether to share the note." :pattern "ask ?thing about the tin")
 (Beat "ask-tess" "ask-tess" tess.id
 "Tess says Edna wants the folded note to stay together on the walk to the public Reading Room. 'I can hold the tray steady while Edna uses her tin,' she offers. 'I won't open the note or decide what Iona hears.' Edna says that help would be welcome."
 "Tess offered to steady a tray without reading the note." :after #("ask-edna") :pattern "ask ?thing about helping")
 (Beat "set-out" "set-out" edna.id
 "Edna sets a small table and tray outside on Kite Rise. She places her closed tin on the tray and keeps the folded note in her hand. Tess stands beside the tray. 'Please ask me before moving the tin,' Edna says. No one has seen the words inside the folded note."
 "Edna placed her closed tin on the outside tray." :after #("ask-tess") :reveal #(#(outside road.id) #(tray outside) #(tin.id tray) #(note edna.id)) :pattern "set the tin on the tray with ?thing")
 (Beat "open-tin" "open-tin" edna.id
 "Edna opens her own tin and sets its lid beside the open base on the tray. Tess steadies the tray. The empty inside and the separate folded note can be seen before Edna puts anything away. The visitor has not been offered the tin to take."
 "Edna opened her tin and set the lid beside it." :after #("set-out") :reveal #(#(inside tin.id) #(lid tray)) :pattern "open the tin with ?thing")
 (Beat "note-in" "note-in" edna.id
 "Edna places her folded note inside the open tin. It is visible there, but its words remain folded in. Tess checks that the note is not hanging over the edge. Edna has not agreed to let anyone read or take the note."
 "Edna placed her folded note inside her open tin." :after #("open-tin") :reveal #(#(note inside)) :pattern "put the note in the tin with ?thing")
 (Beat "close-tin" "close-tin" edna.id
 "Edna closes the tin and takes it from the tray. The folded note is inside; its words are not visible through the lid. Tess says the note can travel with Edna without being opened. Edna thanks Tess for holding the tray still and keeps the tin herself."
 "Edna closed the tin and took it for the walk." :after #("note-in") :reveal #(#(lid tin.id) #(tin.id edna.id)) :pattern "close the tin with ?thing")
 (Beat "ask-visit" "ask-visit" edna.id
 "Edna says she wants to see Iona at the public Reading Room on Birch Walk. 'I will tell her I have a note, then decide what to do with it,' she says. Tess will stay on Kite Rise. Edna carries her own closed tin; you may walk with her, but she has not lent it."
 "Edna chose to visit Iona with her own tin." :after #("close-tin") :pattern "ask ?thing about visiting iona")
 (Beat "walk" "walk" edna.id
 "Edna walks with you from Kite Rise to Birch Walk, carrying her closed tin. Tess stays by the outside table. The folded note travels inside Edna's tin; no one opens it during the walk. Iona is at the public Reading Room."
 "Edna walked to Birch Walk with her closed tin." :after #("ask-visit") :reveal #(#(edna.id walk.id)) :pattern "walk to birch walk with ?thing")
 (Beat "enter" "enter" iona.id
 "Iona welcomes Edna and the visitor into the public Reading Room. She offers a clear table and says Edna may keep her tin close. Iona has not seen or heard the folded note, and does not ask to open it. Edna says she would like to explain before choosing."
 "Iona welcomed Edna to a public table." :after #("walk") :reveal #(#(edna.id room.id) #(iona.id room.id) #(reading room.id) #(blank reading)) :pattern "visit the reading room with ?thing")
 (Beat "set-tin" "set-tin" edna.id
 "Edna sets her closed tin on the public reading table. The folded note is still inside. Iona puts a separate blank card nearby and says Edna may use it or leave it. The tin is Edna's, and Iona does not open it."
 "Edna placed her closed tin on the reading table." :after #("enter") :reveal #(#(tin.id reading)) :pattern "set the tin at the reading table with ?thing")
 (Beat "tell-iona" "tell-iona" edna.id
 "Edna tells Iona, 'There is a note I wrote inside. I have not decided whether to read it.' Iona says that is enough to know for now. She can sit with Edna either way and will not treat the closed tin as permission to read its contents."
 "Edna told Iona about the note without sharing its words." :after #("set-tin") :pattern "tell iona about the note with ?thing")
 (Beat "discuss" "discuss" iona.id
 "Iona offers to listen if Edna wants to read one line herself. Edna could instead keep the note folded inside her tin and give Iona the blank card as an invitation to write together on another visit. Edna says she would like to choose; Iona agrees that company does not require access to her note."
 "Iona offered to listen or to plan another visit without reading the note." :after #("tell-iona") :pattern "discuss the note choices with ?thing")
 (Beat "choose-read" "choose-read" edna.id
 "Edna says she wants to read one line herself. Iona agrees to listen and not take the page. Edna's tin is still closed at this moment; the decision has not yet moved the note or made its words public."
 "Edna chose to read one line while retaining the note." :after #("discuss") :group "choice" :pattern "choose to read one line with ?thing")
 (Beat "open-reading" "open-reading" edna.id
 "Edna opens her tin at the reading table. The folded note is visible inside. Iona waits without reaching for it. Edna says she will take it out herself and choose the line she wants to share."
 "Edna opened her tin at the reading table." :after #("choose-read") :reveal #(#(lid reading)) :pattern "open the tin for reading with ?thing")
 (Beat "take-note" "take-note" edna.id
 "Edna lifts the folded note out of her tin and holds it herself. She unfolds just enough to find the line she chose. Iona can see that Edna has her own note, but Edna has not read it yet. The visitor has not been invited to take it."
 "Edna took her own note from the tin." :after #("open-reading") :reveal #(#(note edna.id)) :pattern "lift the note out with ?thing")
 (Beat "read-note" "read-note" edna.id
 "Edna reads one line: 'There was room for me at the table.' Iona thanks her for choosing to share it. Edna keeps the note in her own hands; hearing one line does not give Iona permission to read the rest. The blank card remains on the table."
 "Edna read one line and kept her note." :after #("take-note") :reveal #(#(shared reading)) :pattern "read the chosen line with ?thing")
 (Beat "read-end" "read-end" iona.id
 "Iona says the line made her think of a time Edna made room for her too. Edna smiles and keeps her note. The tin and its lid remain on the reading table, and the separate blank card is still there. The rest of Edna's writing remains hers to share or not."
 "Iona heard Edna's chosen line and Edna kept her note." :after #("read-note") :reveal #(#(record reading)) :pattern "finish listening to the line with ?thing")
 (Beat "choose-private" "choose-private" edna.id
 "Edna says she would rather keep the folded note private today. She offers Iona the separate blank card as a way to plan a writing visit together. Iona agrees without asking Edna to open the tin. The blank card has not yet moved from the table."
 "Edna chose to keep the note private and offered the separate blank card." :after #("discuss") :group "choice" :pattern "choose to keep the note private with ?thing")
 (Beat "give-blank" "give-blank" edna.id
 "Edna hands Iona the separate blank card. 'We can choose what to write together next time,' she says. Iona accepts that card; Edna's folded note stays inside the closed tin. The card is an invitation to a later visit, not a copy of the private note."
 "Iona accepted the blank card while Edna's note stayed in the tin." :after #("choose-private") :reveal #(#(blank iona.id)) :pattern "give iona the blank card with ?thing")
 (Beat "keep-note" "keep-note" iona.id
 "Iona says she is glad to plan another visit and does not need to know the private words of the note. Edna keeps the tin closed on the table. Iona holds the blank card and says she will bring it when they choose a time. No date has been agreed yet."
 "Iona accepted the private choice and kept the blank card." :after #("give-blank") :pattern "agree to keep the note private with ?thing")
 (Beat "send-blank-card" "send-blank-card" iona.id
 "Iona turns the actual card over. Both sides are blank. 'Oona may need a place to start a little picture at the drawer,' she says. Edna agrees they can decide there whether to use this card or save it for the next visit. Iona gives you the card to take to the Map Drawer. Edna leaves her tin closed."
 "Iona asked the visitor to take the blank card to the Map Drawer." :after #("keep-note")
 :pattern "ask ?thing to send the blank card" :reveal #(#(blank "pack")))
 (Beat "private-end" "private-end" edna.id
 "Edna thanks Iona for sitting with her without asking to read the note. The folded note remains inside Edna's closed tin, and Iona has the blank card for a later visit. The two have not set a time, and the card does not show the note."
 "Edna kept her note private and Iona kept the blank card." :after #("keep-note") :reveal #(#(record reading)) :pattern "finish with the private note with ?thing")
 (Beat "detail-tin" "detail-tin" edna.id "Edna says the tin is hers and she decides who may move it. She has not lent it. A closed lid keeps the folded note together; it does not mean Iona may read the words." "Edna explained control of the tin." :after #("set-out") :pattern "ask ?thing who moves the tin")
 (Beat "detail-fold" "detail-fold" tess.id "Tess says she steadied the tray and saw Edna put a folded note into the tin. She did not unfold it or read the words. Edna can choose what, if anything, to share later." "Tess described the outside preparation." :after #("note-in") :pattern "ask ?thing about the folded note")
 (Beat "detail-room" "detail-room" iona.id "Iona says the Reading Room is public and she can offer a table. That offer is not an invitation to handle Edna's private things. Edna may use the space without showing her note." "Iona explained the public table." :after #("set-tin") :pattern "ask ?thing about the table")
 (Beat "detail-card" "detail-card" iona.id "Iona says the separate card is blank. Edna may give it to her for a later writing visit, but it does not contain the private note and no time has been set." "Iona explained the blank card." :after #("set-tin") :pattern "ask ?thing about the blank card")
 (Beat "detail-choice" "detail-choice" edna.id "Edna says she can read a line herself or keep her note folded in the tin. She values Iona's company in either case and will decide what to share." "Edna compared her choices." :after #("discuss") :pattern "ask ?thing what sharing changes")
 (Beat "detail-knowledge" "detail-knowledge" iona.id "Iona says she heard Edna has a note in the tin, but she has not heard its words. She will wait for Edna to decide whether to read a line." "Iona explained what she knows." :after #("tell-iona") :pattern "ask ?thing what she knows")
 ) :rooms [road.id walk.id room.id home.id] :closed [home.id] :cast {edna.id road.id tess.id road.id iona.id room.id} :props {tin.id edna.id outside None tray None note None lid None inside None reading None blank None shared None record None}
 :local {outside (Entity "feature" "the outside table" #("outside table") "A small table on Kite Rise.") tray (Entity "feature" "the outside tray" #("tray") "A tray Tess steadies for Edna.") lid (Entity "feature" "the tin lid" #("tin lid" "lid") "Edna's removable tin lid.") inside (Entity "feature" "the tin inside" #("tin inside") "The inside of Edna's pocket tin.") note (Entity "feature" "Edna's folded note" #("folded note" "note") "Edna's own folded note; its words are hers to share.") reading (Entity "feature" "the public reading table" #("reading table" "table") "A table Iona offered Edna in the Reading Room.") blank (Entity "item" "the blank writing card" #("blank card" "writing card") "A separate blank card Iona offered.") shared (Entity "feature" "the shared line mark" #("shared line") "A mark that Edna read one chosen line.") record (Entity "feature" "the choice record" #("choice record") "A record of Edna's choice.")}
 :fixtures [tin.id outside tray lid inside note reading shared record] :open-holders {outside "on" tray "on" tin.id "in" inside "in" reading "on"} :holder-covers {tin.id lid} :aliases {edna.id #("edna") tess.id #("tess") iona.id #("iona") tin.id #("pocket tin" "tin")}
 :answers {"where is ednas tin" tin-place "what happened to ednas note" note-state "what does iona know" iona-knows "what did edna choose" decision "where is ednas note" (fn [w] (at-item w note)) "where is the blank card" (fn [w] (at-item w blank))} :village v))
(defclass EdnaTinStory [story-type]
 (defn take [self item]
   (when (and (= item blank) (not (in "send-blank-card" self.story)))
     (raise (RuleError "Iona has not offered you the blank writing card.")))
   (.take (super) item))
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-tin") (.play-beat (super) (beat._replace :reply (+ "Edna says the tin is hers and she has not lent it. " (tin-place self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (decision self) " " (note-state self))))
   (= beat.id "detail-knowledge") (.play-beat (super) (beat._replace :reply (iona-knows self)))
   (= beat.id "detail-card") (.play-beat (super) (beat._replace :reply (+ "Iona says the card is separate and blank. " (at-item self blank))))
   (and (= beat.id "private-end") (in "send-blank-card" self.story))
    (.play-beat (super) (beat._replace
      :reply (+ "Edna thanks Iona for sitting with her. Her folded note stays in the closed tin. Iona has asked you to take the separate writing card to the Map Drawer. " (at-item self blank))
      :reason "Edna kept her note private. Iona sent the separate blank writing card to the Map Drawer."))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item tin.id) (+ (if (or (not (in "open-tin" self.story)) (and (in "close-tin" self.story) (not (in "open-reading" self.story)))) "Edna's pocket tin is closed. " "Edna's pocket tin is open. ") (tin-place self)) (= item note) (note-state self) (and (= item blank) (in "send-blank-card" self.story)) blank-detail True (.description (super) item))))
(setv story-type EdnaTinStory)
(setv walkthroughs {"read-end" #("ask edna about the tin" "ask tess about helping" "set the tin on the tray with edna" "open the tin with edna" "put the note in the tin with edna" "close the tin with edna" "ask edna about visiting iona" "walk to birch walk with edna" "go to birch walk" "go to birchfield reading room" "visit the reading room with iona" "set the tin at the reading table with edna" "tell iona about the note with edna" "discuss the note choices with iona" "choose to read one line with edna" "open the tin for reading with edna" "lift the note out with edna" "read the chosen line with edna" "finish listening to the line with iona") "private-end" #("ask edna about the tin" "ask tess about helping" "set the tin on the tray with edna" "open the tin with edna" "put the note in the tin with edna" "close the tin with edna" "ask edna about visiting iona" "walk to birch walk with edna" "go to birch walk" "go to birchfield reading room" "visit the reading room with iona" "set the tin at the reading table with edna" "tell iona about the note with edna" "discuss the note choices with iona" "choose to keep the note private with edna" "give iona the blank card with edna" "agree to keep the note private with iona" "finish with the private note with edna")})
(setv private-steps (get walkthroughs "private-end")
      optional-walkthroughs {"private-end" (+ (cut private-steps None -1)
        #("ask iona to send the blank card" (get private-steps -1)))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

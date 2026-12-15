"Nila asks Mira what should happen to her drawing."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) nila (village.fact "nila-kaur") mira (village.fact "mira-kaur") ula (village.fact "ula-dunn") pencil (village.fact "nila-kaur-pencil") room (village.fact "copper-notice-room") street (village.one room.id "street") display "nila-picture-display" drawing "nila-mira-drawing" own "nila-own-drawing" label "nila-drawing-label" note "nila-choice-note" question "nila-question-cue" jo-table "nila-jo-table" jo-record "nila-jo-copy-record")
(assert (in mira.id (nila.targets "sibling")))
(assert (= (pencil.one "owner") nila.id))
(assert (pencil.allowed? "lend" nila.id))
(assert (in ula.id (room.targets "stewards")))
(assert (= (get room.fields "access") "public"))
(setv entry-room street.id anchor-facts #("nila-kaur" "nila-kaur-pencil" "mira-kaur" "ula-dunn" "copper-notice-room" "bell-green"))
(defn outcome [w] (cond (in "remove-end" w.story) "Nila returned Mira's drawing to her and made a separate drawing of her own for the display." (in "show-end" w.story) "Mira chose to leave her drawing on display with her name and a note to ask her before moving it." True "Mira has not yet decided what should happen to her drawing."))
(defn boundary [w] (if (in "heard-mira" w.story) "Mira said Nila showed her drawing without asking. Nila said sorry and agreed that Mira should choose what happens next." "Mira has not yet explained how she felt about the drawing being shown."))
(setv story-type
 (connected-story "Mira Gets to Choose" street.id
  "At the public Copper Notice Room, Nila put Mira's drawing on a small display without asking her first. Nila meant it as a surprise, but Mira had not decided whether to show it. Ula asks them to speak before anyone moves the drawing again. Mira can take her drawing back, or choose to leave it displayed with her own name and a request to ask before moving it."
  "Hear both people, ask Mira what she wants, and carry out her choice."
  {"remove-end" #("drawing-returned" "Mira took her drawing back.") "show-end" #("drawing-shown" "Mira chose to leave her drawing on display.")}
  #((Beat "heard" "ask-picture" nila.id
      "Nila says outside the notice room, ‘I put Mira's drawing on the display because I liked it. I did not ask her first.’ Ula says the room is public and invites them inside to talk. Nila says she will not take the picture down or leave it there without hearing what Mira wants."
      "Nila acknowledged showing Mira's drawing without asking." :reveal #(#(nila.id room.id) #(mira.id room.id) #(ula.id room.id)) :pattern "ask ?thing about the picture")
    (Beat "heard-mira" "ask-mira" mira.id
      "Inside, Mira points to her drawing. ‘I hadn't decided to show it. I wanted you to ask me.’ Nila says she is sorry and listens. Mira says she might take it back, or she might let it stay if her name is on it and people ask her before moving it. Ula says both choices are hers."
      "Mira asked to decide for her own drawing." :after #("heard") :reveal #(#(display room.id) #(drawing display)) :pattern "ask ?thing what she wants")
    (Beat "make-choice" "ask-choice" ula.id
      "Ula manages the notice room and says the separate display can hold Mira's drawing if Mira agrees. Nila offers to return it immediately if she wants it back. If it comes down, Nila can make a different drawing of her own; if it stays, Mira can choose the label. Mira asks for a moment before deciding."
      "Mira may take the drawing or choose the conditions for showing it." :after #("heard-mira") :pattern "ask ?thing about the two choices")
    (Beat "detail-sisters" "detail-sisters" nila.id
      "Nila says she liked Mira’s drawing and thought a public surprise would make her happy. She did not ask. Mira says meaning well did not make the choice for her. Nila agrees to listen before moving or leaving the drawing again."
      "The group discussed sisters." :after #("make-choice") :pattern "ask ?thing about showing the drawing")
    (Beat "detail-voice" "detail-voice" mira.id
      "Mira says the drawing is hers and she wanted the chance to decide who saw it. She is not sure yet whether she wants it back or wants it to stay with a label. Nila repeats both options and does not ask Mira to say the surprise was fine."
      "The group discussed voice." :after #("make-choice") :pattern "ask ?thing what she wants heard")
    (Beat "detail-apology" "detail-apology" nila.id
      "Nila says she is sorry she showed the drawing without asking. Ula says the apology can name the action and still leave Mira free to choose the next step. Nila does not have to claim she wanted a bad result, and Mira does not have to decide immediately."
      "The group discussed apology." :after #("make-choice") :pattern "ask ?thing about saying sorry")
    (Beat "detail-display" "detail-display" ula.id
      "Ula manages the public notice room. The small picture display is separate from the room marker and can hold a drawing with its owner’s agreement. Ula will not choose for Mira. If the drawing is taken away, Nila can ask to put up work of her own."
      "The group discussed display." :after #("make-choice") :pattern "ask ?thing about the display")
    (Beat "detail-return" "detail-return" mira.id
      "Mira can ask Nila to take the drawing down and hand it directly to her. The display would then be empty until someone brings another drawing. Mira could keep her original private today without promising never to show it. Nila says she will return it if asked."
      "The group discussed return." :after #("make-choice") :pattern "ask ?thing about taking it back")
    (Beat "detail-show" "detail-show" mira.id
      "Mira says she might choose to show this one drawing in this room. If she does, she wants her name beside it and wants people to ask before moving it. That would not give Nila permission to show Mira’s other work or to move this drawing without asking."
      "The group discussed show." :after #("make-choice") :pattern "ask ?thing about leaving it up")
    (Beat "detail-label" "detail-label" nila.id
      "Nila can use her own pencil on a separate label. She will write the words Mira chooses and let Mira read them before placing the label. The label can say whose drawing it is and to ask before moving it. It will not be written on Mira’s original."
      "The group discussed label." :after #("make-choice") :pattern "ask ?thing about the label")
    (Beat "detail-own" "detail-own" nila.id
      "Nila can draw a new tree on a fresh sheet if Mira takes her original back. Ula can agree to use the display for that separate work. Nila says her own drawing would not be a copy of Mira’s or a replacement for asking about Mira’s picture."
      "The group discussed own." :after #("make-choice") :pattern "ask ?thing about making her own drawing")
    (Beat "detail-pencil" "detail-pencil" nila.id
      "Nila owns the pencil she brought and may lend it. Mira does not need to take it to decide about her drawing. Nila can use it for her own new picture, a label Mira requested, or a separate practice question. The pencil remains with Nila."
      "The group discussed pencil." :after #("make-choice") :pattern "ask ?thing about her pencil")
    (Beat "detail-practice" "detail-practice" ula.id
      "Ula suggests Nila practice a whole question and wait for Mira’s answer. Nila can say “May I show this drawing?” Mira can say yes, no, or ask for time. Writing the question on a cue would help Nila remember, but the cue would not itself be permission."
      "The group discussed practice." :after #("make-choice") :pattern "ask ?thing how to ask next time")
    (Beat "detail-difference" "detail-difference" mira.id
      "Mira says taking the drawing returns it to her and leaves the display free. Letting it stay shares this one picture here with a label she chooses. Nila says she will help with either. Ula asks everyone to wait for Mira’s answer before acting."
      "The group discussed difference." :after #("make-choice") :pattern "ask ?thing what each choice changes")
    (Beat "detail-later" "detail-later" nila.id
      "Nila asks whether Mira’s choice today covers future drawings. Mira says no: she wants to be asked each time. If this drawing stays now, she can still discuss moving it later. If she takes it back, she can choose to show it another day."
      "The group discussed later." :after #("make-choice") :pattern "ask ?thing about another day")
    (Beat "detail-time" "detail-time" ula.id
      "Ula says the public room can wait while Mira decides. Nila need not fill the silence or interpret it as yes. Mira asks for a moment to look at her own drawing. Ula keeps the display clear for that choice and leaves the path open."
      "The group discussed time." :after #("make-choice") :pattern "ask ?thing about giving mira time")
    (Beat "practice-ask" "practice-ask" nila.id
      "Nila practices asking, ‘Mira, may I show this drawing?’ Mira answers, ‘Please wait for my answer.’ Nila writes the question on a separate practice cue and gives it to Ula. The cue is not Mira's permission, and the drawing has not moved."
      "Nila practiced a question and recorded it separately." :after #("make-choice") :reveal #(#(question ula.id)) :pattern "practice asking with ?thing")
    (Beat "remove-choice" "choose-remove" mira.id
      "Mira chooses to take her drawing back. Nila removes it from the display and hands it directly to her. ‘I should have asked before showing it,’ Nila says. Mira accepts the drawing but does not have to say the surprise was fine. The display is empty until Nila makes something of her own."
      "Nila returned Mira's drawing as requested." :after #("make-choice") :group "picture" :reveal #(#(drawing mira.id)) :pattern "choose to take the drawing with ?thing")
    (Beat "draw-own" "make-own" nila.id
      "Nila asks Ula if she may use the separate display for a new drawing of her own. Ula agrees. Nila uses her own pencil to draw a tree on a fresh sheet and sets it on the display. It is not a copy of Mira's drawing, and Mira keeps her original."
      "Nila made and displayed her own separate drawing." :after #("remove-choice") :reveal #(#(own display)) :pattern "make a new drawing with ?thing")
    (Beat "remove-end" "finish-remove" mira.id
      "Mira keeps her drawing. Nila keeps her pencil and leaves her own tree drawing on the display with Ula's agreement. Mira says she is glad she got to choose; Nila writes that choice on a note for her and says she will ask before showing Mira's work again. The original surprise is acknowledged, not treated as Mira's permission."
      "Mira took her drawing and Nila displayed her own." :after #("draw-own") :reveal #(#(note mira.id)) :pattern "finish the returned drawing with ?thing")
    (Beat "show-choice" "choose-show" mira.id
      "Mira chooses to leave the drawing on the display. She asks for her name beside it and a note saying to ask her before moving it. Nila agrees and does not treat that choice as permission to show all of Mira's other work. Ula says the separate display can stay in this public room."
      "Mira allowed this drawing to stay with two conditions." :after #("make-choice") :group "picture" :pattern "choose to show this drawing with ?thing")
    (Beat "write-label" "label-picture" nila.id
      "Nila writes ‘Mira's drawing — ask Mira before moving it’ on a separate label with her own pencil. Mira reads it and says those are the words she wanted. Nila puts the label beside the drawing on the display. Ula checks that the path through the room remains clear."
      "Nila added the label Mira requested." :after #("show-choice") :reveal #(#(label display)) :pattern "label the drawing with ?thing")
    (Beat "show-end" "finish-show" mira.id
      "Mira leaves her drawing on the display with her chosen label. Nila says she is sorry she did not ask before the first showing and promises to ask before moving it. Mira liked choosing the words herself and keeps Nila's note of her choice. Ula keeps the public room ready for others; this permission applies to this drawing here."
      "Mira chose the displayed drawing and its label." :after #("write-label") :reveal #(#(note mira.id)) :pattern "finish the chosen display with ?thing"))
  :rooms [street.id room.id] :cast {nila.id street.id mira.id street.id ula.id street.id}
  :props {pencil.id nila.id display None drawing None own None label None note None question None jo-table None jo-record None}
  :local {jo-table (Entity "feature" "the small review table" #("review table") "A separate table for Nila and Mira to read a note together.") jo-record (Entity "item" "the note about Jo’s copy" #("jo copy note" "copy note") "Jo allowed this separate copy to be shown to Nila and Mira. Mira still chooses what happens to her own drawing.") question (Entity "item" "the practice question cue" #("question cue") "A separate cue with Nila's question; it is not Mira's answer.") display (Entity "feature" "the small picture display" #("display") "A separate display in the public notice room.") drawing (Entity "item" "Mira's drawing" #("mira drawing" "drawing") "Mira's own drawing, first shown by Nila without asking.") own (Entity "item" "Nila's new tree drawing" #("tree drawing") "A separate tree drawing Nila made herself.") label (Entity "item" "Mira's chosen display label" #("display label" "label") "Mira's drawing — ask Mira before moving it.") note (Entity "item" "the picture choice note" #("choice note" "note") "A separate note recording Mira's choice for her drawing.")}
  :fixtures [pencil.id display drawing own label note question jo-table jo-record] :open-holders {display "on" jo-table "on"} :aliases {nila.id #("nila") mira.id #("mira") ula.id #("ula")}
  :answers {"what happened to mira's drawing" outcome "what did mira ask" boundary "where is mira's drawing" (fn [w] (at-item w drawing)) "where is nila's drawing" (fn [w] (at-item w own)) "where is the display label" (fn [w] (at-item w label))} :village village))
(defclass PicturePermission [story-type]
 (setv import-views {#("dovecote-hamid-impressions" "jo-pattern-copy") (ItemView "borrowed-jo-copy" (Entity "item" "Jo's pattern copy" #("jo pattern copy" "pattern copy") "A separate paper copy of Jo's drawn cross. Jo allowed it to be shown to Nila and Mira."))}
  beats (+ story-type.beats #((Beat "used-jo-copy" "show-jo-copy" nila.id
    "You show Nila and Mira the separate copy Jo gave you. Nila looks at Jo's cross. You tell her Jo allowed this copy to be shown to both of them. Mira points to her own drawing: 'Jo can decide about Jo's work. I still get to decide about mine.' Nila agrees and writes those two points on a separate note. She puts it on a small review table, and you keep Jo's copy."
    "Nila wrote down what Jo allowed and who decides about Mira's drawing." :after #("make-choice") :carry #("borrowed-jo-copy") :reveal #(#(jo-table room.id) #(jo-record jo-table)) :pattern "show jo pattern copy to ?thing")))
  answers (| story-type.answers {"what did jo allow" (fn [w] (if (in "used-jo-copy" w.story) "Jo allowed the separate pattern copy to be shown to Nila and Mira. Mira still decides about her own drawing." "Nila has not been shown Jo's copy.")) "where is jo's copy note" (fn [w] (at-item w jo-record))}))
 (defn description [self item]
  (cond (and (= item note) (in "remove-end" self.story)) "The note says Mira chose to take her drawing back." (and (= item note) (in "show-end" self.story)) "The note says Mira chose to show this drawing here with her requested label." (and (= item drawing) (in "remove-choice" self.story)) "Mira's drawing was returned to her and is no longer on display." (and (= item drawing) (in "write-label" self.story)) "Mira's drawing remains on display with her chosen ask-before-moving label." (and (= item display) (in "draw-own" self.story)) "The display holds Nila's own new tree drawing; Mira's drawing was returned." True (.description (super) item))))
(setv story-type PicturePermission)
(setv walkthroughs {"remove-end" #("ask nila about the picture" "go to copper notice room" "ask mira what she wants" "ask ula about the two choices" "choose to take the drawing with mira" "make a new drawing with nila" "finish the returned drawing with mira") "show-end" #("ask nila about the picture" "go to copper notice room" "ask mira what she wants" "ask ula about the two choices" "choose to show this drawing with mira" "label the drawing with nila" "finish the chosen display with mira")})
(setv optional-walkthroughs {"show-end" #("ask nila about the picture" "go to copper notice room" "ask mira what she wants" "ask ula about the two choices" "ask nila about showing the drawing" "ask mira what she wants heard" "ask nila about saying sorry" "ask ula about the display" "ask mira about taking it back" "ask mira about leaving it up" "ask nila about the label" "ask nila about making her own drawing" "ask nila about her pencil" "ask ula how to ask next time" "ask mira what each choice changes" "ask nila about another day" "ask ula about giving mira time" "practice asking with nila" "choose to show this drawing with mira" "label the drawing with nila" "finish the chosen display with mira")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

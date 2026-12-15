"Elin and Mina disagree about who had the first turn."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) elin (village.fact "elin-venn") mina (village.fact "mina-dari") mara (village.fact "mara-venn") pencil (village.fact "elin-venn-pencil") home (village.one elin.id "home") street (village.one home.id "street") table "elin-draw-table" mina-page "elin-mina-page" elin-page "elin-own-page" shared "elin-shared-page" cue "elin-turn-cue")
(assert (in elin.id (mara.targets "child")))
(assert (= (pencil.one "owner") elin.id))
(assert (pencil.allowed? "lend" elin.id))
(assert (not (pencil.allowed? "take" mina.id)))
(assert (= (get mina.fields "age") 7))
(setv entry-room street.id anchor-facts #("elin-venn" "elin-venn-pencil" "mina-dari" "mara-venn" "alderbank-21-miller-row" "miller-row"))
(defn outcome [w] (cond (in "turn-end" w.story) "Mina drew first on her page, then Elin drew on another. Elin waited before her turn." (in "shared-end" w.story) "Elin and Mina drew one shared page together. Neither kept a separate drawing in that round." True "Elin and Mina have not yet chosen how to draw the next round."))
(defn memories [w] (if (and (in "heard-elin" w.story) (in "heard-mina" w.story)) "Elin remembers Mina using the pencil first; Mina remembers Elin drawing first. Their accounts differ, and the group has not proved which memory is right." "The group has not yet heard both memories."))
(setv story-type
 (connected-story "Our Different First Turns" street.id
  "On Miller Row, Elin and Mina remember their last drawing game differently. Elin says Mina took the first turn; Mina says Elin did. Both want to draw now, and Mara asks them to decide what happens next without forcing either to change her memory. Elin can lend her pencil for Mina to draw first, then draw herself, or they can make one shared page together."
  "Hear both memories, agree on a new turn, and draw the chosen round."
  {"turn-end" #("mina-first" "Mina drew first, then Elin drew.") "shared-end" #("one-shared-page" "Elin and Mina drew one page together.")}
  #((Beat "heard-elin" "ask-elin" elin.id
      "Elin says, ‘I remember Mina having the pencil first last time. I waited before I drew.’ She holds her own pencil and says she can lend it. Mina shakes her head. Mara asks Elin to let Mina say what she remembers before deciding whether either account is wrong."
      "Elin remembers Mina using the pencil first." :pattern "ask ?thing about last time")
    (Beat "heard-mina" "ask-mina" mina.id
      "Mina says, ‘I remember Elin drawing first. I was waiting for the pencil.’ Elin answers, ‘I don't remember it that way.’ Mara says the two memories differ and nobody here can prove the old order from the two accounts alone. Mina asks whether they can agree on the next round anyway."
      "Mina remembers Elin drawing first; the old order is not proved." :after #("heard-elin") :pattern "ask ?thing what she remembers")
    (Beat "make-plan" "ask-plan" mara.id
      "Mara sets two blank sheets on a small table. ‘You can give Mina the first turn now and then Elin draws on the other sheet, or you can make one shared drawing together.’ Mina says she would like a first turn. Elin says she can lend her pencil if Mina returns it before her own turn. Neither has to say her memory was wrong."
      "The group offered separate turns or one shared drawing." :after #("heard-mina") :reveal #(#(table street.id) #(mina-page table) #(elin-page table)) :pattern "ask ?thing about the next round")
    (Beat "detail-memory" "detail-memory" elin.id
      "Elin remembers Mina using the pencil first in the earlier game. She cannot show the group a record of the turn order. Mina remembers Elin drawing first. Mara says both can describe what they remember without being made to agree on a past event they cannot check."
      "Elin and Mina discussed memory." :after #("make-plan") :pattern "ask ?thing about her memory")
    (Beat "detail-mina" "detail-mina" mina.id
      "Mina remembers waiting for the pencil while Elin drew. Elin says her own memory differs. Mina wants Elin to hear that she felt she waited, not simply say she is wrong. Elin repeats Mina’s account in her own words, while keeping her own memory."
      "Elin and Mina discussed mina." :after #("make-plan") :pattern "ask ?thing about waiting last time")
    (Beat "detail-pencil" "detail-pencil" elin.id
      "Elin owns the pencil and can lend it. Mina cannot simply take it, but Elin offers it for a first turn or a shared drawing if Mina returns it. Mina asks if they can practice the handoff before choosing. Elin says yes; the practice does not settle what happened last time."
      "Elin and Mina discussed pencil." :after #("make-plan") :pattern "ask ?thing about the pencil")
    (Beat "detail-first" "detail-first" mina.id
      "Mina would like the first new turn. Elin says she can wait and then draw on her own page if Mina gives the pencil back. Mina agrees. Mara asks them to say this is a new arrangement, not proof that Mina waited during the earlier game."
      "Elin and Mina discussed first." :after #("make-plan") :pattern "ask ?thing about drawing first")
    (Beat "detail-shared" "detail-shared" elin.id
      "Elin suggests one page with a tree and a boat both can add to. Mina likes adding her own part, though neither would have a separate picture to take home. They can ask before passing the pencil and decide together where to leave the shared page."
      "Elin and Mina discussed shared." :after #("make-plan") :pattern "ask ?thing about one shared page")
    (Beat "detail-two" "detail-two" mara.id
      "Mara shows two separate blank sheets. In the first-turn plan Mina can draw on one and Elin on the other. They use the one pencil in order. This gives each a page, but Elin must wait until Mina finishes and returns her pencil."
      "Elin and Mina discussed two." :after #("make-plan") :pattern "ask ?thing about two pages")
    (Beat "detail-cue" "detail-cue" mara.id
      "Mara offers a separate cue that can sit on the page whose turn it is, or on the shared page. Moving it can make this round visible to both. It cannot tell them who drew first in the earlier game. Elin asks that the cue move after Mina returns the pencil."
      "Elin and Mina discussed cue." :after #("make-plan") :pattern "ask ?thing about a turn cue")
    (Beat "detail-feel" "detail-feel" mina.id
      "Mina says she wants Elin to hear that she remembers waiting. Elin repeats that Mina remembers waiting for the pencil. She does not claim that proves her own memory wrong. Mina says being heard helps her consider a new turn without having to settle the old one."
      "Elin and Mina discussed feel." :after #("make-plan") :pattern "ask ?thing what she wants elin to hear")
    (Beat "detail-listen" "detail-listen" elin.id
      "Elin says Mina remembers Elin drawing first, while she remembers Mina using the pencil first. Mara asks whether either must give up her memory before they draw. Elin says no. They can agree on a new plan and record what happens in this round."
      "Elin and Mina discussed listen." :after #("make-plan") :pattern "ask ?thing what she heard")
    (Beat "detail-cost" "detail-cost" mara.id
      "Mara says separate turns give two pictures but require one person to wait for the pencil. One shared page lets them build a picture together but gives them only one page to keep. Neither plan proves what happened last time. Elin and Mina say they can choose the next round together."
      "Elin and Mina discussed cost." :after #("make-plan") :pattern "ask ?thing what each plan costs")
    (Beat "detail-table" "detail-table" mina.id
      "Mina points to the clear part of the small table. Two separate pages can lie there in turn, or one shared page can sit in the middle. Mara leaves room for the turn cue and keeps the path clear. The drawing surfaces are separate from Elin’s own pencil."
      "Elin and Mina discussed table." :after #("make-plan") :pattern "ask ?thing about the table")
    (Beat "detail-after" "detail-after" elin.id
      "Elin says the separate pictures can go home with the people who drew them. For one shared page, she and Mina can leave it with Mara for the gathering if both agree. Mina asks to see the finished shared page before handing it over. Elin agrees."
      "Elin and Mina discussed after." :after #("make-plan") :pattern "ask ?thing about the pictures afterward")
    (Beat "detail-choice" "detail-choice" mina.id
      "Mina would like to draw first on her own page, but is also willing to make one picture with Elin. She asks that her part be visible either way. Elin says she can agree to either plan. Mara waits for their actual choice instead of naming an old winner."
      "Elin and Mina discussed choice." :after #("make-plan") :pattern "ask ?thing what she can accept")
    (Beat "practice-loan" "practice-loan" elin.id
      "Elin offers her pencil to Mina for a practice handoff before choosing a drawing plan. Mina takes it with permission and says she will give it back before the decision. They have not drawn on either page. Mara asks them to complete the return before choosing who uses the pencil next."
      "Elin lent her pencil to Mina for a practice handoff." :after #("make-plan") :reveal #(#(pencil.id mina.id)) :pattern "practice lending the pencil with ?thing")
    (Beat "practice-return" "practice-return" mina.id
      "Mina hands Elin her pencil back. Elin thanks her and puts it beside the blank sheets. The handoff worked without either person needing to agree about the last game. The next drawing plan remains open, and the sheets are still blank."
      "Mina returned Elin's pencil before the new choice." :after #("practice-loan") :reveal #(#(pencil.id elin.id)) :pattern "return the practice pencil with ?thing")
    (Beat "set-cue" "set-cue" mara.id
      "Mara puts a separate turn cue on the table where both can see it. Elin and Mina agree it can mark a first turn, a second turn, or the shared page after they choose. Placing the cue does not decide who was first in their earlier game."
      "Mara placed a turn cue without deciding the old memory." :after #("make-plan") :reveal #(#(cue table)) :pattern "set the turn cue with ?thing")
    (Beat "turn-choice" "choose-turn" elin.id
      "Elin agrees to lend Mina her pencil for the first turn. Mina agrees to return it before Elin's turn. Mara sets a turn cue beside Mina's sheet so both can see who begins. Elin will wait, but both will have a separate drawing when the round is done."
      "Elin lent the pencil for Mina's first separate turn." :after #("make-plan") :group "round" :reveal #(#(pencil.id mina.id) #(cue mina-page)) :pattern "choose mina first with ?thing")
    (Beat "mina-draw" "draw-mina" mina.id
      "Mina draws a small tree on her sheet, then says she is finished. She gives Elin the pencil back as agreed. Elin checks that Mina's page is hers to keep. Mara moves the cue to Elin's sheet; the next action is Elin's turn, not an argument about the earlier game."
      "Mina drew first and returned Elin's pencil." :after #("turn-choice") :reveal #(#(pencil.id elin.id) #(mina-page mina.id) #(cue elin-page)) :pattern "draw the first turn with ?thing")
    (Beat "turn-end" "finish-turn" elin.id
      "Elin draws a small boat on her own sheet. Mina keeps her tree picture, and the two compare their separate drawings. Elin waited before this turn; Mina had the first one as agreed. Neither has proved the order of the earlier game, but both can say what happened in this round."
      "Mina drew first and Elin drew second on separate pages." :after #("mina-draw") :reveal #(#(elin-page elin.id) #(cue mara.id)) :pattern "finish the second turn with ?thing")
    (Beat "shared-choice" "choose-shared" elin.id
      "Elin suggests one shared page instead. Mina agrees if they can each add something. Elin keeps her pencil but offers to pass it back and forth with permission. Mara puts one separate sheet in the middle. They will make one picture together, not two separate drawings."
      "Elin and Mina chose a shared page." :after #("make-plan") :group "round" :reveal #(#(shared table) #(cue shared)) :pattern "choose one shared page with ?thing")
    (Beat "shared-draw" "draw-shared" mina.id
      "Mina asks for the pencil and Elin lends it. Mina draws a tree on the shared page and returns the pencil. Elin adds a boat beside it. Mina asks her to add a line for the bank; Elin does, then asks Mina where she wants the page kept. The drawing now has work from both people."
      "Mina and Elin both added to the shared drawing." :after #("shared-choice") :reveal #(#(pencil.id elin.id)) :pattern "draw the shared page with ?thing")
    (Beat "shared-end" "finish-shared" elin.id
      "Elin and Mina leave the shared page with Mara for the gathering and keep Elin's pencil with its owner. Mina likes seeing the tree and boat together; Elin likes not having to settle the old memory. They have one shared picture rather than two pages to take home."
      "Elin and Mina made one shared drawing." :after #("shared-draw") :reveal #(#(shared mara.id) #(cue mara.id)) :pattern "finish the shared drawing with ?thing"))
  :rooms [street.id] :cast {elin.id street.id mina.id street.id mara.id street.id}
  :props {pencil.id elin.id table None mina-page None elin-page None shared None cue None}
  :local {table (Entity "feature" "the drawing table" #("table") "A small table for the drawing round.") mina-page (Entity "item" "Mina's drawing page" #("mina page") "A separate page for Mina's drawing.") elin-page (Entity "item" "Elin's drawing page" #("elin page") "A separate page for Elin's drawing.") shared (Entity "item" "the shared drawing page" #("shared page") "A separate page on which both can draw.") cue (Entity "item" "the drawing turn cue" #("turn cue" "cue") "A cue marking the next drawing turn or shared page.")}
  :fixtures [pencil.id table mina-page elin-page shared cue] :open-holders {table "on" mina-page "on" elin-page "on" shared "on"} :aliases {elin.id #("elin") mina.id #("mina") mara.id #("mara")}
  :answers {"what happened in the new round" outcome "what did they remember" memories "where is elin's pencil" (fn [w] (at-item w pencil.id)) "where is the turn cue" (fn [w] (at-item w cue)) "where is the shared page" (fn [w] (at-item w shared))} :village village))
(defclass DrawingRound [story-type]
 (defn practice-outstanding? [self]
  (and (in "practice-loan" self.story) (not (in "practice-return" self.story))))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
   (when (and (in beat.id #("turn-choice" "shared-choice")) (self.practice-outstanding?))
    "Return Elin's practice pencil before choosing the drawing round.")
   (when (and (= beat.id "practice-loan")
              (or (in "turn-choice" self.story) (in "shared-choice" self.story)))
    "The drawing round has already begun.")))
 (defn toward-beat [self id]
  (if (and (in id #("turn-choice" "shared-choice")) (self.practice-outstanding?))
   (self.toward-beat "practice-return")
   (.toward-beat (super) id)))
 (defn description [self item]
  (cond (and (= item mina-page) (in "mina-draw" self.story)) "Mina's separate page has the small tree she drew on her first turn." (and (= item elin-page) (in "turn-end" self.story)) "Elin's separate page has the small boat she drew on her second turn." (and (= item shared) (in "shared-draw" self.story)) "The shared page has Mina's tree, Elin's boat, and the bank they planned together." True (.description (super) item))))
(setv story-type DrawingRound)
(setv walkthroughs {"turn-end" #("ask elin about last time" "ask mina what she remembers" "ask mara about the next round" "choose mina first with elin" "draw the first turn with mina" "finish the second turn with elin") "shared-end" #("ask elin about last time" "ask mina what she remembers" "ask mara about the next round" "choose one shared page with elin" "draw the shared page with mina" "finish the shared drawing with elin")})
(setv optional-walkthroughs {"shared-end" #("ask elin about last time" "ask mina what she remembers" "ask mara about the next round" "ask elin about her memory" "ask mina about waiting last time" "ask elin about the pencil" "ask mina about drawing first" "ask elin about one shared page" "ask mara about two pages" "ask mara about a turn cue" "ask mina what she wants elin to hear" "ask elin what she heard" "ask mara what each plan costs" "ask mina about the table" "ask elin about the pictures afterward" "ask mina what she can accept" "practice lending the pencil with elin" "return the practice pencil with mina" "set the turn cue with mara" "choose one shared page with elin" "draw the shared page with mina" "finish the shared drawing with elin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

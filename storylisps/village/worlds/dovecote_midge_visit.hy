"A visitor chooses how to meet Midge without disturbing it."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) midge (village.fact "dovecote-midge") bowl (village.fact "dovecote-midge-hay-bowl") em (village.fact "em-daw") ivo (village.fact "ivo-daw") cora (village.fact "cora-yu") home (village.one midge.id "home") street (village.one home.id "street") tunnel "midge-rest-tunnel" picture "midge-visitor-picture" note "midge-visit-note")
(assert (= (get midge.fields "species") "guinea"))
(assert (= (midge.one "owner") em.id))
(assert (= (bowl.one "owner") em.id))
(assert (in midge.id (bowl.targets "used-with")))
(assert (bowl.allowed? "shift" em.id))
(assert (in ivo.id (em.targets "child")))
(assert (= (get home.fields "access") "family"))
(setv entry-room street.id anchor-facts #("dovecote-midge" "dovecote-midge-hay-bowl" "em-daw" "ivo-daw" "cora-yu" "dovecote-23-church-spinney" "church-spinney"))
(defn result [w] (cond (in "wait-end" w.story) "The group waited quietly inside by invitation; Midge came to the tunnel edge for a moment and could return inside." (in "picture-end" w.story) "Cora chose a picture outside. Midge stayed in its familiar place, and no one claimed to have seen it come out." True "Cora has not yet chosen how to meet Midge."))
(defn boundary [w] (if (in "heard-em" w.story) "Em owns Midge and invites the visitors in only for a quiet, supervised look. The visitors will not handle Midge or move its hay bowl." "Em has not yet explained the visit."))
(setv story-type
 (connected-story "At Midge's Own Pace" street.id
  "On Church Spinney, Cora would like to meet Ivo's family pet Midge. Em says Midge is resting in its tunnel inside the family home. They can invite the group in to wait quietly for a short look, with no promise that Midge will come out, or Ivo can draw Cora a picture outside and let Midge rest. Em will decide what care Midge needs."
  "Hear what Midge can choose, then decide whether to wait quietly or make a picture outside."
  {"wait-end" #("quiet-look" "Midge came to the edge briefly during the quiet visit.") "picture-end" #("picture-outside" "Cora took a picture while Midge rested.")}
  #((Beat "heard-em" "ask-midge" em.id
      "Em says, ‘Midge is a guinea pig and lives inside with us. I can invite you in for a quiet wait if Cora wants, but we won't pull Midge out or promise it will appear. I own the hay bowl and will leave it where it belongs.’ Ivo offers to draw a picture outside if Cora would rather let Midge rest."
      "Em offered a quiet visit or an outside picture." :pattern "ask ?thing about midge")
    (Beat "heard-cora" "ask-visit" cora.id
      "Cora says she wants to see Midge, but does not want it to be afraid. Ivo explains that Midge can hide in its tunnel and come out when ready. Em says the group can stop the wait at any time. A drawing would show Cora what Ivo remembers, not prove what Midge is doing now."
      "Cora wants to meet Midge without forcing a visit." :after #("heard-em") :pattern "ask ?thing about the visit")
    (Beat "detail-home" "detail-home" em.id
      "Em says this is a family home, not a public room. They can invite Cora, Ivo, and the visitor inside for a quiet supervised wait if Cora chooses it. The invitation is for this visit and does not let anyone take a pet or move its things. The picture plan stays outside."
      "The group discussed home." :after #("heard-cora") :pattern "ask ?thing about the home")
    (Beat "detail-tunnel" "detail-tunnel" ivo.id
      "Ivo says Midge has a familiar tunnel inside. It can remain there if it wants. Em asks him not to lift the tunnel for a better view. Ivo says he can tell Cora where the tunnel is and let her decide whether waiting quietly is worth the chance of seeing nothing."
      "The group discussed tunnel." :after #("heard-cora") :pattern "ask ?thing about the tunnel")
    (Beat "detail-bowl" "detail-bowl" em.id
      "Em owns Midge’s hay bowl and keeps it at home for the animal. They may shift it for care, but no visitor needs to move it. Cora asks whether food should be used to bring Midge out. Em says no; the visit will not change its feeding routine."
      "The group discussed bowl." :after #("heard-cora") :pattern "ask ?thing about the hay bowl")
    (Beat "detail-wait" "detail-wait" cora.id
      "Cora would like to see Midge but understands it might stay hidden during the whole wait. She asks if she can say when she has waited long enough. Em agrees. A quiet wait can end without a sighting, and nobody will pull Midge out to make the visit successful."
      "The group discussed wait." :after #("heard-cora") :pattern "ask ?thing about waiting")
    (Beat "detail-picture" "detail-picture" ivo.id
      "Ivo can draw Midge with the tunnel from memory while the group stays outside. He remembers its round ears and small body. Cora asks him to label the picture as his drawing. It will not say what Midge is doing at the moment he draws it."
      "The group discussed picture." :after #("heard-cora") :pattern "ask ?thing about the picture")
    (Beat "detail-touch" "detail-touch" cora.id
      "Cora asks whether she can hold Midge if it appears. Em says this visit is for looking only; Midge can approach and return to the tunnel without a hand reaching in. Cora agrees she would rather respect that limit than force a longer meeting."
      "The group discussed touch." :after #("heard-cora") :pattern "ask ?thing about touching midge")
    (Beat "detail-sound" "detail-sound" ivo.id
      "Ivo says they can sit and speak softly instead of calling Midge. Em agrees and asks everyone to leave the tunnel and bowl untouched. Cora practices telling Ivo what she sees in a low voice. Quiet waiting is a chance to observe, not a way to make Midge perform."
      "The group discussed sound." :after #("heard-cora") :pattern "ask ?thing about being quiet")
    (Beat "detail-sighting" "detail-sighting" em.id
      "Em says if Midge appears, Cora can describe where it went and for how long they saw it. One appearance would not promise the same response to every visitor. If Midge stays hidden, the honest result is that they waited and did not see it come out."
      "The group discussed sighting." :after #("heard-cora") :pattern "ask ?thing what a sighting means")
    (Beat "detail-choice" "detail-choice" cora.id
      "Cora says the quiet wait gives a chance to see Midge, but may end with no sighting and takes time inside. The picture lets Midge rest without a visit, but she will not see it today. Em offers either plan and waits for Cora to choose."
      "The group discussed choice." :after #("heard-cora") :pattern "ask ?thing what each visit gives")
    (Beat "detail-care" "detail-care" em.id
      "Em is responsible for Midge’s food, water, and familiar place. Today’s visit will not replace that care or add another feed. Ivo can help by keeping the room quiet and telling Cora where she may sit. Em will decide whether the visit should stop if Midge needs space."
      "The group discussed care." :after #("heard-cora") :pattern "ask ?thing about midge care")
    (Beat "detail-draw" "detail-draw" ivo.id
      "Ivo would draw a small body, round ears, and the tunnel beside it. Cora asks if he knows exactly where Midge is inside the tunnel now. He says no; he is drawing from memory. Em says the label should make that clear, so nobody mistakes a drawing for a report."
      "The group discussed draw." :after #("heard-cora") :pattern "ask ?thing how he would draw midge")
    (Beat "detail-time" "detail-time" em.id
      "Em offers a short wait, not an open promise to stay until Midge appears. Cora can end it if she is ready to leave. Ivo asks whether leaving without seeing Midge would be a failure. Em says letting Midge choose would still make it a good visit."
      "The group discussed time." :after #("heard-cora") :pattern "ask ?thing how long to wait")
    (Beat "detail-later" "detail-later" cora.id
      "Cora asks whether choosing the picture today means she can never visit. Em says she can ask again another day, and they will decide then whether a visit suits Midge. A later invitation cannot be assumed from today’s drawing. Ivo says he will keep a space on the back for her question."
      "The group discussed later." :after #("heard-cora") :pattern "ask ?thing about another visit")
    (Beat "detail-note" "detail-note" ivo.id
      "Ivo suggests a small note if they see Midge: it can say where Midge came into view and whether it returned to the tunnel. If they do not see it, the note should not invent a sighting. Cora says she would like to keep a true small observation rather than a bigger guess."
      "The group discussed note." :after #("heard-cora") :pattern "ask ?thing about a sighting note")
    (Beat "detail-owner" "detail-owner" em.id
      "Em owns Midge and decides how to care for it. Ivo can share what he knows and Cora can choose whether to wait or take a picture, within Em’s limits. Neither visitor may open the family home or move the hay bowl on their own. Em offers an invitation only for the quiet visit."
      "The group discussed owner." :after #("heard-cora") :pattern "ask ?thing who makes the decision")
    (Beat "detail-rest" "detail-rest" cora.id
      "Cora says choosing a picture gives Midge a quiet period without a group coming inside. She will miss seeing it today. Ivo offers a drawing with the tunnel and asks her to say which part she wants to know more about. Cora can keep both her interest and the limit on the visit."
      "The group discussed rest." :after #("heard-cora") :pattern "ask ?thing what resting changes")
    (Beat "wait-choice" "choose-wait" cora.id
      "Cora chooses a short quiet wait. Em invites you, Cora, and Ivo into the family home for this visit and asks everyone to leave Midge and its hay bowl in place. ‘If Midge stays in the tunnel, we will let it,’ Em says. Ivo agrees to sit quietly instead of calling it out."
      "Em invited the group inside for a supervised quiet wait." :after #("heard-cora") :group "visit" :reveal #(#(em.id home.id) #(ivo.id home.id) #(cora.id home.id)) :pattern "choose the quiet wait with ?thing")
    (Beat "wait-look" "wait-look" ivo.id
      "The group sits quietly. For a while only the tunnel is visible. Then Midge comes to its edge and pauses, with its nose showing. ‘There,’ Ivo whispers. Nobody reaches in. After a moment Midge turns back into the tunnel. Em says they saw one brief movement; it does not mean Midge will come out for every visitor."
      "Midge came to the edge briefly and returned to the tunnel." :after #("wait-choice") :reveal #(#(note home.id)) :pattern "wait quietly with ?thing")
    (Beat "wait-check" "check-look" cora.id
      "Cora tells Em what she actually saw: Midge at the tunnel edge, then back inside. She had hoped for a longer look, but is glad nobody pulled it out. Ivo writes the brief sighting on a note. Em checks that the hay bowl remains where it was and agrees the visit is finished."
      "Cora described the brief sighting without claiming more." :after #("wait-look") :pattern "check the quiet look with ?thing")
    (Beat "wait-end" "finish-wait" em.id
      "Em thanks the group for letting Midge choose. Cora keeps the sighting note; Ivo leaves the tunnel and bowl alone. The group has seen one brief movement, not a promise about a future visit. Em will continue Midge's care."
      "The short supervised look is complete." :after #("wait-check") :reveal #(#(note cora.id)) :pattern "finish the quiet visit with ?thing")
    (Beat "picture-choice" "choose-picture" cora.id
      "Cora chooses the outside picture. Ivo draws a small animal beside a tunnel, adding the round ears he remembers. Em says Midge stays inside and the drawing shows Ivo's memory, not a live view. Cora would have liked to see Midge today, but accepts that the picture lets it rest."
      "Cora chose a picture while Midge remained inside." :after #("heard-cora") :group "visit" :reveal #(#(picture street.id)) :pattern "choose the outside picture with ?thing")
    (Beat "picture-check" "check-picture" ivo.id
      "Ivo points to the tunnel in his drawing. Cora asks whether Midge came out while they drew it. ‘We don't know; we stayed here,’ Ivo says. He writes ‘Ivo's picture of Midge’ below the drawing. Em says a picture can be a gift without claiming that the animal did anything for it."
      "The drawing is labeled as Ivo's picture, not a live sighting." :after #("picture-choice") :pattern "check the outside picture with ?thing")
    (Beat "picture-end" "finish-picture" em.id
      "Ivo gives Cora the picture. They have not seen Midge today, but she has something he made for her and can ask about a visit another time. Em keeps the hay bowl inside and will continue Midge's care. No one entered the family home or tried to bring Midge out."
      "Cora received Ivo's picture while Midge rested inside." :after #("picture-check") :reveal #(#(picture cora.id)) :pattern "finish the outside picture with ?thing"))
  :rooms [street.id home.id] :cast {em.id street.id ivo.id street.id cora.id street.id midge.id home.id}
  :props {bowl.id home.id tunnel home.id picture None note None}
  :local {tunnel (Entity "feature" "Midge's tunnel" #("tunnel") "A familiar tunnel where Midge can remain out of sight.") picture (Entity "item" "Ivo's picture of Midge" #("picture") "A drawing of Midge and its tunnel, made from Ivo's memory.") note (Entity "item" "the Midge sighting note" #("sighting note" "note") "A note describing Midge's brief appearance at the tunnel edge.")}
  :fixtures [bowl.id tunnel picture note] :aliases {em.id #("em") ivo.id #("ivo") cora.id #("cora") midge.id #("midge")}
  :answers {"what happened on the visit" result "what did em permit" boundary "where is midge" (fn [w] (at-item w midge.id)) "where is the picture" (fn [w] (at-item w picture)) "where is the sighting note" (fn [w] (at-item w note))} :village village))
(defclass MidgeVisit [story-type]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "wait-choice" self.story)))
   (raise (RuleError "Em's family home is private. Ask Em and choose the invited quiet visit first.")))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item midge.id)
   (if (in "wait-look" self.story) "Midge briefly came to the tunnel edge and then returned inside it." "Midge is resting out of sight in its familiar tunnel.")
   (.description (super) item))))
(setv story-type MidgeVisit)
(setv walkthroughs {"wait-end" #("ask em about midge" "ask cora about the visit" "choose the quiet wait with cora" "go to 23 church spinney" "wait quietly with ivo" "check the quiet look with cora" "finish the quiet visit with em") "picture-end" #("ask em about midge" "ask cora about the visit" "choose the outside picture with cora" "check the outside picture with ivo" "finish the outside picture with em")})
(setv optional-walkthroughs {"wait-end" #("ask em about midge" "ask cora about the visit" "ask em about the home" "ask ivo about the tunnel" "ask em about the hay bowl" "ask cora about waiting" "ask ivo about the picture" "ask cora about touching midge" "ask ivo about being quiet" "ask em what a sighting means" "ask cora what each visit gives" "ask em about midge care" "ask ivo how he would draw midge" "ask em how long to wait" "ask cora about another visit" "ask ivo about a sighting note" "ask em who makes the decision" "ask cora what resting changes" "choose the quiet wait with cora" "go to 23 church spinney" "wait quietly with ivo" "check the quiet look with cora" "finish the quiet visit with em")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

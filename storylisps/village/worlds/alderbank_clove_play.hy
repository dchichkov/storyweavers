"Ada lets Clove choose whether to play again."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) cat (village.fact "alderbank-clove") brush (village.fact "alderbank-clove-brush") ada (village.fact "ada-firth") jules (village.fact "jules-penn") home (village.one cat.id "home") street (village.one home.id "street") box "clove-rest-box" toy "clove-play-string" note "clove-play-note" stool "clove-visitor-stool" corner "clove-room-corner")
(assert (= (get cat.fields "species") "cat"))
(assert (= (cat.one "owner") ada.id))
(assert (= (brush.one "owner") ada.id))
(assert (in cat.id (brush.targets "used-with")))
(assert (brush.allowed? "shift" ada.id))
(assert (in jules.id (ada.targets "neighbor")))
(assert (= (get home.fields "access") "family"))
(setv entry-room street.id anchor-facts #("alderbank-clove" "alderbank-clove-brush" "ada-firth" "jules-penn" "alderbank-25-wren-lane" "wren-lane"))
(defn outcome [w] (cond (in "rest-end" w.story) "Ada put the string away after Clove returned to its box. The group let the cat rest." (in "wait-end" w.story) "Ada left the string still for a short wait. Clove came out, touched it once, and returned to its box; Ada then put the string away." True "Ada and Jules have not yet finished the visit with Clove."))
(defn response [w] (if (in "first-play" w.story) "Clove touched the string once, then went back into its box. The group did not pull it out." "Clove's response to the string has not yet been observed."))
(setv story-type
 (connected-story "Clove Has a Choice" street.id
  "Ada says her cat Clove is resting inside its box at home on Wren Lane. Jules hopes to see it play. Ada may invite the group in for a short visit, but Clove can stay in the box or leave a game. Ada can put a string toy on the floor and wait; after Clove's first response, the group will decide whether to put it away or wait quietly once more."
  "Accept Ada's invitation, observe Clove's response, and let the cat choose when to stop."
  {"rest-end" #("toy-away" "Ada put the toy away and Clove rested.") "wait-end" #("one-more-wait" "Clove chose whether to approach again.")}
  #((Beat "invited" "ask-visit" ada.id
      "Ada says, ‘Clove is my cat, and this is my family home. I invite you and Jules in for a short visit. Clove may stay in its box. Please don't reach inside or carry it out.’ Jules says he wants to see the cat play, but agrees to wait for it to approach. Ada keeps Clove's own brush at home; it is not needed for the game."
      "Ada invited the group and set a boundary around Clove's box." :reveal #(#(ada.id home.id) #(jules.id home.id)) :pattern "ask ?thing about the visit")
    (Beat "first-play" "offer-string" ada.id
      "Ada places a separate string toy still on the floor near, but not inside, Clove's box. After a moment Clove comes out, touches the end once with a paw, and goes back into the box. Jules starts to reach for it; Ada asks him to stop and let Clove rest. He moves his hand away. The cat has ended that brief play by returning to its box."
      "Clove touched the string once and returned to the box." :after #("invited") :reveal #(#(toy home.id)) :pattern "offer the string with ?thing")
    (Beat "heard-choice" "ask-choice" jules.id
      "Jules says he would like to see Clove again, but understands that the cat went back to its box. Ada offers to put the string away now, or leave it still for one short quiet wait. Neither plan pulls Clove out or moves the box. Jules asks Ada to choose what is suitable for her cat."
      "Ada can put the toy away or leave it still for one short wait." :after #("first-play") :pattern "ask ?thing about the two plans")
    (Beat "detail-home" "detail-home" ada.id
      "Ada says the house is her family home, not a public room. She invited the visitor and Jules for this short visit, with Clove free to stay in its box. The invitation does not let anyone take the cat, reach into the box, or use its brush without asking."
      "Ada and Jules discussed home." :after #("heard-choice") :pattern "ask ?thing about the home")
    (Beat "detail-box" "detail-box" jules.id
      "Jules sees that Clove returned to the familiar box after touching the string. He had wanted a longer game. Ada asks him to keep the box where it is and leave its opening clear. Jules agrees that he can watch without reaching inside."
      "Ada and Jules discussed box." :after #("heard-choice") :pattern "ask ?thing about the box")
    (Beat "detail-touch" "detail-touch" jules.id
      "Jules says Clove came out, touched the still string once with a paw, then went back into the box. Ada asks whether the cat asked for another game. Jules says he cannot know that from one touch. They can record what they saw without inventing a wish."
      "Ada and Jules discussed touch." :after #("heard-choice") :pattern "ask ?thing about the first touch")
    (Beat "detail-string" "detail-string" ada.id
      "Ada placed a separate string toy on the floor and watched it. It is not tied to Clove or pulled into the box. She can pick it up now, or leave it still for a short supervised wait. In either plan she will put it away before ending the visit."
      "Ada and Jules discussed string." :after #("heard-choice") :pattern "ask ?thing about the string")
    (Beat "detail-brush" "detail-brush" ada.id
      "Ada owns Clove’s brush and keeps it at home. She may lend or shift it, but it is not part of this string game. Jules does not need to take it to see the cat. Ada will leave it in its own place while deciding whether the visit should continue."
      "Ada and Jules discussed brush." :after #("heard-choice") :pattern "ask ?thing about clove brush")
    (Beat "detail-wait" "detail-wait" jules.id
      "Jules would like to wait quietly once more. Ada says the wait must be short and Clove may stay in the box for the whole time. Jules agrees not to call it or move the string toward it. He can be pleased by a response without expecting one."
      "Ada and Jules discussed wait." :after #("heard-choice") :pattern "ask ?thing about another wait")
    (Beat "detail-rest" "detail-rest" ada.id
      "Ada can lift the string away from the floor and let Clove rest. That ends the chance to see another approach in this visit. Jules says he would miss seeing more play, but the cat already returned to its box. He is willing to accept the end of the game."
      "Ada and Jules discussed rest." :after #("heard-choice") :pattern "ask ?thing about putting the toy away")
    (Beat "detail-choice" "detail-choice" jules.id
      "Jules says putting the toy away lets the visit end now, while one short quiet wait gives Clove another chance to approach without requiring it. Ada says both plans leave the box untouched. As Clove’s owner she will choose, and Jules will follow her direction."
      "Ada and Jules discussed choice." :after #("heard-choice") :pattern "ask ?thing what each plan gives")
    (Beat "detail-care" "detail-care" ada.id
      "Ada decides how to care for Clove and knows its familiar box and brush. This visit is a short supervised game, not a reason to change the cat’s food or force handling. She will stop if Clove returns to rest. Jules thanks her for saying what the group may do."
      "Ada and Jules discussed care." :after #("heard-choice") :pattern "ask ?thing about clove care")
    (Beat "detail-note" "detail-note" jules.id
      "Jules can write a separate note saying what he actually saw. It can record the first touch and return, then add a later response only if one happens. Ada says a note is not a promise about another day. He may keep the description small and true."
      "Ada and Jules discussed note." :after #("heard-choice") :pattern "ask ?thing about the visit note")
    (Beat "detail-path" "detail-path" ada.id
      "Ada asks Jules to keep the way beside the box clear. A separate visitor stool can go in the room corner without moving the box. The cat can stay inside or come out on its own. Jules offers to move the stool before the group decides about the toy."
      "Ada and Jules discussed path." :after #("heard-choice") :pattern "ask ?thing about the path")
    (Beat "detail-later" "detail-later" jules.id
      "Jules asks whether the first response tells them how Clove will behave next time. Ada says no. A future visit needs a fresh invitation and a fresh look at what Clove does. Jules agrees not to treat this short game as a promise that the cat will always play."
      "Ada and Jules discussed later." :after #("heard-choice") :pattern "ask ?thing about another visit")
    (Beat "detail-leave" "detail-leave" ada.id
      "Ada says the string will not be left on the floor after the supervised game. If the group waits, she will pick it up once the wait ends and Clove has room to return to the box. If they stop now, she can put it away immediately. The brush remains separate."
      "Ada and Jules discussed leave." :after #("heard-choice") :pattern "ask ?thing about leaving the toy")
    (Beat "clear-path" "clear-path" jules.id
      "Jules moves the separate visitor stool to the room corner so the route beside Clove's box is clear. Ada checks that he has not moved the box or brush. Jules sits there and keeps his hands away from the box. The cat remains free to stay inside or come out."
      "Jules moved the visitor stool clear of the box." :after #("heard-choice") :reveal #(#(stool corner)) :pattern "clear the visitor path with ?thing")
    (Beat "record-first" "record-first" jules.id
      "Jules writes one mark on a separate note for the first observed touch. Ada asks him to add that Clove then returned to the box. He does. This records the first part of the visit; if Ada chooses a quiet wait, they can add what actually happens later rather than guessing."
      "Jules recorded the first touch and Clove's return to the box." :after #("heard-choice") :reveal #(#(note home.id)) :pattern "record the first touch with ?thing")
    (Beat "rest-choice" "choose-rest" ada.id
      "Ada chooses to put the string away. She lifts it without reaching into Clove's box. Jules watches the box from where he sits and does not call the cat out. The first play is over; the group will not wait for another approach today."
      "Ada put the string away and left Clove in its box." :after #("heard-choice") :group "visit" :reveal #(#(toy ada.id)) :pattern "choose to put the toy away with ?thing")
    (Beat "rest-check" "check-rest" jules.id
      "Jules says he saw Clove touch the toy once and go back to its box. He had hoped for a longer game, but agrees not to describe the cat as doing more than he saw. Ada checks that the toy is in her hand and her brush is still in its own place. She writes a brief note of the visit."
      "Jules described the one observed touch and accepted the stop." :after #("rest-choice") :reveal #(#(note home.id)) :pattern "check the quiet rest with ?thing")
    (Beat "rest-end" "finish-rest" ada.id
      "Ada keeps the string away and Clove stays in its box. Jules thanks her for the brief visit. He did not see another game, but Clove was allowed to stop. Ada keeps the note and continues to care for her cat; no one borrowed its brush."
      "The visit ended after one touch and a rest." :after #("rest-check") :reveal #(#(note ada.id)) :pattern "finish the rest plan with ?thing")
    (Beat "wait-choice" "choose-wait" ada.id
      "Ada chooses one short quiet wait with the string lying still. Jules keeps his hands to himself. Ada says if Clove stays in the box, that is an acceptable result; they will not pull it out. They sit without calling or moving the string toward the cat."
      "Ada left the string still for a short wait." :after #("heard-choice") :group "visit" :pattern "choose one quiet wait with ?thing")
    (Beat "wait-look" "watch-wait" jules.id
      "After a short time, Clove comes out of the box, touches the still end of the string once, then turns and returns inside. Jules keeps his hands still and describes the movement quietly. Ada lifts the string away after the cat has returned. She says this was one response today, not a promise about another visit."
      "Clove approached the still string once and returned to the box." :after #("wait-choice") :reveal #(#(toy ada.id) #(note home.id)) :pattern "watch the quiet wait with ?thing")
    (Beat "wait-end" "finish-wait" ada.id
      "Ada keeps the string away and Clove stays in its box. Jules is pleased he saw the cat approach again, and agrees that no one made it leave the box. Ada records the short observation and keeps Clove's brush in its own place. A later visit may be different."
      "Clove approached once during the quiet wait, then rested." :after #("wait-look") :reveal #(#(note ada.id)) :pattern "finish the quiet wait with ?thing"))
  :rooms [street.id home.id] :cast {ada.id street.id jules.id street.id cat.id home.id}
  :props {brush.id home.id box home.id toy None note None stool home.id corner home.id}
  :local {stool (Entity "item" "the visitor stool" #("stool") "A stool that can be moved away from Clove’s box.") corner (Entity "feature" "the room corner" #("room corner") "A place for the visitor stool away from the box.") box (Entity "feature" "Clove's rest box" #("box") "Clove's familiar box, where the cat can rest without being pulled out.") toy (Entity "item" "the string toy" #("string toy" "string") "A separate string toy that Ada can place still or put away.") note (Entity "item" "the Clove visit note" #("visit note" "note") "A note of what Clove actually did during this short visit.")}
  :fixtures [brush.id box toy note stool corner] :open-holders {corner "in"} :aliases {ada.id #("ada") jules.id #("jules") cat.id #("clove")}
  :answers {"what happened during the visit" outcome "how did clove respond first" response "where is clove" (fn [w] (at-item w cat.id)) "where is the string toy" (fn [w] (at-item w toy)) "where is clove's brush" (fn [w] (at-item w brush.id))} :village village))
(defclass CloveVisit [story-type]
 (defn before-travel [self room]
  (when (and (= room home.id) (not (in "invited" self.story)))
   (raise (RuleError "Ada's family home is private. Ask her for the visit first.")))
  (.before-travel (super) room))
 (defn description [self item]
  (if (= item note)
   (if (in "wait-look" self.story) "The note records the first touch and return, and the later touch during the quiet wait." "The note records one touch and Clove's return to its box.")
  (if (= item cat.id)
   (cond (in "wait-look" self.story) "Clove touched the still string during the quiet wait, then returned to its box." (in "first-play" self.story) "Clove touched the string once, then returned to its box." True "Clove is resting inside its familiar box.")
   (.description (super) item)))))
(setv story-type CloveVisit)
(setv walkthroughs {"rest-end" #("ask ada about the visit" "go to 25 wren lane" "offer the string with ada" "ask jules about the two plans" "choose to put the toy away with ada" "check the quiet rest with jules" "finish the rest plan with ada") "wait-end" #("ask ada about the visit" "go to 25 wren lane" "offer the string with ada" "ask jules about the two plans" "choose one quiet wait with ada" "watch the quiet wait with jules" "finish the quiet wait with ada")})
(setv optional-walkthroughs {"wait-end" #("ask ada about the visit" "go to 25 wren lane" "offer the string with ada" "ask jules about the two plans" "ask ada about the home" "ask jules about the box" "ask jules about the first touch" "ask ada about the string" "ask ada about clove brush" "ask jules about another wait" "ask ada about putting the toy away" "ask jules what each plan gives" "ask ada about clove care" "ask jules about the visit note" "ask ada about the path" "ask jules about another visit" "ask ada about leaving the toy" "clear the visitor path with jules" "record the first touch with jules" "choose one quiet wait with ada" "watch the quiet wait with jules" "finish the quiet wait with ada")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

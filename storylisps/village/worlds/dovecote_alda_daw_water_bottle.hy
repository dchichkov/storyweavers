"Alda's bottle and the wide gift."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "alda-daw-water-bottle")
      alda (v.fact "alda-daw")
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-23-church-spinney")
      street (v.fact "church-spinney")
      row (v.fact "pear-tree-row"))

(assert (and (= (bottle.one "owner") alda.id)
             (bottle.allowed? "shift" alda.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "hue") "red")
             (= (get bottle.fields "slot") "shelf")))
(assert (and (= (get alda.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")
             (= (get ivo.fields "pronouns") "he")
             (= (get nell.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in row.id (street.targets "joins"))
             (in nell.id (em.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("alda-daw-water-bottle" "alda-daw" "em-daw"
                     "ivo-daw" "nell-reed" "dovecote-23-church-spinney"
                     "church-spinney")
      banner "alda-gift-banner"
      frame "alda-gift-frame"
      stool "alda-gift-stool"
      patch "alda-gift-patch"
      mat "alda-gift-mat"
      table "alda-gift-table"
      rail "alda-gift-rail")

(defn banner-place [w] (at-item w banner))
(defn frame-place [w] (at-item w frame))
(defn bottle-place [w] (at-item w bottle.id))
(defn nell-place [w] (at-item w nell.id))

(defn plan-state [w]
  (cond
    (in "spread-gift" w.story)
      "The cloth went to Nell on Pear Tree Row. She spread it on the rail."
    (in "offer-gift" w.story)
      "The rolled cloth went to Nell on Pear Tree Row. She has not spread it yet."
    (in "roll-gift" w.story)
      "Ivo rolled the cloth for you to carry to Nell."
    (in "choose-roll" w.story)
      "Ivo chose to send the cloth to Nell. It has not been rolled yet."
    (in "settle-gift" w.story)
      "Nell came to Church Spinney, and the cloth was moved onto the table."
    (in "invite-nell" w.story)
      "Nell agreed to come to Church Spinney to see the gift."
    (in "choose-visit" w.story)
      "Ivo chose to invite Nell to the gift. She has not been asked yet."
    (in "compare" w.story)
      "Ivo has two ideas: send the cloth or invite Nell to see it here."
    True
      "Ivo has not decided how Nell will see the gift."))

(defn frame-memory [w]
  (if (in "catch-frame" w.story)
      "Ivo tried the wide frame on the bend. It tipped, and you and Ivo set it on the clear patch."
      "Ivo is trying to turn the wide frame, but it has not tipped onto the patch yet."))

(setv story-type
 (connected-story
  "The Wide Gift for Nell"
  street.id
  "Ivo is halfway around a bend with a wide cloth frame when its corner catches on the curb. The cloth gives a loud flap. Em reaches for one side, and Alda watches with her red bottle in her hand. Ivo wants Nell to have the gift, but the frame is wider than he thought. Nell is on Pear Tree Row."
  "Help Ivo find a way for Nell to see her gift."
  {"roll-end" #("cloth-on-row" "The gift is open to the light on Pear Tree Row.")
   "visit-end" #("nell-at-gift" "Nell has come to see the gift on Church Spinney.")}
  #(
   (Beat "notice" "notice-bend" ivo.id
    "Ivo braces one boot against the paving. ‘I thought the corner would go round,’ he says, as the frame leans toward the curb. Em catches the other side before it can fall. Alda gives a short laugh at the flapping cloth, then holds her bottle close. There is a clear patch beside the path, but the frame is still balanced on the little stool."
    "Ivo's attempt has left the frame leaning on the stool."
    :pattern "notice the bend with ?thing")

   (Beat "catch-frame" "catch-frame" ivo.id
    "You take one side of the frame and Ivo takes the other. Together you lower it from the stool onto the clear patch. The cloth stays on the frame, though one corner gives another sharp flap. ‘That's not the turn I planned,’ Ivo says. Em moves a foot out of the way and smiles at him. The stool is left empty."
    "The frame moved from the stool to the clear patch."
    :after #("notice") :reveal #(#(frame patch))
    :pattern "lower the frame with ?thing")

   (Beat "gap" "spot-gap" em.id
    "Em points along the paved bend. ‘Look at the space between that curb and us. The frame has to turn as well as move forward.’ Ivo holds his arms apart to show its width, then tries the same turn with just his hands. His elbows meet. ‘Oh,’ he says, and tries again more slowly. The frame stays where you set it."
    "Em and Ivo found why the wide frame was hard to turn."
    :after #("catch-frame") :pattern "spot the narrow bend with ?thing")

   (Beat "corner" "test-corner" ivo.id
    "Ivo lifts a corner of the cloth from the frame and folds it back, without taking the whole cloth off. The painted side is dry, and the fold comes out again when he lets go. ‘It could roll,’ he says, ‘if we leave the frame here.’ Em asks him to think about what Nell would see at the other end. Ivo looks toward Pear Tree Row."
    "Ivo tested a fold without removing the cloth."
    :after #("gap") :pattern "test the cloth corner with ?thing")

   (Beat "bottle-rest" "rest-bottle" alda.id
    "Alda reaches toward a small mat beside Em. She sets her red bottle on it herself and pats the mat once. ‘There,’ she says. The bottle is small and light, but its round edge was close to the space Ivo wanted for the cloth. Em leaves it where Alda put it. Ivo has room to show the size of a roll with both hands."
    "Alda moved her bottle from her hand to the mat."
    :after #("corner") :reveal #(#(bottle.id mat))
    :pattern "offer the mat to ?thing")

   (Beat "compare" "compare-ways" ivo.id
    "Ivo points first to the cloth and then along the street. ‘You could take it rolled up. Nell could open it there.’ He looks back at the frame. ‘Or I could leave it open and you could ask Nell to come here.’ Em says both ideas need a little more work. Ivo wants the choice to change what Nell actually gets to see."
    "Ivo set out two ways for Nell to see the gift."
    :after #("bottle-rest") :pattern "weigh the two ways with ?thing")

   (Beat "choose-roll" "choose-roll" ivo.id
    "‘Let's send it to her,’ Ivo says. He runs a finger along the edge without lifting the cloth. ‘She can see it on Pear Tree Row, and the frame can stay here.’ Em asks if he wants the painted side inside the roll. Ivo nods. He has chosen the journey for the cloth, but it is still spread on the frame."
    "Ivo chose to send the cloth; it remains on the frame."
    :after #("compare") :group "gift-route"
    :pattern "choose the rolled gift with ?thing")

   (Beat "roll-gift" "roll-gift" ivo.id
    "Ivo frees the cloth from the frame while you hold the loose edge. Together you roll it with the painting inside. The wide, empty frame remains on the patch, and the roll fits across your arms. Ivo passes the actual roll to you. ‘Please let Nell open it,’ he says. Em gives the end a light press so it will not unroll on the way."
    "Ivo and the visitor rolled the cloth; the visitor carries it."
    :after #("choose-roll") :reveal #(#(banner "pack"))
    :pattern "roll the gift with ?thing")

   (Beat "offer-gift" "offer-gift" nell.id
    "Nell looks up as you reach her on Pear Tree Row. ‘A gift? From Ivo?’ She takes the roll from your arms, holding it across both hands. You tell her about the wide frame and the bend; she laughs quietly at the thought of Ivo measuring with his elbows. She has the cloth now, but the painting is still inside the roll."
    "Nell took the rolled gift from the visitor."
    :after #("roll-gift") :carry #("alda-gift-banner")
    :reveal #(#(banner nell.id))
    :pattern "offer the roll to ?thing")

   (Beat "spread-gift" "spread-gift" nell.id
    "Nell rests the roll on the low rail and opens it with your help. A bright painted flower appears, then another, until the whole cloth lies across the rail. The breeze lifts an edge and lets it settle. ‘He made all that for me?’ Nell asks. She bends close to see the small leaves. The cloth is visible here; its frame is still on Church Spinney."
    "Nell spread the cloth on the rail on Pear Tree Row."
    :after #("offer-gift") :reveal #(#(banner rail))
    :pattern "spread the gift with ?thing")

   (Beat "roll-end" "finish-roll" nell.id
    "Nell traces the air above a painted leaf without touching it. ‘I want Ivo to know I saw the little ones too,’ she says. She asks you to carry that thanks back when you next see him. For now she stays by the rail, where the flowers are open to the soft light. The empty frame can wait on the other street."
    "Nell saw the gift on Pear Tree Row."
    :after #("spread-gift") :pattern "share the flowers with ?thing")

   (Beat "choose-visit" "choose-visit" ivo.id
    "‘I'd rather show her here,’ Ivo says. He points to the cloth, still open on the frame. ‘Then she can see the flowers all at once, and I can be there when she does.’ Em agrees to wait with him and Alda while you find Nell. Nothing has been moved by the choice. Ivo gives you a quick smile and asks you to invite her."
    "Ivo chose to invite Nell; the cloth remains on its frame."
    :after #("compare") :group "gift-route"
    :pattern "choose the visit with ?thing")

   (Beat "invite-nell" "invite-nell" nell.id
    "You tell Nell that Ivo has made her something too wide to bring around the bend. ‘Then I'll go to it,’ she says. She turns toward Church Spinney, walking ahead while you have a moment to follow. She does not yet know what is painted on the cloth. The invitation moves Nell, not the gift; Ivo and the frame are waiting on the other street."
    "Nell walked to Church Spinney to see Ivo's gift."
    :after #("choose-visit") :reveal #(#(nell.id street.id))
    :pattern "invite ?thing to the gift")

   (Beat "show-gift" "show-gift" nell.id
    "Nell reaches the clear patch and stops beside Ivo. The cloth is still open on its frame. ‘Flowers!’ she says, and Ivo's face lights up. He points out a small leaf near the edge that she might have missed. Em gives them room to look. Alda pats her mat and says, ‘Nell,’ while the breeze moves the edge of the cloth."
    "Nell saw Ivo's painting on the frame."
    :after #("invite-nell") :pattern "show the painting to ?thing")

   (Beat "settle-gift" "settle-gift" ivo.id
    "Ivo wants Nell to see the flowers without the frame between them. You hold one edge while he frees the cloth, and together you lay it on the low table. Nell smooths a corner with her palm. The empty frame stays on the patch. ‘Now I can see this bit too,’ she says, pointing to a tiny leaf at the edge."
    "The visitor and Ivo moved the cloth from the frame to the table."
    :after #("show-gift") :reveal #(#(banner table))
    :pattern "lay the gift flat with ?thing")

   (Beat "visit-end" "finish-visit" nell.id
    "Nell leans over the table, looking from the big flower to the little leaf. ‘I like that you made room for both,’ she tells Ivo. He shows her where his brush made a crooked line, and she says it looks like a stem moving in the wind. Alda reaches up to Em, who lifts her for a better view. Nell stays beside the gift."
    "Nell saw the gift with Ivo on Church Spinney."
    :after #("settle-gift") :pattern "share the table with ?thing")

   (Beat "why-flowers" "hear-flowers" ivo.id
    "‘Nell works with flowers,’ Ivo says. ‘I wanted to make some that would stay just as they are for her to look at.’ He tells you how he painted the small leaves after the big flowers, using the end of the brush for each one. ‘The little bits took the longest,’ he adds. He seems pleased that you asked about them."
    "Ivo explained why he painted flowers for Nell."
    :after #("notice") :pattern "hear the flower idea from ?thing")

   (Beat "neighbor" "hear-neighbor" em.id
    "Em says Nell is their neighbor and that Ivo wanted the gift to be a surprise. ‘He kept asking me whether the flowers needed more leaves,’ they say. ‘I said he should stop when he liked them.’ Em's voice is bright, and they hold up a hand as if another leaf might still be added. ‘He found a place for quite a few.’"
    "Em described Ivo's plan for their neighbor."
    :after #("notice") :pattern "hear about nell from ?thing")

   (Beat "alda-talk" "hear-alda" alda.id
    "Alda points at the cloth and says, ‘Big!’ She holds her arms apart, then brings her hands together. Ivo copies her, making his own arms as wide as he can. Alda laughs and tries again. Em says Alda noticed the cloth moving in the air. She gives the cloth another look, then turns her attention back to the people beside her."
    "Alda showed how wide the cloth looked to her."
    :after #("notice") :pattern "hear about big from ?thing")

   (Beat "bottle-detail" "hear-bottle" em.id
    "‘That's Alda's bottle,’ Em says. ‘It's the small red one, with steel under the color. She uses it for a drink.’ They tell you that it is usually kept on a shelf at home. Alda looks toward Em at the sound of her name. Em smiles back, then lets her look at the gift again. They do not ask you to take the bottle."
    "Em described Alda's bottle and its usual place."
    :after #("notice") :pattern "hear about the bottle from ?thing")

   (Beat "nell-colors" "hear-colors" nell.id
    "Nell tells you she likes to find small leaves among big flowers. ‘A little green can change the whole look,’ she says. She makes a tiny shape in the air with one finger, then opens her hand wide. ‘I like the big ones too. They can be loud without making a sound.’ She smiles at her own words and looks along the street."
    "Nell described the flowers and leaves she likes."
    :pattern "hear about flowers from ?thing")
   )
  :rooms [street.id row.id home.id]
  :closed [home.id]
  :cast {alda.id street.id em.id street.id ivo.id street.id nell.id row.id}
  :props {bottle.id alda.id banner frame frame stool stool street.id
          patch street.id mat street.id table street.id rail row.id}
  :local
  {banner (Entity "item" "the painted cloth" #("cloth" "gift")
           "A wide cloth with painted flowers and small leaves.")
   frame (Entity "feature" "the wide frame" #("frame")
          "A wide wooden frame for holding the cloth open.")
   stool (Entity "feature" "the little stool" #("stool")
          "A small, low stool beside the path.")
   patch (Entity "feature" "the clear patch" #("patch")
          "A clear patch beside the paved path.")
   mat (Entity "feature" "the small mat" #("mat")
        "A small mat beside the path.")
   table (Entity "feature" "the low table" #("table")
          "A low table with room for the cloth.")
   rail (Entity "feature" "the low rail" #("rail")
         "A low rail with room to spread the cloth.")}
  :details
  {street.id "Church Spinney bends past the Daw home. The paving is dry and the curb is low."
   row.id "Pear Tree Row joins Church Spinney. A low rail stands beside the way."
   bottle.id "Alda's small red bottle has a dull finish and a steel base."}
  :aliases {alda.id #("alda") em.id #("em") ivo.id #("ivo")
            nell.id #("nell") bottle.id #("bottle")}
  :fixtures [bottle.id banner frame stool patch mat table rail]
  :open-holders {frame "on" stool "on" patch "on" mat "on" table "on" rail "on"}
  :answers {"where is the banner" banner-place
            "where is the frame" frame-place
            "where is aldas bottle" bottle-place
            "where is nell" nell-place
            "what is the plan" plan-state
            "what happened to the frame" frame-memory}
  :village v))

(setv common
 #("notice the bend with ivo"
   "where is the frame"
   "lower the frame with ivo"
   "where is the frame"
   "spot the narrow bend with em"
   "test the cloth corner with ivo"
   "where is aldas bottle"
   "offer the mat to alda"
   "where is aldas bottle"
   "weigh the two ways with ivo"))

(setv rolled
 #("choose the rolled gift with ivo"
   "where is the banner"
   "roll the gift with ivo"
   "where is the banner"
   "go to pear tree row"
   "where is the banner"
   "offer the roll to nell"
   "where is the banner"
   "spread the gift with nell"
   "where is the banner"
   "share the flowers with nell"))

(setv visiting
 #("choose the visit with ivo"
   "go to pear tree row"
   "where is nell"
   "invite nell to the gift"
   "where is nell"
   "go to church spinney"
   "show the painting to nell"
   "where is the banner"
   "lay the gift flat with ivo"
   "where is the banner"
   "share the table with nell"))

(setv walkthroughs
 {"roll-end" (+ common rolled)
  "visit-end" (+ common visiting)})

(setv optional-common
 #("notice the bend with ivo"
   "hear the flower idea from ivo"
   "hear about nell from em"
   "hear about big from alda"
   "hear about the bottle from em"
   "where is the frame"
   "lower the frame with ivo"
   "where is the frame"
   "spot the narrow bend with em"
   "test the cloth corner with ivo"
   "where is aldas bottle"
   "offer the mat to alda"
   "where is aldas bottle"
   "weigh the two ways with ivo"))

(setv optional-walkthroughs
 {"roll-end"
  (+ optional-common
     #("choose the rolled gift with ivo"
       "where is the banner"
       "roll the gift with ivo"
       "where is the banner"
       "go to pear tree row"
       "hear about flowers from nell"
       "where is the banner"
       "offer the roll to nell"
       "where is the banner"
       "spread the gift with nell"
       "where is the banner"
       "share the flowers with nell"))
  "visit-end"
  (+ optional-common
     #("choose the visit with ivo"
       "go to pear tree row"
       "hear about flowers from nell"
       "where is nell"
       "invite nell to the gift"
       "where is nell"
       "go to church spinney"
       "show the painting to nell"
       "where is the banner"
       "lay the gift flat with ivo"
       "where is the banner"
       "share the table with nell"))})

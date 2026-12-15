"A ticket for Cloud's brush."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "gorsewell-cloud-brush")
      usha (v.fact "usha-patel")
      kiran (v.fact "kiran-patel")
      cloud (v.fact "gorsewell-cloud")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps"))

(assert (and (= (brush.one "owner") usha.id)
             (= (brush.one "used-with") cloud.id)
             (brush.allowed? "shift" usha.id)
             (brush.allowed? "lend" usha.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "form") "comb")
             (= (get brush.fields "slot") "hook")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")
             (= (get cloud.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (cloud.one "home") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in usha.id (kiran.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("gorsewell-cloud-brush" "usha-patel" "kiran-patel"
                     "gorsewell-cloud" "gorsewell-23-well-steps" "well-steps")
      ticket "cloud-ticket-card"
      counter "cloud-ticket-counter"
      puddle "cloud-ticket-puddle"
      tray "cloud-ticket-tray")

(defn ticket-place [w]
  (at-item w ticket))

(defn brush-place [w]
  (at-item w brush.id))

(defn route-state [w]
  (cond
    (in "far-delivery" w.story)
    "The ticket has reached the far tray, beyond the puddle."
    (in "near-delivery" w.story)
    "The ticket has reached the near counter, on this side of the puddle."
    (in "choose-far" w.story)
    "You chose the far tray. The ticket has not reached it yet."
    (in "choose-near" w.story)
    "You chose the near counter. The ticket has not reached it yet."
    (in "lift-ticket" w.story)
    "The ticket is out of the puddle. You have not chosen its landing place."
    (in "slip-ticket" w.story)
    "Kiran's slide sent the ticket into the puddle; it has not been lifted out."
    True
    "Kiran has set the ticket on the near counter, but the journey has not begun."))

(defn brush-plan [w]
  (cond
    (in "set-brush" w.story)
    "Usha set Cloud's brush on the far tray herself."
    (in "near-customer" w.story)
    "Usha made the brush a customer while keeping it in her hand."
    (in "brush-terms" w.story)
    "Usha will keep hold of the brush, or set it on the far tray herself if you choose that route."
    True
    "Usha has the brush. She has not yet agreed to a part for it in the game."))

(defn slide-memory [w]
  (if (in "slip-ticket" w.story)
    "Kiran pushed the ticket toward the far side. It stopped in the puddle, not on the tray."
    "Kiran has not yet tried to slide the ticket across."))

(defn card-state [w]
  (cond
    (in "far-reading" w.story)
    "Kiran read the ticket at the far tray: one journey for Cloud's brush."
    (in "near-reading" w.story)
    "Kiran read the ticket at the near counter: one journey for Cloud's brush."
    (in "lift-ticket" w.story)
    "The wet ticket still says one journey for Cloud's brush."
    (in "slip-ticket" w.story)
    "The ticket is wet. Kiran has not yet read it after the slide."
    True
    "Kiran wrote a ticket for one journey for Cloud's brush."))

(setv story-type
  (connected-story
    "Kiran's Puddle Ticket"
    street.id
    "A card slides off Kiran's little counter and stops at its edge. ‘The brush needs a ticket!’ they call, catching the card just before it falls. On Well Steps, a shallow puddle lies between their counter and a tray. Usha stands nearby with Cloud's wooden brush in her hand. Cloud is at home; the brush, Kiran says, is about to make a very important journey."
    "Help Kiran get the ticket to a landing place and make a journey for Cloud's brush."
    {"near-end" #("near-counter" "The ticket stays on the near counter while Usha holds the brush.")
     "far-end" #("far-tray" "The ticket and Cloud's brush stay together on the far tray.")}
    #(
      (Beat "pitch" "hear-pitch" kiran.id
        "Kiran gives the card a little tap. ‘This is the ticket office, and that tray is the far side of the world. You can be the person who decides where the ticket lands.’ They point past the puddle, then back to the counter. ‘A journey can be short or long, but the ticket has to get there first.’"
        "Kiran invited you to decide where the ticket lands."
        :pattern "hear the journey from ?thing")

      (Beat "usha-view" "hear-brush-owner" usha.id
        "Usha turns the oval brush in her hand. Its brown wood is smooth and its gray trim catches the light. ‘I brought it out after seeing to Cloud,’ she says. ‘I was going to put it back on its hook.’ She smiles at Kiran. ‘I can stay for one journey, but I want to know what part the brush is playing.’"
        "Usha wants to know the part the brush plays before it goes back."
        :after #("pitch") :pattern "hear the brush owner ?thing")

      (Beat "slip-ticket" "slide-ticket" kiran.id
        "‘It can go on its own!’ Kiran gives the card a push toward the tray. It runs off the counter, dips, and lands flat in the shallow puddle with a small plip. Kiran looks at the ticket. ‘I thought it would go farther.’ The tray is still across the water, and the ticket is floating at the near edge, not quite within their reach."
        "Kiran's slide sent the ticket into the puddle."
        :after #("usha-view") :reveal #(#(ticket puddle))
        :pattern "watch the slide with ?thing")

      (Beat "read-gap" "study-gap" kiran.id
        "Kiran crouches by the edge. A little breeze turns one corner of the card, but the wet surface holds it back. ‘The tray isn't that far away,’ they say, then stretch a hand over the water and stop short. ‘All right, it's farther than I thought.’ You can reach the near edge without stepping into the puddle."
        "Kiran discovered that the far tray is beyond their reach."
        :after #("slip-ticket") :pattern "study the gap with ?thing")

      (Beat "brush-terms" "settle-brush-part" usha.id
        "‘Could the brush be the passenger?’ Kiran asks. Usha considers it. ‘It can be a customer in my hand at the near counter. Or, if the ticket goes to the far tray, I'll walk round and set the brush beside it myself.’ She does not hand the brush over. Kiran nods; either way, Cloud can stay at home."
        "Usha offered two parts for her brush while keeping control of it."
        :after #("read-gap") :pattern "settle the brush part with ?thing")

      (Beat "lift-ticket" "lift-wet-ticket" kiran.id
        "You reach to the near edge and lift the ticket out by a dry corner. A drop runs from the card onto the paving. Kiran leans close enough to see the writing. ‘It still says one journey,’ they say, breathing more easily. You hold the card flat in your hand; nobody has yet chosen where to deliver it."
        "You lifted the actual ticket out of the puddle."
        :after #("brush-terms") :reveal #(#(ticket "pack"))
        :pattern "lift the wet ticket with ?thing")

      (Beat "map-route" "map-landing" kiran.id
        "Kiran points to the counter, then traces a wide path around the puddle toward the tray. ‘Near is the little trip. Far is the trip all the way round.’ Usha says she has time for either one. Kiran looks at you. ‘You have the ticket, so you choose where it lands. Don't make it fly again, please.’"
        "Kiran offered a near landing and a route around the puddle."
        :after #("lift-ticket") :pattern "map the landing with ?thing")

      (Beat "choose-near" "choose-near-landing" kiran.id
        "‘The near counter,’ you say. Kiran makes a short line in the air with one finger. ‘A very small journey! The ticket can come home to the office.’ Usha raises the brush a little, ready to play its customer. You still have the ticket; choosing the counter has not put the card down."
        "You chose the near counter without moving the ticket."
        :after #("map-route") :group "landing-choice"
        :pattern "choose the near landing with ?thing")

      (Beat "near-delivery" "deliver-near-ticket" kiran.id
        "You set the ticket flat on the near counter. Its wet corner curls up, but the writing faces the open air. Kiran draws the edge of a finger beside it, not over the words. ‘The shortest journey in the world,’ they say. Usha brings the brush close in her hand, as though it is waiting at the counter."
        "You placed the ticket on the near counter."
        :after #("choose-near") :carry #(ticket)
        :reveal #(#(ticket counter))
        :pattern "deliver the near ticket with ?thing")

      (Beat "near-customer" "welcome-brush" usha.id
        "Usha holds the brush upright beside the counter. In a very low voice she says, ‘One ticket, please. I have nothing to pay with, but I have a fine wooden back.’ Kiran laughs and points to the card. ‘This one is already paid for.’ The brush stays in Usha's hand; its round edge does not touch the wet ticket."
        "Usha played the customer while holding her brush."
        :after #("near-delivery") :pattern "welcome the brush with ?thing")

      (Beat "near-reading" "read-near-ticket" kiran.id
        "Kiran bends over the counter and reads aloud, ‘One journey for Cloud's brush.’ The words are still clear, though a little water has spread at the edge. ‘It came back to the same place,’ they say. ‘That counts. It went out and came back in your hand.’ Usha lets the brush give a small, careful bow."
        "Kiran read the ticket at the near counter."
        :after #("near-customer") :pattern "read the near ticket with ?thing")

      (Beat "near-end" "finish-near-journey" kiran.id
        "Kiran stands behind the counter and waves the brush on its way. ‘Next customer!’ they call, then see that the only customer is still there and laugh again. Usha keeps hold of the brush. The ticket remains on the counter, its damp corner lifting in the breeze, while Kiran considers where a second short journey might go."
        "The near journey ended with the ticket on the counter."
        :after #("near-reading") :pattern "finish the short journey with ?thing")

      (Beat "choose-far" "choose-far-landing" kiran.id
        "‘The far tray,’ you say. Kiran's eyes follow the wide way around the water. ‘Then the ticket gets a proper long journey. I won't push it this time.’ Usha shifts her feet toward the dry path, still holding the brush. You have the ticket in your hand; the choice alone has not carried it across."
        "You chose the far tray without moving the ticket."
        :after #("map-route") :group "landing-choice"
        :pattern "choose the far landing with ?thing")

      (Beat "far-delivery" "deliver-far-ticket" kiran.id
        "You take the dry way around the puddle and lay the ticket on the far tray. From the counter, Kiran calls, ‘It got there!’ The damp corner rests against the rim instead of hanging over the water. Usha follows around the same way with her brush. The ticket is on the tray; the brush is still in her hand."
        "You carried the ticket around the puddle to the far tray."
        :after #("choose-far") :carry #(ticket)
        :reveal #(#(ticket tray))
        :pattern "deliver the far ticket with ?thing")

      (Beat "set-brush" "set-brush-beside-ticket" usha.id
        "Usha lowers Cloud's brush onto the dry part of the tray, beside the ticket. She turns its round edge away from the damp corner. ‘There,’ she says. ‘It has a place to wait for its journey.’ Kiran comes around the puddle to look, their boots making a quick patter on the paving. The brush and ticket are both visible on the tray."
        "Usha placed her brush beside the ticket on the far tray."
        :after #("far-delivery") :reveal #(#(brush.id tray))
        :pattern "settle the brush on the tray with ?thing")

      (Beat "far-reading" "read-far-ticket" kiran.id
        "Kiran leans over the tray and reads, ‘One journey for Cloud's brush.’ They point at the wet edge. ‘The water nearly got the words, but not quite.’ Usha looks at the brush beside the card. ‘A good place to wait,’ she says, ‘and I can pick it up when we're done.’ Kiran makes a quiet sound like a distant bell."
        "Kiran read the ticket beside the brush on the far tray."
        :after #("set-brush") :pattern "read the far ticket with ?thing")

      (Beat "far-end" "finish-far-journey" kiran.id
        "‘All aboard!’ Kiran calls softly, then lets the bell sound fade. The brush rests beside the ticket on the tray, with the wet corner turned away from its wood. Usha waits with them on the far side. Kiran looks back at the counter across the puddle. ‘Next time,’ they say, ‘the ticket can go around from the start.’"
        "The far journey ended with brush and ticket on the tray."
        :after #("far-reading") :pattern "finish the long journey with ?thing")

      (Beat "ask-world" "ask-about-world" kiran.id
        "‘What's beyond the far tray?’ you ask. Kiran thinks for a moment. ‘A place with a hundred counters, and every one has a different ticket for sale. But this one is for Cloud's brush, so it only needs one.’ They make a little square in the air. ‘The tray can be a station today. Tomorrow it could be a boat.’"
        "Kiran described the world beyond the tray."
        :after #("map-route") :pattern "ask ?thing about the far world")

      (Beat "ask-slide" "ask-about-slide" kiran.id
        "Kiran holds two fingers a short way apart. ‘I thought one push would send it all the way. Then it went down instead of across.’ They press the fingers together. ‘The puddle was closer than I thought, and the tray was farther.’ They smile. ‘A ticket can travel in someone's hand. It doesn't have to do everything itself.’"
        "Kiran described the mistake and a different way to move the ticket."
        :after #("slip-ticket") :pattern "ask ?thing about the slide")

      (Beat "ask-cloud" "ask-about-cloud" usha.id
        "‘Does Cloud like to travel?’ you ask. Usha smiles. ‘Cloud likes to look at things, but this is a journey for the brush, not for the cat. Cloud is at home.’ She makes a little oval with her fingers. ‘The brush is light, and I know its grip. I brought it outside myself; I can take it back when we're ready.’"
        "Usha distinguished the game for the brush from a trip for Cloud."
        :after #("brush-terms") :pattern "ask ?thing about cloud")

      (Beat "ask-ticket" "ask-about-writing" kiran.id
        "Kiran tells you how they wrote the ticket: ‘I made the words big so the passenger could read them. Then I remembered a brush can't read, so I made them big for me instead.’ They give a little bow. ‘I can be the ticket reader as well as the person at the counter. That's two jobs for one person.’"
        "Kiran explained the writing on the ticket and their part in the game."
        :after #("map-route") :pattern "ask ?thing about the writing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {usha.id street.id kiran.id street.id}
    :props {brush.id usha.id
            ticket counter
            counter street.id
            puddle street.id
            tray street.id}
    :local {
      ticket (Entity "item" "the journey ticket" #("ticket" "card")
               "A card with large writing for one journey.")
      counter (Entity "feature" "the near counter" #("counter" "near counter")
                "Kiran's small pretend ticket counter, on the near side of the puddle.")
      puddle (Entity "feature" "the shallow puddle" #("puddle")
               "A shallow puddle between Kiran's counter and the far tray.")
      tray (Entity "feature" "the far tray" #("tray" "far tray")
             "A tray on the other side of the puddle, with a rim around its edge.")}
    :fixtures [brush.id ticket counter puddle tray]
    :open-holders {counter "on" puddle "on" tray "on"}
    :aliases {usha.id #("usha") kiran.id #("kiran") brush.id #("brush")}
    :answers {
      "where is the ticket" ticket-place
      "where is clouds brush" brush-place
      "what route did i choose" route-state
      "what did usha agree" brush-plan
      "what happened to the slide" slide-memory
      "what does the ticket say" card-state}
    :village v))

(setv common
  #("hear the journey from kiran"
    "hear the brush owner usha"
    "watch the slide with kiran"
    "study the gap with kiran"
    "settle the brush part with usha"
    "lift the wet ticket with kiran"
    "map the landing with kiran"))

(setv near-commands
  #("choose the near landing with kiran"
    "deliver the near ticket with kiran"
    "welcome the brush with usha"
    "read the near ticket with kiran"
    "finish the short journey with kiran"))

(setv far-commands
  #("choose the far landing with kiran"
    "deliver the far ticket with kiran"
    "settle the brush on the tray with usha"
    "read the far ticket with kiran"
    "finish the long journey with kiran"))

(setv optional-commands
  #("ask kiran about the far world"
    "ask kiran about the slide"
    "ask usha about cloud"
    "ask kiran about the writing"))

(setv walkthroughs
  {"near-end" (+ common near-commands)
   "far-end" (+ common far-commands)})

(setv optional-walkthroughs
  {"near-end" (+ common optional-commands near-commands)
   "far-end" (+ common optional-commands far-commands)})

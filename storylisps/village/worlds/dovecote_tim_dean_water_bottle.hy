"Tim's ferry has one bottle and two ways across."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "tim-dean-water-bottle")
      tim (v.fact "tim-dean")
      cora (v.fact "cora-yu")
      billy (v.fact "billy-dean")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch")
      road (v.fact "dove-street")
      ticket "ferry-ticket"
      roof "ferry-roof"
      marker "ferry-marker"
      patch "ferry-patch"
      quay "ferry-quay"
      bridge "ferry-bridge"
      bank "ferry-bank")

(assert (and (= (bottle.one "owner") tim.id)
             (bottle.allowed? "shift" tim.id)))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "water") "none")))
(assert (and (= (get tim.fields "pronouns") "he")
             (= (get cora.fields "pronouns") "she")
             (= (get billy.fields "pronouns") "he")))
(assert (in road.id (street.targets "joins")))
(assert (= (get home.fields "access") "family"))

(setv entry-room street.id
      anchor-facts #("tim-dean-water-bottle" "tim-dean" "cora-yu"
                     "billy-dean" "dovecote-27-stone-arch"
                     "stone-arch" "dove-street"))

(defn bottle-place [w] (at-item w bottle.id))
(defn ticket-place [w] (at-item w ticket))
(defn marker-place [w] (at-item w marker))

(defn roof-state [w]
  (+ (at-item w roof) " "
     (if (.get w.story "bridge-crossing")
       "The bottle flattened it when Tim set the bottle on the bridge."
       "It has not been flattened by the bottle.")))

(defn route-state [w]
  (cond
    (.get w.story "bank-crossing") "The bottle has reached the bank."
    (.get w.story "bridge-crossing") "The bottle has reached the bridge."
    (.get w.story "choose-bank") "You chose the bank route. Tim has not moved the bottle there yet."
    (.get w.story "choose-bridge") "You chose the bridge route. Tim has not moved the bottle there yet."
    (.get w.story "compare") "The bridge and the bank are both possible; you haven't chosen."
    True "Cora hasn't shown you both routes yet."))

(defn slip-state [w]
  (cond
    (.get w.story "catch-ticket")
      "Cora saw the ticket slide when she bumped the dock. You caught it and returned it to the dock."
    (.get w.story "slip")
      "Cora saw the ticket slide when she bumped the dock. It came to rest on the patch."
    True "Cora has not bumped the dock yet."))

(defn marker-state [w]
  (+ (marker-place w) " "
     (if (.get w.story "mark-shore")
       "You set it at the dock as a sign for the ferry."
       "It has not been set at the dock.")))

(setv story-type
 (connected-story
  "Tim's Ferry and the Paper Roof"
  street.id
  "Cora has made a ferry from paper on the pavement of Stone Arch. Its little roof is balanced over a bridge, and a ticket is slipping toward the edge of the dock. Tim holds his cream water bottle upright. ‘That's our cargo,’ he says. Cora points at the gap and asks you to be the person who chooses the way across."
  "Help the ferry reach a landing, and see what your choice does to the little roof."
  {"bridge-end" #("bottle-on-bridge" "The bottle stands on the bridge, with the flattened roof beside the game.")
   "bank-end" #("bottle-on-bank" "The bottle and ticket have reached the bank; the roof remains on the bridge.")}
  #(
    (Beat "slip" "hear-ferry" tim.id
     "Tim points to his bottle. ‘It's a ferry for a very important bottle,’ he says quietly, then smiles. Cora leans in to make a low boat sound and bumps the dock with her sleeve. The ticket slides onto a patch of pavement. ‘Oh! That was the last passenger,’ she says. Tim keeps the bottle in his hand while she looks at you."
     "Cora bumped the dock and the ticket slid off."
     :reveal #(#(ticket patch))
     :pattern "hear the ferry from ?thing")

    (Beat "catch-ticket" "catch-ticket" cora.id
     "You catch the ticket before it can slide any farther and put it back on the dock. Cora presses a finger beside it, not on it. ‘The passenger can wait here,’ she says. ‘I thought the paper would stay still when I touched the dock.’ Tim watches the ticket settle, then lifts his bottle a little to show you the cargo."
     "You returned the ticket to the dock."
     :after #("slip") :reveal #(#(ticket quay))
     :pattern "catch the ticket with ?thing")

    (Beat "trace-gap" "trace-gap" cora.id
     "Cora traces a gap between the dock and the bank with one finger. ‘That's the water. You can't see it because it's pretend.’ The paper bridge crosses the gap, with a paper roof resting on it. There is also a way around the end. She wants the passenger and the cargo to arrive, but she wants the roof to stay a roof, too."
     "Cora showed you the gap and the two ways around it."
     :after #("catch-ticket")
     :pattern "trace the gap with ?thing")

    (Beat "consult-billy" "consult-billy" billy.id
     "Billy is at the corner on Dove Street. He listens to your account, then holds one hand flat and rests a finger across it. ‘Paper can hold a little until it can't,’ he says. ‘I'd have a look at what is under the bottle before setting it down.’ He wants the game kept to its small patch, clear of the way people walk."
     "Billy suggested looking at the support."
     :after #("trace-gap")
     :pattern "consult ?thing about the bridge")

    (Beat "cargo" "ask-cargo" tim.id
     "Tim turns the bottle in his hand. Its cream face is plain, and the steel base makes a soft sound against his ring when he taps it. ‘It's empty. I brought it out for the game,’ he says. ‘I'll move my bottle where you choose. I want it standing when it gets there, not rolling away with all the passengers.’"
     "Tim offered to move his own bottle."
     :after #("consult-billy")
     :pattern "ask ?thing about the cargo")

    (Beat "compare" "compare-routes" cora.id
     "Cora holds her hands on either side of the gap. ‘Over the bridge is the short way. The bottle has to stand on the roof there.’ She moves one hand around the end. ‘The bank is farther, but the roof can stay where it is.’ Tim waits with the bottle. Cora gives you the choice; neither route has been taken yet."
     "Cora showed the cost that might come with the short route."
     :after #("cargo")
     :pattern "compare the routes with ?thing")

    (Beat "choose-bridge" "choose-bridge" tim.id
     "You point to the short route over the bridge. Tim nods and brings the bottle close, still holding it. Cora puts her hand near the roof, then pulls it back. ‘Maybe it will be strong enough,’ she says. Tim looks at the little paper shape and waits for your signal. The bottle has not touched the bridge."
     "You chose the bridge; the bottle is still in Tim's hand."
     :after #("compare") :group "ferry-route"
     :pattern "choose the bridge with ?thing")

    (Beat "bridge-crossing" "guide-bridge" tim.id
     "At your signal, Tim sets the bottle upright on the bridge. Its base presses the paper roof flat, and the roof slips down onto the patch. Cora catches her breath. ‘It was a roof a moment ago!’ The bottle stands where Tim put it, but the passengers no longer have a roof. Tim takes his hand away and looks at her."
     "Tim set the bottle on the bridge and flattened the roof."
     :after #("choose-bridge")
     :reveal #(#(bottle.id bridge) #(roof patch))
     :pattern "guide the bottle over with ?thing")

    (Beat "bridge-roof" "read-roof" cora.id
     "Cora crouches beside the flattened paper. She runs a finger along one of its folds without picking it up. ‘I thought the bottle would fit under it,’ she says. ‘I didn't think the base would sit on top.’ She gives Tim a quick smile. ‘The passenger can still get across. Just not under that roof today.’"
     "Cora saw why the roof flattened."
     :after #("bridge-crossing")
     :pattern "read the fallen roof with ?thing")

    (Beat "bridge-end" "finish-bridge" tim.id
     "Tim leans close to the bottle without touching it. ‘Still standing,’ he says, and makes a deep ferry sound. Cora gives the ticket a little wave from the dock. The bottle is on the bridge, and the flattened roof is on the patch beside it. ‘Next time,’ she says, ‘I'll make a roof with room underneath.’"
     "The bottle remains standing on the bridge."
     :after #("bridge-roof")
     :pattern "finish the bridge voyage with ?thing")

    (Beat "choose-bank" "choose-bank" tim.id
     "You point around the end of the gap to the bank. ‘A long journey,’ Tim says, making his voice deep for a moment. Cora holds her hands apart to show him the way. The bottle stays in his hand while he looks at the route. The paper roof is still resting on the bridge, just as it was before your choice."
     "You chose the bank; the bottle is still in Tim's hand."
     :after #("compare") :group "ferry-route"
     :pattern "choose the bank with ?thing")

    (Beat "bank-crossing" "guide-bank" tim.id
     "Tim carries his bottle around the end of the paper gap and sets it upright on the bank. Cora follows its journey with one finger in the air. ‘Past the long shore, past the deep water,’ she says. The bridge and its little roof remain in place. Tim lets go of the bottle only when it is standing."
     "Tim set the bottle on the bank."
     :after #("choose-bank")
     :reveal #(#(bottle.id bank))
     :pattern "guide the bottle around with ?thing")

    (Beat "bank-ticket" "slide-ticket" cora.id
     "Cora asks you to send the passenger after the bottle. You slide the ticket from the dock to the bank, around the end of the gap. Cora bends close. ‘A late arrival,’ she says in a deep voice. Then she laughs in her own voice. The ticket rests beside the bottle, and the roof stays on the bridge."
     "You moved the ticket to the bank."
     :after #("bank-crossing")
     :reveal #(#(ticket bank))
     :pattern "slide the ticket with ?thing")

    (Beat "bank-end" "finish-bank" tim.id
     "Tim looks from the bottle to the ticket. ‘The passenger made it after the cargo,’ he says. Cora makes a soft bell sound and points back to the bridge. The roof is still there, ready for another pretend journey. The bottle stands on the bank beside the ticket; Tim leaves it there while they decide who should ride next."
     "The bottle and ticket remain on the bank."
     :after #("bank-ticket")
     :pattern "finish the bank voyage with ?thing")

    (Beat "roof-wish" "ask-roof" cora.id
     "‘A ferry needs somewhere to sit when it rains,’ Cora says. She puts her hands together above her head, leaving a little space underneath. ‘I wanted the passenger to hear the rain on the roof and stay dry.’ She grins at Tim. ‘And I wanted a bell, but I can make that sound myself.’ She gives one small, clear ring."
     "Cora explained why she made a roof."
     :after #("trace-gap")
     :pattern "ask ?thing about the roof")

    (Beat "tim-weight" "ask-base" tim.id
     "Tim describes the bottle he brought to the game. ‘The bottom is steel. It feels cool in my hand, even though the bottle is light.’ He opens his fingers to show the shape he means, then makes a small circle with them. ‘It's my drinking bottle, not a toy boat. I thought it could be the biggest thing on the ferry.’"
     "Tim described his bottle and why he chose it."
     :after #("cargo")
     :pattern "ask ?thing about the base")

    (Beat "billy-tip" "try-support" billy.id
     "Billy holds a finger across his open hand again. This time he presses the middle gently with his other finger. ‘See how it bends? A thing can be flat and still give way.’ He lets the finger rise. ‘I can't tell you what Cora's paper will do from here. You can go back and look at how she has set it.’"
     "Billy showed how a support can bend."
     :after #("consult-billy")
     :pattern "try the support with ?thing")

    (Beat "mark-shore" "mark-shore" cora.id
     "Cora offers you a small paper marker. You set it on the dock, where it stands for a sign at the ferry stop. She reads the blank face aloud: ‘Boats leave when the passengers are ready.’ Tim laughs. ‘That's a good time for them to leave.’ The marker stays at the dock rather than traveling with the bottle."
     "You set the marker on the dock."
     :after #("trace-gap")
     :reveal #(#(marker quay))
     :pattern "mark the shore with ?thing")

    (Beat "cora-voice" "hear-passenger" cora.id
     "Cora gives a little cough and speaks in a voice much lower than her own. ‘One ticket, please. I have a very important bottle to meet.’ She changes back at once. ‘That's the passenger. The passenger doesn't have a name yet.’ Tim suggests a name so softly that you miss it. Cora catches it and laughs, but she doesn't tell you."
     "Cora gave the passenger a voice."
     :after #("catch-ticket")
     :pattern "hear the passenger from ?thing")

    (Beat "tim-memory" "ask-slip" tim.id
     "‘I saw Cora's sleeve touch the dock,’ Tim says. ‘The ticket moved before either of us reached it.’ He holds his hand out flat to show the direction it went. ‘I thought it might go farther, but you were there.’ He looks at Cora. ‘Your passenger was quicker than my ferry.’ She gives him a little bow."
     "Tim described the earlier slip."
     :after #("catch-ticket")
     :pattern "ask ?thing about the slip")

    (Beat "billy-wish" "ask-clearance" billy.id
     "Billy points to the open way along the pavement. ‘There's room for a game and room for people to pass if we keep an eye on both,’ he says. ‘I like hearing Cora make the boat sounds from here.’ He makes a low sound of his own, then stops and smiles. ‘Don't tell her I was practising.’"
     "Billy explained what he wants for the pavement."
     :after #("consult-billy")
     :pattern "ask ?thing about the pavement")
   )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {tim.id street.id cora.id street.id billy.id road.id}
  :props {bottle.id tim.id
          ticket quay roof bridge marker patch
          patch street.id quay street.id bridge street.id bank street.id}
  :local {ticket (Entity "feature" "the ferry ticket" #("ticket")
                   "A small paper ticket for Cora's pretend passenger.")
          roof (Entity "feature" "the paper roof" #("roof")
                 "A little folded paper roof for the ferry.")
          marker (Entity "feature" "the paper marker" #("marker")
                   "A small paper marker with a blank face.")
          patch (Entity "feature" "the pavement patch" #("patch")
                  "A patch of pavement beside the ferry.")
          quay (Entity "feature" "the paper quay" #("quay")
                 "A paper dock at one side of Cora's pretend water.")
          bridge (Entity "feature" "the paper bridge" #("bridge")
                   "A paper bridge across the pretend gap.")
          bank (Entity "feature" "the far bank" #("bank")
                 "The far side of the pretend water.")}
  :fixtures [bottle.id ticket roof marker patch quay bridge bank]
  :open-holders {patch "on" quay "on" bridge "on" bank "on"}
  :aliases {tim.id #("tim") cora.id #("cora") billy.id #("billy")
            bottle.id #("bottle" "tims bottle")}
  :details {tim.id "Tim Dean has a quiet voice and a quick smile."
            cora.id "Cora Yu has a soft voice and is open."
            billy.id "Billy Dean speaks in a low voice."
            street.id "Stone Arch is a paved public street with a bend and a low curb."
            road.id "Dove Street meets Stone Arch at the corner."
            bottle.id "Tim's small cream bottle has a plain face and a steel base."}
  :answers {"where is tims bottle" bottle-place
            "where is the ticket" ticket-place
            "where is the roof" roof-state
            "where is the marker" marker-state
            "which route was chosen" route-state
            "what happened to the ticket" slip-state
            "what is in the bottle" (fn [w] "Tim brought his bottle out empty for the game.")}
  :village v))

(setv common
  #("hear the ferry from tim"
    "catch the ticket with cora"
    "trace the gap with cora"
    "go to dove street"
    "consult billy about the bridge"
    "go to stone arch"
    "ask tim about the cargo"
    "compare the routes with cora"))

(setv bridge-route
  #("choose the bridge with tim"
    "guide the bottle over with tim"
    "read the fallen roof with cora"
    "finish the bridge voyage with tim"))

(setv bank-route
  #("choose the bank with tim"
    "guide the bottle around with tim"
    "slide the ticket with cora"
    "finish the bank voyage with tim"))

(setv walkthroughs
  {"bridge-end" (+ common bridge-route)
   "bank-end" (+ common bank-route)})

(setv optional-common
  #("hear the ferry from tim"
    "catch the ticket with cora"
    "hear the passenger from cora"
    "ask tim about the slip"
    "trace the gap with cora"
    "ask cora about the roof"
    "mark the shore with cora"
    "go to dove street"
    "consult billy about the bridge"
    "try the support with billy"
    "ask billy about the pavement"
    "go to stone arch"
    "ask tim about the cargo"
    "ask tim about the base"
    "compare the routes with cora"))

(setv optional-walkthroughs
  {"bridge-end" (+ optional-common bridge-route)
   "bank-end" (+ optional-common bank-route)})

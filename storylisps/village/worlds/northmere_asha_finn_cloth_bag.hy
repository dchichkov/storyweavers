"A missed tap on Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "asha-finn-cloth-bag")
      asha (v.fact "asha-finn")
      orla (v.fact "orla-finn")
      home (v.fact "northmere-25-dock-leaf")
      road (v.fact "dock-leaf")
      box "missed-tap-box"
      paper "missed-tap-paper"
      card "missed-tap-card"
      tin "missed-tap-tin")

(assert (and (= (bag.one "owner") asha.id)
             (bag.allowed? "shift" asha.id)))
(assert (and (= (bag.attribute "base") "cloth")
             (= (bag.attribute "sound") "none")))
(assert (and (= (get asha.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("asha-finn-cloth-bag" "asha-finn" "orla-finn"
                     "northmere-25-dock-leaf" "dock-leaf"))

(defn bag-place [w]
  (at-item w bag.id))

(defn bag-top [w]
  (cond
    (= (.get w.positions paper) bag.id)
      "A folded piece of paper is on the bag. Its marked side is open to view."
    (= (.get w.positions card) bag.id)
      "A blue card is on the bag, held under a handle."
    (= (.get w.positions tin) bag.id)
      "A little tin is on the bag, held under a handle."
    True "There is nothing on the outside of the bag."))

(defn paper-place [w]
  (cond
    (= (.get w.positions paper) bag.id)
      "The paper is open on the bag."
    (in "fold-paper" w.story)
      "Asha folded the paper and slipped it out of sight inside her bag."
    True
      "Asha has not brought the paper out of her bag."))

(defn paper-marks [w]
  (cond
    (in "read-paper" w.story)
      "You saw two blue dots beside the first line of Asha's list."
    (= (.get w.positions paper) bag.id)
      "The marked side is open. You can read it now."
    (in "fold-paper" w.story)
      "The marked side is out of sight. If you didn't read it, you can't see its marks now."
    True
      "Asha hasn't opened the paper yet."))

(defn missed-sound [w]
  (if (in "listen" w.story)
    "Orla waited for the little tin tap they had used before. She didn't hear it this time."
    "Orla is listening, but she hasn't said what sound she expects."))

(defn cue-state [w]
  (cond
    (= (.get w.positions card) bag.id)
      "The blue card is on the bag. Asha can raise the bag to show it."
    (= (.get w.positions tin) bag.id)
      "The little tin is on the bag. Orla can tap it."
    (in "choose-sight" w.story)
      "Asha chose a card to show. It isn't on the bag yet."
    (in "choose-sound" w.story)
      "Orla and Asha chose a tin to tap. It isn't on the bag yet."
    (in "weigh-cues" w.story)
      "Asha and Orla have considered a card and a tin, but haven't chosen one."
    True
      "They haven't chosen a new cue."))

(defn card-place [w]
  (at-item w card))

(defn tin-place [w]
  (at-item w tin))

(setv story-type
 (connected-story
  "The Tap That Did Not Come"
  road.id
  "Orla stops on the paving and turns twice. Asha is only a few steps away, but Orla has missed the sound she was waiting for. Asha lifts her small brown cloth bag and gives it a shake, hoping for a tap. There is no tap. A low box stands beside them in the soft light; the two have brought it out for their meeting before a trip to the shop."
  "Find out what went wrong, then help Asha and Orla make a cue they can use now."
  {"sight-end" #("blue-card"
                 "The blue card stays on Asha's bag while the two get ready to walk.")
   "sound-end" #("tin-tap"
                 "The little tin stays on Asha's bag while the two get ready to walk.")}
  #(
    (Beat "listen" "listen-tap" orla.id
      "Orla holds up a hand. ‘I was waiting for the little tap,’ she says. ‘Asha used a tin for it when we met before. I thought I'd hear it again.’ Asha looks down at her bag. ‘I thought the bag would make enough sound if I shook it.’ Orla smiles. ‘I didn't hear a thing. Let's try it while I'm listening.’"
      "Orla missed the familiar tin tap."
      :pattern "listen for the tap with ?thing")

    (Beat "shake" "shake-bag" asha.id
      "Asha shakes her brown cloth bag beside the box. The soft sides move, but there is no metal tap. Orla leans closer and hears only the cloth. ‘Oh,’ Asha says, and laughs at her own guess. She lays the bag on the box so both of you can see it. ‘I thought it would sound like the tin. It doesn't.’"
      "Asha tested the bag and put it on the box."
      :after #("listen")
      :reveal #(#(bag.id box))
      :pattern "shake the bag with ?thing")

    (Beat "open-paper" "open-paper" asha.id
      "Asha opens her bag and brings out a folded paper. ‘My shop list,’ she says. ‘I made a mark so I'd know where to start.’ She opens it on the bag for a moment. Two lines of writing and a small mark are visible in the soft light. Orla waits while Asha holds the paper flat against the cloth."
      "Asha opened her list on the bag."
      :after #("shake")
      :reveal #(#(paper bag.id))
      :pattern "open the list with ?thing")

    (Beat "read-paper" "read-paper" paper
      "You lean close while Asha keeps the paper flat. Two blue dots sit beside the first line, not beside the second. The mark is small, but clear at this distance. ‘That's where I want to start,’ Asha says. Orla bends to see it too. Asha's finger rests just below the dots, leaving the writing and the mark in view."
      "You saw the two blue dots on Asha's list."
      :after #("open-paper")
      :pattern "read the marks on ?thing")

    (Beat "fold-paper" "fold-paper" asha.id
      "Asha folds the list, marked side in, and slips it back inside her bag. ‘I don't want it to blow away while we try things,’ she says. The paper is no longer visible. Orla looks at the plain brown cloth. ‘A mark can be useful when it's where I can see it. I couldn't see that one from where I was standing.’"
      "Asha put the folded list out of sight."
      :after #("open-paper")
      :reveal #(#(paper None))
      :pattern "fold the list with ?thing")

    (Beat "weigh-cues" "weigh-cues" asha.id
      "Asha points at her bag. ‘I could show a blue card on it. Or we could use Orla's tin and make the tap again.’ Orla considers the two. ‘A card needs me to be looking. A tap needs me to be listening.’ Asha asks you to help choose what to try at this meeting. Neither the card nor the tin has moved yet."
      "Asha and Orla considered a visible card and a tin tap."
      :after #("fold-paper")
      :pattern "compare the cues with ?thing")

    (Beat "choose-sight" "choose-sight" asha.id
      "‘Let's try the blue card,’ you say. Asha nods quickly. ‘I can lift the bag when I want Orla to see me.’ Orla turns toward her. ‘Then I'll look for the card, not wait for a tap.’ Asha has chosen the card, but it is still with her; she has not put it on the bag."
      "Asha chose the visible card."
      :after #("weigh-cues")
      :group "cue-choice"
      :pattern "choose the blue card with ?thing")

    (Beat "offer-card" "offer-card" asha.id
      "Asha brings out a small blue card and lays it on the box beside her bag. Against the brown cloth, the blue looks bright even in the soft light. ‘I can see that,’ Orla says, though she is still close by. Asha points to a bag handle. ‘Could you slide one edge under there? I want the card facing out.’"
      "Asha put the card beside the bag."
      :after #("choose-sight")
      :reveal #(#(card box))
      :pattern "set out the card with ?thing")

    (Beat "fit-card" "fit-card" asha.id
      "You slide one edge of the card under the bag handle, leaving the blue face showing. Asha steadies her bag while you work; the card stays on the cloth when she lets go. ‘That's the side I meant,’ she says. Orla takes a few steps back along the paving and turns toward you, ready to look."
      "You fitted the card on Asha's bag."
      :after #("offer-card")
      :reveal #(#(card bag.id))
      :pattern "fit the card with ?thing")

    (Beat "test-sight" "test-sight" orla.id
      "Asha raises the bag a little. Orla looks across the short space between them and lifts her own hand. ‘I saw the blue before I saw your hand,’ she says. Asha lowers the bag onto the box again, with the card still under its handle. ‘Good. I won't expect you to hear it,’ she says. Orla laughs. ‘Good, because I didn't.’"
      "Orla saw Asha raise the blue card."
      :after #("fit-card")
      :pattern "test the blue cue with ?thing")

    (Beat "sight-end" "finish-sight" asha.id
      "Asha leaves the card on her bag while she and Orla get ready to walk. She turns the blue face toward Orla once more, just because she enjoys seeing her hand go up. ‘That one makes no noise at all,’ Asha says. ‘It doesn't have to,’ Orla replies. The list remains folded inside the bag."
      "The card remains visible on the bag."
      :after #("test-sight")
      :pattern "finish the card plan with ?thing")

    (Beat "choose-sound" "choose-sound" orla.id
      "‘Let's try the tin,’ you say. Orla touches her pocket. ‘I have it here. One little tap, like before?’ Asha agrees, but asks to see where the tin will sit before they test it. Orla has not brought it out yet. Asha keeps her hand on the bag handle, ready to help when Orla sets the tin down."
      "Asha and Orla chose the tin tap."
      :after #("weigh-cues")
      :group "cue-choice"
      :pattern "choose the tin tap with ?thing")

    (Beat "offer-tin" "offer-tin" orla.id
      "Orla brings a little tin from her pocket and places it on the box beside Asha's bag. It gives a small, sharp sound against the wood. Asha grins. ‘That's the sound I was trying to make with the bag.’ Orla points to the handle. ‘Could you slide the tin under it? Then it can stay with the bag while we try.’"
      "Orla put the tin beside the bag."
      :after #("choose-sound")
      :reveal #(#(tin box))
      :pattern "set out the tin with ?thing")

    (Beat "fit-tin" "fit-tin" asha.id
      "You slide the little tin under the bag handle. Asha steadies the bag, then lets go. The handle holds the tin against the cloth, with its top clear for a finger. Orla steps back along the paving and turns her head away. ‘I'll listen rather than look,’ she says. Asha waits for her to settle before touching the tin."
      "You fitted the tin on Asha's bag."
      :after #("offer-tin")
      :reveal #(#(tin bag.id))
      :pattern "fit the tin with ?thing")

    (Beat "test-sound" "test-sound" orla.id
      "Asha taps the tin once. A bright little click crosses the space, and Orla raises her hand without turning around. ‘That one I heard,’ she says. Asha taps the soft bag beside it; the cloth makes no sound like that. The tin remains under the handle. Orla turns back with a smile. ‘I was listening for the right thing that time.’"
      "Orla heard Asha tap the tin."
      :after #("fit-tin")
      :pattern "test the tin cue with ?thing")

    (Beat "sound-end" "finish-sound" asha.id
      "Asha leaves the tin under the handle while she and Orla get ready to walk. She touches its top once more and gets a small click. ‘Much better than my shaking,’ she says. Orla answers with a tap of her own finger on the box. The list remains folded inside the bag, and the tin stays on the outside."
      "The tin remains on the bag."
      :after #("test-sound")
      :pattern "finish the tin plan with ?thing")

    (Beat "about-bag" "about-bag" asha.id
      "Asha rubs the soft brown cloth between her fingers. ‘It's my shop bag. I like that it doesn't weigh much before I put things in.’ She points to its plain sides. ‘I can find the handles easily, but there isn't a big mark on it.’ She gives you a quick smile. ‘I can show you how I use it.’"
      "Asha described her light, plain cloth bag."
      :pattern "ask ?thing about her bag")

    (Beat "about-tap" "about-tap" orla.id
      "‘The tin made a little tap when we used it before,’ Orla says. She taps one finger against the box, making a less sharp sound. ‘I was listening for something sharper than that. I shouldn't have assumed Asha would have the tin ready today.’ She looks toward Asha. ‘Next time I can ask what we're using instead of just waiting.’"
      "Orla described the earlier tin tap."
      :after #("listen")
      :pattern "ask ?thing about the old tap")

    (Beat "about-list" "about-list" asha.id
      "‘The list is for the shop,’ Asha says. ‘I wrote it myself, and I want to keep it with my bag.’ She presses a finger against the folded edge through the cloth. ‘I can open it again when I need it. I don't need the whole street to read it for me.’ Orla nods and leaves the list to her."
      "Asha explained why she keeps her list."
      :after #("fold-paper")
      :pattern "ask ?thing about the list")

    (Beat "about-looking" "about-looking" orla.id
      "Orla looks from Asha to the open stretch of paving. ‘If I use my eyes for a cue, I have to turn this way at the right time,’ she says. ‘A bright card might help me find it. It won't make me look by itself.’ Asha says, ‘I can wait until you're facing me before I show it.’"
      "Orla explained what a visible cue needs."
      :after #("weigh-cues")
      :pattern "ask ?thing about looking")

    (Beat "about-sound" "about-sound" asha.id
      "‘A tap can reach Orla when she isn't looking at me,’ Asha says. She gives the edge of the box a light touch. ‘But this one is quiet, and the cloth bag is quieter. We'd need to try the actual sound, not just say it'll work.’ Orla agrees. ‘And I need to be listening for it.’"
      "Asha explained why she wants to test a sound."
      :after #("weigh-cues")
      :pattern "ask ?thing about a sound")
    )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {asha.id road.id orla.id road.id}
  :props {bag.id asha.id box road.id paper None card asha.id tin orla.id}
  :local {box (Entity "feature" "the low box" #("box")
                "A low wooden box on the paving, with room for Asha's bag.")
          paper (Entity "feature" "the folded paper" #("paper" "list")
                  "Asha's shop list has two blue dots beside its first line.")
          card (Entity "feature" "the blue card" #("card")
                 "A small card with a bright blue face.")
          tin (Entity "feature" "the little tin" #("tin")
                "A small metal tin with a top that makes a sharp tap.")}
  :fixtures [bag.id box paper card tin]
  :open-holders {box "on" bag.id "on"}
  :aliases {asha.id #("asha") orla.id #("orla") bag.id #("bag" "cloth bag")}
  :answers {"where is the bag" bag-place
            "what is on the bag" bag-top
            "where is the paper" paper-place
            "what did the paper show" paper-marks
            "what sound did orla miss" missed-sound
            "what cue did they choose" cue-state
            "where is the card" card-place
            "where is the tin" tin-place}
  :village v))

(setv beginning
  #("listen for the tap with orla"
    "what is on the bag"
    "shake the bag with asha"
    "what is on the bag"
    "open the list with asha"
    "what is on the bag"))

(setv common
  (+ beginning
     #("what is on the bag"
       "fold the list with asha"
       "what is on the bag"
       "compare the cues with asha")))

(setv sight-route
  #("choose the blue card with asha"
    "what is on the bag"
    "set out the card with asha"
    "what is on the bag"
    "fit the card with asha"
    "what is on the bag"
    "test the blue cue with orla"
    "finish the card plan with asha"))

(setv sound-route
  #("choose the tin tap with orla"
    "what is on the bag"
    "set out the tin with orla"
    "what is on the bag"
    "fit the tin with asha"
    "what is on the bag"
    "test the tin cue with orla"
    "finish the tin plan with asha"))

(setv walkthroughs
  {"sight-end" (+ common sight-route)
   "sound-end" (+ common sound-route)})

(setv optional-walkthroughs
  {"sight-end"
   (+ beginning
      #("read the marks on paper"
        "what did the paper show"
        "ask asha about her bag"
        "ask orla about the old tap"
        "what is on the bag"
        "fold the list with asha"
        "what is on the bag"
        "ask asha about the list"
        "compare the cues with asha"
        "ask orla about looking"
        "ask asha about a sound")
      sight-route)
   "sound-end"
   (+ beginning
      #("read the marks on paper"
        "what did the paper show"
        "ask asha about her bag"
        "ask orla about the old tap"
        "what is on the bag"
        "fold the list with asha"
        "what is on the bag"
        "ask asha about the list"
        "compare the cues with asha"
        "ask orla about looking"
        "ask asha about a sound")
      sound-route)})

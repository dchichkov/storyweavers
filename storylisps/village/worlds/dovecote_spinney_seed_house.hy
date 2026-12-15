"Two folds outside the Seed House."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      house (v.fact "spinney-seed-house")
      street (v.fact "church-spinney")
      tari (v.fact "tari-okoro")
      emmett (v.fact "emmett-reed")
      kiln (v.fact "pear-tree-kiln")
      dove (v.fact "dove-street")
      curb "seed-claim-curb"
      tray "seed-claim-tray"
      board "seed-claim-board"
      packet "seed-claim-packet"
      card "seed-claim-card"
      clip "seed-claim-clip"
      strip "seed-claim-strip")

(assert (= (house.attribute "access") "staff"))
(assert (house.allowed? "manage" tari.id))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get emmett.fields "pronouns") "he")))
(assert (in dove.id (street.targets "joins")))
(assert (in tari.id (kiln.targets "workers")))

(setv entry-room street.id
      anchor-facts #("spinney-seed-house" "church-spinney" "tari-okoro"
                     "emmett-reed" "pear-tree-kiln" "dove-street"))

(defn packet-place [w]
  (at-item w packet))

(defn owner-answer [w]
  (cond
    (in "fold-test" w.story)
    "Both remembered a fold that is on the packet. Neither fold settles whose packet it is."
    (in "string-test" w.story)
    "The string is blue, as both Tari and Emmett said. That does not settle ownership."
    (in "emmett-claim" w.story)
    "Emmett thinks the packet could be his; Tari thinks it could be for the Seed House. Neither has proved it."
    (in "first-idea" w.story)
    "You suggested giving it to Tari. Emmett asked you to wait because it could be his."
    True
    "No one has settled who owns the packet."))

(defn string-answer [w]
  (cond
    (in "string-test" w.story)
    "The string is blue. Tari and Emmett both remembered blue string, so it does not choose between them."
    (in "tari-claim" w.story)
    "Both Tari and Emmett remember blue string. You have not yet checked the string on the packet."
    (in "emmett-claim" w.story)
    "Emmett remembers blue string. You have not yet heard Tari's account or checked the packet."
    True
    "The string has not yet been checked against both accounts."))

(defn fold-answer [w]
  (cond
    (in "fold-test" w.story)
    "The packet has a fold toward the front and another toward the back. Each person remembered one of them."
    (in "tari-claim" w.story)
    "Tari remembers a fold toward the back; Emmett remembers one toward the front. You have not checked the folds yet."
    True
    "You have not compared both accounts of the folds with the packet."))

(defn board-answer [w]
  (cond
    (in "hold-card" w.story)
    "A card on the board says Emmett is holding the packet while its owner is unknown."
    (in "display-card" w.story)
    "The packet and a card are on the board. The card asks the owner to speak to Tari and Emmett."
    (in "display-move" w.story)
    "The packet is on the board, but the card has not been written yet."
    (in "hold-move" w.story)
    "Emmett has the packet. There is not yet a card on the board."
    True
    "The board is clear."))

(defn emmett-answer [w]
  (if (in "emmett-claim" w.story)
    "Emmett saw a packet near the Seed House earlier. He remembers blue string and a fold toward the front; he did not see it fall."
    "Emmett has not yet told you what he saw earlier."))

(setv story-type
 (connected-story
  "Two Folds Outside the Seed House"
  street.id
  "A paper packet skips across the paving and catches against the curb outside Spinney Seed House. Blue string taps on the stone. Tari reaches for it, but Emmett calls, ‘Wait! I may have lost that.’ A shallow tray and a small board stand nearby. Another breath of air lifts one edge of the packet."
  "Keep the packet from blowing away, test the two accounts, and decide what to do while its owner is still unknown."
  {"display-end" #("packet-on-board" "The packet stays on the board with a card beside it.")
   "hold-end" #("packet-with-emmett" "Emmett keeps the packet while a card on the board says where it is.")}
  #(
    (Beat "steady" "steady-packet" packet
     "You slide the packet from the curb onto the shallow tray and hold it flat. The paper makes a crackle under your hand. Tari turns the tray so its raised edge faces the air; you let go, and the packet stays where it is. Emmett bends to see it. ‘That's the sort of packet I mean,’ he says, without touching it."
     "The packet moved from the curb to the tray."
     :reveal #(#(packet tray))
     :pattern "steady ?thing against the wind")

    (Beat "first-idea" "suggest-tari" tari.id
     "You suggest giving the packet to Tari for the Seed House. She opens her hand, then stops. ‘It could be for here,’ she says softly. Emmett shakes his head. ‘And it could be mine. I had a packet this morning.’ Tari draws her hand back. The packet remains on the tray while Emmett tries to remember it."
     "The first idea was questioned; the packet did not move."
     :after #("steady")
     :pattern "suggest giving the packet to ?thing")

    (Beat "emmett-claim" "hear-emmett" emmett.id
     "‘I saw a packet near here earlier,’ Emmett says. ‘Blue string, and a fold toward the front. Mine had those.’ He presses a finger into his palm as if making the fold again. ‘I didn't see it fall, though. I was looking the other way when the air picked up.’ He would like it back if it is his."
     "Emmett described what he saw and remembered."
     :after #("first-idea")
     :pattern "hear what ?thing remembers")

    (Beat "tari-claim" "hear-tari" tari.id
     "Tari leans close to the tray without lifting the paper. ‘I remember blue string on a packet for the Seed House, too. And a fold toward the back.’ She wants to get the seed where it belongs, but she cannot say she saw this packet come out of the house. Emmett looks at her, then at the string."
     "Tari described a possible Seed House packet."
     :after #("emmett-claim")
     :pattern "hear what ?thing remembers for the house")

    (Beat "string-test" "test-string" packet
     "You lift one end of the string against the pale paper. It is blue, dark where it crosses itself and lighter at the loose end. ‘There,’ says Emmett, then stops. Tari has remembered blue string as well. She smiles a little. ‘I thought that would settle it.’ You lay the string back without undoing it."
     "Both accounts fit the blue string."
     :after #("tari-claim")
     :pattern "test the string on ?thing")

    (Beat "fold-test" "test-folds" packet
     "You turn the packet carefully on the tray. One fold goes toward the front; another goes toward the back. Emmett touches the air above the first, and Tari points out the second. ‘I only remembered one,’ he says. ‘So did I,’ she answers. The two folds fit both accounts. You turn the packet face up again."
     "The two folds fit both accounts."
     :after #("string-test")
     :pattern "compare the folds on ?thing")

    (Beat "plan" "weigh-options" tari.id
     "Tari looks from the tray to the small board. ‘We could leave it there with a card, so the owner can see it.’ Emmett rubs his thumb over his palm. ‘Or I could hold it, with a card saying where it is. The wind won't get it from my pocket.’ Neither wants the packet opened to settle a guess."
     "Tari and Emmett offered two ways to keep the packet."
     :after #("fold-test")
     :pattern "weigh the options with ?thing")

    (Beat "choose-display" "choose-display" tari.id
     "You choose the board. Tari nods and points to a clear place where the packet can lie flat. ‘We'll need a card beside it,’ she says. Emmett would rather hold the packet, but he agrees that an owner could see it on the board. Nobody moves it yet; it is still on the tray."
     "The board was chosen; the packet is still on the tray."
     :after #("plan") :group "packet-choice"
     :pattern "choose the board with ?thing")

    (Beat "display-move" "mount-packet" packet
     "You lift the packet from the tray and lay it on the board. Tari holds the board steady while you set the packet below its raised edge. The blue string and both folds remain in view. Emmett gives the edge a gentle tap. This time the packet stays flat, and the tray beside the curb is empty."
     "The packet moved from the tray to the board."
     :after #("choose-display")
     :reveal #(#(packet board))
     :pattern "mount ?thing on the board")

    (Beat "display-card" "write-display" tari.id
     "Tari writes on a small card: ‘Is this your packet? Please speak to Tari or Emmett.’ You place the card beside the packet on the board. ‘No name on the packet,’ she says, ‘and no name on the card as owner.’ Emmett reads it once, then moves aside so the packet can be seen."
     "A card asking the owner to speak was placed beside the packet."
     :after #("display-move")
     :reveal #(#(card board))
     :pattern "write the board card with ?thing")

    (Beat "display-end" "finish-display" emmett.id
     "Emmett looks along the board at the packet and card. ‘Someone can see the string from here,’ he says. Tari keeps a hand near the edge until he has finished looking, then lets go. The packet remains in view beside the card. Emmett gives you a quick smile. ‘I'll listen if someone comes asking.’"
     "The packet remains visible on the board."
     :after #("display-card")
     :pattern "leave the packet in view with ?thing")

    (Beat "choose-hold" "choose-hold" emmett.id
     "You choose Emmett's offer to hold the packet. Tari looks at the board for a moment. ‘Then let's say where it is, so someone doesn't see an empty board and walk past.’ Emmett agrees. He keeps his hands at his sides for now. The packet is still on the tray; choosing has not moved it."
     "Emmett was chosen to hold the packet; it remains on the tray."
     :after #("plan") :group "packet-choice"
     :pattern "choose the pocket with ?thing")

    (Beat "hold-move" "entrust-packet" emmett.id
     "You lift the packet from the tray and give it to Emmett. He cups it in both hands, then slips it into his pocket with the string still tied. ‘I won't open it,’ he says. The tray is empty, and the packet is out of sight. Tari reaches for a card, not for Emmett's pocket."
     "The packet moved from the tray to Emmett."
     :after #("choose-hold")
     :reveal #(#(packet emmett.id))
     :pattern "entrust ?thing with the packet")

    (Beat "hold-card" "write-hold" tari.id
     "Tari writes on a small card: ‘Emmett has a found packet. Please speak to him or Tari.’ You place it on the board. Emmett reads the words and nods. ‘That says I have it, not that it's mine.’ Tari sets the card square with the edge, where it can be read from the paving."
     "A card on the board says Emmett has the packet."
     :after #("hold-move")
     :reveal #(#(card board))
     :pattern "write the pocket card with ?thing")

    (Beat "hold-end" "finish-hold" emmett.id
     "Emmett pats his pocket once. ‘Still here,’ he says. He stands beside the board long enough to read Tari's card again, then moves clear of it. The card remains visible; the packet remains with him. Tari says she will listen for anyone asking. Emmett gives her a warm smile and keeps his hand away from the string."
     "Emmett holds the packet and the card remains on the board."
     :after #("hold-card")
     :pattern "leave the packet in the pocket with ?thing")

    (Beat "curb-detail" "study-curb" curb
     "At the curb you find the small place where the packet caught. A few dry leaves lie against the stone, and the paving slopes away from it. Emmett looks down too. ‘I saw a packet near here earlier, but I didn't watch it all the time.’ The curb offers no name and no clear account of where the packet began."
     "The curb did not establish where the packet came from."
     :after #("emmett-claim")
     :pattern "study the catching place at ?thing")

    (Beat "house-detail" "ask-house" tari.id
     "Tari glances at the brick wall and the low tin roof. ‘I look after the Seed House,’ she says. ‘A packet for here isn't always easy to tell from one someone carries for a garden.’ She brushes a bit of dust from her sleeve. ‘I'd rather ask than put another person's seed among the things here.’"
     "Tari explained why a nearby packet need not belong to the Seed House."
     :pattern "ask ?thing about the seed house")

    (Beat "witness-detail" "ask-witness" emmett.id
     "Emmett closes his eyes for a moment. ‘I saw a packet near the house earlier. I remember blue string and a fold, but I didn't see it fall.’ He opens his eyes and lifts his shoulders a little. ‘I can tell you what I noticed. I can't tell you whose hand last held that packet.’"
     "Emmett separated what he saw from what he did not see."
     :after #("emmett-claim")
     :pattern "ask ?thing about his view")

    (Beat "string-detail" "ask-string" tari.id
     "‘Blue is a good thing to notice,’ Tari says, ‘but it isn't a name.’ She points to her own sleeve, then to Emmett's. ‘Two people can remember the same colour for different packets.’ She does not try to pull the string loose. Emmett says he had been pleased to remember the colour at all."
     "Tari explained why the colour alone cannot settle the claim."
     :after #("string-test")
     :pattern "ask ?thing about the blue string")

    (Beat "display-clip" "fit-clip" tari.id
     "Tari finds a small clip in her pocket and offers it to you. You fit it to the raised edge of the board, beside the packet, without catching the paper in its jaws. ‘There's a place for a card if the air picks up,’ she says. The clip stays on the board, separate from the packet."
     "A clip was fitted to the board beside the packet."
     :after #("display-move")
     :reveal #(#(clip board))
     :pattern "fit the board clip with ?thing")

    (Beat "hold-strip" "lay-strip" emmett.id
     "Emmett takes a narrow strip of paper from his pocket and offers it to you. You lay it along the edge of the board. ‘That will catch my eye when I pass,’ he says. Tari presses it flat with one finger. The strip is not the packet, and it does not say who owns the packet."
     "A separate strip was placed on the board."
     :after #("hold-move")
     :reveal #(#(strip board))
     :pattern "lay the paper strip with ?thing")
   )
  :rooms [street.id dove.id house.id kiln.id]
  :closed [house.id kiln.id]
  :cast {tari.id street.id emmett.id street.id}
  :props {curb street.id tray street.id board street.id packet curb
          card None clip None strip None}
  :local
  {curb (Entity "feature" "the catching place" #("catching place" "curb")
                "A low curb beside the paving.")
   tray (Entity "feature" "the shallow tray" #("tray")
                "A shallow tray with a raised edge.")
   board (Entity "feature" "the small board" #("board")
                 "A small board with a raised edge, standing beside the path.")
   packet (Entity "feature" "the paper packet" #("packet")
                  "A folded paper packet tied with blue string.")
   card (Entity "feature" "the small card" #("card")
                "A small card with writing on it.")
   clip (Entity "feature" "the board clip" #("clip")
                "A small clip fitted to the board.")
   strip (Entity "feature" "the paper strip" #("strip")
                 "A narrow strip of paper, separate from the packet.")}
  :fixtures [curb tray board packet card clip strip]
  :open-holders {curb "on" tray "on" board "on"}
  :aliases {tari.id #("tari") emmett.id #("emmett")}
  :answers {"where is the packet" packet-place
            "who owns the packet" owner-answer
            "what did the string show" string-answer
            "what did the folds show" fold-answer
            "what is on the board" board-answer
            "what did emmett see" emmett-answer}
  :village v))

(setv common
  #("steady packet against the wind"
    "suggest giving the packet to tari"
    "hear what emmett remembers"
    "hear what tari remembers for the house"
    "test the string on packet"
    "compare the folds on packet"
    "weigh the options with tari"))

(setv display-path
  #("choose the board with tari"
    "mount packet on the board"
    "write the board card with tari"
    "leave the packet in view with emmett"))

(setv hold-path
  #("choose the pocket with emmett"
    "entrust emmett with the packet"
    "write the pocket card with tari"
    "leave the packet in the pocket with emmett"))

(setv walkthroughs
  {"display-end" (+ common display-path)
   "hold-end" (+ common hold-path)})

(setv optional-walkthroughs
  {"display-end"
   (+ common
      #("ask tari about the seed house"
        "study the catching place at curb"
        "ask emmett about his view"
        "ask tari about the blue string"
        "choose the board with tari"
        "mount packet on the board"
        "fit the board clip with tari"
        "write the board card with tari"
        "leave the packet in view with emmett"))
   "hold-end"
   (+ common
      #("ask tari about the seed house"
        "study the catching place at curb"
        "ask emmett about his view"
        "ask tari about the blue string"
        "choose the pocket with emmett"
        "entrust emmett with the packet"
        "lay the paper strip with emmett"
        "write the pocket card with tari"
        "leave the packet in the pocket with emmett"))})

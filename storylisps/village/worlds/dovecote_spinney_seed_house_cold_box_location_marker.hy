"A wooden marker finds a new use on Church Spinney."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "spinney-seed-house-cold-box-location-marker")
      house (v.fact "spinney-seed-house")
      cold (v.fact "spinney-seed-house-cold-box")
      street (v.fact "church-spinney")
      tari (v.fact "tari-okoro")
      emmett (v.fact "emmett-reed"))

(assert (and (= (marker.one "owner") house.id)
             (= (marker.one "kept-at") cold.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (get marker.fields "use") "mark")))
(assert (and (marker.allowed? "shift" tari.id)
             (marker.allowed? "lend" tari.id)))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get emmett.fields "pronouns") "he")
             (in emmett.id (tari.targets "neighbor"))))
(assert (and (= (get house.fields "access") "staff")
             (= (street.attribute "access") "open")
             (= (house.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("spinney-seed-house-cold-box-location-marker"
                     "spinney-seed-house" "spinney-seed-house-cold-box"
                     "church-spinney" "tari-okoro" "emmett-reed")
      board "seed-fold-board"
      tray "seed-fold-tray"
      ledge "seed-fold-ledge"
      paper "seed-fold-packet"
      scrap "seed-fold-scrap")

(defn marker-place [w]
  (at-item w marker.id))

(defn packet-place [w]
  (at-item w paper))

(defn scrap-place [w]
  (cond
    (in "rescue" w.story)
      "The little scrap blew away when the packet came off the tray."
    (in "try-tray" w.story)
      "The little scrap is on the paving, with its writing showing."
    True
      "No little scrap is in sight."))

(defn emmett-plan [w]
  (cond
    (in "ledge-paper" w.story)
      "Emmett's packet is on the brick ledge beside the marker."
    (in "tray-paper" w.story)
      "Emmett's packet is on the wiped tray beside the marker."
    (in "ledge-choice" w.story)
      "Emmett chose the brick ledge; the packet has not yet been set there."
    (in "tray-choice" w.story)
      "Emmett chose the tray; the packet has not yet been set there."
    (in "compare" w.story)
      "Emmett has two places in mind and has not chosen between them."
    True
      "Emmett has not yet chosen a place for the packet."))

(defn tray-state [w]
  (cond
    (in "dry-tray" w.story)
      "Tari wiped the tray after the first visit from the packet."
    (in "try-tray" w.story)
      "The first try left a damp line on the packet; the tray has not been wiped."
    True
      "The tray has not yet been tried."))

(defn clue-state [w]
  (cond
    (in "read-scrap" w.story)
      "You read the scrap while it lay on the paving: the brick side stays dry."
    (in "rescue" w.story)
      "The scrap showed writing for a moment, then blew away."
    (in "try-tray" w.story)
      "The scrap is showing its writing on the paving for the moment."
    True
      "There has been no scrap to read yet."))

(setv story-type
  (connected-story
    "Emmett's Two Dry Places"
    street.id
    "A folded paper slides across Church Spinney and catches against Emmett's boot. He puts a hand over it just as another gust lifts the corner. ‘Seeds,’ he says, with a quick smile that slowly disappears as he looks at a stack of plain folds on his board. Tari is beside him. He needs a place where he can find this packet again while he sorts the other papers."
    "Help Emmett make a dry, easy-to-find place for his seed packet."
    {"tray-end" #("packet-on-tray"
                  "The packet and the wooden marker stay together on the wiped tray.")
     "ledge-end" #("packet-on-ledge"
                   "The packet and the wooden marker stay together on the brick ledge.")}
    #((Beat "hear" "hear-emmett" emmett.id
        "Emmett holds the fold flat with two fingers. ‘I keep setting it down among these papers. Then I have to open each one to find it again.’ The dry seeds make a tiny sound when he tips the packet. Tari leans close to listen. ‘Give it a place of its own,’ she says softly. Emmett eyes a shallow tray beside the board."
        "Emmett needs to find his seed packet among similar folds."
        :pattern "hear ?thing out")

      (Beat "try-tray" "try-tray" emmett.id
        "‘This will do,’ Emmett says. He slides the packet onto the tray. A dark line moves slowly along one corner of the paper. He lifts his hand at once. ‘Oh. I thought that shine was just the light.’ A small scrap, caught under the lip of the tray, comes free in the breeze and lands writing side up on the paving."
        "Emmett tried the tray and found a damp patch."
        :after #("hear")
        :reveal #(#(paper tray) #(scrap street.id))
        :pattern "try the tray with ?thing")

      (Beat "read-scrap" "read-scrap" scrap
        "The writing is small but clear: ‘Brick side stays dry.’ The paper is old and soft at the fold. Emmett bends to see it too, but another breath of air lifts one edge. ‘I must have tucked that there,’ he says. Tari puts a finger near the scrap without covering the words, and you have time to read them."
        "The scrap said the brick side stays dry."
        :after #("try-tray")
        :pattern "read the writing on ?thing")

      (Beat "rescue" "rescue-packet" emmett.id
        "You lift the packet by its dry edge and set it back on the board. The corner is damp, but the fold is still closed and no seeds have come out. Emmett lets out a breath. As Tari reaches for the little scrap, the breeze rolls it across the paving and away. ‘Well,’ she says, ‘the tray needs a wipe before anything goes back.’"
        "The packet is back on the board; the scrap blew away."
        :after #("try-tray")
        :reveal #(#(paper board) #(scrap None))
        :pattern "lift the packet with ?thing")

      (Beat "fetch" "fetch-marker" tari.id
        "Tari looks toward the Seed House. ‘There's a plain wooden marker at the Cold Box. I can shift it, and I can lend it for a little while.’ Emmett asks if it could show him where to leave the packet. ‘Let's try,’ she says. She goes inside and returns with the small oval marker in her hand, its gray trim catching the soft light."
        "Tari brought the Seed House marker out for a short loan."
        :after #("rescue")
        :reveal #(#(marker.id tari.id))
        :pattern "ask ?thing to fetch the marker")

      (Beat "set-marker" "set-marker" tari.id
        "Tari lays the marker on the board beside the packet. Its brown face is plain, with no arrow or writing to mistake for a label. ‘It usually marks a location,’ she says. ‘Today it can mark the place you choose for this fold.’ Emmett puts his hands behind his back and studies the two objects without moving either one."
        "Tari placed the marker on the board."
        :after #("fetch")
        :reveal #(#(marker.id board))
        :pattern "ask ?thing to set the marker")

      (Beat "compare" "compare-places" emmett.id
        "Emmett points first to the tray and then to a broad brick ledge beside the board. ‘The tray is close to my hands. The ledge is a little farther away, but the paper won't be among the other folds.’ Tari runs a finger along the tray's lip. ‘I can wipe this. Or we can try the ledge.’ Neither place has been chosen yet."
        "Emmett compared the tray and the ledge."
        :after #("set-marker")
        :pattern "compare the places with ?thing")

      (Beat "tray-choice" "choose-tray" emmett.id
        "‘The tray, please,’ Emmett says. ‘I want to reach it without leaning across the other papers.’ He holds out his hand as if to lift the packet, then stops himself. Tari smiles. ‘Let me deal with the wet first.’ The marker and packet remain on the board while she finds a dry part of her cloth."
        "Emmett chose the tray without moving the packet."
        :after #("compare") :group "seed-place"
        :pattern "choose the tray with ?thing")

      (Beat "dry-tray" "dry-tray" tari.id
        "Tari wipes the tray from the middle to the rim. The cloth leaves a darker streak for an instant, then the surface looks dry. She turns the cloth and presses it down once more; this time no damp shows on it. ‘Better,’ she says. Emmett watches the test rather than reaching for the packet. The tray is ready for the marker."
        "Tari wiped and tested the tray."
        :after #("tray-choice")
        :pattern "dry the tray with ?thing")

      (Beat "tray-mark" "mark-tray" tari.id
        "At your suggestion, Tari picks up the oval marker and lays it near the back of the dry tray. Its round edge rests flat, leaving room in front for the packet. Emmett looks from the board to the tray. ‘That brown piece will catch my eye,’ he says. For now, the packet is still on the board."
        "Tari moved the marker to the tray."
        :after #("dry-tray")
        :reveal #(#(marker.id tray))
        :pattern "mark the tray with ?thing")

      (Beat "tray-paper" "settle-tray" emmett.id
        "You slide the packet onto the tray beside the marker, keeping its damp corner clear of the wooden piece. Emmett taps the empty space between them. ‘There. I can see both without opening anything.’ The other folded papers remain on the board. Tari tips her head to check the view from where Emmett has been standing."
        "The packet is on the tray beside the marker."
        :after #("tray-mark")
        :reveal #(#(paper tray))
        :pattern "settle the packet with ?thing")

      (Beat "tray-end" "finish-tray" emmett.id
        "Emmett turns back to his stack, then reaches toward the tray without looking through the folds. His hand stops beside the marker. ‘That's the place,’ he says, pleased. Tari asks him to leave the damp corner open to the air before he carries the packet away. She will return the marker to the Cold Box after he has finished sorting."
        "Emmett can find the packet on the tray."
        :after #("tray-paper")
        :pattern "finish the tray trial with ?thing")

      (Beat "ledge-choice" "choose-ledge" emmett.id
        "‘The brick ledge,’ Emmett says. ‘A little distance will help me keep it apart from the other folds.’ He points to the broad end nearest the wall. Tari nods, but she doesn't move the marker yet. ‘Let's see whether that end is dry enough,’ she says. The packet stays on the board while they look."
        "Emmett chose the ledge without moving the packet."
        :after #("compare") :group "seed-place"
        :pattern "choose the ledge with ?thing")

      (Beat "test-ledge" "test-ledge" tari.id
        "Tari presses the dry part of her cloth against the brick beside the wall. When she lifts it, the cloth is still dry. She checks the broad flat place with her palm, then brushes away a little grit. ‘This side will do for now,’ she says. Emmett gives the ledge a careful look from his place by the board."
        "Tari tested and cleared the brick ledge."
        :after #("ledge-choice")
        :pattern "test the brick side with ?thing")

      (Beat "ledge-mark" "mark-ledge" tari.id
        "You point to the clear end of the ledge. Tari carries the wooden marker there and sets it flat, gray trim toward the street. The brown oval stands out against the pale brick. ‘I can spot that from here,’ Emmett says. He starts to reach for his packet, but it is still safely on the board."
        "Tari moved the marker to the ledge."
        :after #("test-ledge")
        :reveal #(#(marker.id ledge))
        :pattern "mark the ledge with ?thing")

      (Beat "ledge-paper" "settle-ledge" emmett.id
        "You carry the packet the short distance to the ledge and set it beside the marker. Its damp corner points into the air, away from the wall. Emmett steps back to the board and looks up. ‘I don't have to search the stack now,’ he says. The plain folds on the board stay where they are."
        "The packet is on the ledge beside the marker."
        :after #("ledge-mark")
        :reveal #(#(paper ledge))
        :pattern "settle the fold with ?thing")

      (Beat "ledge-end" "finish-ledge" emmett.id
        "Emmett turns a paper over on the board, then looks straight to the ledge. The marker is easy to see beside his packet. ‘Much better,’ he says, and begins sorting without opening the seed fold again. Tari says she'll return the marker to the Cold Box when he has finished. For now the packet has its own place by the brick."
        "Emmett can find the packet on the ledge."
        :after #("ledge-paper")
        :pattern "finish the ledge trial with ?thing")

      (Beat "about-folds" "ask-folds" emmett.id
        "Emmett picks one plain fold from his stack and shows you the neat edge. ‘I made them all the same size because they fit my hand,’ he says. ‘That was a good idea until I wanted only one of them.’ He puts the other fold back where he found it. His warm little laugh makes Tari smile."
        "Emmett explained why the folds look alike."
        :after #("hear")
        :pattern "ask ?thing about the folds")

      (Beat "about-damp" "ask-damp" emmett.id
        "Emmett remembers the first moment on the tray. ‘I saw a shine and thought it was the light. I didn't touch it before I set the paper down.’ He rubs his thumb against a finger. ‘Next time I'll check first.’ Tari says the seed fold stayed closed when you lifted it, which is what she saw at the time."
        "Emmett remembered mistaking damp for light."
        :after #("rescue")
        :pattern "ask ?thing about the damp")

      (Beat "about-wood" "ask-wood" tari.id
        "Tari describes the marker she brought out: small, light wood, with a plain face and a round edge. ‘It doesn't need an arrow for this,’ she says. ‘Emmett only needs to know which place we mean by it.’ She likes that it can be seen without making a new mark on the paper or opening the fold."
        "Tari explained why the plain wooden marker can help."
        :after #("fetch")
        :pattern "ask ?thing about the wood")

      (Beat "about-shelf" "ask-shelf" tari.id
        "‘It was kept at the Cold Box, on a high shelf,’ Tari says. ‘The Seed House is its home, not mine.’ She speaks of bringing it out for this short use and returning it when Emmett is done. Emmett thanks her for thinking of it. ‘A plain piece can do more than one job,’ he says."
        "Tari explained where the marker is usually kept."
        :after #("fetch")
        :pattern "ask ?thing about the shelf"))
    :rooms [street.id house.id cold.id]
    :closed [house.id cold.id]
    :cast {tari.id street.id emmett.id street.id}
    :props {marker.id cold.id
            board street.id tray street.id ledge street.id
            paper board scrap None}
    :local {board (Entity "feature" "the paper board" #("board")
                    "A board holding Emmett's stack of plain folded papers.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the paper board.")
            ledge (Entity "feature" "the brick ledge" #("ledge")
                    "A broad brick ledge beside the board, with a flat end near the wall.")
            paper (Entity "feature" "the seed packet" #("packet" "seed packet")
                    "A closed paper fold with seeds inside.")
            scrap (Entity "feature" "the little scrap" #("scrap")
                    "The writing says: Brick side stays dry.")}
    :fixtures [marker.id board tray ledge paper scrap]
    :open-holders {board "on" tray "on" ledge "on"}
    :aliases {tari.id #("tari") emmett.id #("emmett")
              marker.id #("marker" "wooden marker")}
    :answers {"where is the marker" marker-place
              "where is the packet" packet-place
              "where is the scrap" scrap-place
              "what is emmett planning" emmett-plan
              "is the tray dry" tray-state
              "what happened to the scrap" clue-state}
    :village v))

(setv common #("hear emmett out"
               "try the tray with emmett"
               "lift the packet with emmett"
               "ask tari to fetch the marker"
               "ask tari to set the marker"
               "compare the places with emmett"))

(setv walkthroughs
  {"tray-end"
    (+ common #("choose the tray with emmett"
                "dry the tray with tari"
                "mark the tray with tari"
                "settle the packet with emmett"
                "finish the tray trial with emmett"))
   "ledge-end"
    (+ common #("choose the ledge with emmett"
                "test the brick side with tari"
                "mark the ledge with tari"
                "settle the fold with emmett"
                "finish the ledge trial with emmett"))})

(setv optional-walkthroughs
  {"ledge-end"
    #("hear emmett out"
      "ask emmett about the folds"
      "try the tray with emmett"
      "read the writing on scrap"
      "lift the packet with emmett"
      "ask emmett about the damp"
      "ask tari to fetch the marker"
      "ask tari about the wood"
      "ask tari to set the marker"
      "compare the places with emmett"
      "choose the ledge with emmett"
      "test the brick side with tari"
      "mark the ledge with tari"
      "settle the fold with emmett"
      "ask tari about the shelf"
      "finish the ledge trial with emmett")})

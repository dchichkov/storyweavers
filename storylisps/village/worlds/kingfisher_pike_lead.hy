"A cart at the bend puts Tara's seeds and a message in the same wind."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "kingfisher-pike-lead")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      pike (v.fact "kingfisher-pike")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      shed (v.fact "willow-fuel-shed")
      board "crow-wind-board"
      stone "crow-wind-stone"
      note "crow-wind-note"
      packet "crow-wind-packet"
      patch "crow-wind-patch"
      rack "crow-wind-rack"
      gutter "crow-wind-gutter")

(assert (and (= (lead.one "owner") vik.id)
             (= (lead.one "used-with") pike.id)
             (= (lead.attribute "base") "nylon")
             (lead.allowed? "shift" vik.id)))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")
             (< (get tara.fields "age") (get vik.fields "age"))))
(assert (and (= (get pike.fields "species") "dog")
             (= (pike.one "owner") vik.id)))
(assert (and (= (get home.fields "access") "family")
             (= (get shed.fields "access") "staff")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (= (shed.one "street") street.id)
             (in "dock-end" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("kingfisher-pike-lead" "vik-crow" "tara-crow"
                     "kingfisher-pike" "kingfisher-25-willow-run"
                     "willow-run" "willow-fuel-shed"))

(defn note-place [w] (at-item w note))
(defn packet-place [w] (at-item w packet))
(defn lead-place [w] (at-item w lead.id))

(defn choice-state [w]
  (cond
    (in "seed-end" w.story)
      "The seed packet is under cover. The message will need to be picked up before Liv can read it."
    (in "note-end" w.story)
      "The message is held on the board. The wet seed packet will need attention."
    (in "seed-splash" w.story)
      "The packet is under cover; the cart has blown the message into the gutter."
    (in "note-splash" w.story)
      "The message is held on the board; water from the cart has reached the packet."
    (in "seed-choice" w.story)
      "You chose the seeds first. The message must wait."
    (in "note-choice" w.story)
      "You chose the message first. The seeds must wait."
    True "No one has chosen which errand to do first."))

(defn mistake-state [w]
  (cond
    (in "correct" w.story)
      "Tara saw Vik press the wrong edge. The wind caught the message before the stone could hold it."
    (in "press" w.story)
      "Vik pressed the message with the stone, but it slipped away."
    True "Vik has not yet tried the stone."))

(defn cart-state [w]
  (cond
    (in "seed-splash" w.story)
      "The cart passed. Its wind lifted the message from the board into the gutter."
    (in "note-splash" w.story)
      "The cart passed. A wheel sent water over the seed packet."
    True "The cart has not yet passed the board."))

(setv story-type
  (connected-story
    "Tara and the Wind at the Bend"
    street.id
    "A blue lead goes tight in Vik's hand as Pike stops on Willow Run. A cart bell sounds beyond the bend. Beside the path, a paper message lifts under a round stone; a seed packet rests on a dry patch near the gutter. Tara catches the edge of the board with both hands. ‘Oh, no. Liv will look here when the cart comes, and my seeds are still out.’"
    "Help Tara and Vik decide which errand can be done before the cart passes."
    {"seed-end" #("seeds-under-cover"
                  "The packet stays under the rack. The message lies in the gutter, waiting for someone to pick it up.")
     "note-end" #("message-held"
                  "The message stays on the board. The wet packet lies by the gutter, waiting for Tara.")}
    #(
      (Beat "listen" "listen-cart" tara.id
        "Tara tilts her head. The cart bell comes again, nearer this time, with a low rattle of wheels. ‘Liv said she'd look at our board when the cart goes by,’ she says. ‘The message tells her where to meet us. I also want my seeds under the rack before a wheel sends water over them.’ She keeps her hands on the board as its top edge shakes."
        "Tara explained the two errands and the approaching cart."
        :pattern "listen for the cart with ?thing")

      (Beat "press" "press-message" vik.id
        "‘I can hold that,’ Vik says. Keeping Pike's lead in one hand, he presses the stone onto the paper with the other. He presses the smooth middle rather than the lifted edge. A gust folds the edge up, and the message slips from under the stone into the gutter. Vik blinks. Pike turns its head at the rustle, and Vik keeps hold of the blue lead."
        "Vik's first attempt sent the message into the gutter."
        :after #("listen")
        :reveal #(#(note gutter))
        :pattern "press the message with ?thing")

      (Beat "correct" "hear-correction" tara.id
        "‘Not the middle, Dad. The edge was already up.’ Tara points without letting go of the board. Vik looks at the stone, then at the paper in the gutter. ‘You're right. I thought the weight would reach it.’ Tara smiles for a moment. ‘It didn't.’ The ink is still readable, but the lower corner has touched water. She asks you to reach it."
        "Tara corrected Vik's mistake."
        :after #("press")
        :pattern "hear the correction from ?thing")

      (Beat "rescue" "rescue-message" tara.id
        "You lift the message from the gutter and lay it back on the board. Tara holds the board steady while you turn the wet corner upward. The words can still be read. The stone is beside the paper, not on its edge. Vik watches the bend. ‘That bell is close now,’ he says, and Pike gives a short bark toward the sound."
        "The visitor returned the message to the board."
        :after #("correct")
        :reveal #(#(note board))
        :pattern "rescue the message with ?thing")

      (Beat "plan" "weigh-errands" tara.id
        "Tara looks from the packet to the board. The rack is a few steps away; the packet must be carried under it. The message needs its wet edge made straight and the stone set over that edge. ‘I have to keep the board from tipping,’ she says. Vik has Pike. The cart is almost at the bend. There is time for you to do one job before it passes, not both."
        "Tara made the choice clear."
        :after #("rescue")
        :pattern "weigh the errands with ?thing")

      (Beat "seed-choice" "choose-seeds" tara.id
        "‘The seeds first,’ you say. Tara nods, though her eyes stay on the message. ‘They're for the patch I want to plant. I don't know if they'll be any good after a soaking.’ She keeps the board steady for as long as she can. The packet is still on the dry patch; choosing it has not carried it to the rack."
        "The visitor chose the seeds; neither object moved."
        :after #("plan") :group "crow-wind-choice"
        :pattern "choose the seeds with ?thing")

      (Beat "seed-lift" "lift-seeds" tara.id
        "You pick up the seed packet. The paper feels crisp under your fingers, and something small shifts inside when you level it. Tara points to the space under the rack, where its top keeps the ground clear of the next splash. ‘There, please. Not on top.’ Pike watches your hand; Vik gives the dog room beside him."
        "The visitor picked up the seed packet."
        :after #("seed-choice")
        :reveal #(#(packet "pack"))
        :pattern "lift the packet with ?thing")

      (Beat "seed-place" "shelter-seeds" tara.id
        "You crouch and slide the packet under the rack. Its dry paper rests on the shelf inside, away from the open side facing the road. Tara lets out a breath. ‘I can plant those later.’ The cart wheels are loud now. Vik calls to her to hold the board a little longer, and she braces its edge against the wind."
        "The visitor sheltered the seed packet."
        :after #("seed-lift") :carry #(packet)
        :reveal #(#(packet rack))
        :pattern "shelter the seeds with ?thing")

      (Beat "seed-splash" "watch-message-blow" vik.id
        "The cart comes around the bend with a clatter. Its passing air lifts the message before Tara can reach across the board. The paper turns once and lands face down in the gutter. Vik starts forward, then stops beside Pike. ‘I saw where it went,’ he says. The stone stays on the board; it was never set over the lifted edge."
        "The passing cart blew the message into the gutter."
        :after #("seed-place")
        :reveal #(#(note gutter))
        :pattern "watch the message blow with ?thing")

      (Beat "seed-end" "finish-seeds" tara.id
        "Tara looks under the rack and sees the packet still there. ‘Good. They're dry.’ Then she looks toward the gutter. ‘I'll get the message and tell Liv myself if she doesn't see it in time.’ Vik offers to stand with the board while she does. The cart bell grows faint along the road, leaving Pike listening after it."
        "The seeds are sheltered and the message must be recovered."
        :after #("seed-splash")
        :pattern "finish the seed errand with ?thing")

      (Beat "note-choice" "choose-message" tara.id
        "‘The message first,’ you say. Tara presses the board against her palms. ‘Liv won't know we've changed the meeting place unless she reads it or one of us finds her.’ She glances at the seed packet. ‘I want those too, but they can wait until the cart is past.’ The message remains on the board, still loose beside the stone."
        "The visitor chose the message; neither object moved."
        :after #("plan") :group "crow-wind-choice"
        :pattern "choose the message with ?thing")

      (Beat "note-lift" "lift-message" tara.id
        "You lift the message from the board and straighten its damp corner between your fingers. The writing has not run. Tara shifts her grip so you can reach the top edge. ‘Put it back with the words facing out,’ she says. ‘Liv should be able to see it from the path.’ The stone waits on the board beside her hand."
        "The visitor picked up the message and made it straight."
        :after #("note-choice")
        :reveal #(#(note "pack"))
        :pattern "lift the message with ?thing")

      (Beat "note-place" "secure-message" tara.id
        "You lay the message on the board with the words facing the path. This time you set the stone over the edge that the wind had lifted. Tara holds the board until you have finished, then eases one hand away. The paper pulls against the stone but stays where it is. ‘Now Liv can read it,’ she says."
        "The visitor secured the message on the board."
        :after #("note-lift") :carry #(note)
        :reveal #(#(note board))
        :pattern "secure the message with ?thing")

      (Beat "note-splash" "watch-seeds-splash" vik.id
        "The cart comes around the bend with a clatter. One wheel cuts through water by the curb, and a fan of drops lands on the seed packet. Its paper darkens where it lies. Vik keeps Pike beside him while the cart passes. ‘I should have moved that earlier,’ he says. Tara watches the packet, then the message, still held on the board."
        "The passing cart sent a splash onto the seed packet."
        :after #("note-place")
        :reveal #(#(packet gutter))
        :pattern "watch the seeds splash with ?thing")

      (Beat "note-end" "finish-message" tara.id
        "Tara reads the message from the path and gives a small nod. ‘Liv can see the new place.’ She crouches near the wet packet but leaves it where it landed for a moment. ‘I'll open it and see what the water reached. Maybe some seeds are still dry.’ Vik offers her a hand when she's ready; the cart bell grows faint."
        "The message is held and the wet seeds need checking."
        :after #("note-splash")
        :pattern "finish the message errand with ?thing")

      (Beat "lead-talk" "ask-lead" vik.id
        "Vik turns his hand so you can see the blue nylon lead. ‘It's Pike's lead, and I brought it out for our walk. I'll hold it while you're helping Tara.’ Pike stands close to his boot and looks along the road. Vik's voice drops when he speaks to the dog. He does not offer the lead to anyone else."
        "Vik explained that he will hold Pike's lead."
        :after #("listen")
        :pattern "ask ?thing about pikes lead")

      (Beat "seed-talk" "ask-seed-plan" tara.id
        "‘I saved those seeds for a little patch,’ Tara says. ‘I want to see what comes up, not guess from the picture on the packet.’ She describes the leaves she hopes to see, then laughs at herself. ‘First I have to get them into the ground.’ She knows wet paper alone will not tell her what has happened inside."
        "Tara described her plan for the seeds."
        :after #("listen")
        :pattern "ask ?thing about her seeds")

      (Beat "message-talk" "ask-meeting" tara.id
        "Tara tells you why she wrote to Liv. ‘We said we'd meet by the bend, but there's room by the rack instead. I wrote that down so Liv won't have to look all along the road.’ She reads the words from memory, slowly and exactly. ‘If she doesn't read it, I'll have to find her and say it.’"
        "Tara explained the change of meeting place."
        :after #("listen")
        :pattern "ask ?thing about the meeting")

      (Beat "edge-talk" "discuss-edge" vik.id
        "Vik rubs his thumb against his finger. ‘I felt the stone touch the paper and thought that was enough. Tara was looking at the edge, not the middle.’ He gives her a quick smile. ‘She saw what I missed.’ Tara says, ‘It made a little sound first. I should have said something sooner.’ Vik shakes his head. ‘You did tell me.’"
        "Vik recalled what Tara noticed."
        :after #("correct")
        :pattern "discuss the edge with ?thing")

      (Beat "rack-talk" "ask-rack" tara.id
        "Tara points out the rack's low shelf and the top above it. ‘The top catches some water, but things left on top can still get wet. Under it is better.’ She taps the side with her boot. ‘I put it here for the packet today. It isn't a place to leave things forever; I want to take my seeds away afterward.’"
        "Tara explained the rack's shelter."
        :after #("listen")
        :pattern "ask ?thing about the rack")

      (Beat "bell-talk" "recall-bell" vik.id
        "‘That bell carries around the bend before you can see the cart,’ Vik says. ‘I heard it while we were standing here, but I didn't give it much thought at first.’ Pike's ears lift at a distant sound. Vik waits, listening too, and then smiles. ‘Not every rattle is the same cart. I keep having to look as well as listen.’"
        "Vik recalled hearing the cart before seeing it."
        :after #("listen")
        :pattern "recall the bell with ?thing")
    )
    :rooms [street.id home.id shed.id]
    :closed [home.id shed.id]
    :cast {vik.id street.id tara.id street.id pike.id street.id}
    :props {lead.id vik.id
            board street.id stone board note board packet patch
            patch street.id rack street.id gutter street.id}
    :local {
      board (Entity "feature" "the small board" #("board")
                    "A small board with room for a paper message.")
      stone (Entity "feature" "the round stone" #("stone")
                    "A round stone heavy enough to hold an edge of paper.")
      note (Entity "item" "the message" #("message" "note")
                   "A paper message for Liv, written in dark ink.")
      packet (Entity "item" "the seed packet" #("packet" "seeds")
                     "Tara's paper packet of seeds.")
      patch (Entity "feature" "the dry patch" #("patch")
                    "A patch beside the path, near the gutter.")
      rack (Entity "feature" "the covered rack" #("rack")
                   "A low rack with a shelf beneath its top.")
      gutter (Entity "feature" "the gutter" #("gutter")
                     "The gutter runs beside the curb.")
    }
    :fixtures [lead.id board stone note packet patch rack gutter]
    :open-holders {board "on" patch "on" rack "in" gutter "in"}
    :aliases {vik.id #("vik") tara.id #("tara") pike.id #("pike")
              lead.id #("lead")}
    :answers {
      "where is the note" note-place
      "where is the packet" packet-place
      "where is pikes lead" lead-place
      "what can wait" choice-state
      "what did tara correct" mistake-state
      "what happened when the cart came" cart-state}
    :village v))

(setv check-places #("where is the note" "where is the packet")
      common
      (+ #("listen for the cart with tara")
         check-places
         #("press the message with vik")
         check-places
         #("hear the correction from tara"
           "rescue the message with tara")
         check-places
         #("weigh the errands with tara"))
      seed-route
      (+ #("choose the seeds with tara")
         check-places
         #("lift the packet with tara")
         check-places
         #("shelter the seeds with tara")
         check-places
         #("watch the message blow with vik")
         check-places
         #("finish the seed errand with tara"))
      note-route
      (+ #("choose the message with tara")
         check-places
         #("lift the message with tara")
         check-places
         #("secure the message with tara")
         check-places
         #("watch the seeds splash with vik")
         check-places
         #("finish the message errand with tara")))

(setv walkthroughs {
  "seed-end" (+ common seed-route)
  "note-end" (+ common note-route)})

(setv optional-walkthroughs {
  "seed-end" (+ common
    #("ask vik about pikes lead"
      "ask tara about her seeds"
      "ask tara about the meeting"
      "discuss the edge with vik"
      "ask tara about the rack"
      "recall the bell with vik")
    seed-route)
  "note-end" (+ common
    #("ask vik about pikes lead"
      "ask tara about her seeds"
      "ask tara about the meeting"
      "discuss the edge with vik"
      "ask tara about the rack"
      "recall the bell with vik")
    note-route)})

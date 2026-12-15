"Jules lends his shop bag for a neighbor's seeds."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "jules-penn-cloth-bag")
      jules (v.fact "jules-penn")
      ada (v.fact "ada-firth")
      brook (v.fact "brook-turn")
      wren (v.fact "wren-lane")
      home (v.fact "alderbank-23-brook-turn")
      paving "seed-rescue-paving"
      curb "seed-rescue-curb"
      tray "seed-rescue-tray"
      board "seed-rescue-board"
      packet "seed-rescue-packet")

(assert (= (bag.one "owner") jules.id))
(assert (bag.allowed? "lend" jules.id))
(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")
             (= (get home.fields "access") "family")
             (= (brook.attribute "access") "open")))
(assert (and (in ada.id (jules.targets "neighbor"))
             (in wren.id (brook.targets "joins"))))

(setv entry-room brook.id
      anchor-facts #("jules-penn-cloth-bag" "jules-penn" "ada-firth"
                     "brook-turn" "wren-lane" "alderbank-23-brook-turn"))

(defn bag-place [w]
  (at-item w bag.id))

(defn packet-place [w]
  (setv place (.get w.positions packet))
  (cond
    (and (= place tray) (= (.get w.positions bag.id) tray))
    "The seed packet is under Jules's bag on the tray; you can't see it from outside."
    (= place bag.id)
    (+ "The seed packet is inside Jules's bag. " (at-item w bag.id))
    True (at-item w packet)))

(defn board-place [w]
  (at-item w board))

(defn first-try [w]
  (cond
    (in "miss-packet" w.story)
    "You tried to catch the packet, but your fingers sent it toward the curb. Ada saw it stop short of the drain cover."
    (in "spot-packet" w.story)
    "Ada has pointed out the loose packet, but you haven't tried to catch it yet."
    True
    "Ada is trying to keep a packet from sliding off the paving."))

(defn ada-plan [w]
  (cond
    (in "carry-end" w.story)
    "Ada has the bag with the packet inside. She plans to return the bag to Jules after using the seeds."
    (in "cover-end" w.story)
    "Ada plans to fetch the packet from under the bag after the breeze drops."
    (in "choose-carry" w.story)
    "Ada chose to carry the packet in the bag to Wren Lane. Choosing didn't move the packet."
    (in "choose-cover" w.story)
    "Ada chose to shelter the packet on the tray. Choosing didn't move the bag."
    (in "weigh-options" w.story)
    "Ada can shelter the packet here or carry it in the bag to Wren Lane. She hasn't chosen yet."
    True
    "Ada wants to keep her seed packet from blowing away."))

(defn loan-state [w]
  (if (in "lend-bag" w.story)
    (+ "Jules lent his shop bag for the seeds and asked Ada to return it. " (at-item w bag.id))
    "Jules hasn't lent his shop bag."))

(setv story-type
  (connected-story
    "The Packet at Brook Turn"
    brook.id
    "Ada is trying to catch a seed packet with the edge of a board. The packet slides across the paving toward the curb. Jules has just come out with his blue shop bag; he stops beside his neighbor. A tray lies on the ground, but the breeze keeps lifting the packet. Ada calls, ‘Can you catch that corner?’"
    "Help Ada keep her seeds together, using Jules's bag with his agreement."
    {"cover-end" #("packet-sheltered" "The bag shelters Ada's packet on the tray at Brook Turn.")
     "carry-end" #("packet-carried" "Ada has the packet in Jules's bag on Wren Lane.")}
    #(
      (Beat "spot-packet" "spot-packet" ada.id
        "Ada points with the board, keeping her other hand close to the tray. ‘That one has the seeds I need today. The tray was flat a moment ago, and then the breeze caught the paper.’ Jules watches the packet tip up at one corner. Ada gives you room beside her. The packet hasn't reached the curb yet."
        "Ada showed you the loose packet."
        :pattern "spot the loose packet with ?thing")

      (Beat "miss-packet" "miss-packet" ada.id
        "You reach for the packet. Your fingertips brush the paper, but instead of catching it you send it sliding toward the curb. Ada draws in a breath. The packet stops just short of the drain cover, its corner against the raised edge. ‘Not quite what we wanted,’ she says. Jules crouches to see where it stopped; no seeds have come out."
        "Your first attempt sent the packet to the curb."
        :after #("spot-packet")
        :reveal #(#(packet curb))
        :pattern "catch the corner with ?thing")

      (Beat "hold-board" "hold-board" ada.id
        "Ada passes you the board. You press it flat against the paving so the breeze can't lift it, then let go. ‘I thought I could use that like a great big hand,’ she says, with a smile at her mistake. ‘It was too wide to get under the packet.’ The board stays on the paving, with the tray close beside it."
        "You set Ada's board flat on the paving."
        :after #("miss-packet")
        :reveal #(#(board paving))
        :pattern "steady the board for ?thing")

      (Beat "recover-packet" "recover-packet" ada.id
        "This time Ada points to the still corner against the curb. You reach from the other side, pinch that corner, and lift the packet clear of the drain cover. She holds the tray while you lay the packet on it. The paper gives a little rustle, but the seeds remain inside. ‘Much better than my big board,’ Ada says."
        "You moved the packet from the curb onto the tray."
        :after #("hold-board")
        :reveal #(#(packet tray))
        :pattern "lift the packet with ?thing")

      (Beat "weigh-options" "weigh-options" ada.id
        "Ada looks along the street toward Wren Lane. ‘I could leave the packet here under something until the breeze drops. Or I could take it along now, if I had something to carry it in.’ Jules raises his blue bag. ‘It isn't just for shopping, I think.’ Ada laughs. ‘I wouldn't have thought of putting seeds in it.’"
        "Ada considered keeping the packet sheltered or carrying it."
        :after #("recover-packet")
        :pattern "consider the seeds with ?thing")

      (Beat "lend-bag" "lend-bag" jules.id
        "Jules opens his shop bag and checks that it is empty. ‘You can use it for Ada's packet,’ he says, handing it to you. ‘Please bring it back to me when you're done.’ The blue cloth is light in your hand, with a gray trim and a round edge. Ada thanks him and keeps an eye on the tray."
        "Jules lent you his empty bag for Ada's packet."
        :after #("weigh-options")
        :reveal #(#(bag.id "pack"))
        :pattern "ask ?thing to lend his bag")

      (Beat "test-bag" "test-bag" ada.id
        "You hold the bag open near the tray without moving the packet. The cloth gives softly in the breeze. Ada feels the edge and tries folding it over her hand. ‘Wide enough to cover the packet, and deep enough to carry it,’ she says. Jules nods. ‘Either way, it can come back to me afterward.’ Ada studies the two possibilities."
        "You and Ada tried the empty bag near the tray."
        :after #("lend-bag")
        :carry #(bag.id)
        :pattern "try the cloth with ?thing")

      (Beat "choose-cover" "choose-cover" ada.id
        "Ada watches the corner of the packet lift again. ‘I'd rather leave it here for a little while,’ she says. ‘If the bag covers it, I can keep the tray beside me until the breeze drops.’ Jules agrees to wait for his bag. You are still holding it; the packet remains on the tray. Ada points to the space over the paper."
        "Ada chose to shelter the packet on the tray."
        :after #("test-bag")
        :group "seed-plan"
        :pattern "choose the shelter with ?thing")

      (Beat "cover-packet" "cover-packet" ada.id
        "You spread Jules's bag over the packet and lower it onto the tray. The blue cloth settles across the paper, leaving the tray's rim visible. Ada leans close and sees the packet disappear beneath it. ‘That's the first quiet bit of paper I've seen today,’ she says. The bag is no longer in your hand, and the packet is under it."
        "You placed the bag over the packet on the tray."
        :after #("choose-cover")
        :carry #(bag.id)
        :reveal #(#(bag.id tray))
        :pattern "shelter the packet with ?thing")

      (Beat "brace-tray" "brace-tray" ada.id
        "Ada asks you to slide the board beside the tray, where its edge can keep the tray from shifting along the paving. You move the board from the flat patch and set it against the tray. The board doesn't cover the bag. Jules gives the tray a gentle push; it meets the board and stops. Ada's eyes follow the blue cloth."
        "You moved the board beside the tray."
        :after #("cover-packet")
        :reveal #(#(board brook.id))
        :pattern "brace the tray with ?thing")

      (Beat "watch-cover" "watch-cover" jules.id
        "Jules crouches beside the tray and watches the bag through another breath of wind. The gray trim moves, but the cloth stays spread over the paper. He doesn't lift it to look underneath. ‘The packet was there when you covered it,’ he says. ‘Ada can open the bag out of the way when she wants the seeds.’ She settles beside the tray."
        "Jules watched the bag shelter the packet."
        :after #("brace-tray")
        :pattern "watch the cloth with ?thing")

      (Beat "cover-end" "finish-shelter" ada.id
        "Ada stays beside the tray, with the board at its edge. ‘I'll wait a little,’ she says. ‘Then I'll take the packet and give Jules his bag.’ Jules smiles and sits down beside her. The blue cloth rests over the packet, and the small corner that moved quickly toward the drain cover is out of sight. You leave them watching the breeze."
        "Ada chose to wait beside the sheltered packet."
        :after #("watch-cover")
        :pattern "leave the sheltered seeds with ?thing")

      (Beat "choose-carry" "choose-carry" ada.id
        "Ada glances toward Wren Lane. ‘I need the seeds there, and I'd rather not wait for the wind,’ she says. She chooses to carry the packet inside the bag. Jules asks her to bring the bag back when she is finished, and she agrees. For now you still hold the empty bag, and the packet is still on the tray."
        "Ada chose to carry the packet in the bag."
        :after #("test-bag")
        :group "seed-plan"
        :pattern "choose the journey with ?thing")

      (Beat "pack-packet" "pack-packet" ada.id
        "You hold the bag open while Ada lifts the packet from the tray. She slides it inside, keeping the folded end up. The blue cloth closes around the paper when you bring the edges together. ‘A shop bag for seeds,’ she says. ‘I like that.’ The tray is empty now; the packet is in the bag you are carrying."
        "Ada placed the packet in Jules's bag."
        :after #("choose-carry")
        :carry #(bag.id)
        :reveal #(#(packet bag.id))
        :pattern "pack the seeds with ?thing")

      (Beat "send-ada" "send-ada" ada.id
        "Ada picks up her pace toward the corner. ‘I'll meet you on Wren Lane,’ she says. ‘I can clear a place for the packet while you bring the bag.’ She goes ahead along the public street. Jules stays at Brook Turn and waves to her. You still have his bag, with the packet inside; Ada hasn't taken it yet."
        "Ada went ahead to Wren Lane."
        :after #("pack-packet")
        :carry #(bag.id)
        :reveal #(#(ada.id wren.id))
        :pattern "send the gardener ahead with ?thing")

      (Beat "meet-ada" "meet-ada" ada.id
        "Ada meets you on Wren Lane. She has found a clear patch beside her and holds out her hands, but waits for you to offer the bag. ‘The packet made less noise in there than it did on the paving,’ she says. You can feel the paper through the cloth. Jules is back on Brook Turn, waiting for his bag later."
        "Ada met you on Wren Lane."
        :after #("send-ada")
        :carry #(bag.id)
        :pattern "meet the gardener with ?thing")

      (Beat "carry-end" "finish-carry" ada.id
        "You hand the bag to Ada. She takes it by the handles, with her seed packet still inside. ‘I'll use these and bring the bag back to Jules,’ she says. The paper stays hidden inside the blue cloth as she holds it close. From here the turn back toward Brook Turn is visible; the empty tray remains there."
        "Ada received the bag with her packet inside."
        :after #("meet-ada")
        :carry #(bag.id)
        :reveal #(#(bag.id ada.id))
        :pattern "hand the seed bag to ?thing")

      (Beat "board-story" "board-story" ada.id
        "Ada taps the air with one finger, showing how she first set the board at an angle. ‘I wanted the edge under the paper. I pushed too fast and the whole board went over it instead.’ She gives a short laugh. ‘A little corner was all I needed to reach.’ She means her first attempt, before you recovered the packet from the curb."
        "Ada explained her first try with the board."
        :after #("hold-board")
        :pattern "ask ?thing about her board")

      (Beat "curb-story" "curb-story" jules.id
        "Jules points toward the curb. ‘I saw the packet stop there after your hand brushed it. I couldn't see any seeds come out.’ He rubs his thumb against a finger, showing the small grip you used afterward. ‘That was a better angle.’ He is describing what he saw at the curb, not claiming to see through the bag."
        "Jules described what he saw at the curb."
        :after #("recover-packet")
        :pattern "ask ?thing about the curb")

      (Beat "seed-story" "seed-story" ada.id
        "Ada explains that she wants the seeds on Wren Lane today. ‘I had them folded up in that packet so I could carry them together. A little paper shouldn't need so much attention, should it?’ She smiles at her own question. ‘It does when the breeze gets under it.’ She doesn't open the packet while she talks."
        "Ada explained why the packet matters to her."
        :after #("recover-packet")
        :pattern "ask ?thing about her seeds")

      (Beat "bag-story" "bag-story" jules.id
        "Jules says he usually uses the bag for shopping. He brought it out from home before he saw Ada's trouble. ‘The hook is where I keep it,’ he says. ‘I like knowing where to find it when I need it.’ He grins at Ada. ‘And now I know it can be useful to a gardener as well as a shopper.’"
        "Jules described his usual use for the bag."
        :after #("lend-bag")
        :pattern "ask ?thing about his shop bag")

      (Beat "cloth-story" "cloth-story" ada.id
        "Ada remembers the way the empty bag folded over her hand during your test. ‘I thought it might be too soft to help. Then I saw it had enough cloth to cover the packet, and enough room to hold it.’ She turns a palm upward. ‘I was thinking of a box. Jules had something much easier to carry.’"
        "Ada described what changed her mind about the cloth."
        :after #("test-bag")
        :pattern "ask ?thing about the cloth")
      )
    :rooms [brook.id wren.id home.id]
    :closed [home.id]
    :cast {jules.id brook.id ada.id brook.id}
    :props {bag.id jules.id
            paving brook.id
            curb brook.id
            tray brook.id
            board ada.id
            packet paving}
    :local {
      paving (Entity "feature" "the paving patch" #("paving patch" "paving")
                     "A flat patch of paving beside the curb.")
      curb (Entity "feature" "the curb edge" #("curb edge" "curb")
                   "The raised edge beside a street drain cover.")
      tray (Entity "feature" "Ada's seed tray" #("seed tray" "tray")
                   "A shallow tray with a raised rim.")
      board (Entity "feature" "Ada's board" #("board")
                    "A broad, flat board that Ada brought with her.")
      packet (Entity "feature" "Ada's seed packet" #("seed packet" "packet")
                     "A folded paper packet holding Ada's seeds.")}
    :fixtures [paving curb tray board packet]
    :open-holders {paving "on" curb "on" tray "on" bag.id "in"}
    :holder-covers {tray bag.id}
    :aliases {jules.id #("jules") ada.id #("ada") bag.id #("bag" "shop bag")}
    :answers {"where is jules bag" bag-place
              "where are the packets" packet-place
              "where is the board" board-place
              "what happened at the curb" first-try
              "what is ada planning" ada-plan
              "what did jules lend" loan-state}
    :village v))

(setv q "where are the packets"
      common #("spot the loose packet with ada"
               q
               "catch the corner with ada"
               q
               "steady the board for ada"
               q
               "lift the packet with ada"
               q
               "consider the seeds with ada"
               "ask jules to lend his bag"
               q
               "try the cloth with ada")
      cover-route #("choose the shelter with ada"
                    q
                    "shelter the packet with ada"
                    q
                    "brace the tray with ada"
                    q
                    "watch the cloth with jules"
                    "leave the sheltered seeds with ada")
      carry-route #("choose the journey with ada"
                    q
                    "pack the seeds with ada"
                    q
                    "send the gardener ahead with ada"
                    q
                    "go to wren lane"
                    q
                    "meet the gardener with ada"
                    "hand the seed bag to ada"
                    q)
      walkthroughs {"cover-end" (+ common cover-route)
                    "carry-end" (+ common carry-route)}
      optional-walkthroughs
      {"cover-end"
       (+ common
          #("ask ada about her board"
            "ask jules about the curb"
            "ask ada about her seeds"
            "ask jules about his shop bag"
            "ask ada about the cloth")
          cover-route)})

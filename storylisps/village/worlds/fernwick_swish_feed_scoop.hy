"An early invitation and Swish's feed."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "fernwick-swish-feed-scoop")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      swish (v.fact "fernwick-swish")
      home (v.fact "fernwick-29-fern-road")
      road (v.fact "fern-road")
      box "swish-invite-box"
      tray "swish-invite-tray"
      note "swish-invite-note"
      packet "swish-invite-packet")

(assert (= (scoop.attribute "base") "tin"))
(assert (and (= (scoop.one "owner") ava.id)
             (scoop.allowed? "shift" ava.id)
             (scoop.allowed? "lend" ava.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")
             (= (get swish.fields "pronouns") "it")))
(assert (and (in swish.id (ava.targets "pets"))
             (in "cress-lane" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("fernwick-swish-feed-scoop" "ava-watt" "beth-knox"
                     "fernwick-swish" "fernwick-29-fern-road" "fern-road"))

(defn scoop-place [w] (at-item w scoop.id))
(defn note-place [w] (at-item w note))
(defn packet-place [w] (at-item w packet))

(defn invitation-state [w]
  (cond
    (.get w.story "explain-return")
      "Ava meant her return with the scoop, not a return from a courier round. She took the invitation into her hand."
    (.get w.story "read-invitation")
      "Beth read the invitation with you. She thought Ava meant a return from a courier round."
    (.get w.story "try-early")
      "Beth has tried to start, but she still thinks she must wait for Ava to return from work."
    True
      "The invitation is open on the box. Beth has come early and is not sure when Ava wants to start."))

(defn early-state [w]
  (if (.get w.story "try-early")
    "Beth reached for the feed, then stopped: the scoop was still inside and she thought Ava wanted her to wait."
    "Beth has not yet tried to start with the feed."))

(defn choice-state [w]
  (cond
    (.get w.story "choose-hand")
      "Beth chose to hold the scoop. Ava has not been asked to lend it yet."
    (.get w.story "choose-tray")
      "Beth chose to work with the scoop on the tray. Ava has not been asked to set it there yet."
    True "Beth has not chosen how to work with the scoop."))

(defn current-choice [w]
  (cond
    (.get w.story "lend-scoop")
      "Beth chose to hold the scoop, and Ava lent it to her."
    (.get w.story "set-scoop")
      "Beth chose the tray, and Ava set the scoop on it."
    True (choice-state w)))

(defn feed-state [w]
  (cond
    (.get w.story "tray-fill")
      "Beth filled the scoop and left it on the tray."
    (.get w.story "hand-fill")
      "Beth filled the scoop while holding it."
    (.get w.story "packet-to-tray")
      "The packet is on the tray; Beth has not filled the scoop yet."
    (.get w.story "packet-to-beth")
      "You brought Beth the packet; she has not filled the scoop yet."
    True "Beth has not filled the scoop."))

(setv story-type
  (connected-story
    "The Return Ava Meant"
    road.id
    "A packet of grain is open on a box outside 29 Fern Road. Beth reaches for it, then pulls her hand back. ‘I came early,’ she says, ‘but perhaps I'm not meant to begin.’ Ava stands beside a tray, looking surprised. An invitation lies open on the box. Swish is inside; Ava's feed scoop is inside too."
    "Find out what Ava meant, then help Beth take part in getting Swish's feed ready."
    {"hand-end" #("scoop-in-beths-hand"
                   "Beth holds the filled scoop. Ava heads toward her door beside her, ready to take Swish's feed inside.")
     "tray-end" #("scoop-on-the-tray"
                   "The filled scoop rests on the tray. Beth stays beside it while Ava makes room to take the feed inside.")}
    #(
      (Beat "try-early" "try-early" beth.id
        "Beth reaches toward the grain packet. ‘Shall I start?’ She stops before touching it. ‘No, sorry. Your note said when you got back. You must mean after your round.’ Ava opens her mouth, then looks at the door. The scoop is still inside, so Beth cannot fill it yet. She folds her hands, looking rather sorry she came so soon."
        "Beth tried to start, but the scoop was inside and she thought she had to wait."
        :pattern "try to start with ?thing")

      (Beat "read-invitation" "read-invitation" beth.id
        "You and Beth read the open invitation on the box. In Ava's small writing it says, ‘Come early. We can start when I get back.’ Beth taps the last two words. ‘I thought she had another courier round. I didn't want to go home again, so I came early anyway.’ Ava hears her and gives the note a surprised look."
        "Beth showed you the words she did not understand."
        :after #("try-early") :pattern "read the invitation with ?thing")

      (Beat "explain-return" "explain-return" ava.id
        "‘Oh! I meant when I got back from fetching the scoop,’ Ava says softly. ‘Not from a round. I wanted you here before I went in.’ She picks up the invitation and folds it into her hand. Beth laughs once, then presses her lips together. ‘I could have asked,’ she says. ‘I could have written more,’ Ava answers."
        "Ava explained which return she meant and picked up the invitation."
        :after #("read-invitation") :reveal #(#(note ava.id))
        :pattern "ask ?thing which return she meant")

      (Beat "hear-beth" "hear-beth" beth.id
        "Beth looks at the packet again. ‘I wanted to do more than stand here watching you work. I like working out where things fit, but I can use a scoop too.’ Ava smiles. ‘Good. Swish is inside, and I haven't brought the scoop out yet. We can get the feed ready here together.’ Beth turns the tray so its long side faces the box, but leaves it on the road."
        "Beth said she wanted an active part in preparing the feed."
        :after #("explain-return") :pattern "hear what ?thing wants to do")

      (Beat "fetch-scoop" "fetch-scoop" ava.id
        "Ava goes inside her home and returns with Swish's feed scoop in her hand. The cream tin catches the soft light; its edge is round and its grip looks firm. ‘It was on the shelf,’ she says. ‘I'll keep hold of it until we know how Beth wants to work.’ Beth leans closer. The grain packet waits on the box."
        "Ava fetched her scoop and holds it."
        :after #("hear-beth") :reveal #(#(scoop.id ava.id))
        :pattern "ask ?thing to fetch the scoop")

      (Beat "choose-hand" "choose-hand" beth.id
        "Beth holds out an empty hand, then stops. ‘I'd like to hold the scoop and fill it myself. Could you bring me the packet when Ava has lent it to me?’ Ava nods. Beth has chosen a way to work, but she has not taken the scoop or the packet. Ava still has the scoop; the packet is still on the box."
        "Beth chose to hold the scoop; nothing has moved yet."
        :after #("fetch-scoop") :group "feed-choice"
        :pattern "suggest holding the scoop to ?thing")

      (Beat "lend-scoop" "lend-scoop" ava.id
        "Ava puts the scoop into Beth's waiting hand. ‘There. It's yours to use for this,’ she says. Beth curls her fingers around the firm grip and gives it a small lift. The tin is light. She keeps the bowl level and looks toward the packet. ‘I can manage that,’ she says, ‘if you can bring the grain to me.’"
        "Ava lent the actual scoop to Beth."
        :after #("choose-hand") :reveal #(#(scoop.id beth.id))
        :pattern "ask ?thing to lend beth the scoop")

      (Beat "packet-to-beth" "packet-to-beth" packet
        "You lift the grain packet from the box and bring it to Beth. She takes it in her free hand, holding the open top away from the scoop until she has a good grip. A few grains shift with a dry rustle. ‘Thank you,’ she says. ‘Now I can decide how much to lift instead of asking Ava to do every bit.’"
        "You brought the grain packet to Beth."
        :after #("lend-scoop") :reveal #(#(packet beth.id))
        :pattern "bring ?thing to beth")

      (Beat "hand-fill" "hand-fill" beth.id
        "Beth lowers the scoop into the packet and lifts a small measure of grain. She tips the edge slightly, then levels it before any falls. ‘I thought I'd spill it,’ she says, pleased. Ava watches the grain settle. ‘That's enough for now,’ she says. Beth keeps the packet in one hand and the filled scoop in the other."
        "Beth filled the scoop while holding it."
        :after #("packet-to-beth") :pattern "invite ?thing to fill the scoop")

      (Beat "hand-step" "hand-step" beth.id
        "Beth tries one careful step with the scoop level. The grain shifts but stays inside. ‘A short trip, then,’ she says. Ava moves alongside her and offers to open the door. Beth asks her to wait until she is ready; she wants to keep both hands steady first. Ava waits, watching Beth rather than reaching for the scoop."
        "Beth tested a step while holding the filled scoop."
        :after #("hand-fill") :pattern "test a step beside ?thing")

      (Beat "hand-end" "hand-end" beth.id
        "Beth takes a breath and smiles at Ava. ‘Now I'm ready. I came early to help, and I did get my hands busy.’ Ava reaches for her own door, leaving the scoop with Beth. From inside comes a soft cluck. Beth lifts her eyebrows. ‘Swish knows that sound may mean something good,’ Ava says, and waits beside her."
        "Beth still has the filled scoop and packet."
        :after #("hand-step") :pattern "finish the hand plan with ?thing")

      (Beat "choose-tray" "choose-tray" beth.id
        "Beth points to the tray. ‘Could the scoop stay there? I'd like to arrange the packet beside it and fill it without holding both at once.’ Ava agrees to set the scoop down when you ask. Beth has chosen the tray, but nothing has moved yet: Ava still holds the scoop, and the grain packet remains on the box."
        "Beth chose to work at the tray; nothing has moved yet."
        :after #("fetch-scoop") :group "feed-choice"
        :pattern "suggest the tray to ?thing")

      (Beat "set-scoop" "set-scoop" ava.id
        "Ava lowers the scoop onto the tray with its round bowl facing up. It makes a small tin sound against the surface. ‘There's room for the packet on that side,’ Beth says, pointing. She checks that the tray is level on the road. Ava lets go of the scoop and steps back so Beth can reach it."
        "Ava set the actual scoop on the tray."
        :after #("choose-tray") :reveal #(#(scoop.id tray))
        :pattern "ask ?thing to set the scoop on the tray")

      (Beat "packet-to-tray" "packet-to-tray" packet
        "You lift the grain packet from the box and set it on the tray beside the scoop. Beth moves her hand along the edge, checking the space between them. ‘That fits without the packet leaning over the bowl,’ she says. Ava holds the tray steady with a boot while Beth decides which way to reach. The packet stays upright."
        "You moved the grain packet from the box to the tray."
        :after #("set-scoop") :reveal #(#(packet tray))
        :pattern "bring ?thing to the tray")

      (Beat "tray-fill" "tray-fill" beth.id
        "Beth lifts the scoop, dips it into the packet, and sets it back on the tray with a small measure of grain inside. Ava steadies the tray while she works. ‘There,’ Beth says. ‘I can see both things at once, and I still had the fun of filling it.’ The packet stands beside the scoop, leaving space around its open top."
        "Beth filled the scoop and returned it to the tray."
        :after #("packet-to-tray") :pattern "invite ?thing to fill at the tray")

      (Beat "tray-space" "tray-space" beth.id
        "Beth points out a clear place at each end of the tray. ‘If you hold there and I hold here, our hands won't meet in the middle.’ Ava tries the place Beth showed her without lifting the tray. The scoop and packet remain where they are. ‘That works for me,’ Ava says. Beth gives the space one last satisfied look."
        "Beth found places for two people to hold the tray."
        :after #("tray-fill") :pattern "find tray space with ?thing")

      (Beat "tray-end" "tray-end" ava.id
        "Ava goes to make room at the door, leaving Beth beside the tray. The filled scoop and the packet are still visible next to one another. From inside comes a soft cluck. ‘Swish has heard us,’ Ava says. Beth grins. ‘Then let's not keep it waiting while we enjoy looking at the tray.’ Ava reaches for the door and asks Beth if she is ready."
        "The filled scoop and grain packet remain on the tray."
        :after #("tray-space") :pattern "finish the tray plan with ?thing")

      (Beat "words-detail" "words-detail" beth.id
        "‘It was the word back,’ Beth says. ‘Ava carries things all over the village, so I thought of her work first. I saw the words on the invitation, but I didn't see what she had in mind.’ She lifts and lowers her shoulders a little. ‘Next time I can ask what she means. I don't have to stand here guessing until she asks me.’"
        "Beth described how she read the word back."
        :after #("read-invitation") :pattern "ask ?thing about the word back")

      (Beat "scoop-detail" "scoop-detail" ava.id
        "‘The scoop is tin,’ Ava says. ‘I keep it on the shelf at home, and I use it for Swish's feed. The round edge is easy for me to guide into a packet.’ She traces a small oval in the air with one finger. ‘I wanted to bring it out myself before we decided who would use it or where it would rest.’"
        "Ava described her scoop and where she keeps it."
        :after #("fetch-scoop") :pattern "ask ?thing about the scoop")

      (Beat "early-detail" "early-detail" beth.id
        "Beth smiles at the memory of her empty hands. ‘When I reached for the packet, I thought I might be getting ahead of Ava. I stopped before I touched it. I felt a bit like a fool for coming early and then being afraid to begin.’ She glances at Ava. ‘I'm glad she heard me say it instead of letting me stand there.’"
        "Beth described why she stopped her first attempt."
        :after #("try-early") :pattern "ask ?thing about arriving early")

      (Beat "swish-detail" "swish-detail" ava.id
        "‘Swish is my hen,’ Ava says. ‘It likes grain, and it may hear us before we come in.’ She gives a quick smile. ‘I wanted Beth to help get the feed ready, not to guess what was happening through the door. We can take it inside when we're ready.’ Beth says she would like to hear Swish cluck."
        "Ava spoke about Swish and the feed."
        :after #("explain-return") :pattern "ask ?thing about swish")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ava.id road.id beth.id road.id}
    :props {scoop.id home.id box road.id tray road.id note box packet box}
    :local {box (Entity "feature" "the small box" #("box")
                  "A small box beside the public path.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with room for a scoop and a packet.")
            note (Entity "feature" "the invitation" #("invitation" "note")
                   "In small writing: ‘Come early. We can start when I get back.’")
            packet (Entity "feature" "the grain packet" #("packet")
                     "An open packet of grain for Swish's feed.")}
    :fixtures [scoop.id box tray note packet]
    :open-holders {box "on" tray "on"}
    :aliases {ava.id #("ava") beth.id #("beth") scoop.id #("scoop" "feed scoop")}
    :answers {"where is the scoop" scoop-place
              "where is the invitation" note-place
              "where is the grain packet" packet-place
              "what did ava mean" invitation-state
              "what happened when beth tried" early-state
              "what did beth choose" current-choice
              "what has beth done with the feed" feed-state}
    :village v))

(setv common
  #("try to start with beth"
    "what happened when beth tried"
    "where is the invitation"
    "read the invitation with beth"
    "ask ava which return she meant"
    "where is the invitation"
    "what did ava mean"
    "hear what beth wants to do"
    "where is the scoop"
    "ask ava to fetch the scoop"
    "where is the scoop"))

(setv walkthroughs
  {"hand-end"
   (+ common
      #("suggest holding the scoop to beth"
        "what did beth choose"
        "ask ava to lend beth the scoop"
        "where is the scoop"
        "what did beth choose"
        "where is the grain packet"
        "bring grain packet to beth"
        "where is the grain packet"
        "invite beth to fill the scoop"
        "what has beth done with the feed"
        "test a step beside beth"
        "finish the hand plan with beth"))
   "tray-end"
   (+ common
      #("suggest the tray to beth"
        "what did beth choose"
        "ask ava to set the scoop on the tray"
        "where is the scoop"
        "what did beth choose"
        "where is the grain packet"
        "bring grain packet to the tray"
        "where is the grain packet"
        "invite beth to fill at the tray"
        "what has beth done with the feed"
        "find tray space with beth"
        "finish the tray plan with ava"))})

(setv optional-walkthroughs
  {"hand-end"
   (+ common
      #("ask beth about the word back"
        "ask ava about the scoop"
        "ask beth about arriving early"
        "ask ava about swish"
        "suggest holding the scoop to beth"
        "ask ava to lend beth the scoop"
        "bring grain packet to beth"
        "invite beth to fill the scoop"
        "test a step beside beth"
        "finish the hand plan with beth"))
   "tray-end"
   (+ common
      #("suggest the tray to beth"
        "ask ava to set the scoop on the tray"
        "bring grain packet to the tray"
        "invite beth to fill at the tray"
        "ask beth about the word back"
        "ask ava about the scoop"
        "ask beth about arriving early"
        "ask ava about swish"
        "find tray space with beth"
        "finish the tray plan with ava"))})

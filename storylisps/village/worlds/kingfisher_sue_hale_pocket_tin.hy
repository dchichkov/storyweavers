"On Leat Road, Sue's tin meets a troublesome corner."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "sue-hale-pocket-tin")
      sue (v.fact "sue-hale")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-31-leat-road")
      road (v.one home.id "street")
      gap "tin-edge-gap"
      slat "tin-edge-slat"
      tray "tin-edge-tray"
      slip "tin-edge-slip"
      strip "tin-edge-strip"
      ribbon "tin-edge-ribbon"
      post "tin-edge-post"
      card "tin-edge-card")

(assert (and (= (tin.one "owner") sue.id)
             (= (tin.one "kept-at") home.id)
             (= (get tin.fields "slot") "shelf")))
(assert (= (tin.attribute "base") "tin"))
(assert (and (tin.allowed? "shift" sue.id)
             (tin.allowed? "lend" sue.id)))
(assert (and (= (get sue.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")
             (in beni.id (sue.targets "neighbor"))))
(assert (and (= (road.attribute "access") "open")
             (= (get home.fields "access") "family")))

(setv entry-room road.id
      anchor-facts #("sue-hale-pocket-tin" "sue-hale" "beni-saab"
                     "kingfisher-31-leat-road" "leat-road"))

(defn tin-place [w]
  (at-item w tin.id))

(defn slip-place [w]
  (cond
    (in "tuck-slip" w.story)
    "The folded slip is inside Sue's tin. Sue has the tin."
    (in "weigh-slip" w.story)
    "The slip is on the tray, covered by Sue's tin."
    (in "ease-slip" w.story)
    "The slip is on the tray; Sue has not weighted it yet."
    (in "draw-slip" w.story)
    "The slip is on the tray; Sue has not folded it yet."
    True
    "One corner of the slip shows in the gap under the slat."))

(defn wind-state [w]
  (cond
    (in "raise-ribbon" w.story)
    "Sue saw the slip lift in a gust. The ribbon also lifted when you raised it; the dry gap did not make water a good explanation."
    (in "compare-strip" w.story)
    "Sue saw the slip lift in a gust. The gap left the dry end of the strip dry, but you have not tried the ribbon yet."
    True
    "Sue saw the slip lift as the air moved. Beni wants to see whether the damp edge had a part in it."))

(defn strip-state [w]
  (cond
    (in "weigh-slip" w.story)
    "Beni has the strip. Its wet end came from his test at the curb; its other end stayed dry against the gap."
    (in "compare-strip" w.story)
    "The strip is on the tray. Its wet end came from the curb; its other end stayed dry against the gap."
    (in "damp-test" w.story)
    "Beni touched one end of the strip to the damp curb and left it at the gap."
    True
    "The strip is dry on the tray. Beni has not tried it at the curb."))

(defn slat-place [w]
  (if (in "lift-slat" w.story)
      "Beni holds the loose slat clear of the gap."
      "The loose slat is across the edge of the gap."))

(defn choice-state [w]
  (cond
    (in "weigh-slip" w.story)
    "Sue chose to leave the slip on the tray under her tin."
    (in "ease-slip" w.story)
    "Sue chose the slat. The slip is on the tray, but the tin is still in her hand."
    (in "lift-slat" w.story)
    "Sue chose the slat. Beni has lifted it, but the slip is still in the gap."
    (in "choose-slat" w.story)
    "Sue chose to lift the slat. It has not moved yet."
    (in "tuck-slip" w.story)
    "Sue chose the card and put the folded slip in her tin."
    (in "draw-slip" w.story)
    "Sue chose the card. The slip is on the tray, not yet in the tin."
    (in "choose-card" w.story)
    "Sue chose the card. The slip is still in the gap."
    True
    "Sue has not chosen how to free the slip."))

(setv story-type
  (connected-story
    "Sue and the Wind at the Slat"
    road.id
    "A cream tin clicks shut in Sue Hale's hand. A gust has carried her folded slip under a loose wooden slat at the edge of Leat Road. One corner shows, but her fingers won't reach it. Beni Saab, her neighbour, crouches by a damp patch and has an idea about what went wrong. A tray, a strip of paper and a ribbon are close by. Sue wants her slip back; Beni wants to understand the edge before anyone pulls."
    "Help Sue test the edge and choose how to free her slip."
    {"card-end" #("slip-in-tin"
                  "Sue keeps the tin in her hand, with the folded slip inside.")
     "slat-end" #("slip-under-tin"
                  "Sue's tin holds the slip on the tray, while Beni holds the loose slat.")}

    #((Beat "notice" "call-sue" sue.id
        "Sue turns her tin in her hand. ‘It was only open for a moment,’ she says. ‘The slip lifted before I could catch it.’ She points to a pale corner under the slat. Beni crouches beside her, his boots on the paving. The corner is too far in for Sue's fingers. She asks you to come close enough to see, not to pull it yet."
        "Sue showed you the slip caught under the slat."
        :pattern "call ?thing over the gap")

      (Beat "edge" "trace-edge" beni.id
        "You crouch beside Beni. A shallow gap runs under the loose slat; the visible corner lies beyond its near edge. The curb beside it is damp, though the paving at your knees is dry. ‘See that dark edge?’ Beni says. ‘I thought it was dry from up there.’ Sue holds her tin and watches you both. No one can get a finger around the slip."
        "You saw the wet curb and the distant corner."
        :after #("notice")
        :pattern "trace the edge with ?thing")

      (Beat "damp-test" "try-damp" beni.id
        "‘Water did it,’ Beni says. He takes the paper strip from the tray, touches one end to the dark curb and slides it into the gap beside the slip. The touched end goes dark at once. ‘There. The wet edge caught it.’ Sue bends to see. ‘Did it, though? You touched the water first.’ Beni stops, with his hand still over the gap."
        "Beni wet one end of the strip and put it in the gap."
        :after #("edge")
        :reveal #(#(strip gap))
        :pattern "try the damp edge with ?thing")

      (Beat "compare-strip" "compare-strip" sue.id
        "You draw out the strip and press its untouched end against the wood inside the gap. It stays pale. The other end is wet where Beni touched the curb. You lay the strip on the tray, keeping the ends apart. Beni rubs his chin. ‘I made that wet mark myself. The water was beside the gap, not where the slip landed.’"
        "The gap left the dry end dry; Beni's curb test made the wet end."
        :after #("damp-test")
        :reveal #(#(strip tray))
        :pattern "compare the strip with ?thing")

      (Beat "raise-ribbon" "raise-ribbon" beni.id
        "You lift the ribbon from the tray and tie it to the little post beside the paving. Its free end hangs for a breath, then flicks out as air passes the slat. Sue smiles. ‘That's how the slip went, only quicker.’ Beni watches the ribbon settle. The test shows air moving here now; Sue's account is the sight of the earlier gust."
        "The ribbon moved in the air; Sue had seen the earlier gust."
        :after #("compare-strip")
        :reveal #(#(ribbon post))
        :pattern "raise the ribbon with ?thing")

      (Beat "offer-card" "offer-card" beni.id
        "Beni takes a smooth card from his pocket and lays it on the tray. ‘You can use this if Sue wants the slip drawn out. The card will reach farther than a finger.’ He points to the slat. ‘Or I can lift that loose piece and leave the gap open.’ Sue studies both. The slip has not moved, and neither plan needs the tin yet."
        "Beni offered his card and pointed out the loose slat."
        :after #("raise-ribbon")
        :reveal #(#(card tray))
        :pattern "offer the card with ?thing")

      (Beat "plan" "weigh-choices" sue.id
        "Sue holds the tin against her coat while she considers. ‘With the card, we can draw the slip out and fold it into my tin. With the slat up, we can ease it onto the tray and use the tin to hold it there while I read.’ Beni waits for her answer. The two plans begin differently; for now the slat and slip stay where they are."
        "Sue set out two ways to free and keep the slip."
        :after #("offer-card")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-card" "choose-card" sue.id
        "‘The card, please,’ Sue says. ‘I want the slip folded inside my tin. I can read it when I get home.’ Beni points to the smooth edge of the card, then moves his hand away from the gap. Sue keeps the tin closed in her hand. The slip still shows under the slat; choosing the card has not pulled it free."
        "Sue chose the card; the slip remains in the gap."
        :after #("plan") :group "slip-choice"
        :pattern "choose the card with ?thing")

      (Beat "draw-slip" "draw-slip" beni.id
        "You slide Beni's card along the paving and under the showing corner. Beni watches from the side. ‘A little farther. Now bring it back slowly.’ The slip moves with the card until Sue can lift it clear; she lays it on the tray. Its edge has a small crease, but the writing is still there. The slat has not moved."
        "The card brought the slip from the gap to the tray."
        :after #("choose-card") :carry #(card)
        :reveal #(#(slip tray))
        :pattern "draw the slip with ?thing")

      (Beat "fold-slip" "fold-slip" sue.id
        "Sue smooths the crease with one fingertip, then folds the slip along its old line. She turns it once more so it will fit without being pressed against the seam of the tin. ‘That will do,’ she says. ‘I don't need a perfect fold.’ The folded slip stays on the tray while she brings the tin closer in her other hand."
        "Sue folded the slip on the tray."
        :after #("draw-slip")
        :pattern "fold the slip with ?thing")

      (Beat "tuck-slip" "tuck-slip" sue.id
        "Sue opens her cream tin and sets the folded slip inside. The little lid closes with a soft click. She keeps the tin in her own hand, and the tray is clear of the slip. Beni looks at the card you used. ‘It reached the corner without our having to lift the wood.’ Sue gives the tin a small, pleased tap."
        "Sue put the folded slip inside the tin she holds."
        :after #("fold-slip")
        :reveal #(#(slip tin.id))
        :pattern "tuck the slip with ?thing")

      (Beat "card-end" "finish-card" sue.id
        "Sue slips the tin into her hand again after tapping it, ready to carry it home. ‘I'll read it there, with a cup of tea,’ she says. Beni stands and brushes his knees. The ribbon still moves on the post, and his card is in your hand. He grins at the damp curb. ‘Next time I'll check what I touched first.’"
        "Sue carries her tin with the slip inside."
        :after #("tuck-slip")
        :pattern "finish the card plan with ?thing")

      (Beat "choose-slat" "choose-slat" sue.id
        "‘Lift the slat,’ Sue says. ‘I'd like the slip on the tray so I can read it here. My tin can hold it while I settle my glasses.’ Beni puts his hand near the loose wood but waits. Sue still holds the tin, and the slip remains in the gap. She points to the open side where she wants it brought out."
        "Sue chose to lift the slat; nothing has moved yet."
        :after #("plan") :group "slip-choice"
        :pattern "choose the slat with ?thing")

      (Beat "lift-slat" "lift-slat" beni.id
        "Beni takes the loose slat at both ends and lifts it clear. Grit falls from its underside with a dry patter. He holds the wood against his knee instead of setting it on the slip. Now the folded corner and a longer edge can be reached from above. Sue leans forward, tin in hand, and asks you to ease the paper out."
        "Beni lifted and holds the slat; the slip is exposed."
        :after #("choose-slat")
        :reveal #(#(slat beni.id))
        :pattern "lift the slat with ?thing")

      (Beat "ease-slip" "ease-slip" sue.id
        "With the slat out of the way, you lift the slip by its long edge and lay it flat on the tray. Sue steadies the tray with one hand. A line of grit has marked the paper, but the writing shows. Beni keeps the slat against his knee. The ribbon flicks again, and the near corner of the slip begins to lift."
        "You moved the slip from the gap to the tray."
        :after #("lift-slat")
        :reveal #(#(slip tray))
        :pattern "ease the slip with ?thing")

      (Beat "weigh-slip" "weigh-slip" sue.id
        "Sue places her closed tin across the middle of the slip. The corner settles against the tray. Beni picks up his card and the test strip to leave room; he keeps the slat against his knee. ‘There,’ Sue says, reaching for her glasses. The tin covers most of the writing now, but she can lift it herself when she is ready to read."
        "Sue weighted the slip with her tin; Beni took the card and strip."
        :after #("ease-slip")
        :reveal #(#(tin.id tray) #(card beni.id) #(strip beni.id))
        :pattern "weigh the slip with ?thing")

      (Beat "slat-end" "finish-slat" sue.id
        "Sue settles beside the tray and takes out her glasses. ‘I can read here without the paper going for another walk,’ she says. The cream tin rests over the slip, ready for her to lift. Beni holds the slat and looks at the open gap. ‘I'll keep this clear while you read.’ The ribbon gives one last flick beside them."
        "Sue has the slip under her tin on the tray."
        :after #("weigh-slip")
        :pattern "finish the slat plan with ?thing")

      (Beat "about-slip" "hear-slip" sue.id
        "‘It's a note I want to read again,’ Sue says. ‘I don't need to read it aloud to prove it's mine.’ She smiles at the thought of the slip taking a walk without her. ‘I'd rather have the whole thing than just the corner I can see.’ She leaves you to watch the edge while she thinks about what she wants to do."
        "Sue explained why the slip matters to her."
        :after #("notice")
        :pattern "hear about the note from ?thing")

      (Beat "about-work" "hear-work" beni.id
        "Beni holds his hands apart as if showing the edge of a board. ‘In boat work, a piece can look close and still be out of reach. I try to see what lies under it before I pull.’ He smiles at Sue. ‘That doesn't mean I know every bit of wood on this road.’ His low voice is nearly lost under a passing set of footsteps."
        "Beni described how he thinks about a hidden edge."
        :after #("edge")
        :pattern "hear about edges from ?thing")

      (Beat "about-tin" "hear-tin" sue.id
        "Sue describes her small oval tin: cream, with a plain face and a rounded edge. ‘I keep it on a shelf at home when I'm not using it. I brought it out today because it fits my hand.’ She likes the firm grip, though the light tin won't make a good hand for reaching under wood. She gives you a quick smile."
        "Sue described her tin and its usual shelf."
        :after #("notice")
        :pattern "hear about the tin from ?thing")

      (Beat "about-mistake" "hear-mistake" beni.id
        "‘I saw the dark end and made the answer too quickly,’ Beni says. ‘You and Sue made me separate what the curb did from what the gap did.’ He holds up a finger, then laughs. ‘A wet mark can tell you something, but only if you know how it got there.’ He glances toward the ribbon, interested in its next movement."
        "Beni explained the mistake in his wet-edge test."
        :after #("compare-strip")
        :pattern "hear about the test from ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sue.id road.id beni.id road.id}
    :props {tin.id sue.id
            gap road.id
            slat road.id
            tray road.id
            slip gap
            strip tray
            ribbon tray
            post road.id
            card beni.id}
    :local {gap (Entity "feature" "the narrow gap" #("gap")
                  "A shallow gap at the edge of the paving.")
            slat (Entity "feature" "the loose slat" #("slat")
                   "A loose wooden slat from the edge of the paving.")
            tray (Entity "feature" "the small tray" #("tray")
                   "A shallow tray beside the public path.")
            slip (Entity "feature" "the folded slip" #("slip")
                   "Sue's slip of paper, with writing on it.")
            strip (Entity "feature" "the test strip" #("strip")
                    "A strip of paper for trying the edge.")
            ribbon (Entity "feature" "the wind ribbon" #("ribbon")
                     "A light ribbon that can show moving air.")
            post (Entity "feature" "the little post" #("post")
                   "A little post beside the paving.")
            card (Entity "item" "the smooth card" #("card")
                   "Beni's smooth card has a straight edge.")}
    :fixtures [tin.id gap slat tray slip strip ribbon post]
    :open-holders {gap "in" tray "on" post "on"}
    :holder-covers {tray tin.id}
    :aliases {sue.id #("sue") beni.id #("beni") tin.id #("tin")}
    :answers {"where is sues tin" tin-place
              "where is the slip" slip-place
              "what moved the slip" wind-state
              "what happened to the strip" strip-state
              "where is the slat" slat-place
              "what has sue chosen" choice-state}
    :village v))

(setv common
  #("call sue over the gap"
    "trace the edge with beni"
    "try the damp edge with beni"
    "compare the strip with sue"
    "raise the ribbon with beni"
    "offer the card with beni"
    "weigh the choices with sue"))

(setv card-route
  #("choose the card with sue"
    "take card"
    "draw the slip with beni"
    "fold the slip with sue"
    "tuck the slip with sue"
    "finish the card plan with sue"))

(setv slat-route
  #("choose the slat with sue"
    "lift the slat with beni"
    "ease the slip with sue"
    "weigh the slip with sue"
    "finish the slat plan with sue"))

(setv walkthroughs
  {"card-end" (+ common card-route)
   "slat-end" (+ common slat-route)})

(setv optional-walkthroughs
  {"card-end"
   (+ common
      #("hear about the note from sue"
        "hear about edges from beni"
        "hear about the tin from sue"
        "hear about the test from beni")
      card-route)
   "slat-end"
   (+ common
      #("hear about the tin from sue"
        "hear about the test from beni")
      slat-route)})

"Jay's satchel carries a seed packet across a wet strip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "jay-north-satchel")
      jay (v.fact "jay-north")
      mika (v.fact "mika-north")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      road (v.fact "nettle-end"))

(assert (and (= (satchel.one "owner") jay.id)
             (satchel.allowed? "lend" jay.id)
             (satchel.allowed? "shift" jay.id)))
(assert (and (= (get jay.fields "pronouns") "they")
             (= (get mika.fields "pronouns") "they")
             (= (get zaki.fields "pronouns") "he")))
(assert (in mika.id (zaki.targets "neighbor")))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "size") "small")))

(setv entry-room road.id
      anchor-facts #("jay-north-satchel" "jay-north" "mika-north"
                     "zaki-ames" "coppermead-27-nettle-end" "nettle-end")
      packet "jay-puddle-seed-packet"
      curb "jay-puddle-curb"
      near-tray "jay-puddle-near-tray"
      far-tray "jay-puddle-far-tray"
      wet-strip "jay-puddle-wet-strip"
      slat "jay-puddle-slat")

(defn packet-place [w]
  (at-item w packet))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn packet-history [w]
  (if (in "packet-slip" w.story)
    (+ "Earlier, the packet slipped onto the curb and its bottom edge got damp. "
       (packet-place w))
    (+ "The packet has not slipped. " (packet-place w))))

(defn loan-state [w]
  (cond
    (in "return-satchel" w.story)
      (+ "Jay lent the satchel for this packet, and it has been returned to them. "
         (satchel-place w))
    (in "lend-satchel" w.story)
      (+ "Jay lent the satchel for carrying this packet. " (satchel-place w))
    True
      (+ "Jay has not lent the satchel. " (satchel-place w))))

(defn route-state [w]
  (cond
    (in "stones-end" w.story)
      "The visitor used the stones. Mika took the packet, and Jay got their satchel back."
    (in "round-end" w.story)
      "Jay went around the wet strip. The packet was left on the far tray."
    (in "choose-stones" w.story)
      "The stones were chosen. The choice itself did not move the satchel."
    (in "choose-round" w.story)
      "The longer way around was chosen. The choice itself did not move the satchel."
    True
      "No route has been chosen."))

(defn slat-state [w]
  (if (in "test-span" w.story)
    (+ "The slat did not reach across the wet strip. " (at-item w slat))
    (+ "The span has not been tested with the slat. " (at-item w slat))))

(defn seed-purpose [w]
  "Zaki brought the small packet of seeds for his neighbor Mika.")

(setv story-type
 (connected-story
  "Jay and the Wet Strip"
  road.id
  "A paper packet flaps in Zaki's hand on Nettle End. A strip of water runs across the paving between him and Mika, who waits beside a dry tray. Jay stands near Zaki with their gray satchel. ‘Catch the corner!’ Zaki calls as the packet begins to slip."
  "Help Zaki get the packet across the wet strip for Mika."
  {"stones-end" #("packet-in-hand"
                   "Mika has the packet. Jay holds their satchel again.")
   "round-end" #("packet-on-tray"
                  "The packet and Jay's satchel are on the far tray.")}

  #((Beat "packet-slip" "help-packet" zaki.id
     "You reach for the packet, but Zaki turns it to give you a better grip. The loose corner slips between your fingers. The packet lands on the curb, with one edge in the water. ‘Oh, no. I thought the fold was on the other side,’ he says. He catches the top before the whole packet can slide into the strip."
     "Zaki's packet slipped onto the curb and got a damp edge."
     :reveal #(#(packet curb))
     :pattern "help ?thing with the packet")

    (Beat "notice-water" "study-water" mika.id
     "Mika bends to look from the far side. ‘The paper is taking up water at the bottom,’ they say. The wet strip runs from the curb across a wide patch of paving. Two raised stones show above it, but there is a longer dry way around as well. Mika has a tray on their side; Zaki has another near him."
     "Mika noticed the damp edge and the two ways across."
     :after #("packet-slip")
     :pattern "study the wet strip with ?thing")

    (Beat "test-span" "test-span" slat
     "A short wooden board lies beside the curb. You slide it out over the water, hoping it will reach the far side. Its end dips with a soft plip, well short of the other edge. Jay leans over to see. ‘That's not a bridge,’ they say, with a quick smile. You leave the board where its wet end rests."
     "The board was tested and left with one end in the water."
     :after #("notice-water")
     :reveal #(#(slat wet-strip))
     :pattern "test the span with ?thing")

    (Beat "save-packet" "save-packet" zaki.id
     "Zaki lifts the packet by its dry top and sets it on the near tray. Its bottom has a dark, damp line, but the fold is still closed. ‘I was in a great hurry to pass it over,’ he says. He tilts the tray toward you, away from the water, so you can see the little seeds through a gap in the fold."
     "Zaki lifted the packet from the curb onto the near tray."
     :after #("test-span")
     :reveal #(#(packet near-tray))
     :pattern "save the packet with ?thing")

    (Beat "lend-satchel" "borrow-satchel" jay.id
     "Jay opens their gray cloth satchel. ‘It's small, but the packet will fit. You can borrow it to get the seeds to Mika,’ they say. They pass it to you by its firm grip. The inside is dry. Jay asks you to keep the damp edge of the packet clear of the fold while putting it in, so the seeds stay together."
     "Jay lent the satchel to the visitor for the packet."
     :after #("save-packet")
     :reveal #(#(satchel.id "pack"))
     :pattern "borrow the satchel from ?thing")

    (Beat "load-packet" "load-packet" zaki.id
     "Zaki holds the near tray steady while you lift the packet by its dry top. You set it inside Jay's satchel with the damp edge down and the folded opening up. There is enough room for it to stand without being crushed. ‘That's better than my hand,’ Zaki says. He lets go of the tray and looks across at Mika."
     "The visitor put Zaki's packet inside Jay's satchel."
     :after #("lend-satchel")
     :carry #(satchel.id)
     :reveal #(#(packet satchel.id))
     :pattern "load the packet with ?thing")

    (Beat "compare-routes" "weigh-routes" mika.id
     "Mika points to the two raised stones. ‘You could carry it over those and set it on my tray.’ Jay points along the dry paving. ‘Or I could take my satchel around the end and bring it to the tray myself.’ Zaki likes the short way, but he leaves the choice to you and Jay. Neither route has moved the packet yet."
     "Mika and Jay offered two routes for the loaded satchel."
     :after #("load-packet")
     :pattern "weigh the routes with ?thing")

    (Beat "choose-stones" "choose-stones" mika.id
     "You choose the raised stones. Mika shifts back from the far edge to leave room for you to step onto the paving. ‘I'll wait by the tray,’ they say. Jay watches the satchel in your hand and asks you to keep the opening up. You have not stepped across or moved the packet by making the choice."
     "The visitor chose the stones; the loaded satchel has not moved."
     :after #("compare-routes")
     :carry #(satchel.id)
     :group "route-choice"
     :pattern "choose the stones with ?thing")

    (Beat "cross-stones" "cross-stones" mika.id
     "You step onto the first raised stone, then the second. Water shines between them, but the tops hold your boots clear. Mika steadies the far tray as you step off and set Jay's satchel on it, opening upward. Zaki lets out a breath from the other side. The packet is still inside; Mika has not taken it out."
     "The visitor carried the loaded satchel over the stones to the far tray."
     :after #("choose-stones")
     :carry #(satchel.id)
     :reveal #(#(satchel.id far-tray))
     :pattern "cross the stones to ?thing")

    (Beat "give-packet" "give-packet" mika.id
     "You open the satchel on the far tray and lift out the packet by its dry fold. Mika takes it in both hands, keeping the dark edge below the seeds. ‘I can open it over the tray later,’ they say. A little water shines on one corner of the paper, but none of the seeds has fallen onto the paving."
     "Mika took the packet from the satchel."
     :after #("cross-stones")
     :reveal #(#(packet mika.id))
     :pattern "pass the packet to ?thing")

    (Beat "return-satchel" "return-satchel" jay.id
     "Jay has come around the end of the wet strip while you crossed the stones. You pass them the empty satchel from the tray. They look inside, then close it with a small tap. ‘It carried a packet, not just my things,’ they say. Zaki grins at them from the other side and steps back from the damp curb."
     "The visitor returned the empty satchel to Jay."
     :after #("give-packet")
     :reveal #(#(satchel.id jay.id))
     :pattern "return the satchel to ?thing")

    (Beat "stones-end" "finish-stones" mika.id
     "Mika holds the packet over the tray and feels the damp edge with one fingertip. ‘I'll let this part dry before I open it,’ they say. Zaki calls, ‘I won't turn the fold next time someone reaches for it.’ Jay lifts their satchel by its grip, pleased that it helped without needing to be left behind."
     "Mika kept the packet; Jay kept their returned satchel."
     :after #("return-satchel")
     :pattern "finish the stone crossing with ?thing")

    (Beat "choose-round" "choose-round" jay.id
     "You choose Jay's longer dry route. Jay looks toward the end of the wet strip and nods. ‘I can take it around and leave it by Mika's tray,’ they say. Zaki moves aside to give them room. You still have the loaded satchel; Jay has offered to carry it but has not yet taken it from you."
     "Jay's dry route was chosen; the loaded satchel has not moved."
     :after #("compare-routes")
     :carry #(satchel.id)
     :group "route-choice"
     :pattern "choose the dry way with ?thing")

    (Beat "give-satchel" "give-satchel" jay.id
     "You pass the loaded satchel to Jay. They take its firm grip and hold the opening up, with the packet still inside. ‘I'll go around, not through,’ they say. The cloth brushes their coat as they turn toward the dry paving. Mika waits at the far tray, and Zaki watches Jay rather than reaching across the water again."
     "The visitor gave Jay the loaded satchel."
     :after #("choose-round")
     :carry #(satchel.id)
     :reveal #(#(satchel.id jay.id))
     :pattern "hand the loaded satchel to ?thing")

    (Beat "round-water" "round-water" jay.id
     "Jay walks around the end of the wet strip, taking the longer line of dry paving. They arrive beside Mika and lower the satchel onto the far tray. Its opening stays up; the seed packet is still inside. ‘A few more steps,’ Jay says, ‘but I didn't have to balance on anything.’ Mika smiles and makes room at the tray."
     "Jay carried the loaded satchel around and set it on the far tray."
     :after #("give-satchel")
     :reveal #(#(satchel.id far-tray))
     :pattern "follow the dry way with ?thing")

    (Beat "unload-packet" "unload-packet" jay.id
     "You open the satchel on the far tray. Jay holds its side while you lift out the packet and set it beside the bag, damp edge down. Mika can see the folded top without handling the wet paper. ‘Leave it there a little,’ they say. Jay agrees to leave the satchel on the tray while the packet dries."
     "The visitor set the packet beside the satchel on the far tray."
     :after #("round-water")
     :reveal #(#(packet far-tray))
     :pattern "unload the packet with ?thing")

    (Beat "round-end" "finish-round" mika.id
     "Mika draws the tray a little farther from the wet edge, leaving the packet beside Jay's satchel. The paper can dry while everyone stands and talks. ‘I can wait for the seeds,’ they tell Zaki. Jay points back along the route they took. ‘I liked having both feet on the paving,’ they say. Zaki laughs and looks at the stones."
     "Mika left the packet and satchel together on the far tray."
     :after #("unload-packet")
     :pattern "finish the dry route with ?thing")

    (Beat "seed-story" "ask-seeds" zaki.id
     "‘They're for Mika,’ Zaki says. ‘I thought they might like some seeds, and I brought a small packet so they could choose where to plant them.’ He rubs a damp finger against his coat. ‘I was watching the water and not the fold. You saw what happened when I turned the packet instead of giving you a proper grip.’"
     "Zaki explained why he brought the seeds and recalled the slip."
     :after #("packet-slip")
     :pattern "ask ?thing about the seeds")

    (Beat "slat-story" "ask-slat" mika.id
     "Mika looks toward the board. ‘From here I thought it might reach across the wet strip,’ they say. ‘When you tried it, the end went straight into the water. I couldn't tell how short it was just by looking.’ They point to the raised stones and then to the dry paving beyond the end of the strip, two very different ways around the gap."
     "Mika described what the board test showed."
     :after #("test-span")
     :pattern "ask ?thing about the slat")

    (Beat "loan-story" "ask-loan" jay.id
     "‘I said you could borrow it for the packet,’ Jay says. ‘It's light, and the cloth has a little room around the paper. I didn't think of it as a way to help with seeds until the packet fell.’ They smile at Zaki. ‘You don't have to fit a whole tray inside it. One small packet is enough.’"
     "Jay explained their offer of the satchel for the packet."
     :after #("lend-satchel")
     :pattern "ask ?thing about the loan")

    (Beat "fall-story" "recall-fall" zaki.id
     "Zaki holds out his hands to show how he had held the packet earlier. ‘I thought the fold was here,’ he says, pointing to the wrong side. ‘When I turned it, the corner slipped. I saw the bottom touch the water before I caught the top.’ He lowers his hands. ‘Next time I'll look at the fold before I offer it.’"
     "Zaki described the mistake he saw at the curb."
     :after #("packet-slip")
     :pattern "recall the fall with ?thing"))

  :rooms [road.id home.id]
  :closed [home.id]
  :cast {jay.id road.id mika.id road.id zaki.id road.id}
  :props {satchel.id jay.id
          packet zaki.id
          curb road.id
          near-tray road.id
          far-tray road.id
          wet-strip road.id
          slat curb}
  :local {packet (Entity "feature" "the seed packet" #("packet")
                   "A small folded paper packet for Mika's seeds.")
          curb (Entity "feature" "the curb edge" #("curb")
                 "The curb edge runs along the wet strip.")
          near-tray (Entity "feature" "the near tray" #("near tray")
                      "A dry tray on Zaki's side of the wet strip.")
          far-tray (Entity "feature" "the far tray" #("far tray")
                     "A dry tray on Mika's side of the wet strip.")
          wet-strip (Entity "feature" "the wet strip" #("wet strip" "water")
                      "Water crosses a patch of paving; raised stones and a longer dry way lead past it.")
          slat (Entity "feature" "the wooden slat" #("slat")
                 "A short wooden board.")
          }
  :fixtures [packet curb near-tray far-tray wet-strip slat]
  :open-holders {curb "on" near-tray "on" far-tray "on"
                 wet-strip "on" satchel.id "in"}
  :aliases {jay.id #("jay") mika.id #("mika") zaki.id #("zaki")
            satchel.id #("satchel")}
  :answers {"where is the packet" packet-place
            "where is the satchel" satchel-place
            "what happened to the packet" packet-history
            "what did jay lend" loan-state
            "which route was chosen" route-state
            "what happened to the slat" slat-state
            "who are the seeds for" seed-purpose}
  :village v))

(setv common
 #("help zaki with the packet"
   "study the wet strip with mika"
   "test the span with slat"
   "save the packet with zaki"
   "borrow the satchel from jay"
   "load the packet with zaki"
   "weigh the routes with mika"))

(setv walkthroughs
 {"stones-end"
   (+ common #("choose the stones with mika"
               "cross the stones to mika"
               "pass the packet to mika"
               "return the satchel to jay"
               "finish the stone crossing with mika"))
  "round-end"
   (+ common #("choose the dry way with jay"
               "hand the loaded satchel to jay"
               "follow the dry way with jay"
               "unload the packet with jay"
               "finish the dry route with mika"))})

(setv optional-walkthroughs
 {"stones-end"
   (+ common #("ask zaki about the seeds"
               "ask mika about the slat"
               "choose the stones with mika"
               "cross the stones to mika"
               "pass the packet to mika"
               "return the satchel to jay"
               "ask jay about the loan"
               "recall the fall with zaki"
               "finish the stone crossing with mika"))
  "round-end"
   (+ common #("recall the fall with zaki"
               "choose the dry way with jay"
               "hand the loaded satchel to jay"
               "follow the dry way with jay"
               "unload the packet with jay"
               "ask zaki about the seeds"
               "ask jay about the loan"
               "ask mika about the slat"
               "finish the dry route with mika"))})

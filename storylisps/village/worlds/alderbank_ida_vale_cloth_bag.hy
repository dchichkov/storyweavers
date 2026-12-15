"Ida's bag is due back while Mei still has packets to carry."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "ida-vale-cloth-bag")
      ida (v.fact "ida-vale")
      mei (v.fact "mei-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane"))

(assert (and (= (bag.one "owner") ida.id)
             (= (bag.one "kept-at") home.id)))
(assert (and (bag.allowed? "lend" ida.id)
             (bag.allowed? "shift" ida.id)
             (bag.allowed? "take" ida.id)))
(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (get ida.fields "pronouns") "she")
             (= (get mei.fields "pronouns") "she")))
(assert (and (= (home.one "street") lane.id)
             (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")
             (in "alder-close" (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("ida-vale-cloth-bag" "ida-vale" "mei-vale"
                     "four-wren-lane" "wren-lane")
      tray "vale-packets-tray"
      patch "vale-packets-patch"
      drain "vale-packets-drain"
      red "vale-packets-red"
      white "vale-packets-white"
      beans "vale-packets-beans"
      lost "vale-packets-lost-bean")

(defn bag-place [w]
  (at-item w bag.id))

(defn red-place [w]
  (at-item w red))

(defn white-place [w]
  (at-item w white))

(defn loan-state [w]
  (cond
    (in "park-bag" w.story)
    "Ida agreed to wait for her bag. She has placed it on the tray for Mei to use."
    (in "return-bag" w.story)
    "Ida has her bag back for the shop."
    (in "choose-wait" w.story)
    "Ida is willing to wait, but she has not placed the bag on the tray yet."
    (in "choose-return" w.story)
    "Mei has chosen to return the bag. Ida has not taken it back yet."
    (in "compare-plans" w.story)
    "Ida has offered Mei a choice: return the bag now, or ask her to wait."
    True
    "Ida lent Mei the bag for the packets. She has not agreed to a longer loan."))

(defn packet-state [w]
  (cond
    (in "fold-red" w.story)
    "The red packet was torn when it fell. Its edge is folded; one bean is still below the drain bars."
    (in "gather-beans" w.story)
    "The red packet was torn. The bean seeds that could be reached are on the tray; one remains below the drain bars."
    (in "spill-beans" w.story)
    "The red packet was torn on the ground. Bean seeds fell out, and one rolled below the drain bars."
    (in "load-red" w.story)
    "The red packet is whole and in the bag."
    (in "recover-packet" w.story)
    "The red packet fell in the first test and was brought back to the tray. It is whole."
    (in "test-stack" w.story)
    "The red packet fell in the first test. It is whole and on the clear patch."
    (in "catch-packet" w.story)
    "The red packet is whole and on the tray."
    True
    "Mei is holding the red packet by its edge."))

(defn beans-state [w]
  (if (in "spill-beans" w.story)
    (+ (at-item w beans) " " (at-item w lost))
    "The bean seeds are in the red packet; none have fallen out."))

(defn tray-state [w]
  (setv bag-position (.get w.positions bag.id)
        red-position (.get w.positions red)
        white-position (.get w.positions white))
  (+ "The tray is on Wren Lane. "
     (if (= bag-position tray)
       "Ida's bag is on it. "
       "Ida's bag is not on it. ")
     (if (= red-position tray)
       "The red packet is on the tray. "
       (if (= red-position bag.id)
         "The red packet is in the bag. "
         "The red packet is not on the tray. "))
     (if (= white-position tray)
       "The white packet is on the tray."
       (if (= white-position bag.id)
         "The white packet is in the bag."
         "The white packet is not on the tray."))))

(setv story-type
  (connected-story
    "The Bean Below the Bars"
    lane.id
    "A red packet slips from Mei's fingers as a small gray cloth bag swings against her knee. She catches one corner, but the packet opens a little at the top. A white packet waits on a shallow tray beside her. Ida is coming down Wren Lane with her hand out: she lent Mei the bag, and now she needs it for the shop."
    "Help Mei deal with the packets and Ida's bag before Ida goes to the shop."
    {"return-end" #("bag-returned" "Ida has her bag. The packets and the bean seeds Mei could reach are on the tray; one bean remains below the drain bars.")
     "wait-end" #("loan-extended" "Ida will go to the shop later. Both whole packets are in the bag on the tray.")}
    #(
      (Beat "catch-packet" "catch-packet" mei.id
        "You hold the tray steady while Mei lowers the red packet onto it. The open edge stops shaking. ‘I nearly had bean seeds all over the lane,’ she says, and presses the fold shut with one finger. The white packet is already on the tray. Ida waits beside you, watching Mei's hands rather than reaching for the bag."
        "Mei set the red packet on the tray."
        :reveal #(#(red tray))
        :pattern "steady the packet with ?thing")

      (Beat "test-stack" "test-stack" mei.id
        "Mei sets the white packet on the red one and says, ‘They'll stay together if you lift both corners.’ You try. The lower packet slides out before the stack clears the tray and lands on the clear patch. Its fold holds; no bean seeds escape. Mei lets out a breath. ‘All right. I was wrong about those corners.’"
        "The first stack slipped; the red packet fell whole."
        :after #("catch-packet")
        :reveal #(#(red patch))
        :pattern "test the stack with ?thing")

      (Beat "recover-packet" "recover-packet" mei.id
        "You pick up the red packet from the clear patch and set it beside the white one. Mei checks the fold without opening it. ‘Still shut,’ she says. The two packets lie flat again, and the patch is clear. Ida gives the tray a little room with her boot. No one has moved the cloth bag."
        "The whole red packet is back on the tray."
        :after #("test-stack")
        :reveal #(#(red tray))
        :pattern "recover the packet with ?thing")

      (Beat "hear-time" "hear-time" ida.id
        "Ida touches the gray bag lightly. ‘I said Mei could use it for the packets. I didn't know the sorting would take this long. I need a bag for the shop, and I meant to leave now.’ Mei looks at the two packets. ‘I haven't finished with them.’ Ida nods, but keeps her hand where Mei can see it."
        "Ida needs her bag for the shop now."
        :after #("recover-packet")
        :pattern "hear the time from ?thing")

      (Beat "try-tray" "try-tray" mei.id
        "You lift one edge of the shallow tray. It bends, then moves back to almost flat when you let go. Mei puts her finger on the corner. ‘It'll hold them while we work, but I wouldn't carry it by one end.’ Together you turn the packets so neither edge hangs over. The tray stays on the lane, with both packets on it."
        "The tray can hold the packets while it rests."
        :after #("hear-time")
        :pattern "test the tray with ?thing")

      (Beat "compare-plans" "compare-plans" ida.id
        "Ida looks from the tray to Mei. ‘You can give the bag back now and find another way to carry those. Or you can ask me to wait while you finish.’ Mei taps the red packet. ‘The tray might work if I take my time.’ Ida says waiting would make her shop trip later. Neither plan has moved the bag."
        "Ida offered a return now or a longer loan."
        :after #("try-tray")
        :pattern "weigh the plans with ?thing")

      (Beat "choose-return" "choose-return" mei.id
        "Mei looks along the lane, then nods to Ida. ‘Take it back. I'll use the tray and go slowly.’ Ida holds out her hand, but Mei keeps the bag for one more moment while you make room beside the packets. The red and white packets remain on the tray. Choosing to return the bag has not returned it yet."
        "Mei chose to return the bag now."
        :after #("compare-plans")
        :group "bag-plan"
        :pattern "choose the tray with ?thing")

      (Beat "return-bag" "return-bag" ida.id
        "Ida takes her cloth bag from Mei and closes her hand around its firm grip. The gray cloth brushes her coat. ‘Thank you. I'll wait a moment while you get started,’ she says. Mei places both hands near the tray, ready to help you lift the packets. Ida has the bag now; neither packet went into it."
        "Ida took back her bag."
        :after #("choose-return")
        :reveal #(#(bag.id ida.id))
        :pattern "return the bag to ?thing")

      (Beat "spill-beans" "spill-beans" mei.id
        "You lift the red packet while Mei steadies the tray. Its folded edge catches on the white packet; the paper tears, and the red packet drops onto the patch. Bean seeds scatter with a dry patter. Mei crouches, but one bean rolls between the drain bars before she can reach it. ‘Oh, no. I thought that edge was free.’"
        "The red packet was torn; one bean rolled below the bars."
        :after #("return-bag")
        :reveal #(#(red patch) #(beans patch) #(lost drain))
        :pattern "lift the packets with ?thing")

      (Beat "gather-beans" "gather-beans" mei.id
        "You and Mei gather the bean seeds from the patch and set them on the tray beside the white packet. Mei lifts the torn red packet onto the tray too. The bean below the bars is still visible, but her fingers cannot reach it. She sits back on her heels. ‘These didn't follow it, anyway,’ she says."
        "The reachable bean seeds and torn packet are on the tray."
        :after #("spill-beans")
        :reveal #(#(red tray) #(beans tray))
        :pattern "gather the beans with ?thing")

      (Beat "fold-red" "fold-red" mei.id
        "Mei folds the torn edge of the red packet inward, leaving the bean seeds you gathered beside it rather than pretending the paper is whole. You hold the tray while she presses the fold flat. ‘I'll need another packet for these,’ she says. The white packet has stayed shut. The bean under the drain bars has not come back."
        "Mei folded the torn packet but needs another."
        :after #("gather-beans")
        :pattern "fold the torn edge with ?thing")

      (Beat "return-end" "return-end" ida.id
        "Ida draws her bag close and looks down at the bean beneath the bars. ‘I'm sorry that happened,’ she says. Mei shakes her head. ‘You needed your bag. I can find another packet for the bean seeds on the tray.’ Ida starts toward the shop. Mei stays by the tray, keeping the torn paper and the loose bean seeds together."
        "Ida leaves with her bag; Mei keeps the reachable bean seeds."
        :after #("fold-red")
        :pattern "send off ?thing for the shop")

      (Beat "choose-wait" "choose-wait" ida.id
        "You ask Ida whether the shop can wait. She looks toward the end of the lane, then back at Mei. ‘Yes. Not all afternoon, though. Finish putting them together, and I'll go after that.’ Mei smiles. Ida has agreed to a longer loan, but the bag is still with Mei; the packets are still on the tray."
        "Ida agreed to wait for the bag."
        :after #("compare-plans")
        :group "bag-plan"
        :pattern "ask ?thing for more time")

      (Beat "park-bag" "park-bag" ida.id
        "Ida takes the bag from Mei and places it open on the tray beside the packets. The gray cloth settles against the edge without covering either one. ‘There. Put them in one at a time,’ she says. Mei rests a finger on the tray to keep it steady. Ida will wait here while the packets go into her bag."
        "Ida placed her bag open on the tray."
        :after #("choose-wait")
        :reveal #(#(bag.id tray))
        :pattern "open the bag with ?thing")

      (Beat "load-red" "load-red" mei.id
        "You lift the red packet by its middle this time. Mei holds the bag open, and you lower the packet inside without catching its folded edge. It rests against the gray cloth, still shut. Mei peers in. ‘That one first. Now the white one won't push it off the tray.’ The white packet remains where it was."
        "The whole red packet is in the bag."
        :after #("park-bag")
        :reveal #(#(red bag.id))
        :pattern "settle the red packet with ?thing")

      (Beat "load-white" "load-white" mei.id
        "Mei holds the bag open again while you slip the white packet in beside the red one. The two stand together without either fold being pressed flat. She takes her hands away, and the bag remains on the tray. ‘I can see both tops,’ she says. ‘I won't have to pull one out to find the other.’"
        "Both whole packets are in Ida's bag."
        :after #("load-red")
        :reveal #(#(white bag.id))
        :pattern "settle the white packet with ?thing")

      (Beat "make-space" "make-space" ida.id
        "Ida turns the tray a little on the paving so that the bag's opening faces Mei. The bag and packets stay on the tray. ‘I can wait here, but I'll need the bag back when you're done,’ she says. Mei points to the two packet tops. ‘I only need to finish sorting them. I won't take all afternoon.’"
        "Ida and Mei made room to finish sorting."
        :after #("load-white")
        :pattern "make space beside ?thing")

      (Beat "wait-end" "wait-end" mei.id
        "Mei sits beside the tray and begins reading the packet tops. Ida stands with her for a moment, then looks down the lane toward the shop. ‘Later than I planned,’ she says, with a small smile. The bag stays open on the tray with both packets inside. Mei has time to finish before Ida takes it back."
        "Ida waits while Mei finishes with the bag."
        :after #("make-space")
        :pattern "leave the sorting with ?thing")

      (Beat "ask-shop" "ask-shop" ida.id
        "‘The cloth bag fits my hand, and it's the one I use for the shop,’ Ida says. She rubs her thumb against a finger as if feeling the grip. ‘I don't need Mei to hurry just because I ask for it. I do need to know whether I'm going now or waiting, so I can plan my walk.’"
        "Ida explained why she wants the bag."
        :pattern "ask ?thing about the shop")

      (Beat "ask-packets" "ask-packets" mei.id
        "Mei points out the red and white packet colors. ‘I was sorting them before I carry them on. The red one has bean seeds in it. I wanted the folds at the top where I could see them, not hidden under a pile.’ She gives you a quick smile. ‘That's why I borrowed the bag in the first place.’"
        "Mei explained what she wants to sort."
        :pattern "ask ?thing about sorting")

      (Beat "study-drain" "study-drain" drain
        "You crouch beside the drain. The bars have narrow gaps, wide enough for a bean but not for your fingers. Mei comes over for a look. ‘I can see right through them,’ she says. ‘I wouldn't be able to reach far.’ She stands again and leaves the drain as it is. The tray has not moved."
        "The drain has gaps a bean could pass through."
        :pattern "study the bars of ?thing")
    )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {ida.id lane.id mei.id lane.id}
    :props {bag.id mei.id
            tray lane.id
            patch lane.id
            drain lane.id
            red mei.id
            white tray
            beans None
            lost None}
    :local {tray (Entity "feature" "shallow tray" #("tray")
                   "A shallow tray with an edge that bends, resting on the paving.")
            patch (Entity "feature" "clear patch" #("patch")
                    "A clear patch of paving beside the tray.")
            drain (Entity "feature" "lane drain" #("drain")
                    "A drain with narrow gaps between its bars.")
            red (Entity "feature" "red packet" #("red")
                  "A small red paper packet for bean seeds.")
            white (Entity "feature" "white packet" #("white")
                    "A small white paper packet with a folded top.")
            beans (Entity "feature" "loose beans" #("beans")
                    "The bean seeds that fell from the red packet and can be reached.")
            lost (Entity "feature" "lost bean" #("bean")
                   "A bean visible below the drain bars.")}
    :fixtures [bag.id tray patch drain red white beans lost]
    :open-holders {tray "on" patch "on" drain "in" bag.id "in"}
    :aliases {ida.id #("ida")
              mei.id #("mei")
              bag.id #("cloth bag" "bag")}
    :answers {"where is the bag" bag-place
              "where is the red packet" red-place
              "where is the white packet" white-place
              "what did ida agree" loan-state
              "what happened to the red packet" packet-state
              "where are the beans" beans-state
              "what is on the tray" tray-state}
    :village v))

(setv q "where is the red packet"
      bag-q "where is the bag"
      common #("steady the packet with mei"
               "where is the red packet"
               "test the stack with mei"
               "where is the red packet"
               "recover the packet with mei"
               "where is the red packet"
               "hear the time from ida"
               "test the tray with mei"
               "weigh the plans with ida")
      return-route #("choose the tray with mei"
                     "where is the bag"
                     "return the bag to ida"
                     "where is the bag"
                     "where is the red packet"
                     "lift the packets with mei"
                     "where is the red packet"
                     "where are the beans"
                     "gather the beans with mei"
                     "where is the red packet"
                     "where are the beans"
                     "fold the torn edge with mei"
                     "send off ida for the shop")
      wait-route #("ask ida for more time"
                   "where is the bag"
                   "open the bag with ida"
                   "where is the bag"
                   "where is the red packet"
                   "settle the red packet with mei"
                   "where is the red packet"
                   "where is the white packet"
                   "settle the white packet with mei"
                   "where is the white packet"
                   "make space beside ida"
                   "leave the sorting with mei")
      longer #("ask ida about the shop"
               "ask mei about sorting"
               "study the bars of lane drain"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "wait-end" (+ common wait-route)})

(setv optional-walkthroughs
  {"return-end" (+ common longer return-route)
   "wait-end" (+ common longer wait-route)})

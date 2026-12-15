"Ula and Ren find a line that will not stay on the basket."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "coppermead-moss-hay-basket")
      ula (v.fact "ula-dunn")
      ren (v.fact "ren-tan")
      moss (v.fact "coppermead-moss")
      home (v.fact "coppermead-31-bell-green")
      street (v.fact "bell-green")
      road (v.fact "copper-way")
      stand "hay-shadow-stand"
      tray "hay-shadow-tray"
      near "hay-shadow-near-patch"
      far "hay-shadow-far-patch"
      card "hay-shadow-folded-card"
      spill-place "hay-shadow-spill-patch"
      paper "hay-shadow-paper"
      hay "hay-shadow-loose-hay")

(assert (= (basket.attribute "base") "reed"))
(assert (and (= (basket.one "owner") ula.id)
             (= (basket.one "used-with") moss.id)
             (basket.allowed? "shift" ula.id)))
(assert (= (get basket.fields "use") "feed"))
(assert (and (= (get home.fields "access") "family")
             (= (get ula.fields "pronouns") "she")
             (= (get ren.fields "pronouns") "he")
             (= (get moss.fields "pronouns") "it")))
(assert (and (= (home.one "street") street.id)
             (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("coppermead-moss-hay-basket" "ula-dunn" "ren-tan"
                     "coppermead-moss" "coppermead-31-bell-green"
                     "bell-green" "copper-way"))

(defn line-state [w]
  (cond
    (in "compare-line" w.story)
      "Ren's first line was a shadow from the card, not a split in the basket."
    (in "slide-card" w.story)
      "The card has moved. The dark line has gone from its first place, but Ren has not compared the edge yet."
    (in "front-view" w.story)
      "From the front, a dark line crosses the reed edge. Ren thinks it may be a split."
    True
      "Ren has pointed out a dark line, but you have not looked at it with Ula yet."))

(defn ren-thought [w]
  (cond
    (in "compare-line" w.story)
      "Ren first thought the line was a split. After the card moved, he saw that it had been a shadow."
    (in "front-view" w.story)
      "Ren thinks the dark line may be a split; he has not yet tested that idea."
    True
      "Ren says he saw a dark line and wants Ula to see it too."))

(defn ula-plan [w]
  (cond
    (in "lift-hand" w.story)
      "Ula has lifted the basket and holds it herself."
    (in "lift-tray" w.story)
      "Ula has placed the basket on the tray."
    (in "choose-hand" w.story)
      "Ula has chosen to carry the basket, but it is still on the stand."
    (in "choose-tray" w.story)
      "Ula has chosen the tray, but the basket is still on the stand."
    (in "weigh-choices" w.story)
      "Ula is studying her hand and the tray; the basket remains on the stand."
    True
      "Ula wants to take the basket home for Moss, but she has not chosen how to lift it from the stand."))

(defn hay-state [w]
  (cond
    (in "gather-hay" w.story)
      "The loose hay that fell is in the paper on the paving. Ula will not feed that pinch to Moss."
    (in "lift-tray" w.story)
      "A pinch of loose hay fell onto the paving when Ula moved the basket to the tray."
    (in "lift-hand" w.story)
      "The loose hay is in the basket Ula holds; none fell during that lift."
    True
      "The loose hay is in the basket on the stand."))

(defn basket-place [w] (at-item w basket.id))
(defn card-place [w] (at-item w card))

(setv story-type
  (connected-story
    "The Line That Left Moss's Basket"
    street.id
    "‘Ula, that edge is split!’ Ren points at a dark line across Moss's hay basket. It rests on a little stand on Bell Green, with hay showing above its round edge. Ula leans close. ‘It was whole when I brought it out.’ A folded card stands nearby in the soft light. Ula wants the basket home for Moss; Ren wants to know what he saw."
    "Help Ula and Ren test the line, then help Ula move the basket."
    {"hand-end" #("basket-in-ulas-hand"
                  "Ula holds the basket, and the pinch of hay remains inside.")
     "tray-end" #("basket-on-tray"
                  "The basket rests on the tray. The hay that fell is separate, in the paper.")}

    #((Beat "hear-ren" "hear-ren" ren.id
       "Ren holds a finger beside the line without touching the basket. ‘There. I thought that was a split, and I nearly told Ula not to use it.’ His voice is soft, but he looks worried. Ula squints through her glasses. ‘Nearly isn't the same as knowing,’ she says. A little air lifts one end of the folded card beside the stand."
       "Ren pointed out the line he thought might be a split."
       :pattern "hear ?thing about the line")

      (Beat "front-view" "front-view" ula.id
       "You stand beside Ula and study the basket from the front. A narrow dark line crosses the cream reed edge; at this angle it seems to run into the weave. Ula puts her hand close to it but does not move the basket. ‘I can't feel a gap,’ she says. ‘That doesn't tell me what Ren can see from here.’"
       "Ula and the visitor looked at the line from the front."
       :after #("hear-ren") :pattern "study the edge with ?thing")

      (Beat "ren-guess" "ren-guess" ren.id
       "Ren bends until his eyes are level with the edge. ‘I carry parcels. A line like that can mean something has given way,’ he says. He straightens and shakes his head. ‘But I haven't touched this one. I called it a split because of how it looked.’ Ula asks him to keep the basket where it is while they find another way to check."
       "Ren explained why he thought the line was a split."
       :after #("front-view") :pattern "test the guess with ?thing")

      (Beat "basket-story" "basket-story" ula.id
       "‘It's Moss's hay basket, and I look after it,’ Ula says. ‘I brought it out while I was on my way back. Moss is inside at home, waiting for hay.’ She turns her palm toward the little basket. ‘The base is reed. I'll shift it myself when we're done. You can help us find out what that line is.’"
       "Ula explained the basket and offered the visitor a part in the check."
       :after #("front-view") :pattern "ask ?thing about the basket")

      (Beat "slide-card" "slide-card" card
       "You slide the folded card from the near patch to the far patch of paving. It stays folded and stands up again, farther from the basket. The dark line slips off the reed as the card moves. Ren opens his mouth, then closes it. Ula keeps her hand beside the stand. ‘Don't move the basket yet,’ she says. ‘Let's look from the same place.’"
       "The visitor moved the card; the line slipped off the basket."
       :after #("ren-guess" "basket-story")
       :reveal #(#(card far))
       :pattern "slide ?thing into the light")

      (Beat "compare-line" "compare-line" ren.id
       "You and Ren return your eyes to the same edge from the front. The dark line is no longer there; the reed beneath it looks whole. Ren glances at the card in its new place. ‘I called a shadow a split.’ He laughs once, quietly. ‘I was ready to be very sure about it, too.’ Ula smiles, but asks for one more view."
       "Ren compared the edge after the card moved and recognized the shadow."
       :after #("slide-card") :pattern "compare the edge with ?thing")

      (Beat "back-view" "back-view" ula.id
       "You go around the stand with Ula and look at the back of the basket. This side is plain too, with no dark line across it. The reed has a seam, but the seam is not where Ren saw the line. Ula traces the air beside it. ‘That's better. Now I know which thing we were looking at,’ she says."
       "Ula and the visitor checked the plain back and the seam."
       :after #("compare-line") :pattern "check the back with ?thing")

      (Beat "weigh-choices" "weigh-choices" ula.id
       "Ula looks from the basket to the tray on the paving. ‘I can hold it in my hand, or set it on the tray while I get ready to go in.’ Ren offers to hold the tray steady if she chooses it. The hay is loose at the top. Ula asks which way you would like to help; neither of them moves the basket yet."
       "Ula offered a hand lift or a place on the tray."
       :after #("back-view") :pattern "weigh the two ways with ?thing")

      (Beat "choose-hand" "choose-hand" ula.id
       "You suggest that Ula carry the basket in her hand. She curls her fingers as if around its edge. ‘That gets it ready to come in with me,’ she says. Ren steps aside to leave her a clear way. The basket is still on the stand, and the loose hay remains inside. Ula waits for you to tell her when you are ready."
       "Ula chose to carry the basket, without moving it yet."
       :after #("weigh-choices") :group "basket-way"
       :pattern "choose the hand with ?thing")

      (Beat "lift-hand" "lift-hand" ula.id
       "At your word, Ula lifts the basket from the stand and holds it level in one hand. The loose hay stays inside. A small strand brushes her sleeve, and she tucks it back with a fingertip. ‘There,’ she says. Ren watches the edge pass the card without another line crossing it. The top of the stand is empty now."
       "Ula lifted the basket into her hand; the hay stayed inside."
       :after #("choose-hand") :reveal #(#(basket.id ula.id))
       :pattern "signal the hand lift to ?thing")

      (Beat "hand-space" "hand-space" ula.id
       "You step back to give Ula room to turn toward her front path. She keeps the basket level rather than passing it over. ‘Moss doesn't need a great armful at once,’ she says. ‘This will do.’ Ren folds his hands behind his back and lets her pass. The empty stand and the card remain where they were when you checked the edge."
       "The visitor cleared a way for Ula to carry the basket."
       :after #("lift-hand") :pattern "clear the path for ?thing")

      (Beat "hand-end" "hand-end" ren.id
       "Ren gives Ula a quick smile. ‘Next time I'll say what I can see before I say what it is.’ Ula lifts the basket a little in answer. ‘And I'll listen before I start mending it.’ She has the basket in her hand, ready to carry home. Ren picks up the folded card and holds it for her while she turns toward the path."
       "Ula is ready to carry the basket; Ren holds the card."
       :after #("hand-space") :reveal #(#(card ren.id))
       :pattern "finish the hand route with ?thing")

      (Beat "choose-tray" "choose-tray" ula.id
       "You suggest the tray, so Ula can have a moment with both hands free before going home. ‘All right,’ she says, and Ren crouches beside the tray to steady it. Ula points to the clear middle. The basket stays on its stand while Ren gets his fingers out from under the rim. The loose hay is still inside."
       "Ula chose the tray, without moving the basket yet."
       :after #("weigh-choices") :group "basket-way"
       :pattern "choose the tray with ?thing")

      (Beat "lift-tray" "lift-tray" ula.id
       "Ula lifts the basket toward the tray while Ren steadies the rim. A small gust catches the loose hay at the top. A pinch flies onto the paving before she sets the basket down. ‘Oh!’ Ula says. ‘I wanted a free hand, not a spill.’ The basket is on the tray now; the fallen hay lies on a separate patch of ground."
       "Ula placed the basket on the tray, and a pinch of hay fell."
       :after #("choose-tray")
       :reveal #(#(basket.id tray) #(hay spill-place))
       :pattern "signal the tray lift to ?thing")

      (Beat "gather-hay" "gather-hay" hay
       "You lift the fallen pinch from the paving and place it in the open paper beside the tray. A few pale strands catch on your fingers before you shake them free. Ula watches from above. ‘Leave that bit out for now, please. There's hay still in the basket for Moss.’ The paper holds the fallen pinch apart from the food in the basket."
       "The visitor gathered the fallen hay into the paper."
       :after #("lift-tray") :reveal #(#(hay paper))
       :pattern "gather ?thing into the paper")

      (Beat "tray-space" "tray-space" ren.id
       "Ren lets go of the tray and rises, rubbing his knee. ‘I thought holding the tray would keep everything in place. I didn't think about the hay above the rim.’ Ula looks at the pinch in the paper, then at what remains in the basket. She has enough for Moss. Ren folds one edge of the paper inward, leaving the hay visible."
       "Ren noticed the cost of the tray lift; the fallen hay stays separate."
       :after #("gather-hay") :pattern "consider the spill with ?thing")

      (Beat "tray-end" "tray-end" ula.id
       "Ula rests her hands for a moment while the basket sits on the tray. ‘That gave me my free hand,’ she says, looking at the paper, ‘and it gave us a little more work as well.’ Ren grins. Ula reaches for the tray, then waits for him to clear the path. The basket remains on the tray, and the fallen pinch remains in the paper."
       "The basket remains on the tray; the fallen hay is in the paper."
       :after #("tray-space") :pattern "finish the tray route with ?thing")

      (Beat "moss-detail" "moss-detail" ula.id
       "‘Moss is a rabbit,’ Ula says, with a quick smile. ‘It likes its hay, and I like to know where I've left the basket.’ She taps the side of her boot as if hearing a small sound. ‘At home I can take my time with it. Out here I was watching that edge instead of thinking about the rest of my walk.’"
       "Ula spoke about Moss and its hay."
       :after #("basket-story") :pattern "ask ?thing about moss")

      (Beat "ren-work" "ren-work" ren.id
       "Ren shows you how he holds his hands when he carries a parcel: one below and one at the side. ‘A corner can look quite different when I turn it,’ he says. ‘I usually get another view before I decide what's wrong.’ He gives a small smile, looking sorry. ‘Usually. Today I had the words out before I had the second view.’"
       "Ren described a habit from carrying parcels."
       :after #("hear-ren") :pattern "ask ?thing about parcels")

      (Beat "ula-first-view" "ula-first-view" ula.id
       "Ula remembers leaning over the front of the stand. ‘The line looked dark against the cream, and my finger couldn't find a gap. I didn't know what to make of that.’ She holds her finger and thumb a little way apart. ‘It was a very thin thing to make us stop in the street, but Ren was right to point it out.’"
       "Ula described what she saw at the first view."
       :after #("front-view") :pattern "ask ?thing about the first view")

      (Beat "ren-shadow" "ren-shadow" ren.id
       "Ren points toward the place where the line crossed the edge at first. ‘I saw a dark line there before the card was shifted. Afterward, from the same place, I couldn't see it on the reed.’ He pauses. ‘The card made the difference. I shouldn't have called that first view proof of a split.’ Ula gives him a warm nod."
       "Ren distinguished his first sighting from the later comparison."
       :after #("compare-line") :pattern "ask ?thing about the shadow"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {ula.id street.id ren.id street.id}
    :props {basket.id stand
            stand street.id
            tray street.id
            near street.id
            far street.id
            card near
            spill-place street.id
            paper street.id
            hay basket.id}
    :local {stand (Entity "feature" "the little stand" #("stand")
                    "A little stand with a flat top.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a raised rim.")
            near (Entity "feature" "the near patch" #("near patch")
                   "A patch of paving near the stand.")
            far (Entity "feature" "the far patch" #("far patch")
                  "A patch of paving farther from the stand.")
            card (Entity "feature" "the folded card" #("card")
                   "A plain card folded so that it can stand on the paving.")
            spill-place (Entity "feature" "the spill patch" #("spill patch")
                          "A patch of paving beside the tray.")
            paper (Entity "feature" "the open paper" #("paper")
                    "A piece of paper lying open beside the tray.")
            hay (Entity "feature" "the loose hay" #("hay")
                  "A small pinch of pale loose hay.")}
    :details {basket.id "A small cream reed basket with a round edge and gray trim."
              ula.id "Ula Dunn has wire glasses and a quick smile."
              ren.id "Ren Tan speaks softly and watches the basket closely."
              street.id "The paved street passes Ula's front path. A little stand and a tray are outside."
              road.id "Copper Way joins Bell Green."
              home.id "Ula's home stands beside Bell Green."}
    :aliases {ula.id #("ula") ren.id #("ren")
              basket.id #("basket" "hay basket")}
    :fixtures [basket.id stand tray near far card spill-place paper hay]
    :open-holders {stand "on" tray "on" near "on" far "on"
                   spill-place "on" paper "on" basket.id "in"}
    :answers {"what happened to the line" line-state
              "what did ren think" ren-thought
              "what is ula planning" ula-plan
              "what happened to the loose hay" hay-state
              "where is the basket" basket-place
              "where is the card" card-place}
    :village v))

(setv common
  #("hear ren about the line"
    "what happened to the line"
    "study the edge with ula"
    "test the guess with ren"
    "ask ula about the basket"
    "where is the card"
    "slide card into the light"
    "what happened to the line"
    "compare the edge with ren"
    "what happened to the line"
    "check the back with ula"
    "weigh the two ways with ula"
    "where is the basket"))

(setv walkthroughs
  {"hand-end"
   (+ common
      #("choose the hand with ula"
        "what is ula planning"
        "where is the basket"
        "signal the hand lift to ula"
        "where is the basket"
        "what happened to the loose hay"
        "clear the path for ula"
        "finish the hand route with ren"))
   "tray-end"
   (+ common
      #("choose the tray with ula"
        "what is ula planning"
        "where is the basket"
        "signal the tray lift to ula"
        "where is the basket"
        "what happened to the loose hay"
        "gather hay into the paper"
        "what happened to the loose hay"
        "consider the spill with ren"
        "finish the tray route with ula"))})

(setv optional-walkthroughs
  {"hand-end"
   (+ common
      #("ask ula about moss"
        "ask ren about parcels"
        "ask ula about the first view"
        "ask ren about the shadow"
        "go to copper way"
        "go back to bell green"
        "choose the hand with ula"
        "signal the hand lift to ula"
        "where is the basket"
        "clear the path for ula"
        "finish the hand route with ren"))
   "tray-end"
   (+ common
      #("choose the tray with ula"
        "signal the tray lift to ula"
        "gather hay into the paper"
        "ask ula about moss"
        "ask ren about parcels"
        "ask ula about the first view"
        "ask ren about the shadow"
        "consider the spill with ren"
        "what happened to the loose hay"
        "finish the tray route with ula"))})

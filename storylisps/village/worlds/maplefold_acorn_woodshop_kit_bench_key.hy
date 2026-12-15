"Rain at Mina's Small Porch"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "acorn-woodshop-kit-bench-key")
      shop (v.fact "acorn-woodshop")
      road (v.fact "red-sill")
      mina (v.fact "mina-soto")
      lise (v.fact "lise-clay"))

(assert (and (= (key.one "owner") shop.id)
             (= (key.attribute "base") "steel")))
(assert (and (key.allowed? "shift" mina.id)
             (key.allowed? "take" mina.id)
             (key.allowed? "lend" mina.id)))
(assert (and (= (get shop.fields "access") "staff")
             (= (road.attribute "access") "open")))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get lise.fields "pronouns") "she")
             (in shop.id (lise.targets "works-at"))
             (= (shop.one "street") road.id)))

(setv entry-room road.id
      anchor-facts #("acorn-woodshop-kit-bench-key" "acorn-woodshop"
                     "red-sill" "mina-soto" "lise-clay")
      porch "rain-porch"
      paving "rain-paving"
      gutter "rain-gutter"
      rail "rain-rail"
      tray "rain-tray"
      panel "rain-panel"
      pattern "rain-pattern"
      bench "rain-bench"
      crate "rain-crate"
      cloth "rain-cloth"
      wedge "rain-wedge")

(defn pattern-place [w] (at-item w pattern))
(defn panel-place [w] (at-item w panel))
(defn key-place [w] (at-item w key.id))
(defn tray-place [w] (at-item w tray))

(defn pattern-news [w]
  (cond
    (in "cover-crate" w.story)
    "The wind carried the pattern into the wet gutter. Its ink has run."
    (in "save-pattern" w.story)
    "The pattern fell onto the paving. You and Lise later set it on the bench."
    (in "nudge-tray" w.story)
    "The pattern fell onto the paving when the tray caught. Its edge is damp."
    True
    "Lise's paper pattern is on the tray with the thin wood panel."))

(defn choice-news [w]
  (cond
    (in "choose-bench" w.story)
    "Mina and Lise agreed to use the adjustable bench beneath the eaves."
    (in "choose-crate" w.story)
    "Mina and Lise agreed to use the crate and its cover."
    True
    "They haven't chosen between the bench and the covered crate."))

(defn shelter-news [w]
  (if (or (in "bench-end" w.story) (in "crate-end" w.story))
    "Mina and Lise are together under the porch."
    "Mina and Lise are still outside the porch; the tray is in their way."))

(defn cover-news [w]
  (cond
    (in "cover-crate" w.story)
    "The cloth covers the crate. Lise's panel is inside, out of sight."
    (in "unfold-cloth" w.story)
    "The cloth is on the rail; the crate is uncovered."
    True
    "The cloth is folded over the empty crate."))

(setv story-type
  (connected-story
    "Rain at Mina's Small Porch" road.id
    "A crack of rain hits the paving on Red Sill. Lise's thin wood panel lies on a tray in the small porch of the Acorn Woodshop, with a paper pattern beside it. The tray fills the place where Lise and Mina want to stand. Mina catches a drop on her glasses. ‘That came quickly.’ Lise reaches for the tray; its edge is already against the porch lip."
    "Make room for Mina and Lise while protecting Lise's thin panel."
    {"bench-end" #("bench-under-eaves"
                    "Mina and Lise stand together in the porch. The panel and pattern rest on the bench beneath the eaves.")
     "crate-end" #("panel-under-cloth"
                    "Mina and Lise stand together in the porch. The panel is covered in the crate; the wet pattern remains in the gutter.")}
    #((Beat "nudge-tray" "edge-tray" lise.id
       "You and Lise try to edge the loaded tray out of the porch. It catches on the lip and stops. The paper pattern slides off and lands on the paving; a dark line of damp runs along one edge. ‘Oh, I thought the whole tray would clear,’ Lise says. She keeps a hand near the thin panel. The tray and panel haven't moved."
       "The tray caught; the pattern fell onto the paving."
       :reveal #(#(pattern paving))
       :pattern "edge the tray with ?thing")

      (Beat "hear-mina" "hear-mina" mina.id
       "Mina looks at the narrow porch, then at Lise. ‘I can stand in the rain a little, but I don't want you holding that all afternoon.’ She speaks quietly, though the rain on the road is getting louder. ‘Let's make room for both of us.’ She points to the bench beneath the eaves and the crate beside the rail."
       "Mina wants room for both people."
       :after #("nudge-tray")
       :pattern "hear the rain plan from ?thing")

      (Beat "check-lip" "check-lip" lise.id
       "Lise crouches and shows you the raised lip that caught the tray. ‘The panel is thin here,’ she says, holding up a finger beside its edge. ‘If we push the tray hard, it could bend before the tray clears.’ She wants the panel lifted separately. The bench and crate each have enough room for it, but they would protect it differently."
       "Lise found why the tray caught and wants the panel lifted separately."
       :after #("hear-mina")
       :pattern "study the lip with ?thing")

      (Beat "unfold-cloth" "unfold-cloth" lise.id
       "You lift the folded cloth from the empty crate with Lise. It opens with a soft snap, wide enough to cover the top of the crate. You lay it over the rail for now. Lise runs a hand across the cloth. ‘That will keep the rain off the panel in the crate. I won't be able to see the wood through it, though.’"
       "The cloth is ready on the rail; the crate is open."
       :after #("check-lip")
       :reveal #(#(cloth rail))
       :pattern "unfold the cloth with ?thing")

      (Beat "compare" "compare-places" mina.id
       "Mina tests the bench with her hand. ‘It's under the eaves, but it needs an adjustment before the panel can lie flat. I can get the bench key.’ Lise points to the crate. ‘Or we can stand the panel in there and cover it. That's quicker, but the pattern is loose on the paving.’ Neither has moved the panel yet."
       "The bench needs adjustment; the crate needs its cover."
       :after #("unfold-cloth")
       :pattern "compare the places with ?thing")

      (Beat "choose-bench" "choose-bench" mina.id
       "You suggest the bench. Mina nods. ‘I'll get the key and make the top level. Lise, can you wait until I've done that?’ Lise agrees; she wants to see the panel while it rests. The panel remains on the tray, and the pattern remains on the paving. The bench hasn't been adjusted just because everyone has chosen it."
       "They chose the bench, without moving the panel."
       :after #("compare") :group "resting-place"
       :pattern "choose the bench with ?thing")

      (Beat "fetch-key" "fetch-key" mina.id
       "Mina slips through the woodshop door and comes back with the small gray steel bench key. Rain beads on her sleeve as she shuts the door behind her. ‘It's the shop's key,’ she says. ‘I'll use it and return it to its hook.’ She keeps it in her own hand. Lise holds the edge of the tray steady without lifting the panel."
       "Mina brought out the shop's bench key and holds it."
       :after #("choose-bench")
       :reveal #(#(key.id mina.id))
       :pattern "fetch the bench key with ?thing")

      (Beat "adjust-bench" "adjust-bench" mina.id
       "Mina turns the key in the adjuster of the folding kit bench. One side drops a little, and the top comes level beneath the eaves. She checks it with her palm. ‘There. No need to force the tray over that lip.’ She keeps the key. The bench is ready, but the panel is still on the tray in the porch."
       "Mina adjusted the bench and kept the key."
       :after #("fetch-key")
       :pattern "settle the bench with ?thing")

      (Beat "bench-panel" "bench-panel" lise.id
       "You take one end of the thin panel while Lise supports the other. Together you lift it clear and lay it flat on the bench beneath the eaves. The pale wood is visible against the darker top. You then slide the empty tray off the porch and onto the street. It clears the lip now that the panel isn't weighing it down."
       "The panel is on the bench and the tray is off the porch."
       :after #("adjust-bench")
       :reveal #(#(panel bench) #(tray road.id))
       :pattern "lift the panel to the bench with ?thing")

      (Beat "save-pattern" "save-pattern" lise.id
       "You lift the pattern from the paving by its dry corner. Lise holds the other corner, and together you lay it on the bench beside the panel. The damp edge curls, but the lines are still clear. ‘I can read that,’ Lise says, bending close. ‘I thought I'd lost the whole drawing when it slipped.’ She lets the paper rest."
       "The damp pattern is on the bench, with its lines still clear."
       :after #("bench-panel")
       :reveal #(#(pattern bench))
       :pattern "rescue the pattern with ?thing")

      (Beat "return-key" "return-key" mina.id
       "Mina takes the key back through the woodshop door and hangs it on its hook. She comes outside again, brushing a drop from her glasses. ‘I nearly put it in my pocket,’ she says. Lise gives her a quick smile. The bench stays level beneath the eaves; returning the key hasn't moved the panel or the pattern."
       "Mina returned the key to the shop."
       :after #("save-pattern")
       :reveal #(#(key.id shop.id))
       :pattern "return the bench key with ?thing")

      (Beat "bench-end" "finish-bench" mina.id
       "You stand aside while Mina and Lise step into the little porch. There is just enough room for their shoulders. Mina shakes rain from one sleeve and looks toward the bench. Lise can see the pale panel and the curling edge of her pattern beneath the eaves. ‘I'll wait for this shower to pass,’ she says. ‘Then I'll look at that edge again.’"
       "Both people reached shelter; the panel and pattern remain on the bench."
       :after #("return-key")
       :reveal #(#(mina.id porch) #(lise.id porch))
       :pattern "share the porch by the bench with ?thing")

      (Beat "choose-crate" "choose-crate" lise.id
       "You suggest the crate. Lise looks at the rain and nods. ‘I'll stand the panel on its edge, then we'll cover it. I can wait to see it again.’ Mina agrees to help clear the porch afterward. The panel is still on the tray, the cloth is still on the rail, and the pattern is still on the paving."
       "They chose the crate, without moving the panel."
       :after #("compare") :group "resting-place"
       :pattern "choose the crate with ?thing")

      (Beat "crate-panel" "crate-panel" lise.id
       "You and Lise lift the panel from the tray, one hand at each end. She turns it carefully and guides it into the empty crate. It stands on its edge without bending. ‘That's better than pushing the loaded tray,’ she says. The panel is still visible in the open crate. The tray remains in the porch, waiting to be moved."
       "The panel stands in the open crate."
       :after #("choose-crate")
       :reveal #(#(panel crate))
       :pattern "stand the panel in the crate with ?thing")

      (Beat "cover-crate" "cover-crate" lise.id
       "You and Lise lift the cloth from the rail and spread it over the crate. A sudden gust catches the paper pattern on the paving. It glides across the street into the wet gutter before either of you can reach it. The ink runs into a dark blur. ‘I didn't think of that,’ Lise says. The panel is hidden beneath the cloth."
       "The covered panel is in the crate; wind carried the pattern into the wet gutter."
       :after #("crate-panel")
       :reveal #(#(cloth crate) #(pattern gutter))
       :pattern "cover the crate with ?thing")

      (Beat "clear-tray" "clear-tray" mina.id
       "Mina takes one end of the empty tray and you take the other. Without the panel on it, the tray lifts over the porch lip. You set it on the street beside the rail. Mina looks at the pattern in the gutter, then at the covered crate. ‘We'll have to make those lines again,’ she says. Lise nods without speaking."
       "The empty tray is on the street and the porch is clear."
       :after #("cover-crate")
       :reveal #(#(tray road.id))
       :pattern "clear the empty tray with ?thing")

      (Beat "crate-end" "finish-crate" lise.id
       "Mina and Lise step into the porch together. Rain taps on the cloth over the crate, and the thin panel stays out of sight beneath it. Lise watches the paper with its dark blur in the gutter. ‘I can draw it again,’ she says. ‘Not today, perhaps.’ Mina makes room for her to lean against the wall while the shower passes."
       "Both people reached shelter; the panel is covered and the pattern is wet."
       :after #("clear-tray")
       :reveal #(#(mina.id porch) #(lise.id porch))
       :pattern "share the porch by the crate with ?thing")

      (Beat "panel-story" "panel-story" lise.id
       "Lise holds her hands a little way apart. ‘That panel is a tryout. I made it thin so I could see how the edge would look before I made another.’ She smiles. ‘It took longer than I thought. I'd rather not find out how much it bends in the rain.’ She tells you the pattern carries the lines for the next piece."
       "Lise explained the thin panel and its pattern."
       :after #("nudge-tray")
       :pattern "ask ?thing about the thin wood")

      (Beat "key-story" "key-story" mina.id
       "‘The little bench key belongs to the woodshop,’ Mina says. ‘I can take it, shift it, or lend it. Today I'd rather do the adjusting myself.’ She curls her hand as if around the small oval key. ‘It doesn't need much of a turn.’ She looks toward the woodshop door and then back at Lise, listening to the rain."
       "Mina explained the shop key and her preference for handling it."
       :after #("nudge-tray")
       :pattern "ask ?thing about the shop key")

      (Beat "lip-story" "lip-story" lise.id
       "‘I saw the paper go first,’ Lise says. ‘I was watching the panel and didn't catch the pattern in time.’ She taps her finger against her thumb. ‘The tray only needed that little stop at the lip. I thought I knew how far it would slide.’ She can tell you what happened at the lip without guessing where the paper is now."
       "Lise described seeing the pattern fall at the lip."
       :after #("nudge-tray")
       :pattern "ask ?thing what slipped")

      (Beat "show-wedge" "show-wedge" lise.id
       "Lise finds a small wood wedge in her pocket and sets it on the rail. She holds a finger beside its fine end. ‘The edge of the panel is nearly as thin as this. I made the wedge to show the size without pressing on the panel.’ You can see light along the little edge. She leaves the wedge on the rail."
       "Lise set out a wedge to show the thin edge of the panel."
       :after #("nudge-tray")
       :reveal #(#(wedge rail))
       :pattern "show the thin edge with ?thing"))
    :rooms [road.id shop.id]
    :closed [shop.id]
    :cast {mina.id road.id lise.id road.id}
    :props {key.id shop.id
            porch road.id paving road.id gutter road.id rail road.id
            tray porch panel tray pattern tray bench road.id
            crate road.id cloth crate wedge None}
    :local {porch (Entity "feature" "the small porch" #("porch")
                    "The small porch of the woodshop has room for two people when it is clear.")
            paving (Entity "feature" "the paving" #("paving")
                     "The paving beside the porch is open to the rain.")
            gutter (Entity "feature" "the wet gutter" #("gutter")
                     "Rainwater runs along the gutter beside the road.")
            rail (Entity "feature" "the porch rail" #("rail")
                   "The wood rail has a narrow top.")
            tray (Entity "feature" "the broad tray" #("tray")
                   "A broad, shallow tray, large enough for the thin panel.")
            panel (Entity "feature" "the thin panel" #("panel")
                    "A pale wood panel with a very thin edge.")
            pattern (Entity "feature" "the paper pattern" #("pattern")
                      "A paper pattern with lines for Lise's next piece.")
            bench (Entity "feature" "the folding kit bench" #("bench")
                    "A folding kit bench stands beneath the woodshop eaves. Its top can be adjusted.")
            crate (Entity "feature" "the open crate" #("crate")
                    "A deep crate, wide enough for the panel to stand inside.")
            cloth (Entity "feature" "the cover cloth" #("cloth")
                    "A broad cloth that can cover the crate.")
            wedge (Entity "feature" "the small wedge" #("wedge")
                    "A little wood wedge with a fine edge.")}
    :fixtures [key.id porch paving gutter rail tray panel pattern bench crate cloth wedge]
    :open-holders {porch "in" paving "on" gutter "in" rail "on"
                   tray "on" bench "on" crate "in"}
    :holder-covers {crate cloth}
    :aliases {mina.id #("mina") lise.id #("lise") key.id #("bench key")}
    :answers {"where is the pattern" pattern-place
              "where is the panel" panel-place
              "where is the bench key" key-place
              "where is the tray" tray-place
              "what happened to the pattern" pattern-news
              "what did they choose" choice-news
              "where are mina and lise" shelter-news
              "what is under the cover" cover-news}
    :village v))

(setv common
  #("where is the pattern"
    "edge the tray with lise"
    "where is the pattern"
    "hear the rain plan from mina"
    "study the lip with lise"
    "unfold the cloth with lise"
    "compare the places with mina"))

(setv walkthroughs
  {"bench-end"
   (+ common
      #("choose the bench with mina"
        "where is the bench key"
        "fetch the bench key with mina"
        "where is the bench key"
        "settle the bench with mina"
        "where is the panel"
        "lift the panel to the bench with lise"
        "where is the panel"
        "where is the pattern"
        "rescue the pattern with lise"
        "where is the pattern"
        "where is the bench key"
        "return the bench key with mina"
        "where is the bench key"
        "share the porch by the bench with mina"))
   "crate-end"
   (+ common
      #("choose the crate with lise"
        "where is the panel"
        "stand the panel in the crate with lise"
        "where is the panel"
        "where is the pattern"
        "cover the crate with lise"
        "where is the pattern"
        "where is the tray"
        "clear the empty tray with mina"
        "where is the tray"
        "share the porch by the crate with lise"))})

(setv optional-walkthroughs
  {"bench-end"
   (+ common
      #("ask lise about the thin wood"
        "ask mina about the shop key"
        "ask lise what slipped"
        "show the thin edge with lise"
        "choose the bench with mina"
        "fetch the bench key with mina"
        "settle the bench with mina"
        "lift the panel to the bench with lise"
        "rescue the pattern with lise"
        "return the bench key with mina"
        "share the porch by the bench with mina"))})

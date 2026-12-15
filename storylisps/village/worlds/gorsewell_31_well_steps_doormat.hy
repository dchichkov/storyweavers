"Enid's mat starts a contest about what to count."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "gorsewell-31-well-steps-doormat")
      home (v.fact "gorsewell-31-well-steps")
      street (v.fact "well-steps")
      enid (v.fact "enid-pike")
      jemal (v.fact "jemal-kade")
      lou (v.fact "lou-hart"))

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (get mat.fields "portable") False)
             (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get enid.fields "pronouns") "she")
             (= (get jemal.fields "pronouns") "he")
             (= (get lou.fields "pronouns") "they")
             (in enid.id (jemal.targets "neighbor"))
             (in enid.id (lou.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("gorsewell-31-well-steps-doormat"
                     "gorsewell-31-well-steps"
                     "well-steps"
                     "enid-pike"
                     "jemal-kade"
                     "lou-hart")
      tray "mat-round-start-tray"
      strip "mat-round-score-strip"
      page "mat-round-joke-page"
      red "mat-round-red-counter"
      blue "mat-round-blue-counter"
      yellow "mat-round-yellow-counter")

(defn counters [w]
  (+ (at-item w red) " " (at-item w blue) " " (at-item w yellow)))

(defn rule-now [w]
  (cond
    (.get w.story "choose-boots")
      "The final round counts different boots. A second wipe by the same boot won't add a counter."
    (.get w.story "choose-wipes")
      "The final round counts wipes. A second wipe by the same boot will add a counter."
    (.get w.story "bargain")
      "Enid and Lou have offered two rules, but neither has been chosen yet."
    True
      "There is no agreed rule for the final round yet."))

(defn mistake-now [w]
  (cond
    (.get w.story "challenge")
      "Jemal counted two wipes as two boots. Enid told him that one boot made both wipes."
    (.get w.story "old-count")
      "Jemal has shown his count of two boots for Enid's two wipes. It still needs a closer look."
    True
      "Jemal's joke says two boots, but he hasn't shown how he got that count."))

(defn mat-now [w]
  "Enid says she wiped one boot twice on her coir mat before coming out. Her mat remains at 31 Well Steps; the contest uses a separate strip on the street.")

(defn result-now [w]
  (cond
    (.get w.story "boots-end")
      "Enid and Lou each have one counter. Under the boot rule, the final round is a tie."
    (.get w.story "wipes-end")
      "Enid has one counter and Lou has two. Under the wipe rule, Lou wins the final round."
    True
      "The final round has no result yet."))

(defn turns-now [w]
  (cond
    (or (.get w.story "boots-lou") (.get w.story "wipes-second"))
      "Enid wiped once and Lou wiped twice. Each used one boot."
    (or (.get w.story "boots-enid") (.get w.story "wipes-enid"))
      "Enid has wiped once. Lou's turn is still to come."
    True
      "Neither final turn has been played."))

(setv story-type
 (connected-story
  "The Mat That Won Two Boots"
  street.id
  "On Well Steps, Jemal holds up a page with two great paper boots and calls, ‘Enid's doormat has won!’ Enid laughs, then looks at the page. ‘Two boots? I only wiped one.’ Lou is setting out counters for a last round of their street game. The green coir mat is at Enid's home; a separate strip on the street will do for the game."
  "Find the mistake, agree what the final round will count, and help Enid and Lou play it."
  {"boots-end" #("boots-tie" "The yellow counter stays on the starting tray, and the two players share the round.")
   "wipes-end" #("wipes-win" "All three counters are on the score strip, and Lou has the higher count.")}
  #(
   (Beat "notice-joke" "notice-joke" enid.id
    "Enid points at the paper boots. ‘I told Jemal I wiped my boot twice on my mat. Now he says my mat has met two boots before breakfast.’ Jemal gives a little bow. ‘A very busy mat.’ Lou laughs, but wants to know whether the last round will count boots or wipes. Enid wants to play before the joke grows any bigger."
    "Enid explained the joke and wants to play the last round."
    :pattern "ask ?thing about the paper boots")

   (Beat "hear-lou" "hear-lou" lou.id
    "Lou turns the counters over with one finger. ‘I want a count we can both see. Enid and I will each use one boot on the street strip. She plans one wipe; I want to try two.’ They point to the red counter for Enid, and the blue and yellow counters for their own turn. All three still rest on the starting tray."
    "Lou explained the planned turns and the counter colors."
    :after #("notice-joke")
    :pattern "hear the plan from ?thing")

   (Beat "old-count" "old-count" jemal.id
    "Jemal says, ‘Here's how I got two boots.’ He slides the red and blue counters from the starting tray to the score strip, one for each wipe Enid told him about. They click against the wood. ‘One, two!’ he says. Lou raises an eyebrow. The yellow counter remains on the tray; no final turn has been played."
    "Jemal put out two counters for the two earlier wipes."
    :after #("notice-joke" "hear-lou")
    :reveal #(#(red strip) #(blue strip))
    :pattern "ask ?thing to show the old count")

   (Beat "challenge" "challenge" enid.id
    "You point from the two counters to the two paper boots. Enid taps one of her boots on the paving. ‘This one went over my mat twice. The other was still on the floor.’ Jemal looks at his page, then at the counters. ‘Oh. I counted the movement, not the boots.’ His smile comes back, a little smaller."
    "Enid corrected Jemal's count of boots."
    :after #("old-count")
    :pattern "question the count with ?thing")

   (Beat "demonstrate" "demonstrate" lou.id
    "Lou puts one boot on the street strip and slides it forward twice, lifting it between the two movements. Then they point to their other boot, still beside the strip. ‘Two wipes,’ they say. ‘But how many boots touched it?’ Jemal answers, ‘One.’ Enid nods. The two counters from Jemal's old count stay where he placed them."
    "Lou showed that two wipes can be made by one boot."
    :after #("challenge")
    :pattern "try the difference with ?thing")

   (Beat "reset" "reset" jemal.id
    "You ask Jemal for a clear start. He slides the red and blue counters back onto the starting tray beside the yellow one. The score strip is empty. ‘There,’ he says. ‘Those two were my old count, not points for the last round.’ Enid places her hands on her waist. ‘Good. I haven't had my turn yet.’"
    "Jemal returned both old counters to the starting tray."
    :after #("demonstrate")
    :reveal #(#(red tray) #(blue tray))
    :pattern "clear the old count with ?thing")

   (Beat "bargain" "bargain" enid.id
    "Enid wants each different boot to count once. ‘Then a second wipe won't be a second boot.’ Lou prefers to count each wipe: ‘Then my extra movement will matter.’ Jemal offers to keep either count. Enid and Lou agree to let you choose between those two rules before they start. Neither choice puts a counter on the score strip."
    "The players offered two rules and asked the visitor to choose."
    :after #("reset")
    :pattern "settle the options with ?thing")

   (Beat "choose-boots" "choose-boots" enid.id
    "You choose to count different boots. Enid smiles. ‘One boot each, then. Mine won't count twice if I change my mind and wipe again.’ Lou nods, though they had hoped the extra wipe would win something. ‘I'll still do it. We can see whether the rule holds.’ Jemal leaves every counter on the starting tray."
    "The final round will count different boots."
    :after #("bargain")
    :group "mat-round-rule"
    :pattern "choose boots with ?thing")

   (Beat "boots-enid" "boots-enid" enid.id
    "Enid makes one firm wipe with one boot on the street strip. You slide her red counter from the starting tray to the score strip. It makes a small scrape. ‘One boot,’ she says, holding her foot up for a moment. Lou watches the counter, then sets one of their own boots beside the strip, ready for their turn."
    "Enid used one boot; the red counter moved to the score strip."
    :after #("choose-boots")
    :reveal #(#(red strip))
    :pattern "count the first boot with ?thing")

   (Beat "boots-lou" "boots-lou" lou.id
    "Lou wipes one boot, lifts it, and wipes with that same boot again. You slide the blue counter to the score strip. Your hand pauses over the yellow one. ‘Not another boot,’ Lou says, and leaves it on the tray. Enid counts the red and blue counters aloud: one for her boot and one for Lou's."
    "Lou used one boot twice; the blue counter moved and yellow stayed."
    :after #("boots-enid")
    :reveal #(#(blue strip))
    :pattern "count the second boot with ?thing")

   (Beat "boots-end" "boots-end" jemal.id
    "Jemal looks from the red counter to the blue. ‘One each. A tie.’ Lou gives the yellow counter a little tap without moving it. ‘My second wipe didn't become another boot. I said I'd try it, and I did.’ Enid laughs. ‘Now you can tell the mat it has two careful visitors, not two things it won.’"
    "The boot count ended one each."
    :after #("boots-lou")
    :pattern "call the boot result with ?thing")

   (Beat "choose-wipes" "choose-wipes" lou.id
    "You choose to count wipes. Lou gives Enid a quick smile. ‘Then each movement gets its own counter, even if I use the same boot.’ Enid nods. ‘As long as we don't call them different boots.’ Jemal points to the waiting counters, but doesn't move one. The players will make their turns before any final points are set out."
    "The final round will count wipes."
    :after #("bargain")
    :group "mat-round-rule"
    :pattern "choose wipes with ?thing")

   (Beat "wipes-enid" "wipes-enid" enid.id
    "Enid makes one firm wipe with one boot on the street strip. You slide the red counter from the starting tray to the score strip for her movement. ‘One wipe,’ she says. ‘And one boot, for anyone writing another page.’ Jemal holds up both hands. Lou puts one boot beside the strip, ready to take their turn."
    "Enid made one wipe; the red counter moved to the score strip."
    :after #("choose-wipes")
    :reveal #(#(red strip))
    :pattern "count the first wipe with ?thing")

   (Beat "wipes-first" "wipes-first" lou.id
    "Lou slides one boot over the street strip. You move the blue counter from the starting tray to the score strip for that wipe. Lou lifts the boot and holds it above the paving. ‘There's another movement coming,’ they say. Enid watches their foot instead of reaching for the yellow counter before the movement happens."
    "Lou made one wipe; the blue counter moved to the score strip."
    :after #("wipes-enid")
    :reveal #(#(blue strip))
    :pattern "count lous first wipe with ?thing")

   (Beat "wipes-second" "wipes-second" lou.id
    "Lou brings the same boot down and wipes a second time. You slide the yellow counter from the tray to the score strip beside the blue one. ‘Two wipes, one boot,’ Lou says, setting both feet still. Enid points to the red counter. ‘And my one wipe. I can see the difference without anyone changing their story.’"
    "Lou made a second wipe; the yellow counter moved to the score strip."
    :after #("wipes-first")
    :reveal #(#(yellow strip))
    :pattern "count lous second wipe with ?thing")

   (Beat "wipes-end" "wipes-end" jemal.id
    "Jemal counts the red counter for Enid, then the blue and yellow for Lou. ‘One to two. Lou wins on wipes.’ Enid gives Lou a small bow. ‘Your boot has been busy.’ Lou laughs and points at the page. ‘Not as busy as Jemal's pen. Please don't give me an extra foot for it.’"
    "The wipe count ended with Lou ahead, two to one."
    :after #("wipes-second")
    :pattern "call the wipe result with ?thing")

   (Beat "page-story" "page-story" jemal.id
    "Jemal shows you the page without taking down the paper boots. He drew them large enough for Enid to see from across the street. ‘I thought she'd laugh at a prize for a mat,’ he says. ‘She did. I didn't expect her to ask where the second boot came from.’ He seems rather pleased that she did."
    "Jemal explained his paper boot joke."
    :after #("notice-joke")
    :pattern "hear the page story from ?thing")

   (Beat "mat-story" "mat-story" enid.id
    "Enid says her mat is green coir with a gray edge. ‘I like the feel under my boot. This morning I wiped once, then saw a bit I'd missed and wiped again.’ She smiles at Jemal. ‘I told him about the two wipes. I never said a second person had come to my door.’"
    "Enid described the mat and her two earlier wipes."
    :after #("notice-joke")
    :pattern "hear the mat story from ?thing")

   (Beat "counter-story" "counter-story" lou.id
    "Lou points out that the counters have different colors so the players can tell whose movement or boot each one stands for. Red is for Enid; blue and yellow are for Lou. ‘The color doesn't tell you what we're counting,’ they add. ‘We have to say that part, or the same row can mean two different things.’"
    "Lou explained the counter colors and their limits."
    :after #("hear-lou")
    :pattern "discuss the colors with ?thing")

   (Beat "witness-story" "witness-story" jemal.id
    "Jemal recalls the little test Lou made on the street strip. ‘I saw one boot go forward twice, and the other stayed beside it. I could hear two scrapes, but I couldn't hear a second boot.’ He shakes his head at his own page. ‘Next time I'll ask what the number is a number of.’"
    "Jemal described what he saw during Lou's test."
    :after #("demonstrate")
    :pattern "ask ?thing what the test showed")

   (Beat "wish-story" "wish-story" enid.id
    "Enid says she likes a game in which a boot can only be counted once. ‘That was my first thought, anyway. Lou's idea makes sense too: a wipe is something you can hear and see.’ She points to the street strip. ‘The useful bit is saying which one we mean before we start counting.’"
    "Enid explained why she offered the boot rule."
    :after #("bargain")
    :pattern "hear the boot idea from ?thing")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {enid.id street.id jemal.id street.id lou.id street.id}
  :props {mat.id home.id tray street.id strip street.id page street.id
          red tray blue tray yellow tray}
  :local {
   tray (Entity "feature" "the starting tray" #("starting tray" "tray")
                "A shallow tray for counters waiting to be counted.")
   strip (Entity "feature" "the score strip" #("score strip")
                 "A wooden strip with room for the counters in the count.")
   page (Entity "feature" "the paper boot page" #("page" "paper boots")
                "A page with two large paper boots and a prize for Enid's mat.")
   red (Entity "item" "the red counter" #("red counter")
               "A red counter for Enid's turn.")
   blue (Entity "item" "the blue counter" #("blue counter")
                "A blue counter for Lou's turn.")
   yellow (Entity "item" "the yellow counter" #("yellow counter")
                  "A yellow counter for a possible second count on Lou's turn.")}
  :fixtures [mat.id tray strip page red blue yellow]
  :open-holders {tray "on" strip "on"}
  :aliases {enid.id #("enid") jemal.id #("jemal") lou.id #("lou")
            mat.id #("doormat" "mat")}
  :answers {"where are the counters" counters
            "what is the rule" rule-now
            "what did jemal count" mistake-now
            "what happened on the mat" mat-now
            "who won" result-now
            "what happened in the final turns" turns-now}
  :village v))

(setv common
 #("ask enid about the paper boots"
   "what happened on the mat"
   "hear the plan from lou"
   "where are the counters"
   "ask jemal to show the old count"
   "where are the counters"
   "question the count with enid"
   "try the difference with lou"
   "where are the counters"
   "clear the old count with jemal"
   "where are the counters"
   "settle the options with enid"
   "what is the rule"))

(setv boots-route
 #("choose boots with enid"
   "what is the rule"
   "where are the counters"
   "count the first boot with enid"
   "where are the counters"
   "count the second boot with lou"
   "where are the counters"
   "call the boot result with jemal"))

(setv wipes-route
 #("choose wipes with lou"
   "what is the rule"
   "where are the counters"
   "count the first wipe with enid"
   "where are the counters"
   "count lous first wipe with lou"
   "where are the counters"
   "count lous second wipe with lou"
   "where are the counters"
   "call the wipe result with jemal"))

(setv walkthroughs
 {"boots-end" (+ common boots-route)
  "wipes-end" (+ common wipes-route)})

(setv optional-walkthroughs
 {"boots-end"
  (+ common
     #("hear the page story from jemal"
       "hear the mat story from enid"
       "discuss the colors with lou"
       "ask jemal what the test showed"
       "hear the boot idea from enid")
     boots-route)
  "wipes-end"
  (+ common
     #("hear the page story from jemal"
       "hear the mat story from enid"
       "discuss the colors with lou"
       "ask jemal what the test showed"
       "hear the boot idea from enid")
     wipes-route)})

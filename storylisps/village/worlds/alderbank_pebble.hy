"Mara and Elin make room for Pebble without moving the cat."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) pebble (village.fact "alderbank-pebble") brush (village.fact "alderbank-pebble-brush")
      mara (village.fact "mara-venn") elin (village.fact "elin-venn") home (village.one pebble.id "home")
      street (village.one home.id "street") box "pebble-rest-box" cloth "pebble-rest-cloth" card "pebble-rest-card")
(assert (= (get pebble.fields "species") "cat"))
(assert (= (pebble.one "owner") mara.id))
(assert (= (brush.one "owner") mara.id))
(assert (= (brush.one "used-with") pebble.id))
(assert (brush.allowed? "shift" mara.id))
(assert (not (brush.allowed? "take" elin.id)))
(assert (in mara.id (elin.targets "parent")))
(assert (= (get home.fields "access") "family"))
(setv entry-room street.id anchor-facts #("alderbank-pebble" "alderbank-pebble-brush" "mara-venn" "elin-venn" "alderbank-21-miller-row" "miller-row"))
(defn outcome [w]
 (cond (in "box-finished" w.story) "Mara placed an open box for Pebble; the cat approached and sat beside it. Elin's paper display waits for another place."
       (in "clear-finished" w.story) "Mara left Pebble's current rest place clear. Elin put her paper display on the outside table instead."
       True "Mara and Elin have not finished arranging Pebble's rest space."))
(defn care [w] "Pebble is Mara's cat at their family home. Mara handles Pebble's brush, which stays at home.")
(setv story-type
 (connected-story "Room for Pebble" street.id
  "Mara and Elin are outside their home on Miller Row. Pebble, Mara's cat, is resting inside near a place Elin hoped to use for a paper display. Mara wants to leave Pebble free to move. They can clear the current place and set Elin's display outside, or offer an open box nearby and wait to see whether Pebble uses it. Neither plan requires moving the cat."
  "Ask what each needs, set up a space with Mara's agreement, and report only what Pebble actually does."
  {"box-finished" #("offered-box" "Pebble can choose whether to use the open box.") "clear-finished" #("kept-clear" "Pebble's present rest place stays clear.")}
  #((Beat "heard" "ask-rest" mara.id
      "Mara says Pebble is her cat and is resting inside the family home. ‘I will not pick Pebble up just to make space for our plans.’ Elin wants to put her paper display near the same place. Mara says they can clear that spot or put an open box nearby and see what the cat chooses. The visitor can wait outside while Mara handles the private room."
      "Mara will not move Pebble to make room for the display." :pattern "ask ?thing about pebble")
    (Beat "hear-elin" "ask-display" elin.id
      "Elin wanted the display where the light reaches it. ‘I can put it outside, but I'll have to bring it in if the weather changes.’ She also likes the idea of a box Pebble may use. Mara says the box must remain open and the cat must be free to leave or ignore it. Elin agrees that the cat is not required to use the box."
      "Elin can move her display outside or wait to see whether Pebble approaches a box." :after #("heard") :pattern "ask ?thing about the display")
    (Beat "ask-owner-detail" "ask-owner-detail" mara.id
      "Mara says Pebble is her cat and lives with her and Elin. She checks the cat’s usual care and will handle any change inside. Elin can help prepare a box outside, but Mara will not ask a visitor to enter their family home. The cat’s pace matters more than finishing a display by a particular minute."
      "Mara is responsible for Pebble at the family home." :after #("hear-elin") :pattern "ask ?thing who cares for pebble")
    (Beat "ask-brush-detail" "ask-brush-detail" mara.id
      "Pebble’s brush belongs to Mara and is kept at home. Elin asks whether brushing would make the cat move. Mara says the plan is not a brushing session, and she will not use the brush to move Pebble. She leaves it in its place and asks Elin before using any of Elin’s display materials."
      "Mara keeps Pebble’s brush at home; the rest plan does not use it." :after #("hear-elin") :pattern "ask ?thing about the brush")
    (Beat "ask-rest-detail" "ask-rest-detail" mara.id
      "Mara last saw Pebble resting inside. That describes a moment, not a promise that the cat will remain there. Elin asks if the visitor can look through the door. Mara says the visitor can wait on the public street while she checks; the family home is not a public room. She will report what she sees rather than guess."
      "Mara last saw Pebble resting and will report any later check." :after #("hear-elin") :pattern "ask ?thing what pebble is doing")
    (Beat "ask-display-detail" "ask-display-detail" elin.id
      "Elin wants people to see the pale lines on her paper. The place inside has good light, but it is also where Pebble rests. An outside table could show the display with a different background. Elin says she is disappointed to give up her first spot, yet does not want that disappointment to become a reason to move the cat."
      "Elin values the light but does not want to displace Pebble." :after #("hear-elin") :pattern "ask ?thing why the light matters")
    (Beat "ask-box-detail" "ask-box-detail" mara.id
      "Mara says an offered box must have an open side and room for Pebble to leave. They will not put the cat inside or close the box around it. Elin can fold a cloth for the bottom and remove loose paper from the edge. The box is an option, not a command that Pebble use it."
      "An offered box stays open and Pebble may ignore or leave it." :after #("hear-elin") :pattern "ask ?thing about the box opening")
    (Beat "ask-choice-detail" "ask-choice-detail" elin.id
      "Elin says Pebble might approach the box, sit beside it, or remain elsewhere. Mara agrees and asks Elin to describe the actual movement afterward rather than guess what Pebble thinks. Elin practices saying “sat beside it” without adding “liked it.” The group can be interested in the cat without making a promise about the response."
      "Elin will record actions rather than a guessed preference." :after #("hear-elin") :pattern "ask ?thing what the cat can choose")
    (Beat "ask-weather-detail" "ask-weather-detail" elin.id
      "Elin checks the outside table and finds room for her display without covering the path. The paper will need attention if rain comes; a table outside is not the same as a dry room. Mara offers to tell her if she sees the weather change, but will not promise it cannot rain. Elin accepts that extra job if she chooses the table."
      "An outside display needs watching for rain." :after #("hear-elin") :pattern "ask ?thing about the outside table")
    (Beat "ask-light-detail" "ask-light-detail" mara.id
      "Mara holds Elin’s paper at the outside table while Elin looks from the path. The pale lines can be seen when the page is turned slightly. Mara asks whether the angle blocks a passerby. Elin moves it back from the edge and confirms there is room to pass. The group has not yet chosen where the display will stay."
      "The outside table can show the paper while leaving the path clear." :after #("hear-elin") :pattern "ask ?thing about the display light")
    (Beat "ask-time-detail" "ask-time-detail" elin.id
      "Elin can wait while Mara offers a box, but the display will need another place if Pebble stays near the first spot. She could put the display outside now and check the weather later. Neither option requires predicting the cat’s behavior. Mara asks her to choose with both jobs visible rather than promising to do everything at once."
      "Elin knows the box may delay her display while outside paper needs watching." :after #("hear-elin") :pattern "ask ?thing about waiting")
    (Beat "ask-note-detail" "ask-note-detail" mara.id
      "Mara suggests writing down what was seen and when, rather than turning one visit into a rule about Pebble. Elin asks if “Pebble sat beside the box” is enough. Mara says yes; if they instead keep the rest place clear, the card can hold the weather reminder. The same paper should not imply a box visit occurred when it did not."
      "The card will reflect the chosen plan and actual observation." :after #("hear-elin") :pattern "ask ?thing what to write")
    (Beat "ask-privacy-detail" "ask-privacy-detail" mara.id
      "Mara points to the public pavement outside 21 Miller Row. The family home is private, and she will handle any check or placement inside. Elin lives there and may accompany her. The visitor can still make a useful plan outside and hear the result. No one needs to bring Pebble outdoors for the story."
      "The visitor stays on the public street during a home check." :after #("hear-elin") :pattern "ask ?thing where the visitor waits")
    (Beat "ask-return-detail" "ask-return-detail" elin.id
      "Elin asks whether a box left unused today must be removed immediately. Mara says she will decide after watching Pebble and keeping the exit clear; one look cannot establish a permanent preference. If the display is outside, Elin will watch for rain. Both plans have a follow-up rather than a promise that everything stays the same."
      "Mara will review the box; Elin will watch an outside display." :after #("hear-elin") :pattern "ask ?thing what happens later")
    (Beat "ask-cloth-detail" "ask-cloth-detail" elin.id
      "Elin finds a soft folded cloth that fits inside the box without covering its open side. Mara asks her to remove a loose strip of paper from the rim. Elin puts the cloth beside the box until they choose that plan. Nothing has been placed around Pebble."
      "The optional cloth fits without blocking the box opening." :after #("hear-elin") :pattern "ask ?thing about the cloth")
    (Beat "ask-space-detail" "ask-space-detail" mara.id
      "Mara checks that the outside table and any visitor leave the pavement clear. Elin shifts a bag toward the wall so a neighbor can pass without stepping into the road. The box, if chosen, will go inside under Mara’s care rather than becoming an obstacle on the street. They make the choice after clearing the path."
      "The group kept the public pavement clear." :after #("hear-elin") :pattern "ask ?thing about the path")
    (Beat "box-choice" "choose-box" mara.id
      "Mara chooses to offer an open box near, not over, Pebble's resting place. Elin gives up the nearby display spot for now. Mara will place the box inside herself; Elin can help prepare it outside. Pebble may ignore it, and the group will not pick up the cat to complete the plan."
      "Mara chose an optional box; Elin's display waits for another place." :after #("hear-elin") :group "space" :reveal #(#(box street.id) #(cloth street.id)) :pattern "choose the open box with ?thing")
    (Beat "box-check" "check-box" elin.id
      "Elin puts a folded cloth in the box and checks that its open side is not blocked. Mara removes a loose bit of paper that could catch on the edge. ‘We can leave the exit clear and see what Pebble does,’ she says. Elin puts her display aside rather than crowding the box."
      "The box has an open side and a folded cloth, with no cat placed inside." :after #("box-choice") :pattern "check the box with ?thing")
    (Beat "box-visit" "place-box" mara.id
      "Mara takes the box inside while you wait on the public street. Elin goes with her. They return and report that Pebble approached the box, sniffed it, and sat beside it rather than inside. Mara left it open and did not move the cat. Elin says her display can wait while they find a different place for it."
      "Pebble approached and sat beside the offered box; Mara did not move the cat." :after #("box-check") :pattern "ask ?thing to place the box")
    (Beat "box-finished" "record-box" elin.id
      "Elin writes ‘Pebble sat beside the box’ on the card. She does not write that Pebble likes or dislikes it; the group saw one visit, not a permanent preference. Mara keeps the card and the box at home. Elin takes her display to find another place, accepting that the first spot is not available now."
      "Elin recorded the observed visit; her display needs a different place." :after #("box-visit") :reveal #(#(card mara.id) #(box mara.id) #(cloth mara.id)) :pattern "record the box visit with ?thing")
    (Beat "clear-choice" "choose-clear" elin.id
      "Elin chooses to leave Pebble's current place clear and put her display on an outside table. Mara checks the cat herself; the group does not need to enter the family home. Elin gains a place for the display but will need to watch the weather and bring the paper in if it changes."
      "Elin chose an outside display and left Pebble's current rest place clear." :after #("hear-elin") :group "space" :reveal #(#(card street.id)) :pattern "choose the outside display with ?thing")
    (Beat "clear-check" "check-place" mara.id
      "Mara looks inside and returns to say Pebble is still resting. She left the brush at home and did not disturb the cat. Outside, Elin puts her display away from the table edge and makes sure the public path stays clear. She asks Mara to tell her if rain comes while she is inside."
      "Mara checked without disturbing Pebble; Elin placed the display outside." :after #("clear-choice") :pattern "check the rest place with ?thing")
    (Beat "clear-note" "write-weather" elin.id
      "Elin writes ‘bring the paper inside if it rains’ on the card. Mara agrees to tell her if the weather changes, but cannot promise the paper will remain dry without anyone watching. The card sits beside the display rather than in Pebble's rest place. The group keeps the cat's space clear."
      "Elin made a weather reminder for the outside display." :after #("clear-check") :pattern "write the weather note with ?thing")
    (Beat "clear-finished" "finish-clear" mara.id
      "Pebble's resting place remains clear inside. Elin's display is on the outside table, with a reminder to bring it in if rain comes. Mara keeps responsibility for Pebble and the brush. Elin has her display ready sooner, but must watch the paper instead of leaving it unattended."
      "Elin displayed the paper outside while Mara left Pebble's rest space clear." :after #("clear-note") :reveal #(#(card elin.id)) :pattern "finish the clear space with ?thing"))
  :rooms [street.id] :cast {mara.id street.id elin.id street.id}
  :props {box None cloth None card None}
  :local {box (Entity "feature" "the open rest box" #("box") "A box with an open side and room to leave.") cloth (Entity "item" "the folded cloth" #("cloth") "A soft cloth for the optional box.") card (Entity "item" "the rest plan card" #("card") "A place for an observation or weather reminder.")}
  :fixtures [box cloth card] :aliases {mara.id #("mara") elin.id #("elin")}
  :answers {"what happened with pebble" outcome "who cares for pebble" care "where is the rest card" (fn [w] (at-item w card)) "where is the box" (fn [w] (at-item w box))} :village village))
(setv walkthroughs {"box-finished" #("ask mara about pebble" "ask elin about the display" "choose the open box with mara" "check the box with elin" "ask mara to place the box" "record the box visit with elin")
 "clear-finished" #("ask mara about pebble" "ask elin about the display" "choose the outside display with elin" "check the rest place with mara" "write the weather note with elin" "finish the clear space with mara")})
(setv optional-walkthroughs {"box-finished" #("ask mara about pebble" "ask elin about the display" "ask mara who cares for pebble" "ask mara about the brush" "ask mara what pebble is doing" "ask elin why the light matters" "ask mara about the box opening" "ask elin what the cat can choose" "ask elin about the outside table" "ask mara about the display light" "ask elin about waiting" "ask mara what to write" "ask mara where the visitor waits" "ask elin what happens later" "ask elin about the cloth" "ask mara about the path" "choose the open box with mara" "check the box with elin" "ask mara to place the box" "record the box visit with elin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

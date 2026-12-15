"A paper boat finds two places to land."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "birchfield-21-birch-walk-doormat")
      home (v.fact "birchfield-21-birch-walk")
      street (v.fact "birch-walk")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell")
      tray "bell-boat-tray"
      boat "bell-boat-paper-boat"
      ticket "bell-boat-ticket"
      board "bell-boat-landing-board"
      counter "bell-boat-shop-counter")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.one "owner") home.id)))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get lee.fields "pronouns") "they")
             (= (get oona.fields "pronouns") "she")))
(assert (and (in lee.id (iona.targets "child"))
             (in oona.id (iona.targets "child"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("birchfield-21-birch-walk-doormat"
                     "birchfield-21-birch-walk"
                     "birch-walk"
                     "iona-bell"
                     "lee-bell"
                     "oona-bell"))

(defn boat-place [w]
  (at-item w boat))

(defn ticket-place [w]
  (at-item w ticket))

(defn mat-place [w]
  (at-item w mat.id))

(defn launch-state [w]
  (if (in "try-launch" w.story)
    "Lee tried to slide the boat across the tray. Its folded end caught at the edge; it didn't launch."
    "Lee hasn't tried the launch yet."))

(defn mat-memory [w]
  (if (in "hear-mat" w.story)
    "Iona saw the red, oval coir mat at home before coming out. It stays there for wiping feet."
    "Iona hasn't yet told you what she saw at home."))

(defn lee-plan [w]
  (cond
    (in "change-mind" w.story)
      "Lee wanted to give the boat a bigger push, but the tear changed their mind. They want to lift it instead."
    (in "try-launch" w.story)
      "Lee's first thought is to give the boat a bigger push."
    True
      "Lee wants the boat to make a quick journey."))

(defn play-choice [w]
  (cond
    (in "choose-journey" w.story)
      "You chose the journey. The landing board is the boat's destination."
    (in "choose-shop" w.story)
      "You chose the shop. The counter is where the boat will be displayed."
    (in "offer-places" w.story)
      "Oona has offered a journey to the board or a shop at the counter. You haven't chosen."
    True
      "Oona hasn't offered the two places yet."))

(setv story-type
  (connected-story
    "Oona's Boat and the Red Shore"
    street.id
    "A paper boat bumps against the edge of a tray, and Oona cries, ‘The shore won't let it land!’ She and Lee have brought their game onto Birch Walk with Iona. Oona wants you to be the passenger who decides where the boat goes. Lee is ready to send it off at once."
    "Find out why the boat is caught, then choose what happens to it."
    {"journey-end" #("boat-at-landing"
                     "The paper boat rests at its landing, with the ticket inside.")
     "shop-end" #("boat-at-shop"
                  "The paper boat is on the shop counter, beside its ticket.")}
    #(
      (Beat "join-game" "join-game" oona.id
        "Oona holds out an empty hand as if helping you aboard. ‘You're my passenger. You can choose where we go, but you have to tell me before we arrive.’ The paper boat sits in a shallow tray on the pavement. Lee crouches beside it, ready to send it across. Iona stands near the children, with a smile at the space Oona has left for you."
        "Oona invited the visitor to choose the boat's destination."
        :pattern "answer ?thing about the boat")

      (Beat "try-launch" "try-launch" lee.id
        "Lee gives the boat a quick push. Its folded end catches at the tray's edge, and the little boat stops so suddenly that the other end lifts. Nothing goes over. ‘It needs a bigger push,’ Lee says, putting a finger behind it again. Oona catches their sleeve. ‘Wait. My passenger hasn't even had a ticket.’ The boat stays in the tray."
        "Lee's attempt to launch stopped at the tray edge."
        :after #("join-game")
        :pattern "try the launch with ?thing")

      (Beat "trace-tear" "trace-tear" oona.id
        "Oona points to a small tear at the folded end. ‘It wasn't like that when I made it.’ She carefully traces the air above the tear, not the paper itself. Lee leans closer and sees a corner caught under the fold. ‘I thought that was just a shadow,’ they say. Oona asks you to keep the tray still while she points it out."
        "Oona showed the tear and the corner caught beneath the fold."
        :after #("try-launch")
        :pattern "trace the tear with ?thing")

      (Beat "hear-mat" "hear-mat" iona.id
        "Iona says Oona first called their red doormat the far shore. ‘I saw the boat there before we came out,’ she says. ‘Oona wanted to bring the mat along, but we need it at home for wiping feet.’ The oval coir mat stayed where it was. Oona chose a tray for the game instead, though its raised edge wasn't in her plan."
        "Iona described the mat she saw at home and why it stayed there."
        :after #("trace-tear")
        :pattern "hear about the shore from ?thing")

      (Beat "change-mind" "change-mind" lee.id
        "You point from the caught corner to the tear. Lee takes their finger away from the boat. ‘Oh. I thought it was just stuck because I hadn't pushed hard enough. A bigger push might make that tear longer.’ They smile at Oona. ‘All right, captain. Let's lift it when we know where it's going.’ Oona releases their sleeve and gives a small bow."
        "Lee changed their mind about pushing after seeing the caught corner."
        :after #("trace-tear" "hear-mat")
        :pattern "show the caught corner to ?thing")

      (Beat "free-ticket" "free-ticket" oona.id
        "Oona eases the caught corner out from under the fold. A tiny paper ticket comes with it, and she lays the ticket on the tray beside the boat. ‘That's where it went! I put it there before I tried the red shore.’ The tear is still visible. Lee watches her hands. This time nobody tries to send the boat anywhere."
        "Oona freed the ticket and placed it beside the boat."
        :after #("change-mind")
        :reveal #(#(ticket tray))
        :pattern "free the folded corner with ?thing")

      (Beat "offer-places" "offer-places" oona.id
        "Oona points to a flat board and then to a small counter, both set beside the tray. ‘The board can be the far shore. Or the counter can be a shop, and the boat can be the best thing in the window.’ Lee likes the long journey; Oona likes the shop. They both turn to their passenger. The boat remains in the tray."
        "Oona offered a journey to the board or a display at the counter."
        :after #("free-ticket")
        :pattern "hear the two places from ?thing")

      (Beat "choose-journey" "choose-journey" lee.id
        "You choose the journey to the board. Lee makes a low sound like a boat's warning signal, then stops and looks at Oona. ‘Captain, may our passenger carry it?’ Oona nods. ‘Only as far as the shore. I'll bring the ticket when it lands.’ The boat is still in the tray; choosing the journey hasn't moved it."
        "The visitor chose the journey, with the boat still in the tray."
        :after #("offer-places")
        :group "boat-destination"
        :pattern "choose the journey with ?thing")

      (Beat "lift-journey" "lift-journey" oona.id
        "At Oona's nod, you lift the paper boat from the tray. It is light against your hands, and the torn fold opens a little without catching. Lee walks a finger along the pavement beside you. ‘Deep water here,’ they say. Oona holds the ticket ready at the tray. The board is close enough to reach without taking a long step."
        "The visitor lifted the boat for the journey."
        :after #("choose-journey")
        :reveal #(#(boat "pack"))
        :pattern "lift the boat for the journey with ?thing")

      (Beat "land-boat" "land-boat" lee.id
        "You lower the boat onto the flat board. It settles without a bump, its torn end facing the open pavement. Lee gives the warning sound again, much softer this time. ‘We've made it to the red shore,’ they say. Oona points out that the board isn't red. ‘It is for today,’ Lee replies, and she accepts that with a smile."
        "The visitor placed the boat on the landing board."
        :after #("lift-journey")
        :carry #(boat)
        :reveal #(#(boat board))
        :pattern "land the boat with ?thing")

      (Beat "send-ticket" "send-ticket" oona.id
        "Oona picks the ticket up from the tray and sets it inside the boat on the board. ‘There. Now we know who arrived.’ Lee bends to read the little mark on it, although the ticket has no words. ‘One passenger,’ they say. Oona taps the board beside the boat. ‘And one captain, who didn't need a ticket at all.’"
        "Oona placed the ticket inside the boat at the landing."
        :after #("land-boat")
        :reveal #(#(ticket boat))
        :pattern "send the ticket with ?thing")

      (Beat "journey-end" "journey-end" lee.id
        "Lee holds an imaginary rope while Oona steps away from the board. ‘You can come ashore now,’ they tell you. Iona offers her hand as if the last step were a very long one. Oona laughs and takes the hand instead. The boat stays on the board with the ticket inside, ready for its passengers to imagine what comes next."
        "The journey ended with the ticket in the boat on the board."
        :after #("send-ticket")
        :pattern "finish the journey with ?thing")

      (Beat "choose-shop" "choose-shop" oona.id
        "You choose Oona's shop. She presses her hands together and looks at the little counter. ‘The boat can be in the window, and the ticket can be its price. You don't need to pay. You just need to ask a good question.’ Lee considers this and says they would like to be the first customer. The boat is still in the tray."
        "The visitor chose the shop, with the boat still in the tray."
        :after #("offer-places")
        :group "boat-destination"
        :pattern "choose the shop with ?thing")

      (Beat "lift-shop" "lift-shop" lee.id
        "You lift the paper boat from the tray for the shop. Lee holds an imaginary door for you, standing very straight. ‘Mind the bell,’ they say, and make a bright ringing sound. Oona laughs so hard that she has to start her shop voice again. The ticket stays on the tray while you carry the boat toward the counter."
        "The visitor lifted the boat for the shop."
        :after #("choose-shop")
        :reveal #(#(boat "pack"))
        :pattern "lift the boat for the shop with ?thing")

      (Beat "stock-boat" "stock-boat" oona.id
        "You set the boat on the counter. Oona moves her face close to the imaginary window and then steps back. ‘I can see it from the street,’ she says. Lee asks whether the shop has anything else for sale. ‘Not yet. This is a very small shop.’ She turns the boat with one careful finger so its open side faces the customer."
        "The visitor placed the boat on the shop counter."
        :after #("lift-shop")
        :carry #(boat)
        :reveal #(#(boat counter))
        :pattern "stock the boat with ?thing")

      (Beat "set-price" "set-price" oona.id
        "Oona fetches the ticket from the tray and sets it on the counter beside the boat. ‘That's the price,’ she says. Lee peers at the blank paper. ‘It doesn't say how much.’ Oona thinks for a moment. ‘It says you have to ask a question. The paper knows, even if you can't read it.’ Iona hides a smile behind her hand."
        "Oona placed the ticket beside the boat as its price."
        :after #("stock-boat")
        :reveal #(#(ticket counter))
        :pattern "set the price with ?thing")

      (Beat "shop-end" "shop-end" lee.id
        "Lee rings the imaginary bell and asks, ‘Can a boat go on a journey if nobody pushes it?’ Oona treats the question as very important. ‘Yes. The customer can carry it.’ She leaves the boat and its ticket on the counter and gives you a small bow. Iona asks when the shop closes. ‘Not until we run out of questions,’ Oona says."
        "The shop opened with the boat and ticket on the counter."
        :after #("set-price")
        :pattern "visit the shop with ?thing")

      (Beat "voice-game" "voice-game" lee.id
        "Lee shows you their boat voice: a low hum, followed by a little squeak. ‘The squeak is the bell. I haven't decided what the hum is yet.’ Oona says it might be the water talking. Lee tries the sound again, this time with a pause between the two parts. Iona says she likes the pause because it gives the passenger time to answer."
        "Lee shared the sounds they use for the game."
        :after #("join-game")
        :pattern "hear the boat voice from ?thing")

      (Beat "mat-detail" "mat-detail" iona.id
        "Iona remembers Oona kneeling beside the mat before they came out. ‘She liked its round edge. She said a boat could sail around it and never come to a corner.’ Iona's voice is soft, but Oona hears and says, ‘That's still true.’ The mat Iona saw is red and plain; the children have made the rest of the shore themselves."
        "Iona recalled why Oona liked the round edge of the mat."
        :after #("hear-mat")
        :pattern "hear the round edge story from ?thing")

      (Beat "tear-story" "tear-story" oona.id
        "Oona says she folded the ticket into the boat because she didn't want it to blow away. ‘Then I couldn't find it. I thought Lee had taken it.’ She gives Lee a look of apology. ‘Sorry. It was my hiding place.’ Lee says they didn't know where it was either, and Oona tells them they can choose the next hiding place."
        "Oona explained where she had hidden the ticket."
        :after #("free-ticket")
        :pattern "hear the ticket story from ?thing")

      (Beat "lee-reason" "lee-reason" lee.id
        "Lee holds two fingers a little way apart to show how small the caught corner looked. ‘I nearly missed it. I was watching the other end because that's where I pushed.’ They turn their hand over. ‘Oona saw the tear first. I thought a faster boat would be more fun, but not if it came apart before we could play.’"
        "Lee explained why they first missed the caught corner."
        :after #("change-mind")
        :pattern "hear what changed from ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {iona.id street.id lee.id street.id oona.id street.id}
    :props {mat.id home.id
            tray street.id
            boat tray
            ticket None
            board street.id
            counter street.id}
    :local {tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a raised edge.")
            boat (Entity "item" "the paper boat" #("boat")
                   "A small paper boat with a fold at one end.")
            ticket (Entity "feature" "the paper ticket" #("ticket")
                     "A tiny piece of paper with a little mark on it.")
            board (Entity "feature" "the landing board" #("board" "landing")
                    "A flat board beside the tray.")
            counter (Entity "feature" "the shop counter" #("counter")
                      "A small counter beside the tray.")}
    :fixtures [mat.id tray boat ticket board counter]
    :open-holders {tray "in" boat "in" board "on" counter "on"}
    :aliases {iona.id #("iona") lee.id #("lee") oona.id #("oona")
              mat.id #("doormat" "mat")}
    :answers {"where is the boat" boat-place
              "where is the ticket" ticket-place
              "where is the doormat" mat-place
              "what happened at the tray" launch-state
              "what did iona see" mat-memory
              "what does lee want" lee-plan
              "what did i choose" play-choice}
    :village v))

(setv common #("answer oona about the boat"
               "try the launch with lee"
               "trace the tear with oona"
               "hear about the shore from iona"
               "show the caught corner to lee"
               "free the folded corner with oona"
               "hear the two places from oona"))

(setv journey #("choose the journey with lee"
                "where is the boat"
                "lift the boat for the journey with oona"
                "where is the boat"
                "where is the boat"
                "land the boat with lee"
                "where is the boat"
                "send the ticket with oona"
                "finish the journey with lee")
      shop #("choose the shop with oona"
             "where is the boat"
             "lift the boat for the shop with lee"
             "where is the boat"
             "where is the boat"
             "stock the boat with oona"
             "where is the boat"
             "set the price with oona"
             "visit the shop with lee"))

(setv walkthroughs
  {"journey-end" (+ common journey)
   "shop-end" (+ common shop)})

(setv optional-walkthroughs
  {"journey-end" (+ common
                    #("hear the boat voice from lee"
                      "hear the round edge story from iona"
                      "hear the ticket story from oona"
                      "hear what changed from lee")
                    journey)
   "shop-end" (+ common
                 #("hear the boat voice from lee"
                   "hear the round edge story from iona"
                   "hear the ticket story from oona"
                   "hear what changed from lee")
                 shop)})

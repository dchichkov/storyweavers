"An audible round outside the Tin Box."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "school-brae-kiosk-tin-box")
      lane (v.fact "cress-lane")
      kiosk (v.fact "school-brae-kiosk")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      sam (v.fact "sam-flint")
      tray "tin-round-tray"
      mat "tin-round-mat"
      cup "tin-round-cup"
      disc "tin-round-disc"
      bell "tin-round-bell")

(assert (= (box.one "building") kiosk.id))
(assert (= (get box.fields "use") "wait"))
(assert (= (lane.attribute "access") "open"))
(assert (kiosk.allowed? "manage" ava.id))
(assert (= #((get ava.fields "pronouns") (get beth.fields "pronouns")
             (get sam.fields "pronouns"))
           #("she" "she" "they")))

(setv entry-room lane.id
      anchor-facts #("school-brae-kiosk-tin-box" "cress-lane"
                     "school-brae-kiosk" "ava-watt" "beth-knox" "sam-flint"))

(defn disc-place [w] (at-item w disc))
(defn bell-place [w] (at-item w bell))

(defn round-role [w]
  (cond
    (in "change-roles" w.story)
      "Sam is the caller now. You are playing by listening and touch."
    (in "notice-ring" w.story)
      "Sam is playing by listening; Ava, Beth and you can see the game."
    True
      "Sam has not yet explained the listening round."))

(defn silent-test [w]
  (cond
    (in "hear-mistake" w.story)
      "Earlier, you moved the round piece silently. Sam guessed it was still on the tray and was wrong."
    (in "silent-move" w.story)
      "You moved the round piece silently; Sam has not yet told you where they think it is."
    (in "offer-signal" w.story)
      "Beth has asked you to try your hand signal before deciding whether it will work."
    True
      "The silent test has not happened."))

(defn destination [w]
  (cond
    (in "tray-finish" w.story)
      "The round ended with the round piece on the tray."
    (in "cup-finish" w.story)
      "The round ended with the round piece in the cup."
    (in "move-tray" w.story)
      "You chose the tray and moved the round piece there."
    (in "move-cup" w.story)
      "You chose the cup and moved the round piece inside it."
    (in "choose-tray" w.story)
      "You chose the tray, but have not moved the round piece there yet."
    (in "choose-cup" w.story)
      "You chose the cup, but have not moved the round piece there yet."
    True
      "No destination has been chosen for the second half."))

(defn round-stage [w]
  (cond
    (or (in "tray-finish" w.story) (in "cup-finish" w.story))
      "The round is over."
    (in "change-roles" w.story)
      "The first half is over. Sam is calling the second half."
    (in "follow-call" w.story)
      "The first move of the round is complete; the roles have not changed yet."
    (in "start-round" w.story)
      "The round has begun, but the first called move is still ahead."
    (in "set-bell" w.story)
      "The bell is ready; the round has not begun."
    True
      "The round has not begun."))

(setv story-type
  (connected-story
    "Sam Calls the Tin Box Round"
    lane.id
    "Clank! A round wooden piece jumps across a tray as Ava comes out onto Cress Lane. Beth catches the tray before it tips. Sam laughs, then closes their eyes: they want to play a round by sound alone. The tray and its game came out of the Tin Box, the kiosk's public waiting place. Ava wants a quick round; Beth wants the moves to be clear."
    "Help the players make a round that can be followed by sound, then change roles halfway through."
    {"tray-finish" #("disc-on-tray" "The round piece rests on the tray at the end of the round.")
     "cup-finish" #("disc-in-cup" "The round piece rests inside the cup at the end of the round.")}
    #(
      (Beat "notice-ring" "notice-ring" ava.id
        "Ava steadies the tray against the low mat. ‘That was louder than I meant,’ she says with a smile. The round piece lies on the tray, and Beth has a little bell in her hand. Sam keeps their eyes closed. ‘Let me hear where things go,’ they say. Ava wants to start at once, but waits for your idea."
        "Sam chose to play the first half by listening."
        :pattern "catch the sound with ?thing")
      (Beat "offer-signal" "offer-signal" beth.id
        "You suggest a hand signal for each move. Beth shakes her head. ‘Sam has their eyes closed. A hand in the air won't tell them where the round piece went.’ Ava says a signal would be quick; Beth asks you to try a silent move first. Sam is willing to guess where the round piece ends up."
        "Beth did not agree with a signal Sam could not hear."
        :after #("notice-ring")
        :pattern "offer a hand signal to ?thing")
      (Beat "silent-move" "silent-move" beth.id
        "At Beth's nod, you slide the round piece from the tray onto the mat. You lift it just enough that the wood makes no tap on the tray. Sam keeps their eyes closed, listening to the steps on the lane. Ava looks ready to speak, but Beth raises a finger. The round piece is now on the mat."
        "The silent test moved the round piece from the tray to the mat."
        :after #("offer-signal") :reveal #(#(disc mat))
        :pattern "slide the disc beside ?thing")
      (Beat "hear-mistake" "hear-mistake" sam.id
        "‘Still on the tray,’ Sam says. They open their eyes and find the round piece on the mat instead. ‘I heard a boot, not the round piece. I thought nothing had moved.’ Ava presses her lips together, then laughs at her own quick nod to your idea. Beth says, ‘Now we know what the quiet move left out.’"
        "Sam's guess after the silent move was wrong."
        :after #("silent-move")
        :pattern "hear the guess from ?thing")
      (Beat "reset-disc" "reset-disc" ava.id
        "You lift the round piece back onto the tray. It makes a small wooden knock this time. Sam hears it and points toward the tray before opening their eyes. ‘That tells me something moved,’ they say, ‘though not what you meant it to do.’ Ava turns the tray so its long edge is beside the mat."
        "The round piece returned to the tray with a knock."
        :after #("hear-mistake") :reveal #(#(disc tray))
        :pattern "reset the disc with ?thing")
      (Beat "set-bell" "set-bell" beth.id
        "Beth sets her little bell on the tray beside the round piece. ‘One tap for the tray, two for the cup,’ she says. The cup stands at the far edge of the mat. Ava tries one tap: a clear, short ring hangs in the air. Sam asks for a pause between taps, so two won't sound like one long rattle."
        "Beth placed the bell on the tray and offered two distinct calls."
        :after #("reset-disc") :reveal #(#(bell tray))
        :pattern "set the bell with ?thing")
      (Beat "start-round" "start-round" ava.id
        "Ava taps the bell twice, with a pause between the bright notes. Sam closes their eyes again. ‘Cup,’ they say, then stop. The round piece is still on the tray. Ava grins. ‘That's the call. You get to tell our visitor what to do with it.’ Beth keeps her hands clear of the game."
        "Ava called the cup while Sam listened."
        :after #("set-bell")
        :pattern "start the round with ?thing")
      (Beat "follow-call" "follow-call" sam.id
        "‘Move it to the mat first,’ Sam says. ‘I want to hear where your hand starts.’ You slide the round piece from the tray to the mat. The wood gives a soft scrape, then stops. Sam points to the sound. ‘There. We can leave the cup for the next half.’ Ava looks surprised, but lets the round piece stay on the mat."
        "You moved the round piece to the mat at Sam's request."
        :after #("start-round") :reveal #(#(disc mat))
        :pattern "follow the call from ?thing")
      (Beat "change-roles" "change-roles" sam.id
        "Sam opens their eyes. ‘My turn to call. Will you listen now?’ You close your eyes and find the edge of the mat with your fingertips. Sam can see the round piece; you will use their bell calls and the shapes under your hands. Beth shifts the cup a little closer to the mat without moving the round piece."
        "Sam became the caller and the visitor became the listener."
        :after #("follow-call")
        :pattern "change roles with ?thing")

      (Beat "choose-tray" "choose-tray" sam.id
        "You ask to try for the tray. Sam says, ‘All right. I'll call it, and you can find the long wooden edge.’ One bell note rings beside you. Beth keeps quiet while it grows faint. Your fingertips are still on the mat; choosing the tray has not moved the round piece."
        "The visitor chose the tray; the round piece remains on the mat."
        :after #("change-roles") :group "destination-choice"
        :pattern "choose the tray with ?thing")
      (Beat "move-tray" "move-tray" ava.id
        "You find the round piece on the mat and follow the long edge with your free hand. ‘A little farther,’ Ava says. You lift the round piece onto the tray, where it lands with a wooden knock. Sam taps the bell once more. The round piece is on the tray now, beside the bell; the mat is clear."
        "The visitor moved the round piece from the mat onto the tray."
        :after #("choose-tray") :reveal #(#(disc tray))
        :pattern "move toward the tray with ?thing")
      (Beat "test-tray" "test-tray" beth.id
        "Beth taps the tray's edge with a finger. You feel the little knock through the wood and find the round piece beside the bell. ‘That's the long edge,’ she says. Sam asks you not to open your eyes yet; they want to know whether the sound and the shape together gave you enough to make the move."
        "The visitor checked the tray by sound and touch."
        :after #("move-tray")
        :pattern "test the wooden edge with ?thing")
      (Beat "tray-finish" "tray-finish" sam.id
        "‘Tray,’ you say, and open your eyes. Sam points to the round piece beside the bell. Ava gives the tray a gentle tap, making the bell answer with a thin ring. ‘A quick round after all,’ she says. Beth smiles. Sam leaves the round piece where you placed it, ready for anyone who wants another turn."
        "The round ended with the round piece on the tray."
        :after #("test-tray")
        :pattern "finish the tray round with ?thing")

      (Beat "choose-cup" "choose-cup" sam.id
        "You ask to try for the cup. Sam says, ‘Two taps, with a little space between.’ The bell rings, rests, and rings again. Beth touches the cup's rim so you can hear where she is, then takes her hand away. The round piece remains on the mat; you have chosen a destination, not moved it."
        "The visitor chose the cup; the round piece remains on the mat."
        :after #("change-roles") :group "destination-choice"
        :pattern "choose the cup with ?thing")
      (Beat "move-cup" "move-cup" beth.id
        "You find the round piece, then follow the mat to the cup. Its round rim feels quite different from the tray's long edge. You lift the round piece over the rim and let it settle inside with a small clack. Beth says, ‘That's it.’ Sam gives two spaced taps. The round piece is now in the cup."
        "The visitor moved the round piece from the mat into the cup."
        :after #("choose-cup") :reveal #(#(disc cup))
        :pattern "move toward the cup with ?thing")
      (Beat "test-cup" "test-cup" ava.id
        "Ava asks you to touch the rim again. Your finger finds the round piece below it, resting against the bottom of the cup. She gives the cup a gentle tap, and the sound is shorter than the ring of the bell. ‘I thought the calls would slow us down,’ she says. ‘I could hear exactly when you found it.’"
        "The visitor checked the round piece inside the cup by touch."
        :after #("move-cup")
        :pattern "test the round rim with ?thing")
      (Beat "cup-finish" "cup-finish" sam.id
        "‘Cup,’ you say, and open your eyes. Sam points to the round piece inside it. Beth lifts her hands in silent excitement, then laughs and says, ‘That one was for everyone who could see me.’ Ava taps the bell twice, slowly. Sam leaves the round piece in the cup for the next player to find."
        "The round ended with the round piece in the cup."
        :after #("test-cup")
        :pattern "finish the cup round with ?thing")

      (Beat "ask-wait" "ask-wait" ava.id
        "Ava points back toward the kiosk. ‘We were waiting in the Tin Box, and Beth had this little game with her. I wanted some air, so we brought it outside.’ She brushes a hand across the tray's edge. ‘I nearly sent the round piece into the lane when I came out. That first clank was me, not a carefully devised call.’"
        "Ava explained the unexpected first clank."
        :after #("notice-ring")
        :pattern "ask ?thing about the first clang")
      (Beat "ask-guess" "ask-guess" sam.id
        "Sam rubs their thumb along the mat. ‘During that quiet test, I heard a boot and guessed the round piece had stayed on the tray. I didn't hear the move itself.’ They smile at Beth. ‘You could have waved both arms, and I'd still have made the same guess with my eyes shut.’"
        "Sam described what they heard during the silent test."
        :after #("hear-mistake")
        :pattern "ask ?thing about the quiet test")
      (Beat "ask-calls" "ask-calls" beth.id
        "Beth holds up one finger, then two, before speaking. ‘One bell tap means the tray; two spaced taps mean the cup. The words matter too, if somebody wants to ask.’ She lets the bell rest. ‘A rattle could be either. That's why Sam asked for space between the notes, and I think they're right.’"
        "Beth explained the two calls and the pause between taps."
        :after #("set-bell")
        :pattern "ask ?thing about the bell calls")
      (Beat "ask-scrape" "ask-scrape" ava.id
        "‘I expected Sam to send the round piece straight to the cup,’ Ava says. ‘Instead, they asked for the mat first, so they could hear the scrape from the tray.’ She touches the edge of the mat. ‘That gave us a place to stop halfway. I wouldn't have thought of it if I'd rushed on.’"
        "Ava recalled why the first called move stopped on the mat."
        :after #("follow-call")
        :pattern "ask ?thing about the scrape")
      (Beat "ask-caller" "ask-caller" sam.id
        "Sam says, ‘When I was listening, I wanted someone to tell me what the sounds meant. Now I'm calling, I can watch your hands and leave time between the taps.’ They hold the bell lightly without moving it. ‘If you want the call again, ask. I can wait while you find the edges.’"
        "Sam described the change from listener to caller."
        :after #("change-roles")
        :pattern "ask ?thing about calling")
    )
    :rooms [lane.id]
    :cast {ava.id lane.id beth.id lane.id sam.id lane.id}
    :props {tray lane.id mat lane.id cup lane.id disc tray bell beth.id}
    :local {
      tray (Entity "feature" "the wooden tray" #("tray")
        "A wooden tray with a long edge.")
      mat (Entity "feature" "the game mat" #("mat")
        "A low mat beside the tray.")
      cup (Entity "feature" "the game cup" #("cup")
        "A small cup with a round rim, beside the mat.")
      disc (Entity "feature" "the wooden disc" #("disc")
        "A small round wooden piece used for the round.")
      bell (Entity "feature" "the little bell" #("bell")
        "A little bell with a clear, short ring.")}
    :fixtures [tray mat cup disc bell]
    :open-holders {tray "on" mat "on" cup "in"}
    :aliases {ava.id #("ava") beth.id #("beth") sam.id #("sam")}
    :answers {
      "where is the disc" disc-place
      "where is the bell" bell-place
      "who is listening" round-role
      "what happened in the silent test" silent-test
      "what destination was chosen" destination
      "how far has the round gone" round-stage}
    :village v))

(setv common
  #("catch the sound with ava"
    "offer a hand signal to beth"
    "slide the disc beside beth"
    "hear the guess from sam"
    "reset the disc with ava"
    "set the bell with beth"
    "start the round with ava"
    "follow the call from sam"
    "change roles with sam"))

(setv walkthroughs
  {"tray-finish"
    (+ common #("choose the tray with sam"
                "move toward the tray with ava"
                "test the wooden edge with beth"
                "finish the tray round with sam"))
   "cup-finish"
    (+ common #("choose the cup with sam"
                "move toward the cup with beth"
                "test the round rim with ava"
                "finish the cup round with sam"))})

(setv optional-walkthroughs
  {"tray-finish"
    #("catch the sound with ava"
      "ask ava about the first clang"
      "offer a hand signal to beth"
      "slide the disc beside beth"
      "hear the guess from sam"
      "ask sam about the quiet test"
      "reset the disc with ava"
      "set the bell with beth"
      "ask beth about the bell calls"
      "start the round with ava"
      "follow the call from sam"
      "ask ava about the scrape"
      "change roles with sam"
      "ask sam about calling"
      "choose the tray with sam"
      "move toward the tray with ava"
      "test the wooden edge with beth"
      "finish the tray round with sam")})

"A sound round at Nell's doorstep."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "dovecote-21-dove-street-doormat")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed")
      pebble "door-sound-pebble"
      tin "door-sound-tin"
      tray "door-sound-tray"
      screen "door-sound-screen")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("dovecote-21-dove-street-doormat"
                     "dovecote-21-dove-street"
                     "dove-street"
                     "nell-reed"
                     "jo-reed"))

(defn pebble-place [w]
  (at-item w pebble))

(defn mat-place [w]
  "The green coir mat is at the doorstep of 21 Dove Street. It has not moved.")

(defn listener-state [w]
  (if (in "change-turn" w.story)
    "Jo is making the next sound. You have the listening turn."
    "Jo has the listening turn. Nell is making the sounds."))

(defn first-guess [w]
  (cond
    (in "name-sound" w.story)
      "Jo first guessed the tin, but Nell had tapped the mat. Later, Jo heard the pebble ring against the tin."
    (in "miss-sound" w.story)
      "Jo guessed the tin. Nell says she tapped the mat with her boot instead."
    True
      "Jo is still trying to name Nell's first sound."))

(defn chosen-sound [w]
  (cond
    (in "ring-stone" w.story)
      "Jo made the tin ring; the pebble is in the tin."
    (in "scrape-stone" w.story)
      "Jo drew the pebble across the wooden tray; it is on the tray."
    (in "choose-ring" w.story)
      "You asked for a ring. Jo still has the pebble."
    (in "choose-scrape" w.story)
      "You asked for a scrape. Jo still has the pebble."
    (in "change-turn" w.story)
      "Jo has the pebble, but you have not chosen the next sound."
    True
      "Jo has not yet taken the turn making the sound."))

(defn sound-state [w]
  (cond
    (in "ring-stone" w.story)
      "The last game sound was a ring from the tin."
    (in "scrape-stone" w.story)
      "The last game sound was a scrape across the tray."
    (in "test-ring" w.story)
      "The last game sound was the pebble tapping the tin."
    (in "miss-sound" w.story)
      "The first game sound was Nell's boot tapping the mat."
    True
      "Nell has just made a small sound, and Jo is trying to name it."))

(setv story-type
 (connected-story
  "Jo's Turn Behind the Sound"
  street.id
  "‘The tin!’ Jo calls from behind the screen. Nell is still at the doorstep, one boot close to the green mat. She lifts a finger before Jo can turn around. A small wooden tray and a tin stand on the pavement; Nell has a pebble in her hand. Jo has agreed to play this turn by hearing only. Nell looks at you and says, ‘Did we give Jo a sound they could really name?’"
  "Help Nell and Jo finish the sound round, then take a listening turn of your own."
  {"ring-end" #("pebble-in-tin" "The pebble rests in the tin, and Jo has a new sound to remember.")
   "scrape-end" #("pebble-on-tray" "The pebble rests on the wooden tray, where its long scrape ended.")}
  #(
   (Beat "miss-sound" "guess-first-sound" jo.id
    "Jo keeps facing the screen. ‘It was the tin, wasn't it? I heard a little click.’ Nell shakes her head, then remembers that Jo can't see her. ‘No. My boot touched the mat.’ Jo turns at last and sees the tin still waiting beside the tray. ‘Oh. I heard the grit on your boot, not the mat.’ Nell smiles. ‘That was a bad sound for my first try.’"
    "Jo's first guess missed: Nell had tapped the mat."
    :pattern "guess the sound with ?thing")
   (Beat "name-mat" "name-quiet-mat" nell.id
    "Nell points to the plain green oval at her own doorstep. ‘The mat is coir. It is good for wiping boots, but it doesn't ring like a tin.’ She rubs a little grit from her boot with her hand, leaving the mat where it is. Jo laughs. ‘You could have made that small sound anywhere.’ Nell turns the pebble over in her palm. ‘Then let's try something clearer.’"
    "Nell identified the quiet mat and kept it at the doorstep."
    :after #("miss-sound")
    :pattern "ask ?thing about the quiet sound")
   (Beat "place-stone" "place-first-stone" nell.id
    "You ask Nell to let you try with her pebble. She opens her hand, and you set the pebble on the wooden tray. It makes a small, hard tick. Jo hears that much while facing you, before the next listening turn begins. Nell sets the tin beside the tray without covering either one. ‘Now we have two things that can answer the same pebble,’ she says."
    "The pebble moved from Nell's hand onto the tray."
    :after #("name-mat")
    :reveal #(#(pebble tray))
    :pattern "set the pebble with ?thing")
   (Beat "test-ring" "test-tin-ring" pebble
    "Jo turns back to the screen and puts both hands over their eyes. You lift the pebble from the tray and tap the side of the tin. A bright, short ring comes out; you set the pebble back on the tray. Nell holds up one finger to you, then says aloud, ‘One sound, Jo. Take your time.’ Jo tilts their head and lets the ring fade away."
    "The visitor tapped the tin and returned the pebble to the tray."
    :after #("place-stone")
    :reveal #(#(pebble tray))
    :pattern "test the ring with ?thing")
   (Beat "name-sound" "hear-tin-ring" jo.id
    "‘That one was the tin,’ Jo says. ‘The sound stayed in the air a little longer.’ Nell asks them to turn around. Jo points to the tin, then to the pebble on the tray. ‘I didn't need to see either one. But I did need a sound that was more than a boot brushing a mat.’ Nell gives the tin a pleased look. ‘Fair enough.’"
    "Jo correctly named the tin after hearing the ring."
    :after #("test-ring")
    :pattern "hear the answer from ?thing")
   (Beat "change-turn" "exchange-sound-turn" jo.id
    "‘My turn to make one,’ Jo says. You lift the pebble from the tray and give it to them. Nell asks you to face the screen this time; Jo waits until you say you are ready. ‘You can choose a ring or a scrape,’ they tell you. ‘I won't start until you choose.’ The pebble is in Jo's hand now, and both supports are still beside Nell."
    "The visitor gave Jo the pebble and took the listening turn."
    :after #("name-sound")
    :reveal #(#(pebble jo.id))
    :pattern "change the turn with ?thing")
   (Beat "choose-ring" "choose-tin-sound" jo.id
    "‘A ring, please,’ you say toward the screen. Jo answers, ‘A ring it is. Give me a moment to get my hand over the tin.’ You hear their sleeve brush their coat, but there is no tap yet. Nell says she will tell you when it is time to turn around. Jo still holds the pebble; choosing the sound has not put it anywhere."
    "The visitor chose a ring; Jo still holds the pebble."
    :after #("change-turn")
    :group "sound-choice"
    :pattern "choose a ring with ?thing")
   (Beat "ring-stone" "ring-pebble-tin" jo.id
    "Jo lets the pebble fall into the tin. A bright clink comes first, then a softer second one as it settles. ‘There,’ they say. Nell invites you to turn around. The pebble lies inside the tin, and the wooden tray is empty. ‘I thought it would make only one sound,’ Jo admits. ‘It jumped before it stopped.’ You can see the little stone where it came to rest."
    "Jo dropped the pebble into the tin."
    :after #("choose-ring")
    :reveal #(#(pebble tin))
    :pattern "make the ring with ?thing")
   (Beat "ring-follow" "follow-tin-echo" nell.id
    "Nell taps the outside of the tin with one finger. Its thin note is not quite the same as the pebble's two clink sounds. ‘I can hear why you named it,’ she says to Jo. Jo leans close, then grins at you. ‘I didn't know it would jump. Next time I might try a softer drop.’ The pebble stays inside; nobody tips the tin to find it."
    "Nell compared her finger tap with Jo's pebble drop."
    :after #("ring-stone")
    :pattern "compare the ring with ?thing")
   (Beat "ring-end" "finish-tin-turn" jo.id
    "Jo leaves the pebble in the tin and lifts their hands for a little bow. ‘You got two sounds for one choice.’ Nell laughs, a quiet sound beside the curb. You tell Jo which clink you heard first, and they try to copy it with their voice. It comes out much too long. Jo tries again, shorter this time, while the pebble remains visible inside the tin."
    "Jo finished the round with the pebble in the tin."
    :after #("ring-follow")
    :pattern "finish the ringing turn with ?thing")
   (Beat "choose-scrape" "choose-tray-sound" jo.id
    "‘A scrape, please,’ you say toward the screen. Jo answers, ‘All right. I want to make a long one, not a tiny tick.’ Nell tells you she will say when you can turn around. You hear Jo shift their feet on the pavement, but the scrape has not started. They still have the pebble in hand; the tray and the tin have not received it."
    "The visitor chose a scrape; Jo still holds the pebble."
    :after #("change-turn")
    :group "sound-choice"
    :pattern "choose a scrape with ?thing")
   (Beat "scrape-stone" "scrape-pebble-tray" jo.id
    "Jo draws the pebble slowly across the wooden tray. The sound is rough and long, with a little tick at the end. ‘You can look now,’ Nell says. Jo has left the pebble on the tray, close to its rim. The tin is empty. ‘I nearly made it too short,’ Jo says. ‘I had to slow my hand down to give you a sound to follow.’"
    "Jo scraped the pebble across the tray and left it there."
    :after #("choose-scrape")
    :reveal #(#(pebble tray))
    :pattern "make the scrape with ?thing")
   (Beat "scrape-follow" "follow-tray-scrape" nell.id
    "Nell runs one finger over the bare part of the tray. Her sleeve whispers, but her finger makes almost no sound. ‘The pebble did the talking,’ she says. Jo nods and points to the short path it made through a little dust. ‘I could feel each bump in my hand. Did it sound like it hit bumps too?’ You tell them where the scrape caught, and Jo traces that place without moving the pebble."
    "Nell and Jo compared the scrape with a quiet finger."
    :after #("scrape-stone")
    :pattern "compare the scrape with ?thing")
   (Beat "scrape-end" "finish-tray-turn" jo.id
    "Jo leaves the pebble on the tray and makes a long, scratchy sound with their voice. Nell joins in for the last bit, and both of them stop at the same time. ‘That was much louder than the real one,’ Jo says. You point to the pebble near the rim, and Jo draws the same short path in the air, slowly, without touching the stone again."
    "Jo finished the round with the pebble on the tray."
    :after #("scrape-follow")
    :pattern "finish the scraping turn with ?thing")
   (Beat "mat-detail" "describe-door-mat" nell.id
    "Nell looks down at the green mat. ‘It's plain on both sides, and the edge is round. I like the firm feel under my boots.’ She points to the coir without lifting it. ‘I wanted to see if it had a sound of its own. I should have listened to my boot first.’ The mat remains at the doorstep, ready for its usual work."
    "Nell described the mat and her first idea."
    :pattern "ask ?thing about the mat")
   (Beat "first-detail" "recall-first-guess" jo.id
    "‘I heard a click and jumped straight to the tin,’ Jo says. ‘I didn't know about the grit on Nell's boot. If she'd said nothing, I might have gone on thinking the tin was the only thing that could click.’ They give a small laugh. ‘I was so sure, too. Please let me be wrong out loud again; it makes the next try more interesting.’"
    "Jo explained why they guessed the tin first."
    :after #("miss-sound")
    :pattern "ask ?thing about the first guess")
   (Beat "screen-detail" "describe-listening-screen" nell.id
    "Nell points out the small screen set beside the path. ‘Jo chose to face it for the listening turn. It keeps the things out of view without taking us indoors.’ She leaves enough room on the pavement to pass. ‘We can speak from either side. If the listener wants to stop or turn around, they only have to say so.’ The screen stays where it is."
    "Nell described how the screen is used for the game."
    :pattern "ask ?thing about the screen")
   (Beat "listening-detail" "recall-listening-turn" jo.id
    "Jo remembers waiting for the note of the tin to end. ‘I wanted to answer at once, but it helped to hear the whole thing. The first click could have been lots of things. The bit after it was different.’ They make a little ringing sound with their voice and stop. ‘Not quite like that. The tin didn't need to take a breath in the middle.’"
    "Jo recalled what helped them name the tin."
    :after #("name-sound")
    :pattern "ask ?thing about listening")
   (Beat "signal-detail" "agree-listening-signal" jo.id
    "‘Say ready when you're facing away,’ Jo suggests. ‘Then I'll tell you before I make a sound. If you want me to wait, say wait.’ Nell likes the idea of a word both sides can hear. Jo tests it with a quiet ‘ready’ and waits for your answer. Nobody makes a game sound during the test, so there is still something left for the listener to guess."
    "Jo offered words for starting and pausing the listening turn."
    :after #("change-turn")
    :pattern "ask ?thing about the signal")
   (Beat "ring-detail" "recall-first-ring" nell.id
    "‘Your tap had a clear start,’ Nell says, remembering the sound you made for Jo. ‘Then the tin kept a little of it going.’ She holds her finger close to the tin but does not touch it. ‘With my boot on the mat, I didn't notice how much I was asking Jo to guess. I could see what I was doing; they couldn't.’"
    "Nell recalled the visitor's tap and the listener's different view."
    :after #("test-ring")
    :pattern "ask ?thing about the earlier ring")
   (Beat "turn-detail" "describe-jo-turn" jo.id
    "‘It's odd being the one who knows,’ Jo says. ‘When I was listening, I kept hoping for another sound. Now I want to make the first one clear enough.’ They ask Nell not to give the answer away with a nod or a laugh. Nell puts a hand over her mouth, then takes it away to say, ‘I'll use words when it's time to look.’"
    "Jo described the change from listening to making a sound."
    :after #("change-turn")
    :pattern "ask ?thing about the new turn")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {nell.id street.id jo.id street.id}
  :props {mat.id street.id pebble nell.id tin street.id tray street.id screen street.id}
  :local {pebble (Entity "feature" "the small pebble" #("pebble" "stone")
                         "A small, hard pebble Nell brought for the sound game.")
          tin (Entity "feature" "the sound tin" #("tin")
                      "A small tin with a thin metal side.")
          tray (Entity "feature" "the wooden tray" #("tray")
                       "A shallow wooden tray with a raised rim.")
          screen (Entity "feature" "the listening screen" #("screen")
                         "A small screen beside the public path. A listener can face it.")}
  :details {mat.id "The plain green coir mat has a round edge. It rests at the doorstep of 21 Dove Street."
            street.id "Dove Street is paved. The doorstep and the sound game are beside the public path."
            home.id "The brick home has a wooden front door and a green mat at its doorstep."
            nell.id "Nell Reed speaks quietly and has a quick smile."
            jo.id "Jo Reed has a warm voice and a quick smile."}
  :aliases {mat.id #("mat" "doormat")
            nell.id #("nell")
            jo.id #("jo")}
  :fixtures [mat.id pebble tin tray screen]
  :open-holders {tin "in" tray "on"}
  :answers {"where is the pebble" pebble-place
            "where is the mat" mat-place
            "who is listening" listener-state
            "what was jos first guess" first-guess
            "what sound was chosen" chosen-sound
            "what was the last game sound" sound-state}
  :village v))

(setv common
 #("guess the sound with jo"
   "where is the pebble"
   "ask nell about the quiet sound"
   "set the pebble with nell"
   "where is the pebble"
   "test the ring with pebble"
   "hear the answer from jo"
   "who is listening"
   "change the turn with jo"
   "where is the pebble"
   "who is listening"))

(setv walkthroughs
 {"ring-end"
  (+ common #("choose a ring with jo"
              "what sound was chosen"
              "where is the pebble"
              "make the ring with jo"
              "where is the pebble"
              "compare the ring with nell"
              "finish the ringing turn with jo"))
  "scrape-end"
  (+ common #("choose a scrape with jo"
              "what sound was chosen"
              "where is the pebble"
              "make the scrape with jo"
              "where is the pebble"
              "compare the scrape with nell"
              "finish the scraping turn with jo"))})

(setv optional-walkthroughs
 {"ring-end"
  (+ common #("ask nell about the mat"
              "ask jo about the first guess"
              "ask nell about the screen"
              "ask jo about listening"
              "ask jo about the signal"
              "ask nell about the earlier ring"
              "ask jo about the new turn"
              "choose a ring with jo"
              "make the ring with jo"
              "compare the ring with nell"
              "finish the ringing turn with jo"))
  "scrape-end"
  (+ common #("ask nell about the mat"
              "ask jo about the first guess"
              "ask nell about the screen"
              "ask jo about listening"
              "ask jo about the signal"
              "ask nell about the earlier ring"
              "ask jo about the new turn"
              "choose a scrape with jo"
              "make the scrape with jo"
              "compare the scrape with nell"
              "finish the scraping turn with jo"))})

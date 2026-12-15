"A rehearsal on Leat Road finds a use for an interruption."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "kingfisher-31-leat-road-doormat")
      home (v.fact "kingfisher-31-leat-road")
      road (v.fact "leat-road")
      sue (v.fact "sue-hale")
      niall (v.fact "niall-price")
      screen "mat-rehearsal-screen"
      tray "mat-rehearsal-tray"
      card "mat-rehearsal-card"
      lid "mat-rehearsal-lid")

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" sue.id))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get sue.fields "pronouns") "she")
             (= (get niall.fields "pronouns") "he")))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)
             (in niall.id (sue.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("kingfisher-31-leat-road-doormat"
                     "kingfisher-31-leat-road"
                     "leat-road"
                     "sue-hale"
                     "niall-price"))

(defn lid-place [w]
  (if (is (.get w.positions lid) None)
    "The lid is out of reach behind the screen. Nobody has brought it out yet."
    (at-item w lid)))

(defn card-place [w]
  (+ "The card says red mat by the door. " (at-item w card)))

(defn mat-place [w]
  "Sue says the red coir doormat is at 31 Leat Road. It has not been brought out for the rehearsal.")

(defn choice-state [w]
  (cond
    (in "choose-lid" w.story)
      "You chose to use the lid as a listening cue. The choice alone did not move it."
    (in "choose-card" w.story)
      "You chose to make the card visible. The choice alone did not move either object."
    True "You have not chosen a way to continue the rehearsal."))

(defn hearing-state [w]
  (cond
    (in "card-line" w.story)
      "Niall heard only part of Sue's line, but he could read the words on the card."
    (in "lid-line" w.story)
      "After the lid sounded, Niall listened and heard Sue say red mat by the door."
    (in "line-test" w.story)
      "At the first test Niall heard red boat, not red mat."
    True "Sue has not yet tried her line for Niall at this distance."))

(defn sound-state [w]
  (cond
    (in "sound-lid" w.story)
      "The lid has sounded once as a cue. Sue waited for it to stop before speaking."
    (in "choose-card" w.story)
      "Niall's fallen lid interrupted the rehearsal. The card plan does not use it as a cue."
    (in "choose-lid" w.story)
      "Niall's fallen lid interrupted the rehearsal. You chose to try it as a cue, but have not sounded it yet."
    True "Niall's lid fell and interrupted the rehearsal."))

(setv story-type
  (connected-story
    "Sue's Red Mat and the Rolling Lid"
    road.id
    "Clank! A tin lid hits the paving and rolls behind a folded screen on Leat Road. Sue stops in the middle of a line; Niall, several paces away, lifts a hand too late. They are practising a short piece about Sue's doormat for a small audience. The screen is in the way, and the lid is out of reach. Sue looks at you. ‘Well, that got your attention.’"
    "Help Sue and Niall find a way to continue their rehearsal after the interruption."
    {"lid-end" #("listening-for-the-lid"
                  "The lid rests on the tray, ready for another listening cue.")
     "card-end" #("reading-the-card"
                   "The card remains on the screen, and Niall holds the lid.")}
    #(
      (Beat "notice-sound" "notice-sound" sue.id
        "Sue presses her lips together, then laughs. ‘I hadn't meant to stop there. The line is about my red mat, not a tin lid.’ She wants to speak in her usual soft voice, with room for the words to settle. Niall wants to know that someone at the back can follow. He looks at the screen, then at his empty hand."
        "Sue wants a soft line; Niall wants the listener to follow."
        :pattern "ask ?thing about the interruption")

      (Beat "reach-fails" "reach-fails" sue.id
        "You crouch beside Sue and try to reach around the folded screen. Your fingers meet the edge, but the lid is farther back. The screen is broad enough to hide it, and you cannot get a hand through the fold. ‘Not from here,’ Sue says. You leave the screen where it is. The lid remains behind it, out of sight."
        "The first reach failed; the lid remains behind the screen."
        :after #("notice-sound")
        :pattern "try to reach the lid with ?thing")

      (Beat "niall-mistake" "niall-mistake" niall.id
        "‘That was mine,’ Niall says. He had balanced the lid on the top edge of the screen while he listened. When he turned toward Sue, his sleeve caught it. He had thought the edge was wide enough; the clatter proved otherwise. ‘I'd rather not put it back there.’ He points to a clear way around the far end."
        "Niall's lid fell when his sleeve caught it on the screen."
        :after #("reach-fails")
        :pattern "ask ?thing how the lid fell")

      (Beat "line-test" "line-test" sue.id
        "Sue tries her line again: ‘Red mat by the door.’ You can hear her beside the screen. Niall, several paces away on its other side, answers, ‘Red boat?’ Sue shakes her head. ‘Mat. The one at home.’ Niall smiles, but asks for a way to follow without making her shout. The lid is still behind the screen."
        "At the first test Niall heard boat instead of mat."
        :after #("niall-mistake")
        :pattern "test the line with ?thing")

      (Beat "choose-lid" "choose-lid" niall.id
        "You suggest using the fallen lid as a cue: one clear sound, then silence for Sue's line. Niall likes the idea of giving the listener a moment to turn and attend. Sue agrees to try, provided the sound comes before her words, not over them. Nobody fetches the lid yet. You point to the tray as a place for it."
        "You chose the lid cue; the lid has not moved."
        :after #("line-test") :group "rehearsal-choice"
        :pattern "choose the listening cue with ?thing")

      (Beat "rescue-to-tray" "rescue-to-tray" sue.id
        "You walk around the far end of the screen, where there is room to bend, and find the lid against its back. Its edge is cool in your hand. You carry it around to Sue and set it flat on the tray. It gives a little clink, quite different from the earlier clatter. Niall can see it now; the space behind the screen is clear."
        "You moved the lid from behind the screen onto the tray."
        :after #("choose-lid")
        :reveal #(#(lid tray))
        :pattern "bring the lid to the tray with ?thing")

      (Beat "sound-lid" "sound-lid" niall.id
        "At your signal, Niall taps the lid once with a fingertip. A thin ring hangs in the air. Sue starts to speak, then stops herself until the sound has gone. ‘That much room,’ she says, holding up a finger. Niall nods. The lid stays flat on the tray; he does not balance it on the screen again."
        "Niall sounded the lid once and Sue waited for the ring to end."
        :after #("rescue-to-tray")
        :pattern "sound the lid with ?thing")

      (Beat "lid-line" "lid-line" sue.id
        "Niall goes back to his listening place. You give the lid a light tap, and Sue waits through the ring. Then she says, ‘Red mat by the door.’ This time Niall repeats the words correctly. ‘I was ready for you,’ he says. Sue grins. She keeps her voice soft, and he asks to hear the rest after the same small pause."
        "After the cue Niall heard Sue's line correctly."
        :after #("sound-lid")
        :pattern "speak after the ring with ?thing")

      (Beat "lid-end" "finish-lid" niall.id
        "Niall takes his place again and holds up a hand for the next try. ‘Don't make it a great clatter,’ he says. ‘That little sound will do.’ Sue waits beside the tray, pleased to have kept her own voice. You leave the lid on its flat surface. Niall listens for the ring to finish before he looks toward her."
        "The lid remains on the tray as a cue."
        :after #("lid-line")
        :pattern "finish the cue rehearsal with ?thing")

      (Beat "choose-card" "choose-card" sue.id
        "You suggest showing the words instead of asking Sue to speak louder. The card is on the tray, but from Niall's place he cannot read it there. Sue offers the broad face of the screen for it. Niall agrees to hold his lid once it is found, so it will not interrupt again. Neither the card nor the lid moves yet."
        "You chose the visible card; neither object has moved."
        :after #("line-test") :group "rehearsal-choice"
        :pattern "choose the visible words with ?thing")

      (Beat "rescue-to-niall" "rescue-to-niall" niall.id
        "You walk around the far end of the screen and find the lid against its back. You bring it around and hand it to Niall. He closes his fingers over the rim and holds it at his side. ‘No more balancing,’ he says. The lid is no longer behind the screen, and it is no longer visible while he holds it."
        "You gave the recovered lid to Niall."
        :after #("choose-card")
        :reveal #(#(lid niall.id))
        :pattern "return the lid to ?thing")

      (Beat "display-card" "display-card" sue.id
        "Sue points to the broad face of the screen. You lift her card from the tray and set it against the screen, where its folded edge holds it upright. The words face Niall's listening place. Sue steps back to see whether the card hides her face. It does not. The tray is now empty, and the card is visible on the screen."
        "You moved Sue's card from the tray to the screen."
        :after #("rescue-to-niall")
        :reveal #(#(card screen))
        :pattern "display the words with ?thing")

      (Beat "card-line" "card-line" niall.id
        "Niall returns to his listening place with the lid in his hand. Sue says her line. He hears ‘red’ and ‘door,’ but the middle is still faint. Then he reads the card: ‘Red mat by the door.’ ‘I can follow without asking you to shout,’ he says. Sue asks him to keep listening too; the card is there to help, not to speak."
        "Niall read the line after hearing only part of it."
        :after #("display-card")
        :pattern "read along with ?thing")

      (Beat "card-end" "finish-card" sue.id
        "Sue begins the next line with Niall watching her and the card beside her. He keeps the lid in his hand, away from the edge where it fell. ‘The words can stay there for the next try,’ Sue says. She turns the card a little toward him without taking it off the screen. Its red mat line remains visible."
        "The card remains visible on the screen while Niall holds the lid."
        :after #("card-line")
        :pattern "finish the reading rehearsal with ?thing")

      (Beat "mat-story" "hear-mat-story" sue.id
        "‘It's an oval, plain red, with gray round the edge,’ Sue says. ‘The coir feels firm under a boot.’ She likes the sound of the words even though the mat itself makes no sound. It belongs at her home, not on the road as a stage prop. She traces an oval in the air and asks you to imagine wiping your feet."
        "Sue described her coir doormat."
        :pattern "ask ?thing about her mat")

      (Beat "niall-words" "hear-niall-words" niall.id
        "Niall rolls the words around quietly: ‘Red mat by the door.’ As a librarian, he likes a line he can remember after one reading. ‘But knowing what a line says isn't quite the same as hearing it,’ he adds. He wants to notice Sue's voice as well as the words. He tries saying them once without looking down."
        "Niall wants to notice the voice as well as the words."
        :pattern "ask ?thing about the words")

      (Beat "screen-story" "hear-screen-story" sue.id
        "Sue points to the fold where you first tried to reach the lid. ‘I could see your hand, but not the lid,’ she says. The screen is broad, and the way around its far end gives more room than the fold. She likes its plain face for the rehearsal; it gives the listener somewhere clear to look without covering her face."
        "Sue described the failed reach and the screen."
        :after #("reach-fails")
        :pattern "ask ?thing about the screen")

      (Beat "fall-story" "hear-fall-story" niall.id
        "Niall shows you how high he had held his elbow when he turned. ‘I thought the lid was safe on that narrow edge. Then my sleeve found it before I did.’ He laughs at himself, though he still looks a little sorry for the interruption. ‘I heard that clatter better than I heard the line. That's worth noticing.’"
        "Niall recalled his mistake and the loud interruption."
        :after #("niall-mistake")
        :pattern "ask ?thing about the fall")

      (Beat "neighbor-story" "hear-neighbor-story" sue.id
        "Sue says she and Niall are neighbors. They know each other's voices, but that did not make her first try easy for him to hear across the space. ‘He's good at telling me what he actually heard,’ she says. ‘I don't want him to pretend.’ She gives him a quick smile, and he makes a small bow."
        "Sue values Niall's honest listening."
        :after #("line-test")
        :pattern "ask ?thing about her listener")

      (Beat "distance-story" "hear-distance-story" niall.id
        "Niall stands where he had listened to the first line. ‘From here, I caught red and then guessed,’ he says. ‘The screen and the space between us made a difference.’ He admits that red boat was his guess, not a word Sue said. He would rather ask or use a cue than turn a guess into the line."
        "Niall explained that boat was his guess."
        :after #("line-test")
        :pattern "ask ?thing about the distance")

      (Beat "card-story" "hear-card-story" sue.id
        "Sue says she wrote the line on the card so she could remember its exact words. ‘I nearly wrote door mat as two words,’ she says, ‘but I like red mat better in the line.’ She taps her own knee to show the short rhythm: red mat, by the door. The card is hers to use for this little rehearsal."
        "Sue described the words and their rhythm."
        :pattern "ask ?thing about her card")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sue.id road.id niall.id road.id}
    :props {mat.id home.id
            screen road.id
            tray road.id
            card tray
            lid None}
    :local {screen (Entity "feature" "folded screen" #("screen")
                     "A broad folded screen stands on the public paving. Its far end has room to walk around.")
            tray (Entity "feature" "small tray" #("tray")
                   "A flat tray rests on the paving beside the screen.")
            card (Entity "item" "word card" #("card")
                   "Sue's folded card says red mat by the door.")
            lid (Entity "item" "tin lid" #("lid")
                  "A small tin lid with a cool rim.")}
    :fixtures [mat.id screen tray card lid]
    :open-holders {tray "on" screen "on"}
    :aliases {sue.id #("sue")
              niall.id #("niall")
              mat.id #("doormat" "mat")}
    :answers {"where is the lid" lid-place
              "where is the card" card-place
              "where is sues mat" mat-place
              "what have we chosen" choice-state
              "what did niall hear" hearing-state
              "what is the sound for" sound-state}
    :village v))

(setv questions #("where is the lid"
                  "where is the card"
                  "where is sues mat"
                  "what have we chosen"
                  "what did niall hear"
                  "what is the sound for")
      common (+ #("ask sue about the interruption"
                  "try to reach the lid with sue"
                  "ask niall how the lid fell"
                  "test the line with sue")
                questions)
      lid-route (+ #("choose the listening cue with niall")
                   questions
                   #("bring the lid to the tray with sue")
                   questions
                   #("sound the lid with niall")
                   questions
                   #("speak after the ring with sue")
                   questions
                   #("finish the cue rehearsal with niall"))
      card-route (+ #("choose the visible words with sue")
                    questions
                    #("return the lid to niall")
                    questions
                    #("display the words with sue")
                    questions
                    #("read along with niall")
                    questions
                    #("finish the reading rehearsal with sue")))

(setv walkthroughs {"lid-end" (+ common lid-route)
                    "card-end" (+ common card-route)}
      optional-walkthroughs
        {"lid-end" (+ common
                      #("ask sue about her mat"
                        "ask niall about the words"
                        "ask sue about the screen"
                        "ask niall about the fall"
                        "ask sue about her listener"
                        "ask niall about the distance"
                        "ask sue about her card")
                      questions
                      lid-route)
         "card-end" (+ common
                       #("ask sue about her mat"
                         "ask niall about the words"
                         "ask sue about the screen"
                         "ask niall about the fall"
                         "ask sue about her listener"
                         "ask niall about the distance"
                         "ask sue about her card")
                       questions
                       card-route)})

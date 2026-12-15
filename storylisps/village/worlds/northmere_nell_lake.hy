"Two endings for a paper boat on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      nell (v.fact "nell-lake")
      bryn (v.fact "bryn-lake")
      pavel (v.fact "pavel-cruz")
      street (v.fact "mirror-turn")
      home (v.fact "northmere-23-mirror-turn")
      entry-room street.id
      anchor-facts #("nell-lake" "bryn-lake" "pavel-cruz" "mirror-turn"
                     "northmere-23-mirror-turn" "northmere-lane"))

(assert (= (get nell.fields "pronouns") "she"))
(assert (= (get bryn.fields "pronouns") "they"))
(assert (in nell.id (bryn.targets "child")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in "northmere-lane" (street.targets "joins"))))

(setv stand "lake-ending-stand"
      ground "lake-ending-ground"
      sheet "lake-ending-sheet"
      boat "lake-ending-paper-boat"
      blue "lake-ending-blue-card"
      gold "lake-ending-gold-card"
      stone "lake-ending-stone"
      mark "lake-ending-picture")

(defn sheet-place [w] (at-item w sheet))
(defn boat-place [w] (at-item w boat))
(defn stone-place [w] (at-item w stone))

(defn bryn-wish [w]
  (cond
    (in "bryn-tells" w.story)
    "Bryn has told the ending about the boat going out. They agreed that the stone would decide who spoke."
    (in "nell-tells" w.story)
    "Bryn has listened to Nell's ending. They agreed that the stone would decide who spoke."
    (in "change-mind" w.story)
    "Bryn wants the stone to give the listener a choice. They no longer want to finish the story just because Nell was quiet."
    (in "bryn-plan" w.story)
    "Bryn wants to finish the story with the boat going out into the wide water."
    True
    "Bryn hasn't yet explained the ending they want."))

(defn picture-state [w]
  (cond
    (in "show-fold" w.story)
    "The sheet was opened at the fold, and Nell's little blue mark was revealed. It is still on the sheet."
    (in "miss-boat" w.story)
    "The sheet fell with a fold across the picture. The picture has not been opened up yet."
    True
    "A fold crosses part of Nell's picture. You haven't opened it up yet."))

(defn ending-state [w]
  (cond
    (in "nell-tells" w.story)
    "Nell has told the ending in which the boat comes home."
    (in "bryn-tells" w.story)
    "Bryn has told the ending in which the boat goes out."
    (in "vote-blue" w.story)
    "The stone is on blue. Nell has the next turn, but she hasn't told her ending yet."
    (in "vote-gold" w.story)
    "The stone is on gold. Bryn has the next turn, but they haven't told their ending yet."
    (in "invite-vote" w.story)
    "The listener can move the stone to blue for Nell or gold for Bryn. Neither ending has been chosen."
    True
    "Neither ending has been chosen."))

(defn mistake-state [w]
  (if (in "miss-boat" w.story)
    "Bryn tried to catch the paper boat with their sleeve. They missed, and the sheet fell. The boat stayed on the sheet."
    "Bryn is reaching for the paper boat. The catch has not happened yet."))

(setv story-type
  (connected-story
    "Nell and the Boat with Two Endings"
    street.id
    "A paper boat slides across a sheet on a little stand on Mirror Turn. ‘Stop it!’ Nell calls, and Bryn reaches across the stand with a sleeve. Pavel stands beside you, holding back a laugh. Nell's picture is partly folded, and two small cards lie ready on the stand. Something about this story has made both Nell and Bryn want the last word."
    "Help the listeners choose who tells the ending, and see what happens to the paper boat."
    {"blue-end" #("nell-ending" "The boat rests on blue after Nell's ending.")
     "gold-end" #("bryn-ending" "The boat rests on gold after Bryn's ending.")}
    #(
      (Beat "miss-boat" "catch-with-bryn" bryn.id
        "You reach for the boat as Bryn tries to stop it with their sleeve. The sleeve catches the sheet instead. The whole sheet slips off the stand and lands on the paving; the boat stays on top, its square sail still up. ‘Oh,’ says Bryn. Nell crouches beside it. Pavel's laugh comes out as a little cough."
        "The catch failed and the sheet fell, with the boat still on it."
        :reveal #(#(sheet ground))
        :pattern "catch the boat with ?thing")

      (Beat "nell-wish" "hear-nell-wish" nell.id
        "Nell points at the paper boat. ‘It was nearly home,’ she says. ‘I want to tell that bit.’ Her voice is low, but she holds her hand out flat to show the way across the sheet. Bryn says, ‘I thought you were done.’ Nell shakes her head. She had been looking at the picture, not giving up her turn."
        "Nell wants to tell how the boat comes home."
        :after #("miss-boat")
        :pattern "hear the home ending from ?thing")

      (Beat "bryn-plan" "hear-bryn-plan" bryn.id
        "Bryn points past the stand, toward the bend in the street. ‘I wanted the boat to go out where it can't see the shore,’ they say. ‘Then there would be room for another story.’ Nell presses her lips together. Bryn adds, more quietly, ‘I thought her silence meant I could finish this one myself.’"
        "Bryn wanted an ending in which the boat goes out."
        :after #("miss-boat")
        :pattern "hear the wide water ending from ?thing")

      (Beat "show-fold" "open-fold" nell.id
        "Nell asks you to lift the folded edge. Under it is a small blue mark beside a line of pencil: a light in a window. ‘That's where it goes,’ she says. Bryn bends down and sees it for the first time. ‘I covered that when I folded the sheet,’ they say. Nell nods. ‘I was waiting for you to see.’"
        "The visitor opened the fold and revealed Nell's window light."
        :after #("nell-wish")
        :reveal #(#(mark sheet))
        :pattern "open the fold for ?thing")

      (Beat "change-mind" "reconsider-ending" bryn.id
        "Bryn looks from the blue mark to Nell. ‘You weren't finished. You were waiting for me to notice.’ They rub a finger along the crease, then stop. ‘I still like my ending, but I don't want to take yours away. What if our listener chooses which one we hear first?’ Nell considers this and gives one quick nod."
        "Bryn changed their mind after seeing the covered window light."
        :after #("bryn-plan" "show-fold")
        :pattern "discuss the hidden light with ?thing")

      (Beat "raise-sheet" "return-sheet" bryn.id
        "You and Bryn lift the sheet by its corners and return it to the stand. The little boat rests on it, rocking once before its paper bottom settles. Nell keeps a finger beside her window light so the fold doesn't close over it. ‘There,’ Bryn says. ‘Both endings can start from the same place.’ The cards have stayed on the stand."
        "The sheet and the boat on it returned to the stand."
        :after #("change-mind")
        :reveal #(#(sheet stand))
        :pattern "raise the sheet with ?thing")

      (Beat "find-stone" "find-vote-stone" pavel.id
        "Pavel finds a smooth little stone beside the paving and sets it on the stand. ‘I'm the audience too,’ he says, ‘but I already heard Bryn's idea. Let our visitor make this choice.’ He rolls the stone with one finger; it stops between the two cards. ‘A real stone won't get mixed up with a wave of the hand.’"
        "Pavel put a stone on the stand for the listener's choice."
        :after #("raise-sheet")
        :reveal #(#(stone stand))
        :pattern "find a choice stone with ?thing")

      (Beat "invite-vote" "invite-stone-choice" nell.id
        "Nell points to the blue card. ‘Put it here for my boat coming home.’ Bryn points to the gold card. ‘Or there for my boat going out.’ Pavel steps back to give you room. Nell asks for just one ending now; the other can wait for another telling. The stone is still between the cards. No one has moved it for you."
        "The visitor may choose blue for Nell or gold for Bryn."
        :after #("find-stone")
        :pattern "ask ?thing how to choose")

      (Beat "vote-blue" "choose-blue-stone" nell.id
        "You move the stone onto the blue card. It makes a small click against the stand. Nell watches your hand, then looks up at Bryn. ‘Mine first?’ she asks. Bryn smiles. ‘Yours first.’ The paper boat remains on the sheet; the stone has chosen who tells the story, but nobody has moved the boat to its place yet."
        "The visitor placed the choice stone on blue."
        :after #("invite-vote")
        :group "ending-choice"
        :reveal #(#(stone blue))
        :pattern "set the stone on blue for ?thing")

      (Beat "blue-boat" "sail-home-boat" nell.id
        "Nell asks you to sail the paper boat to the blue card. You lift it from the sheet and set it beside the stone. She puts one finger by the square sail but doesn't cover it. ‘That's the light,’ she says, pointing back at the little mark on the sheet. ‘The boat can see it from here.’"
        "The visitor moved the paper boat from the sheet to blue."
        :after #("vote-blue")
        :reveal #(#(boat blue))
        :pattern "sail the paper boat home with ?thing")

      (Beat "nell-tells" "hear-home-story" nell.id
        "‘The boat was small,’ Nell says. ‘The water was big. Then it saw the light, and it came home.’ She gives the sail a little nod, as if the boat might nod back. Bryn waits through the pause at the end. Pavel says, ‘I could see that light too.’ Nell's smile comes quickly, and she leaves the boat beside the stone."
        "Nell told the ending in which the boat comes home."
        :after #("blue-boat")
        :pattern "listen to the home story from ?thing")

      (Beat "blue-end" "close-blue-story" bryn.id
        "Bryn leans near the blue card without moving the boat. ‘I like that it found the light,’ they say. Nell points at the mark once more, then stands up straight. ‘Your boat can go out another day,’ she tells them. Bryn answers, ‘I'd like that.’ Pavel gives the tiny sail a last look before stepping away from the stand."
        "Nell's boat remains on blue after her ending."
        :after #("nell-tells")
        :pattern "close the home story with ?thing")

      (Beat "vote-gold" "choose-gold-stone" bryn.id
        "You move the stone onto the gold card. It makes a small click against the stand. Bryn looks at Nell before speaking. ‘Mine first?’ they ask. Nell nods and points toward the far edge of the sheet. The paper boat remains where it was; the stone has chosen who tells the story, but nobody has moved the boat to its place yet."
        "The visitor placed the choice stone on gold."
        :after #("invite-vote")
        :group "ending-choice"
        :reveal #(#(stone gold))
        :pattern "set the stone on gold for ?thing")

      (Beat "gold-boat" "sail-out-boat" bryn.id
        "Bryn asks you to sail the paper boat to the gold card. You lift it from the sheet and set it beside the stone. ‘Now it has a long way to look,’ they say. Nell moves her hand along the edge of the stand, making a quiet wave sound. The window light is still on the sheet behind the boat."
        "The visitor moved the paper boat from the sheet to gold."
        :after #("vote-gold")
        :reveal #(#(boat gold))
        :pattern "sail the paper boat out with ?thing")

      (Beat "bryn-tells" "hear-wide-story" bryn.id
        "‘The boat went out past the last little wave,’ Bryn says. ‘It couldn't see the shore, but it could see a new place ahead.’ Nell makes another soft wave sound. Bryn waits for it to stop before adding, ‘And that's where this part ends.’ Pavel looks at the gold card. ‘I wonder what's in the new place,’ he says."
        "Bryn told the ending in which the boat goes out."
        :after #("gold-boat")
        :pattern "listen to the wide water story from ?thing")

      (Beat "gold-end" "close-gold-story" nell.id
        "Nell looks from the boat on gold to her window light on the sheet. ‘It can come home later,’ she says. Bryn answers, ‘I'd like to hear that.’ She makes one last wave sound, then lets her hand rest at her side. Pavel steps away from the stand, leaving the little boat and the stone together on the gold card."
        "Bryn's boat remains on gold after their ending."
        :after #("bryn-tells")
        :pattern "close the wide water story with ?thing")

      (Beat "pavel-garden" "hear-pavel-garden" pavel.id
        "Pavel watches the boat instead of reaching for it. ‘In the garden I sometimes think I know which way a little plant will turn,’ he says. ‘Then I come back and it has found another way.’ Nell asks if boats grow. ‘Not this one,’ he says, and she gives the paper sail a very careful look."
        "Pavel compared the surprise to a plant turning."
        :after #("miss-boat")
        :pattern "ask ?thing about a surprise in the garden")

      (Beat "nell-light" "hear-nell-light" nell.id
        "Nell points to the blue mark she showed you. ‘It's a window, not a star,’ she says. She drew it small because the boat was far away. ‘You have to look close to see it.’ Bryn says they had thought the mark was just a bit of blue pencil. Nell laughs. ‘It's a light for the boat.’"
        "Nell explained the little blue window light."
        :after #("show-fold")
        :pattern "ask ?thing about the little light")

      (Beat "bryn-silence" "hear-bryn-silence" bryn.id
        "‘I heard Nell stop talking and thought that meant she was ready for me,’ Bryn says. ‘I didn't see what the fold had covered.’ They hold their hands apart to show how much of the picture they missed. ‘Next time I can ask what she's looking at.’ Nell says, ‘And I can show you the window.’"
        "Bryn explained their earlier mistake about Nell's silence."
        :after #("change-mind")
        :pattern "ask ?thing about the quiet moment")

      (Beat "pavel-choice" "hear-pavel-choice" pavel.id
        "Pavel taps the edge of the stand, not the cards. ‘A hand in the air can mean hello, or wait, or look at that,’ he says. ‘I like a stone because we can all see where it lands.’ Nell says the listener can move it gently. Pavel agrees. ‘I don't want to send the boat off the stand again.’"
        "Pavel explained why he offered the stone."
        :after #("invite-vote")
        :pattern "ask ?thing why a stone")

      (Beat "nell-voice" "hear-nell-voice" nell.id
        "Nell holds her hands around her mouth, then lets them fall. ‘I can tell it without shouting,’ she says. Bryn bends closer. ‘I can listen without telling it for you.’ Pavel says he can hear her from his place beside the stand. Nell tries the first words very softly: ‘The boat was small.’ Then she stops, keeping the rest for a turn."
        "Nell tried the opening words of her ending."
        :after #("invite-vote")
        :pattern "ask ?thing to try her story voice")
      )
    :rooms [street.id "northmere-lane" home.id]
    :closed [home.id]
    :cast {nell.id street.id bryn.id street.id pavel.id street.id}
    :props {stand street.id
            ground street.id
            sheet stand
            boat sheet
            blue stand
            gold stand
            stone None
            mark None}
    :local {
      stand (Entity "feature" "the little stand" #("stand")
              "A low stand with room for a sheet and two cards.")
      ground (Entity "feature" "the paving patch" #("patch")
               "A clear patch of paving beside the stand.")
      sheet (Entity "feature" "the story sheet" #("sheet")
              "A sheet of paper with a crease across the middle.")
      boat (Entity "feature" "the paper boat" #("boat")
             "A little paper boat with a square sail.")
      blue (Entity "feature" "the blue card" #("blue card" "blue")
             "A blue card for Nell's ending.")
      gold (Entity "feature" "the gold card" #("gold card" "gold")
             "A gold card for Bryn's ending.")
      stone (Entity "feature" "the choice stone" #("stone")
              "A small, smooth stone for the listener's choice.")
      mark (Entity "feature" "the window light" #("light" "window light")
             "A small blue mark beside a pencil line.")
      }
    :fixtures [stand ground sheet boat blue gold stone mark]
    :open-holders {stand "on" ground "on" sheet "on" blue "on" gold "on"}
    :aliases {nell.id #("nell") bryn.id #("bryn") pavel.id #("pavel")}
    :answers {
      "where is the story sheet" sheet-place
      "where is the paper boat" boat-place
      "where is the choice stone" stone-place
      "what does bryn want" bryn-wish
      "what is on the sheet" picture-state
      "who tells the ending" ending-state
      "what happened to the catch" mistake-state}
    :village v))

(setv common
  #("where is the story sheet"
    "where is the paper boat"
    "what happened to the catch"
    "catch the boat with bryn"
    "where is the story sheet"
    "where is the paper boat"
    "hear the home ending from nell"
    "hear the wide water ending from bryn"
    "what does bryn want"
    "what is on the sheet"
    "open the fold for nell"
    "what is on the sheet"
    "discuss the hidden light with bryn"
    "what does bryn want"
    "raise the sheet with bryn"
    "where is the story sheet"
    "find a choice stone with pavel"
    "where is the choice stone"
    "ask nell how to choose"
    "who tells the ending"))

(setv walkthroughs
  {"blue-end"
   (+ common
      #("set the stone on blue for nell"
        "where is the choice stone"
        "who tells the ending"
        "where is the paper boat"
        "sail the paper boat home with nell"
        "where is the paper boat"
        "listen to the home story from nell"
        "who tells the ending"
        "close the home story with bryn"))
   "gold-end"
   (+ common
      #("set the stone on gold for bryn"
        "where is the choice stone"
        "who tells the ending"
        "where is the paper boat"
        "sail the paper boat out with bryn"
        "where is the paper boat"
        "listen to the wide water story from bryn"
        "who tells the ending"
        "close the wide water story with nell"))})

(setv optional-walkthroughs
  {"blue-end"
   (+ common
      #("go to northmere lane"
        "go to mirror turn"
        "ask pavel about a surprise in the garden"
        "ask nell about the little light"
        "ask bryn about the quiet moment"
        "ask pavel why a stone"
        "ask nell to try her story voice"
        "set the stone on blue for nell"
        "sail the paper boat home with nell"
        "listen to the home story from nell"
        "close the home story with bryn"))
   "gold-end"
   (+ common
      #("ask pavel about a surprise in the garden"
        "ask nell about the little light"
        "ask bryn about the quiet moment"
        "ask pavel why a stone"
        "set the stone on gold for bryn"
        "sail the paper boat out with bryn"
        "listen to the wide water story from bryn"
        "ask nell to try her story voice"
        "close the wide water story with nell"))})

"A paper cat catches the wrong eye on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "dovecote-calico-brush")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed")
      em (v.fact "em-daw")
      cat (v.fact "dovecote-calico")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street"))

(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "store") "hook")))
(assert (and (= (brush.one "owner") nell.id)
             (brush.allowed? "shift" nell.id)))
(assert (and (= (brush.one "used-with") cat.id)
             (= (get cat.fields "pronouns") "it")))
(assert (and (= (get jo.fields "pronouns") "they")
             (= (get em.fields "pronouns") "they")
             (in em.id (nell.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("dovecote-calico-brush" "nell-reed" "jo-reed"
                     "em-daw" "dovecote-calico" "dovecote-21-dove-street"
                     "dove-street")
      tray "paper-cat-tray"
      mat "paper-cat-mat"
      paper "paper-cat-picture"
      card "paper-cat-card"
      pencil "paper-cat-pencil"
      bell "paper-cat-bell")

(defn brush-place [w] (at-item w brush.id))
(defn paper-place [w] (at-item w paper))
(defn card-place [w] (at-item w card))
(defn bell-place [w] (at-item w bell))

(defn em-saw [w]
  (if (in "lift-picture" w.story)
    "Em first saw a gray and tan shape and thought Calico was outside. When Jo lifted the paper, Em saw the picture and knew it wasn't the cat."
    "Em saw a gray and tan shape on the tray and thought Calico was outside. They haven't yet seen Jo lift the paper."))

(defn return-plan [w]
  (cond
    (in "picture-end" w.story)
      "Jo guessed the brush from its outline. The card and the brush are both on the tray."
    (in "sound-end" w.story)
      "Jo guessed the little bell by its sound. The bell is on the tray."
    (in "picture-guess" w.story)
      "Jo has guessed the brush from its outline. Nell still has the brush."
    (in "sound-guess" w.story)
      "Jo has guessed the sound. Em still has the bell."
    (in "trace-outline" w.story)
      "Em has made a brush outline on the card for Jo to guess. Nell has the brush."
    (in "hide-bell" w.story)
      "Em has the bell out of Jo's sight and plans a sound for Jo to guess."
    (in "choose-picture" w.story)
      "Em and the visitor have chosen an outline. They haven't made it yet."
    (in "choose-sound" w.story)
      "Em and the visitor have chosen a sound. They haven't hidden the bell yet."
    (in "make-plan" w.story)
      "Em suggested either a picture to read by sight or a sound to name by ear. The choice is still open."
    (in "hear-em" w.story)
      "Em wants to make Jo a return trick, but hasn't settled on one."
    True "Em hasn't proposed a return trick yet."))

(setv story-type
 (connected-story
  "The Cat on the Tray"
  street.id
  "‘Calico's out!’ Em darts toward a gray and tan shape on a tray beside Dove Street. Jo reaches after them. ‘Wait, that's for Nell!’ Nell stands close by with Calico's blue brush in her hand; she brought it out from its hook. The shape on the tray is paper, but Em has only had a quick look. Calico is inside at home."
  "Help Em and Jo put the mistake right, then make a return trick that Jo can enjoy."
  {"picture-end" #("brush-outline" "The brush and its outline rest side by side on the tray.")
   "sound-end" #("bell-by-ear" "The little bell rests on the tray; the blank card is still on the mat.")}
  #(
    (Beat "call-back" "call-back" em.id
      "‘Em, wait a moment!’ you call. Em stops with one boot at the edge of the mat and turns back. ‘I thought that was Calico, and I didn't want it walking into the road.’ Jo's face has gone red. Nell holds the brush close and says quietly, ‘Calico is inside. Let's give Em a proper look at what you made, Jo.’"
      "Em stopped and can look at Jo's picture."
      :pattern "call ?thing back")

    (Beat "lift-picture" "lift-picture" jo.id
      "You ask Jo to lift the shape. They pick the paper cat up from the tray and hold it by one corner. Its gray front and tan back have been drawn with a strong, uneven line. Em gives a short laugh. ‘Oh! I saw the colors, not the paper.’ Jo had meant to take Nell in for a moment, not send Em after the cat."
      "Jo lifted the paper cat; Em discovered the mistake."
      :after #("call-back") :reveal #(#(paper jo.id))
      :pattern "lift the paper with ?thing")

    (Beat "hear-em" "hear-em" em.id
      "Em puts a hand over their heart, then gives Jo a bright look. ‘You got me instead. I think I ought to get a turn.’ Jo smiles again, though they keep the paper close. ‘A turn at what?’ ‘A return trick,’ Em says, ‘one you can work out.’ Jo agrees, provided they get to guess rather than stand waiting all afternoon."
      "Em proposed a return trick, and Jo agreed to guess."
      :after #("lift-picture") :pattern "listen to ?thing plan")

    (Beat "show-brush" "show-brush" nell.id
      "Nell turns the brush over in her hand. Its blue wood does not shine, its edge is round, and its plain back gives nothing away. ‘I use this to groom Calico,’ she says. At your invitation she sets it on the tray herself. ‘You may use its shape for your game. I'll shift it when you need me to; I want it back afterward.’"
      "Nell put her brush on the tray and offered its shape for the game."
      :after #("hear-em") :reveal #(#(brush.id tray))
      :pattern "invite ?thing to show the brush")

    (Beat "make-plan" "make-plan" em.id
      "Em studies the brush, then the little bell on the mat. ‘Jo could guess an outline by sight, or a sound by ear. I can make either one, but I won't tell them which we choose.’ Jo turns away with a smile and asks you to decide. Nell points out the blank card and pencil beside the bell. Nothing has been moved for either trick yet."
      "Em offered a sight trick or a sound trick."
      :after #("show-brush") :pattern "discuss the return trick with ?thing")

    (Beat "choose-picture" "choose-picture" em.id
      "‘Let's use the shape,’ you whisper. Em nods and looks at the card, measuring the space with a finger. ‘The handle and the round end ought to give Jo something to work with.’ Jo keeps their back turned and asks whether this is going to take all day. ‘Only if you count very fast,’ Em answers. The card and brush remain where they are."
      "The visitor chose an outline; neither object moved."
      :after #("make-plan") :group "return-choice"
      :pattern "choose the outline with ?thing")

    (Beat "trace-outline" "trace-outline" em.id
      "You bring the card from the mat to the tray. Em lays it flat, traces around the brush with the pencil, and lifts the pencil clear. The line catches the round end and the narrow grip. Nell takes her brush into her hand so that Jo won't see it beside the answer. ‘Don't make the line too neat,’ Jo calls. ‘I know your work, Em.’"
      "The card is on the tray with an outline; Nell holds the brush."
      :after #("choose-picture")
      :reveal #(#(card tray) #(brush.id nell.id))
      :pattern "trace the brush with ?thing")

    (Beat "show-outline" "show-outline" jo.id
      "You invite Jo to turn around. They lean over the tray, careful not to cover the line with their hand. ‘It looks a bit like a spoon that has had a very bad day,’ they say. Em folds their arms and tries to keep a straight face. Nell keeps the brush out of Jo's sight and says nothing. Jo asks for one more look before guessing."
      "Jo looked at the outline without seeing the brush."
      :after #("trace-outline") :pattern "turn the picture toward ?thing")

    (Beat "picture-guess" "picture-guess" jo.id
      "Jo follows the line with a finger just above the card. ‘Not a spoon. This end is too broad, and that's a grip.’ They glance at Nell's closed hand. ‘Calico's brush?’ Em laughs. ‘Yes. I was hoping the plain back would make you think longer.’ Jo says the round edge gave it away, but asks to see the brush against the line."
      "Jo guessed the brush from the outline."
      :after #("show-outline") :pattern "hear the outline guess from ?thing")

    (Beat "picture-end" "picture-end" nell.id
      "Nell places the brush beside its outline. The blue wood fits inside the pencil line, though Em's hand slipped a little at the grip. Jo points out the gap. ‘That's where your spoon came from,’ Em says. Nell smiles and leaves the brush on the tray for another look. The bell stays on the mat, and Jo keeps hold of the paper cat."
      "Nell set the brush beside its outline."
      :after #("picture-guess") :reveal #(#(brush.id tray))
      :pattern "finish the outline with ?thing")

    (Beat "choose-sound" "choose-sound" em.id
      "‘Let's try the sound,’ you whisper. Em looks toward the bell and nods. ‘Jo has good ears. I can make it very quiet at first.’ Jo, facing away, says that a quiet trick still counts as a trick. Nell smiles over the tray but doesn't give the answer away. Em hasn't picked up the bell, and the card is still blank on the mat."
      "The visitor chose a sound; the bell remained on the mat."
      :after #("make-plan") :group "return-choice"
      :pattern "choose the sound with ?thing")

    (Beat "hide-bell" "hide-bell" em.id
      "You point out the bell on the mat. Em picks it up and closes their hand around it, keeping it out of Jo's sight. It gives a tiny clink before their fingers settle. Jo turns their head at once. ‘Was that the start?’ ‘No,’ Em says, trying not to laugh. ‘That was me learning how not to start.’ Nell leaves the brush on the tray."
      "Em picked up and hid the bell."
      :after #("choose-sound") :reveal #(#(bell em.id))
      :pattern "hide the bell with ?thing")

    (Beat "ring-bell" "ring-bell" em.id
      "Em waits until Jo faces away again, then gives the bell a small shake inside their hand. A thin, clear note rises over the sound of steps on the paving. Jo holds up a finger. Em shakes it once more, a little louder. ‘I know that sound,’ Jo says, ‘but I want a moment.’ The bell remains hidden in Em's hand."
      "Em sounded the hidden bell twice."
      :after #("hide-bell") :pattern "sound the hidden bell with ?thing")

    (Beat "sound-guess" "sound-guess" jo.id
      "Jo closes their eyes and makes a small shaking motion. ‘A bell, but not a big one. It has that little high sound after the first note.’ Em looks pleased. ‘You heard the second part. I thought the steps might cover it.’ Jo opens their eyes and holds out a hand for a look. Em keeps the bell for one more moment."
      "Jo guessed the little bell by its sound."
      :after #("ring-bell") :pattern "hear the sound guess from ?thing")

    (Beat "sound-end" "sound-end" em.id
      "Em opens their hand and sets the bell on the tray beside Nell's brush. Jo taps it gently; the same high note answers. ‘I nearly said a cup,’ they admit. ‘A cup would have been a good guess,’ Em says, ‘but I couldn't hide one in my hand.’ The card remains blank on the mat, and Jo still holds the paper cat."
      "Em revealed the bell on the tray."
      :after #("sound-guess") :reveal #(#(bell tray))
      :pattern "finish the sound with ?thing")

    (Beat "paper-story" "paper-story" jo.id
      "Jo says they drew the cat for Nell, using the gray and tan they remembered. ‘I thought she'd look up, see it for a second, and ask when Calico got out.’ They hold their fingers a little way apart. ‘Just a second. I didn't see Em coming until they called out.’ Jo is pleased with the drawing, but regrets not noticing who was looking."
      "Jo explained whom the paper cat was meant to fool."
      :after #("lift-picture") :pattern "ask ?thing about the paper cat")

    (Beat "em-story" "em-story" em.id
      "‘I saw those two colors and the shape near the ground,’ Em says. ‘I didn't stop to see the edge of the paper. I was already thinking about getting Calico away from the road.’ They smile at Jo. ‘Then you lifted it, and I felt rather like a fool. It was a good drawing from where I stood, even if it wasn't meant for me.’"
      "Em described the first glimpse and the mistake."
      :after #("lift-picture") :pattern "ask ?thing about the first look")

    (Beat "brush-story" "brush-story" nell.id
      "Nell tells you that the brush is Calico's, and that she keeps it on a hook at home. She brought it out herself. ‘The wood is light, and the grip sits well in my hand,’ she says. ‘It doesn't need a picture or a mark for me to know it.’ She is happy to lend its shape to the game, while keeping the brush in her care."
      "Nell described her brush and how she brought it out."
      :after #("show-brush") :pattern "ask ?thing about the blue brush")

    (Beat "cat-story" "cat-story" jo.id
      "‘Calico is inside,’ Jo says. ‘It likes to stalk string, but this cat is only paper.’ They show you the uneven line of the drawn tail. ‘I nearly made the tail too short. Then I thought Nell would know at once.’ Jo laughs at that. ‘Em didn't stop to measure the tail, did they?’ The real cat stays at home throughout the game."
      "Jo described the paper tail and the cat indoors."
      :after #("lift-picture") :pattern "ask ?thing about calico")

    (Beat "guess-story" "guess-story" em.id
      "Em says a good return trick should give Jo enough to guess. ‘I don't want to say a word nobody could ever know. A line can show a shape; a sound can give you a clue too.’ They tap one finger against the other. ‘And once Jo has had a proper try, we can show what made it. That's the part I like best.’"
      "Em explained what they want from the guessing game."
      :after #("hear-em") :pattern "ask ?thing about guessing")

    (Beat "line-story" "line-story" nell.id
      "Nell looks at the pencil. ‘A line around something can tell you more than a name written underneath,’ she says. ‘You notice the narrow grip and the wide end, and you have to think about what fits the shape.’ Jo says a line can also look like a spoon. Nell answers, ‘Then perhaps the person drawing it needs a hand that wobbles less.’ Em gives her a look."
      "Nell and Jo considered what a drawn line can show."
      :after #("show-brush") :pattern "ask ?thing about a drawn line")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {nell.id street.id jo.id street.id em.id street.id}
  :props {brush.id nell.id
          tray street.id mat street.id
          paper tray card mat pencil mat bell mat}
  :local
    {tray (Entity "feature" "the low tray" #("tray")
            "A low tray rests beside the paved path.")
     mat (Entity "feature" "the small mat" #("mat")
            "A small mat lies beside the tray.")
     paper (Entity "feature" "the paper cat" #("paper cat" "picture")
             "A paper cat has a gray front, a tan back, and a long drawn tail.")
     card (Entity "feature" "the card" #("card")
            "A small card has room for a drawn line.")
     pencil (Entity "feature" "the pencil" #("pencil")
              "A pencil rests on the mat.")
     bell (Entity "feature" "the little bell" #("bell")
            "A little bell makes a high, clear sound.")}
  :fixtures [brush.id tray mat paper card pencil bell]
  :open-holders {tray "on" mat "on"}
  :aliases {nell.id #("nell") jo.id #("jo") em.id #("em") brush.id #("brush")}
  :answers {"where is calicos brush" brush-place
            "where is the paper cat" paper-place
            "where is the card" card-place
            "where is the bell" bell-place
            "what did em see" em-saw
            "what is the return trick" return-plan}
  :village v))

(setv common
  #("call em back"
    "where is the paper cat"
    "lift the paper with jo"
    "where is the paper cat"
    "listen to em plan"
    "where is calicos brush"
    "invite nell to show the brush"
    "where is calicos brush"
    "discuss the return trick with em"))

(setv picture-route
  #("choose the outline with em"
    "where is the card"
    "where is calicos brush"
    "trace the brush with em"
    "where is the card"
    "where is calicos brush"
    "turn the picture toward jo"
    "hear the outline guess from jo"
    "where is calicos brush"
    "finish the outline with nell"))

(setv sound-route
  #("choose the sound with em"
    "where is the bell"
    "hide the bell with em"
    "where is the bell"
    "sound the hidden bell with em"
    "hear the sound guess from jo"
    "where is the bell"
    "finish the sound with em"))

(setv walkthroughs
  {"picture-end" (+ common picture-route)
   "sound-end" (+ common sound-route)})

(setv optional-talk
  #("ask jo about the paper cat"
    "ask em about the first look"
    "ask nell about the blue brush"
    "ask jo about calico"
    "ask em about guessing"
    "ask nell about a drawn line"
    "what did em see"
    "what is the return trick"))

(setv optional-walkthroughs
  {"picture-end" (+ common optional-talk picture-route)
   "sound-end" (+ common optional-talk sound-route)})

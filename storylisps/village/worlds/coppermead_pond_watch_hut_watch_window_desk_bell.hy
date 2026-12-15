"A card under a slate gives June reason to hear an old sound differently."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bell (v.fact "pond-watch-hut-watch-window-desk-bell")
      hut (v.fact "pond-watch-hut")
      window (v.fact "pond-watch-hut-watch-window")
      green (v.fact "bell-green")
      june (v.fact "june-cope")
      selma (v.fact "selma-kaur")
      zaki (v.fact "zaki-ames")
      table "cwl-table"
      pocket "cwl-card-pocket"
      slate "cwl-slate"
      card "cwl-card"
      tin "cwl-tin"
      shelf "cwl-high-shelf"
      arrow "cwl-chalk-arrow"
      circle "cwl-chalk-circle")

(assert (and (= (bell.one "owner") hut.id)
             (= (bell.one "kept-at") window.id)))
(assert (and (bell.allowed? "shift" june.id)
             (not (bell.allowed? "take" june.id))))
(assert (and (= (bell.attribute "base") "brass")
             (= (get bell.fields "slot") "shelf")
             (= (get (get window.slots "shelf") "access") "keeper")))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (= (green.attribute "access") "open")
             (in selma.id (june.targets "neighbor"))))

(setv entry-room green.id
      anchor-facts #("pond-watch-hut-watch-window-desk-bell"
                     "pond-watch-hut" "pond-watch-hut-watch-window"
                     "bell-green" "june-cope" "selma-kaur" "zaki-ames"))

(defn card-place [w]
  (if (not (in "slide-slate" w.story))
    "The card is in the pocket under the slate. You can't see it yet."
    (at-item w card)))

(defn bell-place [w]
  (at-item w bell.id))

(defn sound-memory [w]
  (cond
    (in "try-sounds" w.story)
    "June first remembered two bell rings. After hearing the bell and tin, she remembers knocking the tin after the bell, though she can't prove every detail."
    (in "hear-june" w.story)
    "June remembers two bell rings. Selma remembers a bell and then a knock on the tin."
    (in "hear-selma" w.story)
    "Selma remembers a bell and then a knock on the tin. June hasn't yet told you her version."
    True
    "June and Selma are waiting to tell you what they remember."))

(defn card-evidence [w]
  (cond
    (in "read-card" w.story)
    "Selma's card says bell, then tin. She says she wrote it that afternoon; it doesn't say who touched either one."
    (in "slide-slate" w.story)
    "The card is uncovered, but you haven't read its pencil marks."
    True
    "Selma says there is a card under the slate. You haven't seen its marks."))

(defn story-choice [w]
  (cond
    (in "end-order" w.story)
    "Zaki has heard the order. The card and a chalk arrow are on the table."
    (in "end-change" w.story)
    "Zaki has heard why June changed her mind. The bell and a chalk circle are on the table."
    (in "mark-order" w.story)
    "You chose the order; the card and a chalk arrow are on the table."
    (in "show-card" w.story)
    "You chose the order and showed Zaki the card on the table."
    (in "choose-order" w.story)
    "You chose to tell Zaki the order. The choice itself moved nothing."
    (in "mark-change" w.story)
    "You chose June's change of mind; the bell and a chalk circle are on the table."
    (in "place-bell" w.story)
    "You chose June's change of mind. June has placed the bell on the table."
    (in "choose-change" w.story)
    "You chose to tell Zaki why June changed her mind. The choice itself moved nothing."
    True
    "You haven't chosen which part to tell Zaki."))

(defn slate-place [w]
  (at-item w slate))

(setv story-type
  (connected-story
    "June and Selma's Second Sound"
    green.id
    "A slate slips on a small table on Bell Green, and a sharp knock makes June jump. ‘There! The bell rang twice that afternoon,’ she says. Her friend Selma shakes her head. ‘Once, and then the tin.’ Zaki, passing with time for a story, wants to hear what happened. A blue edge shows beneath the slate; June and Selma both reach toward it, then stop."
    "Help June and Selma test their memories, then choose which part to tell Zaki."
    {"end-order" #("order-told" "Zaki leaves the card and its arrow where everyone can see them.")
     "end-change" #("change-told" "Zaki leaves the bell and its chalk circle on the table with June.")}
    #((Beat "hear-selma" "hear-selma" selma.id
       "Selma steadies the table with one hand. ‘That afternoon I heard the bell once. Then there was a knock, like a finger on this tin.’ She touches its rim. ‘June was beside me, but she says there were two rings.’ June gives her a quick smile. ‘I do say that.’ Selma wants the card beneath the slate read before either of them tells Zaki the whole story."
       "Selma remembers one bell and a knock." :pattern "listen to ?thing")

      (Beat "hear-june" "hear-june" june.id
       "June holds up two fingers. ‘I was sure of two rings. One, then another, close together.’ She looks at Selma rather than at the tin. ‘We were talking, and I turned when I heard them. I can't see my hands in that bit of my memory.’ Zaki leans against the table. ‘Then let's not give my ears more than you know,’ he says."
       "June remembers two rings but not what her hands did." :after #("hear-selma") :pattern "hear the second sound from ?thing")

      (Beat "slide-slate" "slide-slate" slate
       "You slide the slate off the little pocket and onto the table. It makes a dry scrape, then stops beside the tin. A card with a blue edge is inside the pocket, its pencil marks facing up. Selma lets out a breath. ‘I put the slate there so the card wouldn't blow away. I didn't mean to make everyone jump.’ June laughs, quietly, and draws her hands back."
       "The slate is on the table and the card is uncovered."
       :after #("hear-june") :reveal #(#(slate table)) :pattern "slide ?thing aside")

      (Beat "read-card" "read-card" card
       "You read the pencil words aloud: ‘Bell, then tin.’ Under them is a small line, drawn toward the right. Selma says she wrote the words that afternoon, while she and June were still talking about the sound. ‘I wanted to remember the order,’ she says. The card doesn't name the person who touched the tin, and there is no time written on it."
       "Selma's card records bell, then tin, but not who touched it."
       :after #("slide-slate") :pattern "read ?thing with selma")

      (Beat "compare-june" "compare-june" june.id
       "June bends to read the card herself. ‘You wrote tin then, not just today?’ Selma nods. June runs a finger along the table, stopping short of the card. ‘I still hear two bright sounds in my head. But I don't remember seeing the bell ring a second time.’ She asks whether she can bring the bell out for a listen."
       "June distinguishes the sound she remembers from what she saw."
       :after #("read-card") :pattern "compare the card with ?thing")

      (Beat "fetch-bell" "fetch-bell" june.id
       "June goes into the hut and comes back with the Watch Window desk bell. She keeps it in her hand. Its red top is quiet above the small brass base, and the gray trim catches the soft light. ‘I can shift it,’ she says. ‘Let's hear it beside the tin before I put it anywhere.’ Selma gives the table a little room."
       "June brought the actual desk bell out and holds it."
       :after #("compare-june") :reveal #(#(bell.id june.id))
       :pattern "ask ?thing to bring the bell")

      (Beat "try-sounds" "try-sounds" june.id
       "June rings the bell once. Its clear note hangs in the air. Then she taps the tin: a short, bright knock follows. She looks down at her hand. ‘Oh. I think I knocked the tin after the bell. I can almost feel the rim under my finger.’ Selma points to the card, not to June. ‘That fits what I wrote.’ June agrees it fits, without claiming the card names her."
       "The two sounds prompt June to remember knocking the tin."
       :after #("fetch-bell") :pattern "try the sounds with ?thing")

      (Beat "hear-zaki" "hear-zaki" zaki.id
       "Zaki lifts the slate just enough to make a little space, then leaves it where it was on the table. ‘I came for a story, not a list of everything,’ he says. ‘Tell me the order, or tell me why June changed her mind. Either one would be worth hearing.’ June keeps the bell in her hand while Selma waits for you to choose."
       "Zaki asks for either the order or the reason June changed her mind."
       :after #("try-sounds") :pattern "offer a story to ?thing")

      (Beat "ask-writing" "ask-writing" selma.id
       "Selma remembers writing on the card with a blue edge with a short pencil. ‘I put down the two things in the order I heard them. I didn't write June's name, because at the time I wasn't looking at her hands.’ She smiles at June. ‘You were telling me something, and I didn't want to ask you to stop while I wrote.’"
       "Selma explains why the card records sounds rather than hands."
       :after #("read-card") :pattern "ask ?thing about the pencil")

      (Beat "ask-first-sound" "ask-first-sound" selma.id
       "‘The first sound had a long tail,’ Selma says. She holds a hand in the air, then lets it fall. ‘The second was short. I thought of the tin, but I didn't see the knock.’ She pauses. ‘That is what I remember hearing. I wouldn't like Zaki to think I watched every finger as well.’"
       "Selma separates what she heard from what she saw."
       :after #("hear-june") :pattern "ask ?thing about the first sound")

      (Beat "ask-listener" "ask-listener" zaki.id
       "Zaki says he wasn't there that afternoon. ‘When I heard you two disagree just now, I thought one of you must have forgotten the whole thing. That was too quick.’ He rubs a thumb across the edge of the table. ‘A short story can have a gap in it. Tell me where the gap is, and I can keep it there.’"
       "Zaki says he was not there and wants to hear the gap."
       :after #("hear-selma") :pattern "ask ?thing what he heard")

      (Beat "tap-tin" "tap-tin" tin
       "You tap the rim of the tin with a finger. The knock is bright and short, and the tin stays where it is. Selma tries the table beside it; that sound is less bright. ‘That's the difference I was trying to tell June,’ she says. The sound now helps you hear the difference, though it cannot by itself tell you who touched the tin before."
       "The tin makes a short bright knock when tapped."
       :after #("try-sounds") :pattern "tap ?thing gently")

      (Beat "ask-doubt" "ask-doubt" june.id
       "June holds out a finger and curls it against her thumb. ‘I remember that little knock now. I don't remember every word we were saying.’ She looks at Selma. ‘Your card helped me stop trying to make both sounds into bell rings.’ Selma answers, ‘And I didn't see your hand. We can leave that bit as a memory, not make it more.’"
       "June explains why she changed her mind and what remains uncertain."
       :after #("try-sounds") :pattern "ask ?thing about changing her mind")

      (Beat "ask-shelf" "ask-shelf" june.id
       "‘The usual place for the bell is the high shelf at the Watch Window,’ June says. ‘I brought it out so we could hear it against the tin.’ She points toward the hut. ‘The top is red, but it's the brass base I feel when I pick it up.’ Selma says the two sounds are easier to tell apart when they are close together."
       "June describes where she fetched the bell and how it feels."
       :after #("fetch-bell") :pattern "ask ?thing about the shelf")

      (Beat "choose-order" "choose-order" selma.id
       "You choose to tell Zaki the order: a bell, then a tin. Selma nods at the pencil line. ‘That's the part I wrote down while it was fresh.’ June says she can add that she first remembered the second sound as another bell. The card remains in its pocket, and June still holds the bell; choosing the story has not moved either one."
       "You chose to tell Zaki the order; nothing moved."
       :after #("hear-zaki") :group "story-choice" :pattern "choose the order with ?thing")

      (Beat "show-card" "show-card" zaki.id
       "You lift the card out of its pocket and lay it on the table in front of Zaki. He reads the words and follows the pencil line with a finger held just above the paper. ‘Bell, then tin,’ he says. Selma tells him when she wrote it. June adds, ‘I heard two sounds, but I had the second one wrong.’"
       "The card is on the table for Zaki to read."
       :after #("choose-order") :reveal #(#(card table))
       :pattern "show the card to ?thing")

      (Beat "mark-order" "mark-order" zaki.id
       "Zaki offers a bit of chalk from his pocket. You draw an arrow on the table beside the card, pointing from the word bell toward the word tin. He tilts his head. ‘Now I can see the order as well as hear it.’ Selma asks that the pencil words stay clear, so you leave a little space between the chalk and the card."
       "A chalk arrow is visible beside the card."
       :after #("show-card") :reveal #(#(arrow table))
       :pattern "draw the order with ?thing")

      (Beat "end-order" "end-order" zaki.id
       "Zaki reads the two words once more, then points along the chalk arrow. ‘One sound, then the other. I can tell it that way.’ June gives Selma a quick smile. ‘And I can stop ringing that bell twice in my head.’ The card lies beside the arrow; the slate rests nearby, no longer covering the pocket."
       "Zaki heard the order and can see the card and arrow."
       :after #("mark-order") :pattern "finish the order for ?thing")

      (Beat "choose-change" "choose-change" selma.id
       "You choose to tell Zaki why June changed her mind. Selma looks at June. ‘It's your memory; shall we tell it together?’ June agrees. She wants Zaki to hear the two sounds himself before she explains. The card stays in its pocket, and June still holds the bell. Nobody has moved either one just by choosing the story."
       "You chose to tell Zaki about June's change of mind; nothing moved."
       :after #("hear-zaki") :group "story-choice" :pattern "choose the change with ?thing")

      (Beat "place-bell" "place-bell" june.id
       "At your request, June sets the bell on the table beside the tin. Its brass base makes a soft sound against the wood. ‘There,’ she says. ‘He can hear each one from the same place I did today.’ Zaki bends close, careful not to cover the red top with his hand. The card with a blue edge remains in its pocket."
       "June placed the actual desk bell on the table."
       :after #("choose-change") :reveal #(#(bell.id table))
       :pattern "ask ?thing to set the bell")

      (Beat "mark-change" "mark-change" zaki.id
       "Zaki offers you a bit of chalk. You draw a small circle on the table beside the bell, leaving the bell where June put it. ‘That can be the pause before the second sound,’ he says. June rings the bell once and taps the tin. Zaki listens to the note and the knock, then waits for her to speak."
       "The bell and a chalk circle are visible on the table."
       :after #("place-bell") :reveal #(#(circle table))
       :pattern "draw the pause with ?thing")

      (Beat "end-change" "end-change" zaki.id
       "June tells Zaki that Selma's card made her doubt the second ring, and the sound of the tin brought back the feel of its rim under her finger. ‘I think I knocked it,’ she says. ‘I can't see my hand in the old moment.’ Zaki nods. ‘That's a good bit to leave in the story.’ The bell rests beside the chalk circle."
       "Zaki heard why June changed her mind and what she cannot see."
       :after #("mark-change") :pattern "finish the change for ?thing"))

    :rooms [green.id hut.id window.id]
    :cast {june.id green.id selma.id green.id zaki.id green.id}
    :props {bell.id shelf table green.id pocket table slate pocket card pocket
            tin table shelf window.id arrow None circle None}
    :local {table (Entity "feature" "the small table" #("table")
                    "A small wooden table stands on Bell Green.")
            pocket (Entity "feature" "the card pocket" #("pocket")
                     "A shallow pocket rests on the table.")
            slate (Entity "feature" "the slate" #("slate")
                    "A flat piece of slate, just large enough to cover the pocket.")
            card (Entity "feature" "the blue edged card" #("card")
                   "A small card with a blue edge has pencil marks on it.")
            tin (Entity "feature" "the small tin" #("tin")
                  "A small tin with a firm rim stands on the table.")
            shelf (Entity "feature" "the high shelf" #("shelf")
                    "The high shelf at the Watch Window is for the keeper.")
            arrow (Entity "feature" "the chalk arrow" #("arrow")
                    "A chalk arrow points along the table.")
            circle (Entity "feature" "the chalk circle" #("circle")
                     "A small chalk circle marks a pause on the table.")}
    :fixtures [bell.id table pocket slate card tin shelf arrow circle]
    :open-holders {table "on" pocket "in" shelf "on"}
    :holder-covers {pocket slate}
    :aliases {june.id #("june") selma.id #("selma") zaki.id #("zaki")
              bell.id #("bell" "desk bell") window.id #("window")
              hut.id #("hut")}
    :answers {"where is the card" card-place
              "where is the bell" bell-place
              "where is the slate" slate-place
              "what did june remember" sound-memory
              "what does the card say" card-evidence
              "what did we choose" story-choice}
    :village v))

(setv common
  #("listen to selma"
    "hear the second sound from june"
    "where is the card"
    "where is the slate"
    "slide slate aside"
    "where is the card"
    "where is the slate"
    "read card with selma"
    "what does the card say"
    "compare the card with june"
    "where is the bell"
    "ask june to bring the bell"
    "where is the bell"
    "what did june remember"
    "try the sounds with june"
    "what did june remember"
    "offer a story to zaki"))

(setv walkthroughs
  {"end-order"
   (+ common #("what did we choose"
               "choose the order with selma"
               "what did we choose"
               "where is the card"
               "show the card to zaki"
               "where is the card"
               "draw the order with zaki"
               "what did we choose"
               "finish the order for zaki"))
   "end-change"
   (+ common #("what did we choose"
               "choose the change with selma"
               "what did we choose"
               "where is the bell"
               "ask june to set the bell"
               "where is the bell"
               "draw the pause with zaki"
               "what did we choose"
               "finish the change for zaki"))})

(setv optional-walkthroughs
  {"end-order"
   #("listen to selma"
     "ask zaki what he heard"
     "hear the second sound from june"
     "ask selma about the first sound"
     "slide slate aside"
     "read card with selma"
     "ask selma about the pencil"
     "compare the card with june"
     "ask june to bring the bell"
     "ask june about the shelf"
     "try the sounds with june"
     "tap tin gently"
     "ask june about changing her mind"
     "offer a story to zaki"
     "choose the order with selma"
     "show the card to zaki"
     "draw the order with zaki"
     "finish the order for zaki")})

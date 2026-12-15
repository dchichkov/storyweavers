"William picks the box instead of the brush."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "birchfield-william-brush")
      mae (v.fact "mae-cole")
      erin (v.fact "erin-cole")
      william (v.fact "birchfield-william")
      home (v.fact "birchfield-23-kite-rise")
      road (v.fact "kite-rise")
      next-road (v.fact "lime-fold")
      home-access (get home.fields "access")
      road-access (road.attribute "access")
      mae-pronouns (get mae.fields "pronouns")
      erin-pronouns (get erin.fields "pronouns")
      william-pronouns (get william.fields "pronouns")
      box "william-box-scene-box"
      mat "william-box-scene-mat"
      cloth "william-box-scene-cloth"
      tray "william-box-scene-tray"
      hook "william-box-scene-hook")

(assert (= (brush.one "owner") mae.id))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "form") "comb")))
(assert (brush.allowed? "shift" mae.id))
(assert (and (= home-access "family") (= road-access "open")
             (= mae-pronouns "she") (= erin-pronouns "she")
             (= william-pronouns "it")))
(assert (in next-road.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("birchfield-william-brush" "mae-cole" "erin-cole"
                     "birchfield-william" "birchfield-23-kite-rise"
                     "kite-rise" "lime-fold"))

(defn cat-place [w]
  (cond
    (in "carry-home" w.story)
      "William is inside the box at home, under the cloth."
    (in "cover-box" w.story)
      "William is inside the box; the cloth covers the opening."
    (in "watch-choice" w.story)
      "William is in the box. Its head is visible over the rim."
    True "William is on the mat, with one paw at the rim of the box."))

(defn brush-place [w]
  (cond
    (in "hang-brush" w.story)
      "Mae put William's brush on the hook at home."
    True (at-item w brush.id)))

(defn things-place [w]
  (+ (cat-place w) " " (at-item w box) " "
     (at-item w cloth) " " (brush-place w)))

(defn plan-state [w]
  (cond
    (in "home-finish" w.story)
      "The box is at home under the cloth, and the brush is on its hook. The next try can wait."
    (in "hang-brush" w.story)
      "Mae has put the brush on its hook. The box is at home under the cloth."
    (in "carry-home" w.story)
      "Mae has carried the covered box home; she still has the brush."
    (in "cover-box" w.story)
      "Erin has covered the box. Mae has not carried it home yet."
    (in "home-choice" w.story)
      "Mae and Erin chose to prepare inside. The box and brush have not moved because of that choice."
    (in "street-finish" w.story)
      "The box is on the cloth and the brush is on the tray. The next try is set up outside."
    (in "tray-brush" w.story)
      "The box is on the cloth and the brush is on the tray."
    (in "box-on-cloth" w.story)
      "The box is on the cloth. Mae still has the brush."
    (in "spread-cloth" w.story)
      "The cloth is on the mat; the box has not been moved onto it yet."
    (in "street-choice" w.story)
      "Mae and Erin chose to prepare outside. The box and brush have not moved because of that choice."
    True "Nobody has chosen where to prepare the next try yet."))

(defn mistake-state [w]
  (cond
    (in "erin-mistake" w.story)
      "Erin thought the sound of the tray would bring William toward the brush. Instead, William went into the box."
    (in "watch-choice" w.story)
      "William went into the box instead of coming to the brush. Erin has not yet explained what she expected."
    True "Erin has tapped the tray, but William has not yet made its choice."))

(defn brush-facts [w]
  "William's brush belongs to Mae. It is a small blue comb with a wooden base and a round edge.")

(setv story-type
 (connected-story
  "William and the Box by the Door"
  road.id
  "Clink. Erin taps a small tray, hoping William will turn toward Mae's brush. Instead, the cat puts one tan paw over the rim of a box beside the mat. Mae stops with the blue brush in her hand. They are on Kite Rise, just outside the family home, with the door close by. ‘Oh,’ says Erin. ‘That wasn't what I meant.’"
  "Watch William's choice, then help Mae and Erin prepare a different next try."
  {"street-finish" #("outside-ready"
                     "The box rests on the cloth, with the brush visible on the tray. Mae and Erin can wait for William before trying again.")
   "home-finish" #("inside-ready"
                   "The covered box is at home and the brush is on its hook. Mae and Erin can try again inside when they are ready.")}
  #(
   (Beat "watch-choice" "watch-choice" mae.id
    "William shifts its weight, climbs into the box and turns once. The box gives a small scrape on the paving. Its brown back settles below the rim, but its ears and eyes remain visible. Mae keeps the brush still. ‘Well, you've chosen that,’ she says softly. Erin holds the tray quiet, her mouth open. The mat is empty where the cat had been standing."
    "William got into the box, climbing from the mat."
    :reveal #(#(william.id box))
    :pattern "watch william with ?thing")

   (Beat "erin-mistake" "hear-mistake" erin.id
    "‘I thought the clink would make William look this way,’ Erin says. ‘Then Mum could use the brush.’ She taps her own boot instead of the tray. ‘But the box was right there, and William went into it.’ Mae gives her a quick smile. ‘You were trying to help. Let's see what the box is like before we decide what to do next.’"
    "Erin explained what she expected the tray sound to do."
    :after #("watch-choice")
    :pattern "hear the mistake from ?thing")

   (Beat "feel-rim" "feel-rim" erin.id
    "You run a finger along the part of the box rim away from William. It is smooth enough to rest a hand on, but the box shifts a little against the paving. Erin puts her hand near yours without reaching inside. ‘It moved when William was climbing in,’ she says. ‘Maybe it needs something under it.’ William watches the hands from below the rim."
    "The visitor and Erin found that the box shifts on the paving."
    :after #("erin-mistake")
    :pattern "feel the box rim with ?thing")

   (Beat "count-spaces" "count-spaces" mae.id
    "Mae crouches beside you and points out the mat, the tray and the blue cloth. ‘We could make a place here and leave the brush where I can reach it,’ she says. ‘Or I could carry the box inside and put the brush back on its hook. We don't have to brush William now.’ Erin looks from the door to the box. ‘Can I help either way?’"
    "Mae offered a place outside or a pause inside."
    :after #("feel-rim")
    :pattern "count the spaces with ?thing")

   (Beat "street-choice" "choose-outside" mae.id
    "‘Let's prepare here,’ you say. Mae nods toward the mat. ‘The cloth can go under the box, and the tray can hold my brush. Then William can see it without my hand coming over the rim.’ Erin likes the idea of making a place the cat has already chosen. For now the cloth, box and brush all remain where they were."
    "The visitor chose to prepare the next try outside."
    :after #("count-spaces") :group "next-place"
    :pattern "choose the outside place with ?thing")

   (Beat "home-choice" "choose-inside" mae.id
    "‘Let's prepare inside,’ you say. Mae looks at the door and then at William's ears. ‘I can carry the box home and hang the brush up. We can let the next try wait until we're indoors.’ Erin wants to help with the cloth. Nobody has moved the box or the brush yet; the choice gives them a plan, not a finished job."
    "The visitor chose to prepare the next try inside."
    :after #("count-spaces") :group "next-place"
    :pattern "choose the inside place with ?thing")

   (Beat "spread-cloth" "spread-cloth" erin.id
    "You lift the blue cloth from the tray and spread it over the mat. Erin catches a corner before it folds under itself. The cloth lies flat, with room for the box and a little blue edge showing around it. ‘There,’ she says. ‘Not a boat sail today.’ Mae keeps hold of the brush while William peers over the box rim at your hands."
    "The visitor spread the cloth on the mat."
    :after #("street-choice") :reveal #(#(cloth mat))
    :pattern "spread the cloth with ?thing")

   (Beat "box-on-cloth" "settle-box" mae.id
    "Mae puts the brush in one hand and lifts the box just enough to set it on the cloth. William stays inside, its ears above the rim. This time the box makes no scrape on the paving. You steady the edge of the mat while Mae lets go. Erin gives the box a long look. ‘It's still William's choice to stay there,’ she says."
    "Mae moved the box onto the cloth with William inside."
    :after #("spread-cloth") :reveal #(#(box cloth))
    :pattern "settle the box with ?thing")

   (Beat "tray-brush" "rest-brush" mae.id
    "Mae lays William's brush on the now empty tray, with the round edge toward the middle. Its blue back does not shine and is easy to see against the tray. She does not pass it to you or reach into the box. ‘I'll be the one to use it,’ she says. Erin leans down for a look, then steps back so William has an open view."
    "Mae placed her brush on the tray."
    :after #("box-on-cloth") :reveal #(#(brush.id tray))
    :pattern "rest the brush on the tray with ?thing")

   (Beat "street-finish" "leave-outside" erin.id
    "Erin sits back on her heels. ‘I was going to make another clink,’ she says, ‘but I think I'll save it.’ Mae laughs quietly and stays beside the tray. William watches them from the box, with the cloth showing at its edges. The brush is ready, but nobody starts another stroke. They have made a place to wait as well as a place to try."
    "The outside place is ready for a later try."
    :after #("tray-brush")
    :pattern "leave the outside place ready with ?thing")

   (Beat "lift-cloth" "lift-cloth" erin.id
    "Erin lifts the blue cloth from the tray and gathers it in both hands. ‘I can hold it high enough not to touch William,’ she says. You hold the tray steady until the last corner comes free. Mae watches the cat over the box rim and keeps the brush in her other hand. The box remains on the paving for now."
    "Erin lifted and holds the cloth."
    :after #("home-choice") :reveal #(#(cloth erin.id))
    :pattern "lift the cloth with ?thing")

   (Beat "cover-box" "shade-box" erin.id
    "Erin lays the cloth over the opening, leaving it loose across the rim. The blue edge hangs down the side of the box. William is no longer visible under it. ‘I didn't push it down,’ Erin says, showing you her empty hands. Mae puts her fingers under the box and waits a moment before lifting, listening for movement from inside."
    "Erin covered the box with the cloth."
    :after #("lift-cloth") :reveal #(#(cloth box))
    :pattern "shade the box with ?thing")

   (Beat "carry-home" "carry-home" mae.id
    "Mae lifts the covered box with both hands and carries it through the family door. You wait with Erin on Kite Rise. There is a soft scrape from inside, then Mae comes back out, still holding the brush. ‘The box is on the floor,’ she says. ‘William stayed inside it.’ Erin looks as if she is no longer worried, though she cannot see the cat through the door."
    "Mae carried the covered box, with William inside, home."
    :after #("cover-box") :reveal #(#(box home.id))
    :pattern "carry the box home with ?thing")

   (Beat "hang-brush" "hang-brush" mae.id
    "Mae takes the brush inside and hangs it on its hook. When she returns, her hands are empty. ‘It can stay ready there,’ she says. ‘I'll get it when we're ready for another try.’ Erin picks a loose thread from her sleeve. You can see the empty tray and mat outside; the brush and the covered box are now at home."
    "Mae returned William's brush to its hook at home."
    :after #("carry-home") :reveal #(#(brush.id hook))
    :pattern "hang the brush home with ?thing")

   (Beat "home-finish" "leave-inside" erin.id
    "Erin leaves the empty tray beside the mat for the moment. ‘Next time I'll ask about the sound first,’ she says. Mae holds the door for her and smiles at you. The next try will be inside, with the box already there and the brush on its hook. Neither of them claims to know whether William will want a stroke then."
    "The box and brush are at home for a later try."
    :after #("hang-brush")
    :pattern "leave the inside place ready with ?thing")

   (Beat "brush-story" "hear-brush" mae.id
    "‘It's William's brush, but it belongs to me,’ Mae says. ‘It's a little wooden comb, blue on the back, with a round edge. I keep it on a hook at home and wipe it when it needs care.’ She curls her fingers as if holding the small grip. ‘I like a tool I can hold without having to squeeze it hard.’"
    "Mae described her brush and where she keeps it."
    :after #("watch-choice")
    :pattern "hear the brush story from ?thing")

   (Beat "witness-story" "hear-witness" erin.id
    "Erin shows you with her hands how William stepped from the mat into the box. ‘First one paw, then the other. I thought it would turn toward me when I tapped the tray, but it looked at the box instead.’ She makes a small turning motion. ‘I saw its ears come up over the rim after it settled. That was funny.’"
    "Erin described what she saw when William entered the box."
    :after #("watch-choice")
    :pattern "hear what happened from ?thing")

   (Beat "cat-story" "hear-cat" mae.id
    "Mae smiles at the memory of William's turn in the box. ‘It's a cat with a mind of its own,’ she says. ‘I know it likes to stalk string, but that doesn't tell me what it'll choose when I bring out a brush.’ She rubs her thumb against a finger. ‘I was ready for a stroke. William was ready for somewhere else.’"
    "Mae distinguished William's familiar play from this choice."
    :after #("watch-choice")
    :pattern "hear about william from ?thing")

   (Beat "sound-story" "hear-sound" erin.id
    "‘The tray made a much bigger sound than I thought it would,’ Erin says. She makes a little clink with her tongue, then a louder one and laughs at the difference. ‘I wasn't trying to make William afraid. I wanted it to look at me.’ Mae says she heard the sound too, but she can't tell from that alone what the cat thought."
    "Erin described the sound she made without guessing William's thoughts."
    :after #("erin-mistake")
    :pattern "hear the tray sound from ?thing")

   (Beat "compare-places" "compare-places" mae.id
    "‘Outside we can use the cloth under the box and keep the brush near us,’ Mae says. ‘Inside I can put the brush back on its hook and leave the box in the house. Either way, the next stroke can wait.’ Erin says she likes being able to help with the cloth. Mae agrees that Erin has a part in both plans."
    "Mae compared the two things prepared."
    :after #("count-spaces")
    :pattern "compare the places with ?thing")

   (Beat "cloth-story" "hear-cloth" erin.id
    "‘I brought the blue cloth out folded on the tray,’ Erin says. ‘It felt soft when I picked it up, and it's big enough to go over the box or under it.’ She spreads her hands to show its width. ‘I thought we'd use it for the brush, not the box.’ Mae says a thing can be useful in more than one way."
    "Erin described the cloth she brought out."
    :after #("watch-choice")
    :pattern "hear about the cloth from ?thing")
  )
  :rooms [road.id next-road.id home.id]
  :closed [home.id]
  :cast {mae.id road.id erin.id road.id william.id mat}
  :props {brush.id mae.id box road.id mat road.id cloth tray
          tray road.id hook home.id}
  :local {box (Entity "feature" "the small box" #("box")
                      "A small box with a broad rim.")
          mat (Entity "feature" "the mat" #("mat")
                      "A mat laid beside the family door.")
          cloth (Entity "feature" "the blue cloth" #("cloth")
                        "A soft blue cloth, large enough for the box.")
          tray (Entity "feature" "the small tray" #("tray")
                       "A small tray with a shallow edge.")
          hook (Entity "feature" "the brush hook" #("hook")
                       "The hook where Mae keeps William's brush.")}
  :details {brush.id "A small blue comb with a wooden base and a round edge."
            william.id "A small cat with a tan front, a brown back and pointed ears."}
  :aliases {mae.id #("mae") erin.id #("erin") william.id #("william")
            brush.id #("brush")}
  :fixtures [brush.id william.id box mat cloth tray hook]
  :open-holders {box "in" mat "on" cloth "on" tray "on" hook "on"}
  :holder-covers {box cloth}
  :answers {"what has moved" things-place
            "where is william" cat-place
            "where is the brush" brush-place
            "where is the cloth" (fn [w] (at-item w cloth))
            "where is the box" (fn [w] (at-item w box))
            "what is the plan" plan-state
            "what did erin expect" mistake-state
            "what is the brush like" brush-facts}
  :village v))

(setv common
  #("what has moved"
    "watch william with mae"
    "what has moved"
    "hear the mistake from erin"
    "feel the box rim with erin"
    "count the spaces with mae"
    "what has moved"))

(setv walkthroughs
 {"street-finish"
  (+ common
     #("choose the outside place with mae"
       "what has moved"
       "spread the cloth with erin"
       "what has moved"
       "settle the box with mae"
       "what has moved"
       "rest the brush on the tray with mae"
       "what has moved"
       "leave the outside place ready with erin"))
  "home-finish"
  (+ common
     #("choose the inside place with mae"
       "what has moved"
       "lift the cloth with erin"
       "what has moved"
       "shade the box with erin"
       "what has moved"
       "carry the box home with mae"
       "what has moved"
       "hang the brush home with mae"
       "what has moved"
       "leave the inside place ready with erin"))})

(setv optional-walkthroughs
 {"street-finish"
  (+ common
     #("hear the brush story from mae"
       "hear what happened from erin"
       "hear about william from mae"
       "hear the tray sound from erin"
       "compare the places with mae"
       "hear about the cloth from erin"
       "choose the outside place with mae"
       "what is the plan"
       "what has moved"
       "spread the cloth with erin"
       "what has moved"
       "settle the box with mae"
       "what has moved"
       "rest the brush on the tray with mae"
       "what has moved"
       "where is the brush"
       "leave the outside place ready with erin"))
  "home-finish"
  (+ common
     #("choose the inside place with mae"
       "what has moved"
       "lift the cloth with erin"
       "what has moved"
       "shade the box with erin"
       "what has moved"
       "carry the box home with mae"
       "what has moved"
       "hang the brush home with mae"
       "what has moved"
       "hear the brush story from mae"
       "hear what happened from erin"
       "hear about william from mae"
       "hear the tray sound from erin"
       "compare the places with mae"
       "hear about the cloth from erin"
       "what is the plan"
       "leave the inside place ready with erin"))})

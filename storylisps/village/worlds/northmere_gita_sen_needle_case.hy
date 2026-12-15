"An edge crosses Gita's case on Mirror Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      case (v.fact "gita-sen-needle-case")
      gita (v.fact "gita-sen")
      kim (v.fact "kim-ross")
      home (v.fact "northmere-31-mirror-turn")
      road (v.fact "mirror-turn")
      lane (v.fact "northmere-lane")
      tray "gita-sight-tray"
      near "gita-sight-near-stand"
      far "gita-sight-far-stand"
      mat "gita-sight-mat"
      card "gita-sight-card"
      thread "gita-sight-thread")

(assert (= (case.one "owner") gita.id))
(assert (case.allowed? "shift" gita.id))
(assert (= (case.attribute "base") "wood"))
(assert (and (= (get gita.fields "pronouns") "she")
             (= (get kim.fields "pronouns") "they")
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (in lane.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("gita-sen-needle-case" "gita-sen" "kim-ross"
                     "northmere-31-mirror-turn" "mirror-turn" "northmere-lane"))

(defn case-place [w]
  (at-item w case.id))

(defn card-place [w]
  (at-item w card))

(defn thread-place [w]
  (cond
    (in "gather-thread" w.story)
    "Gita has the loose thread. She picked it up after it slipped onto the far stand."
    (in "lift-card" w.story)
    "The loose thread is on the far stand. You can examine it before Gita picks it up."
    True
    "You haven't found a loose thread. Nothing has been lifted from under the card yet."))

(defn sight-state [w]
  (cond
    (in "compare-views" w.story)
    "From the first place, Kim saw a dark line appear to cross the case. After you shifted the card, they saw the card's edge apart from it. They now think the first line was the edge, not a mark on the wood."
    (in "shift-card" w.story)
    "The card has moved to the far stand. Its dark edge is apart from the case from the first place, but Kim hasn't yet compared the two views with you."
    (in "first-view" w.story)
    "Kim saw a dark line apparently crossing the case from the first place. The card is still on the near stand."
    (in "set-case" w.story)
    "The case is on the tray, with the card on the near stand. Kim hasn't yet shown you the first view."
    True
    "Kim noticed what looked like a dark line while Gita held the case. They haven't set up a closer view."))

(defn plan-state [w]
  (cond
    (in "mat-end" w.story)
    "Gita left the case on the blue mat for a little while."
    (in "hand-end" w.story)
    "Gita holds the case and plans to take it home."
    (in "settle-case" w.story)
    "The case is on the mat, as Gita chose. She hasn't finished looking at it there."
    (in "lift-case" w.story)
    "Gita has picked up the case, as she chose. She hasn't finished looking at it in her hand."
    (in "choose-mat" w.story)
    "Gita chose the mat, but the case is still on the tray."
    (in "choose-hand" w.story)
    "Gita chose to hold the case, but it is still on the tray."
    (in "gather-thread" w.story)
    "Gita has picked up the thread. She hasn't chosen where to leave the case."
    True
    "Gita wants to understand the line before deciding where to leave her case."))

(defn case-view [w]
  (cond
    (= (.get w.positions case.id) gita.id)
    "Gita has the case in her hand. It isn't available for an ordinary close inspection."
    (= (.get w.positions case.id) mat)
    "The case is on the blue mat. Its plain surface does not shine and is available to examine."
    (= (.get w.positions case.id) tray)
    "The case is on the tray. Its plain surface does not shine and is available to examine."
    True
    "The case isn't on either of the places set out for it."))

(setv story-type
 (connected-story
  "Gita and the Line That Moved"
  road.id
  "‘Wait, what's that line?’ Kim stops beside Gita on Mirror Turn. Gita has brought her small blue needle case outside, and Kim points toward it. From where they stand, a dark line seems to cross the case. Gita turns it in her hand, but Kim is already looking at the grey card behind her. A light breeze moves the card's edge."
  "Help Gita and Kim change the view, find out what made the line, and decide where the case will rest."
  {"mat-end" #("case-on-mat" "The case rests on the blue mat in the open air. Gita stays beside it.")
   "hand-end" #("case-in-hand" "Gita holds her case, ready to take it home.")}
  #((Beat "call-gita" "call-gita" gita.id
     "Gita turns toward you with a quick smile. ‘I don't remember a line on my case. I was bringing it out to show Kim the shape, not to start a puzzle.’ Kim leans aside, then back again. ‘It was there from here,’ they say. Gita keeps the case in her hand while you make room on the pavement."
     "Gita wants to know what Kim saw." :pattern "call ?thing over")
    (Beat "set-case" "set-case" gita.id
     "Gita places her case on the small tray. The blue wood looks quiet in the soft light. Kim sets the tray between two low stands; a grey card rests on the nearer one. ‘There,’ Gita says. ‘Now we can all look without passing my case about.’ Kim crouches at the end of the tray and points, but doesn't touch the case."
     "Gita placed her case on the tray." :after #("call-gita")
     :reveal #(#(case.id tray)) :pattern "set the case out with ?thing")
    (Beat "first-view" "first-view" kim.id
     "Kim asks you to stand beside them at the end of the tray. From there, a dark edge seems to run across the blue case. ‘I thought that was a mark,’ they say. Gita looks from a little to one side and shakes her head. ‘I see the card behind it. Can we change where that card stands?’"
     "Kim showed you the first sightline." :after #("set-case")
     :pattern "share the first view with ?thing")
    (Beat "shift-card" "shift-card" card
     "You lift the grey card by its edge and set it on the far stand. The card is now farther from the case, and its dark edge no longer lines up with the blue wood. Kim moves their head to the place where they stood before. Gita bends for a closer look at the case on the tray; neither of them moves it."
     "You shifted the card from the near stand to the far stand." :after #("first-view")
     :reveal #(#(card far)) :pattern "shift ?thing to the far stand")
    (Beat "compare-views" "compare-views" kim.id
     "Kim looks from the old place and then steps to one side. ‘Oh. I was wrong,’ they say. ‘The edge of the card looked as if it crossed the case. Now I can see a gap between them.’ Gita laughs softly. ‘A line that goes away when a card moves! That's easier to mend than my case.’ Kim smiles too."
     "Kim compared the views and corrected their first guess." :after #("shift-card")
     :pattern "compare the views with ?thing")
    (Beat "lift-card" "lift-card" card
     "You lift the card off the far stand and lay it beside the case on the tray. A short, pale thread slips from under the card onto the stand. One end is bent where the card rested on it; the other catches the light. ‘I was wondering why that card wouldn't sit quite flat,’ Kim says. Gita reaches toward the thread, then waits."
     "You exposed the loose thread and placed the card on the tray."
     :after #("compare-views") :reveal #(#(card tray) #(thread far))
     :pattern "lift ?thing by the edge")
    (Beat "gather-thread" "gather-thread" gita.id
     "Gita picks the little thread off the stand between finger and thumb. ‘It can come with me,’ she says. Kim runs a finger along the empty stand and finds it smooth. The thread is no longer there to examine. Gita holds it away from the case and looks at the tray, then at the blue mat beside the near stand."
     "Gita picked up the exposed thread." :after #("lift-card")
     :reveal #(#(thread gita.id)) :pattern "gather the thread with ?thing")

    (Beat "choose-mat" "choose-mat" gita.id
     "Gita points to the blue mat. ‘I'd like to leave the case there for a little while. Against blue, I can see its shape without that grey edge behind it.’ Kim agrees to help with the card. The choice hasn't moved anything: the case and card are still on the tray, and Gita still has the loose thread."
     "Gita chose the mat; the case remains on the tray."
     :after #("gather-thread") :group "case-choice"
     :pattern "choose the mat with ?thing")
    (Beat "settle-case" "settle-case" gita.id
     "Gita lifts her case from the tray and settles it on the blue mat. Its round edge makes a small sound against the cloth. She turns the case just enough to set it straight, then takes her hand away. ‘That's the shape I wanted to show you,’ she tells Kim. The tray has the grey card on it, but no case."
     "Gita moved her case from the tray to the mat." :after #("choose-mat")
     :reveal #(#(case.id mat)) :pattern "settle the case on the mat with ?thing")
    (Beat "mat-card" "mat-card" card
     "You set the grey card on the near stand again, beside rather than behind the mat. Its edge is easy to tell from the blue case now. Kim crouches and takes a careful look along both edges. ‘That makes two separate things,’ they say. Gita grins. ‘And this time I won't try to wipe a shadow off the wood.’"
     "You placed the card beside the case on the mat." :after #("settle-case")
     :reveal #(#(card near)) :pattern "set ?thing beside the mat")
    (Beat "mat-end" "mat-end" gita.id
     "Gita leaves the case on the mat and holds a hand beside it so Kim can see its small oval shape. ‘I'll stay here with it a bit,’ she says. Kim steps back, giving her the view. The card stands to one side, and the case remains where Gita placed it, ready for her to pick up when she wants to."
     "Gita left the case on the mat while she stays beside it."
     :after #("mat-card") :pattern "finish the mat view with ?thing")

    (Beat "choose-hand" "choose-hand" gita.id
     "Gita holds out her free hand. ‘I'd rather have the case with me. I can turn it slowly, and then take it home.’ Kim nods and offers to move the card out of her way. For now the case remains on the tray. Gita has chosen to pick it up, but she hasn't yet touched it."
     "Gita chose to hold her case; it remains on the tray."
     :after #("gather-thread") :group "case-choice"
     :pattern "choose the hand view with ?thing")
    (Beat "lift-case" "lift-case" gita.id
     "Gita takes the case from the tray and holds it in her free hand. She turns the small tube slowly, showing Kim its round edge. ‘There it is,’ she says. ‘The wood is plain.’ Kim looks closely without taking it. The tray now holds the card but not the case, which is no longer available there for you to examine."
     "Gita picked up and holds her case." :after #("choose-hand")
     :reveal #(#(case.id gita.id)) :pattern "lift the case with ?thing")
    (Beat "hand-card" "hand-card" card
     "You move the card from the tray back to the far stand, clear of Gita's hand. Kim watches the gap between the card and the case as Gita turns the case once more. ‘I can keep the two edges apart from here,’ they say. Gita closes her fingers around the case and thanks you for moving the card."
     "You moved the card clear of Gita's hand." :after #("lift-case")
     :reveal #(#(card far)) :pattern "clear ?thing from the tray")
    (Beat "hand-end" "hand-end" gita.id
     "Gita keeps the case in her hand and turns toward her home. ‘I'll put it back on its shelf when I go in,’ she says. Kim offers a small wave, still looking at the card as if they find it a little funny. Gita waves back with the hand that held the thread, then checks that she still has both the thread and the case."
     "Gita holds her case and intends to take it home."
     :after #("hand-card") :pattern "finish the hand view with ?thing")

    (Beat "kim-wish" "kim-wish" kim.id
     "Kim rubs a thumb over their palm. ‘Gita asked me to look at the shape. I turn wood, so I notice edges, but I can be too quick about what an edge belongs to.’ They lift and lower their shoulders a little. ‘I'd rather have a good look than give her a fine answer that turns out to be wrong.’"
     "Kim wants a careful look at the shape." :pattern "ask ?thing about the shape")
    (Beat "gita-case" "gita-case" gita.id
     "‘It's a little wooden tube,’ Gita says. ‘Blue, with grey trim. I like the feel of it in my hand, and it keeps my needles together.’ She makes an oval with her finger in the air. ‘The sides are plain. If I thought a new mark was there, I'd want to know before I started rubbing at it.’"
     "Gita described her case and why a line that seemed to be there would matter."
     :pattern "ask ?thing about her case")
    (Beat "kim-edge" "kim-edge" kim.id
     "Kim holds two fingers apart, then brings them into line with one eye. ‘From that first place, the card's edge and the case were in the same view. I called the line a mark before I had checked from the side.’ They separate their fingers again. ‘Moving the card gave me a different view. It didn't change the wood.’"
     "Kim explained the mistake in their first view." :after #("compare-views")
     :pattern "ask ?thing about the edge")
    (Beat "gita-touch" "gita-touch" gita.id
     "Gita rubs her thumb and finger together. ‘I nearly asked Kim to help me wipe the case. I'm glad we looked first. A wipe is useful when there's something on the wood, but that line wasn't there.’ She smiles at Kim. ‘I saw the card from my side and still didn't know what you were seeing.’"
     "Gita explained why she wanted another view." :after #("compare-views")
     :pattern "ask ?thing about wiping")
    (Beat "kim-thread" "kim-thread" kim.id
     "‘That thread was under the card,’ Kim says, pointing to the far stand. ‘When you lifted the card, it slipped out. The bent end showed where it had been caught.’ They pause. ‘It explains why the card didn't sit flat. It doesn't mean there was a mark on the case.’ Kim looks pleased to have made that difference clear."
     "Kim described the thread that slipped from under the card." :after #("lift-card")
     :pattern "ask ?thing about the thread")
    (Beat "gita-shelf" "gita-shelf" gita.id
     "Gita says the case usually rests on a shelf at home. ‘I brought it out today because Kim wanted to see the shape. I can carry it back myself when I'm ready.’ She glances toward her door and then at Kim. ‘A shelf is a good place to find it again, but it doesn't give us much room to look together.’"
     "Gita described the usual shelf for her case and today's visit."
     :pattern "ask ?thing about the shelf"))
  :rooms [road.id lane.id home.id]
  :closed [home.id]
  :cast {gita.id road.id kim.id road.id}
  :props {case.id gita.id tray road.id near road.id far road.id mat road.id
          card near thread None}
  :local {tray (Entity "feature" "the small tray" #("tray")
                  "A small tray with room for Gita's case and a card.")
          near (Entity "feature" "the near stand" #("near stand")
                  "A low stand beside the blue mat.")
          far (Entity "feature" "the far stand" #("far stand")
                 "A low stand farther from the mat.")
          mat (Entity "feature" "the blue mat" #("mat")
                 "A small blue cloth mat on the pavement.")
          card (Entity "feature" "the grey card" #("card" "grey card")
                  "A grey card with a dark, straight edge.")
          thread (Entity "feature" "the loose thread" #("thread" "loose thread")
                    "A short, pale thread, bent at one end.")}
  :details {case.id "A small blue wooden needle case, with grey trim and a plain surface that does not shine."
            road.id "Mirror Turn bends past Gita's home. The paved street has a low curb and room to stand outside."}
  :aliases {gita.id #("gita") kim.id #("kim") case.id #("needle case" "case")}
  :fixtures [case.id tray near far mat card thread]
  :open-holders {tray "on" near "on" far "on" mat "on"}
  :answers {"where is gitas needle case" case-place
            "where is the card" card-place
            "where is the thread" thread-place
            "what did kim see" sight-state
            "what is gitas plan" plan-state
            "what can i see on the case" case-view}
  :village v))

(setv common
 #("call gita over"
   "where is gitas needle case"
   "what can i see on the case"
   "set the case out with gita"
   "where is gitas needle case"
   "what can i see on the case"
   "share the first view with kim"
   "what did kim see"
   "where is the card"
   "shift card to the far stand"
   "where is the card"
   "what did kim see"
   "compare the views with kim"
   "what did kim see"
   "where is the card"
   "where is the thread"
   "lift card by the edge"
   "where is the card"
   "where is the thread"
   "examine thread"
   "where is the thread"
   "gather the thread with gita"
   "where is the thread"
   "what is gitas plan"))

(setv walkthroughs
 {"mat-end"
  (+ common #("choose the mat with gita"
              "what is gitas plan"
              "where is gitas needle case"
              "settle the case on the mat with gita"
              "where is gitas needle case"
              "what is gitas plan"
              "where is the card"
              "set card beside the mat"
              "where is the card"
              "finish the mat view with gita"))
  "hand-end"
  (+ common #("choose the hand view with gita"
              "what is gitas plan"
              "where is gitas needle case"
              "lift the case with gita"
              "where is gitas needle case"
              "what is gitas plan"
              "where is the card"
              "clear card from the tray"
              "where is the card"
              "finish the hand view with gita"))})

(setv optional-walkthroughs
 {"mat-end"
  (+ common #("ask kim about the shape"
              "ask gita about her case"
              "ask kim about the edge"
              "ask gita about wiping"
              "ask kim about the thread"
              "ask gita about the shelf"
              "choose the mat with gita"
              "settle the case on the mat with gita"
              "set card beside the mat"
              "finish the mat view with gita"))
  "hand-end"
  (+ common #("ask kim about the shape"
              "ask gita about her case"
              "ask kim about the edge"
              "ask gita about wiping"
              "choose the hand view with gita"
              "lift the case with gita"
              "clear card from the tray"
              "ask kim about the thread"
              "ask gita about the shelf"
              "finish the hand view with gita"))})

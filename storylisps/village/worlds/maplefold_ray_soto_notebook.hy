"Two Cards and Ray's Notebook."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "ray-soto-notebook")
      ray (v.fact "ray-soto")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-21-maple-drive")
      road (v.fact "maple-drive"))

(assert (= (notebook.one "owner") ray.id))
(assert (and (notebook.allowed? "shift" ray.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (= (get ray.fields "pronouns") "he")
             (= (get tom.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("ray-soto-notebook" "ray-soto" "tom-soto"
                     "maplefold-21-maple-drive" "maple-drive")
      tray "soto-sight-tray"
      left "soto-sight-left-patch"
      right "soto-sight-right-patch"
      frame "soto-sight-frame"
      near-start "soto-sight-near-start"
      near-right "soto-sight-near-right"
      far-start "soto-sight-far-start"
      far-left "soto-sight-far-left"
      near-card "soto-sight-near-card"
      far-card "soto-sight-far-card")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn frame-place [w]
  (at-item w frame))

(defn near-place [w]
  (at-item w near-card))

(defn far-place [w]
  (at-item w far-card))

(defn frame-view [w]
  (setv moved (or (= (.get w.positions near-card) near-right)
                  (= (.get w.positions far-card) far-left)))
  (if (= (.get w.positions frame) left)
    (if moved
      "From the left patch, the blue dot shows to the left of the notch."
      "From the left patch, the blue dot shows through the notch.")
    (if moved
      "From the right patch, the blue dot shows through the notch."
      "From the right patch, the blue dot shows to the right of the notch.")))

(defn tom-claim [w]
  (cond
    (in "see-right" w.story)
      "Tom first said the dot was directly behind the notch. The right view changed his mind: the first view alone didn't show that."
    (in "guess" w.story)
      "Tom said the dot was directly behind the notch. He has only checked from the left."
    True
      "Tom hasn't yet said where he thinks the dot is."))

(defn ray-plan [w]
  (cond
    (in "near-end" w.story)
      "Ray has recorded the near card's move and the two views."
    (in "far-end" w.story)
      "Ray has recorded the far card's move and the two views."
    (in "choose-near" w.story)
      "Ray chose to shift the near card. Check its place to see whether the move has happened."
    (in "choose-far" w.story)
      "Ray chose to shift the far card. Check its place to see whether the move has happened."
    (in "compare" w.story)
      "Ray is choosing which card to shift; he wants to keep a record of both views."
    True
      "Ray wants to record what the two views show."))

(setv story-type
  (connected-story
    "Ray and the Notch That Moved"
    road.id
    "Ray is in the middle of a test on Maple Drive. Through a small viewing frame, a blue dot sits neatly in a notch. Tom leans in beside him. ‘There! Directly behind it,’ he says. Ray grips his notebook and frowns. The frame, the card with the notch, and the card with the dot stand at different distances along the pavement. Ray wants a record of what he can actually see."
    "Help Ray check the two views, change one card, and record the result."
    {"near-end" #("near-card-shifted"
                  "The near card remains at its right mark. Ray's notebook is open on the tray.")
     "far-end" #("far-card-shifted"
                 "The far card remains at its left mark. Ray's notebook is open on the tray.")}
    #(
      (Beat "left-view" "sight-left" ray.id
        "Ray holds the frame steady while you look through it from the left patch. The blue dot fits into the little notch in the nearer card. A breeze moves the grass at the curb, but the cards stay up. ‘Just there,’ Ray says in a low voice. He keeps his notebook against his side, ready to write, and asks you to remember what you saw."
        "The dot showed through the notch from the left patch."
        :pattern "check the left view with ?thing")

      (Beat "open-book" "open-notebook" ray.id
        "Ray wants both hands free for the test. He sets his tan notebook open on the small tray beside him, smoothing the paper with his palm. ‘I'll write after we check, not before,’ he says. The tray is clear of the cards, so the notebook won't hide the dot. Tom bends to see the page, then waits for Ray to pick up his pencil."
        "Ray placed his notebook open on the tray."
        :after #("left-view")
        :reveal #(#(notebook.id tray))
        :pattern "invite ?thing to set the notebook")

      (Beat "guess" "hear-guess" tom.id
        "Tom points along the view from the left patch. ‘The dot is directly behind the notch,’ he says. His bright voice makes it sound settled. Ray tilts his head. ‘Or it only looks that way from here.’ Tom starts to answer, then grins. ‘All right. Give me another place to look from before I make it a fact.’"
        "Tom guessed from the left view that the dot was directly behind the notch."
        :after #("left-view" "open-book")
        :pattern "hear the guess from ?thing")

      (Beat "move-frame" "shift-frame-right" frame
        "You slide the viewing frame from the left patch to the right patch. Its feet make a short scrape on the pavement. Neither card moves; Ray checks them with a quick glance. Tom follows the frame rather than reaching across the cards. ‘Same notch, same dot,’ Ray says. ‘Now let's see what happens when we look from here.’"
        "The visitor moved the frame to the right patch without moving either card."
        :after #("guess")
        :reveal #(#(frame right))
        :pattern "slide ?thing to the right patch")

      (Beat "see-right" "sight-right" ray.id
        "You and Ray take turns at the frame. From this patch the blue dot sits to the right of the notch, not in it. Tom checks too, then draws back. ‘I was too quick,’ he says. ‘I saw them together from one place and thought that told me where they were.’ Ray smiles, but leaves the notebook page blank for now."
        "The right view showed the dot to the right; Tom changed his mind."
        :after #("move-frame")
        :pattern "check the right view with ?thing")

      (Beat "compare" "compare-cards" ray.id
        "Ray points first to the near card and then to the far one. ‘We could slide the notch to the right, or bring the dot to the left. I want to see which one we moved when I read this later.’ Tom likes the near card because it is close. Ray likes having a choice. Both cards stay where they are while you decide."
        "Ray compared shifting the near card with shifting the far card."
        :after #("see-right")
        :pattern "compare the cards with ?thing")

      (Beat "choose-near" "choose-near-card" ray.id
        "‘Let's shift the notch,’ Ray says, after you point to the near card. Tom holds his hands away from the stand. Ray asks you to use the right mark beside the card, then look through the frame again. He touches the blank page with one finger. The choice is made, but the near card has not moved yet."
        "Ray chose the near card; it remained at its starting mark."
        :after #("compare") :group "card-choice"
        :pattern "choose the near card with ?thing")

      (Beat "slide-near" "slide-near-card" near-card
        "You slide the near card along its support to the right mark. The small notch travels with it; the far card and its blue dot stay where they were. Ray watches the card settle against the mark. ‘That was the notch, not the dot,’ he says, and draws a little arrow in the air. Tom invites you to check through the frame before Ray writes."
        "The visitor shifted the near card to its right mark."
        :after #("choose-near")
        :reveal #(#(near-card near-right))
        :pattern "slide ?thing toward the right mark")

      (Beat "near-test" "test-near-shift" ray.id
        "From the right patch, the blue dot is now visible through the notch. Ray gives the frame a careful look, then lets Tom have a turn. ‘It fits from here now,’ Tom says. Ray taps the near support. ‘Because we moved this card.’ He wants one more look from the left before he makes a note of the result."
        "The right view showed the dot through the notch after the near card moved."
        :after #("slide-near")
        :pattern "test the notch shift with ?thing")

      (Beat "near-return" "return-frame-near" frame
        "You slide the frame back to the left patch. Its feet cross the same strip of pavement, while the near card stays at its new mark. Looking through the frame, you find the blue dot to the left of the notch. Ray checks beside you. ‘It was in the notch from here before we moved it,’ he says. ‘Now it isn't.’"
        "The frame returned left; the dot showed left of the notch."
        :after #("near-test")
        :reveal #(#(frame left))
        :pattern "return ?thing after the notch shift")

      (Beat "near-end" "record-near-result" ray.id
        "Ray writes in his notebook: the near card went right; the dot showed through the notch from the right patch and to its left from the left patch. He reads the line back slowly. Tom smiles. ‘That's better than my first guess.’ Ray leaves the book open on the tray, with the shifted card still at its right mark."
        "Ray recorded the near card's move and the two views it produced."
        :after #("near-return")
        :pattern "record the notch result with ?thing")

      (Beat "choose-far" "choose-far-card" ray.id
        "‘Let's shift the dot,’ Ray says, after you point to the far card. Tom nods and keeps the near card steady without moving it. Ray asks you to use the left mark beside the far card, then try the frame again. He touches the blank page with one finger. The choice is made, but the far card has not moved yet."
        "Ray chose the far card; it remained at its starting mark."
        :after #("compare") :group "card-choice"
        :pattern "choose the far card with ?thing")

      (Beat "slide-far" "slide-far-card" far-card
        "You slide the far card along its support to the left mark. The blue dot travels with it; the card with the notch stays where it was. Ray watches the card settle against the mark. ‘That was the dot, not the notch,’ he says, and draws a little arrow in the air. Tom invites you to check through the frame before Ray writes."
        "The visitor shifted the far card to its left mark."
        :after #("choose-far")
        :reveal #(#(far-card far-left))
        :pattern "slide ?thing toward the left mark")

      (Beat "far-test" "test-far-shift" ray.id
        "From the right patch, the blue dot is now visible through the notch. Ray gives the frame a careful look, then lets Tom have a turn. ‘It fits from here now,’ Tom says. Ray taps the far support. ‘Because we moved that card.’ He wants one more look from the left before he makes a note of the result."
        "The right view showed the dot through the notch after the far card moved."
        :after #("slide-far")
        :pattern "test the dot shift with ?thing")

      (Beat "far-return" "return-frame-far" frame
        "You slide the frame back to the left patch. Its feet cross the same strip of pavement, while the far card stays at its new mark. Looking through the frame, you find the blue dot to the left of the notch. Ray checks beside you. ‘It was in the notch from here before we moved it,’ he says. ‘Now it isn't.’"
        "The frame returned left; the dot showed left of the notch."
        :after #("far-test")
        :reveal #(#(frame left))
        :pattern "return ?thing after the dot shift")

      (Beat "far-end" "record-far-result" ray.id
        "Ray writes in his notebook: the far card went left; the dot showed through the notch from the right patch and to its left from the left patch. He reads the line back slowly. Tom smiles. ‘That's better than my first guess.’ Ray leaves the book open on the tray, with the shifted card still at its left mark."
        "Ray recorded the far card's move and the two views it produced."
        :after #("far-return")
        :pattern "record the dot result with ?thing")

      (Beat "frame-detail" "ask-frame" ray.id
        "Ray puts a finger beside the opening in the frame. ‘Look through here, not over the top. Then we can use the same place for our eyes each time.’ He doesn't need you to hold the frame in the air; its little feet stand on the pavement. Tom tries a look and says the opening is smaller than he expected."
        "Ray explained how the frame marks a place to look from."
        :after #("left-view")
        :pattern "ask ?thing about the frame")

      (Beat "book-detail" "ask-book" ray.id
        "Ray turns a corner of the notebook page without closing the book. ‘I want to write which card we moved, as well as what we saw,’ he says. ‘If I only write that the dot fits, I might forget where I was looking from.’ The paper is light, and the tray gives him a flat place to write."
        "Ray explained what he wanted his notebook to record."
        :after #("open-book")
        :pattern "ask ?thing about the notebook")

      (Beat "distance-detail" "ask-distance" tom.id
        "Tom stretches one hand toward the near card and the other toward the far card, stopping short of both. ‘There's a space between these,’ he says. ‘My first look made them seem almost like one picture.’ He draws his hands back. ‘A picture can be useful, but it doesn't tell me every distance in front of my nose.’"
        "Tom pointed out the space between the cards."
        :after #("left-view")
        :pattern "ask ?thing about the distance")

      (Beat "mistake-detail" "ask-mistake" tom.id
        "Tom rubs his chin. ‘I said directly behind because the dot fitted the notch from the left. Then I looked from the right and it didn't fit.’ He gives Ray a quick smile. ‘You were right to ask for another look.’ He is talking about those earlier views, not promising that the cards still show the same thing after a shift."
        "Tom described his earlier guess and the view that changed his mind."
        :after #("see-right")
        :pattern "ask ?thing about the guess")

      (Beat "marks-detail" "ask-marks" ray.id
        "Ray shows you the small marks beside the card supports. ‘The near card can go to the right mark. The far card can go to the left one. We only need to move one for this test.’ He holds his hands apart to show which card is which. Tom says the marks will make the move easier to describe in the notebook."
        "Ray identified the two possible card marks."
        :after #("compare")
        :pattern "ask ?thing about the marks")

      (Beat "writing-detail" "ask-writing" tom.id
        "Tom says he likes Ray's plan to name the card as well as the view. ‘When I measure cloth, I write down what I measured, not just the number.’ He makes a small square in the air with his fingers. ‘A note can help you find your way back to a test, even if the things on the table have moved.’"
        "Tom explained why naming the changed card matters to him."
        :after #("compare")
        :pattern "ask ?thing about writing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ray.id road.id tom.id road.id}
    :props {notebook.id ray.id
            tray road.id
            left road.id
            right road.id
            frame left
            near-start road.id
            near-right road.id
            far-start road.id
            far-left road.id
            near-card near-start
            far-card far-start}
    :local {
      tray (Entity "feature" "the notebook tray" #("tray")
             "A small, flat tray beside the test.")
      left (Entity "feature" "the left patch" #("left patch")
             "A patch of pavement marked for the viewing frame.")
      right (Entity "feature" "the right patch" #("right patch")
              "A second patch of pavement marked for the viewing frame.")
      frame (Entity "feature" "the viewing frame" #("frame")
              "A small frame with an opening and feet that stand on the pavement.")
      near-start (Entity "feature" "the near starting mark" #("near starting mark")
                   "The first mark on the near card's support.")
      near-right (Entity "feature" "the near right mark" #("near right mark")
                   "A mark to the right on the near card's support.")
      far-start (Entity "feature" "the far starting mark" #("far starting mark")
                  "The first mark on the far card's support.")
      far-left (Entity "feature" "the far left mark" #("far left mark")
                 "A mark to the left on the far card's support.")
      near-card (Entity "feature" "the near card" #("near card" "notched card")
                  "A card with a small notch. It stands on a marked support.")
      far-card (Entity "feature" "the far card" #("far card" "dot card")
                 "A card with a blue dot. It stands on a marked support.")}
    :details {notebook.id "Ray's tan paper notebook has a plain cover and a gray trim."
              road.id "A paved walk runs along Maple Drive, beside a low curb and a strip of grass."
              home.id "Ray's home stands off Maple Drive."}
    :aliases {ray.id #("ray") tom.id #("tom") notebook.id #("notebook")}
    :fixtures [notebook.id tray left right frame near-start near-right
               far-start far-left near-card far-card]
    :open-holders {tray "on" left "on" right "on"
                   near-start "on" near-right "on"
                   far-start "on" far-left "on"}
    :answers {"where is rays notebook" notebook-place
              "where is the viewing frame" frame-place
              "where is the near card" near-place
              "where is the far card" far-place
              "what does the frame show" frame-view
              "what did tom say" tom-claim
              "what is rays plan" ray-plan}
    :village v))

(setv common
  #("check the left view with ray"
    "where is rays notebook"
    "invite ray to set the notebook"
    "where is rays notebook"
    "hear the guess from tom"
    "what did tom say"
    "where is the viewing frame"
    "what does the frame show"
    "slide viewing frame to the right patch"
    "where is the viewing frame"
    "what does the frame show"
    "check the right view with ray"
    "what did tom say"
    "compare the cards with ray"
    "what is rays plan"))

(setv walkthroughs
  {"near-end"
    (+ common
      #("where is the near card"
        "choose the near card with ray"
        "what is rays plan"
        "where is the near card"
        "what does the frame show"
        "slide near card toward the right mark"
        "where is the near card"
        "what does the frame show"
        "test the notch shift with ray"
        "where is the viewing frame"
        "what does the frame show"
        "return viewing frame after the notch shift"
        "where is the viewing frame"
        "what does the frame show"
        "record the notch result with ray"))
   "far-end"
    (+ common
      #("where is the far card"
        "choose the far card with ray"
        "what is rays plan"
        "where is the far card"
        "what does the frame show"
        "slide far card toward the left mark"
        "where is the far card"
        "what does the frame show"
        "test the dot shift with ray"
        "where is the viewing frame"
        "what does the frame show"
        "return viewing frame after the dot shift"
        "where is the viewing frame"
        "what does the frame show"
        "record the dot result with ray"))})

(setv optional-common
  #("check the left view with ray"
    "ask ray about the frame"
    "ask tom about the distance"
    "where is rays notebook"
    "invite ray to set the notebook"
    "where is rays notebook"
    "ask ray about the notebook"
    "hear the guess from tom"
    "where is the viewing frame"
    "what does the frame show"
    "slide viewing frame to the right patch"
    "where is the viewing frame"
    "what does the frame show"
    "check the right view with ray"
    "ask tom about the guess"
    "compare the cards with ray"
    "ask ray about the marks"
    "ask tom about writing"))

(setv optional-walkthroughs
  {"near-end"
    (+ optional-common
      #("where is the near card"
        "choose the near card with ray"
        "where is the near card"
        "what does the frame show"
        "slide near card toward the right mark"
        "where is the near card"
        "what does the frame show"
        "test the notch shift with ray"
        "where is the viewing frame"
        "return viewing frame after the notch shift"
        "where is the viewing frame"
        "what does the frame show"
        "record the notch result with ray"))
   "far-end"
    (+ optional-common
      #("where is the far card"
        "choose the far card with ray"
        "where is the far card"
        "what does the frame show"
        "slide far card toward the left mark"
        "where is the far card"
        "what does the frame show"
        "test the dot shift with ray"
        "where is the viewing frame"
        "return viewing frame after the dot shift"
        "where is the viewing frame"
        "what does the frame show"
        "record the dot result with ray"))})

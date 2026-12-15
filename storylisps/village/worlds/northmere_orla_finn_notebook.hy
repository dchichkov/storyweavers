"Two black marks and a narrow screen on Dock Leaf."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "orla-finn-notebook")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      home (v.fact "northmere-25-dock-leaf")
      street (v.fact "dock-leaf")
      card "finn-sight-card"
      screen "finn-sight-screen"
      stop "finn-sight-stop"
      near "finn-sight-near-stand"
      far "finn-sight-far-stand"
      marker "finn-sight-marker")

(assert (and (= (notebook.one "owner") orla.id)
             (= (notebook.attribute "base") "paper")))
(assert (and (notebook.allowed? "lend" orla.id)
             (= (notebook.attribute "loan") "ask")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (in orla.id (asha.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("orla-finn-notebook" "orla-finn" "asha-finn"
                     "northmere-25-dock-leaf" "dock-leaf"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn screen-place [w]
  (at-item w screen))

(defn stop-place [w]
  (at-item w stop))

(defn marker-place [w]
  (at-item w marker))

(defn asha-view [w]
  (cond
    (in "check-gap" w.story)
    "After the screen moved, Asha saw the gap from the front as well as from the side."
    (in "side-view" w.story)
    "Asha first thought the marks joined. From the side, she saw a gap behind the screen."
    (in "spot-line" w.story)
    "Asha thinks the marks join, but she has not checked from the side."
    True
    "Asha has not yet told you what she thinks she sees."))

(defn record-state [w]
  (if (in "write-record" w.story)
    "Orla wrote that the screen hid a gap between the marks."
    "Orla has not yet written about the marks in her notebook."))

(defn lending-plan [w]
  (cond
    (in "lend-asha" w.story)
    (+ "Orla lent the notebook to Asha. " (notebook-place w))
    (in "lend-visitor" w.story)
    (+ "Orla lent the notebook to you. " (notebook-place w))
    (in "choose-asha" w.story)
    "Orla plans to lend the notebook to Asha, but has not handed it over yet."
    (in "choose-visitor" w.story)
    "Orla plans to lend the notebook to you, but has not handed it over yet."
    True
    "Orla has not yet chosen who will hold the notebook."))

(setv story-type
  (connected-story
    "The Gap Behind the Screen"
    street.id
    "Asha points at a white card on a small stand beside the paving. ‘The marks have joined!’ she says. A narrow black screen stands in front of the card, and a wooden stop holds its foot in place. Orla comes over from the front path. The two can see the same card, but not quite from the same place."
    "Help Asha and Orla check the marks, then see who receives Orla's notebook."
    {"lend-asha" #("notebook-with-asha" "Asha holds the notebook beside the card.")
     "lend-visitor" #("notebook-with-visitor" "You hold Orla's notebook beside the card.")}
    #(
      (Beat "spot-line" "spot-line" asha.id
        "Asha bends toward the card, her black bob falling forward. ‘I made two marks with a space between them. Now there's one long mark. Did the ink run?’ She looks at Orla, then back at the black line. The screen stands so close to the card that its edge is easy to mistake for part of the drawing."
        "Asha noticed what looks like one long mark."
        :pattern "study the line with ?thing")

      (Beat "try-screen" "try-screen" asha.id
        "You try to slide the screen aside. Its foot catches against the little wooden stop, and the screen stays where it is. Asha puts a hand out, then stops short of the card. ‘I thought it would just slide,’ she says. Orla crouches to see what has caught. Nobody pulls at the card behind it."
        "The screen would not slide past the stop."
        :after #("spot-line")
        :pattern "try the screen with ?thing")

      (Beat "side-view" "side-view" orla.id
        "Orla steps to the side and peers past the screen. ‘I can see white between the marks from here,’ she says softly. Asha joins her, squints, and gives a short laugh. ‘I was going to make the gap bigger. But it's already there.’ From the front, the black screen still fills the gap in their view."
        "A side view showed Asha the gap behind the screen."
        :after #("try-screen")
        :pattern "compare the side view with ?thing")

      (Beat "free-stop" "free-stop" asha.id
        "Asha holds the near stand steady while you lift the wooden stop away from the foot of the screen. You set the stop on the far stand, where it cannot catch the foot. ‘There,’ she says, releasing the stand. The screen has not moved yet. Orla comes back to the front, ready to watch what changes."
        "The stop moved to the far stand."
        :after #("side-view")
        :reveal #(#(stop far))
        :pattern "lift the stop with ?thing")

      (Beat "slide-screen" "slide-screen" asha.id
        "You slide the screen off the near stand and onto the far one. Its black edge no longer sits in front of the card. Asha leans forward from the same place where she first saw a long line. The white space is visible now. Orla smiles. ‘That was a very small bit of black to make so much difference.’"
        "The screen moved to the far stand."
        :after #("free-stop")
        :reveal #(#(screen far))
        :pattern "slide the screen with ?thing")

      (Beat "check-gap" "check-gap" asha.id
        "Asha puts one finger beside the card, not on the ink. ‘One mark, a space, and another mark,’ she says. She takes a step to the side and back again. Both places show the space now. ‘I was wrong about the ink running. I want to remember what was in the way before I change a drawing next time.’"
        "Asha checked the gap from both places after the move."
        :after #("slide-screen")
        :pattern "check the gap with ?thing")

      (Beat "fetch-book" "fetch-book" orla.id
        "‘I have just the thing for a note,’ Orla says. She goes along the front path and comes back with her brown notebook from the desk at home. Its cover is plain, with a soft shine in the light. She keeps it in her hand and asks Asha what she would like the note to say."
        "Orla brought her notebook outside."
        :after #("check-gap")
        :reveal #(#(notebook.id orla.id))
        :pattern "invite ?thing to fetch her notebook")

      (Beat "write-record" "write-record" orla.id
        "Orla opens the notebook and writes while Asha watches. ‘Two marks with a gap. A black screen hid the gap from the front,’ she reads aloud. Asha asks her to add that the gap could be seen from the side before the screen moved. Orla adds that too, then holds the page open for you both."
        "Orla recorded the two views in her notebook."
        :after #("fetch-book")
        :pattern "help ?thing write the view")

      (Beat "discuss-loan" "discuss-loan" orla.id
        "Asha wants to hold the page near the card and follow the note with her finger. Orla offers another possibility: you could hold the notebook open while Asha points at the marks. ‘Either way, I'll lend it here,’ Orla says. She keeps the notebook in her hand while you consider which view will be best to share."
        "Orla offered two ways to share the open notebook."
        :after #("write-record")
        :pattern "weigh the loan with ?thing")

      (Beat "choose-asha" "choose-asha" orla.id
        "You suggest that Asha hold the notebook. Asha gives an eager nod. ‘Then I can follow the words myself.’ Orla agrees, though she has not handed it over yet. Asha looks at the little marker on the near stand and says she could move it to the far stand first, leaving the card clear for her finger."
        "Orla chose to lend the notebook to Asha."
        :after #("discuss-loan")
        :group "notebook-recipient"
        :pattern "choose asha to hold the book with ?thing")

      (Beat "marker-far" "marker-far" asha.id
        "Asha picks up the little marker and sets it on the far stand beside the screen. The white card is clear of it now. She holds her left hand open below the page and points with her right. ‘I can hold the book here and still reach the gap,’ she says. Orla keeps the notebook for one moment more."
        "Asha moved the marker to the far stand."
        :after #("choose-asha")
        :reveal #(#(marker far))
        :pattern "clear the card with ?thing")

      (Beat "asha-practice" "asha-practice" asha.id
        "Asha tries the movement without the book first. She holds her left hand as though a page were resting on it, then points at the space on the card with her right. ‘That will do,’ she says. Orla tilts the open notebook toward her, but does not let go. Asha has room to take it without touching the card."
        "Asha found a way to hold the page and point."
        :after #("marker-far")
        :pattern "practice the pointing with ?thing")

      (Beat "lend-asha" "lend-asha" orla.id
        "Orla places the open notebook in Asha's waiting hands. Asha supports it with her left hand and follows the words with her right finger. Then she points to the little white space on the card. ‘That gap was there all along,’ she says and grins. Orla watches the page while Asha holds it, and the marker stays beside the screen."
        "Orla handed her notebook to Asha."
        :after #("asha-practice")
        :reveal #(#(notebook.id asha.id))
        :pattern "pass the notebook to asha with ?thing")

      (Beat "choose-visitor" "choose-visitor" orla.id
        "You offer to hold the notebook while Asha points. ‘Good,’ she says. ‘I can use both hands if I need to show you exactly where I looked.’ Orla agrees to lend you the book for the comparison, but keeps it for now. Asha picks out a place on the card where the small marker could point to the gap."
        "Orla chose to lend the notebook to the visitor."
        :after #("discuss-loan")
        :group "notebook-recipient"
        :pattern "choose me to hold the book with ?thing")

      (Beat "marker-card" "marker-card" asha.id
        "Asha moves the little marker from the near stand onto the white card. Its tip points just below the gap, leaving both black marks visible. ‘There. You can read the page and find the space at the same time.’ Orla holds the notebook open toward you; she has not yet passed it into your hands."
        "Asha placed the marker on the card."
        :after #("choose-visitor")
        :reveal #(#(marker card))
        :pattern "point the marker with ?thing")

      (Beat "visitor-practice" "visitor-practice" asha.id
        "Asha stands beside you and shows where she will point, first at the side view and then at the front of the card. You make room to hold the notebook without covering her view. ‘Read the part about the screen slowly,’ she says. Orla turns the page toward you, her finger keeping the notebook open at the note."
        "Asha found room to point while the visitor holds the page."
        :after #("marker-card")
        :pattern "make room for the page with ?thing")

      (Beat "lend-visitor" "lend-visitor" orla.id
        "Orla puts the notebook into your hands, open at the note. Asha points from its words to the marker on the card. ‘That's the space I couldn't see,’ she says. You hold the page steady while she traces the two black marks in the air. Orla lets go of the book and comes around to see the card beside you."
        "Orla handed her notebook to the visitor."
        :after #("visitor-practice")
        :reveal #(#(notebook.id "pack"))
        :pattern "receive the notebook from ?thing")

      (Beat "book-detail" "book-detail" orla.id
        "Orla says the notebook is hers. Its brown cover is plain, and she uses the paper inside to keep a record. ‘I don't mind being asked about it,’ she says. ‘I like knowing who has it when I lend it.’ Asha taps her own pocket and says a book would be much too big to fit there."
        "Orla described her notebook and how she lends it."
        :pattern "ask ?thing about her notebook")

      (Beat "earlier-view" "earlier-view" asha.id
        "‘At first I stood right in front,’ Asha says. ‘The edge of the screen looked like the bit of ink I thought was missing.’ She remembers going around to Orla's side and seeing white between the marks. ‘I nearly made a bigger gap because I thought mine had gone. I'm glad we looked from there first.’"
        "Asha described her earlier mistake and side view."
        :after #("side-view")
        :pattern "ask ?thing about the first view")

      (Beat "ink-detail" "ink-detail" asha.id
        "Asha holds her finger a little way from the card. ‘I meant to leave a small space, not a big one,’ she says. ‘From the side we saw that I had. After the screen moved, we could see it from the front too.’ She likes the drawing better with its little gap than she would with a wide one."
        "Asha explained the gap she intended."
        :after #("check-gap")
        :pattern "ask ?thing about the small space")

      (Beat "words-detail" "words-detail" orla.id
        "‘I wrote what we saw from each place,’ Orla says. ‘The first look seemed to show one line. The side showed a gap, and moving the screen made that gap visible from the front.’ She smiles at Asha. ‘A note can hold the first mistake as well as the thing we found out afterward.’"
        "Orla described the note she wrote."
        :after #("write-record")
        :pattern "ask ?thing about the written words")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {orla.id street.id asha.id street.id}
    :props {notebook.id home.id
            near street.id far street.id
            card near screen near stop near marker near}
    :local {
      near (Entity "feature" "the near stand" #("near stand")
             "A small stand beside the paving, with a flat top.")
      far (Entity "feature" "the far stand" #("far stand")
            "A second small stand beside the first, with a flat top.")
      card (Entity "feature" "the white card" #("card" "white card")
             "A white card with two short black marks. Its middle is small enough to hide behind a narrow strip.")
      screen (Entity "feature" "the black screen" #("screen" "black screen")
               "A narrow strip of black card with a folded foot.")
      stop (Entity "feature" "the wooden stop" #("stop" "wooden stop")
             "A small wooden stop, just wide enough to catch the foot of the screen.")
      marker (Entity "feature" "the small marker" #("marker" "small marker")
               "A little pointed marker for showing a place on the card.")
    }
    :fixtures [near far card screen stop marker]
    :open-holders {near "on" far "on" card "on"}
    :aliases {orla.id #("orla") asha.id #("asha") notebook.id #("notebook")}
    :answers {
      "where is orlas notebook" notebook-place
      "where is the screen" screen-place
      "where is the stop" stop-place
      "where is the marker" marker-place
      "what did asha see" asha-view
      "what did orla write" record-state
      "who will hold the notebook" lending-plan
    }
    :village v))

(setv common
  #("study the line with asha"
    "what did asha see"
    "try the screen with asha"
    "compare the side view with orla"
    "what did asha see"
    "where is the stop"
    "lift the stop with asha"
    "where is the stop"
    "where is the screen"
    "slide the screen with asha"
    "where is the screen"
    "check the gap with asha"
    "what did asha see"
    "where is orlas notebook"
    "invite orla to fetch her notebook"
    "where is orlas notebook"
    "what did orla write"
    "help orla write the view"
    "what did orla write"
    "weigh the loan with orla"))

(setv walkthroughs
  {"lend-asha"
   (+ common
      #("who will hold the notebook"
        "choose asha to hold the book with orla"
        "who will hold the notebook"
        "where is the marker"
        "clear the card with asha"
        "where is the marker"
        "practice the pointing with asha"
        "where is orlas notebook"
        "pass the notebook to asha with orla"
        "where is orlas notebook"))
   "lend-visitor"
   (+ common
      #("who will hold the notebook"
        "choose me to hold the book with orla"
        "who will hold the notebook"
        "where is the marker"
        "point the marker with asha"
        "where is the marker"
        "make room for the page with asha"
        "where is orlas notebook"
        "receive the notebook from orla"
        "where is orlas notebook"))})

(setv optional-common
  #("study the line with asha"
    "ask orla about her notebook"
    "try the screen with asha"
    "compare the side view with orla"
    "ask asha about the first view"
    "where is the stop"
    "lift the stop with asha"
    "where is the stop"
    "where is the screen"
    "slide the screen with asha"
    "where is the screen"
    "check the gap with asha"
    "ask asha about the small space"
    "where is orlas notebook"
    "invite orla to fetch her notebook"
    "where is orlas notebook"
    "what did orla write"
    "help orla write the view"
    "what did orla write"
    "weigh the loan with orla"))

(setv optional-walkthroughs
  {"lend-asha"
   (+ optional-common
      #("choose asha to hold the book with orla"
        "where is the marker"
        "clear the card with asha"
        "where is the marker"
        "practice the pointing with asha"
        "ask orla about the written words"
        "where is orlas notebook"
        "pass the notebook to asha with orla"
        "where is orlas notebook"))
   "lend-visitor"
   (+ optional-common
      #("choose me to hold the book with orla"
        "where is the marker"
        "point the marker with asha"
        "where is the marker"
        "make room for the page with asha"
        "ask orla about the written words"
        "where is orlas notebook"
        "receive the notebook from orla"
        "where is orlas notebook"))})

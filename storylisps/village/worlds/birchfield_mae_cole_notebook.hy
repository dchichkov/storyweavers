"Mae and Iona make room under a canvas shelter."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "mae-cole-notebook")
      mae (v.fact "mae-cole")
      iona (v.fact "iona-bell")
      home (v.fact "birchfield-23-kite-rise")
      street (v.fact "kite-rise")
      press (v.fact "orchard-press")
      shelter "mae-rain-shelter"
      middle "mae-rain-middle"
      edge "mae-rain-edge"
      outside "mae-rain-outside"
      side "mae-rain-side"
      ledge "mae-rain-ledge"
      crate "mae-rain-crate"
      cloth "mae-rain-cloth")

(assert (= (notebook.one "owner") mae.id))
(assert (and (= (notebook.attribute "base") "paper")
             (notebook.allowed? "shift" mae.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (get mae.fields "pronouns") "she")
             (= (get iona.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (get press.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in "birch-walk" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("mae-cole-notebook" "mae-cole" "iona-bell"
                     "birchfield-23-kite-rise" "kite-rise" "orchard-press"
                     "birch-walk"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn crate-place [w]
  (at-item w crate))

(defn rain-story [w]
  (cond
    (in "rescue-book" w.story)
    "Iona's first push brought the crate to the wet edge. Mae lifted her notebook away before another drop reached it."
    (in "steady-crate" w.story)
    "Iona's first push brought the crate to the wet edge. Mae's notebook is still on the crate."
    True
    "Iona is trying to move the crate. The notebook is on top of it."))

(defn shelter-plan [w]
  (cond
    (in "side-end" w.story)
    "The crate and notebook are at the sheltered side, with room for Mae and Iona beside them."
    (in "outside-end" w.story)
    "The crate is outside the shelter; the notebook is on the dry ledge, with room for Mae and Iona underneath."
    (in "side-book" w.story)
    "The notebook is on the crate at the sheltered side. Mae and Iona have not yet settled beside it."
    (in "ledge-book" w.story)
    "The notebook is on the dry ledge. Mae and Iona have not yet settled under the shelter."
    (in "side-crate" w.story)
    "The crate is at the sheltered side. Mae still has the notebook."
    (in "outside-crate" w.story)
    "The crate is outside. Mae still has the notebook."
    (in "choose-side" w.story)
    "Iona and Mae chose the sheltered side for the crate; they have not moved it there yet."
    (in "choose-outside" w.story)
    "Iona and Mae chose the outside place for the crate; they have not moved it there yet."
    (in "compare-space" w.story)
    "The outside place and the sheltered side are both possible. Neither has been chosen."
    True
    "Mae and Iona have not yet chosen where to move the crate."))

(defn room-state [w]
  (cond
    (in "side-end" w.story)
    "Mae and Iona are together under the canvas, beside the crate."
    (in "outside-end" w.story)
    "Mae and Iona are together under the canvas; the crate is outside."
    (in "side-settle" w.story)
    "Mae and Iona have stepped under the canvas beside the crate."
    (in "outside-settle" w.story)
    "Mae and Iona have stepped into the space left by the crate."
    True
    "Mae and Iona are still working on making room under the canvas."))

(defn book-care [w]
  (cond
    (in "side-book" w.story)
    "Mae placed her notebook on the crate at the sheltered side."
    (in "ledge-book" w.story)
    "Mae placed her notebook on the dry ledge."
    (in "rescue-book" w.story)
    "Mae lifted her notebook from the crate and is holding it."
    (in "steady-crate" w.story)
    "The notebook is on the crate at the wet edge; Mae has not lifted it yet."
    True
    "The notebook is on the crate. Mae brought it out with her."))

(setv story-type
  (connected-story
    "The Crate at the Rain Edge"
    street.id
    "A drop hits Mae's brown notebook. Iona is already pushing the crate it rests on, trying to make room under a small canvas shelter on Kite Rise. The crate sticks, then starts to slide toward the rain. Mae reaches out, but she is on the other side of it. There is room for one person under the canvas, not yet two."
    "Help Mae and Iona make room under the shelter and find a place for Mae's notebook."
    {"outside-end" #("crate-outside" "Rain taps the canvas above Iona and Mae. The crate stands outside, and the notebook rests on the dry ledge.")
     "side-end" #("crate-at-side" "Rain taps the canvas above Iona and Mae. The crate stands at the sheltered side, with the notebook on it.")}
    #((Beat "steady-crate" "steady-crate" iona.id
       "You catch the crate as Iona pushes. It slides farther than she meant, coming to rest at the wet edge of the canvas. A drop lands on the brown cover of the notebook. ‘Oh,’ Iona says. ‘I thought that corner was dry.’ She stops pushing. Mae puts out her hand for the book, and you keep the crate from tipping."
       "Iona's push moved the crate to the wet edge."
       :reveal #(#(crate edge)) :pattern "steady the crate with ?thing")
      (Beat "rescue-book" "rescue-book" mae.id
       "Mae lifts her notebook from the crate and holds it against her coat. With a corner of her sleeve she wipes the drop from its cover. ‘I brought it out to make a record,’ she says. ‘I didn't mean to give it a wash.’ Iona lets out a short laugh, then looks up at the rain again."
       "Mae lifted and wiped her notebook."
       :after #("steady-crate") :reveal #(#(notebook.id mae.id))
       :pattern "lift the notebook with ?thing")
      (Beat "notice-space" "notice-space" iona.id
       "You and Iona stand at the front of the canvas and look at the space beneath it. The crate had been in the middle, where a second person would need to stand. The rain reaches its present place at the edge. ‘I was looking at the crate, not the roof,’ Iona says. ‘Let's look at both this time.’"
       "Iona noticed how the canvas edge changes the usable space."
       :after #("rescue-book") :pattern "study the canvas with ?thing")
      (Beat "measure-space" "measure-space" mae.id
       "Mae holds her notebook in one hand and puts the other against the narrow ledge under the canvas. You show her the space at the sheltered side, then the open place outside. ‘The book fits here,’ she says of the ledge. ‘The crate might fit at the side, too, if we stand close together.’ Iona tests the space with a boot."
       "Mae and Iona found two possible places for the crate."
       :after #("notice-space") :pattern "measure the shelter with ?thing")
      (Beat "compare-space" "compare-space" iona.id
       "Iona points outside. ‘We could move the crate out and give us more room. The ledge can hold Mae's book.’ Mae points to the sheltered side. ‘Or keep the crate dry and use its top for the book. We'd have less room for our feet.’ They look to you. The crate stays where it is while everyone decides."
       "The two places offer different uses of the shelter."
       :after #("measure-space") :pattern "compare the places with ?thing")

      (Beat "choose-outside" "choose-outside" mae.id
       "‘Let's have the room,’ Mae says after you point to the outside place. ‘The crate can get wet; my notebook can go on the ledge.’ Iona agrees and checks that the place is clear. Mae keeps the notebook in her hand. The crate is still at the wet edge, and neither woman has stepped into the space it will leave."
       "Mae chose the outside place for the crate."
       :after #("compare-space") :group "crate-place"
       :pattern "choose the outside place with ?thing")
      (Beat "outside-crate" "outside-crate" iona.id
       "You take one end of the crate and Iona takes the other. Together you lift it clear of the canvas and set it on the open patch. Rain ticks on the wood. Iona shakes her hands and looks back at the wide space beneath the canvas. Mae still holds the notebook; the ledge has nothing on it yet."
       "The crate moved to the open patch outside."
       :after #("choose-outside") :reveal #(#(crate outside))
       :pattern "carry the crate outside with ?thing")
      (Beat "ledge-book" "ledge-book" mae.id
       "You point out the dry part of the ledge. Mae feels it with her free hand, then sets her notebook there, away from the canvas edge. Its brown cover lies flat against the wood. ‘I can reach it without going back into the rain,’ she says. Iona steps aside to let her see the whole ledge."
       "Mae placed her notebook on the dry ledge."
       :after #("outside-crate") :reveal #(#(notebook.id ledge))
       :pattern "set the notebook on the ledge with ?thing")
      (Beat "outside-settle" "outside-settle" iona.id
       "You hold the canvas edge up for a moment while Iona steps under it. Mae follows, leaving space beside the ledge so she can reach her notebook. Both can stand without touching the crate. ‘That's better,’ Iona says, and puts her hand out into the rain. The sound on the canvas is louder than her soft voice."
       "Mae and Iona stepped into the cleared shelter."
       :after #("ledge-book") :pattern "make room under the canvas with ?thing")
      (Beat "outside-end" "outside-end" mae.id
       "Mae opens her hand toward the rain and catches a drop. ‘The crate won't mind that as much as my notebook would,’ she says. Iona smiles at the wet patch outside. Mae can reach the book on the ledge, and Iona and Mae stay under the canvas. You let the edge settle and stand where you can still see them."
       "The crate remains outside and the notebook remains on the ledge."
       :after #("outside-settle") :pattern "finish by the ledge with ?thing")

      (Beat "choose-side" "choose-side" iona.id
       "You point to the sheltered side. Iona puts a boot there, then moves it back. ‘It'll be close, but I'd like the crate out of the rain,’ she says. Mae nods, keeping her notebook against her coat. They have chosen a place, not moved the crate: it is still at the wet edge for the moment."
       "Iona chose the sheltered side for the crate."
       :after #("compare-space") :group "crate-place"
       :pattern "choose the sheltered side with ?thing")
      (Beat "side-crate" "side-crate" iona.id
       "You lift one end of the crate while Iona takes the other. She guides it back from the wet edge and into the narrow space at the side of the canvas. It fits, though there is less room beside it than there would be without it. Mae holds her notebook clear while you set the crate down."
       "The crate moved to the sheltered side."
       :after #("choose-side") :reveal #(#(crate side))
       :pattern "carry the crate to the side with ?thing")
      (Beat "side-book" "side-book" mae.id
       "Mae touches the top of the crate. The part under her hand is dry, though one corner caught some rain during Iona's first push. You hold the crate steady while Mae lays her notebook on the dry part, away from that corner. ‘There,’ she says. ‘I can find it, and it isn't in either of our hands.’"
       "Mae placed her notebook on the sheltered crate."
       :after #("side-crate") :reveal #(#(notebook.id crate))
       :pattern "set the notebook on the crate with ?thing")
      (Beat "side-settle" "side-settle" iona.id
       "Iona turns sideways and steps in beside the crate. You lift the canvas edge for Mae, who joins her. Their boots are close, but neither has to stand in the rain. ‘I said it would fit,’ Iona says, then adds, ‘I didn't say it would be wide.’ Mae laughs and moves one foot to give her a little more room."
       "Mae and Iona stepped into the shelter beside the crate."
       :after #("side-book") :pattern "stand beside the crate with ?thing")
      (Beat "side-end" "side-end" mae.id
       "Mae reaches over the crate and touches the edge of her notebook. It is close enough to reach without stepping out. Iona looks down at their boots, then up at the canvas. ‘We'll have to turn one at a time,’ she says. Mae turns a little to show her how. The crate and book stay under cover."
       "The crate and notebook remain together at the sheltered side."
       :after #("side-settle") :pattern "finish beside the crate with ?thing")

      (Beat "ask-book" "ask-book" mae.id
       "Mae describes the notebook she brought out: a brown paper book with a gray trim and a plain cover. ‘I use it to make a record,’ she says. ‘It usually stays on my desk at home.’ She smiles at the thought of the rain. ‘I don't need anyone to carry it for me. I just want a dry place for it.’"
       "Mae described her notebook and its usual place."
       :pattern "ask ?thing about her notebook")
      (Beat "ask-canvas" "ask-canvas" iona.id
       "Iona runs a finger along the edge of the canvas and listens to the rain. ‘It sounds bigger than it is,’ she says. ‘When I first saw it, I thought there would be plenty of room.’ She looks at the narrow strip of dry ground beneath it. ‘It's the bit under the edge that matters, not the sound.’"
       "Iona described the small shelter."
       :pattern "ask ?thing about the canvas")
      (Beat "ask-push" "ask-push" iona.id
       "‘I gave the crate a push before I looked up,’ Iona says. ‘I wanted to make room quickly, and I thought the edge was dry.’ She shows you the distance with her hands. ‘It only had to move that much for the book to meet the rain.’ Her voice is soft, but she does not try to hide the mistake."
       "Iona explained her first push."
       :after #("steady-crate") :pattern "ask ?thing about the first push")
      (Beat "ask-sleeve" "ask-sleeve" mae.id
       "Mae rubs a thumb over the corner of her sleeve. ‘That was the nearest dry bit I had when the drop landed,’ she says. She is glad she could wipe the cover without opening the book. ‘Next time I'll look above a place as well as at it.’ Rain continues to tap the canvas while she speaks."
       "Mae described wiping the notebook cover."
       :after #("rescue-book") :pattern "ask ?thing about her sleeve")
      (Beat "ask-neighbour" "ask-neighbour" iona.id
       "‘Mae and I are neighbors,’ Iona says. ‘I saw her with the notebook and thought we could wait out the rain together.’ She smiles. ‘I was in so much of a hurry to make space that I nearly made more work for her instead.’ Mae hears this and says, ‘You stopped when we called. That helped.’"
       "Iona described why she stopped with Mae."
       :after #("steady-crate") :pattern "ask ?thing about meeting mae")
      (Beat "ask-record" "ask-record" mae.id
       "‘A record doesn't have to be made this very minute,’ Mae says. ‘I can wait until my hands are dry.’ She makes a small writing motion in the air and grins. ‘I was trying to remember something when the rain started, so I brought the book out. Now I have something else to remember as well.’"
       "Mae can wait before making her record."
       :pattern "ask ?thing about the record"))
    :rooms [street.id "birch-walk" home.id]
    :closed [home.id]
    :cast {mae.id street.id iona.id street.id}
    :props {notebook.id crate
            shelter street.id middle street.id edge street.id
            outside street.id side street.id ledge street.id
            crate middle cloth street.id}
    :local {shelter (Entity "feature" "the canvas shelter" #("canvas" "shelter")
                      "A small canvas shelter beside the public way.")
            middle (Entity "feature" "the middle space" #("middle space")
                     "The space in the middle under the canvas.")
            edge (Entity "feature" "the wet edge" #("wet edge")
                   "The edge where rain reaches under the canvas.")
            outside (Entity "feature" "the open patch" #("open patch" "outside place")
                      "An open patch outside the canvas.")
            side (Entity "feature" "the sheltered side" #("sheltered side" "side space")
                   "A narrow space at the side under the canvas.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                    "A narrow ledge under the canvas, with space for a book.")
            crate (Entity "feature" "the wooden crate" #("crate")
                    "A wooden crate with a flat top.")
            cloth (Entity "feature" "the canvas edge" #("canvas edge")
                    "The edge of the canvas can be lifted to make room.")}
    :fixtures [notebook.id shelter middle edge outside side ledge crate cloth]
    :open-holders {middle "on" edge "on" outside "on" side "on"
                   ledge "on" crate "on"}
    :aliases {mae.id #("mae") iona.id #("iona") notebook.id #("notebook")}
    :answers {"where is maes notebook" notebook-place
              "where is the crate" crate-place
              "what happened at the edge" rain-story
              "what is the shelter plan" shelter-plan
              "where are mae and iona" room-state
              "what has mae done with the notebook" book-care}
    :village v))

(setv common #("steady the crate with iona"
               "lift the notebook with mae"
               "study the canvas with iona"
               "measure the shelter with mae"
               "compare the places with iona"))

(setv outside-route #("choose the outside place with mae"
                      "carry the crate outside with iona"
                      "set the notebook on the ledge with mae"
                      "make room under the canvas with iona"
                      "finish by the ledge with mae"))

(setv side-route #("choose the sheltered side with iona"
                   "carry the crate to the side with iona"
                   "set the notebook on the crate with mae"
                   "stand beside the crate with iona"
                   "finish beside the crate with mae"))

(setv walkthroughs
  {"outside-end" (+ common outside-route)
   "side-end" (+ common side-route)})

(setv optional-walkthroughs
  {"outside-end"
   (+ common
      #("where is maes notebook"
        "where is the crate"
        "what happened at the edge"
        "what is the shelter plan"
        "where are mae and iona"
        "what has mae done with the notebook"
        "ask mae about her notebook"
        "ask iona about the canvas"
        "ask iona about the first push"
        "ask mae about her sleeve"
        "ask iona about meeting mae"
        "ask mae about the record"
        "go to birch walk"
        "go to kite rise")
      outside-route)
   "side-end"
   (+ common
      #("ask iona about the first push"
        "ask mae about her sleeve"
        "where is the crate"
        "what is the shelter plan")
      side-route)})

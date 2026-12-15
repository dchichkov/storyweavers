"An uncertain paper at the Picnic Strip."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "kite-field-pavilion-picnic-strip-location-marker")
      pavilion (v.fact "kite-field-pavilion")
      strip (v.fact "kite-field-pavilion-picnic-strip")
      road (v.fact "kite-rise")
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      mae (v.fact "mae-cole")
      paper "picnic-paper-folded-paper"
      shelf "picnic-paper-high-shelf"
      counter "picnic-paper-counter")

(assert (and (= (marker.one "owner") pavilion.id)
             (= (marker.one "kept-at") strip.id)
             (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")))
(assert (and (marker.allowed? "shift" danny.id)
             (marker.allowed? "lend" danny.id)
             (not (marker.allowed? "take" danny.id))))
(assert (and (= (get strip.fields "access") "public")
             (= (get strip.fields "setting") "outside")
             (= (get (get strip.slots "shelf") "access") "keeper")
             (= (get (get strip.slots "counter") "access") "public")))
(assert (and (= (get danny.fields "pronouns") "he")
             (= (get lee.fields "pronouns") "they")
             (= (get mae.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (strip.one "street") road.id)
             (in pavilion.id (road.targets "buildings"))))

(setv entry-room road.id
      anchor-facts #("kite-field-pavilion-picnic-strip-location-marker"
                     "kite-field-pavilion"
                     "kite-field-pavilion-picnic-strip"
                     "kite-rise"
                     "danny-bell"
                     "lee-bell"
                     "mae-cole"))

(defn paper-place [w]
  (at-item w paper))

(defn marker-place [w]
  (if (in "show-marker" w.story)
    (at-item w marker.id)
    "The Picnic Strip marker is on the high keeper shelf. Danny has not brought it down."))

(defn paper-test [w]
  (cond
    (in "count-windows" w.story)
    "The boat has two windows. Lee remembered two; Mae remembered one, but says she drew more than one boat. The count does not settle whose paper it is."
    (in "mae-memory" w.story)
    "Lee remembers two windows and Mae remembers one. Danny has not opened the fold for you to count them."
    (in "lee-memory" w.story)
    "Lee remembers two windows. Mae has not yet said what she remembers."
    True
    "Nobody has tested a memory of the drawing yet."))

(defn paper-plan [w]
  (cond
    (in "lee-end" w.story)
    "Lee has the paper for now. The drawing has not been proved to be theirs."
    (in "mae-end" w.story)
    "Mae has the paper for now. The drawing has not been proved to be hers."
    (in "choose-lee" w.story)
    "Lee is to hold the paper for now. The choice alone did not move it."
    (in "choose-mae" w.story)
    "Mae is to hold the paper for now. The choice alone did not move it."
    (in "make-options" w.story)
    "Lee or Mae could hold the paper while they find out more. Nobody has chosen between them."
    True
    "There is no agreed plan for who will hold the paper yet."))

(defn danny-mistake [w]
  (cond
    (in "open-fold" w.story)
    "Danny thought the folded paper might be his note for the strip. When he opened it, he saw a boat drawing instead."
    (in "notice-find" w.story)
    "Danny thinks the folded paper might be his note for the strip. He has not opened it."
    True
    "Danny has found a folded paper, but has not yet said what he thinks it is."))

(defn earlier-sight [w]
  (cond
    (in "mae-memory" w.story)
    "Lee remembers a boat with two windows; Mae remembers one with one window. Both memories are from before this find."
    (in "lee-memory" w.story)
    "Lee remembers a boat with two windows from before this find. Mae has not yet described hers."
    True
    "Neither Lee nor Mae has yet described a boat from before this find."))

(setv story-type
 (connected-story
  "Danny and the Two Windows"
  road.id
  "Danny stops on Kite Rise with a folded paper in his hand. ‘I found this by the Picnic Strip,’ he says. Lee reaches toward it, then stops. Mae says, ‘Wait. I lost a paper too.’ A breeze lifts one corner of the fold. Danny thinks it may be his own note, and all three turn to you."
  "Find out what the paper can show, then help Lee and Mae agree who will hold it while they learn more."
  {"lee-end" #("paper-with-lee" "Lee holds the paper while Mae plans to bring her other drawing for them to compare.")
   "mae-end" #("paper-with-mae" "Mae holds the paper while Lee plans to bring their other drawing for them to compare.")}
  #((Beat "notice-find" "notice-find" danny.id
     "Danny holds the paper by a folded corner. ‘There was a note I meant to leave at the strip,’ he says quietly. ‘I thought this might be it.’ Lee says their drawing went missing there. Mae gives a little laugh. ‘Mine did too. I was hoping nobody had seen me looking for it.’ The paper stays closed in Danny's hand."
     "Danny offered a first guess about the paper."
     :pattern "ask ?thing about the folded paper")

    (Beat "walk-to-strip" "walk-to-strip" danny.id
     "Danny heads back toward the Picnic Strip, with Lee and Mae beside him. ‘The counter gives us room to see,’ he says. Lee walks quickly, then waits for Mae at the turn. Mae keeps looking at the fold in Danny's hand. You can follow them from Kite Rise to the strip; Danny has not given the paper to either person."
     "Danny, Lee and Mae went to the Picnic Strip."
     :after #("notice-find")
     :reveal #(#(danny.id strip.id) #(lee.id strip.id) #(mae.id strip.id))
     :pattern "invite ?thing to the strip")

    (Beat "show-marker" "show-marker" danny.id
     "At the strip, Danny reaches up to the keeper shelf and brings down the small red wooden marker. He sets it on the public counter. Its oval edge is round, and both faces are plain. ‘This marks the place,’ he says. ‘My note was paper, not this.’ Lee looks from the marker to the fold and grins. ‘Two things to keep apart, then.’"
     "Danny shifted the strip marker from its shelf to the counter."
     :after #("walk-to-strip")
     :reveal #(#(marker.id counter))
     :pattern "ask ?thing to show the marker")

    (Beat "open-fold" "open-fold" danny.id
     "Danny opens the paper in his hands. Instead of a note, a pencil boat appears, with blue water under it. ‘Oh,’ he says. ‘That isn't what I wrote.’ Lee leans close. Mae's smile goes away. Danny had been ready to leave the paper with his note things; now he keeps hold of it and asks them both to tell him more."
     "Danny found a boat drawing, not his note."
     :after #("show-marker")
     :pattern "ask ?thing to open the fold")

    (Beat "lee-memory" "lee-memory" lee.id
     "‘I drew a boat here,’ Lee says. ‘It had two windows, like eyes. I folded my paper small because I wanted to carry it home.’ They tap the air beside the drawing without touching it. ‘I can't see the windows yet.’ Danny holds the paper so the boat is partly covered by the fold, and asks Mae what she remembers."
     "Lee remembered a boat with two windows."
     :after #("open-fold")
     :pattern "ask ?thing about the boat")

    (Beat "mae-memory" "mae-memory" mae.id
     "Mae rubs a finger along her sleeve. ‘I drew a boat too. I remember one window, a round one. I folded the paper when I heard someone call me.’ She glances at Lee. ‘I made another boat another day, though. I wouldn't swear on my boots which drawing I brought here.’ Danny keeps the part with the windows covered."
     "Mae remembered one window but was unsure which drawing she brought."
     :after #("lee-memory")
     :pattern "ask ?thing about her drawing")

    (Beat "count-windows" "count-windows" danny.id
     "You ask Danny to turn the fold back. There are two round windows. Lee points and says, ‘That's how I remember mine!’ Mae nods, then frowns. ‘I was wrong about the one window. But my other boat had two. I still can't tell which paper I lost.’ Danny lets you count again. The two circles are clear; their maker is not."
     "The drawing had two windows, but the count did not prove ownership."
     :after #("mae-memory")
     :pattern "count the windows with ?thing")

    (Beat "make-options" "make-options" danny.id
     "Danny folds the paper along its old crease. ‘I don't want to call it mine, and I can't tell which of you drew it.’ Lee offers to keep it until Mae can bring her other drawing. Mae offers the same for Lee. Neither wants the paper left out in the breeze. They ask you to choose a temporary holder, not an owner."
     "Lee and Mae offered two temporary ways to keep the paper."
     :after #("count-windows")
     :pattern "weigh the offers with ?thing")

    (Beat "choose-lee" "choose-lee" lee.id
     "You suggest that Lee hold the paper while Mae looks for her other drawing. Lee's bright ‘Yes’ comes before Mae can answer. Then they stop and wait. Mae says, ‘All right. I'll bring what I find, even if it looks just the same.’ Danny still has the paper; a decision about who will hold it has not put it in anyone's hand."
     "Lee was chosen as temporary holder; Danny still had the paper."
     :after #("make-options") :group "paper-holder"
     :pattern "choose ?thing to hold the paper")

    (Beat "receive-for-lee" "receive-for-lee" danny.id
     "You hold out your hand. Danny passes you the folded paper, keeping his fingers clear of the drawing. It is lighter than you expected, and the old crease opens a little against your palm. Lee watches without reaching. ‘I'll wait until you give it to me,’ they say. Mae points out the corner she used to fold her own paper."
     "Danny passed the paper to the visitor for Lee."
     :after #("choose-lee")
     :reveal #(#(paper "pack"))
     :pattern "receive the paper for lee from ?thing")

    (Beat "lee-promise" "lee-promise" lee.id
     "Lee says they will keep the paper folded, but not put a name on it. ‘If Mae's other drawing has two windows too, we'll need another way to tell.’ Mae suggests bringing both drawings back to the strip. Lee likes that: ‘Then we can see them next to each other.’ You still hold the paper while they make their plan."
     "Lee and Mae planned to compare drawings later."
     :after #("receive-for-lee") :carry #(paper)
     :pattern "settle the comparison with ?thing")

    (Beat "lee-end" "hand-to-lee" lee.id
     "You place the folded paper in Lee's hand, held out. They hold it flat against their palm rather than putting it away at once. Mae looks once more at the blue water. ‘I'll bring my other boat,’ she says. ‘You might have to wait for me.’ Lee smiles. ‘I can wait. I want to see it anyway.’ Danny leaves the marker on the counter."
     "The visitor gave the paper to Lee to hold for now."
     :after #("lee-promise") :carry #(paper)
     :reveal #(#(paper lee.id))
     :pattern "hand the paper to ?thing")

    (Beat "choose-mae" "choose-mae" mae.id
     "You suggest that Mae hold the paper while Lee looks for their other drawing. Mae starts to reach, then pulls her hand back. ‘Is that all right with you, Lee?’ Lee nods. ‘Yes. I'll bring mine so we can compare.’ Danny still holds the folded paper. Mae's offer is a plan for keeping it, not an answer to whose drawing it is."
     "Mae was chosen as temporary holder; Danny still had the paper."
     :after #("make-options") :group "paper-holder"
     :pattern "choose ?thing to keep the paper")

    (Beat "receive-for-mae" "receive-for-mae" danny.id
     "You hold out your hand, and Danny passes the folded paper to you. One corner catches on his sleeve before it comes free. Mae gives a quick smile. ‘I nearly reached across you both.’ Lee says the corner looks like the one they folded, but admits that a corner can look much like another. You keep the paper in your hand."
     "Danny passed the paper to the visitor for Mae."
     :after #("choose-mae")
     :reveal #(#(paper "pack"))
     :pattern "receive the paper for mae from ?thing")

    (Beat "mae-promise" "mae-promise" mae.id
     "Mae says she will keep the paper folded without writing a name on it. ‘Lee, bring your other boat when you can. I'll bring mine too.’ Lee asks whether they can put all the drawings side by side. ‘That's what I hoped you'd say,’ Mae replies. You keep hold of the paper while they decide where to meet."
     "Mae and Lee planned to compare their drawings later."
     :after #("receive-for-mae") :carry #(paper)
     :pattern "arrange the drawings with ?thing")

    (Beat "mae-end" "hand-to-mae" mae.id
     "You pass the folded paper to Mae. She takes it by the edge and opens her palm so Lee can see the crease before she folds her fingers around it. ‘Not mine yet,’ she says with a small smile. Lee points toward Kite Rise. ‘I'll go and find the other boat.’ Danny leaves the red marker on the counter."
     "The visitor gave the paper to Mae to hold for now."
     :after #("mae-promise") :carry #(paper)
     :reveal #(#(paper mae.id))
     :pattern "pass the paper to ?thing")

    (Beat "marker-detail" "marker-detail" danny.id
     "Danny describes the marker he brought down: red wood, a gray edge, and no picture on either face. ‘I use it to mark this place,’ he says. ‘A plain face doesn't tell us anything about the drawing.’ Lee laughs at the thought of a wooden boat with no windows. Danny smiles too, though he doesn't claim the marker is a drawing."
     "Danny described the plain wooden place marker."
     :after #("show-marker")
     :pattern "ask ?thing about the red marker")

    (Beat "lee-fold" "lee-fold" lee.id
     "Lee holds up two fingers and shows how they remember folding their drawing: first across the middle, then over once more. ‘I wanted it small enough for my pocket,’ they say. They cannot remember which corner was on top. Mae tries the same motion in the air and finds she used much the same fold. Lee lowers their hand and laughs."
     "Lee described a fold that Mae also recognized."
     :after #("lee-memory")
     :pattern "ask ?thing about the fold")

    (Beat "mae-water" "mae-water" mae.id
     "‘The water was blue on mine,’ Mae says. ‘I remember because I got blue on my finger.’ Lee shows a finger and says they used blue too. Mae looks surprised, then smiles. ‘A blue line under a boat seemed like a good idea to both of us.’ Neither can remember enough about the line to use it as a name."
     "Mae and Lee both remembered drawing blue water."
     :after #("mae-memory")
     :pattern "ask ?thing about the blue water")

    (Beat "danny-note" "danny-note" danny.id
     "Danny says his missing note was meant to tell people where to wait. ‘I saw a fold near the strip and thought I'd found it. I didn't look inside before I spoke.’ He gives a quiet sigh. ‘The boat showed me I was wrong about that.’ Lee asks what the note said. Danny remembers the words but not where the note went."
     "Danny explained why he thought the paper was his note."
     :after #("open-fold")
     :pattern "ask ?thing about the missing note")

    (Beat "lee-compare" "lee-compare" lee.id
     "Lee says the other drawing might help even if its boat has two windows. ‘Maybe the water is different, or the paper is a different size.’ They pause. ‘Or maybe we still won't know.’ Mae says she can bring her other drawing too. Lee likes having more to look at, and asks Mae not to change hers before they meet."
     "Lee suggested comparing more than the windows."
     :after #("count-windows")
     :pattern "ask ?thing about comparing drawings"))
  :rooms [road.id strip.id]
  :cast {danny.id road.id lee.id road.id mae.id road.id}
  :props {paper danny.id shelf strip.id counter strip.id marker.id shelf}
  :local {paper (Entity "item" "the folded paper" #("paper" "drawing")
                  "A small sheet of paper with an old fold and a pencil boat above blue water.")
          shelf (Entity "feature" "the high shelf" #("shelf")
                  "A high keeper shelf at the Picnic Strip.")
          counter (Entity "feature" "the public counter" #("counter")
                    "A counter at the outside Picnic Strip.")}
  :details {road.id "The paved way on Kite Rise leads to the outside Picnic Strip."
            strip.id "The Picnic Strip has a stone ground, a public counter and a high keeper shelf. The air smells of grass."
            danny.id "Danny speaks quietly. He has a satchel and a quick smile."
            lee.id "Lee wears wire glasses and speaks in a bright voice."
            mae.id "Mae wears wire glasses and has a warm voice."
            marker.id "A small, light red wooden tag with gray trim, an oval shape and plain faces."}
  :aliases {danny.id #("danny")
            lee.id #("lee")
            mae.id #("mae")
            marker.id #("marker" "red marker")
            strip.id #("strip")}
  :fixtures [marker.id shelf counter]
  :open-holders {counter "on"}
  :answers {"where is the paper" paper-place
            "where is the marker" marker-place
            "what did the test show" paper-test
            "who will hold the paper" paper-plan
            "what did danny think" danny-mistake
            "what did lee and mae remember" earlier-sight}
  :village v))

(setv q #("where is the paper")
      common
      (+ #("ask danny about the folded paper")
         q
         #("invite danny to the strip")
         q
         #("go to picnic strip")
         q
         #("ask danny to show the marker")
         q
         #("ask danny to open the fold"
           "ask lee about the boat"
           "ask mae about her drawing"
           "count the windows with danny"
           "weigh the offers with danny"))
      lee-route
      (+ #("choose lee to hold the paper")
         q
         #("receive the paper for lee from danny")
         q
         #("settle the comparison with lee")
         q
         #("hand the paper to lee")
         q)
      mae-route
      (+ #("choose mae to keep the paper")
         q
         #("receive the paper for mae from danny")
         q
         #("arrange the drawings with mae")
         q
         #("pass the paper to mae")
         q)
      optional-talk
      #("ask danny about the red marker"
        "ask lee about the fold"
        "ask mae about the blue water"
        "ask danny about the missing note"
        "ask lee about comparing drawings"))

(setv walkthroughs
      {"lee-end" (+ common lee-route)
       "mae-end" (+ common mae-route)}
      optional-walkthroughs
      {"lee-end" (+ common optional-talk lee-route)
       "mae-end" (+ common optional-talk mae-route)})

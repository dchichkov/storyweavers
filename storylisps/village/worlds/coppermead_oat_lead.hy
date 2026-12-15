"A ribbon, a drawing, and a message for Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "coppermead-oat-lead")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      oat (v.fact "coppermead-oat")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      hut (v.fact "pond-watch-hut")
      tray "ribbon-scene-tray"
      drawing "ribbon-scene-drawing"
      notice "ribbon-scene-notice"
      ribbon "ribbon-scene-ribbon")

(assert (and (= (lead.one "owner") june.id)
             (= (lead.one "used-with") oat.id)))
(assert (and (= (lead.attribute "base") "nylon")
             (lead.allowed? "shift" june.id)))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")
             (= (get oat.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (= (hut.one "street") street.id)
             (hut.allowed? "manage" june.id)))

(setv entry-room street.id
      anchor-facts #("coppermead-oat-lead" "june-cope" "lew-cope"
                     "coppermead-oat" "coppermead-23-bell-green"
                     "bell-green" "pond-watch-hut"))

(defn drawing-place [w]
  (at-item w drawing))

(defn lead-place [w]
  (at-item w lead.id))

(defn ribbon-place [w]
  (if (in "find-ribbon" w.story)
    (at-item w ribbon)
    "Lew hasn't found the blue ribbon. He doesn't know where it is."))

(defn notice-place [w]
  (cond
    (in "show-notice" w.story)
      "The notice is on the tray, where people passing on Bell Green can read it."
    (in "write-notice" w.story)
      "Lew has written the notice and is holding it. It isn't on the tray yet."
    (in "choose-notice" w.story)
      "Lew has chosen a notice, but he hasn't written it yet."
    True "There is no notice yet."))

(defn plan-state [w]
  (cond
    (in "quiet-end" w.story)
      "The ribbon was found, and Lew has left it on the tray for a moment."
    (in "notice-end" w.story)
      "The notice is on the tray. Lew is waiting to hear whether anyone has seen the ribbon."
    (in "choose-quiet" w.story)
      "Lew chose to ask June for a quiet search, without telling her about the picture."
    (in "choose-notice" w.story)
      "Lew chose a short public notice that doesn't mention the picture."
    (in "compare-plans" w.story)
      "Lew is thinking about a short public notice or a quiet search with June."
    True "Lew hasn't settled on a way to find the ribbon."))

(defn glimpse-state [w]
  (cond
    (in "fold-drawing" w.story)
      "Lew saw the drawing lying face up before he folded it. June had her back turned; he doesn't know whether anyone else read it."
    (in "catch-drawing" w.story)
      "Lew has caught the drawing face up on the tray. June is facing the other way."
    True
      "Lew's drawing is in his hand. June is facing the other way."))

(setv story-type
  (connected-story
    "Lew's Blue Ribbon"
    street.id
    "A sheet flies out of Lew's hand as he comes along Bell Green. He catches it against a low tray, but a narrow blue ribbon has gone. June is a few steps away with Oat; she brought its cream lead from home and holds it herself. She turns at the sound. Lew says, very quickly, ‘Don't tell her what was on the sheet.’"
    "Help Lew find a way to ask about the ribbon without giving June his surprise."
    {"notice-end" #("ribbon-notice" "The notice stays on the tray while Lew waits for an answer.")
     "quiet-end" #("ribbon-found" "Lew has the ribbon back, and June still hasn't been told about the picture.")}
    #(
      (Beat "catch-drawing" "catch-drawing" lew.id
        "Lew reaches the tray just as the sheet lifts again. You hold the edge of the tray while he catches the paper and lays it flat. The drawing is face up. June is looking toward Oat, whose long tail taps her boot. Lew's quick smile vanishes. ‘Oh. I didn't mean to put that side up,’ he whispers."
        "Lew caught the drawing face up on the tray."
        :reveal #(#(drawing tray))
        :pattern "catch the sheet with ?thing")

      (Beat "read-drawing" "read-drawing" drawing
        "On the paper is a black dog with a long tail and four tan feet. Under it Lew has written, ‘For June, from Lew.’ A blue line runs around the edge, with two small marks where a ribbon was tied. The pencil has pressed through the paper in places. June is still facing away; Lew reaches toward the sheet."
        "The visitor read the drawing while it was face up."
        :after #("catch-drawing")
        :pattern "read ?thing")

      (Beat "fold-drawing" "fold-drawing" lew.id
        "Lew folds the drawing with the picture inside and picks it up from the tray. He holds it against his coat, out of June's view. ‘I thought the tray would stop it blowing away,’ he says. ‘I didn't think about which side would be up.’ June calls, ‘Did you catch it?’ Lew answers, ‘Yes, the paper.’"
        "Lew folded the drawing and took it from the tray."
        :after #("catch-drawing")
        :reveal #(#(drawing lew.id))
        :pattern "help ?thing fold the drawing")

      (Beat "stop-call" "stop-call" lew.id
        "Lew takes a breath to call out for help. You catch his eye, and he tries the words quietly instead: ‘Has anyone seen the ribbon from my picture for June?’ He stops halfway through and looks at June's back. ‘That would give it away, wouldn't it?’ He asks you to help him find words that leave the picture out."
        "Lew tried his first call quietly and caught the problem."
        :after #("fold-drawing")
        :pattern "test the call with ?thing")

      (Beat "ask-june" "ask-june" june.id
        "June turns back, keeping the lead in her hand. Oat sniffs the edge of the paving and then looks up at her. ‘I heard paper, not the rest,’ she says. ‘Do you need me to wait?’ She had meant to walk past the hut, but she can spare a little time. Lew says only that a blue ribbon is missing."
        "June agreed to wait and heard that a ribbon is missing."
        :after #("stop-call")
        :pattern "tell ?thing about the ribbon")

      (Beat "compare-plans" "compare-plans" lew.id
        "Lew rests a finger on the folded edge of his paper. ‘We could leave a notice: blue ribbon, ask Lew. People could tell me if they see it.’ He glances at June. ‘Or she could help us search here, if we don't say what the ribbon was on.’ The tray gives a little rattle as a breeze passes."
        "Lew considered a public notice and a quiet search."
        :after #("ask-june")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-notice" "choose-notice" lew.id
        "You point to the tray and suggest a short notice. Lew nods. ‘Just the ribbon, then. No picture, no name for who it's for.’ He wants people passing on Bell Green to know whom to ask. He keeps the drawing folded against his coat; the tray is still empty, and no notice has been written."
        "Lew chose a public notice without moving the drawing."
        :after #("compare-plans")
        :group "ribbon-choice"
        :pattern "choose a notice with ?thing")

      (Beat "write-notice" "write-notice" lew.id
        "Lew finds a small blank piece of paper and writes on it, using the tray as a firm surface. He reads it to you: ‘Blue ribbon missing. Please ask Lew.’ He picks the notice up again before June can mistake it for the folded drawing. ‘That says enough to start,’ he says. ‘It doesn't say what I made.’"
        "Lew wrote and holds the short notice."
        :after #("choose-notice")
        :reveal #(#(notice lew.id))
        :pattern "write the notice with ?thing")

      (Beat "show-notice" "show-notice" lew.id
        "You steady the tray while Lew puts the notice on it, writing side up. He tucks one edge under the rim so the breeze cannot lift it at once. The words are easy to read from the path. His folded drawing remains in his hand. He watches the notice for a moment, then lets go of its corner."
        "Lew placed the notice on the tray."
        :after #("write-notice")
        :reveal #(#(notice tray))
        :pattern "display the notice with ?thing")

      (Beat "show-june" "show-june" june.id
        "June reads the notice and smiles. ‘I can ask people to tell Lew if they find a blue ribbon,’ she says. ‘I don't need to know what it was tied to.’ Oat stands beside her with the lead loose in her hand. Lew thanks her; the words on the tray don't tell her about his picture."
        "June agreed to pass on the short request."
        :after #("show-notice")
        :pattern "show the notice to ?thing")

      (Beat "notice-end" "notice-end" lew.id
        "A passer slows to read the notice, then shakes their head. Lew is disappointed for a moment, but he leaves the paper where it can be seen. ‘Someone else might have noticed it,’ he says. He keeps his drawing folded. June waits beside Oat while Lew watches the path, ready to answer if anyone asks."
        "The public notice remains visible; the ribbon is still missing."
        :after #("show-june")
        :pattern "leave the notice with ?thing")

      (Beat "choose-quiet" "choose-quiet" lew.id
        "You suggest looking close by with June instead of putting up a notice. Lew considers the tray, the paving and the place where the sheet flew. ‘We can tell her the color,’ he says. ‘She doesn't need the rest.’ He keeps the drawing in his hand. Nothing has been moved, and the ribbon is still missing."
        "Lew chose a quiet search without moving the drawing."
        :after #("compare-plans")
        :group "ribbon-choice"
        :pattern "choose a quiet search with ?thing")

      (Beat "enlist-june" "enlist-june" june.id
        "June listens to Lew's account of where the paper lifted. ‘Blue and narrow? I can look for that,’ she says. She brings Oat a little closer to the tray, holding the lead herself, and looks down at the paving. Lew keeps the folded drawing against his coat. The search can start without anyone saying what is inside it."
        "June agreed to look for the blue ribbon."
        :after #("choose-quiet")
        :pattern "invite ?thing to search")

      (Beat "find-ribbon" "find-ribbon" june.id
        "June notices a blue end caught under the tray's rim. ‘I thought that was a mark on the edge,’ she says. She frees the narrow ribbon and lays it on the tray. Oat watches her hand, then turns toward Lew. The ribbon has a crease across the middle, but both ends are there. Lew lets out a long breath."
        "June found the ribbon under the rim and laid it on the tray."
        :after #("enlist-june")
        :reveal #(#(ribbon tray))
        :pattern "search the tray with ?thing")

      (Beat "collect-ribbon" "collect-ribbon" lew.id
        "Lew picks up the ribbon and runs it between his fingers. ‘That's mine. I tied it too loosely,’ he says. He thanks June without showing her the folded drawing. She holds Oat's lead and looks pleased to have found the blue end. Lew keeps the ribbon in one hand and the paper in the other."
        "Lew picked up the recovered ribbon."
        :after #("find-ribbon")
        :reveal #(#(ribbon lew.id))
        :pattern "recover the ribbon with ?thing")

      (Beat "quiet-end" "quiet-end" lew.id
        "Lew lays the ribbon on the tray while he folds one corner of his paper more neatly. ‘I'll tie it again when I'm ready,’ he says. June gives him a quick smile and turns Oat toward the path by the hut. The blue ribbon is visible on the tray; the picture stays folded in Lew's hand."
        "Lew left the recovered ribbon on the tray and kept the drawing folded."
        :after #("collect-ribbon")
        :reveal #(#(ribbon tray))
        :pattern "finish the search with ?thing")

      (Beat "lead-detail" "lead-detail" june.id
        "June lifts her hand a little to show the cream strap. ‘It's Oat's lead. I brought it out with us and I'm holding it,’ she says. The nylon looks pale against her coat. Oat's blue collar shows above its short black coat. June lets her hand settle again, and Oat stands beside her."
        "June showed that she holds Oat's lead."
        :after #("catch-drawing")
        :pattern "ask ?thing about the strap")

      (Beat "glimpse-detail" "glimpse-detail" lew.id
        "Lew looks at the folded paper in his hand. ‘I saw it lying picture side up, and then I folded it,’ he says softly. ‘I don't know whether anybody passing read it. June was turned away when I caught it.’ He rubs the crease with his thumb. ‘I'd rather she saw it when I give it to her.’"
        "Lew described the brief view and his wish to give June the picture himself."
        :after #("fold-drawing")
        :pattern "ask ?thing about the glimpse")

      (Beat "words-detail" "words-detail" june.id
        "June considers the path and the people who might pass. ‘If you want me to ask anyone, give me the words you want said,’ she tells Lew. ‘I can keep it short.’ Her voice is quiet, but she looks straight at him. Oat noses the paving beside her boot and then lifts its head."
        "June offered to use Lew's chosen words."
        :after #("ask-june")
        :pattern "ask ?thing about the words")

      (Beat "tray-detail" "tray-detail" lew.id
        "You and Lew look along the tray's rim. One side is bent down close to the surface, leaving a narrow space underneath. Lew runs a finger along the outside edge. ‘Paper catches there,’ he says. ‘I was trying to stop mine from flying off, not hide anything under it.’ He leaves the rim as it is."
        "Lew showed the narrow space under the tray's rim."
        :after #("fold-drawing")
        :pattern "study the rim with ?thing")

      (Beat "ribbon-detail" "ribbon-detail" lew.id
        "Lew holds his finger and thumb a little way apart. ‘The ribbon was about this wide, and blue all the way along,’ he says. ‘It wasn't part of Oat's lead.’ He gives the cream strap a quick glance and lowers his hand. ‘I tied the ribbon myself, so I know what it looked like before it came loose.’"
        "Lew described the ribbon he had tied."
        :after #("ask-june")
        :pattern "ask ?thing about the blue strip")
    )
    :rooms [street.id home.id hut.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id oat.id street.id}
    :props {lead.id june.id
            tray street.id
            drawing lew.id
            notice None
            ribbon None}
    :local
      {tray (Entity "feature" "the low tray" #("tray" "rim")
              "A low tray beside the path has a narrow rim.")
       drawing (Entity "feature" "the drawing" #("drawing" "sheet")
              "A pencil drawing of a black dog with tan feet. Under it are the words ‘For June, from Lew.’")
       notice (Entity "feature" "the notice" #("notice")
              "The notice reads: ‘Blue ribbon missing. Please ask Lew.’")
       ribbon (Entity "feature" "the blue ribbon" #("ribbon" "blue ribbon")
              "A narrow blue ribbon with a crease across its middle.")}
    :fixtures [lead.id oat.id tray drawing notice ribbon]
    :open-holders {tray "on"}
    :aliases {june.id #("june")
              lew.id #("lew")
              oat.id #("oat")
              lead.id #("lead" "strap")}
    :answers {"where is lews drawing" drawing-place
              "where is oats lead" lead-place
              "where is the ribbon" ribbon-place
              "where is the notice" notice-place
              "what is the plan" plan-state
              "what did lew notice" glimpse-state}
    :village v))

(setv common
  #("catch the sheet with lew"
    "where is lews drawing"
    "read the drawing"
    "where is lews drawing"
    "help lew fold the drawing"
    "where is lews drawing"
    "test the call with lew"
    "where is lews drawing"
    "tell june about the ribbon"
    "where is lews drawing"
    "weigh the two plans with lew"
    "where is lews drawing"))

(setv notice-route
  #("choose a notice with lew"
    "where is lews drawing"
    "write the notice with lew"
    "where is lews drawing"
    "where is the notice"
    "display the notice with lew"
    "where is lews drawing"
    "where is the notice"
    "show the notice to june"
    "where is lews drawing"
    "leave the notice with lew"))

(setv quiet-route
  #("choose a quiet search with lew"
    "where is lews drawing"
    "invite june to search"
    "where is lews drawing"
    "where is the ribbon"
    "search the tray with june"
    "where is lews drawing"
    "where is the ribbon"
    "recover the ribbon with lew"
    "where is lews drawing"
    "where is the ribbon"
    "finish the search with lew"))

(setv walkthroughs
  {"notice-end" (+ common notice-route)
   "quiet-end" (+ common quiet-route)})

(setv optional-walkthroughs
  {"notice-end"
    (+ common
       #("ask june about the strap"
         "ask lew about the glimpse"
         "ask june about the words"
         "study the rim with lew"
         "ask lew about the blue strip"
         "where is oats lead"
         "what did lew notice"
         "what is the plan")
       notice-route)
   "quiet-end"
    (+ common
       #("ask lew about the glimpse"
         "study the rim with lew"
         "ask lew about the blue strip"
         "what did lew notice")
       quiet-route)})

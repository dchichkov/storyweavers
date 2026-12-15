"Three voices and a spool on Kite Rise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "kite-field-pavilion-string-bench-bench-brush")
      pavilion (v.fact "kite-field-pavilion")
      bench (v.fact "kite-field-pavilion-string-bench")
      road (v.fact "kite-rise")
      danny (v.fact "danny-bell")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell"))

(assert (and (= (brush.one "owner") pavilion.id)
             (= (brush.one "kept-at") bench.id)
             (= (get bench.fields "setting") "inside")))
(assert (brush.allowed? "shift" danny.id))
(assert (= (brush.attribute "base") "wood"))
(assert (and (= (get danny.fields "pronouns") "he")
             (= (get lee.fields "pronouns") "they")
             (= (get oona.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (= (get pavilion.fields "access") "public")))

(setv entry-room road.id
      anchor-facts #("kite-field-pavilion-string-bench-bench-brush"
                     "kite-field-pavilion" "kite-field-pavilion-string-bench"
                     "kite-rise" "danny-bell" "lee-bell" "oona-bell")
      cloth "spool-incident-cloth"
      spool "spool-incident-spool"
      crate "spool-incident-crate"
      lid "spool-incident-lid"
      box "spool-incident-box"
      board "spool-incident-board"
      notice "spool-incident-notice")

(defn spool-place [w] (at-item w spool))
(defn brush-place [w] (at-item w brush.id))

(defn spool-knowledge [w]
  (cond
    (in "test-dot" w.story)
    "Both children described a dot, and the spool has one. That fits both stories; it doesn't settle who lost it."
    (in "predict-dot" w.story)
    "Both children have described a dot inside an end. Nobody has checked it yet."
    (in "oona-corrects" w.story)
    "Both children say they lost a spool with blue thread. Danny's guess from the color doesn't settle it."
    (in "lee-claim" w.story)
    "Lee and Oona both think the spool could be theirs. Danny hasn't heard both accounts yet."
    True
    "Oona thinks the spool might be hers. Its owner hasn't been found."))

(defn oona-memory [w]
  (cond
    (in "oona-corrects" w.story)
    "Oona said she and Lee both wound thread from the same ball. Danny had guessed that blue meant Lee's spool."
    (in "sweep-slip" w.story)
    "Danny has guessed that the blue thread means Lee's spool. Oona is trying to speak."
    True
    "Oona has seen the blue thread, but she hasn't yet explained why it matters to her."))

(defn brush-history [w]
  (cond
    (in "brush-recovered" w.story)
    "Danny has picked the brush up again. Earlier, his sweep sent the spool off the cloth."
    (in "sweep-slip" w.story)
    "Danny's sweep sent the spool off the cloth. He set the brush on the crate."
    True
    "Danny brought the pavilion brush out from the String Bench shelf. He hasn't swept the cloth yet."))

(defn plan-state [w]
  (cond
    (in "box-end" w.story)
    "The spool is in the open box, with a notice on the board."
    (in "hand-end" w.story)
    "Danny has the spool, and a notice on the board tells anyone who finds it to ask him."
    (in "box-notice" w.story)
    "The spool is in the open box and Oona's notice is on the board."
    (in "hand-notice" w.story)
    "Danny has the spool and Lee's notice is on the board."
    (in "box-place" w.story)
    "The spool is in the open box. The notice isn't on the board yet."
    (in "hand-pass" w.story)
    "Danny has the spool. The notice isn't on the board yet."
    (in "choose-box" w.story)
    "Lee chose the open box. The spool hasn't been moved there yet."
    (in "choose-hand" w.story)
    "Danny agreed to hold the spool. It hasn't been passed to him yet."
    (in "compare-plans" w.story)
    "They have discussed an open box and Danny's hand, but haven't chosen."
    True
    "They haven't chosen what to do with the spool."))

(defn visible-state [w]
  (setv position (.get w.positions spool))
  (cond
    (= position danny.id)
    "Danny has the spool in his hand; it isn't on display. The board can be seen from the street."
    (= position box)
    "The spool is visible in the open box. The board stands beside it."
    (= position lid)
    "The spool is visible on the lid. The box and board are nearby."
    (= position cloth)
    "The spool is visible on the cloth. The box and board are nearby."
    (= position road.id)
    "The spool is visible on the paving. The box and board are nearby."
    True
    "The spool isn't visible here."))

(setv story-type
  (connected-story
    "Oona and the Dot in the Spool"
    road.id
    "A small wooden spool spins across a cloth on Kite Rise and stops against a fold. ‘That's mine!’ Oona says. ‘I lost one just like it,’ says Lee. Danny is standing outside the pavilion with its small blue brush; he was about to sweep the cloth. The thread on the spool is blue too. Oona bends close while Lee reaches for the edge of the cloth."
    "Find out what the children know, then decide where to leave the spool while its owner is uncertain."
    {"box-end" #("spool-in-box" "The open box holds the spool where a visitor can see it.")
     "hand-end" #("spool-with-danny" "Danny holds the spool while the notice remains outside.")}
    #((Beat "oona-finds" "hear-oona" oona.id
        "Oona points at the spool, her glasses slipping down her nose. ‘Mine had blue thread. I couldn't find it after I wound a bit for my kite.’ She doesn't pick this one up. Instead she presses the cloth flat with one finger, making a little hill beside the spool. ‘Please don't let it roll away before we've had a look.’"
        "Oona described the spool she lost."
        :pattern "hear ?thing describe the spool")
      (Beat "lee-claim" "hear-lee" lee.id
        "Lee crouches on the other side. ‘I lost a wooden spool too. It had blue thread, and I want it back before I make another kite.’ They look at Oona, then at the spool. ‘I don't want to take yours by mistake.’ Danny listens with the brush across his palm. The spool stays in the fold of cloth."
        "Lee also described a missing spool."
        :after #("oona-finds") :pattern "hear ?thing describe a missing spool")
      (Beat "sweep-slip" "sweep-cloth" danny.id
        "Danny says, ‘Lee had the blue thread, didn't they? This must be theirs.’ He tries to sweep grit away from the cloth with the pavilion brush. The round wooden edge catches the fold instead. The spool rolls onto the paving with a sharp little clack. ‘Oh!’ Danny sets the brush on the crate and stops reaching for the spool."
        "Danny's sweep moved the spool onto the paving."
        :after #("lee-claim") :reveal #(#(spool road.id) #(brush.id crate))
        :pattern "ask ?thing to sweep the cloth")
      (Beat "oona-corrects" "hear-correction" oona.id
        "‘No, Danny,’ Oona says. ‘I had blue too. Lee and I each wound a spool from the same ball.’ Danny looks from one child to the other. ‘Then I was too quick,’ he says quietly. The spool has stopped on the paving. Oona smiles at him, but keeps her finger pointed at the thread. ‘It could still be mine.’"
        "Oona corrected Danny's guess about the blue thread."
        :after #("sweep-slip") :pattern "listen to ?thing about the blue thread")
      (Beat "predict-dot" "compare-claims" lee.id
        "Lee turns a hand as if holding a spool. ‘Mine had a pencil dot inside one end. I made it so I could tell which end I'd used.’ Oona nods. ‘Mine has a dot there too. I copied you.’ Lee laughs, then stops. ‘That won't help much if we both remember it. But we should see whether this one has a dot.’"
        "Both children predicted a dot inside one end."
        :after #("oona-corrects") :pattern "compare the two claims with ?thing")
      (Beat "test-dot" "test-spool" spool
        "You lift the spool from the paving and roll it onto the flat lid. One end is pale. Inside the other is a small pencil dot, just where both children said it would be. Oona leans in; Lee peers over her shoulder. ‘A dot,’ Lee says. ‘But we both knew about it.’ The spool rests on its side on the lid."
        "The spool has a dot that fits both accounts."
        :after #("predict-dot") :reveal #(#(spool lid))
        :pattern "test the end of ?thing")
      (Beat "brush-recovered" "recover-brush" danny.id
        "Danny lifts the little brush from the crate. Its blue face and gray trim catch the light as he turns it in his hand. ‘I meant to clear the grit, not send anything rolling,’ he says. He holds the brush still now, away from the lid. Oona traces a circle in the air where the spool rolled; Danny gives her a quick smile."
        "Danny picked up the pavilion brush after the mistaken sweep."
        :after #("test-dot") :reveal #(#(brush.id danny.id))
        :pattern "ask ?thing to recover the brush")
      (Beat "compare-plans" "weigh-plans" danny.id
        "Danny sets the open box beside the lid and points to the small board behind it. ‘We could leave the spool where someone can see it, with a note. Or I could hold it and the note could tell people to ask me.’ Lee likes being able to see it. Oona likes the thought of Danny keeping it from rolling again. Neither has moved it."
        "Danny offered a visible box or his own hand."
        :after #("brush-recovered") :pattern "weigh the plans with ?thing")
      (Beat "choose-box" "choose-display" lee.id
        "‘The box,’ Lee says. ‘If someone else lost it, they might see it there and tell us something we haven't thought of.’ Oona touches the rim and finds it high enough to stop a rolling spool. Danny agrees to stay nearby. The spool is still on the lid; Lee looks to you to move it without disturbing the thread."
        "Lee chose the open box; the spool remains on the lid."
        :after #("compare-plans") :group "spool-choice"
        :pattern "choose the open box with ?thing")
      (Beat "box-place" "settle-spool" spool
        "You lift the spool by its wooden ends and settle it in the open box. The blue thread remains wound around it; the pale end faces up. Lee gives the box a very gentle tap. The spool turns a little but stays inside. ‘Good,’ they say. Oona can see it over the rim when she stands on the paving beside you."
        "The visitor placed the spool in the open box."
        :after #("choose-box") :reveal #(#(spool box))
        :pattern "settle ?thing in the box")
      (Beat "box-notice" "post-display-notice" oona.id
        "Oona prints a short note and asks you to help fix it to the board: ‘Spool found. Please ask Danny.’ She makes the dot over the i very large, then laughs at the dot in the box. The paper stays on the board beside the visible spool. Lee reads it aloud without adding a name. Danny says he'll be nearby for a while."
        "Oona made a notice for the displayed spool."
        :after #("box-place") :reveal #(#(notice board))
        :pattern "make the box notice with ?thing")
      (Beat "box-end" "finish-display" lee.id
        "Lee steps back until they can see both the note and the spool. ‘Someone can tell us what they lost before we decide,’ they say. Oona asks whether the dot might have been made by another child. ‘It might,’ Lee answers. Danny stands beside the box with the brush in his hand, and the little spool stays visible in the open air."
        "The spool remains visible in the open box."
        :after #("box-notice") :pattern "leave the spool visible with ?thing")
      (Beat "choose-hand" "choose-custody" danny.id
        "Danny holds out his free hand. ‘I can keep it while we ask. It won't roll, but people won't be able to see it until I show them.’ Oona says she likes that better than leaving it in the box. Lee considers the lid, then nods. The spool is still there; Danny waits for you rather than reaching across it."
        "Danny agreed to hold the spool; it remains on the lid."
        :after #("compare-plans") :group "spool-choice"
        :pattern "choose a hand with ?thing")
      (Beat "hand-pass" "pass-spool" spool
        "You pick up the spool by its wooden ends and pass it into Danny's free hand. His fingers close around it without pulling the blue thread. The lid is empty now. Oona looks at his hand and says, ‘You can show it if somebody asks.’ Danny nods. Lee puts the empty box beside the board rather than under his hand."
        "The visitor passed the spool to Danny."
        :after #("choose-hand") :reveal #(#(spool danny.id))
        :pattern "pass ?thing to danny")
      (Beat "hand-notice" "post-hand-notice" lee.id
        "Lee writes ‘Spool found. Please ask Danny’ and helps you fix the paper to the board. They leave out both children's names. ‘If someone comes looking, Danny can ask what they remember first,’ they say. Oona checks that the letters can be seen from the paving. Danny holds the spool out of sight, with the brush in his other hand."
        "Lee made a notice for the spool Danny holds."
        :after #("hand-pass") :reveal #(#(notice board))
        :pattern "make the hand notice with ?thing")
      (Beat "hand-end" "finish-custody" oona.id
        "Oona reads the note slowly, then points to Danny. ‘He's the one to ask.’ Danny opens his hand just enough for her to see the blue thread, then closes it again. Lee moves the empty lid away from the edge of the crate. The spool stays with Danny; the note stays where anyone passing along Kite Rise can read it."
        "Danny holds the spool while the notice stays on the board."
        :after #("hand-notice") :pattern "leave the spool with danny beside ?thing")
      (Beat "brush-detail" "ask-brush" danny.id
        "‘The brush belongs to the pavilion,’ Danny says. ‘I brought it from the high shelf at the String Bench to clear a little grit.’ He shows you the round edge with a sorry smile. ‘I'm allowed to shift it, and I can lend it if someone asks. Today I should have looked at that fold before I swept.’"
        "Danny explained the pavilion brush and his mistake."
        :after #("sweep-slip") :pattern "ask ?thing about the pavilion brush")
      (Beat "lee-memory" "ask-lee-memory" lee.id
        "Lee holds up a finger and thumb to show the size they remember. ‘I wound the thread myself. It kept slipping off the end, so I made the dot and started again.’ They smile at the memory. ‘Oona watched me do it. I thought a dot was a very good idea until she wanted one too.’ They don't offer that memory as proof."
        "Lee recalled making a dot while Oona watched."
        :after #("lee-claim") :pattern "ask ?thing about winding thread")
      (Beat "oona-memory" "ask-oona-memory" oona.id
        "Oona opens her hands wide to show the ball of thread she remembers. ‘It was bigger than my spool or Lee's. Lee held it while I wound mine, and then I held it for Lee.’ She makes a winding motion with her finger. ‘The thread went round and round. We didn't cut two different colors just to tell them apart.’"
        "Oona recalled sharing the blue thread."
        :after #("oona-corrects") :pattern "ask ?thing about the ball of thread")
      (Beat "dot-detail" "ask-dot" lee.id
        "‘I was sure about the dot before we looked,’ Lee says. ‘So was Oona. Now we've seen one, and that tells us this spool fits what we both remember.’ They rub a thumb against a finger, thinking. ‘It doesn't tell us which of us lost it. Someone else might have made a dot too, even if they weren't with us.’"
        "Lee explained why the dot does not decide the claim."
        :after #("test-dot") :pattern "ask ?thing what the dot tells us")
      (Beat "board-detail" "ask-board" danny.id
        "Danny points out the small board standing by the crate. ‘A note can say where to ask without saying the spool belongs to either child.’ He runs a finger along the edge of the board. ‘A person looking for it can tell us what they remember. We can listen before we hand anything over.’ Oona offers to make the letters large."
        "Danny suggested a notice that does not name an owner."
        :after #("compare-plans") :pattern "ask ?thing about the notice board"))
    :rooms [road.id]
    :cast {danny.id road.id lee.id road.id oona.id road.id}
    :props {brush.id danny.id
            cloth road.id spool cloth crate road.id lid road.id
            box road.id board road.id notice None}
    :local {cloth (Entity "feature" "the cloth" #("cloth")
                   "A cloth spread on the paving, with a fold at one edge.")
            spool (Entity "feature" "the wooden spool" #("spool")
                   "A small wooden spool wound with blue thread.")
            crate (Entity "feature" "the crate" #("crate")
                   "A low crate beside the pavilion.")
            lid (Entity "feature" "the flat lid" #("lid")
                 "A flat lid with room for a small spool.")
            box (Entity "feature" "the open box" #("box")
                 "An open box with a low rim.")
            board (Entity "feature" "the notice board" #("board")
                   "A small board standing beside the crate.")
            notice (Entity "feature" "the spool notice" #("notice")
                    "The note reads: Spool found. Please ask Danny.")}
    :fixtures [brush.id cloth spool crate lid box board notice]
    :open-holders {cloth "on" crate "on" lid "on" box "in" board "on"}
    :aliases {danny.id #("danny") lee.id #("lee") oona.id #("oona")
              brush.id #("brush" "bench brush")}
    :answers {"where is the spool" spool-place
              "where is the brush" brush-place
              "what do they know about the spool" spool-knowledge
              "what did oona notice" oona-memory
              "what happened to the brush" brush-history
              "what is the plan" plan-state
              "what can people see" visible-state}
    :village v))

(setv where-spool "where is the spool"
      where-brush "where is the brush"
      plan "what is the plan"
      common #("hear oona describe the spool"
               "hear lee describe a missing spool"
               "where is the spool"
               "where is the brush"
               "ask danny to sweep the cloth"
               "where is the spool"
               "where is the brush"
               "listen to oona about the blue thread"
               "compare the two claims with lee"
               "where is the spool"
               "test the end of spool"
               "where is the spool"
               "where is the brush"
               "ask danny to recover the brush"
               "where is the brush"
               "weigh the plans with danny"))

(setv walkthroughs
  {"box-end"
   (+ common #("what is the plan"
               "choose the open box with lee"
               "what is the plan"
               "where is the spool"
               "settle spool in the box"
               "where is the spool"
               "what is the plan"
               "make the box notice with oona"
               "what can people see"
               "leave the spool visible with lee"))
   "hand-end"
   (+ common #("what is the plan"
               "choose a hand with danny"
               "what is the plan"
               "where is the spool"
               "pass spool to danny"
               "where is the spool"
               "what is the plan"
               "make the hand notice with lee"
               "what can people see"
               "leave the spool with danny beside oona"))})

(setv optional-walkthroughs
  {"box-end"
   (+ common #("ask danny about the pavilion brush"
               "ask lee about winding thread"
               "ask oona about the ball of thread"
               "ask lee what the dot tells us"
               "ask danny about the notice board"
               "choose the open box with lee"
               "settle spool in the box"
               "make the box notice with oona"
               "what do they know about the spool"
               "leave the spool visible with lee"))
   "hand-end"
   (+ common #("ask danny about the pavilion brush"
               "ask lee about winding thread"
               "ask oona about the ball of thread"
               "ask lee what the dot tells us"
               "ask danny about the notice board"
               "choose a hand with danny"
               "pass spool to danny"
               "make the hand notice with lee"
               "what do they know about the spool"
               "leave the spool with danny beside oona"))})

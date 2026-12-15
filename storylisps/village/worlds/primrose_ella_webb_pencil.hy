"A page, a pencil, and Thimble's own idea."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "ella-webb-pencil")
      ella (v.fact "ella-webb")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row"))

(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "loan") "ask")))
(assert (and (= (pencil.one "owner") ella.id)
             (pencil.allowed? "shift" ella.id)
             (pencil.allowed? "lend" ella.id)))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)))
(assert (and (= (get ella.fields "pronouns") "she")
             (= (get dian.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (in "low-meadow" (street.targets "joins"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("ella-webb-pencil" "ella-webb" "primrose-25-violet-row"
                     "dian-webb" "zo-webb" "violet-row")
      page "ella-choice-page"
      patch "ella-choice-patch"
      mat "ella-choice-mat"
      tray "ella-choice-tray"
      cloth "ella-choice-cloth"
      thimble "ella-choice-thimble")

(defn page-place [w]
  (at-item w page))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn thimble-place [w]
  (at-item w thimble))

(defn first-try [w]
  (cond
    (in "pet-choice" w.story)
    "Zo slid the page onto the mat. Thimble pushed it onto the patch instead."
    (in "slide-page" w.story)
    "Zo has slid the page onto the mat. Thimble has not made the next move yet."
    (in "quick-idea" w.story)
    "You suggested a quick return. Ella wants to see what Thimble chooses."
    True
    "The page has slipped onto the patch. No one has tried it again yet."))

(defn next-plan [w]
  (cond
    (in "tray-end" w.story)
    "The next try left the page and pencil on the tray, with Thimble at the mat."
    (in "mat-end" w.story)
    "The next try left the page on the mat and the cloth at the patch. Ella holds her pencil."
    (in "choose-tray" w.story)
    "Zo chose the tray for the page. The choice itself did not move it."
    (in "choose-mat" w.story)
    "Zo chose the mat for the page. The choice itself did not move it."
    (in "compare-tries" w.story)
    "Zo can choose the tray or the mat for the next try."
    True
    "No one has chosen a place for the next try yet."))

(defn line-state [w]
  (if (in "write-line" w.story)
    "Ella wrote a short line on the page while holding her own pencil."
    "Ella has not written the new line on the page."))

(defn cloth-place [w]
  (at-item w cloth))

(setv story-type
  (connected-story
    "Thimble Chooses the Page"
    street.id
    "A page slips across the paving on Violet Row. Thimble has pushed it off a small mat with its nose and is following its corner. Zo lets out a surprised laugh; Ella catches her wooden pencil before it can roll from her hand. Dian watches the page, then Thimble. They were about to make a little record of where the pet went, but the pet has chosen the page instead."
    "Help the family prepare another try after seeing what Thimble chooses."
    {"tray-end" #("page-on-tray" "The page and Ella's pencil remain visible on the tray. Thimble stands at the mat.")
     "mat-end" #("page-on-mat" "The page remains on the mat with Ella's new line. Thimble is at the patch with the cloth.")}

    #((Beat "quick-idea" "suggest-return" ella.id
       "You suggest putting the page straight back on the mat. Ella looks at Thimble, then shakes her head. ‘Perhaps, but let's watch first. The page may be the interesting part.’ Zo grins. ‘Or perhaps the mat is!’ Dian crouches beside the clear patch. The page is still there, its corner lifted by a little breeze. Ella keeps her pencil in her hand."
       "Ella did not agree with a quick return and wanted to watch."
       :pattern "suggest a quick return to ?thing")

      (Beat "slide-page" "slide-page" zo.id
       "Zo reaches the page from the side and slides it onto the mat. ‘There! Now we can see if Thimble likes the mat,’ they say. Ella opens her mouth, then lets Zo finish. Dian watches the lifted corner rather than the middle. The page makes a dry, soft sound against the cloth at the edge of the mat."
       "Zo slid the page from the patch onto the mat."
       :after #("quick-idea")
       :reveal #(#(page mat))
       :pattern "slide the page with ?thing")

      (Beat "pet-choice" "watch-choice" dian.id
       "Thimble noses the lifted corner. The page slides off the mat and lands back on the patch with a little sound. Zo looks closely. ‘I thought the mat was the point.’ Dian smiles. ‘That corner moved, and Thimble went after it.’ Ella laughs too, though she keeps her pencil still. The page has a fresh crease across one corner."
       "Thimble pushed the page back onto the patch."
       :after #("slide-page")
       :reveal #(#(page patch))
       :pattern "watch the choice with ?thing")

      (Beat "trace-crease" "trace-crease" zo.id
       "Zo follows the crease with one finger, without moving the page. ‘I didn't see the corner catch on the cloth,’ they say. ‘I thought I had put the whole page flat.’ Dian points out the raised edge. Ella turns her pencil in her fingers. Zo's test put the page on the mat, but it did not keep it there."
       "Zo found the raised, creased corner."
       :after #("pet-choice")
       :pattern "trace the crease with ?thing")

      (Beat "compare-tries" "compare-tries" ella.id
       "Ella suggests two ways to prepare another try. The page could go on the tray, with her pencil beside it, while Thimble has the mat and cloth. Or the page could go flat on the mat, with the cloth moved to the patch and the pencil in her hand. ‘I'd like a line on the page,’ she says. Zo wants to choose what Thimble can approach."
       "Ella offered a tray try and a mat try."
       :after #("trace-crease")
       :pattern "compare the next try with ?thing")

      (Beat "choose-tray" "choose-tray" zo.id
       "Zo points to the tray. ‘Let's give the page a high place and leave the cloth down here for Thimble.’ Ella agrees to place her pencil beside the page once Zo has lifted it. Dian asks whether Zo can reach the tray. They stretch out a hand and nod. The page is still on the patch; pointing has not moved it."
       "Zo chose the tray; the page stayed on the patch."
       :after #("compare-tries")
       :group "page-choice"
       :pattern "choose the tray with ?thing")

      (Beat "lift-page" "lift-page" zo.id
       "Zo lifts the page by two corners and lays it on the tray. The creased corner still rises a little. ‘It can do that up there,’ they say, stepping back to see the whole page. Dian steadies the tray with one hand while Zo lets go. The patch is clear of paper. Ella holds her pencil and looks for room beside the page."
       "Zo moved the page from the patch onto the tray."
       :after #("choose-tray")
       :reveal #(#(page tray))
       :pattern "lift the page with ?thing")

      (Beat "set-pencil" "set-pencil" ella.id
       "Ella lays her brown wooden pencil beside the page on the tray. Its gray trim catches the light. ‘I'll write when we've watched,’ she says. She turns it so it rests along the edge rather than pointing at the page's raised corner. Zo can see both things from the mat. Ella has not lent the pencil; she has set her own pencil down."
       "Ella moved her pencil from her hand onto the tray."
       :after #("lift-page")
       :reveal #(#(pencil.id tray))
       :pattern "set the pencil beside the page with ?thing")

      (Beat "tray-invite" "tray-invite" zo.id
       "Zo taps the mat beside the cloth. ‘Thimble, come and see this.’ Thimble walks onto the mat and noses the cloth rather than the page above. Dian watches without reaching in. ‘That's a different choice from the first one,’ she says. Zo holds up a hand to show where Thimble stopped. The page and pencil stay where Ella and Zo placed them."
       "Thimble came onto the mat beside the cloth."
       :after #("set-pencil")
       :reveal #(#(thimble mat))
       :pattern "invite thimble to the mat with ?thing")

      (Beat "tray-end" "finish-tray" dian.id
       "Dian holds her hand beside the tray while Zo points from the cloth to the page. ‘I can see both places now,’ Zo says. Ella smiles at the empty space left for her line. Thimble stays on the mat for this moment, with the cloth close by. The page is on the tray, and Ella's pencil lies beside it, ready for her to use."
       "The tray try ended with the page and pencil together."
       :after #("tray-invite")
       :pattern "finish the tray try with ?thing")

      (Beat "choose-mat" "choose-mat" zo.id
       "Zo points to the mat. ‘I still want the page there, but let's move the cloth first. Then the corner won't catch on it.’ Ella says she will keep the pencil in her hand and write a line after Thimble has had a choice. Dian nods at the patch. The page is still there; Zo's choice has not moved either the page or the cloth."
       "Zo chose the mat; the page and cloth stayed where they were."
       :after #("compare-tries")
       :group "page-choice"
       :pattern "choose the mat with ?thing")

      (Beat "place-page" "place-page" zo.id
       "Zo lifts the page from the patch and places it on the clear side of the mat, away from the cloth. They press the creased corner with a fingertip, then let go. It rises a little, but it does not catch. ‘This time I looked at the edge,’ Zo says. Ella waits with her pencil while Dian watches the space beside the mat."
       "Zo moved the page from the patch onto the mat."
       :after #("choose-mat")
       :reveal #(#(page mat))
       :pattern "place the page on the mat with ?thing")

      (Beat "patch-invite" "patch-invite" zo.id
       "Zo lifts the cloth off the mat and places it on the patch. ‘How about this, Thimble?’ The pet follows the cloth and steps onto the patch. Zo lets go and watches. Thimble noses the cloth; the page stays on the mat. Dian gives a quiet laugh. ‘Now we can see which thing moved, and where it went.’"
       "Zo moved the cloth to the patch, and Thimble followed."
       :after #("place-page")
       :reveal #(#(cloth patch) #(thimble patch))
       :pattern "invite thimble to the patch with ?thing")

      (Beat "write-line" "write-line" ella.id
       "Ella bends over the mat, holding her pencil in her left hand. She writes a short line on the page: ‘Thimble chose the cloth.’ Zo reads it aloud, then points to the crease. ‘And the page before that.’ Ella adds a small arrow toward the corner. She keeps the pencil in her hand when she stands; the page remains on the mat."
       "Ella wrote a line and an arrow while holding her pencil."
       :after #("patch-invite")
       :pattern "write the line with ?thing")

      (Beat "mat-end" "finish-mat" dian.id
       "Dian reads Ella's line from beside the mat. ‘I like the arrow,’ she says. Zo crouches by the patch and watches Thimble nose the cloth again. Ella holds her pencil, looking from the writing to the pet. A breeze lifts the page's creased corner, but the rest stays flat. Zo puts a finger near the edge, ready to catch it if it moves."
       "The mat try ended with a written page and the cloth at the patch."
       :after #("write-line")
       :pattern "finish the mat try with ?thing")

      (Beat "pencil-story" "ask-pencil" ella.id
       "‘It's my pencil,’ Ella says. ‘I brought it from the desk at home because I wanted to write outside today.’ She describes its plain brown wood and the gray trim. ‘If you want to use it, ask me first. I may want to finish a word before I lend it.’ Zo suggests writing a very long word, and Ella laughs."
       "Ella described her pencil and asked to be consulted before a loan."
       :pattern "ask ?thing about her pencil")

      (Beat "zo-wish" "ask-wish" zo.id
       "‘I want a story with a real choice in it,’ Zo says. ‘Not just a line that says Thimble went somewhere.’ They spread their hands as if showing two places. ‘If we give Thimble something to notice, we can write what happens. If nothing happens, we can write that too.’ Ella says a quiet story still needs a good first line."
       "Zo wanted to record a choice, even if nothing happened."
       :pattern "ask ?thing about the story")

      (Beat "dian-view" "ask-view" dian.id
       "Dian says she likes to watch the edge of a thing when the middle looks still. ‘A corner can catch before the rest moves.’ She holds one palm flat and curls a finger upward to show Zo what she means. Zo tries it too, then makes the finger jump. ‘That would be a very lively page,’ Dian says in her quiet voice."
       "Dian showed Zo how an edge can catch."
       :pattern "ask ?thing about the edge")

      (Beat "remember-slide" "remember-slide" zo.id
       "Zo rubs a thumb across a finger. ‘When I slid it before, I felt a little catch. I thought it was just the paving.’ They look toward Ella. ‘You were right to ask us to watch.’ Ella smiles. ‘You tried it, so now we know what happened that time.’ Zo says they would like to notice the corner sooner next time."
       "Zo remembered the catch during the first slide."
       :after #("pet-choice")
       :pattern "remember the slide with ?thing")

      (Beat "remember-choice" "remember-choice" dian.id
       "‘I saw Thimble go to the corner before the page fell,’ Dian says. ‘I didn't see the pet decide why.’ Zo tries to copy the little movement with a finger and makes Ella laugh. Dian says the sound of the page and the moving corner both caught her own attention. She cannot tell which part interested Thimble."
       "Dian separated what she saw from what she could not know."
       :after #("pet-choice")
       :pattern "recall thimbles choice with ?thing")

      (Beat "ask-two-places" "ask-places" ella.id
       "Ella holds two fingers apart. ‘A tray gives the page a place above the mat. The mat gives it a low place, but the cloth can catch the corner if they touch.’ Zo puts a finger between hers. ‘And the patch can hold the cloth.’ Ella agrees. ‘We can change one or two things and see what happens, not what must happen.’"
       "Ella described the two places without predicting Thimble's choice."
       :after #("compare-tries")
       :pattern "ask ?thing about the two places"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {ella.id street.id dian.id street.id zo.id street.id}
    :props {pencil.id ella.id
            page patch
            patch street.id
            mat street.id
            tray street.id
            cloth mat
            thimble street.id}
    :local {page (Entity "feature" "the page" #("page")
                   "A light page with room for a short line.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the mat.")
            mat (Entity "feature" "the small mat" #("mat")
                  "A small mat on the paving.")
            tray (Entity "feature" "the low tray" #("tray")
                   "A low tray with a flat space for a page and a pencil.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A small piece of soft cloth.")
            thimble (Entity "feature" "Thimble" #("thimble")
                      "The family's pet, alert to the things nearby.")}
    :details {pencil.id "Ella's small brown wooden pencil has gray trim."}
    :aliases {ella.id #("ella") dian.id #("dian") zo.id #("zo")
              pencil.id #("pencil")}
    :fixtures [pencil.id page patch mat tray cloth thimble]
    :open-holders {patch "on" mat "on" tray "on"}
    :answers {"where is the page" page-place
              "where is ellas pencil" pencil-place
              "where is thimble" thimble-place
              "where is the cloth" cloth-place
              "what happened in the first try" first-try
              "what is the next plan" next-plan
              "what is written on the page" line-state}
    :village v))

(setv page-question #("where is the page")
      pencil-question #("where is ellas pencil")
      pet-question #("where is thimble")
      cloth-question #("where is the cloth")
      common (+ #("suggest a quick return to ella"
                  "what happened in the first try")
                page-question
                #("slide the page with zo")
                page-question
                #("what happened in the first try"
                  "watch the choice with dian")
                page-question
                #("what happened in the first try"
                  "trace the crease with zo"
                  "compare the next try with ella"
                  "what is the next plan")))

(setv walkthroughs
  {"tray-end"
   (+ common
      #("choose the tray with zo"
        "what is the next plan")
      page-question
      #("lift the page with zo")
      page-question
      pencil-question
      #("set the pencil beside the page with ella")
      pencil-question
      pet-question
      #("invite thimble to the mat with zo")
      pet-question
      #("what is written on the page"
        "finish the tray try with dian"))

   "mat-end"
   (+ common
      #("choose the mat with zo"
        "what is the next plan")
      page-question
      #("place the page on the mat with zo")
      page-question
      cloth-question
      pet-question
      #("invite thimble to the patch with zo")
      cloth-question
      pet-question
      pencil-question
      #("what is written on the page"
        "write the line with ella")
      pencil-question
      #("what is written on the page"
        "finish the mat try with dian"))})

(setv optional-common
  (+ #("suggest a quick return to ella"
       "ask ella about her pencil"
       "ask zo about the story"
       "ask dian about the edge")
     page-question
     #("slide the page with zo")
     page-question
     #("watch the choice with dian")
     page-question
     #("remember the slide with zo"
       "recall thimbles choice with dian"
       "trace the crease with zo"
       "compare the next try with ella"
       "ask ella about the two places")))

(setv optional-walkthroughs
  {"tray-end"
   (+ optional-common
      #("choose the tray with zo")
      page-question
      #("lift the page with zo")
      page-question
      pencil-question
      #("set the pencil beside the page with ella")
      pencil-question
      pet-question
      #("invite thimble to the mat with zo")
      pet-question
      #("finish the tray try with dian"))

   "mat-end"
   (+ optional-common
      #("choose the mat with zo")
      page-question
      #("place the page on the mat with zo")
      page-question
      cloth-question
      pet-question
      #("invite thimble to the patch with zo")
      cloth-question
      pet-question
      #("write the line with ella"
        "what is written on the page"
        "finish the mat try with dian"))})

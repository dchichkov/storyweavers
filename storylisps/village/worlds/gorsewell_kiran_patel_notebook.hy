"An early welcome, a late Lou, and a strip across Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "kiran-patel-notebook")
      kiran (v.fact "kiran-patel")
      usha (v.fact "usha-patel")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps"))

(assert (= (notebook.one "owner") kiran.id))
(assert (= (notebook.attribute "base") "paper"))
(assert (notebook.allowed? "shift" kiran.id))
(assert (and (= (get kiran.fields "pronouns") "they")
             (= (get usha.fields "pronouns") "she")
             (= (get lou.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (get home.fields "access") "family")
             (in "haw-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("kiran-patel-notebook" "kiran-patel" "usha-patel"
                     "lou-hart" "gorsewell-23-well-steps" "well-steps")
      bend "lou-welcome-bend"
      strip "lou-welcome-strip"
      patch "lou-welcome-patch"
      crate "lou-welcome-crate"
      rail "lou-welcome-rail"
      card "lou-welcome-card")

(defn notebook-place [w]
  (at-item w notebook.id))

(defn strip-place [w]
  (at-item w strip))

(defn path-state [w]
  (cond
    (in "clear-path" w.story)
      "Kiran lifted the strip from the path. The patch is clear again."
    (in "try-strip" w.story)
      "The strip is across the test patch. It narrows the walking space."
    True
      "The strip has not been laid across the path."))

(defn welcome-state [w]
  (cond
    (in "crate-end" w.story)
      "Lou has read the welcome on the crate. The strip remains there."
    (in "rail-end" w.story)
      "Lou has read the welcome on the rail. The strip remains there."
    (in "lay-on-crate" w.story)
      "The strip is on the crate; Lou has not yet finished reading it."
    (in "lay-on-rail" w.story)
      "The strip is on the rail; Lou has not yet finished reading it."
    (in "choose-crate" w.story)
      "Lou chose the crate. Kiran still has the strip."
    (in "choose-rail" w.story)
      "Lou chose the rail. Kiran still has the strip."
    (in "arrival" w.story)
      "Lou has arrived before the welcome was ready."
    True
      "Kiran and Usha are preparing a surprise for Lou."))

(defn notebook-state [w]
  (cond
    (in "plans" w.story)
      "Kiran has the notebook and has noted Lou's preference for a quiet welcome."
    (in "bring-book" w.story)
      "Kiran brought their notebook outside. They have not yet noted Lou's preference."
    True
      "Kiran's notebook is kept at home; they have not brought it outside."))

(defn lou-state [w]
  (cond
    (in "arrival" w.story)
      "Lou arrived late and asked for a welcome without a shout. They also want room to pass."
    True
      "Lou is expected, but has not arrived at the welcome yet."))

(setv story-type
  (connected-story
    "Lou Before the Welcome"
    street.id
    "A long paper strip snaps in Kiran's hands on Well Steps. It says WELCOME, but one end has come loose before the surprise for Lou is ready. Usha catches it against her sleeve. A crate and a short rail stand to one side of the paved path. Lou is late; Kiran keeps looking toward the bend."
    "Help Kiran and Usha welcome Lou without leaving the strip across the public path."
    {"crate-end" #("welcome-on-crate"
                   "The strip stays on the crate, and Lou can read it from beside the path.")
     "rail-end" #("welcome-on-rail"
                  "The strip stays on the rail, and Lou can read it from beside the path.")}
    #(
      (Beat "idea" "suggest-line" kiran.id
        "You suggest stretching the strip across the path, so Lou will see the welcome at once. Kiran's quick smile returns. ‘That would be hard to miss!’ They hold up both ends and try to picture the letters between them. Usha looks from the paper to the open walking space. The strip is still in Kiran's hands."
        "The visitor suggested a line across the path."
        :pattern "suggest a line across to ?thing")

      (Beat "objection" "hear-objection" usha.id
        "‘I don't like that place,’ Usha says, in her low voice. ‘Someone coming round the bend would have to stop for our paper.’ Kiran frowns. ‘But it would be a good surprise.’ Usha agrees that the welcome should be easy to see. She points at the space between the crate and the rail, then leaves the decision open for a closer look."
        "Usha spoke against a welcome across the walking space."
        :after #("idea")
        :pattern "hear the objection from ?thing")

      (Beat "bring-book" "bring-notebook" kiran.id
        "Kiran remembers their notebook and goes to fetch it from home. They come back with the brown book in one hand and the strip in the other. ‘I want to remember what Lou likes, not just what we like,’ they say. The notebook has a gray trim and a plain cover. Kiran keeps hold of it while Usha makes room."
        "Kiran brought their own notebook outside."
        :after #("objection")
        :reveal #(#(notebook.id kiran.id))
        :pattern "ask ?thing to bring the notebook")

      (Beat "try-strip" "test-line" kiran.id
        "At your suggestion, Kiran lays the strip across a patch of the path for a short test. The paper gives a dry rustle against the paving. ‘See? The letters are big enough,’ they say. From here the whole word is clear, but the two ends reach farther across the path than Kiran had guessed. The notebook stays in their hand."
        "Kiran laid the strip across the test patch."
        :after #("bring-book")
        :reveal #(#(strip patch))
        :pattern "test the line with ?thing")

      (Beat "notice-block" "notice-narrowing" usha.id
        "Usha walks toward the test patch and stops short. To get past the paper she would have to step right to the edge. Kiran looks down, then back at the bend. ‘Oh. I only looked at the letters.’ Usha does not pull the strip away; she waits while Kiran sees the problem on their own. A faint step sounds beyond the bend."
        "The test showed that the strip made the walking space narrower."
        :after #("try-strip")
        :pattern "notice the narrow space with ?thing")

      (Beat "arrival" "greet-arrival" usha.id
        "Lou comes round the bend before anyone can finish the surprise. ‘Am I too late?’ they ask. Usha laughs. ‘You're just in time to see us thinking.’ Lou spots the paper and stops beside her. ‘I'd really like a welcome, but please don't shout. And I'd rather not make anyone walk around it.’ Kiran's face warms; the plan has changed."
        "Lou arrived and asked for a quiet welcome with room to pass."
        :after #("notice-block")
        :reveal #(#(lou.id street.id))
        :pattern "greet the arrival with ?thing")

      (Beat "clear-path" "lift-test" kiran.id
        "You ask Kiran to lift the paper. They gather both ends without tearing it and hold the strip against their coat. The patch of paving is clear again. Lou steps across the place where the paper was and gives Kiran a small smile. ‘I can wait while you find another spot,’ they say. Usha keeps the notebook from slipping as Kiran changes grip."
        "Kiran lifted the strip from the path and holds it."
        :after #("arrival")
        :reveal #(#(strip kiran.id))
        :pattern "ask ?thing to lift the strip")

      (Beat "plans" "weigh-places" lou.id
        "Lou stands beside the crate and looks toward the short rail. ‘Either of those would let me read it without standing in the way,’ they say. Kiran opens their notebook in one hand and notes Lou's wish for a quiet welcome. Usha likes the crate because it is low; Kiran likes the rail because the letters could face the bend. Lou is invited to choose."
        "Kiran noted Lou's wish; Lou considered two places."
        :after #("clear-path")
        :pattern "weigh the two places with ?thing")

      (Beat "choose-crate" "choose-crate-place" lou.id
        "Lou points to the crate. ‘Low is good. I can come close to read it, and the paper won't wave at everybody coming round the bend.’ Kiran nods, though they had liked the rail. Usha turns toward the crate without touching the strip. Kiran still holds the paper; choosing a place has not put it there."
        "Lou chose the crate while Kiran still held the strip."
        :after #("plans") :group "welcome-place"
        :pattern "choose the crate with ?thing")

      (Beat "lay-on-crate" "spread-on-crate" kiran.id
        "You hold one end while Kiran spreads the strip across the top of the crate. They let go only when the letters lie flat enough to read. The paper no longer rests in Kiran's hands, and the walking patch stays clear. ‘It looks like a very long label,’ Kiran says. Lou bends closer with a smile, but hasn't read the whole word yet."
        "The visitor and Kiran placed the strip on the crate."
        :after #("choose-crate")
        :reveal #(#(strip crate))
        :pattern "spread the welcome with ?thing")

      (Beat "smooth-crate" "smooth-paper" strip
        "You smooth the curled end of the strip with your palm. It stays on the crate, and the last letters come into view. Kiran watches closely. ‘I thought the end would fold over again,’ they say. Lou comes alongside rather than into the path. Usha taps the crate beside the paper and tells them she likes the little space it makes for a reader."
        "The visitor smoothed the strip on the crate."
        :after #("lay-on-crate")
        :pattern "smooth the end of ?thing")

      (Beat "crate-end" "read-crate-welcome" lou.id
        "Lou reads the word, softly but all the way through. ‘Welcome. That's for me, then.’ Kiran gives a little bow, and Usha answers with a smile instead of the shout she had been saving. Lou puts a hand beside the paper, not on it. The strip stays spread on the crate while the three of them make room for you beside them."
        "Lou read the welcome on the crate."
        :after #("smooth-crate")
        :pattern "read beside the crate with ?thing")

      (Beat "choose-rail" "choose-rail-place" lou.id
        "Lou points to the rail. ‘I like seeing the letters as I come up, even if I know about them now.’ Kiran grins at Usha. Usha tests the space beside the rail with a step and says it leaves the path open. Kiran still holds the strip; nobody has hung or moved it yet."
        "Lou chose the rail while Kiran still held the strip."
        :after #("plans") :group "welcome-place"
        :pattern "choose the rail with ?thing")

      (Beat "lay-on-rail" "drape-on-rail" kiran.id
        "You hold one end while Kiran hangs the strip over the short rail. They let the paper settle with the letters facing the bend. The strip is no longer in their hands, and no part of it lies on the test patch. ‘The W is upside down from this side,’ Kiran says, moving around for a better look. Lou waits to see the other side."
        "The visitor and Kiran placed the strip on the rail."
        :after #("choose-rail")
        :reveal #(#(strip rail))
        :pattern "drape the welcome with ?thing")

      (Beat "straighten-rail" "straighten-letters" strip
        "You ease the folded paper along the rail until the letters face the bend without the paper gathering in folds. Kiran checks from beside you. ‘There! Now the last bit isn't hiding.’ Lou takes a few steps back and returns at an easy pace. They can see the word from the bend side, while the paved walking space remains open."
        "The visitor made the strip straight on the rail."
        :after #("lay-on-rail")
        :pattern "straighten the letters on ?thing")

      (Beat "rail-end" "read-rail-welcome" lou.id
        "Lou reads the word from the bend side of the rail. ‘Welcome. I like finding it this way, even after seeing the work.’ Kiran gives them a pleased, quick bow. Usha offers her quiet greeting, and Lou answers just as quietly. The paper stays on the rail, its letters facing the way Lou came."
        "Lou read the welcome on the rail."
        :after #("straighten-rail")
        :pattern "read beside the rail with ?thing")

      (Beat "book-detail" "hear-book-purpose" kiran.id
        "Kiran runs a thumb along the rounded edge of the notebook. ‘I use it to remember things, but I don't want to write what Lou likes until I've actually heard them say it.’ They smile at the plain cover. ‘A page can wait for the right words.’ The book is theirs, and they keep it in their own hand throughout the conversation."
        "Kiran explained why they wanted to hear Lou before writing."
        :after #("bring-book")
        :pattern "hear about the notebook from ?thing")

      (Beat "late-detail" "hear-late-story" lou.id
        "Lou rubs their hands together and gives an uncomfortable laugh. ‘I thought I had more time. Then I saw the paper before I saw either of you.’ They ask whether Kiran was disappointed that the surprise came early. Kiran shakes their head. ‘Only a little. Now you can tell us what sort of welcome you want, instead of us guessing.’"
        "Lou and Kiran spoke about Lou finding the paper early."
        :after #("arrival")
        :pattern "hear about being late from ?thing")

      (Beat "idea-detail" "recall-first-idea" usha.id
        "Usha remembers your first idea and holds her hands apart to show the width she had pictured. ‘It would have looked fine from the front,’ she says. ‘I was thinking about someone coming from the side.’ She gives you a warm look. ‘Kiran wanted to see on their own. I'm glad we had a chance to try it together.’"
        "Usha described why she questioned the first idea."
        :after #("objection")
        :pattern "recall the first idea with ?thing")

      (Beat "test-detail" "recall-test" kiran.id
        "Kiran remembers looking first at the large letters and only afterward at the edge of the path. ‘I thought a thin strip couldn't take much room,’ they say. ‘Then Usha tried to walk past it.’ They hold their fingers a little way apart. ‘The paper wasn't wide, but it reached right across where someone wanted to step.’"
        "Kiran described what the test showed them."
        :after #("notice-block")
        :pattern "recall the test with ?thing")

      (Beat "make-card" "make-small-card" kiran.id
        "Kiran finds a small card and writes a short welcome on it, with Lou's name in careful letters. You hold the card steady on the crate while they finish. ‘This one is for close up,’ Kiran says. Lou reads it and smiles. The card stays on the crate; it is separate from the long strip and doesn't cover the walking patch."
        "Kiran made a small welcome card on the crate."
        :after #("clear-path")
        :reveal #(#(card crate))
        :pattern "make a small card with ?thing")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {kiran.id street.id usha.id street.id lou.id bend}
    :props {notebook.id home.id
            bend street.id strip kiran.id patch street.id
            crate street.id rail street.id card None}
    :local {bend (Entity "feature" "the far bend" #("bend")
                   "The bend hides the view farther along the street.")
            strip (Entity "feature" "the welcome strip" #("strip" "paper strip")
                    "A long paper strip with large welcome letters.")
            patch (Entity "feature" "the test patch" #("patch")
                    "A patch of paving on the public path.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low wooden crate set beside the walking space.")
            rail (Entity "feature" "the short rail" #("rail")
                   "A short rail beside the walking space.")
            card (Entity "feature" "the small welcome card" #("card")
                   "A small card with a welcome for Lou.")}
    :fixtures [notebook.id bend strip patch crate rail card]
    :open-holders {patch "on" crate "on" rail "on"}
    :aliases {kiran.id #("kiran") usha.id #("usha") lou.id #("lou")
              notebook.id #("notebook" "kirans notebook")}
    :answers {"where is kirans notebook" notebook-place
              "where is the welcome strip" strip-place
              "what happened on the path" path-state
              "what is the welcome plan" welcome-state
              "what has kiran written" notebook-state
              "what does lou want" lou-state}
    :village v))

(setv common
  #("suggest a line across to kiran"
    "hear the objection from usha"
    "where is kirans notebook"
    "ask kiran to bring the notebook"
    "where is kirans notebook"
    "where is the welcome strip"
    "test the line with kiran"
    "where is the welcome strip"
    "notice the narrow space with usha"
    "greet the arrival with usha"
    "where is the welcome strip"
    "ask kiran to lift the strip"
    "where is the welcome strip"
    "weigh the two places with lou"))

(setv crate-route
  #("choose the crate with lou"
    "where is the welcome strip"
    "spread the welcome with kiran"
    "where is the welcome strip"
    "smooth the end of strip"
    "read beside the crate with lou"))

(setv rail-route
  #("choose the rail with lou"
    "where is the welcome strip"
    "drape the welcome with kiran"
    "where is the welcome strip"
    "straighten the letters on strip"
    "read beside the rail with lou"))

(setv walkthroughs
  {"crate-end" (+ common crate-route)
   "rail-end" (+ common rail-route)})

(setv optional-walkthroughs
  {"crate-end" (+ common
                  #("hear about the notebook from kiran"
                    "hear about being late from lou"
                    "recall the first idea with usha"
                    "recall the test with kiran"
                    "make a small card with kiran")
                  crate-route)
   "rail-end" (+ common
                 #("hear about the notebook from kiran"
                   "hear about being late from lou"
                   "recall the first idea with usha"
                   "recall the test with kiran"
                   "make a small card with kiran")
                 rail-route)})

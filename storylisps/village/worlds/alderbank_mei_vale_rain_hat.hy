"Mei and Kit make a place for an unexpected sound."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "mei-vale-rain-hat")
      mei (v.fact "mei-vale")
      kit (v.fact "kit-vale")
      nora (v.fact "nora-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      close (v.fact "alder-close")
      page "mei-flap-page"
      rail "mei-flap-rail"
      patch "mei-flap-patch"
      board "mei-flap-board"
      strip "mei-flap-strip")

(assert (and (= (hat.one "owner") mei.id)
             (hat.allowed? "shift" mei.id)
             (= (hat.attribute "base") "nylon")))
(assert (= #((get mei.fields "pronouns") (get kit.fields "pronouns")
             (get nora.fields "pronouns")) #("she" "he" "she")))
(assert (= (get home.fields "access") "family"))
(assert (in close.id (lane.targets "joins")))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("mei-vale-rain-hat" "mei-vale" "kit-vale" "nora-vale"
                     "four-wren-lane" "wren-lane" "alder-close"))

(defn page-place [w] (at-item w page))
(defn hat-place [w] (at-item w hat.id))
(defn strip-place [w] (at-item w strip))

(defn page-history [w]
  (cond
    (in "lay-page" w.story)
      "You lifted the page from the ground onto the flat board. It is there now."
    (in "raise-page" w.story)
      "You lifted the page from the ground back onto the rail. It is there now."
    (in "fumble" w.story)
      "Your hand missed the moving edge, and the page fell onto the patch. It is there now."
    True
      "The page is on the rail. Its loose edge has been flapping against the wood."))

(defn mei-plan [w]
  (cond
    (in "settle-cap" w.story)
      "Mei set her cap on the page herself. She wants Kit to have a quiet place to begin."
    (in "choose-cap" w.story)
      "Mei chose to use her cap as a light weight. She has not yet set it on the page."
    (in "choose-flutter" w.story)
      "Mei chose to let Kit use a separate sound. She has not set her cap on the page."
    True
      "Mei wants her first line to be heard. She is not yet sure what to do with the flap."))

(defn kit-plan [w]
  (cond
    (in "place-strip" w.story)
      (+ "Kit tried a flap with the strip and heard how it could introduce his line. "
         (strip-place w))
    (in "try-strip" w.story)
      (+ "Kit has heard the strip make a flap. He wants a place for it between lines. "
         (strip-place w))
    (in "lend-strip" w.story)
      (+ "Kit offered you a paper strip for trying the sound. " (strip-place w))
    (in "choose-flutter" w.story)
      "Kit wants to keep a flap as a cue, with the page resting somewhere else."
    (in "choose-cap" w.story)
      "Kit agreed to try his line without the flap."
    True
      "Kit heard two flaps where he expected a pause. He wants to try listening to them."))

(defn nora-memory [w]
  (cond
    (in "cap-reading" w.story)
      "Nora heard Kit begin after a quiet pause. Before that, she heard the page flap twice."
    (in "try-strip" w.story)
      "Nora heard the paper strip make a flap. Before that, she heard the page flap twice."
    (in "hear-gap" w.story)
      "Nora heard the page flap twice across Kit's pause. She has not yet heard either new version."
    True
      "Nora has heard the page flap. Kit has not yet shown you where he heard it in the lines."))

(setv story-type
  (connected-story
    "Mei and the Two Flaps"
    lane.id
    "Flap, flap! A loose page hits the low wooden rail on Wren Lane just as Kit opens his mouth. He stops, then laughs. Mei does not: she has been trying to say her first line quietly enough for it to sound like a secret. Nora is their audience. Mei brought her red rain hat from home, and a flat board rests nearby. The three of them want another try."
    "Help Mei and Kit make a place for the interruption in their rehearsal."
    {"cap-end" #("quiet-beginning" "Mei's cap rests on the page, and Kit begins after a quiet pause.")
     "flutter-end" #("flap-beginning" "The page rests on the board; Kit has a separate flap for his cue.")}
    #(
      (Beat "hear-gap" "hear-gap" kit.id
        "Kit lifts two fingers. ‘It went flap, flap, right there. I was going to leave a space before “come in”.’ He says the words again and lets the space open. Nora hears the rail squeak, but the page is still for a moment. ‘I like the space,’ Kit says. ‘I don't know yet if I like what came into it.’"
        "Kit noticed where the two flaps interrupted his line."
        :pattern "hear the gap with ?thing")

      (Beat "fumble" "fumble" mei.id
        "You suggest pressing the loose corner against the rail. ‘Wait,’ Mei says. ‘The other corner will lift.’ You try anyway. The edge slides under your palm, and the page drops onto the patch below. Kit reaches out too late; his boot stops beside the paper. Mei's mouth opens, then she laughs. ‘Now we've got a different place to start.’"
        "The attempt to press the page failed; the page fell to the patch."
        :after #("hear-gap") :reveal #(#(page patch))
        :pattern "steady the page with ?thing")

      (Beat "read-page" "read-page" nora.id
        "Nora bends to read without lifting the page. ‘Come in, if you can hear me,’ she says, in a voice so low that Kit leans toward her. The next line belongs to him: ‘I heard you at the gate.’ Nora straightens. ‘I want to hear both of you, not just the page. But that sound did make me listen for what came next.’"
        "Nora read the two lines and noticed the sound made her listen."
        :after #("fumble") :pattern "read the fallen page with ?thing")

      (Beat "test-wind" "test-wind" mei.id
        "Mei holds her hand near the rail. The air is light, but the paper on the patch lifts a little at one edge. ‘It doesn't take much,’ she says. She points to the flat board and then to the rail. ‘We could give the page a different place, or I could use my cap on it. Please let me decide about my cap.’"
        "Mei noticed the light air and named two places for the page."
        :after #("fumble") :pattern "test the air with ?thing")

      (Beat "choose-cap" "choose-cap" mei.id
        "‘Let's have the quiet space,’ Mei says. She wants to put her own cap on the page once the page is back on the rail. Kit looks toward the board, then nods. ‘I'll listen for your line instead of waiting for a flap.’ Mei has not moved the cap or the page yet. She asks you to lift the page first."
        "Mei chose the cap plan; neither object has moved yet."
        :after #("read-page" "test-wind") :group "listening-choice"
        :pattern "choose the quiet space with ?thing")

      (Beat "raise-page" "raise-page" kit.id
        "You lift the page by its two corners and lay it across the rail. Kit keeps a finger near the edge until you have it flat, then takes his hand away. The end moves once. ‘That's where it was,’ he says, ‘but I won't start yet.’ Mei stands ready with her cap; she has not put it on the paper."
        "You returned the page to the rail."
        :after #("choose-cap") :reveal #(#(page rail))
        :pattern "raise the page with ?thing")

      (Beat "settle-cap" "settle-cap" mei.id
        "Mei brings out her small red nylon cap and sets it on the page herself. Its round edge rests across the loose corner. The paper makes one small movement and then stays flat in the light air. ‘It's not heavy,’ she says, ‘but it will do for this try.’ Kit watches her hands come away and takes a breath."
        "Mei placed her own cap on the page."
        :after #("raise-page") :reveal #(#(hat.id page))
        :pattern "invite the cap with ?thing")

      (Beat "cap-reading" "cap-reading" kit.id
        "Mei says, ‘Come in, if you can hear me.’ Kit waits through the space where the two flaps came before. This time there is only the soft sound of a boot on the path. ‘I heard you at the gate,’ he answers. Nora smiles, but Kit holds up a hand. ‘I nearly came in too soon. I had to listen for the end of her voice.’"
        "Kit answered Mei after a quiet pause."
        :after #("settle-cap") :pattern "try the quiet line with ?thing")

      (Beat "cap-end" "cap-end" nora.id
        "Nora asks for the first line once more. Mei says it with the same small voice, and Nora leans in rather than asking her to shout. Kit waits, watches Mei's face, and answers. The cap remains on the page on the rail. ‘I heard the end that time,’ Nora says. Mei gives her a quick smile and lets the silence stay a little longer."
        "Nora heard Mei's quiet ending; the cap remains on the page."
        :after #("cap-reading") :pattern "finish the quiet rehearsal with ?thing")

      (Beat "choose-flutter" "choose-flutter" kit.id
        "‘I want the flap,’ Kit says. ‘Not over Mei's words. Before mine.’ Mei considers the page on the patch. ‘Then it needs a place where it won't choose the time for us.’ She agrees to use the flat board for the page and try another piece of paper for the sound. Nothing has moved yet; she keeps control of her cap."
        "Kit and Mei chose a separate flap; the page is still on the patch."
        :after #("read-page" "test-wind") :group "listening-choice"
        :pattern "choose the flap cue with ?thing")

      (Beat "lay-page" "lay-page" mei.id
        "You lift the page from the patch and lay it on the flat board. Mei holds one corner while you smooth the other. The board is broad enough for the whole page, and its edge is lower than the rail. Kit reads the first few words from where he stands. ‘Good,’ he says. ‘Now the page doesn't have to make the sound too.’"
        "You moved the page from the patch to the board."
        :after #("choose-flutter") :reveal #(#(page board))
        :pattern "lay the page with ?thing")

      (Beat "lend-strip" "lend-strip" kit.id
        "Kit finds a narrow paper strip in his pocket and offers it to you. ‘Try this. I was using it to keep my place, but I can find the line on the page.’ You take the strip. It bends easily between your fingers, with a crisp little rustle. Mei looks at Kit. ‘Not on my words,’ she says. ‘After them,’ he promises."
        "Kit gave you his paper strip to try."
        :after #("lay-page") :reveal #(#(strip "pack"))
        :pattern "accept the strip from ?thing")

      (Beat "try-strip" "try-strip" kit.id
        "You flick the paper strip once. It makes a thin flap, not quite as full as the page against the rail. Kit asks for another and says his line just after it: ‘I heard you at the gate.’ Nora hears the words clearly. Mei tries her line before the flap and grins. ‘That way it sounds as if someone really is listening.’"
        "You made a flap with the strip, and Kit tried his line after it."
        :after #("lend-strip") :carry #(strip)
        :pattern "sound the strip with ?thing")

      (Beat "place-strip" "place-strip" kit.id
        "Kit points to the rail. You lay the strip across it, away from the page on the board. He can reach the strip for another flap when he wants one, while Mei can see the words without it covering them. ‘I thought the first sound had made it no good,’ he says. ‘Now I want to wait for this one.’"
        "You placed the strip on the rail as a cue."
        :after #("try-strip") :carry #(strip) :reveal #(#(strip rail))
        :pattern "rest the strip with ?thing")

      (Beat "flutter-end" "flutter-end" nora.id
        "Mei gives her line, and Nora waits. Kit makes a small flap with the strip, then answers, ‘I heard you at the gate.’ Nora turns toward him at the sound and catches every word. The page remains on the board. ‘I was listening for a voice,’ she says. ‘The flap gave me time to find whose voice came next.’"
        "Nora followed the flap to Kit's line; the page remains on the board."
        :after #("place-strip") :pattern "finish the flap rehearsal with ?thing")

      (Beat "mei-voice" "mei-voice" mei.id
        "‘I don't want to shout the first line,’ Mei says. ‘It's someone at a gate, not someone calling across the whole village.’ She puts a hand near her mouth and tries the first two words. Kit hears them when he turns toward her. Nora says the small voice makes her want to come closer, provided she knows when to listen."
        "Mei explained why she wants a quiet first line."
        :after #("fumble") :pattern "ask ?thing about the small voice")

      (Beat "kit-words" "kit-words" kit.id
        "Kit says his line twice, once very quickly and once after a long wait. The first time, his words run into Mei's. The second time, Nora begins to speak before he does. ‘Somewhere between those,’ he says. He taps two fingers against his leg. ‘The flaps were a surprise, but they showed me the space has a size.’"
        "Kit tried two different lengths for his pause."
        :after #("hear-gap") :pattern "ask ?thing about his pause")

      (Beat "nora-ear" "nora-ear" nora.id
        "‘I heard the paper before I knew what it was,’ Nora says. ‘For a moment I thought it was part of the story.’ She cups one ear and gives Kit a sideways look. ‘Then I saw your face. You were as surprised as I was.’ Kit laughs. Nora says she likes being an audience, particularly when she can tell the children what she actually heard."
        "Nora described her first surprise as a listener."
        :after #("read-page") :pattern "ask ?thing about her first surprise")

      (Beat "rail-memory" "rail-memory" mei.id
        "Mei points to the wooden rail. ‘The page was across there when we began. I thought the middle would stay flat, but I didn't watch both ends.’ She measures the space between her hands without touching anything. ‘A small edge can make a big sound against wood.’ Kit says the sound was bigger because everyone had been so quiet."
        "Mei recalled how the page first rested on the rail."
        :after #("test-wind") :pattern "ask ?thing about the rail")

      (Beat "cap-detail" "cap-detail" mei.id
        "‘My cap is light,’ Mei says. ‘At home it has a hook. I brought it out myself because I thought I might need it later.’ She traces an oval in the air. ‘The edge can lie across a corner, but I wouldn't expect it to hold a page in a strong wind.’ Nora asks whether the red will draw her attention away. Mei says, ‘You can close your eyes.’"
        "Mei described her cap and its usual hook."
        :after #("choose-cap") :pattern "ask ?thing about the red cap")

      (Beat "strip-memory" "strip-memory" kit.id
        "‘The first flap was lower,’ Kit says. He makes a broad shape with his hands, then a narrow one. ‘The strip made a smaller sound when you tried it. I could still tell where to come in.’ Nora says she heard the difference too. Mei likes that the little sound does not pretend to be a door; it is only a cue for a voice."
        "Kit compared the strip with the earlier page sound."
        :after #("try-strip") :pattern "compare the flaps with ?thing")

      (Beat "voices-together" "voices-together" nora.id
        "Nora asks Mei and Kit to speak the last two words together. Mei says them softly; Kit begins too soon and then stops himself. They try again, and this time the words meet. ‘That was better for me,’ Nora says. Kit asks, ‘Because we were louder?’ ‘Because I heard two voices,’ she replies. Mei gives the last word one more quiet try."
        "Nora listened while Mei and Kit brought two words together."
        :after #("test-wind") :pattern "join the last words with ?thing")
    )
    :rooms [lane.id close.id home.id]
    :closed [home.id]
    :cast {mei.id lane.id kit.id lane.id nora.id lane.id}
    :props {hat.id mei.id
            page rail
            rail lane.id
            patch lane.id
            board lane.id
            strip None}
    :local {page (Entity "feature" "the rehearsal page" #("page")
                   "A page with two short lines for Mei and Kit.")
            rail (Entity "feature" "the low rail" #("rail")
                   "A low wooden rail beside the public path.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of ground beside the rail.")
            board (Entity "feature" "the flat board" #("board")
                    "A flat board beside the rail, broad enough for a page.")
            strip (Entity "item" "the paper strip" #("strip")
                    "A narrow strip of paper, light enough to flap.")}
    :fixtures [hat.id page rail patch board]
    :open-holders {rail "on" patch "on" board "on" page "on"}
    :aliases {mei.id #("mei") kit.id #("kit") nora.id #("nora")
              hat.id #("hat" "rain hat" "cap")}
    :answers {"where is the page" page-place
              "where is the hat" hat-place
              "where is the strip" strip-place
              "what happened to the page" page-history
              "what does mei want" mei-plan
              "what will kit use" kit-plan
              "what did nora hear" nora-memory}
    :village v))

(setv common
  #("hear the gap with kit"
    "where is the page"
    "where is the hat"
    "steady the page with mei"
    "where is the page"
    "where is the hat"
    "read the fallen page with nora"
    "test the air with mei"))

(setv quiet-route
  #("choose the quiet space with mei"
    "where is the page"
    "where is the hat"
    "raise the page with kit"
    "where is the page"
    "where is the hat"
    "invite the cap with mei"
    "where is the page"
    "where is the hat"
    "try the quiet line with kit"
    "finish the quiet rehearsal with nora"))

(setv flap-route
  #("choose the flap cue with kit"
    "where is the page"
    "where is the hat"
    "lay the page with mei"
    "where is the page"
    "where is the hat"
    "where is the strip"
    "accept the strip from kit"
    "where is the strip"
    "sound the strip with kit"
    "where is the strip"
    "rest the strip with kit"
    "where is the strip"
    "where is the page"
    "where is the hat"
    "finish the flap rehearsal with nora"))

(setv walkthroughs
  {"cap-end" (+ common quiet-route)
   "flutter-end" (+ common flap-route)})

(setv optional-walkthroughs
  {"cap-end"
    (+ common
       #("ask mei about the small voice"
         "ask kit about his pause"
         "ask nora about her first surprise"
         "ask mei about the rail"
         "join the last words with nora"
         "go to alder close"
         "go to wren lane"
         "choose the quiet space with mei"
         "ask mei about the red cap"
         "where is the page"
         "where is the hat"
         "raise the page with kit"
         "where is the page"
         "where is the hat"
         "invite the cap with mei"
         "where is the page"
         "where is the hat"
         "try the quiet line with kit"
         "finish the quiet rehearsal with nora"))
   "flutter-end"
    (+ common
       #("ask mei about the small voice"
         "ask kit about his pause"
         "ask nora about her first surprise"
         "ask mei about the rail"
         "join the last words with nora"
         "choose the flap cue with kit"
         "where is the page"
         "where is the hat"
         "lay the page with mei"
         "where is the page"
         "where is the hat"
         "where is the strip"
         "accept the strip from kit"
         "where is the strip"
         "sound the strip with kit"
         "compare the flaps with kit"
         "where is the strip"
         "rest the strip with kit"
         "where is the strip"
         "where is the page"
         "where is the hat"
         "finish the flap rehearsal with nora"))})

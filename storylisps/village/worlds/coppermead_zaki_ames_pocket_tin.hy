"Two pocket tins and a question on Pond Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "zaki-ames-pocket-tin")
      zaki (v.fact "zaki-ames")
      june (v.fact "june-cope")
      home (v.fact "coppermead-25-pond-walk")
      road (v.fact "pond-walk")
      patch "tin-rustle-patch"
      leaves "tin-rustle-leaves"
      heap "tin-rustle-heap"
      tray "tin-rustle-tray"
      lid "tin-rustle-lid"
      paper "tin-rustle-paper"
      card "tin-rustle-card")

(assert (= (tin.attribute "base") "tin"))
(assert (= (tin.one "owner") zaki.id))
(assert (and (tin.allowed? "shift" zaki.id)
             (= (tin.attribute "loan") "ask")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get june.fields "pronouns") "she")
             (in june.id (zaki.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("zaki-ames-pocket-tin" "zaki-ames" "june-cope"
                     "coppermead-25-pond-walk" "pond-walk"))

(defn tin-place [w]
  (if (= (.get w.positions leaves) patch)
    "The tin is under the leaves on the patch by the curb."
    (at-item w tin.id)))

(defn lid-place [w] (at-item w lid))
(defn leaves-place [w] (at-item w leaves))
(defn card-place [w] (at-item w card))

(defn edge-answer [w]
  (cond
    (in "edge-test" w.story)
      "June said she expected a flat edge. The edge they tested was round; she knows her first claim didn't fit."
    (in "june-saw" w.story)
      "June expects a flat edge, but nobody has tested it yet."
    True
      "Nobody has asked June about the edge yet."))

(defn inside-answer [w]
  (cond
    (= (.get w.positions lid) patch)
      (if (in "read-paper" w.story)
        "The open tin contains a folded paper. Zaki has read his soup times on it."
        "There is a folded paper in the open tin. Nobody has read it yet.")
    (in "read-paper" w.story)
      "The lid is closed. Earlier, Zaki read soup times on the paper inside."
    True
      "The lid is closed. Nobody has looked inside."))

(defn plan-answer [w]
  (cond
    (in "return-tin" w.story)
      "Zaki has accepted the tin after reading the paper."
    (in "wait-end" w.story)
      "The tin is waiting on the tray, closed, while both have time to look for their own."
    (in "wait-card" w.story)
      "June has set a waiting card on the tray. The tin is still closed."
    (in "wait-place" w.story)
      "The closed tin is on the tray. June wants to add a card."
    (in "wait-hand" w.story)
      "June has the closed tin for a moment, before placing it on the tray."
    (in "open-lid" w.story)
      "The tin is open for the agreed test."
    (in "open-place" w.story)
      "The tin is on the tray, ready for the agreed test."
    (in "choose-open" w.story)
      "They chose to open the tin together; they haven't moved it yet."
    (in "choose-wait" w.story)
      "They chose to wait without opening the tin; they haven't moved it yet."
    (in "make-plan" w.story)
      "They have two possible plans, but haven't chosen one."
    True
      "They haven't settled on a plan."))

(setv story-type
  (connected-story
    "The Round Edge on Pond Walk"
    road.id
    "A tin clatters at the curb as Zaki and June meet on Pond Walk. A few leaves slide over it. Both reach for the same spot, then stop. June has a small tray with her and sets it down; Zaki looks from his coat to hers. ‘That might be mine,’ they say, almost together. Neither saw which coat the tin fell from."
    "Help Zaki and June test what they remember, then decide what to do with the tin."
    {"return-tin" #("tin-with-zaki" "Zaki holds the closed tin, with the paper back inside.")
     "wait-end" #("tin-on-tray" "The closed tin waits on June's tray, beside a card.")}

    #(
      (Beat "point-sound" "point-sound" zaki.id
        "You point to the leaves by the curb. Zaki stops with his hand halfway to his pocket. ‘I heard it hit, but I was looking at June,’ he says. June gives a small nod. ‘So was I. I saw something gray go down, not where it came from.’ A round bit of metal shows between two leaves."
        "Zaki and June noticed the fall without seeing which coat it came from."
        :pattern "point out the sound to ?thing")

      (Beat "brush-leaves" "brush-leaves" patch
        "You brush the leaves off the patch and onto the pavement. A gray oval tin lies where they were. Its face is plain, and the lid sits close against the rim. Zaki crouches, then keeps his hands to himself. June leans in from the other side. ‘That looks like a pocket tin,’ she says. ‘I have one too.’"
        "The leaves are off the patch, and the tin is visible."
        :after #("point-sound")
        :reveal #(#(leaves road.id))
        :pattern "brush leaves from ?thing")

      (Beat "june-saw" "june-saw" june.id
        "‘I brought my tin out today,’ June says quietly. ‘I thought this one was mine as soon as I heard it. Mine is gray. I think its edge is flat, too.’ She holds a finger straight in the air to show what she means. ‘But I didn't see it leave either pocket. I only heard the clatter.’"
        "June remembers a gray tin and expects a flat edge."
        :after #("brush-leaves")
        :pattern "ask ?thing about the fall")

      (Beat "color-claim" "color-claim" zaki.id
        "Zaki looks at the dull gray face. ‘Mine is gray as well. I had it on the shelf at home, and I brought it out today.’ He smiles, then sees June watching. ‘I was about to say that settles it. It doesn't, does it?’ He points to the plain face. There is no name or picture to read there."
        "Zaki recognizes the color, which both expected."
        :after #("june-saw")
        :pattern "compare the color with ?thing")

      (Beat "edge-test" "edge-test" june.id
        "You point along the edge without lifting the tin. June bends close. The edge is round, not flat. She holds up her straight finger again and then curls it. ‘I was sure,’ she says. ‘I was wrong about that bit.’ She doesn't know whether she remembered her own tin badly or saw someone else's here."
        "The round edge does not fit June's first description."
        :after #("color-claim")
        :pattern "test the edge with ?thing")

      (Beat "color-question" "color-question" zaki.id
        "‘And gray doesn't prove it's mine,’ Zaki says. He rubs his thumb against his coat pocket. ‘I want to get on, but I don't want to carry June's tin away by mistake.’ June gives him a quick smile. ‘I nearly did the same to you.’ The tin stays on the patch while they consider another test."
        "Zaki accepts that color alone cannot settle the claim."
        :after #("edge-test")
        :pattern "question the color with ?thing")

      (Beat "make-plan" "make-plan" june.id
        "June suggests naming what each expects inside before anyone opens it. Zaki says he folded a paper of soup times into his tin. June remembers a small screw wrapped in paper. ‘If this is mine, you may open it with me here,’ she says. Zaki gives the same permission if it's his. They could also leave it closed and wait."
        "Both gave permission for a shared test, or for the closed tin to wait."
        :after #("color-question")
        :pattern "plan a test with ?thing")

      (Beat "choose-open" "choose-open" zaki.id
        "You suggest opening the tin together. Zaki looks at June before he answers. ‘All right. Put it on the tray so we can both see, then lift the lid.’ June agrees; neither expects the paper alone to be magic proof, but each wants to see what is there. The tin is still on the patch."
        "They chose the shared test without moving the tin."
        :after #("make-plan") :group "tin-plan"
        :pattern "choose to open it with ?thing")

      (Beat "open-place" "open-place" zaki.id
        "With their agreement, you lift the light tin from the patch and set it on June's tray. It makes a soft metal sound. Zaki holds the tray steady by one corner; June watches the lid. ‘Now we can both see,’ he says. The tin remains closed, and the leaves you brushed away are no longer over it."
        "The visitor moved the closed tin onto the tray for the test."
        :after #("choose-open")
        :reveal #(#(tin.id tray))
        :pattern "slide the tin onto the tray with ?thing")

      (Beat "open-lid" "open-lid" zaki.id
        "You lift the lid and set it on the patch by the curb. Inside the tin is one folded piece of paper. June looks for the small screw she remembered, but none is visible. ‘We haven't unfolded it,’ Zaki says. He waits until June nods before reaching toward the paper. The open tin stays on the tray."
        "The lid is on the patch and folded paper is visible in the tin."
        :after #("open-place")
        :reveal #(#(lid patch))
        :pattern "lift the lid with ?thing")

      (Beat "read-paper" "read-paper" zaki.id
        "Zaki unfolds the paper over the open tin. ‘Soup at twelve, bread at one,’ he reads, and laughs. ‘I wrote that for myself before work.’ June points to the empty fold. ‘No screw. I may have left my tin somewhere else.’ Zaki folds the paper again and leaves it inside. June is ready for him to take this tin."
        "Zaki recognized his soup times; June found no screw in the fold."
        :after #("open-lid")
        :pattern "read the paper with ?thing")

      (Beat "return-tin" "return-tin" zaki.id
        "You fetch the lid from the patch and close the tin. Then you hand it to Zaki. He feels the rim with his thumb and slips the tin into his hand rather than hurrying off with the tray. ‘I'll look for yours with you,’ he tells June. She picks up one corner of the tray. ‘Let's start where I came from.’"
        "The visitor closed the tin and handed it to Zaki."
        :after #("read-paper")
        :reveal #(#(lid tin.id) #(tin.id zaki.id))
        :pattern "close the tin with ?thing")

      (Beat "choose-wait" "choose-wait" june.id
        "You suggest waiting instead of opening the tin. June's shoulders come down. ‘I like that. We can each look for our own before anyone reads a scrap of paper.’ Zaki would rather know now, but agrees to give it time. June offers to hold the tin briefly while you make room on her tray. It hasn't moved yet."
        "They chose to wait without moving or opening the tin."
        :after #("make-plan") :group "tin-plan"
        :pattern "choose to wait with ?thing")

      (Beat "wait-hand" "wait-hand" june.id
        "You pick up the closed tin and hand it to June, as they agreed. She holds it in both hands, away from her coat pocket. Zaki clears a little space on the tray with his sleeve. ‘I still want an answer,’ he says. ‘I know,’ June replies. ‘This gives us time to find one without opening it yet.’"
        "The visitor handed the closed tin to June."
        :after #("choose-wait")
        :reveal #(#(tin.id june.id))
        :pattern "hand the tin to ?thing")

      (Beat "wait-place" "wait-place" june.id
        "June sets the closed tin in the middle of her tray. Its gray lid is visible again. You turn the tray so neither coat can brush it as they stand up. ‘It isn't in either pocket now,’ June says. Zaki nods, though he takes another look at the tin. The paper inside remains unread."
        "June placed the closed tin on the tray."
        :after #("wait-hand")
        :reveal #(#(tin.id tray))
        :pattern "settle the tin on the tray with ?thing")

      (Beat "wait-card" "wait-card" june.id
        "June takes a small card from her satchel and writes ‘tin waiting’ on it. She sets it on the tray beside the tin, not over the lid. ‘That says what we're doing, not whose it is,’ she says. Zaki reads the card and adds nothing. The two objects sit side by side, where both can see them."
        "June put a waiting card beside the tin."
        :after #("wait-place")
        :reveal #(#(card tray))
        :pattern "write a waiting card with ?thing")

      (Beat "wait-end" "wait-end" zaki.id
        "Zaki looks at the card, then at June. ‘I'll check my shelf and my coat again. You can look for your tin too.’ June agrees to stay with the tray for now. The answer will take longer, and Zaki gives the lid one last look. But neither has had to show the other what was inside."
        "The closed tin remains visible on the tray while they arrange to check."
        :after #("wait-card")
        :pattern "leave the tin waiting with ?thing")

      (Beat "gather-leaves" "gather-leaves" june.id
        "You and June gather the leaves from the pavement into a little pile beside the curb. She catches one that tries to slide away under her boot. ‘There,’ she says. The patch where the tin fell is clear of leaves. June brushes her hands together and looks back toward Zaki rather than claiming the tin again."
        "The visitor and June gathered the loose leaves beside the curb."
        :after #("brush-leaves")
        :reveal #(#(leaves heap))
        :pattern "gather the leaves with ?thing")

      (Beat "june-tin" "june-tin" june.id
        "‘I do have a pocket tin,’ June says. ‘I brought it out today, and I thought I knew its edge.’ She makes a small shape with her hands. ‘I use it for little things that can get lost in a big pocket. A clatter on the ground makes me think of it at once, even before I can see what fell.’"
        "June explained why the sound made her think of her own tin."
        :after #("brush-leaves")
        :pattern "ask ?thing about her own tin")

      (Beat "zaki-shelf" "zaki-shelf" zaki.id
        "Zaki points back along Pond Walk. ‘My tin was on the shelf at home. I brought it out with me today.’ He pats his coat and smiles at the sound of his own hand. ‘I use a pocket when I want both hands free. That doesn't tell me which pocket the tin on the ground came from.’"
        "Zaki described bringing his tin from the shelf."
        :after #("brush-leaves")
        :pattern "ask ?thing about the shelf")

      (Beat "june-sound" "june-sound" june.id
        "June taps a finger on the side of her tray. ‘The sound was a little like that, only shorter. I looked down after it hit.’ She glances toward the curb. ‘I can't go back and see which coat it came from. I can tell you what I heard, though.’ Her voice is quiet, but Zaki leans in to catch it."
        "June separated the sound she heard from what she did not see."
        :after #("brush-leaves")
        :pattern "ask ?thing about the sound")
    )

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {zaki.id road.id june.id road.id}
    :props {tin.id patch
            patch road.id
            leaves patch
            heap road.id
            tray road.id
            lid tin.id
            paper tin.id
            card None}
    :local {
      patch (Entity "feature" "the curb patch" #("patch" "curb patch")
              "A small patch by the curb.")
      leaves (Entity "feature" "the leaves" #("leaves")
               "A few dry leaves from beside the curb.")
      heap (Entity "feature" "the leaf heap" #("heap" "leaf heap")
             "A place beside the curb for the gathered leaves.")
      tray (Entity "feature" "June's tray" #("tray")
             "A small tray with room for a tin and a card.")
      lid (Entity "feature" "the tin lid" #("lid" "tin lid")
            "A plain gray lid.")
      paper (Entity "feature" "the folded paper" #("paper" "folded paper")
              "A small piece of paper, folded to fit.")
      card (Entity "feature" "the waiting card" #("card" "waiting card")
             "A small card with the words tin waiting.")}
    :details {tin.id "A light, oval, dull gray tin with a plain face and a round edge."
              road.id "Pond Walk curves past the curb. The pavement is dry, and a few leaves lie near the edge."
              home.id "25 Pond Walk stands behind its front path."}
    :aliases {zaki.id #("zaki")
              june.id #("june")
              tin.id #("tin" "pocket tin")}
    :fixtures [tin.id patch leaves heap tray lid paper card]
    :open-holders {patch "on" heap "on" tray "on" tin.id "in"}
    :holder-covers {patch leaves tin.id lid}
    :answers {
      "where is the tin" tin-place
      "where is the lid" lid-place
      "where are the leaves" leaves-place
      "where is the card" card-place
      "what did the edge test show" edge-answer
      "what is inside the tin" inside-answer
      "what is the plan" plan-answer}
    :village v))

(setv common
  #("point out the sound to zaki"
    "where is the tin"
    "brush leaves from patch"
    "where is the tin"
    "ask june about the fall"
    "compare the color with zaki"
    "test the edge with june"
    "question the color with zaki"
    "plan a test with june"))

(setv open-steps
  #("choose to open it with zaki"
    "where is the tin"
    "slide the tin onto the tray with zaki"
    "where is the tin"
    "where is the lid"
    "lift the lid with zaki"
    "where is the lid"
    "read the paper with zaki"
    "where is the tin"
    "close the tin with zaki"))

(setv wait-steps
  #("choose to wait with june"
    "where is the tin"
    "hand the tin to june"
    "where is the tin"
    "settle the tin on the tray with june"
    "where is the tin"
    "where is the card"
    "write a waiting card with june"
    "where is the card"
    "leave the tin waiting with zaki"))

(setv walkthroughs {
  "return-tin" (+ common open-steps)
  "wait-end" (+ common wait-steps)})

(setv optional-walkthroughs {
  "return-tin"
    (+ common
       #("where are the leaves"
         "gather the leaves with june"
         "where are the leaves"
         "ask june about her own tin"
         "ask zaki about the shelf"
         "ask june about the sound"
         "what did the edge test show")
       open-steps)
  "wait-end"
    (+ common
       #("ask june about her own tin"
         "ask zaki about the shelf"
         "ask june about the sound"
         "gather the leaves with june"
         "what is the plan")
       wait-steps)})

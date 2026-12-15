"Rin's Rope and Lise's Rolling Bowl."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rope (v.fact "rin-dan-jump-rope")
      rin (v.fact "rin-dan")
      moss (v.fact "moss-dan")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill"))

(assert (and (= (rope.one "owner") rin.id)
             (rope.allowed? "lend" rin.id)
             (rope.allowed? "shift" rin.id)))
(assert (= (rope.attribute "base") "cotton"))
(assert (and (= (get rin.fields "pronouns") "they")
             (= (get moss.fields "pronouns") "they")
             (= (get lise.fields "pronouns") "she")))
(assert (= (street.attribute "access") "open"))
(assert (and (= (home.one "street") street.id)
             (= (get home.fields "access") "family")
             (in moss.id (lise.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("rin-dan-jump-rope" "rin-dan" "moss-dan"
                     "lise-clay" "maplefold-23-red-sill" "red-sill")
      bowl "rin-bowl-round-bowl"
      mat "rin-bowl-cloth"
      board "rin-bowl-board"
      shelf "rin-bowl-low-shelf")

(defn bowl-place [w]
  (at-item w bowl))

(defn rope-place [w]
  (at-item w rope.id))

(defn bowl-plan [w]
  (cond
    (in "cradle-settle" w.story)
      "The bowl is resting in a ring of rope on the board."
    (in "cradle-form" w.story)
      "The rope is in a ring on the board; the bowl has not been settled into it."
    (in "cradle-choice" w.story)
      "Lise chose the rope ring. Neither the rope nor the bowl moved with that choice."
    (in "sling-lift" w.story)
      "The bowl is on the low shelf, with the rope still around its outside."
    (in "sling-loop" w.story)
      "The rope is around the bowl on the board; the bowl has not been lifted to the shelf."
    (in "sling-choice" w.story)
      "Lise chose the rope cradle. Neither the rope nor the bowl moved with that choice."
    (in "compare" w.story)
      "Lise can use a rope ring on the board or a rope cradle to lift the bowl to the shelf."
    True
      "No way of using the rope has been chosen."))

(defn lise-worry [w]
  (cond
    (in "base-test" w.story)
      "The visitor felt the outside base and found it dry. Lise changed her mind about letting the rope touch it; the inside was still wet."
    (in "show-base" w.story)
      "Lise was worried that the rope would touch a wet finish. The outside base has not yet been tested."
    (in "call-lise" w.story)
      "Lise wants the bowl to stop rolling, but she has not agreed to use the rope."
    True
      "Lise has not yet explained what she wants to do with the bowl."))

(defn rin-wish [w]
  (cond
    (in "borrow" w.story)
      "Rin wanted to skip and agreed to lend the rope for the bowl. They asked to have it back when Lise is finished."
    (in "hear-rin" w.story)
      "Rin wants to skip and is worried about getting the rope wet. They have not lent it yet."
    True
      "Rin has their rope, but has not yet explained their plan for it."))

(defn path-state [w]
  (if (in "steady" w.story)
    "Moss moved the bowl from the cloth to the board at the side of the path. The cloth remains where it was."
    "The bowl is on the cloth by the path; Moss has not moved it to the board."))

(setv story-type
  (connected-story
    "Rin's Rope and Lise's Rolling Bowl"
    street.id
    "A round wooden bowl rolls across a cloth on Red Sill, and Lise catches it with both hands just before it reaches the path. The inside shines wet. Moss pulls a small board closer with one boot; Rin stands beside them with a cream jump rope. ‘I only put it down for a moment,’ Lise says. ‘It won't stay where I leave it.’"
    "Help Lise find a way to keep the bowl steady while following Rin's choice about their rope."
    {"cradle-end" #("bowl-in-rope-ring"
                    "The bowl rests in the rope ring on the board. Rin will have their rope back when Lise is finished.")
     "sling-end" #("bowl-on-shelf"
                   "The bowl rests on the low shelf with the rope around its outside. Rin will have their rope back when Lise is finished.")}
    #(
      (Beat "call-lise" "call-lise" lise.id
        "‘It has a round base,’ Lise says, keeping one hand against the bowl. ‘I need the inside to dry, and I can't keep holding it all afternoon.’ She lets it move a little; the rim tips and the wet inside catches the light. ‘I thought this cloth would hold it. I was wrong.’ Moss looks along the path and pulls the board nearer."
        "Lise explains why the bowl rolls."
        :pattern "call ?thing about the bowl")

      (Beat "steady" "steady-bowl" moss.id
        "You hold the board while Moss lifts the bowl from the cloth and sets it down at the side of the path. The bowl rocks once on its round base. Moss catches it before it can tip. ‘Better for anyone coming past,’ they say, ‘but it still won't stay put by itself.’ The cloth lies empty beside the path."
        "Moss moved the bowl from the cloth to the board."
        :after #("call-lise")
        :reveal #(#(bowl board))
        :pattern "steady the bowl with ?thing")

      (Beat "show-base" "show-base" lise.id
        "Lise tips the bowl a little while you look underneath. The outside is pale wood; the inside has a wet finish. ‘I'd use a cloth or a cord to hold it, but I don't want anything sticking to the finish,’ she says. She sets the bowl back on its base, keeping a hand near the rim. Moss asks whether the outside is wet too."
        "Lise showed the base and raised a question about the finish."
        :after #("steady")
        :pattern "see the base with ?thing")

      (Beat "hear-rin" "hear-rin" rin.id
        "Rin lifts their cream rope. ‘I brought this out to skip. I don't want it all wet.’ They look from the rope to Lise's bowl, then hold the two ends together. Moss says the rope belongs to Rin, so Rin gets to decide about lending it. Rin nods. ‘You can ask me. I want to know where it would go.’"
        "Rin explains their wish to skip and their concern about the rope."
        :after #("show-base")
        :pattern "hear ?thing on skipping")

      (Beat "base-test" "test-base" lise.id
        "At your suggestion, Lise tips the bowl again. You touch one finger to the outside base: it feels dry and smooth. Lise checks another spot. ‘Oh. I only put the finish inside,’ she says, with a quick laugh. ‘I was thinking of the whole bowl as wet.’ She looks at Rin's rope again. ‘A cord against the dry outside could work.’"
        "The visitor tested the dry outside; Lise changed her mind."
        :after #("show-base" "hear-rin")
        :pattern "test the base with ?thing")

      (Beat "borrow" "borrow-rope" rin.id
        "You tell Rin that the rope would touch the dry outside, not the wet inside. Rin runs a hand along the cotton. ‘All right. You can borrow it for the bowl. Please give it back when Lise is done; I still want to skip.’ They place the rope in your hands. Lise leaves the bowl on the board while you hold it."
        "Rin lent the actual rope to the visitor."
        :after #("base-test")
        :reveal #(#(rope.id "pack"))
        :pattern "borrow the rope from ?thing")

      (Beat "compare" "compare-plans" moss.id
        "Moss points to the board and then to a low shelf beside it. ‘A ring of rope could stop the base rocking here. Or the rope could go around the outside so you and Lise can lift the bowl onto the shelf.’ Lise considers both. The board is close at hand; the shelf would leave it free. Rin waits for the rope to be used."
        "Moss describes a ring on the board and a rope cradle to lift the bowl to the shelf."
        :after #("borrow")
        :pattern "compare the plans with ?thing")

      (Beat "cradle-choice" "choose-cradle" lise.id
        "‘Let's make the ring,’ Lise says. ‘I can leave the bowl on this board while the inside dries.’ She points to the space around its base and asks you to make a circle wide enough for the bowl to sit in, not roll over. You still hold the rope; she has not moved the bowl. Moss keeps the board from shifting."
        "Lise chose the ring without moving either object."
        :after #("compare")
        :group "bowl-plan"
        :pattern "choose the ring with ?thing")

      (Beat "cradle-form" "form-cradle" board
        "You lay Rin's rope in a broad ring on the board, leaving the bowl beside it for the moment. The cream cotton makes a soft oval against the wood. Lise holds a finger near the rim of the bowl while Moss keeps the board steady. ‘A little wider,’ Rin says. You ease the rope out until the base should fit inside."
        "The visitor placed the rope in a ring on the board."
        :after #("cradle-choice")
        :carry #(rope.id)
        :reveal #(#(rope.id board))
        :pattern "make a ring on ?thing")

      (Beat "cradle-settle" "settle-cradle" lise.id
        "You and Lise lift the bowl just enough to settle its round base into the rope ring. The cotton touches the dry outside, and the wet inside remains open to the air. Lise lets go a little at a time. The bowl leans against the rope and stops instead of rolling across the board. Rin bends down to see the shape."
        "The bowl is now on the rope ring."
        :after #("cradle-form")
        :reveal #(#(bowl rope.id))
        :pattern "settle the bowl with ?thing")

      (Beat "cradle-check" "check-cradle" moss.id
        "Moss gives the board a very small push. The bowl rocks against the cotton and settles back. Lise watches the inside without putting a hand into the wet finish. ‘That gives me time to leave it alone,’ she says. Rin points to one end of the rope, which is visible beside the bowl. ‘That's the end I hold when I skip.’"
        "Moss tested the bowl in its rope ring."
        :after #("cradle-settle")
        :pattern "check the ring with ?thing")

      (Beat "cradle-end" "finish-cradle" rin.id
        "Rin sits beside Moss and makes a skipping sound with their feet on the paving. ‘I'll wait for my rope,’ they say. Lise smiles and leaves the bowl in its cotton ring on the board, its wet inside open to the air. She asks Rin to come and get the rope when the bowl is dry; Rin says they will."
        "The bowl remains in the ring while Rin waits for the rope."
        :after #("cradle-check")
        :pattern "leave the ring with ?thing")

      (Beat "sling-choice" "choose-sling" lise.id
        "Lise looks at the low shelf. ‘I'd rather have the board free. Let's use the rope to lift the bowl over there.’ She traces a path around the dry outside with one finger, keeping clear of the wet inside. You still hold the rope, and the bowl is still on the board. Moss moves a hand to the edge of the shelf."
        "Lise chose the rope cradle without moving either object."
        :after #("compare")
        :group "bowl-plan"
        :pattern "choose the sling with ?thing")

      (Beat "sling-loop" "loop-sling" lise.id
        "You pass the middle of the rope under the bowl while Lise tips it just enough to make room. The two ends come up around the dry outside. You hold them together without drawing them across the wet inside. Lise puts a hand near the rim. The bowl remains on the board; the rope is now around it, ready for the lift."
        "The visitor looped the rope around the bowl."
        :after #("sling-choice")
        :carry #(rope.id)
        :reveal #(#(rope.id bowl))
        :pattern "loop the rope with ?thing")

      (Beat "sling-lift" "lift-sling" lise.id
        "You lift the rope ends while Lise guides the bowl from the side. Together you carry it the short distance to the low shelf. Moss keeps the shelf steady. The bowl comes to rest there with the rope still around its dry outside and the wet inside open to the air. The board is empty. Rin watches both ends of the rope."
        "The bowl and its rope cradle moved to the low shelf."
        :after #("sling-loop")
        :reveal #(#(bowl shelf))
        :pattern "lift the sling with ?thing")

      (Beat "sling-check" "check-sling" moss.id
        "Moss touches the edge of the shelf. The bowl stays where Lise set it, with the rope lying around its outside. ‘The board is free now,’ Moss says. Lise looks down into the bowl without touching the finish. Rin asks whether the rope can come back afterward. ‘Yes,’ Lise says, ‘I'll take it off when the bowl is ready.’"
        "Moss checked the bowl on the shelf."
        :after #("sling-lift")
        :pattern "check the shelf with ?thing")

      (Beat "sling-end" "finish-sling" rin.id
        "Rin taps a rhythm on the empty board. ‘That's my waiting game,’ they say, and Moss joins in with one boot. Lise leaves the bowl on the low shelf, the rope still around its outside. She can use the board while the inside dries. Rin knows where to find the rope when Lise is ready to return it."
        "The bowl remains on the shelf in the rope cradle while Rin waits."
        :after #("sling-check")
        :pattern "leave the sling with ?thing")

      (Beat "moss-path" "ask-path" moss.id
        "‘I saw it coming toward the path,’ Moss says. ‘I thought someone might step around it and miss the wet inside altogether.’ They smile at Lise. ‘I didn't know a bowl could travel so far on its own.’ Lise says it needed only a little push from her sleeve. Moss says that was quite enough for one afternoon."
        "Moss recalls why they wanted the path clear."
        :after #("steady")
        :pattern "ask ?thing about the path")

      (Beat "lise-mistake" "ask-worry" lise.id
        "‘I saw the shine inside and stopped thinking about which side was which,’ Lise says. ‘I nearly sent Rin away with a good idea still in their hands.’ She rubs a finger and thumb together, remembering the dry wood. ‘You asked me to check, and that gave me a different answer. I like an answer I can feel for myself.’"
        "Lise recalls the mistake and the test that changed her mind."
        :after #("base-test")
        :pattern "ask ?thing about the earlier worry")

      (Beat "rin-skipping" "ask-skipping" rin.id
        "‘I can count as high as I like when I skip,’ Rin says. ‘Sometimes I start again because I like the sound of the numbers.’ They tap a boot twice, then pause. ‘I brought the rope out myself. I wanted to use it, and I wanted to know what Lise would do with it before I lent it.’"
        "Rin describes their skipping game and their decision to lend."
        :after #("borrow")
        :pattern "ask ?thing about skipping")

      (Beat "lise-finish" "ask-finish" lise.id
        "Lise holds up the finger she used for the test. ‘The outside felt dry when we touched it. The shine I saw was on the inside.’ She gives you a sideways smile. ‘I make things round on purpose. Usually I also think about where they'll sit. This time I brought the bowl out before I had an answer for that.’"
        "Lise recalls the outside test and the round shape of the bowl."
        :after #("base-test")
        :pattern "ask ?thing about the finish")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rin.id street.id moss.id street.id lise.id street.id}
    :props {rope.id rin.id bowl mat mat street.id board street.id shelf street.id}
    :local {bowl (Entity "feature" "the round bowl" #("bowl")
                   "A wooden bowl with a round outside base and a wet finish inside.")
            mat (Entity "feature" "the cloth" #("cloth")
                  "A cloth beside the path.")
            board (Entity "feature" "the small board" #("board")
                    "A small wooden board at the side of the path.")
            shelf (Entity "feature" "the low shelf" #("shelf")
                    "A low shelf beside the board.")}
    :details {rope.id "Rin's cream cotton jump rope has a plain surface and a firm grip."}
    :aliases {rin.id #("rin") moss.id #("moss") lise.id #("lise")
              rope.id #("rope" "jump rope")}
    :fixtures [rope.id bowl mat board shelf]
    :open-holders {mat "on" board "on" shelf "on" rope.id "on" bowl "on"}
    :answers {"where is the bowl" bowl-place
              "where is the rope" rope-place
              "what is the bowl plan" bowl-plan
              "why did lise change her mind" lise-worry
              "what does rin want" rin-wish
              "what happened by the path" path-state}
    :village v))

(setv where-bowl #("where is the bowl")
      where-rope #("where is the rope")
      common (+ #("call lise about the bowl")
                where-bowl
                #("steady the bowl with moss")
                where-bowl
                #("see the base with lise"
                  "hear rin on skipping"
                  "test the base with lise")
                where-rope
                #("borrow the rope from rin")
                where-rope
                #("compare the plans with moss"))
      ring-route (+ #("choose the ring with lise")
                    where-rope
                    #("make a ring on board")
                    where-rope
                    where-bowl
                    #("settle the bowl with lise")
                    where-bowl
                    #("check the ring with moss"
                      "leave the ring with rin"))
      sling-route (+ #("choose the sling with lise")
                     where-rope
                     #("loop the rope with lise")
                     where-rope
                     where-bowl
                     #("lift the sling with lise")
                     where-bowl
                     #("check the shelf with moss"
                       "leave the sling with rin"))
      extra #("ask moss about the path"
              "ask lise about the earlier worry"
              "ask rin about skipping"
              "ask lise about the finish"))

(setv walkthroughs {"cradle-end" (+ common ring-route)
                    "sling-end" (+ common sling-route)}
      optional-walkthroughs {"cradle-end" (+ common extra ring-route)
                             "sling-end" (+ common extra sling-route)})

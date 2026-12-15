"An early invitation and a brush on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "kingfisher-panko-brush")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      panko (v.fact "kingfisher-panko")
      home (v.fact "kingfisher-29-kingfisher-way")
      road (v.fact "kingfisher-way")
      box "panko-invitation-box"
      lid "panko-invitation-lid"
      cloth "panko-invitation-cloth")

(assert (= (brush.one "owner") niall.id))
(assert (and (brush.allowed? "lend" niall.id)
             (brush.allowed? "shift" niall.id)
             (= (brush.attribute "base") "wood")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get panko.fields "pronouns") "it")))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)
             (= (panko.one "owner") niall.id)))

(setv entry-room road.id
      anchor-facts #("kingfisher-panko-brush" "niall-price" "zora-fay"
                     "kingfisher-panko" "kingfisher-29-kingfisher-way"
                     "kingfisher-way"))

(defn brush-place [w]
  (at-item w brush.id))

(defn cloth-place [w]
  (at-item w cloth))

(defn lid-place [w]
  (at-item w lid))

(defn invitation-state [w]
  (cond
    (in "compare-words" w.story)
      "Niall meant that Zora could help him get Panko's brush ready. Zora thought he wanted her to take Panko away in a box. They have now said what each meant."
    (in "catch-box" w.story)
      "Zora has arrived early with a box. Niall hasn't yet explained what he meant by asking her to help."
    True
      "Niall asked Zora to come early and help with Panko. They haven't yet compared what they thought that meant."))

(defn plan-state [w]
  (cond
    (in "pass-to-lid" w.story)
      "Zora received the brush from you and set it on the cloth on the lid."
    (in "pass-to-zora" w.story)
      "Zora received the brush from you and chose to hold it."
    (in "choose-lid" w.story)
      "Zora chose to make a place for the brush on the lid. The choice itself didn't move the brush."
    (in "choose-hand" w.story)
      "Zora chose to hold the brush. The choice itself didn't move the brush."
    (in "weigh-ways" w.story)
      "Zora can hold the brush or make a place for it on the lid. She hasn't chosen yet."
    True
      "Zora hasn't yet compared the two ways she might help with the brush."))

(defn box-place [w]
  (at-item w box))

(setv story-type
 (connected-story
  "Zora Arrives with a Box"
  road.id
  "A box comes round the corner before Zora does. Its lid is sliding, and Zora has both arms full. ‘I came early, just as Niall asked,’ she says. At his front path, Niall looks at the box. Panko is inside his home. Whatever Niall meant by his invitation, Zora seems to have heard something else."
  "Help Niall and Zora understand the invitation, then give Zora a real part in getting Panko's brush ready."
  {"pass-to-zora" #("brush-in-zoras-hand"
                    "Zora holds Panko's brush while Niall makes room for the next part of their visit.")
   "pass-to-lid" #("brush-on-zoras-lid"
                   "Panko's brush rests on the place Zora made, ready for Niall to use later.")}
  #(
    (Beat "catch-box" "catch-box" zora.id
      "You catch the slipping lid while Zora lowers the box onto the pavement. A folded cloth peeps from her pocket. ‘I thought Panko might like a box for the trip,’ she says. Niall blinks. ‘Trip?’ His voice is quiet, but Zora hears it. She looks from the box to his face, and her quick smile begins to fade."
      "The box is on the pavement; Zora expected Panko to make a trip."
      :reveal #(#(box road.id))
      :pattern "catch the box with ?thing")

    (Beat "test-cloth" "test-cloth" box
      "Zora spreads her cloth over the lid to show how she meant to make the box comfortable. A breeze catches one corner. Before she can press it down, the cloth slides off and lands on the pavement. ‘Oh, that's no good,’ she says, reaching after it too late. The box stays where you set it, with its lid still on top."
      "Zora's cloth slipped from the lid onto the pavement."
      :after #("catch-box")
      :reveal #(#(cloth road.id))
      :pattern "test the cloth on ?thing")

    (Beat "compare-words" "compare-words" niall.id
      "Niall repeats what he said: ‘Come early and help with Panko.’ He meant to ask Zora to help get Panko's brush ready for grooming later. Zora thought he wanted her to take the cat to her home. ‘I should have said brush,’ Niall admits. ‘And I should have asked,’ says Zora. Neither of them meant to arrange a trip."
      "Niall and Zora found the mistake in the invitation."
      :after #("test-cloth")
      :pattern "compare the invitation with ?thing")

    (Beat "hear-zora" "hear-zora" zora.id
      "Zora crouches beside the box, but leaves the fallen cloth where it is for a moment. ‘I didn't come early just to stand here,’ she says. ‘I'd like a job I can actually do.’ Niall smiles at that. He suggests they first see whether the cloth is still dry, and whether the box can be useful without anyone getting into it."
      "Zora wants an active part in preparing for the visit."
      :after #("compare-words")
      :pattern "hear what early means to ?thing")

    (Beat "fetch-brush" "fetch-brush" niall.id
      "Niall goes inside and comes back to the street with Panko's brush in his hand. The brown wood is smooth, and its rounded edge catches a little light. ‘This is the brush I meant,’ he says. Panko stays inside. Niall owns the brush and offers to lend it for their work, though he hasn't passed it to anyone yet."
      "Niall brought his brush outside and offered to lend it."
      :after #("hear-zora")
      :reveal #(#(brush.id niall.id))
      :pattern "invite ?thing to bring the brush")

    (Beat "set-cloth" "set-cloth" zora.id
      "Zora picks up the cloth, shakes it and feels both sides. ‘Dry. Just a bit of dust,’ she says. She folds the dusty edge inward and lays the cloth on the box beside the lid. This time the fold is small enough to stay there. Niall keeps the brush in his hand while she works; the two things haven't touched."
      "Zora folded the cloth and set it on the box."
      :after #("fetch-brush")
      :reveal #(#(cloth box))
      :pattern "settle the cloth with ?thing")

    (Beat "weigh-ways" "weigh-ways" zora.id
      "Zora holds out one hand, then points to the lid. ‘I could hold the brush for you. Or I could make a place for it here, so we can both use our hands.’ Niall likes either idea. He asks her to choose the work she wants, not simply the work she thinks he expects. The brush is still with him."
      "Zora can hold the brush or prepare a place for it."
      :after #("set-cloth")
      :pattern "weigh the two jobs with ?thing")

    (Beat "choose-hand" "choose-hand" zora.id
      "‘I'll hold it,’ Zora says. She wants to be ready when Niall goes back to Panko, rather than leave the brush on a surface. Niall agrees and turns the brush in his hand so the rounded edge faces up. He has not passed it over. Zora keeps her hand open, waiting for him and the visitor to be ready."
      "Zora chose to hold the brush; Niall still has it."
      :after #("weigh-ways")
      :group "zora-job"
      :pattern "choose the holding job with ?thing")

    (Beat "borrow-hand" "borrow-hand" niall.id
      "Niall lends you the brush and places it in your hand. ‘Please pass it to Zora when she's ready,’ he says. The wood feels light, and the grip is firm. Zora moves closer, not to take it from you, but to see which way Niall prefers to hold it. He shows her the rounded edge with a small turn of his own hand."
      "Niall lent the brush to the visitor for Zora."
      :after #("choose-hand")
      :reveal #(#(brush.id "pack"))
      :pattern "borrow the brush for holding from ?thing")

    (Beat "show-hand" "show-hand" zora.id
      "You show Zora the brush without letting go. She studies the plain brown back and points to the rounded edge. ‘I thought it would be bigger,’ she says. Niall tells her it fits his hand well. She tries the same shape with her empty hand and finds a comfortable grip, then waits for you to pass the brush to her."
      "Zora saw the brush and found how she wants to hold it."
      :after #("borrow-hand")
      :carry #(brush.id)
      :pattern "show the held brush to ?thing")

    (Beat "steady-box" "steady-box" box
      "You press the box lid back into place. Zora catches the edge before another breeze can lift it, then steps clear. ‘There,’ she says. ‘Now I can give the brush my full attention.’ The cloth remains folded on the box. Niall watches the clear path to his door, and Zora turns her open hand toward you again."
      "The lid is steady and Zora is ready to receive the brush."
      :after #("show-hand")
      :carry #(brush.id)
      :pattern "steady the lid on ?thing")

    (Beat "pass-to-zora" "pass-to-zora" zora.id
      "You pass the brush into Zora's open hand. She closes her fingers around the wooden grip and holds it as Niall showed her. ‘That's a better job for me than carrying an empty box to my door,’ she says. Niall laughs, quiet but clear. He asks her to keep it a moment while he makes room inside for their visit."
      "The visitor handed Panko's brush to Zora, who holds it."
      :after #("steady-box")
      :carry #(brush.id)
      :reveal #(#(brush.id zora.id))
      :pattern "hand the brush to ?thing")

    (Beat "choose-lid" "choose-lid" zora.id
      "‘Let's make a place for it,’ Zora says. She wants both hands free to help Niall, and the lid has a broad, flat side. She taps that side, then draws her hand back. Niall agrees to lend the brush for their work. He still holds it; choosing the lid has not put either the brush or the cloth there."
      "Zora chose to prepare the lid; Niall still has the brush."
      :after #("weigh-ways")
      :group "zora-job"
      :pattern "choose the lid job with ?thing")

    (Beat "lift-lid" "lift-lid" box
      "You lift the lid off the box and lay it flat on the pavement, with its clean inner side up. Zora presses a corner. It rocks once on a bit of grit, so she brushes the grit aside and tests it again. Now it sits level. The folded cloth remains on the box, and Niall waits with his brush."
      "The lid is off the box and lies level on the pavement."
      :after #("choose-lid")
      :reveal #(#(lid road.id))
      :pattern "lift the lid from ?thing")

    (Beat "fold-on-lid" "fold-on-lid" zora.id
      "Zora lifts the folded cloth from the box and spreads it on the lid, keeping the dusty edge underneath. She presses the corners with both palms. This time the breeze makes an edge flutter but doesn't carry the cloth away. ‘I tried it the other way and it went straight to the ground,’ she says. ‘This feels much better.’"
      "Zora moved the cloth onto the lid."
      :after #("lift-lid")
      :reveal #(#(cloth lid))
      :pattern "spread the cloth with ?thing")

    (Beat "borrow-lid" "borrow-lid" niall.id
      "Niall lends you the brush, placing it in your hand rather than setting it down himself. ‘Would you pass it to Zora?’ he asks. ‘She has made the place, so let her decide exactly where it goes.’ Zora checks the cloth once more with a fingertip and leaves a clear space in its middle. The brush is still in your hand."
      "Niall lent the brush to the visitor for Zora's prepared place."
      :after #("fold-on-lid")
      :reveal #(#(brush.id "pack"))
      :pattern "borrow the brush for the lid from ?thing")

    (Beat "pass-to-lid" "pass-to-lid" zora.id
      "You hand the brush to Zora. She takes the wooden grip, then lays the brush in the middle of the cloth she arranged. It stays there, clear of the dusty edge. ‘I can help without taking Panko anywhere,’ she says. Niall looks at the little place she made and smiles. Both of her hands are free now."
      "Zora received the brush and set it on the cloth."
      :after #("borrow-lid")
      :carry #(brush.id)
      :reveal #(#(brush.id lid))
      :pattern "pass the brush for the lid to ?thing")

    (Beat "panko-talk" "panko-talk" niall.id
      "‘Panko is shy,’ Niall says. ‘It knows me, and I don't want to hurry it out here because we've made a mistake with a box.’ He glances toward his door. He plans to groom Panko later, inside, where the cat already has a place to rest. Zora nods. ‘I can wait to meet it properly,’ she says."
      "Niall described his plan to groom Panko inside later."
      :after #("compare-words")
      :pattern "ask ?thing about panko")

    (Beat "brush-talk" "brush-talk" niall.id
      "Niall describes the brush he keeps at home: brown wood, a plain back and a rounded edge. ‘It's more like a comb than the big brush Zora expected,’ he says. He tells you he normally keeps it on a hook and wipes it as needed. Zora makes a little oval in the air with her finger, measuring the idea against her hand."
      "Niall described the brush and its usual care."
      :after #("compare-words")
      :pattern "ask ?thing how the brush is kept")

    (Beat "early-talk" "early-talk" zora.id
      "‘I left myself time to help before the rest of my day,’ Zora says. ‘Then I thought I'd arrived with the wrong thing and no job at all.’ She gives the box a look and laughs at herself. Niall says he is glad she came. She answers, ‘Good. Next time, tell me which part of Panko needs help.’"
      "Zora explained why arriving early mattered to her."
      :after #("compare-words")
      :pattern "ask ?thing why she came early")

    (Beat "words-talk" "words-talk" niall.id
      "Niall rubs his chin. ‘I heard my own invitation in my head, with the brush in it. I didn't say that part aloud.’ Zora says she heard a cat needing a ride and filled in the rest herself. Neither repeats the mistaken invitation as a new instruction. Niall asks her to tell him if his next request is too short as well."
      "Niall explained the words he left out."
      :after #("compare-words")
      :pattern "ask ?thing about the missing word")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {niall.id road.id zora.id road.id}
  :props {brush.id home.id box zora.id lid box cloth zora.id}
  :local {box (Entity "feature" "the box" #("box")
                      "A small box Zora brought along.")
          lid (Entity "feature" "the box lid" #("lid")
                      "The flat lid of Zora's box.")
          cloth (Entity "feature" "the folded cloth" #("cloth")
                        "A cloth Zora brought with the box.")}
  :fixtures [box lid cloth]
  :open-holders {box "on" lid "on"}
  :aliases {niall.id #("niall") zora.id #("zora") brush.id #("brush")}
  :answers {"where is pankos brush" brush-place
            "where is the cloth" cloth-place
            "where is the lid" lid-place
            "where is the box" box-place
            "what did the invitation mean" invitation-state
            "what is zoras plan" plan-state}
  :village v))

(setv q "where is pankos brush"
      common #("catch the box with zora"
               q
               "test the cloth on box"
               q
               "compare the invitation with niall"
               q
               "hear what early means to zora"
               q
               "invite niall to bring the brush"
               q
               "settle the cloth with zora"
               q
               "weigh the two jobs with zora"
               q)
      holding #("choose the holding job with zora"
                q
                "borrow the brush for holding from niall"
                q
                "show the held brush to zora"
                q
                "steady the lid on box"
                q
                "hand the brush to zora"
                q)
      lid-route #("choose the lid job with zora"
                  q
                  "lift the lid from box"
                  q
                  "spread the cloth with zora"
                  q
                  "borrow the brush for the lid from niall"
                  q
                  "pass the brush for the lid to zora"
                  q)
      talk #("ask niall price about panko"
             "ask niall how the brush is kept"
             "ask zora fay why she came early"
             "ask niall about the missing word"))

(setv walkthroughs
      {"pass-to-zora" (+ common holding)
       "pass-to-lid" (+ common lid-route)}
      optional-walkthroughs
      {"pass-to-zora" (+ common talk holding)
       "pass-to-lid" (+ common talk lid-route)})

"An early arrival and a sign that says the wrong thing."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "leat-road-lifeguard-shed-practice-step-grip-mat")
      shed (v.fact "leat-road-lifeguard-shed")
      step (v.fact "leat-road-lifeguard-shed-practice-step")
      road (v.fact "kingfisher-way")
      dock (v.fact "dock-end")
      zora (v.fact "zora-fay")
      vik (v.fact "vik-crow"))

(assert (= (mat.attribute "base") "rubber"))
(assert (and (= (mat.one "owner") shed.id) (mat.allowed? "shift" zora.id)))
(assert (and (= (get step.fields "access") "public")
             (= (get step.fields "setting") "outside")))
(assert (and (= (get shed.fields "access") "staff")
             (in dock.id (road.targets "joins"))))
(assert (and (= (get zora.fields "pronouns") "she")
             (= (get vik.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("leat-road-lifeguard-shed-practice-step-grip-mat"
                     "leat-road-lifeguard-shed"
                     "leat-road-lifeguard-shed-practice-step"
                     "kingfisher-way" "dock-end" "zora-fay" "vik-crow")
      shelf "early-mat-keeper-shelf"
      board "early-mat-board"
      sign "early-mat-joke-sign"
      invitation "early-mat-invitation"
      counter "early-mat-counter"
      patch "early-mat-floor-patch")

(defn mat-place [w]
  (setv place (.get w.positions mat.id))
  (cond
    (= place shelf) "The grip mat is on the covered keeper shelf at the Practice Step."
    (= place counter) "The grip mat is on the public counter."
    (= place patch) "The grip mat is on the clear patch of stone."
    True (at-item w mat.id)))

(defn sign-place [w]
  (setv place (.get w.positions sign))
  (cond
    (= place board) "The joke sign is on the board. It covers the invitation."
    (= place road.id) "The joke sign is beside the board, with the invitation uncovered."
    (= place vik.id) "Vik has the folded joke sign. The invitation is uncovered."
    True (at-item w sign)))

(defn invitation-place [w]
  (cond
    (= (.get w.positions sign) board) "There is a card under the sign, but its words are covered."
    True (at-item w invitation)))

(defn invitation-words [w]
  (if (in "read-invitation" w.story)
    "The invitation said: Vik, come early and help me with the grip mat. Zora."
    (if (= (.get w.positions sign) board)
      "The sign covers the card. You cannot read the invitation yet."
      "The card is uncovered, but you have not read it yet.")))

(defn vik-part [w]
  (cond
    (in "foot-guide" w.story)
      "Vik has guided Zora through a step on the mat. He can still see the mat on the stone."
    (in "hand-test" w.story)
      "Vik has tried the mat by hand on the counter. He can still see it there."
    (in "choose-foot" w.story)
      "Vik has chosen to guide a step. The mat has not moved for that choice alone."
    (in "choose-hand" w.story)
      "Vik has chosen to try the mat by hand. The mat has not moved for that choice alone."
    (in "compare-plans" w.story)
      "Vik can try the mat by hand at the counter, or guide Zora as she steps on it."
    (in "hear-vik" w.story)
      "Vik wants a part in the practice, but has not chosen what to do."
    True "Vik has not yet said what part he wants."))

(defn joke-state [w]
  (cond
    (in "understand" w.story)
      "Zora meant the sign as a joke. Vik read it as a reason to wait; she now knows why."
    (in "hear-vik" w.story)
      "Vik thought the sign meant he should wait because he was early. Zora has not heard him explain yet."
    (in "notice-vik" w.story)
      "Vik is waiting by a sign for late arrivals. He has not yet explained why."
    True "The sign says late arrivals should stand by it. Vik is standing there early."))

(setv story-type
  (connected-story
    "Vik and the Late Arrivals Sign"
    road.id
    "A cardboard sign stands outside the Practice Step: LATE ARRIVALS STAND HERE. Its arrow points at Vik, who is very much here already. Zora is trying not to laugh. Vik does not laugh at all. On the covered keeper shelf is the Practice Step grip mat, ready for a little practice; the public counter and a clear patch of stone are close by."
    "Find out why Vik is waiting, then help him take part in a way he chooses."
    {"hand-end" #("mat-on-counter" "The grip mat remains on the counter beside the invitation.")
     "foot-end" #("mat-on-stone" "The grip mat remains on the stone, and Vik has the folded sign.")}
    #((Beat "notice-vik" "notice-early" vik.id
       "Vik stands where the arrow points, his hands in his pockets. ‘I got here early,’ he says in a low voice. ‘That seemed right when I left home.’ Zora's quick smile disappears as she sees him staying beside the sign. The card under it is almost hidden. Vik looks at you, then back at the arrow, as if it might change its mind."
       "Vik is waiting beside the joke sign."
       :pattern "notice ?thing by the sign")

      (Beat "turn-sign" "turn-joke" sign
       "You lift the cardboard sign from the board and turn it over. Its back is blank. You lean it beside the board, and a small card appears underneath. ‘Oh,’ says Zora. ‘I didn't mean to cover that.’ Vik steps closer to see, but waits while you hold the board steady. The arrow on the sign now points across the paving."
       "The sign moved aside and uncovered the invitation."
       :after #("notice-vik")
       :reveal #(#(sign road.id))
       :pattern "turn ?thing over")

      (Beat "read-invitation" "read-card" invitation
       "The card says, ‘Vik, come early and help me with the grip mat. Zora.’ There is a little drawing of an oval underneath. Vik reads it twice, his finger following the words without touching the card. ‘Help you?’ he asks. Zora nods. The card stays on the board; neither of them has moved the mat from its shelf."
       "The invitation asked Vik to come early and help."
       :after #("turn-sign")
       :pattern "read ?thing aloud")

      (Beat "hear-vik" "hear-early" vik.id
       "‘I saw the sign first,’ Vik says. ‘I thought it meant the people who came later were the ones you wanted. So I stood here rather than get in the way.’ He gives the arrow a small, doubtful look. ‘I do want to help. I just didn't want to start something that was meant for somebody else.’"
       "Vik explained why he waited and said he wants to help."
       :after #("read-invitation")
       :pattern "ask ?thing about arriving")

      (Beat "understand" "clear-mistake" zora.id
       "You tell Zora what Vik understood. She puts a hand over her eyes. ‘I made the sign as a joke for him. I thought he'd arrive, see it, and know he wasn't late.’ She looks at the uncovered card. ‘I didn't see that I'd covered my invitation. I'm sorry, Vik.’ He gives her a little nod and comes away from the arrow."
       "Zora understood the mistake and said sorry."
       :after #("hear-vik")
       :pattern "tell ?thing about the mistake")

      (Beat "ask-mat" "discuss-mat" zora.id
       "Zora points to the covered shelf at the outdoor Practice Step. ‘The shed owns the mat, and I can shift it. It's light, but I'd rather know where we want it before I bring it out.’ The shelf stays shut for now. She taps the public counter, then points to the clear stone. ‘We can use either place.’"
       "Zora offered to shift the mat once they have a plan."
       :after #("understand")
       :pattern "ask ?thing about the mat")

      (Beat "compare-plans" "compare-places" vik.id
       "Vik studies the counter and the stone. ‘I could try the grip with my hand up there,’ he says. ‘Or I could stay beside Zora and tell her where to place her foot down here.’ Zora likes both ideas. She asks you to help settle on one before she opens the shelf. Vik says he'd enjoy either, as long as he gets a real part."
       "Vik proposed a hand test or guiding a step."
       :after #("ask-mat")
       :pattern "compare plans with ?thing")

      (Beat "choose-hand" "choose-hand-test" vik.id
       "‘Let's try it by hand,’ you suggest. Vik puts his palm on the bare counter to show where he can reach. ‘I can tell you what I feel without having to bend down,’ he says. Zora agrees to bring the mat there. For the moment the counter is still bare, and the mat remains on the covered shelf."
       "Vik chose the hand test; the mat has not moved."
       :after #("compare-plans") :group "practice-choice"
       :pattern "choose the hand test with ?thing")

      (Beat "counter-mat" "bring-counter-mat" zora.id
       "Zora opens the keeper shelf, takes out the light tan mat and lays it flat on the public counter. Its round edge settles with a soft sound. She closes the shelf again. Vik leans in to see the plain face, but keeps his hand just above it. ‘Ready when you are,’ he says. The mat is visible on the counter."
       "Zora moved the mat from the shelf to the counter."
       :after #("choose-hand")
       :reveal #(#(mat.id counter))
       :pattern "ask ?thing to bring the mat to the counter")

      (Beat "hand-test" "feel-grip" vik.id
       "Vik presses his palm on the mat and tries to slide it gently across the counter. His hand moves a little, but the mat stays where Zora laid it. ‘It feels firm,’ he says. He lifts his hand and tries the round edge with one finger. Zora watches closely; she asks what he felt rather than answering for him."
       "Vik tried the mat by hand while it stayed on the counter."
       :after #("counter-mat")
       :pattern "try the grip with ?thing")

      (Beat "hand-card" "slide-invitation" invitation
       "You slide the invitation off the board and onto the counter beside the mat. Vik moves his hand to give the card room. ‘There,’ he says, ‘now I can see what I was invited to do and what I actually did.’ Zora laughs, this time with him. The sign stays beside the board, its arrow pointing away from them."
       "The invitation moved from the board to the counter."
       :after #("hand-test")
       :reveal #(#(invitation counter))
       :pattern "slide ?thing beside the mat")

      (Beat "hand-end" "finish-hand-test" zora.id
       "Zora rests her fingertips on the counter beside the card. ‘I wanted another person's hand on it,’ she says, ‘not just mine.’ Vik gives the mat one last look. He tells her he liked being asked what he felt. She leaves the mat flat on the counter for now, with the invitation beside it, and turns the sign's arrow away with a smile."
       "Vik took part in the hand test; the mat remains on the counter."
       :after #("hand-card")
       :pattern "finish the hand test with ?thing")

      (Beat "choose-foot" "choose-foot-guide" vik.id
       "‘Let's have you guide the step,’ you suggest. Vik points to the clear stone, then takes a place beside it. ‘I can watch the edge and tell Zora where it is,’ he says. Zora likes the idea of listening instead of deciding everything herself. The mat is still on the covered shelf; choosing the place has not moved it."
       "Vik chose to guide a step; the mat has not moved."
       :after #("compare-plans") :group "practice-choice"
       :pattern "choose the guided step with ?thing")

      (Beat "floor-mat" "bring-floor-mat" zora.id
       "Zora opens the keeper shelf and brings out the light tan mat. She lays it on the clear stone, then shuts the shelf. The oval sits flat, its plain face up. Vik stands beside the patch rather than on it. ‘I can see both ends from here,’ he says. Zora waits for his words before setting a foot on the mat."
       "Zora moved the mat from the shelf to the stone."
       :after #("choose-foot")
       :reveal #(#(mat.id patch))
       :pattern "ask ?thing to bring the mat to the stone")

      (Beat "foot-guide" "guide-foot" vik.id
       "‘A little to your left,’ Vik says. Zora moves her foot, and he smiles. ‘Now forward, onto the middle.’ She steps onto the mat while he watches its round edge. It stays flat. ‘That's a good view from there,’ she says. Vik answers, ‘It's a good view from here too. I could tell you before your foot came down.’"
       "Vik guided Zora's foot onto the mat."
       :after #("floor-mat")
       :pattern "guide the step with ?thing")

      (Beat "fold-sign" "fold-joke" vik.id
       "You ask Vik what should happen to the sign. ‘I think it has done enough standing about,’ he says. He picks up the cardboard, folds it with the arrow inside and holds it under his arm. Zora laughs at that. The invitation is still uncovered on the board, and the mat stays on the stone where she placed it."
       "Vik folded and holds the joke sign."
       :after #("foot-guide")
       :reveal #(#(sign vik.id))
       :pattern "settle the sign with ?thing")

      (Beat "foot-end" "finish-foot-guide" zora.id
       "Zora steps back off the mat and thanks Vik for his clear directions. He taps the folded sign under his arm. ‘Next time I'll ask what the arrow means,’ he says. ‘Next time I'll read my own sign before I hang it,’ she answers. The mat remains flat on the stone, ready for another step if they want one."
       "Vik guided the step; the mat remains on the stone."
       :after #("fold-sign")
       :pattern "finish the guided step with ?thing")

      (Beat "early-story" "hear-waiting" vik.id
       "Vik tells you he came early because he wanted time to help, not because he wanted to be first. ‘I don't mind waiting when I know what I'm waiting for,’ he says. The card and the sign gave him two different ideas. He smiles at the memory of studying that arrow, though he says it was less funny at the time."
       "Vik explained why the wait bothered him."
       :after #("hear-vik")
       :pattern "hear ?thing describe the wait")

      (Beat "sign-story" "hear-joke" zora.id
       "Zora says she drew the arrow quickly, expecting Vik to smile when he saw it. ‘I knew he was coming early. I thought a sign for late arrivals would be funny.’ She admits she had not noticed the card behind it. ‘I was looking at the front of my joke, not at what I'd put it on.’"
       "Zora explained how she made the joke."
       :after #("understand")
       :pattern "hear ?thing describe the joke")

      (Beat "mat-story" "hear-surface" zora.id
       "‘It's a rubber mat,’ Zora says. ‘The face and back are plain, and the edge is round. It's made for grip, not for a sign or a seat.’ She makes an oval in the air with her hands. ‘Vik can tell me how it feels, or he can help me place a foot. Those are different things to notice.’"
       "Zora described the mat and the two kinds of attention."
       :after #("ask-mat")
       :pattern "hear ?thing describe the surface")

      (Beat "vik-reach" "hear-reach" vik.id
       "Vik holds his palm at counter height, then points down at the stone. ‘Up here I can feel the mat for myself. Down there I can see where a foot goes, and Zora can tell me how it feels under hers.’ He grins. ‘Either way, I'd like to say something useful before we call it done.’"
       "Vik described what he can contribute in either place."
       :after #("compare-plans")
       :pattern "hear ?thing compare the views"))
    :rooms [road.id dock.id shed.id step.id]
    :closed [shed.id]
    :cast {zora.id road.id vik.id road.id}
    :props {mat.id shelf
            shelf road.id board road.id sign board invitation board
            counter road.id patch road.id}
    :local {shelf (Entity "feature" "the keeper shelf" #("shelf")
                    "A covered high shelf at the outdoor Practice Step.")
            board (Entity "feature" "the little board" #("board")
                    "A small board beside the Practice Step.")
            sign (Entity "feature" "the joke sign" #("sign")
                   "A cardboard sign with an arrow and words about late arrivals.")
            invitation (Entity "feature" "the invitation" #("card" "invitation")
                         "A small card from Zora to Vik.")
            counter (Entity "feature" "the public counter" #("counter")
                      "A mid height counter at the Practice Step.")
            patch (Entity "feature" "the clear patch" #("patch" "stone")
                    "A clear patch of stone at the Practice Step.")}
    :fixtures [mat.id shelf board sign invitation counter patch]
    :open-holders {board "on" counter "on" patch "on"}
    :holder-covers {board sign}
    :aliases {zora.id #("zora") vik.id #("vik") mat.id #("mat" "grip mat")}
    :details {road.id "Kingfisher Way runs past the outdoor Practice Step. The paving is dry and the air is mild."
              dock.id "Dock End joins Kingfisher Way."
              shed.id "The stone shed has a wooden door and blue trim."
              step.id "The outdoor Practice Step has a public counter and a covered keeper shelf."
              mat.id "A light, tan rubber mat with a plain face and a round oval edge."}
    :answers {"where is the mat" mat-place
              "where is the sign" sign-place
              "where is the invitation" invitation-place
              "what did the invitation say" invitation-words
              "what can vik do" vik-part
              "what happened with the joke" joke-state}
    :village v))

(setv common
  #("notice vik by the sign"
    "where is the sign"
    "where is the invitation"
    "turn sign over"
    "where is the sign"
    "where is the invitation"
    "read invitation aloud"
    "what did the invitation say"
    "ask vik about arriving"
    "tell zora about the mistake"
    "ask zora about the mat"
    "where is the mat"
    "compare plans with vik"
    "what can vik do"))

(setv walkthroughs
  {"hand-end"
    (+ common
       #("choose the hand test with vik"
         "what can vik do"
         "where is the mat"
         "ask zora to bring the mat to the counter"
         "where is the mat"
         "try the grip with vik"
         "where is the invitation"
         "slide invitation beside the mat"
         "where is the invitation"
         "finish the hand test with zora"))
   "foot-end"
    (+ common
       #("choose the guided step with vik"
         "what can vik do"
         "where is the mat"
         "ask zora to bring the mat to the stone"
         "where is the mat"
         "guide the step with vik"
         "where is the sign"
         "settle the sign with vik"
         "where is the sign"
         "finish the guided step with zora"))})

(setv optional-walkthroughs
  {"hand-end"
    (+ common
       #("hear vik describe the wait"
         "hear zora describe the joke"
         "hear zora describe the surface"
         "hear vik compare the views"
         "choose the hand test with vik"
         "ask zora to bring the mat to the counter"
         "try the grip with vik"
         "slide invitation beside the mat"
         "what happened with the joke"
         "finish the hand test with zora"))})

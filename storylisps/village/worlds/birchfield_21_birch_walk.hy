(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "birchfield-21-birch-walk")
      road (v.fact "birch-walk")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      oona (v.fact "oona-bell")
      fish "fish-call-paper-fish"
      tray "fish-call-tray"
      ring "fish-call-ring"
      board "fish-call-board")

(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))
(assert (= (home.one "street") road.id))
(assert (= (get lee.fields "pronouns") "they"))
(assert (= (get oona.fields "pronouns") "she"))

(setv entry-room road.id
      anchor-facts #("birchfield-21-birch-walk" "birch-walk" "iona-bell" "lee-bell" "oona-bell"))

(defn fish-place [w]
  (at-item w fish))

(defn fish-call [w]
  (if (in "fish-calls" w.story)
    "Lee meant the fish's question for Iona. Oona heard it and answered first."
    "Lee has a question ready for Iona, but the fish hasn't called yet."))

(defn oona-plan [w]
  (cond
    (in "choose-lost" w.story)
      "Oona chose a lost fish asking Lee for a way home. The choice itself didn't move the fish."
    (in "choose-letter" w.story)
      "Oona chose a fish letter for Iona to deliver to her. The choice itself didn't move the fish."
    (in "compare-ideas" w.story)
      "Oona has two ideas: a lost fish for Lee, or a fish letter for Iona to deliver."
    (in "invite-oona" w.story)
      "Oona wants a return trick of her own, with Lee listening this time."
    (in "oona-answers" w.story)
      "Oona wants to know why the fish wasn't asking her."
    True
      "Oona hasn't heard the fish's question yet."))

(defn iona-wish [w]
  (if (in "compare-ideas" w.story)
    "Iona is happy to take a part in either of Oona's ideas. She wants to hear Oona's own words."
    "Iona is waiting to see what Lee's paper fish will say."))

(defn fish-change [w]
  (cond
    (in "lost-end" w.story)
      "Oona handed the fish to Lee, who has it now."
    (in "letter-end" w.story)
      "Iona handed the fish to Oona, who has it now."
    (in "lift-letter" w.story)
      "Iona picked up the fish from the board for Oona's letter."
    (in "lift-lost" w.story)
      "Oona picked up the fish from the chalk ring for her lost fish."
    (in "stage-letter" w.story)
      "You moved the fish from the tray onto the board."
    (in "stage-lost" w.story)
      "You moved the fish from the tray into the chalk ring."
    (in "save-fish" w.story)
      "You took the fish from Lee and set it on the tray."
    True
      "Lee still has the folded fish."))

(setv story-type
  (connected-story
    "Oona and the Fish That Called"
    road.id
    "A paper fish calls from Lee's hand. Its blue eye faces Iona, but Oona is already leaning in to listen. On the paved walk outside 21 Birch Walk, Lee is trying not to laugh. A shallow tray, a chalk ring and a little board lie nearby, ready for the children's game. Iona waits beside the green trim of the house."
    "Find out who answers the fish, then help Oona make a return trick."
    {"lost-end" #("fish-with-lee" "Lee has the fish, and Oona has had the last word.")
     "letter-end" #("fish-with-oona" "Oona has the fish, delivered by Iona with a very short letter.")}
    #(
      (Beat "fish-calls" "fish-calls" lee.id
        "You give Lee a nod. They make the fish's tail twitch and say in a tiny voice, ‘Where's my home?’ Lee is looking straight at Iona. Oona answers at once: ‘In the water!’ Lee's mouth opens, but the next little fish voice doesn't come. Iona presses her lips together. Oona looks pleased to have answered so quickly."
        "Lee's question for Iona was answered first by Oona."
        :pattern "make the fish call with ?thing")

      (Beat "oona-answers" "oona-answers" oona.id
        "You tell Oona that her answer came out before anyone else's. ‘I knew that one,’ she says. Then she sees Lee looking at Iona. ‘Oh. Was it for me?’ Her smile goes small. She rubs a boot against the edge of the chalk ring and waits. Iona doesn't answer for Lee; she lets them find their own words."
        "Oona noticed that Lee had been looking at Iona."
        :after #("fish-calls")
        :pattern "tell ?thing what you heard")

      (Beat "lee-explains" "lee-explains" lee.id
        "Lee lowers the fish. ‘I was going to ask Iona, then make it say its home was my pocket. I thought she'd look for water.’ They glance at Oona. ‘You weren't wrong. I just didn't say who I was asking.’ Oona points out that a fish can have a pocket for a home if it wants one. Lee gives a small laugh."
        "Lee explained the trick they had meant for Iona."
        :after #("oona-answers")
        :pattern "hear the secret from ?thing")

      (Beat "save-fish" "save-fish" lee.id
        "Lee offers you the folded fish. Its paper tail has come loose at the tip, so you take it gently and set it on the shallow tray instead of closing your hand around it. The blue eye points up. ‘It can wait there,’ Lee says. Oona bends to see the loose fold, but leaves it as it is."
        "You moved the fish from Lee's hand onto the tray."
        :after #("lee-explains")
        :reveal #(#(fish tray))
        :pattern "save the fish with ?thing")

      (Beat "invite-oona" "invite-oona" oona.id
        "You ask Oona what she would like the fish to do next. She doesn't answer at once. She looks at Lee, then at Iona, then makes her own mouth into a little round fish mouth. ‘I want Lee to answer my fish,’ she says. ‘And I want it to be funny, not a test.’ Lee says they would like to listen."
        "Oona wants to make Lee answer her own fish."
        :after #("save-fish")
        :pattern "offer the next turn to ?thing")

      (Beat "try-voice" "try-voice" oona.id
        "Oona tries a deep fish voice. It comes out so low that only a breath reaches you. You try one too: ‘Hello down there.’ Oona shakes her head. ‘That's a tired fish. Mine is busy.’ She tries again, quick and soft, and Lee turns at the sound. Iona says she heard every word from where she stands."
        "Oona found a voice for her busy fish."
        :after #("invite-oona")
        :pattern "try a fish voice with ?thing")

      (Beat "compare-ideas" "compare-ideas" iona.id
        "Iona listens while Oona works out two ways to return the trick. The fish could be lost in the chalk ring and ask Lee to show it a home. Or it could be a letter on the board, asking Iona to deliver it to Oona. ‘Both have a last word,’ Iona says softly. ‘Which one shall we make?’ The fish stays on the tray."
        "Oona offered a lost fish or a fish letter."
        :after #("try-voice")
        :pattern "weigh the fish ideas with ?thing")

      (Beat "choose-lost" "choose-lost" oona.id
        "You choose Oona's lost fish. She points to the chalk ring. ‘That's the pond. It's much too small, so the fish has to ask Lee for a home.’ Lee looks at the ring and opens one hand, ready to answer when the fish calls. Oona hasn't picked up the fish. It is still on the tray, with its blue eye showing."
        "Oona's lost fish idea was chosen; the fish remains on the tray."
        :after #("compare-ideas")
        :group "fish-choice"
        :pattern "choose the lost fish with ?thing")

      (Beat "stage-lost" "stage-lost" oona.id
        "You lift the paper fish from the tray and set it inside the chalk ring. Its tail rests just over the white line. Oona crouches and looks from the tail to Lee's open hand. ‘It really is too small,’ she says. Lee offers to make the pond bigger, but Oona shakes her head. The fish needs a reason to ask."
        "You moved the fish from the tray into the chalk ring."
        :after #("choose-lost")
        :reveal #(#(fish ring))
        :pattern "set the fish in the ring with ?thing")

      (Beat "lift-lost" "lift-lost" oona.id
        "Oona picks up the fish from the ring and holds it between finger and thumb. She folds the loose tip of its tail back into place. ‘Now it can swim out,’ she says, and puts her other hand around it to keep the little paper body hidden until it calls. Lee turns away, with a smile that says they are listening."
        "Oona picked up the fish and holds it for her trick."
        :after #("stage-lost")
        :reveal #(#(fish oona.id))
        :pattern "ready the lost fish with ?thing")

      (Beat "hear-lost" "hear-lost" lee.id
        "From Oona's hands comes the busy little voice: ‘This pond has no room for my tail. Where can I live?’ Lee looks at the chalk ring, then down at their own pocket. ‘I know a place,’ they say. ‘It's dry, but I can carry you to water when you want it.’ Oona's shoulders rise as she tries not to laugh."
        "Lee answered Oona's lost fish with an offer."
        :after #("lift-lost")
        :pattern "hear the lost fish with ?thing")

      (Beat "lost-end" "lost-end" oona.id
        "Oona brings the fish out and puts it in Lee's waiting hand. ‘Only if you leave room for my tail,’ she says in the fish voice. Lee holds it against the outside of their pocket to measure. The tail sticks out. ‘Plenty,’ they say, and Oona laughs before Iona can ask where the fish will sleep."
        "Oona handed the fish to Lee."
        :after #("hear-lost")
        :reveal #(#(fish lee.id))
        :pattern "hand the lost fish to ?thing")

      (Beat "choose-letter" "choose-letter" oona.id
        "You choose Oona's fish letter. She points to the little board. ‘That can be the place where letters wait. Iona can deliver this one to me, and Lee can hear what it says.’ Iona makes a small bow to Oona. The fish is still on the tray; nobody has moved it just by choosing the letter."
        "Oona's fish letter idea was chosen; the fish remains on the tray."
        :after #("compare-ideas")
        :group "fish-choice"
        :pattern "choose the fish letter with ?thing")

      (Beat "stage-letter" "stage-letter" iona.id
        "You lift the paper fish from the tray and lay it on the board. Iona turns the board a little so Oona can see the blue eye from her place. ‘Is this the front of the letter?’ she asks. Oona says the eye is where the address goes. Lee leans in, looking for letters on the paper."
        "You moved the fish from the tray onto the board."
        :after #("choose-letter")
        :reveal #(#(fish board))
        :pattern "set the fish on the board with ?thing")

      (Beat "read-letter" "read-letter" oona.id
        "Oona clears her throat and reads from the fish, though there are no written words beside its eye. ‘Dear Iona, please deliver me to Oona. I have a very important thing to tell Lee.’ Lee asks what it is. ‘You have to wait for the delivery,’ Oona says. Iona holds out an empty hand and waits for Oona's nod."
        "Oona gave the fish letter its message."
        :after #("stage-letter")
        :pattern "read the fish letter with ?thing")

      (Beat "lift-letter" "lift-letter" iona.id
        "Oona nods, and Iona picks the fish up from the board. She holds it close, as if it were a letter that might fly away. Lee follows her hand with their eyes. ‘Is it a long walk?’ Lee asks. ‘Very long,’ says Iona, taking one careful step toward Oona. Oona puts out both hands for the delivery."
        "Iona picked up the fish for delivery."
        :after #("read-letter")
        :reveal #(#(fish iona.id))
        :pattern "lift the fish letter with ?thing")

      (Beat "letter-end" "letter-end" iona.id
        "Iona places the fish in Oona's hands. Oona brings it close and whispers to its blue eye. Then she turns to Lee. ‘It says your pocket is a very good home, but today it wants to visit me.’ Lee makes a bow to the fish with a straight face. Oona keeps it in both hands while Iona laughs."
        "Iona delivered the fish into Oona's hands."
        :after #("lift-letter")
        :reveal #(#(fish oona.id))
        :pattern "deliver the fish letter with ?thing")

      (Beat "fish-making" "fish-making" lee.id
        "Lee shows you how they made the fish's pointed tail, pressing two fingers together in the air. ‘The eye was the best part,’ they say. ‘I made it big so Iona could tell which way the fish was looking.’ They add that a paper fish doesn't have to be folded neatly to have a good voice. Oona agrees at once."
        "Lee described making the fish and its blue eye."
        :pattern "ask ?thing about making the fish")

      (Beat "house-step" "house-step" iona.id
        "Iona glances toward the wooden door of 21 Birch Walk. The stone wall is warm, and the green trim frames a patch of clear glass. ‘That step is high,’ she says. ‘I can see the game better from here anyway.’ She stays on the paved walk with the others, where the chalk and the little board have room."
        "Iona pointed out the high step at the family home."
        :pattern "ask ?thing about the house step")

      (Beat "heard-first" "heard-first" oona.id
        "Oona tells you what she heard when the fish first called. ‘It asked where its home was, and I said water. I didn't see Lee looking at Iona until after I spoke.’ She makes the fish mouth again. ‘I still think water was a good answer.’ Iona says it was, and Oona gives her a quick smile."
        "Oona described hearing and answering the first fish call."
        :after #("oona-answers")
        :pattern "ask ?thing what she heard")

      (Beat "tiny-voice" "tiny-voice" lee.id
        "Lee tries to make the first tiny voice again, without moving their lips. It comes out rather louder than before. ‘That was supposed to make Iona look for a fish,’ they say. ‘I didn't think about who else might hear it.’ Iona says she heard it plainly. Lee gives her a look, and she admits she was ready to answer."
        "Lee explained the voice used for the first question."
        :after #("fish-calls")
        :pattern "ask ?thing about the tiny voice")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {iona.id road.id lee.id road.id oona.id road.id}
    :props {fish lee.id tray road.id ring road.id board road.id}
    :local {
      fish (Entity "feature" "the paper fish" #("paper fish" "fish")
        "A small folded paper fish with a blue eye and a pointed tail.")
      tray (Entity "feature" "the shallow tray" #("tray" "shallow tray")
        "A shallow tray resting beside the children's game.")
      ring (Entity "feature" "the chalk ring" #("ring" "chalk ring")
        "A small white chalk ring on the paved walk.")
      board (Entity "feature" "the little board" #("board" "little board")
        "A flat little board beside the chalk ring.")}
    :fixtures [fish tray ring board]
    :open-holders {tray "on" ring "in" board "on"}
    :aliases {iona.id #("iona") lee.id #("lee") oona.id #("oona")}
    :answers {
      "where is the paper fish" fish-place
      "who answered the fish" fish-call
      "what is oona planning" oona-plan
      "what does iona want" iona-wish
      "what has happened to the fish" fish-change}
    :village v))

(setv common
  #("make the fish call with lee"
    "where is the paper fish"
    "tell oona what you heard"
    "hear the secret from lee"
    "where is the paper fish"
    "save the fish with lee"
    "where is the paper fish"
    "offer the next turn to oona"
    "try a fish voice with oona"
    "weigh the fish ideas with iona"))

(setv lost-route
  #("choose the lost fish with oona"
    "where is the paper fish"
    "set the fish in the ring with oona"
    "where is the paper fish"
    "ready the lost fish with oona"
    "where is the paper fish"
    "hear the lost fish with lee"
    "where is the paper fish"
    "hand the lost fish to oona"
    "where is the paper fish"))

(setv letter-route
  #("choose the fish letter with oona"
    "where is the paper fish"
    "set the fish on the board with iona"
    "where is the paper fish"
    "read the fish letter with oona"
    "where is the paper fish"
    "lift the fish letter with iona"
    "where is the paper fish"
    "deliver the fish letter with iona"
    "where is the paper fish"))

(setv walkthroughs
  {"lost-end" (+ common lost-route)
   "letter-end" (+ common letter-route)})

(setv optional-common
  #("ask lee about making the fish"
    "ask iona about the house step"
    "make the fish call with lee"
    "who answered the fish"
    "ask lee about the tiny voice"
    "tell oona what you heard"
    "ask oona what she heard"
    "hear the secret from lee"
    "where is the paper fish"
    "save the fish with lee"
    "where is the paper fish"
    "offer the next turn to oona"
    "what is oona planning"
    "try a fish voice with oona"
    "weigh the fish ideas with iona"
    "what does iona want"))

(setv optional-walkthroughs
  {"lost-end" (+ optional-common lost-route)
   "letter-end" (+ optional-common letter-route)})

"A return trick on Primrose Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      snow (v.fact "primrose-snow")
      sacha (v.fact "sacha-noel")
      arno (v.fact "arno-noel")
      blythe (v.fact "blythe-pope")
      road (v.fact "primrose-road")
      home (v.fact "primrose-21-primrose-road"))

(assert (= (snow.one "owner") sacha.id))
(assert (and (= (snow.attribute "trick") "wait")
             (= (snow.attribute "ears") "flop")))
(assert (and (= (get sacha.fields "pronouns") "they")
             (= (get arno.fields "pronouns") "he")
             (= (get blythe.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("primrose-snow" "sacha-noel" "arno-noel" "blythe-pope"
                     "primrose-road" "primrose-21-primrose-road")
      screen "snow-trick-screen"
      tail "snow-trick-tail"
      post "snow-trick-post"
      crate "snow-trick-crate"
      chalk "snow-trick-chalk")

(defn tail-place [w]
  (at-item w tail))

(defn first-trick [w]
  (cond
    (in "arno-admits" w.story)
    "Arno meant Sacha to see the paper tail and think Snow was behind the screen. Blythe saw it first. Arno has said he didn't mean to make her worried."
    (in "show-snow" w.story)
    "Blythe saw a white tail behind the screen, but Sacha has shown her Snow beside them. Nobody has yet said who made the tail."
    (in "call-blythe" w.story)
    "Blythe has pointed out a white tail behind the screen. She thinks it is Snow."
    True
    "Blythe is looking at a white tail behind the screen. She thinks Snow is there."))

(defn return-plan [w]
  (cond
    (in "high-end" w.story)
    "Blythe's high return trick has reached Arno. The tail remains on the post with SIT ARNO written on it."
    (in "low-end" w.story)
    "Blythe's low return trick has reached Arno. The tail remains on the crate with WAIT ARNO written on it."
    (in "raise-tail" w.story)
    "The high plan is under way: the tail is on the post, with SIT ARNO written on its back."
    (in "lower-tail" w.story)
    "The low plan is under way: the tail is on the crate, with WAIT ARNO written on its back."
    (in "choose-high" w.story)
    "Blythe has chosen the high plan, but the tail is still on the screen."
    (in "choose-low" w.story)
    "Blythe has chosen the low plan, but the tail is still on the screen."
    (in "design-return" w.story)
    "Blythe has offered a high plan and a low plan. She hasn't chosen between them."
    (in "make-peace" w.story)
    "Blythe wants a return trick, and Arno has agreed to be surprised. She hasn't designed it yet."
    True
    "Blythe hasn't proposed a return trick yet."))

(defn snow-state [w]
  (if (in "show-snow" w.story)
    "Sacha showed Blythe the real Snow beside them. Snow is still on the road with Sacha, who holds its cream lead."
    "Snow is beside Sacha on the road. Sacha holds its cream lead; the screen keeps Blythe from seeing the dog from where she stands."))

(defn screen-state [w]
  (cond
    (in "test-screen" w.story)
    "You tested the screen: from Arno's waiting place he can't see the post or the crate until he comes around it. Earlier, it kept Blythe from seeing Snow."
    (in "show-snow" w.story)
    "The screen kept Blythe from seeing Snow when she saw the paper tail. You haven't tested Arno's view from the other side."
    True
    "The screen stands between Blythe and Sacha. A white paper tail is on the side Blythe can see."))

(defn arno-state [w]
  (cond
    (in "high-end" w.story)
    "Arno agreed to a surprise and has found the high message. He knows the first trick reached Blythe instead of Sacha."
    (in "low-end" w.story)
    "Arno agreed to a surprise and has found the low message. He knows the first trick reached Blythe instead of Sacha."
    (in "make-peace" w.story)
    "Arno has agreed to a return surprise. He doesn't yet know which message Blythe has chosen."
    (in "arno-admits" w.story)
    "Arno has admitted that he made the tail for Sacha to see. He didn't expect Blythe to see it first."
    True
    "Arno is beside the screen. He hasn't explained the paper tail."))

(setv story-type
  (connected-story
    "Snow's Tail Tells Arno to Wait"
    road.id
    "‘Snow's got behind there!’ Blythe calls. A white tail sticks out beside a small screen on Primrose Road. Arno is holding his breath; Sacha is on the other side with Snow, whose black back is out of Blythe's sight. The dog's cream lead runs to Sacha's hand. A little post, an empty crate and a piece of chalk stand nearby. Blythe takes a step toward the tail, and Arno's eyes go wide."
    "Find out what Blythe saw, then help her make a return trick for Arno."
    {"high-end" #("high-message" "The paper tail stays high on the post, where Arno can read Blythe's message.")
     "low-end" #("low-message" "The paper tail stays low on the crate, where Arno can read Blythe's message.")}
    #(
      (Beat "call-blythe" "call-blythe" blythe.id
        "‘There, by the screen!’ Blythe says, pointing at the white shape. ‘I thought Snow was with Sacha.’ She has come to the side where the screen hides Sacha and the dog. Arno opens his mouth, then closes it. The shape doesn't move, though a little breeze lifts the bottom of Blythe's coat. She waits for you to tell her what you can see."
        "Blythe pointed out what she took for Snow's tail."
        :pattern "call to ?thing about the tail")

      (Beat "show-snow" "show-snow" sacha.id
        "You ask Sacha to show Blythe where Snow is. They step into her view with the small black dog beside them, its cream lead in their hand. Snow's ears, usually hanging down, lift as Blythe laughs in surprise. ‘Well, that's Snow, all right. What did I see?’ Sacha looks toward the screen, where the white shape is still sticking out."
        "Sacha showed Blythe the real Snow."
        :after #("call-blythe")
        :pattern "show snow to blythe with ?thing")

      (Beat "arno-admits" "arno-admits" arno.id
        "Arno pulls a face. ‘I cut a paper tail. I thought Sacha would come past and think Snow was behind the screen.’ He looks at Blythe. ‘I didn't know you'd get here first. Sorry. I didn't want you to think Snow had gone.’ Blythe touches the paper with one finger. ‘It had me for a moment,’ she says."
        "Arno explained whom he meant to trick and said he was sorry."
        :after #("show-snow")
        :pattern "invite ?thing to explain the tail")

      (Beat "make-peace" "make-peace" blythe.id
        "Blythe smiles at Arno over her glasses. ‘I would like a turn, if you'll let me. A surprise, not something to make me afraid.’ Arno nods. ‘Yes! Don't tell me what it is.’ He agrees to wait on the far side of the screen until she calls him. Sacha offers to stay near Snow while Blythe works out what to do."
        "Blythe proposed a return surprise and Arno agreed."
        :after #("arno-admits")
        :pattern "offer ?thing a return turn")

      (Beat "test-screen" "test-screen" screen
        "You stand where Arno will wait and try to see the post and crate. The screen blocks both, even when you lean a little to one side. You have to walk around its end to see them. ‘Good,’ says Blythe. ‘He can't read a message from there. We'll have to call him around when we're ready.’ Arno stays on his side."
        "The screen blocks Arno's view of both supports."
        :after #("make-peace")
        :pattern "test the view around ?thing")

      (Beat "design-return" "design-return" blythe.id
        "Blythe studies the paper tail. ‘Let's write on its back and make Arno think the words are for Snow. He can find his own name when he comes around.’ She points to the post and then to the crate. ‘High could say SIT ARNO. Low could say WAIT ARNO. Which place shall we use?’ The tail is still on the screen."
        "Blythe designed two possible replies."
        :after #("make-peace" "test-screen")
        :pattern "help ?thing design the surprise")

      (Beat "choose-high" "choose-high" blythe.id
        "‘The post,’ Blythe decides, following your suggestion. ‘He'll have to look up for this one.’ She asks you to write SIT ARNO on the back of the paper tail and set it high, where it can be read from around the screen. Arno is still waiting out of sight. The paper hasn't moved yet; the chalk is beside the crate."
        "Blythe chose the high message; the tail remains on the screen."
        :after #("design-return") :group "return-place"
        :pattern "suggest the high post to ?thing")

      (Beat "raise-tail" "raise-tail" blythe.id
        "You lift the paper tail from the screen, turn it over and write SIT ARNO in chalk. Blythe steadies the post while you set the tail on top, words facing the way around the screen. A little chalk dust catches on your fingers. ‘That will do,’ she says. From Arno's waiting place the screen still hides both the paper and its message."
        "The tail moved from the screen to the post, with the high message."
        :after #("choose-high")
        :reveal #(#(tail post))
        :pattern "set the high message with ?thing")

      (Beat "high-signal" "high-signal" sacha.id
        "Sacha looks up at the paper and then toward Arno's side of the screen. ‘I'll say sit as though I'm speaking to Snow,’ they whisper. Snow stands beside them, looking up too. Blythe covers a smile with her hand. The post is far enough around the screen that Arno must come to this side before the writing can be seen."
        "Sacha agreed to give the high message its spoken cue."
        :after #("raise-tail")
        :pattern "arrange the high cue with ?thing")

      (Beat "high-end" "high-end" blythe.id
        "Sacha says, ‘Sit!’ in a clear voice. Blythe calls Arno around the screen and points up. He reads SIT ARNO, blinks, and sits on the pavement with a great show of care. ‘Good trick,’ he says with a laugh. Snow watches him from beside Sacha. The paper tail stays on the post, its chalk words turned toward Arno."
        "Arno found the high message and sat."
        :after #("high-signal")
        :pattern "call arno to the post with ?thing")

      (Beat "choose-low" "choose-low" blythe.id
        "‘The crate,’ Blythe decides, following your suggestion. ‘He'll have to look down for this one.’ She asks you to write WAIT ARNO on the back of the paper tail and set it on the crate, where it can be read from around the screen. Arno is still waiting out of sight. The paper hasn't moved yet; the chalk is beside the crate."
        "Blythe chose the low message; the tail remains on the screen."
        :after #("design-return") :group "return-place"
        :pattern "suggest the low crate to ?thing")

      (Beat "lower-tail" "lower-tail" blythe.id
        "You lift the paper tail from the screen, turn it over and write WAIT ARNO in chalk. Blythe steadies the crate while you lay the tail on top, words facing up. A little chalk dust catches on your fingers. ‘That will do,’ she says. From Arno's waiting place the screen still hides both the paper and its message."
        "The tail moved from the screen to the crate, with the low message."
        :after #("choose-low")
        :reveal #(#(tail crate))
        :pattern "set the low message with ?thing")

      (Beat "low-signal" "low-signal" sacha.id
        "Sacha looks down at the paper and then toward Arno's side of the screen. ‘I'll say wait as though I'm speaking to Snow,’ they whisper. Snow stands beside them, looking toward the crate. Blythe covers a smile with her hand. The crate is far enough around the screen that Arno must come to this side before the writing can be seen."
        "Sacha agreed to give the low message its spoken cue."
        :after #("lower-tail")
        :pattern "arrange the low cue with ?thing")

      (Beat "low-end" "low-end" blythe.id
        "Sacha says, ‘Wait!’ in a clear voice. Blythe calls Arno around the screen and points down. He reads WAIT ARNO and stops with one foot in the air. ‘How long?’ he asks with a laugh. Snow watches him from beside Sacha. Blythe lets him put his foot down. The paper tail stays on the crate, its chalk words facing up."
        "Arno found the low message and waited."
        :after #("low-signal")
        :pattern "call arno to the crate with ?thing")

      (Beat "snow-detail" "snow-detail" sacha.id
        "Snow turns its brown eyes toward Sacha, then looks at Arno's side of the screen. ‘It knows wait,’ Sacha says softly. ‘Today I'm not asking it to do anything for the game.’ They hold the cream lead while the little dog stands beside them. Its black coat and tan feet are easy to see from this side of the screen."
        "Sacha described Snow and its familiar wait trick."
        :after #("show-snow")
        :pattern "ask ?thing about snow")

      (Beat "lead-detail" "lead-detail" sacha.id
        "Sacha lets the cream lead rest in a loose curve from their hand. ‘Snow is with me,’ they say. ‘You can help Blythe with the paper; I'll stay beside the dog.’ Snow gives a small movement of its long tail. Sacha watches it for a moment, then looks back toward Blythe, ready to hear what she wants to make."
        "Sacha said they would stay with Snow."
        :after #("show-snow")
        :pattern "ask ?thing about the cream lead")

      (Beat "arno-detail" "arno-detail" arno.id
        "‘I thought Sacha would see only the white tail first,’ Arno says. ‘Then I'd show them Snow and they'd see my paper.’ He rubs chalk from a finger onto his trouser leg. ‘I didn't know Blythe was coming from that way.’ He looks at her and adds, ‘I should have said it was paper as soon as she called.’"
        "Arno described his first plan and the mistake."
        :after #("arno-admits")
        :pattern "ask ?thing about the first plan")

      (Beat "blythe-view" "blythe-view" blythe.id
        "‘From where I stood, the screen hid Sacha and Snow,’ Blythe says. ‘The white bit was all I could see. I thought it was a tail, and I called out before looking around.’ She taps the side of her glasses. ‘A view can be very small, can't it?’ She is speaking of what she saw earlier, not claiming the dog is hidden now."
        "Blythe described her earlier view."
        :after #("test-screen")
        :pattern "ask ?thing what she saw first")

      (Beat "blythe-wish" "blythe-wish" blythe.id
        "Blythe lowers her voice so Arno can't hear the details. ‘I want him to have the funny bit too. He knows a surprise is coming, but he doesn't know what it is.’ She smiles toward the screen. ‘A message with his own name should do. I don't need him to think Snow is lost; once was enough for that.’"
        "Blythe explained the kind of surprise she wants."
        :after #("design-return")
        :pattern "ask ?thing why she wants a turn")

      (Beat "arno-consent" "arno-consent" arno.id
        "Arno calls from his side of the screen, ‘I'm ready for a surprise. Don't tell me the words!’ He says he is happy to wait until Blythe calls him around. ‘But don't make me wait all afternoon,’ he adds. Blythe promises to call when they are ready. He can hear their voices, though the screen keeps the supports out of his view."
        "Arno confirmed that he wants a surprise."
        :after #("make-peace")
        :pattern "check the surprise with ?thing")

      (Beat "chalk-detail" "chalk-detail" chalk
        "The chalk leaves a clear white line on the dark side of the paper. Blythe tests a little mark near its edge, then brushes that mark away with her thumb. ‘Big letters,’ she says. ‘I want Arno to read them as soon as he gets around here.’ The chalk stays beside the crate, ready for the message she chooses."
        "Blythe tested the chalk and brushed away the test mark."
        :after #("design-return")
        :pattern "test the writing with ?thing")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sacha.id road.id arno.id road.id blythe.id road.id snow.id road.id}
    :props {screen road.id tail screen post road.id crate road.id chalk road.id}
    :local {
      screen (Entity "feature" "the small screen" #("screen")
        "A small screen stands on the public path. It blocks the view around its end.")
      tail (Entity "feature" "the paper tail" #("paper tail" "tail")
        "A piece of paper cut like a dog's tail. One side is white and the other is dark.")
      post (Entity "feature" "the little post" #("post")
        "A little post stands around the end of the screen. Its top can hold the paper tail.")
      crate (Entity "feature" "the empty crate" #("crate")
        "A low crate stands around the end of the screen. Its flat top can hold the paper tail.")
      chalk (Entity "feature" "the piece of chalk" #("chalk")
        "A piece of white chalk rests beside the crate.")}
    :fixtures [snow.id screen tail post crate chalk]
    :open-holders {screen "on" post "on" crate "on"}
    :aliases {sacha.id #("sacha") arno.id #("arno") blythe.id #("blythe") snow.id #("snow")}
    :answers {
      "where is the paper tail" tail-place
      "what was arnos first trick" first-trick
      "what is blythes return plan" return-plan
      "where is snow" snow-state
      "what does the screen hide" screen-state
      "what does arno know" arno-state}
    :village v))

(setv common
  #("call to blythe about the tail"
    "show snow to blythe with sacha"
    "invite arno to explain the tail"
    "offer blythe a return turn"
    "test the view around screen"
    "help blythe design the surprise"
    "where is the paper tail"))

(setv high-route
  #("suggest the high post to blythe"
    "where is the paper tail"
    "set the high message with blythe"
    "where is the paper tail"
    "arrange the high cue with sacha"
    "call arno to the post with blythe"))

(setv low-route
  #("suggest the low crate to blythe"
    "where is the paper tail"
    "set the low message with blythe"
    "where is the paper tail"
    "arrange the low cue with sacha"
    "call arno to the crate with blythe"))

(setv extra
  #("ask sacha about snow"
    "ask sacha about the cream lead"
    "ask arno about the first plan"
    "ask blythe what she saw first"
    "ask blythe why she wants a turn"
    "check the surprise with arno"
    "test the writing with chalk"
    "what is blythes return plan"
    "what does the screen hide"))

(setv walkthroughs
  {"high-end" (+ common high-route)
   "low-end" (+ common low-route)})

(setv optional-walkthroughs
  {"high-end" (+ common extra high-route)
   "low-end" (+ common extra low-route)})

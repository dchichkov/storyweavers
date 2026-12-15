"Two pictures at Brook Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rope (v.fact "rafi-penn-jump-rope")
      rafi (v.fact "rafi-penn")
      elin (v.fact "elin-venn")
      mara (v.fact "mara-venn")
      home (v.fact "alderbank-23-brook-turn")
      road (v.fact "brook-turn")
      row (v.fact "miller-row"))

(assert (= (rope.attribute "base") "cotton"))
(assert (= (rope.one "owner") rafi.id))
(assert (rope.allowed? "shift" rafi.id))
(assert (and (= (get rafi.fields "pronouns") "he")
             (= (get elin.fields "pronouns") "she")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")
             (in row.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("rafi-penn-jump-rope" "rafi-penn" "elin-venn"
                     "mara-venn" "alderbank-23-brook-turn"
                     "brook-turn" "miller-row")
      patch "brook-pictures-patch"
      curb "brook-pictures-curb"
      crate "brook-pictures-crate"
      stool "brook-pictures-stool"
      paper "brook-pictures-paper")

(defn things-place [w]
  (+ (at-item w rope.id) " " (at-item w paper) " " (at-item w crate)))

(defn rafi-memory [w]
  (if (in "rafi-memory" w.story)
    "Rafi remembers a clear jump first and the rope catching at the crate afterward. He wants Mara to hear about his jump."
    "Rafi hasn't yet said which part of yesterday he remembers first."))

(defn elin-memory [w]
  (if (in "elin-memory" w.story)
    "Elin remembers the rope catching first and a clear jump afterward. She wants Mara to hear about the catch."
    "Elin hasn't yet said which part of yesterday she remembers first."))

(defn paper-state [w]
  (cond
    (in "unfold-paper" w.story)
      "The paper has two pictures: a rope at the crate and a rope over Rafi's head. There is no arrow or number to show their order."
    (in "shift-crate" w.story)
      "A folded paper has come out from under the crate. Its pictures haven't been opened yet."
    True
      "A corner of paper is caught under the crate. Its pictures can't yet be seen."))

(defn choice-state [w]
  (cond
    (in "tell-catch" w.story)
      "You told Mara about the catch. The pictures didn't settle when it happened."
    (in "tell-jump" w.story)
      "You told Mara about the clear jump. The pictures didn't settle when it happened."
    (in "choose-catch" w.story)
      "You chose to tell Mara about the catch, but haven't told her yet."
    (in "choose-jump" w.story)
      "You chose to tell Mara about the clear jump, but haven't told her yet."
    True
      "You haven't chosen which part to tell Mara."))

(defn gap-state [w]
  (if (in "shift-crate" w.story)
    "The crate is at the curb, and the paper is on the patch where the crate stood."
    "The crate is on the patch. Its weight holds a corner of paper against the paving."))

(setv story-type
  (connected-story
    "Two Pictures at Brook Turn"
    road.id
    "A corner of paper jumps in the breeze, but a crate won't let it go. Rafi stands beside it with his red jump rope in his hands. Elin says the paper may be their pictures from yesterday. ‘The catch came first,’ she says. ‘No, the jump did,’ says Rafi. Mara is nearby, waiting to hear what they found so funny."
    "Free the pictures, find out what they show, and choose a part of yesterday to tell Mara."
    {"catch-end" #("catch-told" "The rope lies on the stool, and Mara has heard about the catch.")
     "jump-end" #("jump-told" "Rafi has his rope, and Mara has heard about the clear jump.")}

    #(
      (Beat "try-gap" "try-gap" rafi.id
        "You reach for the little corner. It slips from your fingers with a dry rasp; the crate is too heavy on top of it. Rafi catches his breath. ‘Don't pull it in half! Elin drew on that.’ He lowers his rope and points to the other side of the crate. There isn't room for your hand between the wood and the paving."
        "The first attempt failed; the paper is still under the crate."
        :pattern "try the gap with ?thing")

      (Beat "rafi-memory" "rafi-memory" rafi.id
        "Rafi makes a small jump without turning his rope. ‘I went right over it. Then it caught on the box,’ he says. His voice is low, but his boots land with a good thump. He wants Mara to hear about the jump because he had been trying to do it. He is quite sure about the order, though he hasn't looked at the pictures yet."
        "Rafi remembered the clear jump before the catch."
        :after #("try-gap") :pattern "hear the jump from ?thing")

      (Beat "elin-memory" "elin-memory" elin.id
        "Elin shakes her head. ‘I saw the rope catch first. Then he tried again, and over it went!’ She grins at Rafi. She wants Mara to hear about the catch because Rafi's face at that moment made them both laugh. Rafi folds his arms around his rope. ‘We had a laugh at the jump too,’ he says. Neither friend is ready to give way."
        "Elin remembered the catch before the clear jump."
        :after #("rafi-memory") :pattern "hear the catch from ?thing")

      (Beat "test-view" "test-view" elin.id
        "Elin stands on the far side of the crate, where she says she stood yesterday. Rafi holds his rope low on the near side. From Elin's place, the wood hides the middle of the red cord. ‘Oh,’ she says. ‘I could see it at the end, but not all the way across.’ She still remembers the catch first; she is less sure what she missed."
        "The crate blocked part of Elin's view in the present test."
        :after #("elin-memory") :pattern "test the view with ?thing")

      (Beat "shift-crate" "shift-crate" crate
        "You push the crate toward the curb. It scrapes over the paving, then settles with a hollow knock. The paper stays behind on the clear patch, folded and a little dusty at one corner. Rafi bends to look, keeping his rope in his hands. ‘That's ours!’ Elin points to a pencil line on the outside, but the fold hides the pictures."
        "You moved the crate to the curb and freed the paper."
        :after #("test-view") :reveal #(#(crate curb) #(paper patch))
        :pattern "slide aside ?thing")

      (Beat "unfold-paper" "unfold-paper" paper
        "You open the paper on the patch. On one side a red line touches a square box; on the other, a red curve goes over a small figure. ‘That's you,’ Elin tells Rafi. ‘We drew both after we stopped.’ Rafi looks for an arrow between them. There isn't one, nor a number. The pictures show the two things, but not which came first."
        "The pictures show a catch and a jump without their order."
        :after #("shift-crate") :pattern "unfold the pictures on ?thing")

      (Beat "mara-wish" "mara-wish" mara.id
        "Mara comes closer when Elin calls her. She studies the pencil marks without turning the paper over again. ‘I only saw you both laugh from farther down the street,’ she says. ‘Tell me one part so I can picture it.’ She doesn't know the order either. Rafi points at the red curve; Elin points at the square box."
        "Mara asked to hear one part; she did not see the order."
        :after #("unfold-paper") :pattern "invite ?thing to see the pictures")

      (Beat "compare" "compare" elin.id
        "You ask Elin to put the two pictures side by side in her mind. She taps the crease. ‘We can tell Mum about the catch or the jump. We just can't use this to say which was first.’ Rafi nods slowly. ‘Tell her I got over it, please.’ Elin says, ‘The catch was funny too.’ Both wait for your choice."
        "Elin and Rafi offered two parts to tell without claiming an order."
        :after #("mara-wish") :pattern "compare the pictures with ?thing")

      (Beat "choose-catch" "choose-catch" elin.id
        "You choose Elin's part: the rope catching at the crate. Elin smiles, then points to the little square in the picture. Rafi asks if he can lay out the rope so Mara can see how low it was. ‘Yes,’ says Elin, ‘but don't catch it again!’ Rafi still has the rope in his hands; choosing hasn't moved it."
        "You chose the catch; Rafi still has his rope."
        :after #("compare") :group "part-choice"
        :pattern "choose the catch with ?thing")

      (Beat "lay-rope" "lay-rope" rafi.id
        "Rafi lays his red cotton rope across the low stool. Its gray ends rest on the wood, and the middle hangs in a shallow curve. He keeps his hands clear so Mara can see it. ‘It was down here when it caught,’ he says. The stool is away from the crate, so this is a way to show the rope, not another catch."
        "Rafi moved his rope from his hands onto the stool."
        :after #("choose-catch") :reveal #(#(rope.id stool))
        :pattern "lay out the rope with ?thing")

      (Beat "show-catch" "show-catch" mara.id
        "You point from the red line in the picture to the rope on the stool. Mara bends to bring her eyes close to the wood. ‘That little line is the rope against the box?’ Elin says yes, and traces beside it with a finger. Rafi shows the height with his hand. Nobody needs to pull the rope against the crate to explain."
        "Mara saw the picture and the rope laid out for the catch."
        :after #("lay-rope") :pattern "show the catch picture to ?thing")

      (Beat "tell-catch" "tell-catch" mara.id
        "‘The rope caught on the crate,’ you tell Mara. ‘Elin saw it and they both had a laugh.’ Elin makes the face she remembers Rafi making: wide eyes and a round mouth. Mara laughs too. Rafi tries the face himself, then says, ‘I did jump over it as well.’ You show Mara the other picture, without saying that it proves when the jump happened."
        "You told Mara about the catch, without settling its order."
        :after #("show-catch") :pattern "tell the catch to ?thing")

      (Beat "catch-end" "catch-end" rafi.id
        "Rafi leaves the rope on the stool for a little longer and looks at the two pictures. ‘Next time we could draw an arrow,’ he says. Elin points in one direction; he points in the other. Their hands meet over the crease, and both laugh again. Mara asks to see the funny face once more. Rafi gives her an even rounder mouth."
        "The catch was told, and the rope remains on the stool."
        :after #("tell-catch") :pattern "finish the catch story with ?thing")

      (Beat "choose-jump" "choose-jump" rafi.id
        "You choose Rafi's part: the clear jump. His quick smile comes back. ‘I can show her how high my hands went,’ he says. Elin offers to stand where Mara can see the curve of the rope. Rafi agrees, but he hasn't put the rope down or turned it yet. The picture is still open on the patch."
        "You chose the jump; Rafi still has his rope."
        :after #("compare") :group "part-choice"
        :pattern "choose the jump with ?thing")

      (Beat "place-rope" "place-rope" rafi.id
        "Rafi lays his rope in a red curve beside the curb, clear of the crate. He steps back and lifts his empty hands over his head. ‘Up here, then under my boots,’ he says. Elin stands beside Mara and follows the curve with her eyes. The rope lies still; Rafi is showing the shape, not claiming to have jumped again."
        "Rafi moved his rope from his hands to the curb."
        :after #("choose-jump") :reveal #(#(rope.id curb))
        :pattern "make the rope curve with ?thing")

      (Beat "gather-rope" "gather-rope" rafi.id
        "Rafi gathers the rope from beside the curb, one gray end and then the other. Elin holds her hands up to copy the curve he showed. From beside Mara she can see both of his hands; the crate no longer stands between them and the patch. ‘That's better than my view yesterday,’ she says. Rafi keeps the rope with him."
        "Rafi picked up his rope; Elin saw the shape from beside Mara."
        :after #("place-rope") :reveal #(#(rope.id rafi.id))
        :pattern "gather the rope with ?thing")

      (Beat "tell-jump" "tell-jump" mara.id
        "‘Rafi jumped right over the rope,’ you tell Mara. ‘He wanted you to hear about that.’ Rafi lifts his hands again, and Elin gives a little hop for him. Mara smiles. ‘I can picture it now.’ Elin points out the other picture too: the rope caught at the crate. You don't say which happened first, because the pictures don't show that."
        "You told Mara about the clear jump, without settling its order."
        :after #("gather-rope") :pattern "tell the jump to ?thing")

      (Beat "jump-end" "jump-end" rafi.id
        "Rafi holds his rope close and gives Mara a small bow. ‘Next time I'll show you a real one,’ he says. Elin asks whether she can draw that one too, and he says yes, if she draws his boots big enough. Mara looks at the little boots in the picture and presses her lips together, trying not to laugh."
        "The jump was told, and Rafi holds his rope."
        :after #("tell-jump") :pattern "finish the jump story with ?thing")

      (Beat "ask-view" "ask-view" elin.id
        "Elin points to where she stood for the test. ‘The crate hid the middle from there. Yesterday I saw an end move, and I thought I knew what the whole rope was doing.’ She rubs a dusty finger on her sleeve. ‘I still remember the catch first. I just can't say the hidden bit proves it.’ She looks at Rafi, who gives her a nod."
        "Elin separated what she saw yesterday from the present test."
        :after #("test-view") :pattern "ask ?thing about her view")

      (Beat "ask-drawing" "ask-drawing" paper
        "The crease runs between the two pencil pictures. Elin says they made them after they had finished, while Rafi held the paper flat. ‘I drew the box and he drew the big red curve.’ Rafi adds a finger beside the boots of the little figure, without making a new mark. Neither picture has an arrow. The crease alone doesn't say which to read first."
        "Elin and Rafi explained the two pictures without numbers."
        :after #("unfold-paper") :pattern "study the crease on ?thing")

      (Beat "ask-rope" "ask-rope" rafi.id
        "Rafi says the red rope is his. ‘I can move it. Please ask me if you want to use it.’ He shows you the firm grip he uses when he skips, with his hands a little apart. Elin says she likes the gray ends because she can spot them when the red middle is low. Rafi gives her a quick smile."
        "Rafi explained whose rope it is and how he grips it."
        :after #("rafi-memory") :pattern "ask ?thing about his rope")
    )

    :rooms [road.id row.id home.id]
    :closed [home.id]
    :cast {rafi.id road.id elin.id road.id mara.id road.id}
    :props {rope.id rafi.id patch road.id curb road.id crate patch
            stool road.id paper None}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
        "A patch of paving beside the path.")
      curb (Entity "feature" "the curb" #("curb")
        "A low curb beside the paved street.")
      crate (Entity "feature" "the wooden crate" #("crate" "box")
        "A low wooden crate with broad sides.")
      stool (Entity "feature" "the low stool" #("stool")
        "A low wooden stool beside the path.")
      paper (Entity "feature" "the picture paper" #("paper" "pictures")
        "A piece of paper with a crease across the middle.")}
    :fixtures [rope.id patch curb crate stool paper]
    :open-holders {patch "on" curb "on" stool "on"}
    :aliases {rafi.id #("rafi") elin.id #("elin") mara.id #("mara")
              rope.id #("rope" "jump rope")}
    :answers {"where are the things" things-place
              "what did rafi remember" rafi-memory
              "what did elin remember" elin-memory
              "what do the pictures show" paper-state
              "what did you choose" choice-state
              "what blocks the paper" gap-state
              "where is rafis rope" (fn [w] (at-item w rope.id))}
    :village v))

(setv common
  #("try the gap with rafi"
    "hear the jump from rafi"
    "hear the catch from elin"
    "test the view with elin"
    "where are the things"
    "slide aside crate"
    "where are the things"
    "unfold the pictures on paper"
    "invite mara to see the pictures"
    "compare the pictures with elin"))

(setv catch-route
  #("what did you choose"
    "choose the catch with elin"
    "what did you choose"
    "where are the things"
    "lay out the rope with rafi"
    "where are the things"
    "show the catch picture to mara"
    "tell the catch to mara"
    "what did you choose"
    "finish the catch story with rafi"))

(setv jump-route
  #("what did you choose"
    "choose the jump with rafi"
    "what did you choose"
    "where are the things"
    "make the rope curve with rafi"
    "where are the things"
    "gather the rope with rafi"
    "where are the things"
    "tell the jump to mara"
    "what did you choose"
    "finish the jump story with rafi"))

(setv walkthroughs
  {"catch-end" (+ common catch-route)
   "jump-end" (+ common jump-route)})

(setv optional-walkthroughs
  {"catch-end" (+ common
                  #("ask elin about her view"
                    "study the crease on paper"
                    "ask rafi about his rope"
                    "what do the pictures show")
                  catch-route)
   "jump-end" (+ common
                 #("ask rafi about his rope"
                   "ask elin about her view"
                   "study the crease on paper"
                   "what do the pictures show")
                 jump-route)})

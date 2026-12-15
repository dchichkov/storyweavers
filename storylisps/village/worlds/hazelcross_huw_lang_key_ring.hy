"An improvised handle for Inez's bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "huw-lang-key-ring")
      huw (v.fact "huw-lang")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-23-clock-lane")
      road (v.fact "clock-lane"))

(assert (= (ring.one "owner") huw.id))
(assert (and (= (ring.attribute "base") "steel")
             (ring.allowed? "lend" huw.id)))
(assert (and (= (get huw.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")
             (in inez.id (huw.targets "neighbor"))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "hazel-crescent" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("huw-lang-key-ring" "huw-lang" "inez-vega"
                     "hazelcross-23-clock-lane" "clock-lane")
      patch "inez-cord-patch"
      bag "inez-cord-bag"
      cord "inez-cord-end"
      list-sheet "inez-cord-list"
      strip "inez-cord-strip"
      knot "inez-cord-knot")

(defn ring-place [w]
  (at-item w ring.id))

(defn bag-place [w]
  (at-item w bag))

(defn caught-state [w]
  (cond
    (in "ring-pull" w.story)
      "The cord around Huw's ring has pulled tight. The ring is still on the cord."
    (in "ring-thread" w.story)
      "The cord is tied around Huw's ring, but the knot has not been pulled tight."
    (in "strip-thread" w.story)
      "The cloth strip is tied around the cord. Huw's ring is not caught in it."
    True
      "Huw's ring is not caught. The small knot on Inez's bag is still closed."))

(defn list-state [w]
  (cond
    (in "spread-list" w.story)
      "Inez's list is open on the pavement beside the bag."
    (or (in "ring-pull" w.story) (in "strip-pull" w.story))
      "Inez has taken her list out and set it on the bag."
    True
      "The list is inside the closed bag. Inez cannot read it yet."))

(defn huw-plan [w]
  (cond
    (in "ring-pull" w.story)
      "Huw wants to get his book from home, but his key ring is caught on the bag. He has agreed to wait while they free it later."
    (in "ring-loan" w.story)
      "Huw lent you his ring for the cord. He still wants to go home for his book."
    (in "choose-ring" w.story)
      "Huw agreed to lend his ring for the cord. He has not handed it over yet."
    (in "choose-strip" w.story)
      "Huw is keeping his ring while Inez tries the cloth strip. He wants to go home for his book."
    True
      "Huw wants to help Inez and then go home for his book."))

(defn cord-state [w]
  (cond
    (in "ring-pull" w.story)
      "The bag's slip knot opened, but the knot around the ring drew tight."
    (in "strip-pull" w.story)
      "The bag's slip knot opened when the strip was pulled. The strip remains tied to the cord."
    (in "try-cord" w.story)
      "Inez tried the short cord end. Her fingers slipped and the bag stayed closed."
    (in "catch-bag" w.story)
      "The short cord end is beside the closed bag."
    True
      "The cord is drawn tight around the bag, with a short end left out."))

(setv story-type
  (connected-story
    "Inez and the Borrowed Ring"
    road.id
    "A small cloth bag slips out of Inez Vega's hand on Clock Lane. Its cord is drawn so tight that she cannot get at the list inside. Huw Lang is beside her, on his way home for a book. His key ring has an unexpected use, but he needs it too. The bag is still falling; you have a chance to catch it."
    "Help Inez open her bag and get her list, with or without Huw's key ring."
    {"ring-end" #("ring-on-cord" "Inez can read her list. Huw waits with his key ring caught on the bag's cord.")
     "strip-end" #("strip-on-cord" "Inez can read her list. The cloth strip stays on the cord, and Huw keeps his key ring.")}
    #(
      (Beat "catch-bag" "catch-bag" inez.id
        "You reach for the bag. Inez reaches too, but it slips between your hands and lands on the pavement with a soft thump. Nothing comes out: the cord has held the mouth shut. Inez gives a short laugh. ‘That wasn't the catch I had in mind.’ Huw steps back to give you both room, and Inez points to the little end of cord."
        "The catch failed and the bag landed on the pavement."
        :reveal #(#(bag patch))
        :pattern "catch the bag with ?thing")

      (Beat "try-cord" "try-cord" inez.id
        "Inez kneels and pinches the cord end between finger and thumb. ‘Just a little pull,’ she says. Her fingers slide off. She tries again, harder, and the end disappears against the knot. The bag does not open. Huw offers his hand, but Inez shakes her head. ‘I want to find a way I can pull it myself.’"
        "Inez tried the short cord; her fingers slipped."
        :after #("catch-bag")
        :pattern "try the cord with ?thing")

      (Beat "show-huw" "show-huw" huw.id
        "You show Huw the short end against the knot. He crouches, looking closely. ‘A bigger handle might do it,’ he says in his low voice. He takes his small steel key ring out of his pocket. His home key is on it. Inez looks from the ring to the bag. ‘Could the cord go through that?’ she asks. Huw turns the ring in his hand."
        "Huw saw the cord and showed his key ring."
        :after #("try-cord")
        :pattern "show the cord to ?thing")

      (Beat "lift-cord" "lift-cord" inez.id
        "You lift the cord end with a fingertip while Inez holds the bag still. There is enough end to tie a small handle onto it, though not enough for her to get a good grip. You let it rest again. ‘That is the end that opens the slip knot,’ she says. ‘The other one only draws the mouth more tightly shut.’"
        "The visitor found the end that opens the slip knot."
        :after #("show-huw")
        :pattern "lift the cord beside ?thing")

      (Beat "weigh-handles" "weigh-handles" inez.id
        "Inez feels in her pocket and finds a narrow strip of cloth. ‘We could tie this on instead,’ she says. Huw holds up his ring: its smooth steel would make a firm little handle. The cloth would be softer and need folding. Inez wants to do the pulling herself. Huw wants his key back when she is done. Neither handle is on the cord yet."
        "Inez and Huw offered two different handles."
        :after #("lift-cord")
        :pattern "weigh the handles with ?thing")

      (Beat "choose-ring" "choose-ring" huw.id
        "You suggest Huw's ring. He looks at Inez, who nods. ‘I can get a finger through that,’ she says. Huw agrees to lend it for the pull, though he would like to get home for his book soon. He keeps the ring in his hand for the moment. Inez holds the short end of cord ready beside the bag."
        "Huw agreed to lend the ring; he still holds it."
        :after #("weigh-handles") :group "handle-choice"
        :pattern "choose the steel handle with ?thing")

      (Beat "ring-loan" "ring-loan" huw.id
        "Huw puts the key ring in your hand. It is light and cool, with his home key on it. ‘Please give it back when you've finished,’ he says. Inez steadies the bag on the pavement and keeps the short cord end clear. You hold the ring above it, looking for enough room to tie the cord without pulling the bag closed again."
        "Huw lent the actual key ring to the visitor."
        :after #("choose-ring") :reveal #(#(ring.id "pack"))
        :pattern "accept the ring from ?thing")

      (Beat "ring-thread" "ring-thread" inez.id
        "You pass the short cord end through Huw's ring and tie it around the steel. Inez keeps the other end still so the bag's mouth does not close any more tightly. The ring hangs from the cord, with Huw's key beside it. Inez puts a finger through the ring. ‘That's much easier to hold,’ she says, but she has not pulled yet."
        "The visitor tied the ring to the cord."
        :after #("ring-loan") :carry #(ring.id)
        :reveal #(#(ring.id cord))
        :pattern "thread the ring beside ?thing")

      (Beat "ring-pull" "ring-pull" inez.id
        "Inez pulls the ring. The bag's slip knot opens at once, and she lifts out her folded list and sets it on the bag. ‘There!’ Then Huw reaches for his ring. The little knot you tied around it has pulled hard against the steel. He picks at it, but it does not come loose. His home key hangs from the caught ring."
        "The bag opened, but the ring became caught."
        :after #("ring-thread")
        :reveal #(#(list-sheet bag) #(knot cord))
        :pattern "pull the steel handle with ?thing")

      (Beat "study-knot" "study-knot" huw.id
        "Huw turns the knot toward the light without pulling on his key. ‘I thought we'd have it off in a moment,’ he says. ‘I was wrong.’ The cord has drawn into a small hard knot around the ring. Inez offers to work it loose with him. He looks toward home, then sits beside the bag. His book will have to wait."
        "Huw found that freeing his ring will take time."
        :after #("ring-pull")
        :pattern "study the tight knot with ?thing")

      (Beat "ring-end" "ring-end" inez.id
        "Inez opens her list on top of the bag. Huw stays beside her, with his key still on the ring and the ring still tied to the cord. ‘Read first,’ he says. ‘Then we'll try the knot together.’ She points to a line and smiles. ‘I can tell you what I came out for now.’ The pavement holds the bag steady between them."
        "Inez can read; Huw's ring remains caught on the cord."
        :after #("study-knot")
        :pattern "leave the knot for later with ?thing")

      (Beat "choose-strip" "choose-strip" inez.id
        "You suggest the cloth strip. Inez folds it across her fingers and nods. ‘It won't be as firm as the ring, but I can make the loop bigger.’ Huw puts his hand around his keys. He is glad to keep them for his trip home, though he watches the little cord with interest. Inez has not tied the strip on yet."
        "Inez chose the strip; it is not on the cord yet."
        :after #("weigh-handles") :group "handle-choice"
        :pattern "choose the cloth handle with ?thing")

      (Beat "get-strip" "get-strip" inez.id
        "Inez takes the cloth strip from her pocket and gives it to you. It is narrow and soft, with a fold along one edge. ‘Make the loop wide enough for two fingers, please,’ she says. Huw holds the bag still while you fold the strip. His ring remains in his hand; the loose cord end is ready for your knot."
        "Inez gave the visitor the cloth strip."
        :after #("choose-strip") :reveal #(#(strip "pack"))
        :pattern "accept the cloth from ?thing")

      (Beat "strip-thread" "strip-thread" inez.id
        "You fold the strip into a loop and tie it to the short cord end. Inez tries the loop with two fingers. It bends under her hand, so you make it a little wider before she pulls. Huw lets go of the bag once she has a grip. The strip is now on the cord; the bag is still shut."
        "The visitor tied a cloth loop to the cord."
        :after #("get-strip") :carry #(strip)
        :reveal #(#(strip cord))
        :pattern "tie the cloth beside ?thing")

      (Beat "strip-pull" "strip-pull" inez.id
        "Inez pulls the cloth loop slowly. For a moment the bag moves instead of the knot. Huw steadies it with one hand, and she pulls again. The slip knot gives. Inez opens the mouth, takes out her folded list and lays it on the bag. The strip is still tied to the cord. Huw lifts his keys and gives them a little shake."
        "Inez opened the bag with the strip and took out her list."
        :after #("strip-thread")
        :reveal #(#(list-sheet bag))
        :pattern "pull the cloth handle with ?thing")

      (Beat "spread-list" "spread-list" inez.id
        "A breeze lifts the corner of the list as Inez unfolds it. You offer a hand, and she passes you one edge. Together you spread it on the clear pavement beside the bag. Huw rests a finger on the other corner. ‘Now I can see the whole thing,’ Inez says. The cloth handle stays on the cord, ready for her next pull."
        "The list was spread on the pavement."
        :after #("strip-pull") :reveal #(#(list-sheet patch))
        :pattern "spread the list with ?thing")

      (Beat "strip-end" "strip-end" huw.id
        "Inez reads a line aloud, then taps the paper. ‘That's the one I wanted.’ Huw takes his finger off the corner once she has it in hand. His key ring is still with him, and the cloth loop remains tied to the bag. ‘I'll fetch my book,’ he says. Inez thanks him and asks you to hold the list a moment longer."
        "Inez has her list; Huw keeps his ring."
        :after #("spread-list")
        :pattern "send home the keys with ?thing")

      (Beat "list-story" "list-story" inez.id
        "‘I wrote the list this morning,’ Inez says. ‘I thought I'd remember the middle line, and then I got as far as the lane and it was gone from my head.’ She smiles at her own account. ‘The paper remembers better than I do today.’ Huw says he sometimes folds a page just to find the right place again."
        "Inez explained why the list matters to her."
        :after #("weigh-handles")
        :pattern "ask ?thing about the list")

      (Beat "ring-story" "ring-story" huw.id
        "Huw tells you that the ring normally has a place on a hook at home. ‘I brought it out because I need my key,’ he says. ‘I didn't come out looking for a job for the ring.’ He smiles at Inez. She says a small thing can be useful in more than one way, if its owner agrees to the use."
        "Huw described bringing his ring from home."
        :after #("weigh-handles")
        :pattern "ask ?thing about the ring")

      (Beat "cord-story" "cord-story" inez.id
        "Inez shows you with her fingers how short a piece of cord she tried to grip. ‘I thought pulling harder would help,’ she says. ‘All I did was lose the end against the knot.’ She rubs her thumb and finger together. Huw nods. He saw her fingers slip, though he could not feel the cord himself."
        "Inez described her earlier attempt at the cord."
        :after #("try-cord")
        :pattern "ask ?thing about her first pull")

      (Beat "book-story" "book-story" huw.id
        "Huw says the book at home has a loose page he wants to look at. ‘I work with books, so I keep noticing things like that,’ he says. He makes a small folding motion with his hands, then lets them fall. Inez grins. ‘And I keep putting things in bags. Between us, we ought to have known about that knot.’"
        "Huw explained why he wants his book."
        :after #("show-huw")
        :pattern "ask ?thing about his book")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {huw.id road.id inez.id road.id}
    :props {ring.id huw.id patch road.id bag inez.id cord bag
            list-sheet None strip None knot None}
    :local {
      patch (Entity "feature" "the clear pavement" #("pavement" "patch")
                    "A clear patch of pavement beside the lane.")
      bag (Entity "feature" "Inez's bag" #("bag" "cloth bag")
                  "A small cloth bag with a cord around its mouth.")
      cord (Entity "feature" "the short cord" #("cord" "cord end")
                   "The short end of the bag's cord can be tied to a handle.")
      list-sheet (Entity "feature" "Inez's list" #("list" "paper")
                         "A sheet of paper with Inez's writing on it.")
      strip (Entity "feature" "the cloth strip" #("strip" "cloth")
                    "A narrow strip of soft cloth.")
      knot (Entity "feature" "the tight knot" #("knot")
                   "A small knot drawn hard around Huw's ring.")}
    :fixtures [ring.id patch bag cord list-sheet strip knot]
    :open-holders {patch "on" bag "on" cord "on"}
    :aliases {huw.id #("huw") inez.id #("inez") ring.id #("key ring" "ring")}
    :answers {"where is huws key ring" ring-place
              "where is the bag" bag-place
              "what is caught" caught-state
              "where is the list" list-state
              "what does huw want" huw-plan
              "what happened to the cord" cord-state}
    :village v))

(setv questions #("where is huws key ring?"
                  "where is the bag?"
                  "what is caught?"
                  "where is the list?"
                  "what does huw want?"
                  "what happened to the cord?"))

(setv common
  (+ #("catch the bag with inez") questions
     #("try the cord with inez") questions
     #("show the cord to huw") questions
     #("lift the cord beside inez") questions
     #("weigh the handles with inez") questions))

(setv ring-route
  (+ #("choose the steel handle with huw") questions
     #("accept the ring from huw") questions
     #("thread the ring beside inez") questions
     #("pull the steel handle with inez") questions
     #("study the tight knot with huw") questions
     #("leave the knot for later with inez") questions))

(setv strip-route
  (+ #("choose the cloth handle with inez") questions
     #("accept the cloth from inez") questions
     #("tie the cloth beside inez") questions
     #("pull the cloth handle with inez") questions
     #("spread the list with inez") questions
     #("send home the keys with huw") questions))

(setv walkthroughs
  {"ring-end" (+ common ring-route)
   "strip-end" (+ common strip-route)})

(setv optional-walkthroughs
  {"ring-end"
    (+ common
       #("ask inez about the list"
         "ask huw about the ring"
         "ask inez about her first pull"
         "ask huw about his book")
       ring-route)
   "strip-end"
    (+ common
       #("ask huw about his book"
         "ask inez about her first pull"
         "ask huw about the ring"
         "ask inez about the list")
       strip-route)})

"A paper boat gives Tom and Ray a story with two endings."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "tom-soto-rain-hat")
      tom (v.fact "tom-soto")
      ray (v.fact "ray-soto")
      home (v.fact "maplefold-21-maple-drive")
      road (v.fact "maple-drive")
      boat "rain-story-paper-boat"
      curb "rain-story-curb"
      mat "rain-story-card-mat"
      island "rain-story-paper-island")

(assert (= (hat.one "owner") tom.id))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "blue")
             (= (hat.attribute "form") "cap")))
(assert (and (hat.allowed? "lend" tom.id)
             (= (hat.one "kept-at") home.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get ray.fields "pronouns") "he")
             (in tom.id (ray.targets "parent"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("tom-soto-rain-hat" "tom-soto" "ray-soto"
                     "maplefold-21-maple-drive" "maple-drive"))

(defn hat-place [w]
  (at-item w hat.id))

(defn boat-place [w]
  (at-item w boat))

(defn prank-state [w]
  (if (in "miss-boat" w.story)
    "Ray tried to catch the paper boat when Tom sent it out of his sleeve. Ray missed, and it fell by the curb. That was before anything else happened to it."
    "Tom has a paper boat in his sleeve. Ray has not tried to catch it yet."))

(defn loan-state [w]
  (if (in "lend-cap" w.story)
    "Tom lent you his rain hat for this story. He asked you to give it back when the game is over."
    "Tom has not yet lent you his rain hat."))

(defn choice-state [w]
  (cond
    (in "choose-lake" w.story) "You chose the lake ending: in the story, the cap can be a boat."
    (in "choose-roof" w.story) "You chose the roof ending: in the story, the cap can be a roof."
    (in "story-choice" w.story) "The snail is waiting for you to choose a boat or a roof. Neither choice has been made yet."
    True "The story has not reached its choice yet."))

(defn snail-state [w]
  (cond
    (in "lake-end" w.story) "In the lake ending, the snail gets a boat and the soup goes along for the ride."
    (in "roof-end" w.story) "In the roof ending, the snail gets a roof and the soup stays on the island."
    (in "story-choice" w.story) "The snail has a bowl of soup and no dry place to eat it. The ending is still being made."
    (in "story-start" w.story) "Tom's snail has sent a letter to the rain and is waiting for an answer."
    True "Tom has not started the snail story yet."))

(setv story-type
  (connected-story
    "Tom and the Letter from the Rain"
    road.id
    "On Maple Drive, Tom holds one hand behind his back. Ray watches his sleeve with deep doubt. ‘A letter from the rain,’ Tom says, and a little paper boat jumps into view. Ray reaches for it. The boat is still in Tom's hand for a moment, and Tom's quick smile gives away the joke."
    "Help Tom and Ray tell a story, and use Tom's rain hat to change its ending."
    {"lake-end" #("snail-boat" "The snail's boat story has an ending of its own.")
     "roof-end" #("snail-roof" "The snail's roof story has an ending of its own.")}
    #(
      (Beat "miss-boat" "miss-boat" ray.id
        "You reach out with Ray, but Tom gives the paper boat a little flick first. Ray closes his hands on air. The boat turns once and lands beside the curb. ‘The rain writes very fast,’ Tom says. Ray looks at his empty hands, then laughs. ‘It also spells very badly.’ The boat lies where it fell."
        "Ray missed the boat, which fell beside the curb."
        :reveal #(#(boat curb))
        :pattern "catch the letter with ?thing")

      (Beat "rescue-boat" "rescue-boat" ray.id
        "Ray has a piece of card on the path for his game. You lift the paper boat from beside the curb and set it on the card. Its pointed ends are still folded, though one is a little bent. ‘That was a very short trip,’ Ray says. Tom gives a small bow. ‘The rain has never been good at waiting.’"
        "You moved the paper boat from the curb to Ray's card."
        :after #("miss-boat")
        :reveal #(#(boat mat))
        :pattern "rescue the letter with ?thing")

      (Beat "story-start" "story-start" tom.id
        "Tom points to the boat and begins in a bright voice. ‘Once a snail wrote to the rain. Hello Rain, it said, please come on Tuesday. I have soup today. The rain wrote back at once: Hello Snail, I can't read a clock.’ Ray gives the boat a stern look. ‘Then the rain should ask someone who can,’ he says."
        "Tom began the story of a snail and a letter from the rain."
        :after #("rescue-boat")
        :pattern "hear the snail story from ?thing")

      (Beat "test-wind" "test-wind" ray.id
        "Ray decides the boat needs a little wind to bring the rain's letter home. He blows across the card. The boat skips off the edge and lands beside the curb again. Ray's smile slowly disappears. ‘I meant a little wind,’ he says. Tom crouches to see the bent point. It is still folded, but Ray's wind has not brought it home."
        "Ray's breath blew the boat off the card and back beside the curb."
        :after #("story-start")
        :reveal #(#(boat curb))
        :pattern "try the wind with ?thing")

      (Beat "show-cap" "show-cap" tom.id
        "Tom sets his blue rain hat on the card beside Ray's game. ‘Perhaps the snail needs something bigger than a letter,’ he says. The cap is light, with a round edge and gray trim. Ray looks from it to the boat by the curb. ‘Could the rain fit in that?’ Tom smiles. ‘In a story, I think it could try.’"
        "Tom set his rain hat on the card."
        :after #("test-wind")
        :reveal #(#(hat.id mat))
        :pattern "invite a bigger idea from ?thing")

      (Beat "restore-boat" "restore-boat" ray.id
        "You pick up the paper boat again and smooth its bent point with a finger. This time you set it farther from the edge of the card. Ray watches your hands. ‘I thought more wind would make it go where I wanted,’ he says. ‘It went where it wanted instead.’ He keeps his next breath to himself."
        "You returned the paper boat to the card."
        :after #("show-cap")
        :reveal #(#(boat mat))
        :pattern "settle the boat with ?thing")

      (Beat "lend-cap" "lend-cap" tom.id
        "Tom lifts the cap from the card and offers it to you. ‘You can borrow it for the story,’ he says. ‘Please give it back when we've finished.’ You take the soft nylon cap. Ray puts his hands behind his back, as if even his fingers might make another wind. Tom waits for you to decide what the cap might become."
        "Tom lent you his rain hat for the story."
        :after #("restore-boat")
        :reveal #(#(hat.id "pack"))
        :pattern "borrow the cap from ?thing")

      (Beat "story-choice" "story-choice" ray.id
        "Ray takes up the story in a low voice. ‘The rain came early. The snail had a bowl of soup and a very small island. The water came up and up.’ He points to a second piece of card beside the first. ‘The snail needs a boat, or a roof. You have the cap. Which ending shall we make?’"
        "Ray brought the snail to a choice between a boat and a roof."
        :after #("lend-cap")
        :pattern "hear the rest from ?thing")

      (Beat "choose-lake" "choose-lake" ray.id
        "You tell Ray that the snail should have a boat. He opens his mouth wide. ‘A boat big enough for the soup too?’ Tom says a snail would ask for that, of course. Ray points at the cap in your hands, but does not touch it. The paper boat stays on the card while you decide how to make the new boat."
        "You chose the boat ending without moving the cap or paper boat."
        :after #("story-choice")
        :group "rain-ending"
        :pattern "choose the boat ending with ?thing")

      (Beat "turn-cap" "turn-cap" tom.id
        "You turn the cap upside down and set it on the card. Its soft sides make a little hollow. Tom leans close and gives the edge a gentle tap. ‘A blue boat,’ he says. ‘The snail will need a very small spoon to row it.’ Ray holds up one finger as a spoon and makes the sound of slow oars."
        "You turned the cap over and set it on the card."
        :after #("choose-lake")
        :carry #(hat.id)
        :reveal #(#(hat.id mat))
        :pattern "turn the cap over with ?thing")

      (Beat "launch-letter" "launch-letter" hat.id
        "You lift the paper boat and set it inside the upside down cap. Ray bends down until his eyes are level with it. ‘The letter is coming too,’ he says. ‘The snail can read it on the way.’ Tom makes a tiny splash sound, then another. Ray tells him not to make the soup wet, and Tom stops at once."
        "You placed the paper boat inside the cap."
        :after #("turn-cap")
        :reveal #(#(boat hat.id))
        :pattern "sail the letter in ?thing")

      (Beat "lake-end" "lake-end" tom.id
        "Tom finishes in his best rain voice. ‘Hello Snail, I am sorry about the clock. Please accept this boat.’ Ray answers for the snail: ‘Thank you, but who packed the rain?’ They both stare at the paper letter in the cap. ‘Oh,’ says Tom. ‘That was me.’ Ray laughs so hard he has to hold his middle."
        "Tom and Ray finished the snail's boat story."
        :after #("launch-letter")
        :pattern "finish the boat story with ?thing")

      (Beat "choose-roof" "choose-roof" ray.id
        "You tell Ray that the snail should have a roof. He nods as if this is an important building job. ‘A roof for the soup too,’ he says. Tom offers to be the snail and holds very still. No one moves the cap yet. Ray points to the paper island and waits for you to make the first part of the ending."
        "You chose the roof ending without moving the cap or paper boat."
        :after #("story-choice")
        :group "rain-ending"
        :pattern "choose the roof ending with ?thing")

      (Beat "crown-tom" "crown-tom" tom.id
        "You set the cap on Tom's head. He draws his shoulders in and makes himself as small as he can. ‘I am a very large snail,’ he says. Ray walks around him with one hand over his mouth. ‘A very dry large snail.’ Tom tips his head to show how the round edge makes a little roof."
        "You placed Tom's cap on his head as the snail's roof."
        :after #("choose-roof")
        :carry #(hat.id)
        :reveal #(#(hat.id tom.id))
        :pattern "set the roof on ?thing")

      (Beat "move-letter" "move-letter" ray.id
        "You lift the paper boat from the first card and set it on the little island. Ray taps the island beside it. ‘That's the soup,’ he says. Tom, still being the snail, makes a slow trip with two fingers. ‘The letter can stay dry too,’ he says. Ray considers this and adds, ‘As long as it doesn't eat the soup.’"
        "You moved the paper boat onto the paper island."
        :after #("crown-tom")
        :reveal #(#(boat island))
        :pattern "set the letter on the island with ?thing")

      (Beat "roof-end" "roof-end" tom.id
        "Tom makes a soft rain sound over his own head. ‘Hello Snail, I have come early. May I share your roof?’ Ray answers at once: ‘Only if you leave your water outside.’ Tom looks up at the cap as far as his eyes will go. ‘I may need a bigger pocket,’ he says, and Ray nearly sits down as he laughs."
        "Tom and Ray finished the snail's roof story."
        :after #("move-letter")
        :pattern "finish the roof story with ?thing")

      (Beat "prank-detail" "prank-detail" ray.id
        "Ray tells you he saw a corner of paper at Tom's sleeve before the letter came into view. ‘I thought it was a bit of thread,’ he says. ‘Then he said rain, and I knew something was up.’ He holds his hands apart to show how close the catch was. ‘Well, I think it was close. You were watching too.’"
        "Ray described what he noticed before the missed catch."
        :after #("miss-boat")
        :pattern "ask ?thing about the surprise")

      (Beat "cap-detail" "cap-detail" tom.id
        "Tom says he brought the cap out from home before the game began. ‘It's a rain hat, not a real boat,’ he says. ‘But the blue is good for a bit of water in a story.’ He traces an oval in the air with his finger. Ray says an oval lake sounds much easier to row around than a square one."
        "Tom described the cap he brought out for the game."
        :after #("show-cap")
        :pattern "ask ?thing about the blue cap")

      (Beat "snail-detail" "snail-detail" ray.id
        "Ray says the snail likes soup because it can take a long time over one bowl. ‘A snail doesn't have to hurry to the bottom,’ he says. Tom asks what kind of soup it is. Ray thinks for a moment. ‘Rain soup, if the snail waits too long.’ Tom says that is the one kind he would rather not taste."
        "Ray added a detail about the snail's soup."
        :after #("story-start")
        :pattern "ask ?thing about the soup")

      (Beat "rain-detail" "rain-detail" tom.id
        "Tom gives the rain another voice, deep and slow. ‘I was only trying to help the garden,’ he says. Then he returns to his own voice. ‘The trouble is, the rain didn't ask the snail first.’ Ray suggests that the rain should write a longer letter. Tom says a longer letter might need an even bigger paper boat."
        "Tom gave the rain a voice and a reason for coming."
        :after #("story-start")
        :pattern "ask ?thing to speak as the rain")

      (Beat "idea-detail" "idea-detail" ray.id
        "Ray says that a boat and a roof would make the snail feel different. ‘In a boat, it could go and see what is on the other side. Under a roof, it could stay with its soup.’ He smiles at Tom. ‘Either way, the rain can still write a letter. It just has to learn to make the letters smaller.’"
        "Ray described what he likes about each kind of ending."
        :after #("story-choice")
        :pattern "ask ?thing about the endings")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {tom.id road.id ray.id road.id}
    :props {hat.id tom.id boat tom.id curb road.id mat road.id island road.id}
    :local {
      boat (Entity "feature" "the paper boat" #("paper boat" "letter")
        "A small folded paper boat, with two pointed ends.")
      curb (Entity "feature" "the curb" #("curb")
        "The low edge of the paved street.")
      mat (Entity "feature" "the card mat" #("card mat" "mat")
        "A piece of card Ray brought out for his game.")
      island (Entity "feature" "the paper island" #("paper island" "island")
        "A second small piece of card beside Ray's mat.")}
    :fixtures [boat curb mat island]
    :open-holders {curb "on" mat "on" island "on" hat.id "in"}
    :aliases {tom.id #("tom") ray.id #("ray") hat.id #("rain hat" "cap")}
    :answers {
      "where is toms rain hat" hat-place
      "where is the paper boat" boat-place
      "what happened to the letter" prank-state
      "did tom lend the hat" loan-state
      "which ending was chosen" choice-state
      "what is happening to the snail" snail-state}
    :village v))

(setv places #("where is the paper boat" "where is toms rain hat")
      common (+ #("catch the letter with ray")
                places
                #("rescue the letter with ray")
                places
                #("hear the snail story from tom"
                  "try the wind with ray")
                places
                #("invite a bigger idea from tom")
                places
                #("settle the boat with ray")
                places
                #("borrow the cap from tom")
                places
                #("hear the rest from ray"))
      lake-route (+ #("choose the boat ending with ray")
                    places
                    #("turn the cap over with tom")
                    places
                    #("sail the letter in rain hat")
                    places
                    #("finish the boat story with tom"))
      roof-route (+ #("choose the roof ending with ray")
                    places
                    #("set the roof on tom")
                    places
                    #("set the letter on the island with ray")
                    places
                    #("finish the roof story with tom")))

(setv walkthroughs
  {"lake-end" (+ common lake-route)
   "roof-end" (+ common roof-route)})

(setv optional-walkthroughs
  {"lake-end" (+ common
                  #("ask ray about the surprise"
                    "ask tom about the blue cap"
                    "ask ray about the soup"
                    "ask tom to speak as the rain"
                    "ask ray about the endings")
                  lake-route)
   "roof-end" (+ common
                  #("ask ray about the surprise"
                    "ask tom about the blue cap"
                    "ask ray about the soup"
                    "ask tom to speak as the rain"
                    "ask ray about the endings")
                  roof-route)})

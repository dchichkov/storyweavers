"An invitation, a blue arrow, and two places to begin."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bin (v.fact "willow-fuel-shed-dry-bin")
      street (v.fact "willow-run")
      shed (v.fact "willow-fuel-shed")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      beni (v.fact "beni-saab")
      road (v.fact "leat-road"))

(assert (= (get bin.fields "access") "staff"))
(assert (and (= (bin.one "building") shed.id)
             (= (bin.attribute "use") "wait")))
(assert (shed.allowed? "manage" liv.id))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get beni.fields "pronouns") "he")))
(assert (and (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("willow-fuel-shed-dry-bin" "willow-run"
                     "willow-fuel-shed" "liv-aster" "mo-aster"
                     "beni-saab" "leat-road")
      curb "arrow-incident-curb"
      patch "arrow-incident-patch"
      willow-tray "arrow-incident-willow-tray"
      leat-tray "arrow-incident-leat-tray"
      card "arrow-incident-invitation"
      counter "arrow-incident-blue-counter")

(defn invitation-place [w]
  (at-item w card))

(defn counter-place [w]
  (at-item w counter))

(defn beni-wait [w]
  (cond
    (in "beni-explains" w.story)
      "Beni says he read the invitation as a request to wait alone until the others were ready. He came early because he wanted time to help."
    (in "greet-beni" w.story)
      "Beni arrived early and is waiting outside. He has not yet explained how he read the invitation."
    True
      "Beni is waiting outside the shed. You have not asked him why."))

(defn mo-thought [w]
  (if (in "mo-arrow" w.story)
    "Mo says they thought Beni wanted to be alone. They drew the arrow after seeing him wait outside."
    "Mo has not yet told you what they thought about Beni's waiting."))

(defn liv-decision [w]
  (cond
    (in "tell-liv" w.story)
      "Liv has changed her mind: she wants to invite Beni to begin with them now, outside."
    (in "liv-words" w.story)
      "Liv meant Beni to join the game later. She thought a quiet wait would give him time before it began."
    True
      "Liv has not yet explained what she meant by her invitation."))

(defn place-choice [w]
  (cond
    (in "choose-willow" w.story)
      "Mo chose the tray on Willow Run. The position of the invitation can be checked separately."
    (in "choose-leat" w.story)
      "Mo chose the tray on Leat Road. The position of the invitation can be checked separately."
    (in "offer-places" w.story)
      "Mo has heard about both trays but has not chosen one."
    True
      "No place has been chosen for the game."))

(defn group-place [w]
  (if (in "carry-to-leat" w.story)
    "Liv, Mo and Beni went to Leat Road together."
    "Liv, Mo and Beni are on Willow Run."))

(setv story-type
  (connected-story
    "Mo's Arrow and Beni's Early Arrival"
    street.id
    "A card flaps against the curb on Willow Run. Mo has drawn a blue arrow on it, pointing toward the Willow Fuel Shed. Beni stands a little way off, his hands in his pockets. ‘I was early,’ he says. ‘I thought I'd better wait.’ Liv looks from him to Mo, who is holding a blue counter very tightly."
    "Find out what the invitation meant, then help Mo include Beni in a game outside."
    {"willow-end" #("game-on-willow" "The invitation and blue counter remain on the Willow Run tray as the game begins.")
     "leat-end" #("game-on-leat" "The invitation and blue counter remain on the Leat Road tray as the game begins.")}
    #((Beat "greet-beni" "greet-beni" beni.id
        "Beni gives a small wave. ‘Liv said to wait by the Dry Bin. I got here early, so I waited.’ His voice is low, but he sounds glad someone has come over. He points at the card lifting in the breeze. ‘That arrow showed up after I arrived. I wasn't sure whether it was for me.’"
        "Beni described arriving early and noticing Mo's arrow."
        :pattern "ask ?thing why he is waiting")

      (Beat "slide-card" "slide-card" mo.id
        "You slide the card off the curb and onto a clear patch of pavement. Mo puts a hand beside it until the breeze passes, then lifts their hand away. The blue arrow is easy to see now. ‘I drew that,’ they say. Beni leans forward to look, but he doesn't touch the card."
        "The visitor moved the invitation from the curb to the patch."
        :after #("greet-beni")
        :reveal #(#(card patch))
        :pattern "slide the card with ?thing")

      (Beat "mo-arrow" "mo-arrow" mo.id
        "Mo follows the blue line with a finger. ‘Beni stood all by himself. I thought he wanted to stay by himself, so I made him a place.’ They point toward the shed. ‘But Liv said the Dry Bin is inside. I don't know if the arrow helps at all.’ Their thumb rubs the blue counter."
        "Mo explained the mistake behind the arrow."
        :after #("slide-card")
        :pattern "ask ?thing about the arrow")

      (Beat "liv-words" "liv-words" liv.id
        "Liv reads the words on the card aloud: ‘Wait by the Dry Bin. We'll play when we're ready.’ She presses her lips together. ‘I meant outside, near the shed. I thought a quiet wait would be kind if Beni arrived before we'd set up.’ She had planned to invite him into the game later."
        "Liv explained what she meant by the invitation."
        :after #("slide-card")
        :pattern "read the invitation with ?thing")

      (Beat "beni-explains" "beni-explains" beni.id
        "‘I read it as “wait alone”,’ Beni says. ‘I didn't want to get in your way. But I came early because I hoped I could help make the game.’ He looks at Mo rather than the shed. ‘I wasn't waiting because I wanted to be alone.’ Mo stops rubbing the counter and listens."
        "Beni said he wanted to help, not wait alone."
        :after #("greet-beni" "liv-words")
        :pattern "ask ?thing what he hoped to do")

      (Beat "tell-liv" "tell-liv" liv.id
        "You tell Liv what Mo thought and what Beni wanted. Liv looks at the arrow, then at Beni. ‘Oh. My quiet wait made it look as if you didn't want company.’ She changes her mind about waiting until the game is ready. ‘Let's ask Beni to begin with us now. Mo, will you show him your counter?’"
        "Liv learned about the confusion and invited Beni to begin now."
        :after #("mo-arrow" "beni-explains")
        :pattern "tell ?thing what mo thought")

      (Beat "offer-places" "offer-places" mo.id
        "Mo shows Beni the blue counter. ‘It can start a trail,’ they say. Beni smiles. Liv points out a small tray on Willow Run and another on Leat Road, where they had left room for a game. ‘You choose where to begin, Mo. Beni can help us there.’ The card remains on the patch."
        "Mo heard two possible places for the game."
        :after #("tell-liv")
        :pattern "offer two places to ?thing")

      (Beat "choose-willow" "choose-willow" mo.id
        "Mo points to the Willow Run tray. ‘Here, please. Beni can see my arrow before I make another one.’ Beni agrees, and Liv steps aside to make room by the tray. No one moves the card yet. Mo holds the blue counter out on their palm, ready for the first part of the trail."
        "Mo chose the Willow Run tray; the invitation stayed on the patch."
        :after #("offer-places") :group "place-choice"
        :pattern "choose the willow tray with ?thing")

      (Beat "place-willow-card" "place-willow-card" mo.id
        "You lift the invitation from the patch and set it on the Willow Run tray. Mo turns the tray a little so Beni can see the arrow. ‘That was my wrong way,’ they say, and Beni gives a quiet laugh. The card lies flat, with its blue line facing all three of them."
        "The visitor placed the invitation on the Willow Run tray."
        :after #("choose-willow")
        :reveal #(#(card willow-tray))
        :pattern "set the card on willow with ?thing")

      (Beat "willow-counter" "willow-counter" mo.id
        "Mo places the blue counter on the tray beside the invitation. Beni suggests that it can be the first stop on their trail, not a mark for anyone to wait alone. Mo gives it a small push toward the card. Liv asks where the next stop might go, and Mo points along the pavement."
        "Mo placed the blue counter beside the invitation on Willow Run."
        :after #("place-willow-card")
        :reveal #(#(counter willow-tray))
        :pattern "start the willow trail with ?thing")

      (Beat "willow-end" "willow-end" beni.id
        "Beni bends to the tray without covering Mo's blue arrow. ‘May I make the next stop?’ he asks. Mo nods and points to a clear place beyond the counter. Liv sits beside them on the pavement, ready to hear where their trail goes. Beni begins describing a turn, and Mo interrupts with a better one."
        "Beni joined Mo and Liv at the Willow Run tray."
        :after #("willow-counter")
        :pattern "begin the willow game with ?thing")

      (Beat "choose-leat" "choose-leat" mo.id
        "Mo points toward Leat Road. ‘I want a longer trail. Can we start over there?’ Beni says he would like that and offers to carry the card. Liv agrees to walk with them. The invitation is still on the patch, and Mo still holds the counter; choosing the other tray has not moved either one."
        "Mo chose the Leat Road tray; nothing has moved yet."
        :after #("offer-places") :group "place-choice"
        :pattern "choose the leat tray with ?thing")

      (Beat "carry-to-leat" "carry-to-leat" beni.id
        "At your request Beni lifts the invitation from the patch. Liv and Mo walk with him around the bend to Leat Road. He sets the card on the pavement beside the waiting tray, keeping its blue arrow on top. Mo follows with the counter. You can join them by the tray and help begin the trail there."
        "Beni carried the invitation to Leat Road; Liv and Mo went with him."
        :after #("choose-leat")
        :reveal #(#(card road.id) #(beni.id road.id) #(liv.id road.id) #(mo.id road.id))
        :pattern "carry the card to leat with ?thing")

      (Beat "place-leat-card" "place-leat-card" mo.id
        "You lift the invitation from the pavement and set it on the Leat Road tray. Mo turns the card so the blue arrow points along the road rather than toward the shed. ‘Now it can be a game arrow,’ they say. Beni holds the tray steady while Liv crouches beside it to see."
        "The visitor placed the invitation on the Leat Road tray."
        :after #("carry-to-leat")
        :reveal #(#(card leat-tray))
        :pattern "set the card on leat with ?thing")

      (Beat "leat-counter" "leat-counter" mo.id
        "Mo puts the blue counter on the Leat Road tray, just beyond the arrow's point. ‘That's where we are,’ they say. Beni suggests a turn at the bend, and Mo moves a finger through the air to show the way. Liv asks whether their trail will come back. ‘Maybe,’ Mo says. ‘We haven't got there yet.’"
        "Mo placed the blue counter beside the invitation on Leat Road."
        :after #("place-leat-card")
        :reveal #(#(counter leat-tray))
        :pattern "start the leat trail with ?thing")

      (Beat "leat-end" "leat-end" beni.id
        "Beni points past the tray. ‘Could the next stop be around that bend?’ Mo considers it, then gives him a quick nod. Liv stays beside them while they make up the next part together. The card and counter remain on the tray; the trail in their voices runs much farther along the road."
        "Beni joined Mo and Liv at the Leat Road tray."
        :after #("leat-counter")
        :pattern "begin the leat game with ?thing")

      (Beat "beni-early" "beni-early" beni.id
        "Beni remembers reaching the shed before the others had finished getting ready. ‘I could hear voices, so I knew you weren't far away. I saw no one at the tray and thought I should stay where Liv had said.’ He taps his pocket. ‘I had time to help, if anyone had wanted me.’"
        "Beni described what he noticed when he arrived."
        :after #("greet-beni")
        :pattern "ask ?thing about arriving early")

      (Beat "liv-bin" "liv-bin" liv.id
        "Liv says the Dry Bin is a waiting place inside the shed, which is for staff. ‘I should have said “outside the shed”,’ she says. ‘I used a name I know well and forgot that it could send someone looking inside.’ She points to the public pavement where they met Beni, not to the door."
        "Liv explained the name she used in the invitation."
        :after #("liv-words")
        :pattern "ask ?thing about the dry bin")

      (Beat "mo-blue" "mo-blue" mo.id
        "Mo says they chose blue because it was easy to see on the card. ‘I wanted Beni to know where I thought he could wait.’ They trace the shape in the air, not on the card. ‘An arrow can tell you a way, but it can't tell you if somebody wants to go there.’"
        "Mo explained why they drew a blue arrow."
        :after #("mo-arrow")
        :pattern "ask ?thing about the blue line")

      (Beat "beni-trail" "beni-trail" beni.id
        "Beni describes the trail he imagined when Mo showed him the counter. ‘One stop can lead to another. We could take turns saying what happens at each one.’ He holds up a finger for the first stop, then folds it down. ‘I'd like to hear Mo's idea before I make mine too big.’"
        "Beni offered an idea for taking turns in the trail game."
        :after #("offer-places")
        :pattern "ask ?thing about the trail")

      (Beat "liv-change" "liv-change" liv.id
        "Liv remembers hearing what Mo had thought. ‘I wanted to give Beni a quiet start, but Mo saw him waiting and thought he wanted to be alone. Then you told me he had come early hoping to help.’ She smiles at Beni. ‘That was a good reason to invite you in at once, not later.’"
        "Liv explained why she changed her mind."
        :after #("tell-liv")
        :pattern "ask ?thing why she changed her mind"))
    :rooms [street.id road.id shed.id bin.id]
    :closed [shed.id bin.id]
    :cast {liv.id street.id mo.id street.id beni.id street.id}
    :props {curb street.id
            patch street.id
            willow-tray street.id
            leat-tray road.id
            card curb
            counter mo.id}
    :local {curb (Entity "feature" "the curb" #("curb")
                   "A low curb beside the pavement.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of pavement near the shed.")
            willow-tray (Entity "feature" "the Willow Run tray" #("willow tray")
                          "A small tray with room for a card and a counter.")
            leat-tray (Entity "feature" "the Leat Road tray" #("leat tray")
                        "A small tray with room for a card and a counter.")
            card (Entity "feature" "the invitation" #("invitation" "card")
                   "A card with an invitation and a blue arrow.")
            counter (Entity "feature" "the blue counter" #("counter")
                      "Mo's small blue counter.")}
    :fixtures [curb patch willow-tray leat-tray card counter]
    :open-holders {curb "on" patch "on" willow-tray "on" leat-tray "on"}
    :aliases {liv.id #("liv") mo.id #("mo") beni.id #("beni")}
    :answers {"where is the invitation" invitation-place
              "where is the blue counter" counter-place
              "why did beni wait" beni-wait
              "what did mo think" mo-thought
              "what has liv decided" liv-decision
              "which place did mo choose" place-choice
              "where are liv mo and beni" group-place}
    :village v))

(setv common
  #("ask beni why he is waiting"
    "where is the invitation"
    "slide the card with mo"
    "where is the invitation"
    "ask mo about the arrow"
    "read the invitation with liv"
    "ask beni what he hoped to do"
    "tell liv what mo thought"
    "offer two places to mo"))

(setv willow-route
  #("choose the willow tray with mo"
    "where is the invitation"
    "set the card on willow with mo"
    "where is the invitation"
    "where is the blue counter"
    "start the willow trail with mo"
    "where is the blue counter"
    "begin the willow game with beni"))

(setv leat-route
  #("choose the leat tray with mo"
    "where is the invitation"
    "carry the card to leat with beni"
    "where is the invitation"
    "go to leat road"
    "where is the invitation"
    "set the card on leat with mo"
    "where is the invitation"
    "where is the blue counter"
    "start the leat trail with mo"
    "where is the blue counter"
    "begin the leat game with beni"))

(setv walkthroughs
  {"willow-end" (+ common willow-route)
   "leat-end" (+ common leat-route)})

(setv optional-walkthroughs
  {"willow-end" (+ common
     #("ask beni about arriving early"
       "ask liv about the dry bin"
       "ask mo about the blue line"
       "ask beni about the trail"
       "ask liv why she changed her mind")
     willow-route)
   "leat-end" (+ common
     #("ask beni about arriving early"
       "ask liv about the dry bin"
       "ask mo about the blue line"
       "ask beni about the trail"
       "ask liv why she changed her mind")
     leat-route)})

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hall (v.fact "copper-notice-room")
      road (v.fact "bell-green")
      ula (v.fact "ula-dunn")
      selma (v.fact "selma-kaur"))

(assert (= (get hall.fields "access") "public"))
(assert (and (= (hall.one "street") road.id) (hall.allowed? "manage" ula.id)))
(assert (= (road.attribute "access") "open"))
(assert (= (get ula.fields "pronouns") "she"))
(assert (= (get selma.fields "pronouns") "she"))

(setv entry-room road.id
      anchor-facts #("copper-notice-room" "bell-green" "ula-dunn" "selma-kaur")
      pip "moon-ticket-pip"
      ticket "moon-ticket-paper"
      tray "moon-ticket-tray"
      patch "moon-ticket-patch"
      ledge "moon-ticket-ledge"
      stone "moon-ticket-stone"
      blue "moon-ticket-blue"
      red "moon-ticket-red")

(defn ticket-place [w]
  (at-item w ticket))

(defn stone-place [w]
  (at-item w stone))

(defn play-state [w]
  (cond
    (.get w.story "test-stone")
      "Pip's paper is a ticket to the moon. She found that a stone can keep it from moving in the breeze."
    (.get w.story "read-ticket")
      "Pip's paper is a ticket to the moon. She wants a stop where other people can see it."
    (.get w.story "hail-pip")
      "Pip is making a journey for anyone who wants to play."
    True
      "Pip has a paper ticket, but she hasn't told you about her journey yet."))

(defn choice-state [w]
  (cond
    (.get w.story "choose-tray")
      "You chose the tray as the moon stop."
    (.get w.story "choose-ledge")
      "You chose the porch ledge as the moon stop."
    (.get w.story "compare-stops")
      "Pip has offered the tray and the porch ledge. You haven't chosen either stop."
    True
      "Pip hasn't offered you a choice of stops yet."))

(defn marks-state [w]
  (cond
    (.get w.story "blue-mark")
      "A blue paper circle is on the ticket. It marks the tray stop."
    (.get w.story "red-mark")
      "A red paper circle is on the ticket. It marks the porch stop."
    (.get w.story "test-stone")
      "The stone is on the ticket; neither colored circle has been added."
    True
      "Neither colored circle has been added to the ticket."))

(defn ula-state [w]
  (if (.get w.story "ask-ula")
    "Ula said the porch can be part of the game, and she wants a clear way to the door."
    "Ula hasn't yet said how she wants the porch used."))

(setv story-type
  (connected-story
    "A Ticket for the Moon"
    road.id
    "A paper ticket flies off a tray and catches against a small stone on Bell Green. Pip, a child with a pocket full of colored paper, makes a grab for it. ‘Don't let my moon leave without me!’ she cries. Ula stands outside the Copper Notice Room and smiles at the paper, but keeps one eye on its door."
    "Help Pip make a moon stop that other people can find."
    {"tray-end" #("moon-at-the-tray" "The moon stop is on the tray beside the paving.")
     "ledge-end" #("moon-at-the-porch" "The moon stop is on the porch ledge.")}
    #(
      (Beat "hail-pip" "hail-pip" pip
        "Pip catches the ticket before it can travel any farther and sets it back on her tray. ‘It's a journey,’ she says. ‘One ticket takes everyone, even if they haven't got a coin.’ She points at a round moon drawn in pencil. ‘You can be the person who chooses where we stop. That's a real part.’"
        "Pip invited the visitor to choose a stop for her game."
        :pattern "greet ?thing about the journey")

      (Beat "ask-ula" "ask-ula" ula.id
        "Ula glances at the green trim and the wide window of the notice room. ‘We can play out here,’ she says. ‘I'd like a clear way to the door, though. Someone may want to use the hall.’ Pip nods and puts the tray beside the paving, where it leaves the front clear. Selma pauses nearby to listen."
        "Ula offered the outside space and asked for a clear way to the door."
        :after #("hail-pip")
        :pattern "ask ?thing about the porch")

      (Beat "slip-ticket" "slip-ticket" pip
        "Pip tips the tray to show you the moon. The ticket slides off and lands on a clear patch of paving. ‘Oh,’ she says. ‘I thought the tray would hold it.’ Ula watches the loose paper lift at one corner. Pip has discovered that showing the drawing and keeping it in place are two different jobs."
        "Pip tipped the tray and the ticket fell onto the paving."
        :after #("ask-ula")
        :reveal #(#(ticket patch))
        :pattern "watch ?thing show the moon")

      (Beat "read-ticket" "read-ticket" ticket
        "You crouch beside the ticket. A round moon fills most of it, with a little door drawn in its middle. Under the door Pip has made a line of small stars. ‘Those are the passengers,’ she says. ‘The door is big inside, so they all fit.’ The corner lifts again as you finish reading."
        "The drawing shows a moon door and a line of star passengers."
        :after #("slip-ticket")
        :pattern "read the marks on ?thing")

      (Beat "compare-stops" "compare-stops" pip
        "Pip points first to the tray and then to a low ledge beside the porch. ‘The tray can be our stop down here. Or the ledge can be a stop up by the window.’ She wants passing people to see the ticket. Ula wants the door clear. Pip gives you the choice, but leaves the paper where it fell."
        "Pip offered the tray and the porch ledge as different stops."
        :after #("read-ticket")
        :pattern "compare the stops with ?thing")

      (Beat "test-stone" "test-stone" ticket
        "You set the small stone from the tray on the ticket. Its corner settles. Pip waits for the breeze, then blows a little herself; the paper stays on the paving. ‘I was going to hold it all day,’ she says. ‘Now I can be the driver instead.’ She bends to see the moon around the stone."
        "The visitor weighted the ticket with the stone."
        :after #("compare-stops")
        :reveal #(#(stone ticket))
        :pattern "weight ?thing with the stone")

      (Beat "selma-fare" "selma-fare" selma.id
        "Selma studies Pip's drawing with a small smile. ‘Does a ticket to the moon have a price?’ she asks. Pip says the ticket is free, but every passenger must bring a wish. ‘Then I can pay for the return journey,’ Selma says. She taps her pocket as if she has put a wish safely inside it."
        "Selma asked about the ticket price and made a wish for the game."
        :after #("hail-pip")
        :pattern "ask ?thing about the fare")

      (Beat "ula-door" "ula-door" ula.id
        "Ula points out the low step and the clear way in front of the wooden door. ‘The porch is deep enough for a little game,’ she says, ‘if we leave that way open.’ She doesn't ask Pip to stop drawing. Instead she offers to be a passenger when the driver is ready for her."
        "Ula offered to play while keeping the doorway clear."
        :after #("ask-ula")
        :pattern "invite ?thing aboard the journey")

      (Beat "trace-moon" "trace-moon" ticket
        "You follow the pencil circle with one finger, without changing the drawing. Pip watches your finger reach the little door. ‘That's the way in,’ she says. ‘The way out is wherever you want it to be.’ Selma asks whether that includes her own kitchen. Pip considers it and gives a firm nod."
        "Pip explained the moon door in her drawing."
        :after #("read-ticket")
        :pattern "trace the moon on ?thing")

      (Beat "pip-driver" "pip-driver" pip
        "Pip makes a soft sound like a bell and holds an imaginary wheel. ‘The driver has to wait for everyone,’ she says. ‘Even the person who is still looking for a wish.’ Selma puts a hand over her pocket. ‘I found mine,’ she says, and Pip gives her a very proper little bow."
        "Pip explained what her imaginary driver does."
        :after #("test-stone")
        :pattern "ask ?thing about the driver")

      (Beat "choose-tray" "choose-tray" pip
        "You choose the tray. Pip likes that a small passenger can see the moon without reaching up. Ula points to the space beside the paving, away from the door, and Pip agrees that the tray can stay there. The ticket hasn't moved yet. Pip reaches into her pocket for a blue circle."
        "The visitor chose the tray; the ticket remains on the paving."
        :after #("test-stone")
        :group "moon-stop"
        :pattern "choose the tray with ?thing")

      (Beat "move-tray" "move-tray" ticket
        "You lift the ticket with the stone still resting on it and set both on the tray beside the paving. Pip holds the tray level this time. The moon and its line of stars face upward. ‘There,’ she says. ‘The passengers can see the door before they get aboard.’ The patch of paving is clear again."
        "The visitor moved the weighted ticket to the tray."
        :after #("choose-tray")
        :reveal #(#(ticket tray))
        :pattern "slide ?thing onto the tray")

      (Beat "blue-mark" "blue-mark" pip
        "Pip takes a blue paper circle from her pocket and puts it on the ticket beside the moon. ‘Blue is the tray stop,’ she says. She leaves the stone where it is, and the little circle sits under its edge. Selma bends to look. ‘A very fine station,’ she says, in her warm, quiet voice."
        "Pip marked the tray stop with a blue circle."
        :after #("move-tray")
        :reveal #(#(blue ticket))
        :pattern "mark the tray stop with ?thing")

      (Beat "tray-end" "tray-end" pip
        "Pip rings her imaginary bell and invites Selma aboard. Selma steps beside the tray and tells the driver her wish. Pip listens without repeating it, then turns her wheel toward the sky. Ula watches from the clear doorway. ‘I'll take the next one,’ she says. ‘My hat isn't ready for the moon.’"
        "Pip began the journey from the tray stop."
        :after #("blue-mark")
        :pattern "depart from the tray with ?thing")

      (Beat "choose-ledge" "choose-ledge" pip
        "You choose the porch ledge. Pip likes the way the ticket will stand out beside the wide window. Ula checks that the ledge is to one side of the door and says there is room for a small stop there. The ticket is still on the paving. Pip looks in her pocket for a red circle."
        "The visitor chose the porch ledge; the ticket remains on the paving."
        :after #("test-stone")
        :group "moon-stop"
        :pattern "choose the porch with ?thing")

      (Beat "move-ledge" "move-ledge" ticket
        "You lift the ticket and its stone onto the low porch ledge, to one side of the door. Pip presses her hands together while you settle them. From the paving she can see the moon beside the window. ‘It's higher than my tray,’ she says. The clear patch below is empty, and the doorway stays open."
        "The visitor moved the weighted ticket to the porch ledge."
        :after #("choose-ledge")
        :reveal #(#(ticket ledge))
        :pattern "send ?thing to the ledge")

      (Beat "red-mark" "red-mark" pip
        "Pip takes a red paper circle from her pocket and lays it on the ticket beside the moon, with one edge under the stone. ‘Red is the porch stop,’ she says. Ula can see it from beside the door. Selma steps back for a better view and gives Pip a small, careful clap."
        "Pip marked the porch stop with a red circle."
        :after #("move-ledge")
        :reveal #(#(red ticket))
        :pattern "mark the porch stop with ?thing")

      (Beat "ledge-end" "ledge-end" pip
        "Pip rings her imaginary bell and invites Ula aboard. Ula stands beside the ledge and gives the driver a wish in a low voice. Pip nods, turns her imaginary wheel, and leaves the doorway clear for anyone who needs it. Selma watches the moon by the window. ‘I hope it likes visitors,’ she says. ‘I forgot my hat.’"
        "Pip began the journey from the porch stop."
        :after #("red-mark")
        :pattern "depart from the porch with ?thing")
      )
    :rooms [road.id]
    :cast {ula.id road.id selma.id road.id}
    :props {pip road.id
            ticket tray
            tray road.id
            patch road.id
            ledge road.id
            stone tray
            blue None
            red None}
    :local {pip (Entity "person" "Pip" #("pip") "Pip is a child with a pocket full of colored paper.")
            ticket (Entity "feature" "the ticket" #("ticket" "paper") "A paper ticket with a pencil moon and a line of stars.")
            tray (Entity "feature" "the tray" #("tray") "Pip's small tray stands beside the paving.")
            patch (Entity "feature" "the clear patch" #("patch" "paving") "A clear patch of paving beside the tray.")
            ledge (Entity "feature" "the porch ledge" #("ledge") "A low ledge beside the notice room porch, to one side of the door.")
            stone (Entity "feature" "the small stone" #("stone") "A small stone, smooth enough to rest on paper.")
            blue (Entity "feature" "the blue circle" #("blue circle") "A little circle of blue paper.")
            red (Entity "feature" "the red circle" #("red circle") "A little circle of red paper.")}
    :fixtures [ticket tray patch ledge stone blue red]
    :open-holders {tray "on" patch "on" ledge "on" ticket "on"}
    :aliases {ula.id #("ula") selma.id #("selma")}
    :answers {"where is the ticket" ticket-place
              "where is the stone" stone-place
              "what is pip playing" play-state
              "which stop was chosen" choice-state
              "what is on the ticket" marks-state
              "what did ula say" ula-state}
    :village v))

(setv common
  #("greet pip about the journey"
    "ask ula about the porch"
    "where is the ticket"
    "watch pip show the moon"
    "where is the ticket"
    "read the marks on ticket"
    "compare the stops with pip"
    "where is the stone"
    "weight ticket with the stone"
    "where is the stone"))

(setv tray-route
  #("choose the tray with pip"
    "where is the ticket"
    "slide ticket onto the tray"
    "where is the ticket"
    "what is on the ticket"
    "mark the tray stop with pip"
    "what is on the ticket"
    "depart from the tray with pip"))

(setv ledge-route
  #("choose the porch with pip"
    "where is the ticket"
    "send ticket to the ledge"
    "where is the ticket"
    "what is on the ticket"
    "mark the porch stop with pip"
    "what is on the ticket"
    "depart from the porch with pip"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "ledge-end" (+ common ledge-route)})

(setv optional-walkthroughs
  {"tray-end" (+ common
                 #("ask selma about the fare"
                   "invite ula aboard the journey"
                   "trace the moon on ticket"
                   "ask pip about the driver")
                 tray-route)
   "ledge-end" (+ common
                  #("ask selma about the fare"
                    "invite ula aboard the journey"
                    "trace the moon on ticket"
                    "ask pip about the driver")
                  ledge-route)})

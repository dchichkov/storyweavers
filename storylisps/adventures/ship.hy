"The rest of the living-room voyage, as seen from the sofa ship."

(import .runtime [Beat Entity Episode])

(setv entities
  {"chartroom" (Entity "room" "the chart room" #("chartroom") "A blanket behind the armchair makes a chart room. There is a blank chart and a short pencil.")
   "lookout" (Entity "room" "the lookout" #("window seat") "From the window seat you can see the whole carpet sea. The signal flag trails on a loose string.")
   "reef" (Entity "room" "the cushion reef" #("reef") "The scattered cushions are a reef. A toy turtle is wedged between two of them.")
   "island" (Entity "room" "the rag-rug island" #("island" "rug") "The rag rug is an island. A wooden parrot perches beside a game of shells.")
   "harbor" (Entity "room" "the pillow harbor" #("harbor" "harbour") "Two pillows form a harbor. A cardboard boat rocks behind a gate made of bricks.")
   "tunnel" (Entity "room" "the blanket tunnel" #("tunnel") "A tunnel of blankets leads away from the table. Light from the doorway catches a bottle on a low shelf.")
   "flag" (Entity "feature" "the signal flag" #("flag") "The flag needs a clip to stop it sliding down the string.")
   "clip" (Entity "item" "the wooden clip" #("clip") "The clip can bite the string without tearing the flag.")
   "chart" (Entity "feature" "the blank chart" #("chart") "Two dashed channels wind around the drawn reef with space for a name.")
   "pencil" (Entity "item" "the short pencil" #("pencil") "The pencil is short enough to fit in your pocket.")
   "turtle" (Entity "item" "the toy turtle" #("turtle") "The turtle's tin shell has a yellow star.")
   "wedged-turtle" (Entity "feature" "the trapped turtle" #("trapped turtle") "A cushion catches its flipper.")
   "parrot" (Entity "feature" "the wooden parrot" #("parrot") "The parrot has one eye painted shut.")
   "shells" (Entity "feature" "the painted shells" #("shells") "The shells have arrows pointing to a narrow channel.")
   "gate" (Entity "feature" "the harbor gate" #("gate") "Three bricks stand between the cardboard boat and the carpet sea.")
   "skiff" (Entity "feature" "the cardboard boat" #("skiff" "boat") "Its bow is dented, but Tom has drawn waves around both sides.")
   "bottle" (Entity "feature" "the message bottle" #("bottle") "A piece of curled paper rattles inside the bottle.")
   "message" (Entity "item" "the rescue note" #("note") "A drawing shows a turtle in a snug pillow harbor.")
   "nest" (Entity "feature" "the turtle berth" #("berth") "A dip in the pillow makes a good berth for the rescued turtle.")
   "cache" (Entity "feature" "the secret pocket" #("pocket") "A folded corner of blanket makes a good hiding place for one paper coin.")
   "raft" (Entity "feature" "the spare cardboard" #("cardboard" "raft") "A flat piece of cardboard big enough for a little raft.")
   "reply" (Entity "item" "the written reply" #("reply") "A little ship sails above the words ‘Your note reached us.’")})

(setv exits {"deck" #("kitchen" "cave" "chartroom" "lookout")
             "kitchen" #("deck")
             "cave" #("deck" "tunnel")
             "chartroom" #("deck" "harbor")
             "lookout" #("deck" "reef")
             "reef" #("lookout" "island" "harbor")
             "island" #("reef" "harbor" "tunnel")
             "harbor" #("chartroom" "reef" "island")
             "tunnel" #("cave" "island")}
      positions {"chart" "chartroom" "pencil" "chartroom" "flag" "lookout" "clip" "harbor"
                 "wedged-turtle" "reef" "parrot" "island" "shells" "island" "gate" "harbor"
                 "skiff" "harbor" "nest" "harbor" "bottle" "tunnel" "cache" "tunnel"
                 "raft" "reef"}
      beats #(
        (Beat "raised-signal" "raise" "flag"
          "You clip the flag high on the string. Tom salutes from the sofa. “Signal received!”"
          "The wooden clip kept the flag up where Tom could see it."
          :carry #("clip") :reveal #(#("clip" "flag")))
        (Beat "surveyed-reef" "survey" "shells"
          "You turn the shells arrow by arrow. They point out a channel around the pillows."
          "The arrows revealed a channel you could mark on the chart.")
        (Beat "charted-channel" "chart" "chart"
          "You pencil a line around the last black reef mark and write Lily's Channel across the top."
          "The shells showed the way around the reef, and the pencil let you leave a route for Tom."
          :after #("surveyed-reef") :carry #("pencil") :pattern "draw the channel on ?thing")
        (Beat "freed-turtle" "free" "wedged-turtle"
          "You lift the cushion a little. The little turtle slides out and rolls onto its painted feet."
          "Lifting the cushion freed the turtle's flipper and made it possible to take the turtle along."
          :reveal #(#("turtle" "here") #("wedged-turtle" "cleared")))
        (Beat "heard-parrot" "greet" "parrot"
          "“Where's the harbor?” you ask the parrot. Tom answers in a squeak from the sofa. “Between the pillows, squawk!”"
          "Tom's pretend parrot pointed you toward the pillow harbor.")
        (Beat "opened-harbor" "unbar" "gate"
          "You stack the bricks into a little breakwater. The channel between the pillows is open."
          "Moving the gate's bricks made room to launch the cardboard boat.")
        (Beat "launched-skiff" "launch" "skiff"
          "You slide the boat onto the carpet. It stops nose-first against a pillow and holds there."
          "The boat could leave the harbor once you moved the brick gate."
          :after #("opened-harbor"))
        (Beat "found-message" "uncork" "bottle"
          "The cork comes free. You shake out a drawing of a turtle tucked between two pillows."
          "The note showed that the pillow harbor had a berth for the trapped turtle."
          :reveal #(#("message" "here")))
        (Beat "docked-turtle" "settle" "nest"
          "You set the turtle into the pillow berth. Its yellow star peeps above the fold."
          "After rescuing the turtle, you carried it to the pillow berth shown in the bottle note."
          :after #("freed-turtle" "found-message") :carry #("turtle") :reveal #(#("turtle" "berthed"))
          :pattern "put the turtle in ?thing")
        (Beat "left-coin-cache" "stash" "cache"
          "You tuck one paper coin under the blanket fold. Two coins remain for the crew."
          "Leaving a coin in the secret pocket made a treasure for the next explorer."
          :carry #("treasure") :pattern "stash a coin in ?thing")
        (Beat "gave-turtle-to-tom" "hand-turtle" "tom"
          "You put the turtle in Tom's hands. He rubs the yellow star with his thumb."
          "Tom can look after the toy turtle now that you've freed it and brought it to him."
          :after #("freed-turtle") :carry #("turtle") :reveal #(#("turtle" "with-tom"))
          :pattern "bring the turtle to ?thing")
        (Beat "built-raft" "build-raft" "raft"
          "You fold up the two ends of the cardboard. Tom pushes the new raft between the cushions."
          "A flat raft could slip past the reef without opening the brick gate."
          :pattern "build a raft from ?thing")
        (Beat "wrote-reply" "reply-to-note" "chart"
          "You draw a little ship on a scrap in the chart room and write, ‘Your note reached us.’"
          "The pencil let you write a reply for whoever sent the bottle."
          :after #("found-message") :carry #("pencil") :reveal #(#("reply" "pack"))
          :pattern "write a reply beside ?thing")
        (Beat "answered-bottle" "leave-reply" "bottle"
          "Back in the tunnel, you roll up your reply and slide it into the empty bottle."
          "You wrote a reply and left it in the bottle for the sender to find."
          :after #("wrote-reply") :carry #("reply") :reveal #(#("reply" "in-bottle"))
          :pattern "leave the reply in ?thing")
        (Beat "found-note-author" "show-note" "tom"
          "Tom turns the note over. ‘That's my turtle,’ he says. ‘I drew it with the pencil when it was still long.’"
          "Showing Tom the picture revealed that he was the one who wrote the note."
          :after #("found-message") :carry #("message") :pattern "give the note to ?thing")))

(setv episodes
  {"turtle-rescue" (Episode "The trapped turtle" "reef"
     "A cushion has slipped down at the reef. Under one corner, you can see half a tin flipper and a painted yellow star."
     "Free the trapped toy turtle, then take it to a berth or bring it to Tom."
     {"docked-turtle" #("snug-berth" "“Look,” you call to Tom. “It's got its own harbor now.”")
      "gave-turtle-to-tom" #("safe-in-toms-hands" "“I'll keep it up here,” says Tom. He sets it on the ship's highest cushion.")})
   "lost-channel" (Episode "The missing channel" "island"
     "Tom can't see a route through the cushion reef from the sofa ship. ‘Which way is clear?’ he calls. The painted shells on the island have little arrows."
     "Give Tom a way through the reef. You can draw a route from the shell clues or flag him from the lookout."
     {"charted-channel" #("channel-on-paper" "Tom follows the pencil line with a finger. ‘There it is. Round the last pillow and straight into the harbor.’")
      "raised-signal" #("guided-by-flag" "You wave toward the clear side of the reef. Tom leans over the sofa arm and waves back. ‘I see the way now!’")})
   "harbor-race" (Episode "The blocked harbor" "harbor"
     "Tom points to the far pillow. ‘That's the finish line.’ Your cardboard boat is ready, but the brick harbor gate is shut."
     "Get a boat onto the carpet sea. Open the harbor gate or build a raft at the reef."
     {"launched-skiff" #("boat-through-gate" "‘It made it!’ calls Tom. The boat's bow is touching the far pillow.")
      "built-raft" #("raft-past-reef" "‘That one wasn't even in the harbor,’ says Tom. He moves the finish cushion so the raft can touch it.")})
   "bottle-letter" (Episode "A letter in a bottle" "tunnel"
     "Something rattles when your knee brushes the blanket tunnel shelf. It's a bottle with a scrap of paper curled inside."
     "Find out what's in the bottle. Write a reply or show the note to Tom."
     {"answered-bottle" #("reply-left" "You set the bottle back where you found it, with the paper facing out.")
      "found-note-author" #("sender-found" "‘Did it take long to get here?’ you ask. Tom looks at the tunnel. ‘All the way from the sofa.’")})})

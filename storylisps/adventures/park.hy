"Places and small adventures around the Puddles path."

(import .runtime [Beat Entity Episode])

(setv entities
  {"bridge" (Entity "room" "the footbridge" #("bridge") "The footbridge hums under your shoes. Ada peers through the slats, looking for a missing mitten.")
   "bank" (Entity "room" "the stream bank" #("bank" "stream") "The shallow stream slips past a paper-boat dock. A willow reaches one branch over the water.")
   "meadow" (Entity "room" "the meadow" #("field") "Wind combs the long grass. A pinwheel on a stick hangs at an awkward angle.")
   "shelter" (Entity "room" "the shelter" #("shed") "Rain rattles on the shelter roof. Above the bench, somebody has left a stack of paper.")
   "beds" (Entity "room" "the flower beds" #("garden" "flowerbed") "The rain has flattened the new flowers. The gardener is peering at the blocked drain.")
   "hollow" (Entity "room" "the willow hollow" #("hollow" "willow") "Under the willow, everything is quiet except for a robin and the drip from its leaves.")
   "ada" (Entity "person" "Ada" #() "Ada wears one orange mitten and keeps the other hand in her pocket.")
   "reeds" (Entity "feature" "the reeds" #() "Something orange is caught in the reeds beside the bridge.")
   "mitten" (Entity "item" "the orange mitten" #("mitten") "Little drops gather on the orange wool.")
   "paper" (Entity "feature" "the scrap paper" #("paper") "The top sheet has a blue stripe good for a boat's sail.")
   "boat" (Entity "item" "the paper boat" #("boat" "boat from the park") "Only the blue stripe will show above water.")
   "dock" (Entity "feature" "the toy dock" #("dock") "Two sticks make a slipway onto the shallow water.")
   "pool" (Entity "feature" "the still pool" #("pool") "A ring of willow roots holds a shallow pool away from the current.")
   "peg" (Entity "item" "the spare peg" #("peg") "A wooden peg is just the right size to hold a pinwheel straight.")
   "pinwheel" (Entity "feature" "the pinwheel" #() "One corner of its paper sail keeps catching on the stick.")
   "gardener" (Entity "person" "the gardener" #() "The gardener is holding up the rain-flattened stems.")
   "drain" (Entity "feature" "the drain" #() "A clump of leaves has dammed the little drain.")
   "flowers" (Entity "feature" "the bent flowers" #("flowers") "The lowest flower is almost underwater.")
   "robin" (Entity "feature" "the robin" #("bird") "The robin tilts its head at every sound.")
   "chime" (Entity "feature" "the wind chime" #("chime") "Three tin birds hang from the shelter roof.")
   "spare-mitten" (Entity "item" "the spare mitten" #("spare") "A dry knitted mitten from the park's lost-and-found basket.")
   "pot" (Entity "item" "the clay pot" #("pot") "An empty clay pot with a hole at the bottom.")
   "seed" (Entity "item" "the birdseed packet" #("seed" "birdseed") "A paper packet of seed that the gardener leaves for visitors.")
   "tray" (Entity "feature" "the seed tray" #("tray") "A wooden tray low enough for the robin to use.")})

(setv exits {"bench" #("path" "shelter" "beds")
             "path" #("bench" "bridge" "meadow")
             "bridge" #("path" "bank" "hollow")
             "bank" #("bridge" "beds" "hollow")
             "beds" #("bench" "bank" "meadow")
             "meadow" #("path" "beds" "shelter")
             "shelter" #("bench" "meadow" "hollow")
             "hollow" #("bridge" "bank" "shelter")}
      positions {"ada" "bridge" "reeds" "bridge" "paper" "shelter" "peg" "shelter" "chime" "shelter"
                 "dock" "bank" "pool" "hollow" "robin" "hollow" "pinwheel" "meadow"
                 "gardener" "beds" "drain" "beds" "flowers" "beds"
                 "spare-mitten" "shelter" "pot" "shelter" "seed" "shelter" "tray" "hollow"}
      beats #(
        (Beat "asked-ada" "ask-about" "ada"
          "“What's missing?” you ask. “My mitten,” says Ada. “It fell where the reeds lean over the stream.”"
          "Ada told you where the orange mitten fell, so you knew which reeds to look through."
          :pattern "ask ?thing what happened")
        (Beat "found-mitten" "search" "reeds"
          "You part the reeds. A wet orange mitten is snagged on a stem within reach."
          "Searching the reeds brought Ada's missing mitten into view."
          :after #("asked-ada") :reveal #(#("mitten" "here")))
        (Beat "returned-mitten" "help" "ada"
          "“Is this yours?” you ask. Ada pulls on the mitten. “Yes. Now I've got two thumbs again!”"
          "Ada got her mitten back after you looked in the reeds and brought it to her."
          :after #("found-mitten") :carry #("mitten") :reveal #(#("mitten" "with-ada")) :group "mitten-help"
          :pattern "return the mitten to ?thing")
        (Beat "folded-boat" "fold" "paper"
          "You pinch a crease down the blue stripe. The scrap rises into a boat with a sharp little bow."
          "Folding the scrap made a paper boat you could carry to the water."
          :reveal #(#("boat" "pack")))
        (Beat "sailed-downstream" "launch-at" "dock"
          "You ease the paper boat down the sticks. The blue stripe dwindles past the bend."
          "The stream took the paper boat downstream when you launched it at the dock."
          :after #("folded-boat") :carry #("boat") :reveal #(#("boat" "downstream")) :group "boat-course"
          :pattern "launch the paper boat at ?thing")
        (Beat "sailed-still-water" "launch-at" "pool"
          "You set the boat on the still pool. Each drip turns it a little, but the roots keep it close."
          "The roots sheltered your paper boat from the current, so the boat stayed in sight."
          :after #("folded-boat") :carry #("boat") :reveal #(#("boat" "here")) :group "boat-course"
          :pattern "launch the paper boat at ?thing")
        (Beat "mended-pinwheel" "repair" "pinwheel"
          "You wedge the spare peg under the loose sail. The pinwheel catches the wind and throws tiny drops into the grass."
          "The spare peg held the sail straight, so the wind could spin the pinwheel."
          :carry #("peg") :reveal #(#("peg" "pinwheel")))
        (Beat "met-gardener" "ask-about" "gardener"
          "“Are the flowers all right?” you ask. “They will be if the water can reach the drain,” the gardener says."
          "The gardener pointed out the drain so you could help the flowers without stepping into the bed."
          :pattern "ask ?thing what happened")
        (Beat "cleared-drain" "clear" "drain"
          "You lift the clump of leaves by its dry edge. Water threads into the drain, and a flower lifts its head."
          "The leaves blocked the drain. Moving them let water run away from the flowers."
          :after #("met-gardener"))
        (Beat "propped-flowers" "prop" "flowers"
          "You and the gardener hold up the stems with two twigs. A bee lands where the blossom was underwater."
          "Draining the bed first gave you room to prop up the bent flowers."
          :after #("cleared-drain") :group "flowers-repaired")
        (Beat "watched-robin" "watch" "robin"
          "You stay still. The robin hops past your toes and leaves two tiny prints in the mud."
          "The robin stayed near because you waited quietly instead of chasing it.")
        (Beat "rang-chime" "ring" "chime"
          "Three tin birds clatter like spoons. From under the willow, a real robin answers."
          "The wind chime rang loud enough to be heard from the willow hollow.")
        (Beat "lent-mitten" "lend" "ada"
          "“You can borrow this one,” you tell Ada. She pushes her cold fingers into the dry wool."
          "The spare mitten warmed Ada's hand while her own mitten was still wet."
          :after #("asked-ada") :carry #("spare-mitten") :reveal #(#("spare-mitten" "with-ada")) :group "mitten-help"
          :pattern "lend the spare mitten to ?thing")
        (Beat "repotted-flowers" "repot" "flowers"
          "You and the gardener ease two bent plants out of the mud and set them in the clay pot."
          "The clay pot gave the bent flowers a place to stand away from the flooded soil."
          :after #("cleared-drain") :carry #("pot") :reveal #(#("pot" "beds")) :group "flowers-repaired"
          :pattern "repot ?thing")
        (Beat "fed-robin" "scatter" "tray"
          "You shake a little seed into the tray and back away. The robin drops from the lowest branch."
          "The robin came down after you put seed in the tray and gave it room."
          :carry #("seed") :reveal #(#("seed" "empty"))
          :pattern "scatter birdseed in ?thing")))

(setv episodes
  {"missing-mitten" (Episode "Ada's cold hand" "bridge"
     "At the footbridge, Ada has one hand stuffed in her pocket. “My mitten's gone, and my fingers are freezing.”"
     "Help Ada warm her hand. Look for the mitten or fetch the dry spare from the shelter."
     {"returned-mitten" #("found-orange" "Ada holds both orange palms up to you. “They match again!”")
      "lent-mitten" #("warm-in-time" "Ada holds out one orange thumb and one blue one. “They don't match, but they're both warm.”")})
   "boat-day" (Episode "The paper boat" "shelter"
     "Rain taps on the park shelter. A blue-striped sheet lies on the bench. Outside, a bend in the stream has swallowed all the floating leaves."
     "Fold a paper boat. Decide whether to race it down the stream or keep it close in the still pool."
     {"sailed-downstream" #("past-the-bend" "Someone at the bridge calls, “I can still see the stripe!” Then the little sail is gone.")
      "sailed-still-water" #("little-harbor" "A child kneels beside you to watch. “It's going round again,” they whisper, as if the boat might hear.")})
   "flower-flood" (Episode "The flooded flower bed" "beds"
     "The gardener holds two stems just above the water. “These were standing up when I got here,” she says. The rain is still coming."
     "Drain the bed, then help the gardener prop up the flowers or move them into a pot."
     {"propped-flowers" #("roots-stay-put" "You let go. This time the stems stay up, and the gardener takes her hands away too.")
      "repotted-flowers" #("flowers-moved" "The gardener moves the pot to the high edge of the bed. “Now the rain has to go past them.”")})
   "robin-visit" (Episode "A robin under the willow" "hollow"
     "You stop under the willow. A robin darts up into the leaves at the sound of your steps. Only the tip of its tail is showing."
     "See the robin up close. Wait quietly in the hollow or get birdseed for the tray."
     {"watched-robin" #("robin-trusts" "It pauses just long enough for you to see its red chest. You wait until it flies off before you move.")
      "fed-robin" #("robin-fed" "Seed clicks against the wood as the robin pecks. You watch from far enough away that it stays.")})})

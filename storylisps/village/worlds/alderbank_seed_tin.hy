"Kit's paper boat opens a seed shop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "seed-tin")
      mei (v.fact "mei-vale")
      kit (v.fact "kit-vale")
      bed (v.fact "bed-three")
      road (v.fact "alder-close")
      lane (v.fact "wren-lane")
      gutter "seed-play-gutter"
      patch "seed-play-patch"
      floor "seed-play-path"
      ledge "seed-play-ledge"
      board "seed-play-board"
      boat "seed-play-boat"
      sign "seed-play-sign")

(assert (= (get mei.fields "pronouns") "she"))
(assert (= (get kit.fields "pronouns") "he"))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.one "owner") mei.id)
             (tin.allowed? "open" mei.id)
             (tin.allowed? "shift" mei.id)))
(assert (and (= (get bed.fields "access") "public")
             (= (tin.one "kept-at") bed.id)
             (= (get tin.fields "contents") "radish")
             (= (get tin.fields "count") 12)))
(assert (in lane.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("seed-tin" "mei-vale" "kit-vale" "bed-three"
                     "alder-close" "wren-lane"))

(defn tin-place [w] (at-item w tin.id))
(defn boat-place [w] (at-item w boat))
(defn sign-place [w] (at-item w sign))

(defn shop-plan [w]
  (cond
    (in "board-end" w.story)
      "Kit opened his paper boat shop beside the tin on the board."
    (in "ledge-end" w.story)
      "Kit opened his paper boat shop beside the tin on the covered ledge."
    (in "choose-board" w.story)
      "Kit chose the board shop. Mei will move the tin there; the choice itself did not move it."
    (in "choose-ledge" w.story)
      "Kit chose the ledge shop. The tin can stay where it is."
    (in "hear-shop" w.story)
      "Kit wants a shop with a paper boat and Mei's shut tin. He has not chosen its place."
    True
      "Kit has not yet explained the shop he is making."))

(defn boat-lesson [w]
  (cond
    (in "rescue-again" w.story)
      "Earlier Kit tipped the paper and the boat slid into the gutter. It has been lifted out again."
    (in "tip-paper" w.story)
      "Kit tipped the paper and the boat slid into the gutter."
    (in "hear-shop" w.story)
      "Kit wants the boat to travel, but he has not tested his paper slope yet."
    True
      "Kit has not yet explained his paper boat."))

(defn mei-plan [w]
  (cond
    (in "move-tin" w.story)
      "Mei moved her shut tin onto the board for the shop."
    (in "choose-board" w.story)
      "Mei agreed to move her shut tin to the board. She has not moved it yet."
    (in "choose-ledge" w.story)
      "Mei agreed to a shop on the covered ledge, with her tin left in place."
    (in "rethink" w.story)
      "Mei is willing to have the shut tin in the game if it has a flat place."
    (in "ask-tin" w.story)
      "Mei said the tin is hers and the seeds can stay inside it."
    True
      "Mei has not yet explained how the tin might be used in the game."))

(setv story-type
  (connected-story
    "The Boat That Sold Radishes"
    road.id
    "A paper boat slides into the gutter on Alder Close. Kit is on his knees, holding one end of a sheet of paper. ‘That wasn't the landing!’ he says. Mei catches the other end before it follows the boat. Kit wants to try again; Mei is looking toward the garden."
    "Help Kit and Mei make a shop for the boat and decide where Mei's seed tin will stand."
    {"board-end" #("shop-on-board" "The paper shop stands on the board beside Garden Bed Three.")
     "ledge-end" #("shop-on-ledge" "The paper shop stands on the covered ledge at Garden Bed Three.")}
    #(
      (Beat "hear-shop" "hear-shop" kit.id
        "Kit holds up the paper. ‘This was the sea. The boat was meant to land at my shop.’ He points along Alder Close toward the garden. ‘Mei's tin could be the shop stock. You could be my first customer.’ Mei smiles. ‘The tin stays shut,’ she says. ‘My radish seeds are inside.’"
        "Kit invited the visitor to his imagined shop."
        :pattern "hear the shop plan from ?thing")

      (Beat "lift-boat" "lift-boat" kit.id
        "You reach into the dry gutter and lift the little paper boat by its folded sides. It is still in one piece. Kit clears a patch of paving with his sleeve, and you set the boat there. ‘The customer saved the delivery,’ he says. Mei holds the sheet up out of the way."
        "The visitor lifted the boat onto the paving."
        :after #("hear-shop")
        :reveal #(#(boat patch))
        :pattern "lift the boat with ?thing")

      (Beat "ask-tin" "ask-tin" mei.id
        "‘There are twelve radish seeds in my tin,’ Mei says. ‘It lives on the dry ledge at Bed Three. I can move it, but I don't want the seeds poured out for a game.’ Kit makes a small shop bell sound. Mei laughs. ‘You can sell the idea of radishes, Kit.’"
        "Mei described her tin and offered it shut for play."
        :after #("lift-boat")
        :pattern "ask ?thing about her tin")

      (Beat "tip-paper" "tip-paper" kit.id
        "Kit lays the sheet beside the boat and raises one end. ‘A little hill down to the shop,’ he says. He gives the boat a push, then raises the paper higher. The boat darts off the edge and lands back in the gutter. Kit looks at it. ‘Oh. I thought the fold would stop it.’"
        "Kit's paper slope sent the boat into the gutter."
        :after #("ask-tin")
        :reveal #(#(boat gutter))
        :pattern "test the paper slope with ?thing")

      (Beat "rescue-again" "rescue-again" mei.id
        "Mei holds the paper still while you lift the boat out again and set it on the paving. One side has bent inward. Kit presses the fold back with a finger. ‘It can still be a boat,’ he says, more quietly. Mei lets go of the paper. ‘It doesn't need a hill to be one.’"
        "The visitor returned the boat to the paving."
        :after #("tip-paper")
        :reveal #(#(boat patch))
        :pattern "rescue the boat with ?thing")

      (Beat "rethink" "rethink" mei.id
        "Mei folds the sheet flat. ‘I was going to say the tin could ride in the boat,’ she says. ‘After that, I'd rather it stood on something that won't tip.’ Kit looks at the boat, then nods. ‘The boat can come to the tin instead. The customer can choose the shop.’"
        "Mei changed her plan after seeing the boat slide."
        :after #("rescue-again")
        :pattern "consider the landing with ?thing")

      (Beat "go-garden" "go-garden" kit.id
        "Kit picks up the boat. ‘Come on, customer. I know two places.’ He and Mei walk to Garden Bed Three, where he sets the boat beside the gravel path. A low board lies at the bench side; the dry ledge is covered. Mei goes ahead with Kit, leaving you to follow from Alder Close."
        "Kit carried the boat to the garden path."
        :after #("rethink")
        :reveal #(#(kit.id bed.id) #(mei.id bed.id) #(boat floor))
        :pattern "send the shop ahead with ?thing")

      (Beat "choose-board" "choose-board" kit.id
        "You choose the low board for the shop. Kit crouches beside it. ‘A shop by the sea,’ he says, pointing to the gravel as if it were water. Mei agrees to set her tin on the flat board for the game. The boat remains by the path, and the tin remains on the covered ledge."
        "The visitor chose the board; neither prop moved yet."
        :after #("go-garden")
        :group "shop-place"
        :pattern "choose the board shop with ?thing")

      (Beat "move-tin" "move-tin" mei.id
        "Mei lifts her shut green tin from the dry ledge and sets it flat on the low board. The round edge catches a little light. She gives it a gentle touch; it stays where she put it. ‘There,’ she says. Kit puts his hands behind his back and watches the new shop take shape."
        "Mei moved her tin from the ledge to the board."
        :after #("choose-board")
        :reveal #(#(tin.id board))
        :pattern "invite ?thing to move her tin")

      (Beat "board-boat" "board-boat" kit.id
        "You lift the paper boat from beside the path and place it on the board next to the tin. Kit bends close. ‘The delivery has arrived without a hill,’ he says. He moves his face back and looks along the board. There is room to see the boat and the tin separately."
        "The visitor placed the boat beside the tin on the board."
        :after #("move-tin")
        :reveal #(#(boat board))
        :pattern "land the boat on the board with ?thing")

      (Beat "board-sign" "board-sign" kit.id
        "Kit takes a folded paper sign from his pocket. It says SEED SHOP in large letters. He hands it to you, and you lay it on the board beside the boat. ‘Now the customer knows where to come,’ he says. Mei reads the letters aloud, giving each word the sound of a bell."
        "The visitor placed Kit's sign on the board."
        :after #("board-boat")
        :reveal #(#(sign board))
        :pattern "lay the board sign with ?thing")

      (Beat "board-end" "board-end" mei.id
        "Mei points to the paper boat. ‘I'd like one boat full of radishes, please.’ Kit puts on a low shop voice. ‘We have the idea of twelve. They're very good ideas.’ You make the sound of a bell for him. The shut tin, the boat and the sign remain together on the board."
        "The board shop opened with the tin beside the boat."
        :after #("board-sign")
        :pattern "open the board shop with ?thing")

      (Beat "choose-ledge" "choose-ledge" kit.id
        "You choose the covered ledge for the shop. Kit looks up at Mei. ‘The boat can visit the shop instead of carrying it.’ Mei likes that. Her tin can stay on the ledge, and the cover is over the shop as well. The boat is still beside the path; nobody has moved it yet."
        "The visitor chose the ledge; neither prop moved yet."
        :after #("go-garden")
        :group "shop-place"
        :pattern "choose the ledge shop with ?thing")

      (Beat "ledge-boat" "ledge-boat" kit.id
        "You lift the paper boat from beside the gravel path and set it on the covered ledge, next to Mei's tin. Kit peers under the cover. ‘The boat has come into dock,’ he says. Mei touches the edge of the ledge and shows him the space between the boat and her shut tin."
        "The visitor placed the boat beside the tin on the ledge."
        :after #("choose-ledge")
        :reveal #(#(boat ledge))
        :pattern "land the boat on the ledge with ?thing")

      (Beat "ledge-sign" "ledge-sign" kit.id
        "Kit takes a folded paper sign from his pocket. It says SEED SHOP in large letters. He hands it to you, and you lay it on the ledge beside the boat. ‘The cover is our shop roof,’ he says. Mei reads the sign aloud and gives the word SHOP a bright, ringing sound."
        "The visitor placed Kit's sign on the ledge."
        :after #("ledge-boat")
        :reveal #(#(sign ledge))
        :pattern "lay the ledge sign with ?thing")

      (Beat "ledge-view" "ledge-view" mei.id
        "Mei steps to one side and asks you to look with her. From there the letters on Kit's sign are clear, and the boat is still visible beside the tin. Kit tries the same view and gives a little bow. ‘A shop needs a window,’ he says. ‘This one has a whole open side.’"
        "Mei and Kit found a clear view of the ledge shop."
        :after #("ledge-sign")
        :pattern "find the shop view with ?thing")

      (Beat "ledge-end" "ledge-end" kit.id
        "‘First customer!’ Kit calls. You ask for a boat full of radishes. He puts on a low shop voice. ‘We have the idea of twelve. They're very good ideas.’ Mei makes the sound of a bell, and Kit gives another bow. Her shut tin, the boat and the sign remain together under the cover."
        "The ledge shop opened without moving the tin."
        :after #("ledge-view")
        :pattern "open the ledge shop with ?thing")

      (Beat "ask-slip" "ask-slip" kit.id
        "‘I thought the fold would catch the boat,’ Kit says. ‘I made the hill higher when it didn't move fast enough.’ He draws a slope in the air with his finger, then flattens his hand. ‘A flat shop can still have a journey. The customer just has to imagine the sea.’"
        "Kit explained what he learned from the paper slope."
        :after #("tip-paper")
        :pattern "ask ?thing about the paper slope")
     )
    :rooms [road.id bed.id lane.id]
    :cast {mei.id road.id kit.id road.id}
    :props {tin.id ledge
            gutter road.id
            patch road.id
            floor bed.id
            ledge bed.id
            board bed.id
            boat gutter
            sign kit.id}
    :local {gutter (Entity "feature" "the dry gutter" #("gutter")
                           "A dry gutter beside the paving.")
            patch (Entity "feature" "the paving patch" #("paving" "patch")
                          "A small clear patch of paving.")
            floor (Entity "feature" "the garden path" #("path" "gravel")
                          "Gravel beside Garden Bed Three.")
            ledge (Entity "feature" "the dry ledge" #("ledge")
                          "A covered dry ledge at the garden bed.")
            board (Entity "feature" "the low board" #("board")
                          "A flat board at the bench side of the garden bed.")
            boat (Entity "feature" "the paper boat" #("boat")
                         "A small folded paper boat with a bent side.")
            sign (Entity "feature" "the shop sign" #("sign")
                         "A folded paper sign reading SEED SHOP.")}
    :fixtures [tin.id gutter patch floor ledge board boat sign]
    :open-holders {gutter "on" patch "on" floor "on" ledge "on" board "on"}
    :aliases {mei.id #("mei") kit.id #("kit") tin.id #("tin" "seed tin")}
    :answers {"where is meis seed tin" tin-place
              "where is the paper boat" boat-place
              "where is the shop sign" sign-place
              "what does kit want" shop-plan
              "what happened to the boat" boat-lesson
              "what did mei agree" mei-plan
              "what is inside the tin"
                (fn [w] "Mei says her shut tin contains twelve radish seeds.")}
    :village v))

(setv common
  #("hear the shop plan from kit"
    "where is the paper boat"
    "lift the boat with kit"
    "where is the paper boat"
    "ask mei about her tin"
    "where is the paper boat"
    "test the paper slope with kit"
    "where is the paper boat"
    "rescue the boat with mei"
    "where is the paper boat"
    "consider the landing with mei"
    "where is the paper boat"
    "send the shop ahead with kit"
    "where is the paper boat"
    "go to garden bed three"))

(setv walkthroughs
  {"board-end"
    (+ common
       #("where is meis seed tin"
         "choose the board shop with kit"
         "where is meis seed tin"
         "invite mei to move her tin"
         "where is meis seed tin"
         "where is the paper boat"
         "land the boat on the board with kit"
         "where is the paper boat"
         "where is the shop sign"
         "lay the board sign with kit"
         "where is the shop sign"
         "open the board shop with mei"))
   "ledge-end"
    (+ common
       #("where is meis seed tin"
         "choose the ledge shop with kit"
         "where is meis seed tin"
         "where is the paper boat"
         "land the boat on the ledge with kit"
         "where is the paper boat"
         "where is the shop sign"
         "lay the ledge sign with kit"
         "where is the shop sign"
         "find the shop view with mei"
         "open the ledge shop with kit"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common
       #("ask kit about the paper slope"
         "choose the board shop with kit"
         "invite mei to move her tin"
         "land the boat on the board with kit"
         "lay the board sign with kit"
         "open the board shop with mei"))
   "ledge-end"
    (+ common
       #("ask kit about the paper slope"
         "choose the ledge shop with kit"
         "land the boat on the ledge with kit"
         "lay the ledge sign with kit"
         "find the shop view with mei"
         "open the ledge shop with kit"))})

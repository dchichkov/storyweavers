"The Boat on the Mat. Reem and Faris disagree about what belongs in a boat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      minx (village.fact "eastgate-minx")
      minx-brush (village.fact "eastgate-minx-brush")
      frog (village.fact "eastgate-frog")
      frog-brush (village.fact "eastgate-frog-brush")
      mat (village.fact "eastgate-21-east-avenue-doormat")
      folder (village.fact "reem-moss-receipt-folder")
      keys (village.fact "reem-moss-key-ring")
      gloves (village.fact "reem-moss-gloves")
      tin (village.fact "reem-moss-pocket-tin")
      boat (village.fact "faris-moss-toy-boat")
      reem (village.one folder.id "owner")
      faris (village.one boat.id "owner")
      home (village.one mat.id "kept-at")
      avenue (village.one home.id "street")
      period "spring-afternoon"
      hooks "moss-hall-hooks"
      shelf "moss-high-shelf"
      towel "moss-folded-towel"
      worktable "moss-kitchen-table"
      minx-box "minx-resting-box"
      frog-seat "frog-chair"
      basin "moss-yard-basin"
      original "boat-receipt"
      copy "boat-cargo-note"
      button "blue-button")

(assert (= (minx.one "owner") (frog.one "owner") reem.id))
(assert (= (minx.one "home") (frog.one "home") (faris.one "home") home.id))
(assert (= (get minx.fields "species") (get frog.fields "species") "cat"))
(assert (= (minx-brush.one "used-with") minx.id))
(assert (= (frog-brush.one "used-with") frog.id))
(assert (= (faris.one "parent") reem.id))
(for [[item owner slot use] [[minx-brush reem "hook" "groom"] [frog-brush reem "hook" "groom"]
                            [mat home "floor" "wipe"] [folder reem "hook" "file"]
                            [keys reem "hook" "unlock"] [gloves reem "hook" "warm"]
                            [tin reem "shelf" "keep"] [boat faris "shelf" "float"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= (get item.fields "use") use)))

(defn cargo-answer [world]
  (cond
    (and (= (.get world.positions boat.id) basin)
         (= (.get world.positions original) folder.id)
         (= (.get world.positions button) tin.id))
      "Faris floated the boat in the basin without paper. The original went back in Reem's folder and the button is in her tin."
    (and (= (.get world.positions boat.id) shelf)
         (= (.get world.positions copy) (.get world.positions button) boat.id)
         (= (.get world.positions original) folder.id))
      "The boat is up on the shelf with Faris's copied picture and a button. Reem filed the original in her folder."
    True "Faris and Reem haven't finished deciding what goes in the boat."))

(defn doorway-answer [world]
  (if (and (= (.get world.positions minx.id) minx-box)
           (= (.get world.positions frog.id) frog-seat)
           (= (.get world.positions minx-brush.id) hooks)
           (= (.get world.positions frog-brush.id) hooks)
           (= (.get world.positions mat.id) home.id)
           (!= (.get world.positions boat.id) mat.id))
    "Minx and Frog are away from the doorway. Both brushes are back on the hooks and the mat is clear."
    "There is still something to do in the doorway."))

(setv BoatOnTheMat
  (connected-story
    "The Boat on the Mat" home.id
    (+ "You're Faris Moss. Rain has filled the shallow yard basin. You brought your boat down from the shelf and put it on the "
       (mat.attribute "base" period) " mat, ready to go. You folded the receipt from the boat shop into a sail. "
       "Then Reem came in, wiped the tip of one shoe, and stopped. “I need the door clear. And I need that receipt flat.”")
    "Keep the way through the door clear and decide what to do with the boat and its paper sail."
    {"launch-the-boat" #("without-a-sail" "The boat goes far enough to turn on its own. Reem draws a line through the water with one gloved finger, and you watch the hull cross it sideways.")
     "make-a-dry-berth" #("a-boat-with-two-passengers" "Reem leans in to read your caption. “That's your elbow and my elbow,” she says, following the marks with her finger. The boat has never carried anyone so big.")}
    #((Beat "clear-the-mat" "lift-the-boat" mat.id
        "You lift the boat off the mat. A little grit is stuck to its bottom. Reem shakes the damp out of her shoes on the open half of the mat while you put the boat on a dish towel. “I thought you'd let me borrow it,” you say, holding the sail at the point. “I will show you what's on it,” she says. “First put it where nobody will walk on it.”"
        "Faris cleared the doormat and set down the boat with the paper sail inside it."
        :reveal #(#(boat.id towel)) :pattern "lift the boat off ?thing")
      (Beat "settle-the-cats" "ask-to-brush-the-cats" reem.id
        (+ "Minx noses the edge of the towel. Frog touches the fold once with its paw and looks toward the door. Reem takes Minx's "
           (minx-brush.attribute "hue" period) " brush off its hook and runs it once down the cat's back. Minx climbs into its box. "
           "Frog comes up on the chair for the other brush and stays there when she puts both brushes back.")
        "Reem used the two cats' own brushes and gave each cat a place clear of the door."
        :after #("clear-the-mat") :reveal #(#(minx.id minx-box) #(frog.id frog-seat))
        :pattern "ask ?thing to settle the cats")
      (Beat "open-the-sail" "unfold-the-receipt" reem.id
        "Reem takes down her receipt folder and lays it flat. You expect her to iron the sail out with her hand. She turns it over instead. On the back she drew the boat caroming off a big circle. Two little elbows lean over the circle. “That's us at the basin. I drew it before you'd even picked a boat.” The two elbows meet at exactly the fold you made."
        "Reem showed Faris the small drawing on the back of the receipt."
        :after #("settle-the-cats") :reveal #(#(folder.id worktable) #(original worktable))
        :pattern "unfold the sail with ?thing")
      (Beat "find-a-copy" "ask-for-blank-paper" reem.id
        "Reem takes her pocket tin down from the shelf. Inside there is a shirt button and one clean scrap of paper to stop it rattling. She sets the button by the receipt. “You could copy the elbows on this. Or we could go see how the boat really moves. It's nearly stopped raining.”"
        "Reem offered a dry scrap and a button as possible cargo, or a real launch."
        :after #("open-the-sail") :reveal #(#(tin.id worktable) #(copy worktable) #(button worktable))
        :pattern "ask ?thing what could go in the boat")
      (Beat "plan-a-launch" "get-the-yard-open" reem.id
        "“Let's see it turn.” You slide the original back toward Reem. She puts it in the receipt folder and hangs the folder up. The button and the scrap go back in the tin on the shelf. She pulls on her gloves, takes her key ring off the hook, and unlocks the little yard gate. You pick up the empty boat."
        "Reem filed the drawing and opened the gate. Faris carried out the empty boat."
        :after #("find-a-copy") :group "boat-plan"
        :reveal #(#(original folder.id) #(folder.id hooks) #(button tin.id) #(copy tin.id)
                   #(tin.id shelf) #(keys.id reem.id) #(gloves.id reem.id) #(boat.id "pack")
                   #(reem.id avenue.id) #(basin avenue.id))
        :pattern "ask ?thing to open the yard gate")
      (Beat "launch-the-boat" "float-the-boat" basin
        "You put the boat down in the shallow basin. At first its nose points straight at the place where the drawing said it would turn. Then it bumps the edge and comes round the other way. “I'd have drawn that wrong,” Reem says. “We'll have to put a new arrow on our next one.”"
        "Faris floated his boat at the yard edge while Reem watched."
        :after #("plan-a-launch") :carry #(boat.id) :reveal #(#(boat.id basin))
        :pattern "float the boat in ?thing")
      (Beat "make-a-dry-berth" "copy-into-the-boat" reem.id
        "“Would you leave the picture with me while I copy it?” You draw the two elbows with the kitchen pencil, bigger this time, and put the button on the scrap to stop it sliding. Underneath you write US. Reem files the old receipt and hangs the folder up. You put the scrap and the button in the boat and give it a dry place high enough that the cats can't bat the paper out."
        "Faris made a paper copy for his boat. Reem filed the original and lent him the shirt button."
        :after #("find-a-copy") :group "boat-plan"
        :reveal #(#(original folder.id) #(folder.id hooks) #(tin.id shelf)
                   #(copy boat.id) #(button boat.id) #(boat.id shelf))
        :pattern "ask ?thing to keep a copy in the boat"))
    :rooms [home.id avenue.id]
    :cast {reem.id home.id minx.id home.id frog.id home.id}
    :props {minx-brush.id hooks frog-brush.id hooks mat.id None folder.id hooks keys.id hooks gloves.id hooks
            tin.id shelf boat.id mat.id hooks home.id shelf home.id towel home.id worktable home.id
            minx-box home.id frog-seat home.id basin None original boat.id copy None button None}
    :local {hooks (Entity "feature" "the hall hooks" #("hooks") "The brushes hang with space between them.")
            shelf (Entity "feature" "the high shelf" #("shelf") "A paper boat would be safe from paws up there.")
            towel (Entity "feature" "the dish towel" #("towel") "It keeps grit off the boat while you work.")
            worktable (Entity "feature" "the kitchen table" #("table") "It has room for an open folder.")
            minx-box (Entity "feature" "Minx's box" #("box") "Minx can settle here away from the hall.")
            frog-seat (Entity "feature" "the chair cushion" #("chair") "Frog likes the warm corner.")
            basin (Entity "feature" "the yard basin" #("basin") "A little rainwater sits in the bottom.")
            original (Entity "item" "the original receipt" #("receipt") "The boat-shop receipt has a fold through the middle.")
            copy (Entity "item" "the paper scrap" #("scrap") "There is room for a drawing.")
            button (Entity "item" "the shirt button" #("button") "A small button with two holes.")}
    :open-holders {mat.id "on" hooks "on" shelf "on" towel "on" worktable "on"
                   frog-seat "on" minx-box "in" basin "in" folder.id "in" boat.id "in" tin.id "in"}
    :fixtures [minx-brush.id frog-brush.id mat.id folder.id keys.id gloves.id tin.id boat.id original copy button]
    :details {home.id "At 21 East Avenue the boat has enough room to dry on the towel. The cats can sit away from the door."
              avenue.id "Inside the Mosses' gate at East Avenue there is a shallow basin with rain in it."}
    :answers {"what is in the boat" cargo-answer
              "is the doorway clear" doorway-answer
              "where is the receipt" (fn [world] (at-item world original))
              "where are the keys" (fn [world] (at-item world keys.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BoatOnTheMat
    {"launch-the-boat" [["What is in the boat?" "floated the boat in the basin without paper"]
                        ["Is the doorway clear?" "Both brushes are back on the hooks"]
                        ["Where is the receipt?" "in Reem's receipt folder"]
                        ["Where are the keys?" "Reem Moss has Reem's key ring"]]
     "make-a-dry-berth" [["What is in the boat?" "Faris's copied picture and a button"]
                         ["Is the doorway clear?" "the mat is clear"]
                         ["Where is the receipt?" "in Reem's receipt folder"]
                         ["Where are the keys?" "on the hall hooks"]]}))

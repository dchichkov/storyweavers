"The Boat That Wouldn't Pass. Ami tries getting a letter past two wooden posts."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      boat (village.fact "ami-dan-toy-boat")
      gloves (village.fact "ami-dan-gloves")
      pencil (village.fact "ami-dan-pencil")
      tin (village.fact "ami-dan-pocket-tin")
      ginger (village.fact "maplefold-ginger")
      lead (village.fact "maplefold-ginger-lead")
      spool (village.fact "maplefold-spool")
      scoop (village.fact "maplefold-spool-feed-scoop")
      mat (village.fact "maplefold-25-acorn-row-doormat")
      caliper (village.fact "lise-clay-caliper")
      ami (village.one boat.id "owner")
      moss (village.one ami.id "parent")
      lise (village.one caliper.id "owner")
      origin (village.one ami.id "home")
      home (village.one mat.id "kept-at")
      red (village.one origin.id "street")
      acorn (village.one home.id "street")
      hooks "clay-door-hooks"
      shelf "spool-feeding-shelf"
      yard "spool-enclosed-yard"
      dog-bed "ginger-rug"
      table "clay-low-game-table"
      basin "toy-boat-water-tray"
      dock "toy-boat-dock"
      far-bank "toy-boat-far-bank"
      narrow "toy-bridge-first-mark"
      wide "toy-bridge-wide-mark"
      post "toy-bridge-movable-post"
      letter "amis-picture-letter"
      hull-width 5
      cargo-width 9
      gap-before 7
      gap-after 11)

(assert (= (get ami.fields "age") 2))
(assert (= (get lise.fields "role") "turner"))
(assert (= (get ginger.fields "species") "dog"))
(assert (= (get spool.fields "species") "hen"))
(assert (= (ginger.one "owner") (spool.one "owner") lise.id))
(assert (= (ginger.one "home") (spool.one "home") (lise.one "home") home.id))
(assert (= (lead.one "used-with") ginger.id))
(assert (= (scoop.one "used-with") spool.id))
(assert (in lise.id (moss.targets "neighbor")))
(assert (in acorn.id (red.targets "joins")))
(assert (< hull-width gap-before cargo-width gap-after))
(for [[item owner place slot use] [[boat ami origin "shelf" "float"] [gloves ami origin "hook" "warm"]
                                   [pencil ami origin "desk" "write"] [tin ami origin "shelf" "keep"]
                                   [lead lise home "hook" "walk"] [scoop lise home "shelf" "feed"]
                                   [mat home home "floor" "wipe"] [caliper lise home "hook" "measure"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn crossing-answer [world]
  (cond
    (and (= (.get world.positions post) wide)
         (= (.get world.positions tin.id) boat.id)
         (= (.get world.positions letter) tin.id)
         (= (.get world.positions boat.id) far-bank))
      "Lise widened the gap and Ami floated across with the tin and letter together."
    (and (= (.get world.positions post) narrow)
         (= (.get world.positions tin.id) dock)
         (= (.get world.positions letter) boat.id)
         (= (.get world.positions boat.id) far-bank))
      "Ami moved only the letter into the boat. It passed the old posts and the tin stayed on the dock."
    True "The boat hasn't brought its letter past the posts yet."))

(defn pets-answer [world]
  (if (and (= (.get world.positions ginger.id) dog-bed)
           (= (.get world.positions spool.id) yard)
           (= (.get world.positions lead.id) hooks)
           (= (.get world.positions scoop.id) shelf)
           (= (.get world.positions mat.id) home.id))
    "Ginger is on its rug and Spool is in the hen yard. Lise put away the dog's lead and the hen's scoop."
    "Lise is still clearing the pet side of the doorway."))

(setv BoatThatWouldntPass
  (connected-story
    "The Boat That Wouldn't Pass" origin.id
    "You're Ami Dan. Moss says Lise has put a little bridge across the rain tray for your boat. You have a picture to take to the other end. You've drawn one big line across it so Lise will know it's yours. You want to put it in your tin before it goes."
    "Help the toy boat bring your picture through the two bridge posts."
    {"float-through-the-wide-gap" #("the-post-goes-out" "The tin goes by the first post, then the second. You hold your own hands wide until the boat touches the bank. “Big,” you say. Lise holds the boat steady so you can show Moss how wide the gap is now.")
     "float-the-letter-alone" #("only-the-letter-goes" "You tap the tin once where it sits on the dock. Then you point at the folded picture on the other side. “There.” Lise leans down to see the thick pencil line, still inside the boat.")}
    #((Beat "pack-the-picture" "carry-the-boat-and-letter" boat.id
        "Moss helps you pull your gloves on. You make the last pencil line first, with one glove off, then put the pencil and the folded picture into your tin. You close the lid and hold the boat where Moss can help you keep it level. You say “Boat,” so they know which thing has to go."
        "Ami prepared the picture, tin, gloves and boat for the visit with Moss."
        :reveal #(#(boat.id "pack") #(gloves.id "pack") #(tin.id "pack") #(pencil.id tin.id)
                   #(letter tin.id) #(moss.id home.id))
        :pattern "bring the letter in ?thing")
      (Beat "clear-the-clay-step" "ask-about-the-animals" lise.id
        "Lise brings Ginger in on its own lead. Moss shows you how to wipe both shoes on the mat while there is room. Lise unclips the dog on its rug and hangs the lead up. Then she takes the feed scoop to Spool in the hen yard, puts the scoop back and closes the yard gate."
        "Lise settled Ginger and fed Spool with the right gear before play."
        :after #("pack-the-picture") :carry #(boat.id)
        :reveal #(#(ginger.id dog-bed) #(spool.id yard) #(lead.id hooks) #(scoop.id shelf))
        :pattern "ask ?thing to clear the way to the tray")
      (Beat "try-the-loaded-boat" "try-the-bridge-with-the-tin" basin
        "Moss keeps a hand by the boat while you set the closed tin across it. The hull stays up. The boat glides as far as the posts before the corner of the tin bumps the wood. You push at the back once. It still stops in the same place. Lise holds the tray steady."
        "Ami tried the floating boat with its whole cargo and found the tin reached both sides of the gap."
        :after #("clear-the-clay-step") :carry #(boat.id tin.id)
        :reveal #(#(boat.id basin) #(tin.id boat.id))
        :pattern "try the loaded boat in ?thing")
      (Beat "compare-the-two-widths" "check-the-space-between-posts" lise.id
        (+ "Lise lifts the boat out and opens her caliper across the hull. She sets it down before she shows you her fingers. “"
           (str hull-width) " across the boat. " (str cargo-width) " across the tin. The gap is only "
           (str gap-before) ".” You put one finger on the tin and one on the post when she asks which parts touched.")
        "Lise measured the hull, tin and clear gap and showed Ami which parts touched."
        :after #("try-the-loaded-boat")
        :reveal #(#(caliper.id table) #(boat.id dock))
        :pattern "compare the widths with ?thing")
      (Beat "move-one-post-back" "make-room-for-the-tin" lise.id
        "You point at the post. “Out.” Lise shifts its wooden foot to the next mark on the tray. She holds the bridge while it sits down in the wider spot. You put your tin back across the boat and Moss helps you set the whole thing back on the water."
        "Lise widened the model bridge while Ami kept the tin as cargo."
        :after #("compare-the-two-widths") :group "bridge-plan"
        :reveal #(#(post wide) #(boat.id basin)) :pattern "ask ?thing to move the post out")
      (Beat "float-through-the-wide-gap" "send-the-tin-through" basin
        "You give the boat the same little push. The tin turns a bit, then the corner goes clear. Lise reaches the far end when you say “Stop.” The boat has crossed with the picture still in its tin."
        "Ami floated the loaded boat past the widened posts."
        :after #("move-one-post-back")
        :reveal #(#(boat.id far-bank)) :pattern "float the tin past the posts in ?thing")
      (Beat "take-the-letter-out" "leave-the-tin-on-the-dock" moss.id
        "You put your palm on the tin. “Here.” Moss lifts it off the boat and opens it on the dock. You take the picture out and fold it small enough to lie inside the hull. The pencil goes back in the tin. Lise leaves both posts where they were."
        "Ami chose a smaller load and left the original bridge in place."
        :after #("compare-the-two-widths") :group "bridge-plan"
        :reveal #(#(tin.id dock) #(letter boat.id) #(boat.id basin))
        :pattern "put just the letter in with ?thing")
      (Beat "float-the-letter-alone" "send-the-small-load-through" basin
        "Moss puts two fingers in the water behind the boat and waits for you to push. The paper stays inside as the hull comes between the same posts without touching either. Lise reaches for the boat at the far bank. You point back to the tin. It's still where you told Moss to put it."
        "Ami floated the letter alone through the unchanged gap."
        :after #("take-the-letter-out")
        :reveal #(#(boat.id far-bank)) :pattern "float the letter past the posts in ?thing"))
    :rooms [origin.id red.id acorn.id home.id]
    :cast {moss.id origin.id lise.id home.id ginger.id home.id spool.id home.id}
    :props {boat.id None gloves.id None pencil.id None tin.id None lead.id None scoop.id None mat.id None
            caliper.id None hooks home.id shelf home.id yard home.id dog-bed home.id table home.id
            basin home.id dock home.id far-bank home.id narrow home.id wide home.id post narrow letter origin.id}
    :local {hooks (Entity "feature" "the lead hooks" #("hooks") "Ginger's lead hangs clear of the mat.")
            shelf (Entity "feature" "the hen feed shelf" #("shelf") "Lise puts the scoop back here.")
            yard (Entity "feature" "the hen yard" #("yard") "Spool has room to scratch behind the gate.")
            dog-bed (Entity "feature" "the dog's rug" #("rug") "Ginger can lie down out of the way.")
            table (Entity "feature" "the low game table" #("table") "Lise puts the caliper down flat here.")
            basin (Entity "feature" "the rain tray" #("tray") "Ami can float the toy while the grownups steady it.")
            dock (Entity "feature" "the pretend dock" #("dock") "Something can wait here without getting wet.")
            far-bank (Entity "feature" "the far bank" #("bank") "The place to catch the boat after it crosses.")
            narrow (Entity "feature" "the first bridge mark" #("mark") "This is the original gap.")
            wide (Entity "feature" "the wider bridge mark" #("wide mark") "The boat and crosswise tin can pass here.")
            post (Entity "feature" "the movable bridge post" #("post") "Lise can lift the foot and put it in a wider spot.")
            letter (Entity "item" "Ami's picture letter" #("letter") "A thick pencil line crosses the page.")}
    :open-holders {hooks "on" shelf "on" yard "in" dog-bed "on" table "on" basin "in" dock "on"
                   far-bank "on" narrow "on" wide "on" boat.id "in" tin.id "in"}
    :fixtures [boat.id gloves.id pencil.id tin.id lead.id scoop.id mat.id caliper.id letter]
    :details {home.id "Lise has a shallow rain tray ready at 25 Acorn Row. The hall stays clear for Ginger and the hen gear."}
    :answers {"how did the boat get through" crossing-answer
              "where are ginger and spool" pets-answer
              "where is the tin" (fn [world] (at-item world tin.id))
              "where is the movable post" (fn [world] (at-item world post))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BoatThatWouldntPass
    {"float-through-the-wide-gap" [["How did the boat get through?" "tin and letter together"]
                                   ["Where are Ginger and Spool?" "Spool is in the hen yard"]
                                   ["Where is the tin?" "in Ami's toy boat"]
                                   ["Where is the movable post?" "on the wider bridge mark"]]
     "float-the-letter-alone" [["How did the boat get through?" "Ami moved only the letter"]
                               ["Where are Ginger and Spool?" "Lise put away the dog's lead"]
                               ["Where is the tin?" "on the pretend dock"]
                               ["Where is the movable post?" "on the first bridge mark"]]}))

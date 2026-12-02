"The Backward Letter. Ewan tries two proofs before offering one at the kiosk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      desk-tag (village.fact "cress-print-room-stamp-desk-location-marker")
      drawer (village.fact "cress-print-room-type-drawer")
      tab (village.fact "cress-print-room-type-drawer-index-tab")
      cord (village.fact "cress-print-room-drying-cord")
      cord-tag (village.fact "cress-print-room-drying-cord-location-marker")
      key (village.fact "cress-print-room-kit-bench-key")
      kiosk (village.fact "school-brae-kiosk")
      hatch (village.fact "school-brae-kiosk-hatch-counter")
      token (village.fact "school-brae-kiosk-hatch-counter-claim-token")
      tin-box (village.fact "school-brae-kiosk-tin-box")
      desk (village.one desk-tag.id "kept-at")
      workshop (village.one desk.id "building")
      miles (village.one workshop.id "stewards")
      ava (village.one kiosk.id "stewards")
      ewan (village.fact "ewan-knox")
      fern (village.one workshop.id "street")
      lane (village.one kiosk.id "street")
      period "spring-afternoon"
      backward "backward-bread-proof"
      clean "straight-bread-proof"
      sleeve "print-room-travel-sleeve"
      prompt "backward-letter-riddle")

(assert (in miles.id (ewan.targets "parent")))
(assert (= (get miles.fields "role") "baker"))
(assert (workshop.allowed? "manage" miles.id))
(assert (kiosk.allowed? "manage" ava.id))
(assert (in lane.id (fern.targets "joins")))
(for [place [desk drawer cord]]
  (assert (= (place.one "building") workshop.id))
  (assert (= (get place.fields "access") "staff")))
(for [place [hatch tin-box]]
  (assert (= (place.one "building") kiosk.id)))
(for [[item holder owner keeper slot] [[desk-tag desk workshop miles "shelf"]
                                       [tab drawer workshop miles "shelf"]
                                       [cord-tag cord workshop miles "shelf"]
                                       [key workshop workshop miles "hook"]
                                       [token hatch kiosk ava "shelf"]]]
  (assert (= (village.initial-placement item.id) #(holder.id slot)))
  (assert (= (item.one "owner") owner.id))
  (assert (item.allowed? "shift" keeper.id))
  (assert (not (item.allowed? "take" ewan.id))))

(defn display-answer [world]
  (cond
    (and (= (.get world.positions clean) hatch.id) (= (.get world.positions backward) tin-box.id)
         (= (.get world.positions prompt) tin-box.id))
      "BREAD is on the hatch counter. The backward print is in the Tin Box as a separate puzzle."
    (and (= (.get world.positions clean) hatch.id) (= (.get world.positions backward) sleeve))
      "The clear BREAD sign is the only one up. The first proof is still in your sleeve."
    True "The kiosk signs haven't been put up yet."))

(defn letter-answer [world]
  (if (in "proof-at-the-desk" world.story)
    "The R is backward on the first proof. Miles set it up to see who would spot it."
    "You haven't pulled a proof from the stamp desk yet."))

(setv BackwardLetter
  (connected-story
    "The Backward Letter" workshop.id
    "You're Ewan Knox. Dad has invited you into the Cress Print Room to help make a sign for the little bread rolls people collect at the kiosk. He says he's set the first line himself. He's also standing a little too far back from the bench, with the look he gets when he's trying to make you find a joke on your own."
    "Make sure the kiosk's pickup sign can be read. Decide whether to leave the first proof there as a puzzle."
    {"leave-a-puzzle" #("the-first-proof-gets-a-turn" "Ava checks the shelf where the claim token goes, then asks to have another look inside the Tin Box. You wait while she turns the page round.")
     "post-only-the-sign" #("bread-you-can-read-in-line" "Ava sets the clear sign at the angle it will be seen from outside. At the back of the little queue you can read it over her shoulder. You keep the sleeve under your arm. Dad will know which proof you have left.")}
    #((Beat "proof-at-the-desk" "try-the-first-impression" desk-tag.id
        (+ "Dad sets a sheet beneath the " (desk-tag.attribute "hue" period) " marker and tells you when to lift. "
           "It says BЯEAD. You can read the rest so easily that your eye skips right over the R. On the second look you start to laugh. "
           "“Nearly took a letter home without looking at it,” Dad says. He keeps one finger on the dry margin until you get hold of it.")
        "Miles and Ewan made a first proof with one backward letter."
        :reveal #(#(backward desk.id)) :pattern "pull a proof below ?thing")
      (Beat "find-the-right-r" "read-the-drawer-index" tab.id
        (+ "The " (tab.attribute "hue" period) " index tab marks the ordinary capital letters. Dad draws the drawer out; the rows seem wrong to you until he holds an R against a bit of glass. "
           "“This is the one that looks wrong in your hand,” he says. “On paper it'll come out the way you expect.” "
           "He picks it up himself and leaves the tray in order.")
        "Miles used the indexed drawer to choose the letter that would print a normal R."
        :after #("proof-at-the-desk") :pattern "find the ordinary letter from ?thing")
      (Beat "make-the-clear-proof" "reset-the-form" key.id
        (+ "Dad takes the " (key.attribute "base" period) " bench key from its hook and loosens the corner of the form. He replaces the letter, tightens it, and hangs the key back. "
           "You put the old proof alongside the new one. BREAD takes almost no time to read. You have to stop yourself turning your head for the other one.")
        "Miles reset and secured the form and printed a readable BREAD sign."
        :after #("find-the-right-r") :reveal #(#(clean desk.id))
        :pattern "watch dad reset the form with ?thing")
      (Beat "dry-the-pair" "clip-both-proofs" cord-tag.id
        (+ "Dad brings the two papers over to the cord. You clip them under the " (cord-tag.attribute "hue" period)
           " drying marker so they don't get stacked up with the wet work. After a while you test both corners. "
           "Nothing comes off on your thumb. Dad lets you take the pair in a stiff sleeve with the plain one to the front.")
        "Ewan dried both proofs, then took them in a stiff sleeve to show Ava."
        :after #("make-the-clear-proof")
        :reveal #(#(sleeve "pack") #(backward sleeve) #(clean sleeve))
        :pattern "dry both proofs by ?thing")
      (Beat "try-the-queue-view" "read-from-the-customer-side" ava.id
        "Ava turns the sleeve at arm's length, as if you're standing two people behind her. “I'd read that first one better if I already knew what was in the paper bag,” she says. “What if I just came for someone else's parcel?” You pull the plain one to the front. She can see the word before you finish pulling it out."
        "Ava compared the proofs from a customer's viewpoint and chose the clear one for the queue."
        :after #("dry-the-pair") :carry #(sleeve) :pattern "show both proofs to ?thing")
      (Beat "test-the-hatch-claim" "check-the-claim-token" token.id
        (+ "Ava sets the " (token.attribute "hue" period) " token on the customer side and asks you what it claims from here. "
           "You point at the clear BREAD sign, which fits next to the token. She clips it there and puts the token back. "
           "“The other one could be something to look at once you know where your bread is,” she says.")
        "Ava tested the claim with the token and posted the readable sign at the hatch."
        :after #("try-the-queue-view") :carry #(sleeve)
        :reveal #(#(clean hatch.id)) :pattern "test the sign beside ?thing")
      (Beat "leave-a-puzzle" "share-the-first-proof" tin-box.id
        "You put the backward proof in the Tin Box and write a little strip for the front. Find the letter that's facing away. Ava reads the strip from the hatch before she agrees to leave it there. “All right,” she says. “Tell me the answer after closing if I still haven't got it.”"
        "Ewan left the first proof in the Tin Box as a puzzle separate from the pickup sign."
        :after #("test-the-hatch-claim") :carry #(sleeve) :group "share-or-keep"
        :reveal #(#(backward tin-box.id) #(prompt tin-box.id)) :pattern "leave a letter puzzle in ?thing")
      (Beat "post-only-the-sign" "keep-the-first-proof" ava.id
        "You slide the first proof deeper into its sleeve. It can go back with you. “If I stare at it long enough, I can't tell the difference anymore,” you say. Ava presses the clip down again and then takes one step back to read the word the way someone waiting will read it."
        "Ewan kept the backward proof for Miles and left the kiosk with one public sign."
        :after #("test-the-hatch-claim") :carry #(sleeve) :group "share-or-keep"
        :pattern "tell ?thing to keep only the clear sign up"))
    :rooms [workshop.id desk.id drawer.id cord.id fern.id lane.id kiosk.id hatch.id tin-box.id]
    :cast {miles.id workshop.id ava.id kiosk.id}
    :props {desk-tag.id None tab.id None cord-tag.id None key.id None token.id None backward None clean None sleeve None prompt None}
    :local {backward (Entity "item" "the backward BЯEAD proof" #("first proof") "One letter faces away from the others.")
            clean (Entity "item" "the readable BREAD sign" #("clear sign") "The whole word can be read at a glance.")
            sleeve (Entity "item" "the stiff print sleeve" #("sleeve") "It keeps the papers flat on the road.")
            prompt (Entity "item" "the riddle strip" #("riddle") "Find the letter that is facing away.")}
    :aliases {ava.id #("ava") token.id #("claim token") tab.id #("index tab") key.id #("bench key")}
    :details {workshop.id "At 48 Fern Road, Dad has let you into the print room while he works."
              drawer.id "The staff type drawer opens toward Dad, with a tab at the capitals."
              cord.id "The drying cord runs above the second worktop."
              kiosk.id "The public kiosk at 50 Cress Lane takes pickup claims at its hatch."
              tin-box.id "The Tin Box is somewhere for the public to leave or find small slips."}
    :fixtures [desk-tag.id tab.id cord-tag.id key.id token.id backward clean sleeve prompt]
    :open-holders {sleeve "in"}
    :answers {"what is on display at the kiosk" display-answer
              "which letter was backward" letter-answer
              "where is the bench key" (fn [world] (at-item world key.id))
              "where is the claim token" (fn [world] (at-item world token.id))
              "where is the first proof" (fn [world] (at-item world backward))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check BackwardLetter
    {"leave-a-puzzle" [["What is on display at the kiosk?" "Tin Box as a separate puzzle"]
                      ["Which letter was backward?" "The R is backward"]
                      ["Where is the bench key?" "at Cress Print Room"]
                      ["Where is the claim token?" "at Hatch Counter"]
                      ["Where is the first proof?" "at Tin Box"]]
     "post-only-the-sign" [["What is on display at the kiosk?" "the only one up"]
                           ["Which letter was backward?" "The R is backward"]
                           ["Where is the bench key?" "at Cress Print Room"]
                           ["Where is the claim token?" "at Hatch Counter"]
                           ["Where is the first proof?" "in the stiff print sleeve"]]}))

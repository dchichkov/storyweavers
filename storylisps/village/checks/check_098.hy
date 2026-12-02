"The Turn with No Sign. Kiran checks a dog-walking route after the parcel light goes out."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      kiran-bag (village.fact "kiran-patel-cloth-bag")
      hat (village.fact "kiran-patel-rain-hat")
      pru (village.fact "gorsewell-pru")
      pru-lead (village.fact "gorsewell-pru-lead")
      wag (village.fact "gorsewell-wag")
      wag-lead (village.fact "gorsewell-wag-lead")
      mat (village.fact "gorsewell-25-haw-lane-doormat")
      pad (village.fact "osman-yildiz-route-pad")
      tin (village.fact "osman-yildiz-pocket-tin")
      bag (village.fact "osman-yildiz-cloth-bag")
      kiran (village.one kiran-bag.id "owner")
      osman (village.one pad.id "owner")
      home (village.one kiran.id "home")
      osman-home (village.one osman.id "home")
      parcel-shed (village.fact "whitepath-parcel-shed")
      white (village.one parcel-shed.id "street")
      haw (village.one osman-home.id "street")
      well (village.one home.id "street")
      gorse (village.fact "gorse-way")
      period "winter-dusk"
      hook "osmans-front-hook"
      shelf "osmans-front-shelf"
      desk "osmans-route-desk"
      lamp "light-under-the-parcel-porch"
      glowing "parcel-light-is-on"
      seam "the-seam-in-the-paving"
      bend "gorse-way-bend"
      corner "well-steps-corner"
      note "osmans-weathered-first-route"
      direct "osmans-short-route-note"
      loop-note "osmans-long-route-note")

(assert (parcel-shed.allowed? "manage" osman.id))
(assert (= (get osman.fields "role") "driver"))
(for [[from to] [[well haw] [haw white] [white gorse] [gorse well]]]
  (assert (in to.id (from.targets "joins"))))
(for [[animal lead] [[pru pru-lead] [wag wag-lead]]]
  (assert (= (animal.one "owner") (lead.one "owner") osman.id))
  (assert (= (animal.one "home") osman-home.id))
  (assert (= (lead.one "used-with") animal.id))
  (assert (lead.allowed? "shift" osman.id))
  (assert (not (lead.allowed? "take" kiran.id))))
(for [[item owner holder slot] [[kiran-bag kiran home "hook"] [hat kiran home "hook"]
                                [pru-lead osman osman-home "hook"] [wag-lead osman osman-home "hook"]
                                [mat osman-home osman-home "floor"] [pad osman osman-home "desk"]
                                [tin osman osman-home "shelf"] [bag osman osman-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(holder.id slot))))

(defn walk-to [place]
  #(#(osman.id place) #(pru.id place) #(wag.id place)))

(defn route-answer [world]
  (cond
    (= (.get world.positions direct) pad.id)
      "The route pad gives the paving seam and the name Haw Lane for the short turn."
    (= (.get world.positions loop-note) pad.id)
      "The route pad gives the longer route down Gorse Way and around Well Steps."
    True "The route pad hasn't been updated for dusk yet."))

(defn light-answer [world]
  (if (= (.get world.positions glowing) lamp)
    "The parcel porch light is still on."
    "Osman turned it off when the shed closed. The turn is still there."))

(defn dog-answer [world]
  (if (and (= (.get world.positions osman.id) osman-home.id)
           (= (.get world.positions pru.id) (.get world.positions wag.id) osman-home.id)
           (= (.get world.positions pru-lead.id) (.get world.positions wag-lead.id) hook)
           (or (in "record-the-short-turn" world.story) (in "record-the-long-loop" world.story)))
    "Both dogs are home and Osman put both leads back on his hook."
    (+ (at-item world pru.id) " " (at-item world wag.id))))

(setv TurnWithNoSign
  (connected-story
    "The Turn with No Sign" home.id
    "You're Kiran Patel. Osman asked if his evening route can be followed by someone who doesn't already know it. His first instruction says to turn once the parcel porch light is behind you. You can follow that in daylight when the sign is clear, or when the light's on. You want to know what you'd do after Osman goes round and switches it off."
    "Check whether the parcel light is a useful instruction and help Osman write a route that works after closing."
    {"record-the-short-turn" #("a-turn-by-the-paving" "With his coat off, Osman reads the two new lines without looking out the window. He leaves the place where the light was mentioned crossed through once. You can still see why he wrote it.")
     "record-the-long-loop" #("a-loop-you-can-say-in-order" "Osman says Gorse, Well, Haw from the hook all the way back to the desk. On the third name Pru puts its chin down as if the last part was for it.")}
    #((Beat "pack-in-case-of-rain" "pack-the-test-route" kiran-bag.id
        (+ "You put on the " (hat.attribute "hue" period) " hat and fold the old directions into your "
           (kiran-bag.attribute "hue" period) " cloth bag. There's a streak of ink through the bit that says turn when you lose the light. "
           "You can still read it, but you'll ask Osman what counts as losing it.")
        "Kiran took their own hat, bag and Osman's old route copy."
        :reveal #(#(hat.id "pack") #(kiran-bag.id "pack") #(note kiran-bag.id))
        :pattern "pack the route in ?thing")
      (Beat "get-ready-at-number-25" "wait-for-both-leads" osman.id
        (+ "At number 25 Pru waits on the far side of the " (mat.attribute "base" period) " mat. "
           "Wag keeps putting its front feet across it to see whether Osman is ready. He clips each dog's own lead on and takes both handles himself. "
           "“I'll see to them,” he says. “You tell me which way you would go.”")
        "Osman clipped on his own dogs' leads and kept both handles."
        :after #("pack-in-case-of-rain") :reveal #(#(pru-lead.id osman.id) #(wag-lead.id osman.id))
        :pattern "wait for ?thing to clip both leads")
      (Beat "save-the-dry-copy" "ask-for-the-pocket-tin" osman.id
        "Osman takes his route pad off the desk and puts it back after checking the first line. He opens his pocket tin for your damp copy, folds the paper the other way, and puts the tin in his cloth bag. “I wrote that line in the morning,” he says. “We'll look at it from the other side before we cross it out.”"
        "Osman protected the working directions in his tin and carried the tin in his own bag."
        :after #("get-ready-at-number-25") :carry #(kiran-bag.id)
        :reveal (+ #(#(note tin.id) #(tin.id bag.id) #(bag.id osman.id)) (walk-to white.id))
        :pattern "give the old route copy to ?thing")
      (Beat "watch-the-porch-go-dark" "test-the-old-landmark" lamp
        "At 46 Whitepath Osman reaches the switch by the door with the two leads short in his other hand. When the light goes out, you can see the white trim for a moment. Then your eye settles on the lit window two doors along. You would have called that the porch light if you had come round the bend just now."
        "Osman closed his parcel porch and Kiran found the old instruction ambiguous in the dark."
        :after #("save-the-dry-copy") :reveal #(#(glowing parcel-shed.id))
        :pattern "watch what changes at ?thing")
      (Beat "check-the-permanent-turn" "check-what-stays-visible" seam
        (+ "You walk far enough back to find the place where the " (white.attribute "surface" period)
           " ends and the smooth road starts. The street name reads Haw Lane even without the porch light. "
           "Osman tests the way you said it by facing back toward the parcel shed and trying the turn again.")
        "Kiran found the seam and checked the signed turn from both approaches."
        :after #("watch-the-porch-go-dark") :pattern "check the street name by ?thing")
      (Beat "use-the-short-turn" "lead-back-by-the-seam" osman.id
        "You ask Osman to look at the place where the surface changes. He waits until the dogs are still before he tries the instruction. “I could say that to someone whose hands were full,” he says. You take the short turn together. He lets Pru and Wag stop for one good sniff before he goes through his gate."
        "Osman and Kiran tested the signed short turn all the way back to his door."
        :after #("check-the-permanent-turn") :group "return-route"
        :reveal (walk-to osman-home.id) :pattern "show ?thing the short turn")
      (Beat "record-the-short-turn" "write-the-paving-instruction" pad.id
        "At number 25 Osman puts the leads back on the hook. You hold the route pad while he puts paving ends above turn to Haw Lane. He dries the old copy on the edge of the desk. “I can still use the short one,” he says. “I'll give it the name it has on the street.”"
        "Osman wrote a short all-weather instruction and hung both leads up."
        :after #("use-the-short-turn")
        :reveal #(#(direct pad.id) #(note desk) #(pru-lead.id hook) #(wag-lead.id hook))
        :pattern "record the short turn in ?thing")
      (Beat "choose-the-loop" "lead-round-the-long-way" osman.id
        "“Somebody could miss the seam coming that way,” you say. You ask Osman to try the longer loop. He takes the inside of the bend where Wag wants to follow a smell, and calls both dogs back to his side before following you toward Gorse Way."
        "Kiran chose the longer loop and led Osman and the dogs toward Gorse Way."
        :after #("check-the-permanent-turn") :group "return-route"
        :reveal (walk-to gorse.id) :pattern "suggest the longer loop to ?thing")
      (Beat "check-the-gorse-bend" "name-the-first-leg" bend
        "At the Gorse Way bend, the next sign is on the side you're already facing. You say Gorse Way without pointing. Osman can find the sign from what you said. He lets the dogs settle against the verge before you both name the way to Well Steps."
        "Kiran tested the first signed leg of the long loop from the Gorse Way bend."
        :after #("choose-the-loop")
        :reveal (walk-to well.id) :pattern "say the first street from ?thing")
      (Beat "check-the-last-two-names" "join-back-to-haw-lane" corner
        "You can see the Well Steps sign and then the Haw Lane one without looking across any porch. You practice the whole list from Whitepath to number 25, leaving a breath between the names. Osman asks for one repeat while he brings the leads round the last bend."
        "Kiran tested the Well Steps and Haw Lane legs and brought the group back to number 25."
        :after #("check-the-gorse-bend")
        :reveal (walk-to osman-home.id) :pattern "say the last two streets at ?thing")
      (Beat "record-the-long-loop" "write-the-three-street-instruction" pad.id
        "Osman dries the old copy on the desk, hangs the leads up and writes three names straight down the page. “I won't need anyone to remember a window now,” he says. He reads them back once with his eyes on the pad, and once without it."
        "Osman wrote the longer route by its three street names and hung both leads up."
        :after #("check-the-last-two-names")
        :reveal #(#(loop-note pad.id) #(note desk) #(pru-lead.id hook) #(wag-lead.id hook))
        :pattern "record the longer loop in ?thing"))
    :rooms [home.id osman-home.id haw.id white.id gorse.id well.id parcel-shed.id]
    :cast {osman.id osman-home.id pru.id osman-home.id wag.id osman-home.id}
    :props {kiran-bag.id None hat.id None pru-lead.id hook wag-lead.id hook mat.id None
            pad.id desk tin.id shelf bag.id hook shelf osman-home.id hook osman-home.id desk osman-home.id
            lamp white.id glowing lamp seam white.id bend gorse.id corner well.id note None direct None loop-note None}
    :local {hook (Entity "feature" "the front hook" #("hook") "Pru's cream lead and Wag's brown lead have separate hooks.")
            desk (Entity "feature" "Osman's route desk" #("desk") "The route pad lies open where Osman can read back a line.")
            shelf (Entity "feature" "the pocket shelf" #("shelf") "Osman's route tin fits beside the door.")
            lamp (Entity "feature" "the parcel porch lamp" #("lamp") "The light under the porch belongs to the parcel shed.")
            glowing (Entity "feature" "the patch of light" #() "A patch of light lies across the white trim before closing.")
            seam (Entity "feature" "the paving seam" #("seam") "The end of the paving lines up with the Haw Lane turn.")
            bend (Entity "feature" "the Gorse Way bend" #("bend") "A street name is visible without the parcel porch.")
            corner (Entity "feature" "the Well Steps corner" #("corner") "You can see the sign for Haw Lane from the approach.")
            note (Entity "item" "the old route copy" #("copy") "Turn when you lose the porch light.")
            direct (Entity "item" "the short-turn entry" #() "At the paving seam, turn to Haw Lane.")
            loop-note (Entity "item" "the longer-loop entry" #() "From Whitepath go by Gorse Way, Well Steps and Haw Lane.")}
    :aliases {osman.id #("osman") pad.id #("route pad") kiran-bag.id #("my bag")}
    :details {osman-home.id "At 25 Haw Lane the outside mat is below Osman's route desk window."
              white.id "The parcel shed at number 46 stands close to the bend on Whitepath."}
    :fixtures [kiran-bag.id hat.id pru-lead.id wag-lead.id mat.id pad.id tin.id bag.id note direct loop-note]
    :closed [parcel-shed.id]
    :open-holders {hook "on" shelf "on" desk "on" lamp "on" pad.id "in" tin.id "in" bag.id "in" kiran-bag.id "in"}
    :answers {"which route is in the pad" route-answer
              "is the parcel light on" light-answer
              "are the dogs home" dog-answer
              "where is the old copy" (fn [world] (at-item world note))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check TurnWithNoSign
    {"record-the-short-turn" [["Which route is in the pad?" "paving seam"]
                              ["Is the parcel light on?" "Osman turned it off"]
                              ["Are the dogs home?" "Both dogs are home"]
                              ["Where is the old copy?" "on Osman's route desk"]]
     "record-the-long-loop" [["Which route is in the pad?" "down Gorse Way and around Well Steps"]
                             ["Is the parcel light on?" "Osman turned it off"]
                             ["Are the dogs home?" "Both dogs are home"]
                             ["Where is the old copy?" "on Osman's route desk"]]}))

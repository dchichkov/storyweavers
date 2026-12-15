"A green marker and a place for Bun."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "rose-bend-milk-kiosk-change-slot-location-marker")
      kiosk (v.fact "rose-bend-milk-kiosk")
      slot (v.fact "rose-bend-milk-kiosk-change-slot")
      road (v.fact "rose-bend")
      tari (v.fact "tari-day")
      farah (v.fact "farah-bakr"))

(assert (and (= (marker.one "owner") kiosk.id)
             (= (marker.one "kept-at") slot.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (get marker.fields "slot") "shelf")))
(assert (and (marker.allowed? "shift" tari.id)
             (marker.allowed? "lend" tari.id)))
(assert (and (= (get tari.fields "pronouns") "he")
             (= (get farah.fields "pronouns") "she")
             (in "primrose-bun" (tari.targets "pets"))))
(assert (and (= (road.attribute "access") "open")
             (= (slot.one "street") road.id)
             (= (kiosk.one "street") road.id)
             (in farah.id (kiosk.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("rose-bend-milk-kiosk-change-slot-location-marker"
                     "rose-bend-milk-kiosk"
                     "rose-bend-milk-kiosk-change-slot"
                     "rose-bend"
                     "tari-day"
                     "farah-bakr")
      bun "slot-try-bun"
      mat "slot-try-mat"
      patch "slot-try-patch"
      stand "slot-try-stand"
      rail "slot-try-rail"
      card "slot-try-card")

(defn marker-place [w] (at-item w marker.id))
(defn card-place [w] (at-item w card))
(defn mat-place [w] (at-item w mat))
(defn bun-place [w] (at-item w bun))

(defn first-result [w]
  (if (in "first-try" w.story)
    "Bun chose the mat instead of following the marker. The card fell onto the patch."
    "Tari is in the middle of the first try. Bun has not made that choice yet."))

(defn next-plan [w]
  (cond
    (in "mat-finish" w.story)
      "The mat is on the patch, with Bun on it. The marker is on the stand."
    (in "rail-finish" w.story)
      "The marker is on the rail. Bun and the mat are beside the stand."
    (in "mat-return" w.story)
      "Bun has followed the mat to the patch. The marker is on the stand."
    (in "mat-slide" w.story)
      "The mat is on the patch. Bun has stepped off it and has not followed it yet."
    (in "rail-shift" w.story)
      "Tari has shifted the marker to the rail. The mat is still beside the stand."
    (in "card-shift" w.story)
      "The card is on the stand, making room on the rail. The marker is still on the stand."
    (in "choose-mat" w.story)
      "The visitor chose to move the mat. It has not moved yet."
    (in "choose-rail" w.story)
      "The visitor chose to shift the marker. It has not moved yet."
    (in "offer" w.story)
      "Farah has offered a choice: move the mat or ask Tari to shift the marker."
    True
      "No new plan has been chosen."))

(defn marker-plan [w]
  (cond
    (in "rail-shift" w.story)
      "Tari shifted the marker onto the rail for this try. He has not lent it."
    (in "set-marker" w.story)
      "Tari set the marker on the stand for this try. He has not lent it."
    True
      "Tari is holding the marker for the first try. He has not lent it."))

(setv story-type
  (connected-story
    "Bun Chooses the Mat"
    road.id
    "Tari is halfway through a small try outside the shut Milk Kiosk. He holds the green Change Slot marker low and calls Bun toward it. Farah waits beside a little stand with a blue card on top. Bun turns sharply away from Tari's hand, straight toward a cloth mat. ‘Oh,’ says Farah. ‘That's not where I thought Bun would go.’"
    "See what Bun chooses, then help Farah and Tari prepare a different next try."
    {"mat-finish" #("mat-on-patch"
                    "Bun has a place on the patch, and the marker remains on the stand for the next try.")
     "rail-finish" #("marker-on-rail"
                     "The marker is on the rail, and Bun's mat remains beside the stand for the next try.")}
    #(
      (Beat "first-try" "invite-follow" tari.id
        "‘Bun, over here,’ Tari says, showing the green edge in his hand. Bun turns to the cloth mat instead and steps onto it. A quick push catches the stand, and the blue card slips off onto the paved patch. Tari had expected Bun to follow his hand; his call has not brought Bun across. Farah looks down at the card. ‘Well, that tells us something.’"
        "The first invitation failed; Bun chose the mat and the card fell."
        :reveal #(#(bun mat) #(card patch))
        :pattern "invite bun to follow with ?thing")

      (Beat "rescue-card" "rescue-card" farah.id
        "You pick the card up from the patch before a breeze can turn it over. Farah holds out her hand toward the rail. ‘There, please. I want to see it from the path.’ You lay it flat on the rail; she presses one corner and lets go. The card stays where you placed it, with its blue face up."
        "The visitor moved the fallen card onto the rail."
        :after #("first-try")
        :reveal #(#(card rail))
        :pattern "rescue the card with ?thing")

      (Beat "notice-mat" "notice-mat" tari.id
        "Tari crouches near Bun without moving the mat. Bun stays on the cloth, looking from his hand to the stand. ‘I thought the green thing would be the interesting one,’ he says. ‘I didn't think about the place Bun was standing.’ Farah points out that the mat is close enough to the stand for another push to reach it."
        "Tari noticed Bun's choice and the place of the mat beside the stand."
        :after #("rescue-card")
        :pattern "study the mat with ?thing")

      (Beat "set-marker" "set-marker" tari.id
        "Tari lays the oval wooden marker on the stand, green face up. The wood makes a soft tap. ‘It belongs with the Change Slot,’ he says. ‘I brought it outside for our try, and I'll see it back to its shelf afterward.’ Farah can now see the marker from the path without having to look past his hand."
        "Tari placed the marker on the stand for the try."
        :after #("notice-mat")
        :reveal #(#(marker.id stand))
        :pattern "show the marker with ?thing")

      (Beat "sightline" "sightline" farah.id
        "You step back with Farah and look along the path. The green oval is easy to see on the stand, but the mat lies close beside it. Farah holds one hand where the card fell. ‘If Bun turns here again, I don't want this little stand in the way.’ Tari watches Bun rather than calling for another try."
        "The visitor and Farah found the stand too close to Bun's chosen place."
        :after #("set-marker")
        :pattern "view the path with ?thing")

      (Beat "offer" "offer" farah.id
        "Farah looks from the stand to the rail. ‘We could move Bun's mat onto the patch and leave the marker here. Or Tari could shift the marker to the rail, and the mat could stay.’ Tari nods. ‘Pick whichever you want to help with. Let's set it up before I call Bun again.’ Neither the mat nor the marker moves yet."
        "Farah offered two different ways to prepare for the next try."
        :after #("sightline")
        :pattern "weigh the spaces with ?thing")

      (Beat "choose-mat" "choose-mat" tari.id
        "‘Let's give the mat the patch,’ you say. Tari looks at the open space and smiles. ‘All right. I'll give Bun a moment to step off, then you can slide the cloth over.’ Farah keeps the card on the rail and the marker stays on the stand. Bun is still on the mat; choosing the plan has not moved either of them."
        "The visitor chose the patch for the mat, without moving it yet."
        :after #("offer") :group "space-choice"
        :pattern "choose the patch with ?thing")

      (Beat "mat-slide" "mat-slide" tari.id
        "Tari calls Bun softly to his side. Once Bun steps off, you slide the cloth onto the clear patch and spread its corners flat. The cloth makes a dry sound against the paving. Bun stays beside Tari for the moment, watching your hands. Farah checks that the green marker is still on its stand and leaves it there."
        "The visitor moved the mat to the patch; Bun stepped off."
        :after #("choose-mat")
        :reveal #(#(bun road.id) #(mat patch))
        :pattern "spread the mat with ?thing")

      (Beat "mat-return" "mat-return" tari.id
        "Tari waits rather than carrying Bun across. Bun goes to the mat on the patch and settles on the cloth again. ‘There you are,’ Tari says, pleased. Farah watches the little stand: this time there is clear paving between it and the mat. The card remains on the rail, where she can still see its blue face."
        "Bun went back onto the mat in its new place."
        :after #("mat-slide")
        :reveal #(#(bun mat))
        :pattern "watch bun return with ?thing")

      (Beat "mat-view" "mat-view" farah.id
        "Farah stands at the edge of the path and looks toward the marker. ‘I can see the green from here, and I can see Bun too,’ she says. Tari asks whether she wants the card back on the stand. ‘Not yet. I like having a clear view of the marker for this try.’ Neither of them touches the stand."
        "Farah checked the view with the mat on the patch."
        :after #("mat-return")
        :pattern "check the patch view with ?thing")

      (Beat "mat-finish" "mat-finish" tari.id
        "Tari takes a breath and leaves his hand at his side. ‘Next time I'll start from here, not right beside the mat.’ Bun stays on the cloth on the patch. Farah smiles at the open space by the stand. They are ready for another invitation, but Tari doesn't make it yet; he wants to give Bun a little more time."
        "The next try is prepared with Bun's mat on the patch."
        :after #("mat-view")
        :pattern "ready the patch try with ?thing")

      (Beat "choose-rail" "choose-rail" tari.id
        "‘Keep the mat there,’ you say. ‘Could you shift the marker to the rail?’ Tari looks across at Farah's card. ‘Yes, once there's room for it. I'll move the marker myself.’ Bun stays on the mat. The green oval remains on the stand for now, and the blue card still lies on the rail."
        "The visitor chose the rail for the marker, without moving it yet."
        :after #("offer") :group "space-choice"
        :pattern "choose the rail with ?thing")

      (Beat "card-shift" "card-shift" farah.id
        "Farah lifts the blue card from the rail and offers it to you. You set it on the stand beside the green marker, clear of the edge that the card slipped over. ‘Now Tari has the rail,’ she says. She taps the card once and leaves it flat. The marker itself is still on the stand."
        "The visitor moved the card from the rail to the stand."
        :after #("choose-rail")
        :reveal #(#(card stand))
        :pattern "clear the rail with ?thing")

      (Beat "rail-shift" "rail-shift" tari.id
        "Tari picks up the marker and carries it the short distance to the rail. He places it flat, green face up, then takes his hand away. The blue card stays on the stand; Bun stays on the mat beside it. ‘That's farther from Bun's place,’ he says. Farah moves back to see both the rail and the path."
        "Tari shifted the marker from the stand to the rail."
        :after #("card-shift")
        :reveal #(#(marker.id rail))
        :pattern "shift the marker with ?thing")

      (Beat "rail-view" "rail-view" farah.id
        "You stand beside Farah and look where she is looking. The green oval is visible on the rail, while the blue card is still on the stand. ‘I can tell them apart from here,’ she says. Bun stays on the mat. Tari tries holding out an empty hand without calling; Bun looks at him but doesn't leave the cloth."
        "Farah checked the view with the marker on the rail."
        :after #("rail-shift")
        :pattern "check the rail view with ?thing")

      (Beat "rail-finish" "rail-finish" tari.id
        "Tari lets his empty hand fall to his side. ‘Next time I'll call from the rail, not from the stand,’ he says. The marker rests on the rail, the card is on the stand, and Bun has the same mat in the same place. Farah gives Tari a quick nod. He waits before starting again, letting Bun look around."
        "The next try is prepared with the marker on the rail."
        :after #("rail-view")
        :pattern "ready the rail try with ?thing")

      (Beat "bun-talk" "bun-talk" tari.id
        "Tari watches Bun with a quick smile. ‘Bun is mine, but that doesn't mean I know which place Bun will pick every time.’ He points out the soft edge of the cloth and the open space around it. ‘I brought the mat along for a rest. I didn't think it would be more interesting than the thing in my hand.’"
        "Tari described the mat he brought for Bun."
        :pattern "ask ?thing about bun")

      (Beat "card-talk" "card-talk" farah.id
        "Farah turns the blue card a little so you can see its plain face. ‘It's only here to help me see where the stand is from the path,’ she says. ‘I don't want to mistake it for the green marker.’ She leaves the card where it is. The two colors are easy to tell apart in the soft light."
        "Farah explained why she brought the blue card."
        :after #("rescue-card")
        :pattern "ask ?thing about the blue card")

      (Beat "witness-talk" "witness-talk" farah.id
        "Farah points to the patch where the card fell. ‘Earlier, I saw Bun turn to the mat and the stand move. Then the card came down there. I didn't see Tari drop the marker.’ She brushes a little dust from her hand. ‘I was watching the card after that, so I can't tell you what Bun looked at next.’"
        "Farah described what she saw during the first try."
        :after #("first-try")
        :pattern "ask ?thing what she saw")

      (Beat "marker-talk" "marker-talk" tari.id
        "Tari traces an oval in the air without touching the marker. ‘The kiosk owns it. I'm allowed to shift it, and I can lend it if asked, but I haven't lent it today.’ He likes its smooth, round edge. ‘Farah can tell me where she needs it for this try; I'll see it back to the Change Slot shelf afterward.’"
        "Tari explained the owner of the marker and his part in shifting it."
        :after #("set-marker")
        :pattern "ask ?thing about the marker")

      (Beat "space-talk" "space-talk" farah.id
        "Farah puts a foot beside the edge of the paved patch. ‘There's enough room here to spread a little cloth. The rail is another place to set the marker, if we clear the card first.’ She steps back again. ‘I want a good view from the path, but I don't mind which place you choose to prepare.’"
        "Farah described the patch and rail as different spaces."
        :after #("sightline")
        :pattern "ask ?thing about the spaces")
    )
    :rooms [road.id]
    :cast {tari.id road.id farah.id road.id}
    :props {marker.id tari.id
            bun road.id
            mat road.id
            patch road.id
            stand road.id
            rail road.id
            card stand}
    :local {bun (Entity "feature" "Bun" #("bun")
                  "Tari's pet Bun has bright eyes and a quick way of turning.")
            mat (Entity "feature" "the cloth mat" #("mat" "cloth")
                  "A small cloth mat with soft edges.")
            patch (Entity "feature" "the paved patch" #("patch")
                    "A clear patch of paving beside the public path.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand with a flat top and a narrow edge.")
            rail (Entity "feature" "the low rail" #("rail")
                   "A low rail with a broad, flat top.")
            card (Entity "feature" "the blue card" #("card")
                   "A plain blue card, easy to tell from the green marker.")}
    :fixtures [marker.id bun mat patch stand rail card]
    :open-holders {mat "on" patch "on" stand "on" rail "on"}
    :aliases {tari.id #("tari")
              farah.id #("farah")
              marker.id #("marker" "green marker")}
    :answers {"where is the marker" marker-place
              "where is the card" card-place
              "where is the mat" mat-place
              "where is bun" bun-place
              "what happened on the first try" first-result
              "what is the next plan" next-plan
              "what did tari do with the marker" marker-plan}
    :village v))

(setv common
  #("invite bun to follow with tari"
    "rescue the card with farah"
    "study the mat with tari"
    "show the marker with tari"
    "view the path with farah"
    "weigh the spaces with farah"))

(setv walkthroughs
  {"mat-finish"
   (+ common #("choose the patch with tari"
               "spread the mat with tari"
               "watch bun return with tari"
               "check the patch view with farah"
               "ready the patch try with tari"))
   "rail-finish"
   (+ common #("choose the rail with tari"
               "clear the rail with farah"
               "shift the marker with tari"
               "check the rail view with farah"
               "ready the rail try with tari"))})

(setv optional-common
  #("ask tari about bun"
    "invite bun to follow with tari"
    "ask farah what she saw"
    "rescue the card with farah"
    "ask farah about the blue card"
    "study the mat with tari"
    "show the marker with tari"
    "ask tari about the marker"
    "view the path with farah"
    "ask farah about the spaces"
    "weigh the spaces with farah"))

(setv optional-walkthroughs
  {"mat-finish"
   (+ optional-common #("choose the patch with tari"
                        "spread the mat with tari"
                        "watch bun return with tari"
                        "check the patch view with farah"
                        "ready the patch try with tari"))
   "rail-finish"
   (+ optional-common #("choose the rail with tari"
                        "clear the rail with farah"
                        "shift the marker with tari"
                        "check the rail view with farah"
                        "ready the rail try with tari"))})

"Two Sighting Moments at the Desk"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) desk (v.fact "kingfisher-bird-hide-sighting-desk") hide (v.one desk.id "building") road (v.one hide.id "street") salma (v.one hide.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") marker (v.fact "kingfisher-bird-hide-sighting-desk-location-marker") first "desk-first-sighting" second "desk-second-sighting" left "desk-first-view" right "desk-second-view" unseen "desk-not-visible" bird "desk-bird-shape" rack "desk-observation-rack" card1 "desk-first-card" card2 "desk-second-card" combined "desk-combined-card" note "desk-sighting-note" copy "salma-two-bars-record")
(assert (= "public" (get desk.fields "access")))
(assert (= "public" (get hide.fields "access")))
(assert (hide.allowed? "manage" salma.id))
(assert (marker.allowed? "shift" salma.id))
(assert (= desk.id (get (v.initial-placement marker.id) 0)))
(assert (in fia.id (salma.targets "child")))
(assert (in rami.id (salma.targets "child")))
(defn observation-answer [w] (cond (in "see-second" w.story) "Salma and Fia saw one dark bird with two white bars on its side at each of two separate moments. They could not follow it between views or establish whether it was one bird or two." (in "see-first" w.story) "Salma and Fia saw one dark bird with two white bars on its side at the first moment. The later view has not happened yet." True "The group has not yet recorded either sighting."))
(defn result-answer [w] (cond (in "place-two" w.story) "Two separate sighting cards are on the desk rack, one for each moment; neither claims an individual count." (in "place-one" w.story) "One combined card on the desk rack describes the two moments and leaves the individual count unknown." True "The group has not finished a desk record."))
(defn identity-answer [w] "Matching visible marks alone do not prove the same individual or a species. The hidden interval was not observed.")
(setv story-type (connected-story "Two Sighting Moments at the Desk" road.id
 "At the public Kingfisher Bird Hide, Salma and Fia see a dark bird with two white bars on its side, then later see that appearance again. The view is blocked between the moments. Rami wants to record what was actually seen at the Sighting Desk, without claiming that the two appearances were the same bird or two different birds."
 "Watch both moments, compare the observations, and choose an honest desk record."
 {"finish-two" #("finish-two" "Two separate cards record the two moments without an individual count.") "finish-one" #("finish-one" "One combined card records the two moments and leaves identity open.")}
 #((Beat "ask-salma" "ask-salma" salma.id
  "Salma welcomes the visitor to the public bird hide. ‘Fia and I are watching a gap where a bird sometimes appears,’ she says. ‘We can use the Sighting Desk afterward. Please distinguish what we can see from what happens while the view is blocked.’ She keeps the hide's location marker at the desk."
  "Salma offered a watch followed by a careful desk record." :pattern "ask ?thing about the sighting")
 (Beat "ask-fia" "ask-fia" fia.id
  "Fia says the group will look for visible details like colour and marks, not decide a species from a glimpse. ‘If it disappears and another shape appears, I can't know where it went while hidden,’ she says. She is willing to describe each moment independently before the group puts together anything."
  "Fia will report visible details separately and leave the hidden interval open." :pattern "ask ?thing about watching" :after #("ask-salma"))
 (Beat "ask-rami" "ask-rami" rami.id
  "Rami wants a record that a later reader can understand. He offers two separate small cards or one larger card. Either can state two observations without claiming a count of individual birds. He will wait until Salma and Fia have actually watched before he writes."
  "Rami offered two possible record forms without deciding what was seen." :pattern "ask ?thing about the record" :after #("ask-fia"))
 (Beat "visit-desk" "visit-desk" salma.id
  "Salma leads the visitor and children inside the public hide to the Sighting Desk. A clear view place faces a gap; a second marked place represents a later position across that gap, and a separate hidden place represents the interval outside the view. Rami sets out two small cards and a larger card on a rack. The hide's desk marker stays at the desk."
  "Salma prepared the public desk, view places, and blank record cards." :pattern "visit the sighting desk with ?thing" :after #("ask-rami") :reveal #(#(salma.id desk.id) #(fia.id desk.id) #(rami.id desk.id) #(left desk.id) #(right desk.id) #(unseen desk.id) #(bird unseen) #(rack desk.id) #(card1 rack) #(card2 rack) #(combined rack) #(note desk.id) #(marker.id desk.id)))
 (Beat "check-view" "check-view" fia.id
  "Fia points to the part of the gap visible from the desk and to the marked later view. The space between is hidden by reeds. Salma says neither watcher can follow a bird through that hidden part from this position. Rami leaves the blank cards in place until the observations occur."
  "Fia identified the visible positions and the hidden interval." :pattern "check the view places with ?thing" :after #("visit-desk"))
 (Beat "show-first" "show-first" salma.id
  "A dark bird comes into the first visible place. Salma asks everyone to look before it leaves the gap. The bird shape is visible at this first place now."
  "A bird shape came into view at the first visible place." :pattern "notice the first bird with ?thing" :after #("check-view") :reveal #(#(bird left)))
 (Beat "see-first" "see-first" salma.id
  "The dark bird is in the first visible place. Salma and Fia each see two white bars on its side before it goes out of view. Fia says she saw one bird at this moment; she does not name a species. The separate view marker moves to the hidden place when the bird disappears."
  "Salma and Fia saw a dark bird with two white bars on its side at the first moment." :pattern "watch the first sighting with ?thing" :after #("show-first") :reveal #(#(bird unseen)))
 (Beat "record-first" "record-first" rami.id
  "Rami writes on the first small card: ‘First moment: one dark bird, two white bars on its side.’ Salma and Fia check the words against what they just saw. The card does not say where the bird went after it went out of view, and the second card remains blank."
  "Rami recorded the first observed appearance on its own card." :pattern "write the first sighting with ?thing" :after #("see-first"))
 (Beat "show-second" "show-second" fia.id
  "Later a dark bird comes into the second visible place. Fia asks the others to look before it leaves the gap. This is the second visible moment, after the hidden interval."
  "A bird shape came into view at the second visible place." :pattern "notice the second bird with ?thing" :after #("record-first") :reveal #(#(bird right)))
 (Beat "see-second" "see-second" fia.id
  "The dark bird is at the second marked view place, again showing two white bars on its side. Fia and Salma see one bird at this moment too, then it disappears from view. They did not see the hidden interval and cannot tell from matching marks alone whether this was the earlier individual."
  "Fia and Salma saw the same visible features at a second moment." :pattern "watch the second sighting with ?thing" :after #("show-second") :reveal #(#(bird unseen)))
 (Beat "record-second" "record-second" rami.id
  "Rami writes on the second small card: ‘Second moment: one dark bird, two white bars on its side.’ Fia checks that it is a separate observation. Salma adds that one bird seen twice and two similar birds are both possible; the cards do not settle the number of individuals."
  "Rami recorded the second observed appearance separately." :pattern "write the second sighting with ?thing" :after #("see-second"))
 (Beat "compare" "compare" fia.id
  "Fia places the two cards side by side. Both describe a dark bird with two white bars on its side, once at each moment. The matching marks are useful observations, but nobody watched the hidden interval. Salma agrees they cannot honestly write ‘one bird twice’ or ‘two birds’ as a known count."
  "Fia compared both accounts while leaving individual identity unknown." :pattern "compare the sighting cards with ?thing" :after #("record-second"))
 (Beat "choose-two" "choose-two" rami.id
  "Rami chooses to leave the two observations on separate small cards. Salma agrees to add a shared note that the individual count is unknown. The large combined card remains blank and aside. Fia checks that each small card names its own moment rather than pretending the two views were continuous."
  "Rami chose two separate cards and an unknown individual count." :pattern "choose separate sighting cards with ?thing" :after #("compare") :group "choice")
 (Beat "place-two" "place-two" salma.id
  "Salma places the two small cards side by side on the public desk rack. Rami writes on the separate note: ‘Two sighting moments; one or two individuals unknown.’ The large card remains blank at the side. Fia reads both small cards and confirms their visible features."
  "Salma placed two sighting cards with an uncertainty note." :pattern "place the separate cards with ?thing" :after #("choose-two") :reveal #(#(card1 rack) #(card2 rack) #(combined desk.id)))
 (Beat "finish-two" "finish-two" rami.id
  "Rami leaves the two cards on the rack and the larger blank card aside. The note says that the number of individuals is unknown. Salma keeps the hide's marker at the Sighting Desk. A later reader can see the two moments without being told a hidden journey happened."
  "The desk displays two separate limited sighting records." :pattern "finish the separate record with ?thing" :after #("place-two") :group "ending")
 (Beat "choose-one" "choose-one" rami.id
  "Rami chooses to put both observations on the larger card. Salma agrees provided it says there were two moments and leaves the individual count unknown. The two working cards can go aside after their words are copied; Fia will check the combined words before it is displayed."
  "Rami chose one combined card with the individual count left open." :pattern "choose the combined sighting card with ?thing" :after #("compare") :group "choice")
 (Beat "place-one" "place-one" salma.id
  "Rami copies both moments and the two white side bars onto the larger card and writes ‘one or two individuals unknown’. Fia compares it against both working cards. Salma puts the combined card on the public rack and places the two working cards aside. No species or hidden route is invented."
  "Salma placed one combined sighting card after Fia checked both moments." :pattern "place the combined card with ?thing" :after #("choose-one") :reveal #(#(combined rack) #(card1 desk.id) #(card2 desk.id)))
 (Beat "finish-one" "finish-one" rami.id
  "Rami leaves the combined card on the rack and the two working cards aside. The card says there were two sighting moments, with individual identity unknown. Salma keeps the hide's marker at the Sighting Desk. A later reader can distinguish the visible marks from the missing interval."
  "The desk displays one combined record with identity left open." :pattern "finish the combined record with ?thing" :after #("place-one") :group "ending")
 (Beat "give-copy" "give-copy" salma.id
  "Salma makes a separate small copy of the two checked observations and signs it. It says one dark bird with two white bars on its side was seen at each of two moments, with the individual count and species unknown. She gives the copy to the visitor to keep. ‘If you show it somewhere on Leat Road, please keep that uncertainty with the marks,’ she says. The original working cards stay at the desk."
  "Salma signed and gave a separate copy of the two limited observations." :pattern "ask ?thing for the sighting copy" :after #("compare") :reveal #(#(copy "pack")))
 (Beat "ask-marker" "ask-marker" salma.id
  "Salma points to the hide's Sighting Desk marker. It identifies the public place and belongs to the hide. She may shift it as steward but the observation needs no movement of it. Rami's cards and the visitor's possible copy are separate pieces."
  "Salma left the hide marker at the desk." :pattern "ask ?thing about the marker" :after #("visit-desk"))
 (Beat "ask-gap" "ask-gap" fia.id
  "Fia points to the reeds that hide the interval between the two marked views. A bird might pass through the hidden space, but she cannot see that happen from the desk. The group should not draw an unseen route merely because the visible marks match."
  "Fia distinguished a possible hidden path from an observed path." :pattern "ask ?thing about the hidden interval" :after #("check-view"))
 (Beat "ask-first" "ask-first" salma.id
  "Salma says the first view showed a dark bird with two white bars on its side. It went out of sight before they could follow it farther. That first sighting is useful on its own; it does not predict whether there will be a second view."
  "Salma limited the first sighting to its visible marks." :pattern "ask ?thing about the first view" :after #("see-first"))
 (Beat "ask-species" "ask-species" fia.id
  "Fia says two white bars on its side are a detail she could see, not enough here to name a species. She would rather write the visible marks and leave the name open than put an unsupported name on the card. Salma agrees."
  "Fia declined to infer a species from the observed marks alone." :pattern "ask ?thing about the name" :after #("see-second"))
 (Beat "ask-count" "ask-count" rami.id
  "Rami says one appearance at each of two moments is not a count of two different birds. Nor is it proof that one bird came into view twice. He can record the two moments with care while leaving the count of individuals open."
  "Rami distinguished observation count from individual count." :pattern "ask ?thing about the count" :after #("compare")))
 :rooms [road.id hide.id desk.id] :cast {salma.id road.id fia.id road.id rami.id road.id}
 :props {marker.id None left None right None unseen None bird None rack None card1 None card2 None combined None note None copy None}
 :local {left (Entity "feature" "the first visible place" #("first place") "A marked place in the first view.") right (Entity "feature" "the second visible place" #("second place") "A marked place in the later view.") unseen (Entity "feature" "the hidden interval" #("hidden interval") "The part not visible from the desk.") bird (Entity "feature" "the sighting view marker" #("bird shape" "view marker") "A marker for the current view, not proof that two views show the same bird.") rack (Entity "feature" "the public record rack" #("record rack" "rack") "A rack for the chosen sighting record.") card1 (Entity "feature" "the first sighting card" #("first card") "A small card for the first sighting moment.") card2 (Entity "feature" "the second sighting card" #("second card") "A small card for the second sighting moment.") combined (Entity "feature" "the combined sighting card" #("combined card") "A larger card for both moments if chosen.") note (Entity "feature" "Rami's sighting note" #("note") "A note for the number of moments and the limit on individual identity.") copy (Entity "item" "Salma's signed sighting copy" #("sighting copy" "signed sighting") "Salma's signed copy records one dark bird with two white bars on its side at each of two moments; individual count and species remain unknown.")}
 :fixtures [marker.id left right unseen bird rack card1 card2 combined note] :open-holders {left "on" right "on" rack "on"} :aliases {salma.id #("salma") fia.id #("fia") rami.id #("rami")}
 :answers {"what did they see" observation-answer "what record is on the rack" result-answer "were they the same bird" identity-answer} :village v))
(defclass DeskSightings [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "record-second") (not (in "see-second" self.story))) "First watch the second visible moment with Fia before writing it.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-first") (in "see-second" self.story)) (.play-beat (super) (beat._replace :reply "Salma says the first view showed a dark bird with two white bars on its side. The later view showed the same visible marks, but neither watcher saw the hidden interval." :reason "Salma distinguished the first view from the completed second sighting."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item rack) (cond (in "place-two" self.story) "The public rack holds the two separate cards for the two moments."
                           (in "place-one" self.story) "The public rack holds the one combined card for the two moments."
                           True "The rack holds the working cards while the record is prepared.")
        (= item card1) (if (in "record-first" self.story) "The first card says one dark bird showed two white bars on its side at the first moment." "The first sighting card is blank.")
        (= item card2) (if (in "record-second" self.story) "The second card says one dark bird showed two white bars on its side at the second moment." "The second sighting card is blank.")
        (= item combined) (if (in "place-one" self.story) "The combined card records two moments of a dark bird with two white bars on its side; the individual count is unknown." "The larger combined card is blank.")
        (= item note) (if (in "place-two" self.story) "Rami's note says two moments were seen; whether there were one or two individual birds is unknown." "Rami's note is ready to record the limit on identity.")
        True (.description (super) item))))
(setv story-type DeskSightings entry-room road.id anchor-facts #("kingfisher-bird-hide-sighting-desk" "kingfisher-bird-hide-sighting-desk-location-marker" "kingfisher-bird-hide" "leat-road" "salma-saab" "fia-saab" "rami-saab")
 walkthroughs {"finish-two" #("ask salma about the sighting" "ask fia about watching" "ask rami about the record" "visit the sighting desk with salma" "go to kingfisher bird hide" "go to sighting desk" "check the view places with fia" "notice the first bird with salma" "watch the first sighting with salma" "write the first sighting with rami" "notice the second bird with fia" "watch the second sighting with fia" "write the second sighting with rami" "compare the sighting cards with fia" "choose separate sighting cards with rami" "place the separate cards with salma" "finish the separate record with rami")
 "finish-one" #("ask salma about the sighting" "ask fia about watching" "ask rami about the record" "visit the sighting desk with salma" "go to kingfisher bird hide" "go to sighting desk" "check the view places with fia" "notice the first bird with salma" "watch the first sighting with salma" "write the first sighting with rami" "notice the second bird with fia" "watch the second sighting with fia" "write the second sighting with rami" "compare the sighting cards with fia" "choose the combined sighting card with rami" "place the combined card with salma" "finish the combined record with rami")})
(setv optional-walkthroughs {"finish-two" #("ask salma about the sighting" "ask fia about watching" "ask rami about the record" "visit the sighting desk with salma" "go to kingfisher bird hide" "go to sighting desk" "ask salma about the marker" "check the view places with fia" "ask fia about the hidden interval" "notice the first bird with salma" "watch the first sighting with salma" "ask salma about the first view" "write the first sighting with rami" "notice the second bird with fia" "watch the second sighting with fia" "ask fia about the name" "write the second sighting with rami" "compare the sighting cards with fia" "ask rami about the count" "ask salma for the sighting copy" "choose separate sighting cards with rami" "place the separate cards with salma" "finish the separate record with rami")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

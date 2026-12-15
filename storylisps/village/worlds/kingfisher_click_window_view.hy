"A Clear View for Click"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) click (v.fact "kingfisher-click") zora (v.one click.id "owner") home (v.one click.id "home") road (v.one home.id "street") eli (v.fact "eli-fay") scoop (v.fact "kingfisher-click-seed-scoop") cage "click-view-home" perch "click-view-perch" mirror "click-view-mirror" facing "click-view-facing" turned "click-view-turned" screen "click-view-screen" viewcard "click-view-card" viewpoint "click-view-position" between "click-view-between" aside "click-view-aside" note "click-view-note")
(assert (= "finch" (get click.fields "species")))
(assert (= zora.id (scoop.one "owner")))
(assert (= click.id (scoop.one "used-with")))
(assert (= home.id (get (v.initial-placement scoop.id) 0)))
(assert (scoop.allowed? "shift" zora.id))
(assert (= zora.id (eli.one "parent")))
(defn view-answer [w] (cond (in "set-screen" w.story) "The paper screen stands between the mirror and Click's home; the mirror still faces the home." (in "turn-mirror" w.story) "The mirror faces the wall and the screen is aside; the glass face no longer faces Click's home." (in "remove-screen" w.story) "The screen is aside and the facing mirror is visible from the checked position again." (in "test-screen" w.story) "The paper screen blocks the view of the mirror from the checked card position during the test; it has not yet been chosen as the final setup." (in "place-screen" w.story) "The screen is between the objects; the changed view has not yet been checked from the card position." (in "test-view" w.story) "The mirror was visible from the checked perch-height position outside Click's closed home." True "The group has not yet checked the view from Click's place."))
(defn bird-answer [w] (if (in "prepare" w.story) "Click remains in the closed home on the perch. Zora handles the home and the seed scoop; no feeding happens during this view check." "Click is at the family home; the group has not yet checked the perch."))
(defn scope-answer [w] "The test shows what the group could see from the checked position. It does not prove what Click thinks or predict the bird's later actions.")
(setv story-type (connected-story "A Clear View for Click" road.id
 "At her family home on Dock End, Zora has noticed a small mirror facing the closed home of Click, her finch. Eli wonders what Click can see from one perch. Zora can invite the visitor in for a supervised view check. After testing a movable screen, they can leave the screen between the mirror and Click or turn the mirror toward the wall."
 "Check the view without opening Click's home, then choose and inspect the final setup."
 {"finish-screen" #("finish-screen" "A screen stays between the mirror and Click's closed home.") "finish-turn" #("finish-turn" "The mirror faces the wall and the screen is set aside.")}
 #((Beat "ask-zora" "ask-zora" zora.id
  "Zora meets the visitor on public Dock End. ‘Click is my finch and lives in our family home,’ she says. ‘The bird's home stays closed while we look at a nearby mirror. I can invite you inside for this one supervised visit. Eli and I will handle our things; nobody needs to touch Click or use the seed scoop.’"
  "Zora offered one supervised view check with Click's home closed." :pattern "ask ?thing about click")
 (Beat "ask-eli" "ask-eli" eli.id
  "Eli says a small mirror faces Click's closed home. ‘I want to know if we can see the mirror from the perch place,’ Eli says. ‘That won't tell us what Click thinks about it.’ Eli has a separate paper screen that can stand between the mirror and the home without touching either one."
  "Eli offered a separate screen and distinguished view from thought." :pattern "ask ?thing about the mirror" :after #("ask-zora"))
 (Beat "invite" "invite" zora.id
  "Zora invites the visitor and Eli inside for one supervised check. Click stays in the closed home; Zora will move the mirror or screen herself. The seed scoop belongs to her and remains at its shelf. Once this visit has ended, the family home is not open for another entry on the same invitation."
  "Zora invited the visitor for one supervised view check." :pattern "ask ?thing to invite us inside" :after #("ask-eli") :reveal #(#(zora.id home.id) #(eli.id home.id)))
 (Beat "prepare" "prepare" zora.id
  "Inside, Zora points to Click on its perch in the closed home. A separate mirror faces the home from a nearby place; Eli's folded screen rests aside. Zora puts a small note on the table for what the group observes. The visitor watches from beside her, and the seed scoop remains at home on its shelf."
  "Zora showed the closed home, facing mirror, and separate screen." :pattern "prepare the view check with ?thing" :after #("invite") :reveal #(#(cage home.id) #(perch cage) #(click.id perch) #(facing home.id) #(turned home.id) #(mirror facing) #(between home.id) #(aside home.id) #(screen aside) #(viewcard home.id) #(viewpoint home.id) #(note home.id) #(scoop.id home.id)))
 (Beat "check-home" "check-home" eli.id
  "Eli checks that the small bird home is closed and points to Click on the perch. The family can look through its clear side without opening the door or putting a hand inside. Zora says the view check is about a specific position, not a guess about the bird's feelings."
  "Eli checked Click's closed home and perch." :pattern "check clicks home with ?thing" :after #("prepare"))
 (Beat "test-view" "test-view" zora.id
  "Zora holds a small separate viewing card just outside the clear side at the height of Click's perch. From that checked position she can see the mirror facing the home. Click stays on the perch. Eli records that the mirror is visible from the card position, rather than saying the group knows what Click understands."
  "Zora saw the facing mirror from the checked perch-height position." :pattern "check the perch view with ?thing" :after #("check-home") :reveal #(#(viewcard viewpoint)))
 (Beat "place-screen" "place-screen" zora.id
  "Zora moves Eli's separate paper screen from the side place to the marked place between the mirror and Click's home. It touches neither the mirror nor the bird home and leaves the home uncovered. The mirror itself still faces the home. Eli can now ask to check the same viewing-card position again."
  "Zora placed the separate screen between the mirror and the closed home." :pattern "place the screen with ?thing" :after #("test-view") :reveal #(#(screen between)))
 (Beat "test-screen" "test-screen" eli.id
  "Eli looks from the same perch-height card position. The paper screen now blocks the view of the mirror from that position. Click stays on the perch, and the screen does not cover the bird home. Zora says they have checked a line of sight, not measured the bird's feelings."
  "The screen blocked the mirror from the same checked position." :pattern "check the screened view with ?thing" :after #("place-screen"))
 (Beat "remove-screen" "remove-screen" zora.id
  "Zora returns the screen to its side place. Eli confirms the facing mirror is visible again from the viewing-card position. The family has completed the reversible screen test, but has not chosen the final arrangement. Click remains in the closed home."
  "Zora returned the screen aside after the reversible check." :pattern "return the screen aside with ?thing" :after #("test-screen") :reveal #(#(screen aside)))
 (Beat "compare" "compare" eli.id
  "Eli compares two ways to change the checked view. Zora can put the tested screen between mirror and home, leaving the mirror facing forward, or turn the mirror to face the wall and leave the screen aside. Both leave Click's home closed and uncovered. Eli asks Zora to decide because the family owns the setup."
  "Eli compared a separate screen with turning the mirror." :pattern "compare the view plans with ?thing" :after #("remove-screen"))
 (Beat "choose-screen" "choose-screen" zora.id
  "Zora chooses the tested screen. She says she will put it at the marked between place, leaving the mirror in its facing position. Eli agrees to check the same view again after the move. The screen is still aside until Zora actually moves it."
  "Zora chose the screen arrangement." :pattern "choose the screen with ?thing" :after #("compare") :group "choice")
 (Beat "set-screen" "set-screen" zora.id
  "Zora moves the screen to the marked place between mirror and bird home. The mirror stays facing the home, but Eli cannot see it from the checked perch-height position. Click remains on the perch in the closed, uncovered home. Zora writes the observed arrangement on the note."
  "Zora placed the screen between the facing mirror and Click's home." :pattern "set the screen between with ?thing" :after #("choose-screen") :reveal #(#(screen between)))
 (Beat "finish-screen" "finish-screen" eli.id
  "Eli checks the screen still stands between the mirror and the closed bird home. The mirror remains facing forward, and the note says the checked view is blocked by the separate screen. Click remains on the perch. The family does not claim to know the bird's thoughts or predict what it will do next."
  "The separate screen remains between Click's home and the facing mirror." :pattern "finish the screen view with ?thing" :after #("set-screen") :group "ending")
 (Beat "choose-turn" "choose-turn" zora.id
  "Zora chooses to turn the mirror toward the wall and leave the paper screen aside. Eli agrees to check the same view after the move. The mirror is still facing the home until Zora actually turns it; the closed bird home does not need to be moved."
  "Zora chose to turn the mirror toward the wall." :pattern "choose the turned mirror with ?thing" :after #("compare") :group "choice")
 (Beat "turn-mirror" "turn-mirror" zora.id
  "Zora turns the mirror so its glass face points to the wall. The paper screen remains aside. Eli checks from the same perch-height position and sees the back of the mirror rather than its glass face. Click remains on the perch in the closed home. Zora records the actual arrangement on the note."
  "Zora turned the mirror to the wall while leaving the screen aside." :pattern "turn the mirror to the wall with ?thing" :after #("choose-turn") :reveal #(#(mirror turned)))
 (Beat "finish-turn" "finish-turn" eli.id
  "Eli checks that the mirror still faces the wall and the paper screen remains aside. The note says the checked position sees the back of the mirror. Click remains on the perch in the closed home. The family does not claim to know the bird's thoughts or predict what it will do next."
  "The mirror remains turned to the wall and the screen remains aside." :pattern "finish the turned view with ?thing" :after #("turn-mirror") :group "ending")
 (Beat "ask-scoop" "ask-scoop" zora.id
  "Zora says Click's seed scoop belongs to her and is kept at the family home. She handles it for Click's care; the visitor has not been offered it. This is a view check, so she does not feed the bird or move the scoop. The closed home remains undisturbed."
  "Zora kept Click's scoop at home and did not feed the bird." :pattern "ask ?thing about the scoop" :after #("prepare"))
 (Beat "ask-card" "ask-card" eli.id
  "Eli explains that the separate viewing card marks one height just outside the clear side of Click's home. It helps the group repeat the same line of sight. It is not Click's eye and cannot tell the family what the bird thinks. They keep the home closed during both checks."
  "Eli limited the view check to the repeated card position." :pattern "ask ?thing about the viewing card" :after #("test-view"))
 (Beat "ask-screen" "ask-screen" zora.id
  "Zora points to the separate screen. It stands between the two objects rather than covering Click's home. She will keep room around the closed home and can move the screen back without touching the bird. The screen changes the checked view only while it is in that position."
  "Zora explained the separate screen and the open space around the home." :pattern "ask ?thing about the screen" :after #("place-screen"))
 (Beat "ask-repeat" "ask-repeat" eli.id
  "Eli says they checked the screen from the same position used for the first view. The first view included the mirror; the second was blocked. Returning the screen aside will let them see the earlier arrangement again before choosing what to leave."
  "Eli compared the two views from one checked position." :pattern "ask ?thing about the two views" :after #("test-screen"))
 (Beat "ask-note" "ask-note" zora.id
  "Zora says the note will record the arrangement actually chosen: either a screen between the facing mirror and the home, or the mirror turned with the screen aside. It should not claim that Click chose the arrangement or that a later change has happened."
  "Zora will record the actual chosen arrangement without guessing Click's thoughts." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [road.id home.id] :cast {zora.id road.id eli.id road.id click.id home.id}
 :props {scoop.id home.id cage None perch None mirror None facing None turned None screen None viewcard None viewpoint None between None aside None note None}
 :local {cage (Entity "feature" "Click's closed home" #("bird home" "cage") "Click's closed home with a clear side.") perch (Entity "feature" "Click's perch" #("perch") "A perch inside Click's closed home.") mirror (Entity "feature" "the small mirror" #("mirror") "A separate small mirror near Click's home.") facing (Entity "feature" "the mirror facing place" #("facing place") "The place with the glass side toward Click's home.") turned (Entity "feature" "the mirror turned place" #("turned place") "The place with the glass side toward the wall.") screen (Entity "feature" "Eli's paper screen" #("screen") "A separate screen that can stand between the mirror and bird home.") viewcard (Entity "feature" "the separate viewing card" #("viewing card") "A card used to repeat the checked viewing position.") viewpoint (Entity "feature" "the perch-height viewing position" #("viewing position") "The same position used in both view checks.") between (Entity "feature" "the between place" #("between place") "The position between mirror and bird home.") aside (Entity "feature" "the side place" #("side place") "The position where the paper screen is aside.") note (Entity "feature" "Zora's view note" #("note") "A note for the observed view and chosen arrangement.")}
 :fixtures [scoop.id cage perch mirror facing turned screen viewcard viewpoint between aside note] :open-holders {cage "in" perch "on" facing "on" turned "on" viewpoint "on" between "on" aside "on"} :aliases {zora.id #("zora") eli.id #("eli") click.id #("click")}
 :answers {"what is the mirror view" view-answer "where is click" bird-answer "what does the view test prove" scope-answer} :village v))
(defclass ClickView [story-type]
 (defn before-travel [self room]
  (when (= room home.id)
   (when (not (in "invite" self.story)) (raise (RuleError "Zora must invite you for the supervised check first.")))
   (when (in home.id self.visited) (raise (RuleError "That supervised visit has ended; the family home is closed to this visitor."))))
  (.before-travel (super) room))
 (defn beat-blocker [self beat]
  (or (when (and (= beat.id "test-screen") (not (in "place-screen" self.story))) "First place the screen between the mirror and the closed home with Zora.")
      (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-repeat") (in "remove-screen" self.story)) (.play-beat (super) (beat._replace :reply "Eli says the two checks used the same position. The screen blocked the mirror, and after it was returned aside the facing mirror was visible again." :reason "Eli described both completed checks and the screen return."))
        (and (= beat.id "ask-screen") (= (.get self.positions screen) aside)) (.play-beat (super) (beat._replace :reply "Zora says the screen was tested between the mirror and the home, but it is now at the side place. Check the current position before describing the view." :reason "Zora distinguished the earlier screen test from the current side place."))
        (and (= beat.id "ask-note") (in "set-screen" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the note now records the screen between the facing mirror and Click's closed home." :reason "Zora described the completed screen note."))
        (and (= beat.id "ask-note") (in "turn-mirror" self.story)) (.play-beat (super) (beat._replace :reply "Zora says the note now records the mirror turned to the wall and the screen aside." :reason "Zora described the completed mirror note."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item between) (if (= (.get self.positions screen) between) "The between place holds Eli's screen, between the mirror and Click's closed home." "The between place is empty.")
        (= item turned) (if (= (.get self.positions mirror) turned) "The turned place holds the mirror with its glass face toward the wall." "The turned place is empty.")
        (= item aside) (if (= (.get self.positions screen) aside) "The side place holds Eli's paper screen." "The side place is empty.")
        (= item screen) (if (= (.get self.positions screen) between) "Eli's screen stands between the mirror and Click's closed home." "Eli's screen is at the side place, away from the view.")
        (= item mirror) (if (= (.get self.positions mirror) turned) "The mirror faces the wall; its back is toward Click's home." "The mirror faces Click's closed home.")
        (= item note) (cond (in "set-screen" self.story) "Zora's note says the separate screen blocks the checked view of the facing mirror." (in "turn-mirror" self.story) "Zora's note says the mirror faces the wall and the screen is aside." True "Zora's note is ready for the checked arrangement.")
        True (.description (super) item))))
(setv story-type ClickView entry-room road.id anchor-facts #("kingfisher-click" "kingfisher-click-seed-scoop" "kingfisher-27-dock-end" "dock-end" "zora-fay" "eli-fay")
 walkthroughs {"finish-screen" #("ask zora about click" "ask eli about the mirror" "ask zora to invite us inside" "go to 27 dock end" "prepare the view check with zora" "check clicks home with eli" "check the perch view with zora" "place the screen with zora" "check the screened view with eli" "return the screen aside with zora" "compare the view plans with eli" "choose the screen with zora" "set the screen between with zora" "finish the screen view with eli")
 "finish-turn" #("ask zora about click" "ask eli about the mirror" "ask zora to invite us inside" "go to 27 dock end" "prepare the view check with zora" "check clicks home with eli" "check the perch view with zora" "place the screen with zora" "check the screened view with eli" "return the screen aside with zora" "compare the view plans with eli" "choose the turned mirror with zora" "turn the mirror to the wall with zora" "finish the turned view with eli")})
(setv optional-walkthroughs {"finish-screen" #("ask zora about click" "ask eli about the mirror" "ask zora to invite us inside" "go to 27 dock end" "prepare the view check with zora" "ask zora about the scoop" "check clicks home with eli" "check the perch view with zora" "ask eli about the viewing card" "place the screen with zora" "ask zora about the screen" "check the screened view with eli" "ask eli about the two views" "return the screen aside with zora" "compare the view plans with eli" "ask zora about the note" "choose the screen with zora" "set the screen between with zora" "finish the screen view with eli")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

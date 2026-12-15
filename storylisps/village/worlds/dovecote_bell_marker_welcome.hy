"The Marker Before the Welcome"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) marker (v.fact "dove-parish-hall-bell-rope-location-marker") bell (v.one marker.id "kept-at") hall (v.one marker.id "owner") road (v.one hall.id "street") nell (v.fact "nell-reed") jo (v.fact "jo-reed") em (v.fact "em-daw") screen "bell-welcome-screen" first "bell-welcome-first" side "bell-welcome-side" rest "bell-welcome-rest" listener "bell-welcome-listener" note "bell-welcome-card")
(assert (= "public" (get hall.fields "access"))) (assert (= "public" (get bell.fields "access"))) (assert (= hall.id (bell.one "building"))) (assert (hall.allowed? "manage" nell.id)) (assert (marker.allowed? "shift" nell.id)) (assert (not (marker.allowed? "take" jo.id)))
(defn view-answer [w] (cond (in "recheck" w.story) "Jo checked the first place after the screen moved and can see the marker from there." (in "shift-screen" w.story) "The screen is at rest; Jo has not yet checked the view again from the first place." (in "test-side" w.story) "Jo checked the side place and can see the marker from there; the screen blocks the first place." (in "look-first" w.story) "The screen blocks the marker from the first place; Jo has not checked the side place." True "Jo has not checked either view."))
(defn marker-answer [w] "The hall location marker remains on its high keeper shelf at the Bell Rope. Nell has not lent or moved it.")
(defn note-answer [w] (cond (in "speak-first" w.story) "The practice card says FIRST PLACE; SCREEN AT REST." (in "speak-side" w.story) "The practice card says SIDE PLACE; SCREEN IN PLACE." (in "enter" w.story) "The practice card is blank." True "The practice card has not been set out."))
(setv base (connected-story "The Marker Before the Welcome" road.id
 "Jo wants to use the hall's blue location marker as a landmark before turning toward Em for a welcome. A screen blocks one view. Nell can move the screen, or Jo can start at a different place, while the marker stays on its keeper shelf."
 "Check both views and make an actual welcome with the marker left where it belongs."
 {"finish-first" #("finish-first" "Jo welcomes Em from the first place with the screen moved aside.") "finish-side" #("finish-side" "Jo welcomes Em from the side place with the screen left in place.")}
 #(
 (Beat "ask-nell" "ask-nell" nell.id
  "Nell manages the public hall. The blue wooden location marker belongs to the hall and stays on its high keeper shelf at the Bell Rope. “Please leave the marker and the rope where they are,” she says. Jo wants to use the marker as a landmark during a short welcome, without ringing the bell or borrowing the marker."
  "Nell manages the public hall." :pattern "ask ?thing about the bell place")
 (Beat "ask-jo" "ask-jo" jo.id
  "Jo is going to welcome Em to the hall in a little practice performance. Jo wants to face the blue marker before speaking, then turn toward the person listening. A tall screen is standing between one practice place and the shelf. Jo asks whether there is a place to stand where the marker can be seen before the words begin."
  "Jo is going to welcome Em to the hall in a little practice performance." :pattern "ask ?thing about the welcome" :after #("ask-nell"))
 (Beat "ask-em" "ask-em" em.id
  "Em says the words should be spoken toward the listener, not toward the shelf. She offers to watch the practice from a separate listening place and tell Jo whether the turn is clear. She can wait while Jo checks the landmark first. Nell says neither a location marker nor the bell is a signal to begin speaking."
  "Em says the words should be spoken toward the listener, not toward the shelf." :pattern "ask ?thing about listening" :after #("ask-jo"))
 (Beat "enter" "enter" nell.id
  "Nell leads Jo and Em into the public Bell Rope place. She leaves the hall marker on its high keeper shelf, where it belongs. She sets out a light screen, two separate standing cards, and an empty listening place. Jo will begin at the first standing card; Em will listen from the other side."
  "Nell leads Jo and Em into the public Bell Rope place." :pattern "prepare the welcome with ?thing" :after #("ask-em") :reveal #(#(nell.id bell.id) #(jo.id bell.id) #(em.id bell.id) #(screen bell.id) #(first bell.id) #(side bell.id) #(listener bell.id) #(jo.id first) #(em.id listener) #(note bell.id)))
 (Beat "look-first" "look-first" jo.id
  "Jo stands at the first card and tries to see the marker on the high shelf. The screen is directly between that place and the shelf. Jo cannot see the blue marker from there, although Nell confirms that it has not moved. Jo does not speak the welcome yet."
  "Jo stands at the first card and tries to see the marker on the high shelf." :pattern "check the first place with ?thing" :after #("enter"))
 (Beat "hear-nell" "hear-nell" nell.id
  "Nell says the screen can be shifted aside for this practice, provided the bell rope and location marker stay untouched. Or Jo can leave the screen in place and try the second standing card. Either change needs an actual check from the place where Jo will begin, rather than a guess from Nell’s place."
  "Nell says the screen can be shifted aside for this practice, provided the bell rope and location marker stay untouched." :pattern "ask ?thing about the screen" :after #("look-first"))
 (Beat "test-side" "test-side" jo.id
  "Jo walks to the second standing card while the screen remains where it was. From that side Jo can see the blue marker on its high shelf. Jo points toward it and then turns to Em at the listening place. Em says the turn faces her; Jo has not yet spoken the welcome."
  "Jo walks to the second standing card while the screen remains where it was." :pattern "check the side place with ?thing" :after #("hear-nell") :reveal #(#(jo.id side)))
 (Beat "ask-em-test" "ask-em-test" em.id
  "Em says Jo first faced the marker and then turned to her at the listening place. She could see the turn from where she stood. She did not need Jo to move the marker or ring the bell. Jo asks to choose between starting at this side card and moving the screen to use the first card."
  "Em says Jo first faced the marker and then turned to her at the listening place." :pattern "ask ?thing about the turn" :after #("test-side"))
 (Beat "compare" "compare" nell.id
  "Nell compares the two checks: the screen blocks the marker from the first standing card; the side standing card has a clear view with the screen in place. She can move the screen with Jo, after which Jo must test the first place again. Or Jo can stay at the side card and use the view already checked."
  "Nell compares the two checks: the screen blocks the marker from the first standing card; the side standing card has a clear view with the screen in place." :pattern "compare the two places with ?thing" :after #("ask-em-test"))
 (Beat "ask-jo-plan" "ask-jo-plan" jo.id
  "Jo says the first card gives a little more room to turn, while the side card works without moving the screen. “I want the listener to know where I began,” Jo says. Nell will record the chosen setup only after the group has put it in place and checked the actual welcome."
  "Jo says the first card gives a little more room to turn, while the side card works without moving the screen." :pattern "ask ?thing where to begin" :after #("compare"))
 (Beat "choose-screen" "choose-screen" jo.id
  "Jo chooses the first standing card and asks Nell to move the screen. The screen has not moved yet; Jo is still at the side card. Nell will move only the separate screen. The hall marker and bell rope stay at their own place."
  "Jo chooses the first standing card and asks Nell to move the screen." :pattern "choose to move the screen with ?thing" :after #("ask-jo-plan") :group "choice")
 (Beat "shift-screen" "shift-screen" nell.id
  "Nell moves the actual screen to a separate rest place. Jo returns to the first standing card. The hall marker stays on its high keeper shelf. Jo must look from the first card again before using it for the welcome."
  "Nell moves the actual screen to a separate rest place." :pattern "move the screen aside with ?thing" :after #("choose-screen") :reveal #(#(screen rest) #(jo.id first) #(rest bell.id)))
 (Beat "recheck" "recheck" jo.id
  "From the first card Jo can now see the blue marker on the high shelf. The screen is at its separate rest place, no longer between Jo and the shelf. Jo faces the marker and turns toward Em. Em confirms that she can see the turn from the listening place."
  "From the first card Jo can now see the blue marker on the high shelf." :pattern "recheck the first place with ?thing" :after #("shift-screen"))
 (Beat "speak-first" "speak-first" jo.id
  "Jo faces the marker, turns toward Em and says, “Welcome to the hall.” Em answers, “Thank you.” Nell writes FIRST PLACE; SCREEN AT REST on the separate practice card. Jo remains at the first card, Em stays at the listening place, and the marker remains on the high shelf."
  "Jo faces the marker, turns toward Em and says, “Welcome to the hall.” Em answers, “Thank you.” Nell writes FIRST PLACE; SCREEN AT REST on the separate practice card." :pattern "give the welcome from the first place with ?thing" :after #("recheck"))
 (Beat "finish-first" "finish-first" nell.id
  "Nell checks that the screen is at rest and Jo is at the first standing card. The practice card records that setup. Em heard the actual welcome, and the hall marker remains at its keeper shelf. No one has rung the bell."
  "Nell checks that the screen is at rest and Jo is at the first standing card." :pattern "finish the first place welcome with ?thing" :after #("speak-first") :group "ending")
 (Beat "choose-side" "choose-side" jo.id
  "Jo chooses to begin at the second standing card. The screen stays where it was, and Jo stays at the side card with a clear view of the marker. Em remains at the listening place. Nell will record the setup after Jo gives the welcome."
  "Jo chooses to begin at the second standing card." :pattern "choose the side place with ?thing" :after #("ask-jo-plan") :group "choice")
 (Beat "speak-side" "speak-side" jo.id
  "Jo faces the blue marker from the side card, turns toward Em and says, “Welcome to the hall.” Em answers, “Thank you.” Nell writes SIDE PLACE; SCREEN IN PLACE on the separate practice card. Jo remains at the side card, and the marker remains on its high shelf."
  "Jo faces the blue marker from the side card, turns toward Em and says, “Welcome to the hall.” Em answers, “Thank you.” Nell writes SIDE PLACE; SCREEN IN PLACE on the separate practice card." :pattern "give the welcome from the side place with ?thing" :after #("choose-side"))
 (Beat "check-side" "check-side" em.id
  "Em points to Jo at the side standing card and the screen still in its original place. She confirms that she saw Jo turn and heard the welcome. Nell reads the practice card aloud; it names the side place and the screen in place, not the first card."
  "Em points to Jo at the side standing card and the screen still in its original place." :pattern "check the side welcome with ?thing" :after #("speak-side"))
 (Beat "finish-side" "finish-side" nell.id
  "Nell checks that the screen remains in its original place and Jo stands at the side card. The practice card records that setup. Em heard the actual welcome, and the marker remains on the high keeper shelf. No one has rung the bell."
  "Nell checks that the screen remains in its original place and Jo stands at the side card." :pattern "finish the side place welcome with ?thing" :after #("check-side") :group "ending")
 (Beat "ask-marker" "ask-marker" nell.id
  "Nell says the hall owns the blue location marker. It is kept on the high shelf at the Bell Rope. Nell may shift or lend it, but has not offered to do so for this practice. The visitor may not take it; a view of it is not a loan."
  "Nell says the hall owns the blue location marker." :pattern "ask ?thing who can move the marker" :after #("enter"))
 (Beat "ask-view" "ask-view" jo.id
  "Jo says the screen blocks the view from the first standing card. Jo has not yet checked the side card."
  "Jo says the screen blocks the view from the first standing card." :pattern "ask ?thing about the marker view" :after #("look-first"))
 ) :rooms [road.id hall.id bell.id] :cast {nell.id road.id jo.id road.id em.id road.id} :props {marker.id bell.id screen None first None side None rest None listener None note None}
 :local {screen (Entity "feature" "the welcome screen" #("screen" "welcome screen") "A separate light screen for the welcome practice.") first (Entity "feature" "the first standing card" #("first place" "first card") "A card for the first standing place.") side (Entity "feature" "the side standing card" #("side place" "side card") "A card for the side standing place.") rest (Entity "feature" "the screen rest place" #("rest place") "A separate place for the moved screen.") listener (Entity "feature" "the listening place" #("listening place") "The place where Em listens to Jo.") note (Entity "feature" "the welcome practice card" #("practice card") "A separate record of the welcome setup.")}
 :fixtures [marker.id screen first side rest listener note] :open-holders {first "on" side "on" listener "on" rest "on"} :aliases {nell.id #("nell") jo.id #("jo") em.id #("em") marker.id #("location marker" "marker")} :answers {"where is the hall marker" marker-answer "what can jo see" view-answer "what does the practice card say" note-answer "where is the screen" (fn [w] (at-item w screen)) "where is jo" (fn [w] (at-item w jo.id))} :village v))
(defclass BellWelcome [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "speak-first") (not (in "recheck" self.story))) "Jo must check the view from the first place after the screen moves.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond (= beat.id "ask-view") (.play-beat (super) (beat._replace :reply (view-answer self))) (= beat.id "ask-marker") (.play-beat (super) (beat._replace :reply (marker-answer self))) True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item marker.id) (marker-answer self) (= item note) (note-answer self) (= item screen) (+ "The separate welcome screen: " (at-item self screen)) True (.description (super) item))))
(setv story-type BellWelcome entry-room road.id anchor-facts #("dove-parish-hall-bell-rope-location-marker" "dove-parish-hall-bell-rope" "dove-parish-hall" "dove-street" "nell-reed" "jo-reed" "em-daw") walkthroughs {"finish-first" #("ask nell about the bell place" "ask jo about the welcome" "ask em about listening" "prepare the welcome with nell" "go to dove parish hall" "go to bell rope" "check the first place with jo" "ask nell about the screen" "check the side place with jo" "ask em about the turn" "compare the two places with nell" "ask jo where to begin" "choose to move the screen with jo" "move the screen aside with nell" "recheck the first place with jo" "give the welcome from the first place with jo" "finish the first place welcome with nell") "finish-side" #("ask nell about the bell place" "ask jo about the welcome" "ask em about listening" "prepare the welcome with nell" "go to dove parish hall" "go to bell rope" "check the first place with jo" "ask nell about the screen" "check the side place with jo" "ask em about the turn" "compare the two places with nell" "ask jo where to begin" "choose the side place with jo" "give the welcome from the side place with jo" "check the side welcome with em" "finish the side place welcome with nell")})
(setv optional-walkthroughs {"finish-first" #("ask nell about the bell place" "ask jo about the welcome" "ask em about listening" "prepare the welcome with nell" "go to dove parish hall" "go to bell rope" "ask nell who can move the marker" "check the first place with jo" "ask jo about the marker view" "ask nell about the screen" "check the side place with jo" "ask em about the turn" "compare the two places with nell" "ask jo where to begin" "choose to move the screen with jo" "move the screen aside with nell" "recheck the first place with jo" "give the welcome from the first place with jo" "finish the first place welcome with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

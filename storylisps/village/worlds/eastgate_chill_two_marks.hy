"Two Marks at the Chill Nook"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) nook (v.fact "milk-row-dairy-chill-nook") dairy (v.one nook.id "building") road (v.one dairy.id "street") lia (v.one dairy.id "stewards") bina (v.fact "bina-gray") mel (v.fact "mel-kent") marker (v.fact "milk-row-dairy-chill-nook-location-marker") clock "chill-mark-clock" start "chill-mark-start" one "chill-mark-one" two "chill-mark-two" hand "chill-mark-hand" b-place "chill-mark-bina-place" m-place "chill-mark-mel-place" shelf "chill-mark-holding-shelf" b-bottle "chill-mark-bina-bottle" m-bottle "chill-mark-mel-bottle" bag "chill-mark-mel-bag")
(assert (= "public" (get nook.fields "access")))
(assert (= "public" (get dairy.fields "access")))
(assert (dairy.allowed? "manage" lia.id))
(assert (marker.allowed? "shift" lia.id))
(assert (= nook.id (get (v.initial-placement marker.id) 0)))
(assert (in lia.id (mel.targets "parent")))
(assert (in bina.id (lia.targets "neighbor")))
(defn clock-answer [w] (cond (= (.get w.positions hand) two) "The practice clock is at two after the second counted wait and Bina's departure." (= (.get w.positions hand) one) "The practice clock is at one after the first counted wait; the later mark two has not happened." (in "prepare" w.story) "The practice clock is at its starting mark." True "The practice clock has not yet been set out."))
(defn bina-answer [w] (cond (= (.get w.positions b-bottle) bina.id) (if (= (.get w.positions bina.id) road.id) "Bina carries her sealed bottle on Milk Row." "Bina holds her sealed bottle in the nook.") (= (.get w.positions b-bottle) shelf) "Lia is keeping Bina's sealed bottle on the named shelf for Bina; Bina has not collected it." (in "prepare" w.story) "Bina's sealed bottle remains at her separate nook place." True "Bina's bottle has not yet been set out."))
(defn mel-answer [w] (cond (= (.get w.positions m-bottle) bag) "Mel's sealed bottle is in Mel's own bag after the second mark." (in "prepare" w.story) "Mel's sealed bottle remains at its separate nook place." True "Mel's bottle has not yet been set out."))
(setv story-type (connected-story "Two Marks at the Chill Nook" road.id
 "Bina and Mel own two separate sealed bottles at the public dairy. Their agreed pickup marks are one and two; Bina must leave between them. At one Bina can take her bottle or explicitly ask Lia to hold it at a named shelf. Mel waits for two and takes their own bottle."
 "Check both owners and marks, carry out Bina's chosen custody plan, and handle Mel's bottle at the later mark."
 {"finish-take" #("finish-take" "Bina leaves with her bottle at one; Mel takes theirs at two.") "finish-hold" #("finish-hold" "Lia holds Bina's bottle for later; Mel takes theirs at two.")}
 #(
 (Beat "ask-lia" "ask-lia" lia.id
  "Lia looks after the public Milk Row Dairy. Bina and Mel each own a separate sealed bottle waiting at the Chill Nook. They agreed to pick them up after one and two short counted waits, shown on a small practice clock: Bina at one, Mel at two. Bina must leave after one and before two, so Lia asks her what should happen to her bottle."
  "Lia looks after the public Milk Row Dairy." :pattern "ask ?thing about the two bottles")
 (Beat "ask-bina" "ask-bina" bina.id
  "Bina says her sealed bottle is hers and she can wait for mark one, but must leave before mark two. She can take her bottle at one, or ask Lia to keep it on a named shelf for her to collect later. She will decide which; Lia may not treat the bottle as theirs just because she leaves."
  "Bina says her sealed bottle is hers and she can wait for mark one, but must leave before mark two." :pattern "ask ?thing about leaving early" :after #("ask-lia"))
 (Beat "ask-mel" "ask-mel" mel.id
  "Mel says the other sealed bottle is theirs and their agreed pickup is mark two. They can stay after Bina leaves. The two marks are the group's pickup agreement for these bottles, not a test of heat or a general rule for food. Mel wants to see their actual bottle at its own place before waiting."
  "Mel says the other sealed bottle is theirs and their agreed pickup is mark two." :pattern "ask ?thing about the later mark" :after #("ask-bina"))
 (Beat "visit" "visit" lia.id
  "Lia brings Bina and Mel to the public Chill Nook inside the dairy. She will handle the dairy's location marker and the two separate bottle places. Bina and Mel each decide what happens to their own sealed bottle. The clock has a starting position and two marked positions; neither pickup mark has occurred yet."
  "Lia brings Bina and Mel to the public Chill Nook inside the dairy." :pattern "visit the chill nook with ?thing" :after #("ask-mel") :reveal #(#(lia.id nook.id) #(bina.id nook.id) #(mel.id nook.id)))
 (Beat "prepare" "prepare" lia.id
  "Lia places Bina's sealed bottle at Bina's marked nook place and Mel's sealed bottle at Mel's separate place. A named holding shelf is empty. Mel sets the practice clock hand at its starting mark and puts their own bag beside the later place. The dairy's location marker stays at the Chill Nook."
  "Lia places Bina's sealed bottle at Bina's marked nook place and Mel's sealed bottle at Mel's separate place." :pattern "prepare the two bottle places with ?thing" :after #("visit") :reveal #(#(clock nook.id) #(start clock) #(one clock) #(two clock) #(hand start) #(b-place nook.id) #(m-place nook.id) #(shelf nook.id) #(b-bottle b-place) #(m-bottle m-place) #(bag nook.id) #(marker.id nook.id)))
 (Beat "check-owners" "check-owners" mel.id
  "Mel reads Bina's name beside the first bottle and their own name beside the second. Lia confirms which actual bottle belongs to each person. Both remain sealed in their separate places. The empty holding shelf is not yet holding Bina's bottle, and no one has taken Mel's."
  "Mel reads Bina's name beside the first bottle and their own name beside the second." :pattern "check the two bottle names with ?thing" :after #("prepare"))
 (Beat "check-marks" "check-marks" bina.id
  "Bina points to one and two on the practice clock. Her agreed pickup is one; Mel's is two. She must leave after one and before two. Lia says these marks order the group's actions; they do not establish how warm anything is or tell another customer when to collect anything."
  "Bina points to one and two on the practice clock." :pattern "check the two clock marks with ?thing" :after #("check-owners"))
 (Beat "discuss" "discuss" lia.id
  "Lia compares the choices with Bina and Mel. At mark one Bina can take her actual bottle and leave with it, or ask Lia to keep that same bottle at the named holding shelf until Bina collects it later. In either plan Mel waits for mark two and receives their separate bottle. Both bottles remain where they started until the agreed mark."
  "Lia compares the choices with Bina and Mel." :pattern "discuss binas two choices with ?thing" :after #("check-marks"))
 (Beat "advance-one" "advance-one" mel.id
  "Mel counts ten slowly, then moves the actual clock hand from the start to mark one. Bina is still in the nook; mark two has not happened. Lia can now check Bina's actual bottle against its name. Mel's bottle remains in its separate place for the later agreed mark."
  "Mel counts ten slowly, then moves the actual clock hand from the start to mark one." :pattern "move the clock to one with ?thing" :after #("discuss") :reveal #(#(hand one)))
 (Beat "check-one" "check-one" lia.id
  "Lia checks that the clock hand is at one and the first bottle still carries Bina's name at Bina's nook place. Bina has not yet taken it or asked Lia to keep it. Mel's bottle remains at its own place and is not due until mark two."
  "Lia checks that the clock hand is at one and the first bottle still carries Bina's name at Bina's nook place." :pattern "check binas bottle at one with ?thing" :after #("advance-one"))
 (Beat "choose-take" "choose-take" bina.id
  "Bina chooses to take her sealed bottle at the agreed first mark. Lia agrees to hand it to its owner. Bina is still in the nook and the actual bottle remains at its place until Lia moves it; Mel's later bottle is untouched."
  "Bina chooses to take her sealed bottle at the agreed first mark." :pattern "choose to take the first bottle with ?thing" :after #("check-one") :group "choice")
 (Beat "give-bina" "give-bina" lia.id
  "Lia gives Bina the actual sealed bottle from Bina's nook place. Bina accepts her own bottle and holds it. The named holding shelf remains empty. The clock is still at one, and Mel's separate bottle remains in its place for mark two."
  "Lia gives Bina the actual sealed bottle from Bina's nook place." :pattern "give bina her bottle at one with ?thing" :after #("choose-take") :reveal #(#(b-bottle bina.id)))
 (Beat "leave-take" "leave-take" bina.id
  "Bina carries her own bottle out from the Chill Nook to Milk Row. She has left before mark two. Lia and Mel remain inside, and Mel's bottle stays at its separate place. Bina has not been asked to carry Mel's bottle."
  "Bina carries her own bottle out from the Chill Nook to Milk Row." :pattern "leave with the first bottle with ?thing" :after #("give-bina") :reveal #(#(bina.id road.id)))
 (Beat "advance-take" "advance-take" mel.id
  "After Bina has gone, Mel counts ten again and moves the clock hand from one to two. Bina is on Milk Row with her own bottle. Mel's sealed bottle remains at its own nook place until Lia checks and releases it."
  "After Bina has gone, Mel counts ten again and moves the clock hand from one to two." :pattern "move to two after bina takes hers with ?thing" :after #("leave-take") :reveal #(#(hand two)))
 (Beat "check-take" "check-take" lia.id
  "Lia checks the hand at two and Mel's name at the second bottle. The earlier handoff to Bina did not move Mel's bottle. Mel agrees to take their own sealed bottle into their bag; the group has not yet moved it."
  "Lia checks the hand at two and Mel's name at the second bottle." :pattern "check mels bottle after the first pickup with ?thing" :after #("advance-take"))
 (Beat "give-mel-take" "give-mel-take" mel.id
  "Mel takes their actual sealed bottle from its nook place and puts it in their own bag. The clock remains at two. Bina has her bottle on Milk Row, and Lia's named holding shelf is empty. Neither bottle is described as someone else's."
  "Mel takes their actual sealed bottle from its nook place and puts it in their own bag." :pattern "pack mels bottle after the first pickup with ?thing" :after #("check-take") :reveal #(#(m-bottle bag)))
 (Beat "finish-take" "finish-take" lia.id
  "Lia checks that Bina left with her bottle at mark one and Mel's bottle is in Mel's bag after mark two. The named holding shelf is empty and the dairy marker remains at the nook. These were the agreed pickup marks, not a heat test."
  "Lia checks that Bina left with her bottle at mark one and Mel's bottle is in Mel's bag after mark two." :pattern "finish the two pickup turns with ?thing" :after #("give-mel-take") :group "ending")
 (Beat "choose-hold" "choose-hold" bina.id
  "Bina asks Lia to keep her sealed bottle on the named shelf until Bina collects it later. Lia agrees to hold this bottle for Bina and not give it to someone else. The bottle remains at its first nook place until Lia actually moves it; Mel's later bottle is untouched."
  "Bina asks Lia to keep her sealed bottle on the named shelf until Bina collects it later." :pattern "choose the named hold with ?thing" :after #("check-one") :group "choice")
 (Beat "hold-bina" "hold-bina" lia.id
  "With Bina's request, Lia moves Bina's actual sealed bottle from its nook place onto the named holding shelf. Bina remains its owner; Lia is keeping it for her. The clock still says one, and Mel's separate bottle remains at the later place."
  "With Bina's request, Lia moves Bina's actual sealed bottle from its nook place onto the named holding shelf." :pattern "place binas bottle on the named shelf with ?thing" :after #("choose-hold") :reveal #(#(b-bottle shelf)))
 (Beat "leave-hold" "leave-hold" bina.id
  "Bina leaves the Chill Nook for Milk Row before mark two, without her bottle. Lia keeps it at the named shelf as agreed. Mel remains inside; their bottle is still at its separate place. The hold does not mean Bina's bottle has been delivered to her."
  "Bina leaves the Chill Nook for Milk Row before mark two, without her bottle." :pattern "leave after the named hold with ?thing" :after #("hold-bina") :reveal #(#(bina.id road.id)))
 (Beat "advance-hold" "advance-hold" mel.id
  "After Bina has gone, Mel counts ten again and moves the clock hand from one to two. Bina's bottle remains on the named holding shelf for her later collection. Mel's sealed bottle remains at its own nook place until Lia checks and releases it."
  "After Bina has gone, Mel counts ten again and moves the clock hand from one to two." :pattern "move to two after the named hold with ?thing" :after #("leave-hold") :reveal #(#(hand two)))
 (Beat "check-hold" "check-hold" lia.id
  "Lia checks the hand at two and Mel's name at the second bottle. Bina's bottle remains separately on the named shelf. Mel agrees to put their own sealed bottle in their bag; the group has not moved it yet."
  "Lia checks the hand at two and Mel's name at the second bottle." :pattern "check mels bottle after the named hold with ?thing" :after #("advance-hold"))
 (Beat "give-mel-hold" "give-mel-hold" mel.id
  "Mel takes their actual sealed bottle from its nook place and puts it in their own bag. Bina's bottle remains on the named shelf with Lia keeping it for Bina. The clock stays at two; no later collection by Bina has been claimed."
  "Mel takes their actual sealed bottle from its nook place and puts it in their own bag." :pattern "pack mels bottle after the named hold with ?thing" :after #("check-hold") :reveal #(#(m-bottle bag)))
 (Beat "finish-hold" "finish-hold" lia.id
  "Lia checks Mel's bottle in Mel's bag after mark two and Bina's separate bottle on its named shelf. Bina left before two and has not yet collected it. The dairy marker remains at the nook; Lia's agreement is to keep that bottle for Bina."
  "Lia checks Mel's bottle in Mel's bag after mark two and Bina's separate bottle on its named shelf." :pattern "finish the pickup and hold with ?thing" :after #("give-mel-hold") :group "ending")
 (Beat "ask-marker" "ask-marker" lia.id
  "Lia says the location marker belongs to the dairy and remains at the Chill Nook. She may shift it but has not offered it to the visitor. It names the place; it does not give someone another person's bottle or establish how warm anything is."
  "Lia says the location marker belongs to the dairy and remains at the Chill Nook." :pattern "ask ?thing about the nook marker" :after #("prepare"))
 (Beat "ask-clock" "ask-clock" mel.id
  "Mel says one and two mark two successive short counted waits for these pickup turns. Bina can wait for one but must leave before two. The clock is a local plan, not a heat reading or a promise about other bottles."
  "Mel says one and two mark two successive short counted waits for these pickup turns." :pattern "ask ?thing about the clock marks" :after #("check-marks"))
 (Beat "ask-hold" "ask-hold" bina.id
  "Bina says she may ask Lia to keep her bottle on the named shelf for later, or take it at one. Until Bina chooses, Lia has not been given permission to keep it after Bina leaves. Mel's own bottle has a separate place and later mark."
  "Bina says she may ask Lia to keep her bottle on the named shelf for later, or take it at one." :pattern "ask ?thing about the holding shelf" :after #("discuss"))
 ) :rooms [road.id dairy.id nook.id] :cast {lia.id road.id bina.id road.id mel.id road.id}
 :props {marker.id nook.id clock None start None one None two None hand None b-place None m-place None shelf None b-bottle None m-bottle None bag None}
 :local {clock (Entity "feature" "the pickup practice clock" #("pickup clock" "clock") "The local clock for the two agreed pickup marks.") start (Entity "feature" "the starting clock mark" #("start mark") "The initial clock position.") one (Entity "feature" "the first clock mark" #("mark one") "Bina's agreed pickup mark.") two (Entity "feature" "the second clock mark" #("mark two") "Mel's agreed later pickup mark.") hand (Entity "feature" "the pickup clock hand" #("clock hand") "The movable hand showing the current mark.") b-place (Entity "feature" "Bina's nook place" #("binas place" "bina place") "The starting place for Bina's bottle.") m-place (Entity "feature" "Mel's nook place" #("mels place" "mel place") "The starting place for Mel's bottle.") shelf (Entity "feature" "the named holding shelf" #("holding shelf" "named shelf") "The separate shelf Lia may use with Bina's agreement.") b-bottle (Entity "feature" "Bina's sealed bottle" #("binas bottle" "bina bottle") "Bina's own separate sealed bottle.") m-bottle (Entity "feature" "Mel's sealed bottle" #("mels bottle" "mel bottle") "Mel's own separate sealed bottle.") bag (Entity "feature" "Mel's own bag" #("mels bag" "mel bag") "Mel's bag for their own bottle.")}
 :fixtures [marker.id clock start one two hand b-place m-place shelf b-bottle m-bottle bag] :open-holders {clock "on" start "on" one "on" two "on" b-place "on" m-place "on" shelf "on" bag "in"} :aliases {lia.id #("lia") bina.id #("bina") mel.id #("mel") marker.id #("nook marker" "location marker")}
 :answers {"what mark is the clock at" clock-answer "where is binas bottle" bina-answer "where is mels bottle" mel-answer} :village v))
(defclass ChillMarks [story-type]
 (defn beat-blocker [self beat]
  (or (when (and (in beat.id #("advance-take" "advance-hold")) (= (.get self.positions bina.id) nook.id)) "First let Bina leave under her chosen plan.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-clock") (or (in "advance-take" self.story) (in "advance-hold" self.story))) (.play-beat (super) (beat._replace :reply "Mel says the clock is now at two, after Bina left; their own later pickup can be checked."))
        (and (= beat.id "ask-clock") (or (in "leave-take" self.story) (in "leave-hold" self.story))) (.play-beat (super) (beat._replace :reply "Mel says Bina left after mark one; the hand has not yet reached two."))
        (and (= beat.id "ask-clock") (or (in "choose-take" self.story) (in "choose-hold" self.story))) (.play-beat (super) (beat._replace :reply "Mel says the hand is at one and Bina has chosen her plan; mark two has not happened."))
        (and (= beat.id "ask-clock") (in "advance-one" self.story)) (.play-beat (super) (beat._replace :reply "Mel says the hand is at one. Bina can choose her own bottle plan; mark two has not happened."))
        (and (= beat.id "ask-hold") (in "hold-bina" self.story)) (.play-beat (super) (beat._replace :reply "Bina asked Lia to keep her bottle, and Lia placed it on the named shelf for her later collection."))
        (and (= beat.id "ask-hold") (in "give-bina" self.story)) (.play-beat (super) (beat._replace :reply "Bina chose to take her bottle at one; the named holding shelf remains empty."))
        (and (= beat.id "ask-hold") (in "choose-take" self.story)) (.play-beat (super) (beat._replace :reply "Bina chose to take her bottle; Lia has not handed it over yet."))
        (and (= beat.id "ask-hold") (in "choose-hold" self.story)) (.play-beat (super) (beat._replace :reply "Bina asked Lia to hold her bottle; Lia has not moved it to the named shelf yet."))
        True (.play-beat (super) beat)))
 (defn description [self item]
  (cond (= item clock) (clock-answer self)
        (= item hand) (clock-answer self)
        (= item b-bottle) (bina-answer self)
        (= item m-bottle) (mel-answer self)
        (= item b-place) (if (= (.get self.positions b-bottle) b-place) "Bina's nook place holds her sealed bottle." "Bina's nook place no longer holds her bottle.")
        (= item m-place) (if (= (.get self.positions m-bottle) m-place) "Mel's nook place holds their sealed bottle." "Mel's nook place no longer holds their bottle.")
        (= item shelf) (if (= (.get self.positions b-bottle) shelf) "The named holding shelf holds Bina's sealed bottle for her." "The named holding shelf is empty.")
        (= item bag) (if (= (.get self.positions m-bottle) bag) "Mel's bag holds their sealed bottle." "Mel's bag does not hold their bottle yet.")
        True (.description (super) item))))
(setv story-type ChillMarks entry-room road.id anchor-facts #("milk-row-dairy-chill-nook" "milk-row-dairy-chill-nook-location-marker" "milk-row-dairy" "milk-row" "lia-kent" "bina-gray" "mel-kent")
 walkthroughs {"finish-take" #("ask lia about the two bottles" "ask bina about leaving early" "ask mel about the later mark" "visit the chill nook with lia" "go to milk row dairy" "go to chill nook" "prepare the two bottle places with lia" "check the two bottle names with mel" "check the two clock marks with bina" "discuss binas two choices with lia" "move the clock to one with mel" "check binas bottle at one with lia" "choose to take the first bottle with bina" "give bina her bottle at one with lia" "leave with the first bottle with bina" "move to two after bina takes hers with mel" "check mels bottle after the first pickup with lia" "pack mels bottle after the first pickup with mel" "finish the two pickup turns with lia")
 "finish-hold" #("ask lia about the two bottles" "ask bina about leaving early" "ask mel about the later mark" "visit the chill nook with lia" "go to milk row dairy" "go to chill nook" "prepare the two bottle places with lia" "check the two bottle names with mel" "check the two clock marks with bina" "discuss binas two choices with lia" "move the clock to one with mel" "check binas bottle at one with lia" "choose the named hold with bina" "place binas bottle on the named shelf with lia" "leave after the named hold with bina" "move to two after the named hold with mel" "check mels bottle after the named hold with lia" "pack mels bottle after the named hold with mel" "finish the pickup and hold with lia")})
(setv optional-walkthroughs {"finish-take" #("ask lia about the two bottles" "ask bina about leaving early" "ask mel about the later mark" "visit the chill nook with lia" "go to milk row dairy" "go to chill nook" "prepare the two bottle places with lia" "ask lia about the nook marker" "check the two bottle names with mel" "check the two clock marks with bina" "ask mel about the clock marks" "discuss binas two choices with lia" "ask bina about the holding shelf" "move the clock to one with mel" "check binas bottle at one with lia" "choose to take the first bottle with bina" "give bina her bottle at one with lia" "leave with the first bottle with bina" "move to two after bina takes hers with mel" "check mels bottle after the first pickup with lia" "pack mels bottle after the first pickup with mel" "finish the two pickup turns with lia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

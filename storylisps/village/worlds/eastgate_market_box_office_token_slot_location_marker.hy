"Jem lends a red marker a new job on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "market-box-office-token-slot-location-marker")
      office (v.fact "market-box-office")
      slot (v.fact "market-box-office-token-slot")
      road (v.fact "market-walk")
      jem (v.fact "jem-nash")
      ned (v.fact "ned-lloyd")
      bina (v.fact "bina-gray")
      jem-pronouns (get jem.fields "pronouns")
      ned-pronouns (get ned.fields "pronouns")
      bina-pronouns (get bina.fields "pronouns")
      stand "ned-marker-test-stand"
      card "ned-marker-folded-card"
      board "ned-marker-street-board"
      tray "ned-marker-low-tray"
      parcel "ned-marker-parcel")

(assert (and (= (marker.one "owner") office.id)
             (= (marker.one "kept-at") slot.id)
             (= (marker.attribute "base") "wood")))
(assert (and (marker.allowed? "take" jem.id)
             (marker.allowed? "lend" jem.id)
             (marker.allowed? "shift" jem.id)))
(assert (and (= (get office.fields "access") "staff")
             (= (get slot.fields "access") "staff")
             (= (get slot.fields "setting") "inside")))
(assert (and (= (road.attribute "access") "open")
             (in office.id (road.targets "buildings"))))
(assert (and (= jem-pronouns "they") (= ned-pronouns "he")
             (= bina-pronouns "she")
             (in ned.id (jem.targets "neighbor"))
             (in bina.id (jem.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("market-box-office-token-slot-location-marker"
                     "market-box-office-token-slot"
                     "market-box-office"
                     "market-walk"
                     "jem-nash"
                     "ned-lloyd"
                     "bina-gray"))

(defn marker-place [w]
  (setv p (.get w.positions marker.id))
  (cond
    (= p slot.id) "The marker is inside at the Token Slot, on its shelf."
    (= p jem.id) "Jem has the marker."
    (and (= p stand) (= (.get w.positions card) stand))
      "The marker is on the test stand, covered by Bina's folded card."
    (and (= p tray) (= (.get w.positions parcel) tray))
      "The marker is on the low tray, behind Ned's parcel."
    True (at-item w marker.id)))

(defn parcel-place [w] (at-item w parcel))

(defn prediction [w]
  (cond
    (in "predict-board" w.story)
      "You predicted that the marker on the street board would be easy to see from the approach."
    (in "predict-tray" w.story)
      "You predicted that the marker on the low tray would be easy to see from the approach."
    True "You haven't made a prediction about the two places yet."))

(defn cover-story [w]
  (cond
    (in "lift-card" w.story)
      "Bina's folded card covered the marker on the test stand. You lifted the card and gave it back to her."
    (in "cover-marker" w.story)
      "Bina's folded card is covering the marker on the test stand."
    True "Bina hasn't tried the folded card on the test stand yet."))

(defn approach-result [w]
  (cond
    (in "low-shift" w.story)
      "The parcel has moved to the street board, leaving the marker visible on the low tray."
    (in "low-test" w.story)
      "From the approach, the parcel hid the marker on the low tray. The parcel hasn't been moved since that test."
    (in "high-test" w.story)
      "From the approach, Jem saw the marker on the street board above the parcel."
    True "Jem hasn't tested the chosen arrangement from the approach yet."))

(defn jem-plan [w]
  (if (in "fetch-marker" w.story)
    "Jem brought out the office marker for this temporary job. They want it returned to the Token Slot afterward."
    "Jem hasn't brought out the office marker for this job."))

(setv story-type
 (connected-story
  "Ned's Red Place"
  road.id
  "A parcel slides toward the curb on Market Walk. Ned catches it with his boot, but the string comes loose. ‘That was nearly the wrong parcel for Jem,’ he says. Bina catches the end of the string. Jem is outside the box office, watching the small parcel and a larger folded card. Ned wants Jem to find his parcel when he leaves it here for them."
  "Help Ned and Jem make the parcel easy to find, and test your prediction about a red marker."
  {"high-end" #("marker-on-board" "The marker stays on the street board and Ned's parcel stays on the low tray for Jem.")
   "low-end" #("marker-on-tray" "The marker stays on the low tray and Ned's parcel stays on the street board for Jem.")}
  #(
    (Beat "hear-ned" "hear-ned" ned.id
     "Ned bends to pull the string together, then stops and looks at Jem. ‘I have to go along the street. Could you take this for me when you come past?’ He wants to leave the parcel where Jem can find it without taking somebody else's. Jem nods, but the folded card beside it is nearly the same brown. Ned holds the parcel while you help him tighten the string."
     "Ned asked Jem to collect his parcel."
     :pattern "hear ?thing call")

    (Beat "hear-bina" "hear-bina" bina.id
     "Bina turns her folded card over. ‘I brought this to show Jem a colour,’ she says quietly. ‘I didn't mean to make two brown things for them to sort.’ She puts a finger on the pale string around Ned's parcel. From a few steps away, the string is hard to see. She wants a mark Jem can spot before reaching either object."
     "Bina noticed that the two brown things are hard to tell apart at a distance."
     :after #("hear-ned") :pattern "hear ?thing suggest a mark")

    (Beat "fetch-marker" "fetch-marker" jem.id
     "‘I know a red one,’ Jem says. They go inside the box office and return with a light wooden oval in their hand. Its face is plain and its edge is round. ‘This marks the Token Slot. I can shift it for a short while, then put it back on its shelf. Let's find out whether it helps Ned first.’"
     "Jem brought the Token Slot marker outside for a temporary test."
     :after #("hear-bina") :reveal #(#(marker.id jem.id))
     :pattern "invite ?thing to bring the marker")

    (Beat "cover-marker" "cover-marker" bina.id
     "Bina points to the little test stand. ‘Flat there, perhaps. Red should show against the wood.’ Jem lays the marker on it. Bina sets her folded card over one end of the stand, meaning to compare the colours, and the card covers the oval completely. ‘Oh,’ she says. ‘I was looking at the top of my card, not at where the red would be.’"
     "Bina's card covered the marker during her first try."
     :after #("fetch-marker") :reveal #(#(marker.id stand) #(card stand))
     :pattern "try the flat place with ?thing")

    (Beat "lift-card" "lift-card" bina.id
     "You lift the folded card by its edge and pass it back to Bina. The red oval appears on the stand, plain and dry. Bina takes the card in both hands. ‘There it is. I thought a bright colour would do all the work.’ Ned laughs softly. ‘Only if the bright bit is where Jem can actually see it.’"
     "You uncovered the marker and returned the card to Bina."
     :after #("cover-marker") :reveal #(#(card bina.id))
     :pattern "lift the card with ?thing")

    (Beat "invite-prediction" "invite-prediction" ned.id
     "Ned points to a street board and a low tray set out beside it. Either will hold the small oval, and either has room for his parcel. ‘Which place do you think Jem will notice from the approach?’ he asks. The board is higher; the tray is closer to the parcel in his hands. He waits for your prediction before anything else is moved."
     "Ned invited a prediction about the place of the marker."
     :after #("lift-card") :pattern "weigh the two places with ?thing")

    (Beat "predict-board" "predict-board" ned.id
     "You predict that Jem will spot the marker on the street board from the approach. Ned follows your pointing hand up to the board. ‘Above the parcel, then?’ he asks. Bina thinks the red will have a clear edge there. Jem agrees to try it, but the marker remains on the test stand while you settle the plan."
     "You predicted that the marker on the board would be visible."
     :after #("invite-prediction") :group "marker-place-choice"
     :pattern "predict the board with ?thing")

    (Beat "high-mount" "high-mount" jem.id
     "At your request Jem lifts the oval from the test stand and sets it on the street board, red face toward the approach. It rests against the back of the board rather than hanging from it. Jem takes their hand away. ‘That won't need a mark on the wood,’ they say. Ned keeps hold of his parcel while Bina looks along the street."
     "Jem moved the marker from the test stand to the street board."
     :after #("predict-board") :reveal #(#(marker.id board))
     :pattern "set the marker on the board with ?thing")

    (Beat "high-parcel" "high-parcel" ned.id
     "Ned places his parcel on the low tray beneath the board. Its string lies across the top, and the knot holds when he lets go. ‘I can leave that for you, Jem,’ he says. Jem stands beside the tray rather than taking the parcel yet. Bina keeps her folded card in her hands, clear of both the parcel and the red oval."
     "Ned placed his parcel on the low tray."
     :after #("high-mount") :reveal #(#(parcel tray))
     :pattern "settle the parcel below with ?thing")

    (Beat "high-test" "high-test" jem.id
     "You walk a few steps along the public path with Jem and turn back. ‘Red first,’ they say, pointing above the brown parcel. From here the oval has a clear edge against the board. You had predicted that Jem would see it there, and they do. Ned stays by the tray; he can hear Jem call without leaving the parcel unattended."
     "Jem saw the board marker from the approach."
     :after #("high-parcel") :pattern "test the high view with ?thing")

    (Beat "high-end" "high-end" ned.id
     "Ned gives the parcel one last small turn so its string is easy for Jem to catch. The parcel remains on the low tray; the red marker remains on the board above it. ‘I'll be along the street,’ he says. Jem knows which parcel to collect and will return the marker to its shelf afterward. Bina holds her card up and smiles at its brown face."
     "Ned left his parcel below the visible marker for Jem."
     :after #("high-test") :pattern "leave the high arrangement with ?thing")

    (Beat "predict-tray" "predict-tray" ned.id
     "You predict that Jem will spot the marker on the low tray from the approach. Ned looks down at the tray. ‘Right next to the parcel,’ he says. ‘That would be easy to connect with it.’ Bina agrees that the red and brown should be different. Jem is willing to try; the marker stays on the test stand until someone moves it."
     "You predicted that the marker on the tray would be visible."
     :after #("invite-prediction") :group "marker-place-choice"
     :pattern "predict the tray with ?thing")

    (Beat "low-marker" "low-marker" jem.id
     "At your request Jem lifts the oval from the test stand and lays it red face up on the low tray. The marker fits with room at either end. ‘No need to write on it,’ they say, running a finger beside its round edge. Ned leans forward to see where his parcel might fit. He is still holding the parcel."
     "Jem moved the marker from the test stand to the low tray."
     :after #("predict-tray") :reveal #(#(marker.id tray))
     :pattern "set the marker in the tray with ?thing")

    (Beat "low-parcel" "low-parcel" ned.id
     "Ned places his parcel on the tray, between the approach and the marker. From his side he can see a little red beyond the parcel. ‘Close together, just as I wanted,’ he says. Bina moves her head lower and no longer smiles. The parcel is taller than the oval. She doesn't shift either thing; she asks Jem to try the view first."
     "Ned placed the parcel in front of the marker on the tray."
     :after #("low-marker") :reveal #(#(parcel tray))
     :pattern "settle the parcel beside red with ?thing")

    (Beat "low-test" "low-test" jem.id
     "You walk a few steps along the public path with Jem and turn back. Jem sees the brown parcel but cannot see the oval behind it. Your prediction hasn't worked with the parcel in that place. Ned looks from the tray to the board. ‘I put it in the way, didn't I?’ Bina nods. ‘We can keep the red low and move the parcel.’"
     "The parcel hid the low marker from Jem's approach."
     :after #("low-parcel") :pattern "test the low view with ?thing")

    (Beat "low-shift" "low-shift" ned.id
     "You point to the street board, and Ned lifts his parcel onto it. The marker stays on the low tray. Now Jem can see the red oval again, and the brown parcel sits just above it. Ned presses the string once to make sure the parcel is steady. ‘I wanted them close,’ he says, ‘not one hiding the other.’"
     "Ned moved his parcel to the board, and uncovered the low marker."
     :after #("low-test") :reveal #(#(parcel board))
     :pattern "move the parcel above with ?thing")

    (Beat "low-end" "low-end" jem.id
     "Jem steps back along the path once more and points to the red oval below the parcel. ‘Now I can find it,’ they say. Ned leaves the parcel on the board and the marker on the tray, with Jem nearby to collect the parcel. Jem will put the marker back on its shelf afterward. Bina turns her own card on edge and lets the light fall on it."
     "The low marker is visible below Ned's parcel for Jem."
     :after #("low-shift") :pattern "leave the low arrangement with ?thing")

    (Beat "parcel-talk" "parcel-talk" ned.id
     "Ned taps the knot with one finger. ‘It's a small parcel for Jem. I tied it myself, though you saw how that went the first time.’ He grins at the loose end of string. He would rather Jem find it by a clear mark than open a brown card to see whether that is the right thing. ‘The inside can wait for Jem,’ he says."
     "Ned explained why he wants a clear mark rather than an opened parcel."
     :after #("hear-ned") :pattern "ask ?thing about the parcel")

    (Beat "marker-talk" "marker-talk" jem.id
     "Jem describes the oval as the marker the box office uses for the Token Slot. ‘It usually stays on the shelf there. I can move it, and today I want to try it for Ned without making any mark on its face.’ They rub a thumb against a fingertip. ‘The wood feels smooth. I'll put it back when this little job is done.’"
     "Jem explained the usual place and temporary use of the marker."
     :after #("fetch-marker") :pattern "ask ?thing about the oval")

    (Beat "card-talk" "card-talk" bina.id
     "Bina folds her hands around the card. ‘I meant to compare its brown with the red. I put the card down and lost sight of the very thing I wanted to compare.’ She gives a short laugh. ‘Next time I'll stand back before I say a colour shows.’ She is talking about the first try on the test stand, not guessing what Jem can see now."
     "Bina explained her mistake at the test stand."
     :after #("lift-card") :pattern "ask ?thing about the first try")

    (Beat "approach-talk" "approach-talk" ned.id
     "Ned points along Market Walk in the direction Jem will come from. ‘I can stand close and read the string. Jem needs to see enough to choose a place before coming right up to it.’ He pushes his glasses up his nose. ‘I don't mind which support we use. I do mind Jem taking the wrong brown thing because I was in a hurry.’"
     "Ned explained why the approach matters to him."
     :after #("invite-prediction") :pattern "ask ?thing about the approach")

    (Beat "return-talk" "return-talk" jem.id
     "Jem taps the side of the box office door. ‘The oval has a job indoors too. I'm lending it a little time, not giving it away.’ They want Ned's parcel to be easy to find while they are nearby, then want the marker back at the Token Slot. ‘A plain face is useful,’ they add. ‘We don't have to change it for this.’"
     "Jem intends to return the unchanged marker after collecting the parcel."
     :after #("fetch-marker") :pattern "ask ?thing about returning it")
   )
  :rooms [road.id office.id slot.id]
  :closed [office.id slot.id]
  :cast {jem.id road.id ned.id road.id bina.id road.id}
  :props {marker.id slot.id
          stand road.id card bina.id board road.id tray road.id parcel ned.id}
  :local {stand (Entity "feature" "test stand" #("stand")
                        "A small stand for trying the folded card and marker.")
          card (Entity "feature" "folded card" #("card")
                       "Bina's large brown folded card.")
          board (Entity "feature" "street board" #("board")
                        "A board with room to support the marker or a small parcel.")
          tray (Entity "feature" "low tray" #("tray")
                       "A low tray with room for a small parcel and a wooden oval.")
          parcel (Entity "feature" "Ned parcel" #("parcel")
                         "A small brown parcel tied with pale string.")}
  :details {marker.id "A light red wooden oval with no shine, a plain face and a round edge."
            road.id "The paved public path follows Market Walk past the box office."
            office.id "The Market Box Office has a wide window and a high front step."
            slot.id "The Token Slot is inside the box office."}
  :aliases {jem.id #("jem") ned.id #("ned") bina.id #("bina")
            marker.id #("marker" "oval")}
  :fixtures [marker.id stand card board tray parcel]
  :open-holders {stand "on" board "on" tray "on"}
  :holder-covers {stand card tray parcel}
  :answers {"where is the marker" marker-place
            "where is the parcel" parcel-place
            "what did i predict" prediction
            "what did bina cover" cover-story
            "what did jem see from the approach" approach-result
            "what is jems plan" jem-plan}
  :village v))

(setv common
 #("hear ned call"
   "where is the marker"
   "where is the parcel"
   "hear bina suggest a mark"
   "where is the marker"
   "invite jem to bring the marker"
   "where is the marker"
   "try the flat place with bina"
   "where is the marker"
   "what did bina cover"
   "lift the card with bina"
   "where is the marker"
   "weigh the two places with ned"))

(setv high-route
 #("where is the marker"
   "where is the parcel"
   "predict the board with ned"
   "what did i predict"
   "where is the marker"
   "set the marker on the board with jem"
   "where is the marker"
   "where is the parcel"
   "settle the parcel below with ned"
   "where is the marker"
   "where is the parcel"
   "test the high view with jem"
   "what did jem see from the approach"
   "leave the high arrangement with ned"))

(setv low-route
 #("where is the marker"
   "where is the parcel"
   "predict the tray with ned"
   "what did i predict"
   "where is the marker"
   "set the marker in the tray with jem"
   "where is the marker"
   "where is the parcel"
   "settle the parcel beside red with ned"
   "where is the marker"
   "where is the parcel"
   "test the low view with jem"
   "what did jem see from the approach"
   "where is the marker"
   "move the parcel above with ned"
   "where is the marker"
   "where is the parcel"
   "what did jem see from the approach"
   "leave the low arrangement with jem"))

(setv extra
 #("ask ned about the parcel"
   "ask jem about the oval"
   "ask bina about the first try"
   "ask ned about the approach"
   "ask jem about returning it"
   "what is jems plan"))

(setv walkthroughs
 {"high-end" (+ common high-route)
  "low-end" (+ common low-route)}
 optional-walkthroughs
 {"high-end" (+ common extra high-route)
  "low-end" (+ common extra low-route)})

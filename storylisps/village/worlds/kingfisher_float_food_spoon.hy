"An escaped paper fish makes a second use for Float's spoon."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      spoon (v.fact "kingfisher-float-food-spoon")
      vik (v.fact "vik-crow")
      tara (v.fact "tara-crow")
      float (v.fact "kingfisher-float")
      home (v.fact "kingfisher-25-willow-run")
      street (v.fact "willow-run")
      dock (v.fact "dock-end"))

(assert (and (= (spoon.one "owner") vik.id)
             (= (spoon.one "used-with") float.id)))
(assert (and (= (spoon.attribute "base") "wood")
             (= (get spoon.fields "slot") "shelf")
             (spoon.allowed? "lend" vik.id)))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get tara.fields "pronouns") "she")
             (= (get float.fields "pronouns") "it")))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")))
(assert (and (= (home.one "street") street.id)
             (in dock.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("kingfisher-float-food-spoon" "vik-crow" "tara-crow"
                     "kingfisher-float" "kingfisher-25-willow-run"
                     "willow-run" "dock-end")
      paper "fish-grate-paper"
      grate "fish-grate-cover"
      gap "fish-grate-gap"
      card "fish-grate-card"
      tray "fish-grate-tray"
      stone "fish-grate-stone")

(defn spoon-place [w]
  (if (= (.get w.positions spoon.id) home.id)
    "Float's food spoon is on the shelf inside 25 Willow Run."
    (at-item w spoon.id)))

(defn paper-place [w]
  (if (= (.get w.positions paper) gap)
    "The paper fish is caught in the gap under the grate. A little edge shows."
    (at-item w paper)))

(defn promise-state [w]
  (cond
    (in "hand-finish" w.story)
      "You promised to wait for Vik to feed Float, then bring the spoon to Tara and return it. Vik has it back."
    (in "tray-finish" w.story)
      "You promised to wait for Vik to feed Float, then bring the spoon to Tara and return it. It is on the tray Vik agreed to use for its return."
    (in "trace-fish" w.story)
      "Vik fed Float before lending the spoon. Tara has drawn around it; the return is still to be done."
    (in "fed-float" w.story)
      "Vik has fed Float. The spoon is for Tara's tracing next, and then it must be returned."
    (in "make-promise" w.story)
      "You promised Vik the first use for Float, and Tara the next use for her fish. After that the spoon is to be returned."
    True
      "You have not yet made a promise about the spoon."))

(defn float-state [w]
  (if (in "fed-float" w.story)
    "Vik went inside to feed Float its flakes. He returned with the spoon; you did not see inside the home."
    "Vik has not yet gone inside to feed Float during this visit."))

(defn drawing-state [w]
  (cond
    (in "trace-fish" w.story)
      "Tara drew around the spoon on the other side of her paper fish. The outline is there even if the paper has since moved."
    (in "make-promise" w.story)
      "Tara wants to trace the spoon after Vik feeds Float. She has not drawn around it yet."
    True
      "Tara made a paper fish for a joke. She has not drawn around the spoon."))

(defn joke-state [w]
  (if (in "tuck-fish" w.story)
    "Tara tried to pull the paper fish free, but pushed it into the gap. What happened then is a separate question."
    "Tara's paper fish surprised Vik and landed on the grate. Tara has not yet tried to pull it free."))

(setv story-type
 (connected-story
  "Tara's Fish at the Grate"
  street.id
  "A paper fish jumps out of Tara's hand at Vik. He gives a great start, then laughs; the fish catches a breath of air and lands on the street grate. Tara makes a grab for it. Vik has something to do inside for the real Float, and Tara has a new idea for her fish. You are outside 25 Willow Run with them."
  "Help with the paper fish, keep a promise about Float's spoon, and return it as Vik agrees."
  {"hand-finish" #("spoon-in-viks-hand" "Vik has his spoon back in his hand. Tara keeps her fish and its new outline.")
   "tray-finish" #("spoon-on-dry-tray" "The spoon rests on the agreed tray for Vik. Tara's paper is on the stone beside it.")}
  #(
   (Beat "tuck-fish" "tuck-fish" tara.id
    "Tara pinches the tail and pulls. The fold opens instead, and the paper slips through a narrow gap at the edge of the grate. ‘Oh! I thought that was the way out,’ she says. A small corner still shows, but her fingers cannot reach it. Vik falls quiet and kneels beside her. The dry card by the tray might reach farther than either hand."
    "Tara's pull pushed the paper into the gap."
    :reveal #(#(paper gap))
    :pattern "watch ?thing rescue the fish")

   (Beat "vik-needs" "vik-needs" vik.id
    "Vik gets up with a little grit on his knee. ‘Float needs its flakes,’ he says. ‘I was just going in to feed it.’ He points toward the house, not the paper fish. ‘My food spoon is on the shelf inside. I can fetch it, but I don't want to miss the feed while we're playing out here.’ His low voice is easy, though he watches the door."
    "Vik wants to feed Float with his spoon."
    :pattern "hear what ?thing needs")

   (Beat "free-fish" "free-fish" grate
    "You slide the edge of the card into the gap and ease the paper corner upward. Tara catches it with both hands before the wind can take it again. The tail has a crease, but the paper is whole. She lays it on the dry tray she brought outside. ‘My fish can come back from under a road,’ she says. ‘That was a very short trip.’"
    "The visitor freed the paper; Tara laid it on the tray."
    :after #("tuck-fish")
    :reveal #(#(paper tray))
    :pattern "ease the fish from ?thing")

   (Beat "make-promise" "make-promise" tara.id
    "Tara turns the creased paper over. ‘I wanted a big round shape for the other side. Could I trace Float's spoon later?’ Vik considers it. ‘After I feed Float, yes. Please bring it to Tara, then back to me. My hand or this dry tray will do.’ You promise them both: his feed first, her tracing next, and a return afterward. Tara holds up one finger. ‘In that order.’"
    "The visitor promised Vik the first use and Tara the next, then a return."
    :after #("vik-needs" "free-fish")
    :pattern "promise the spoon to ?thing")

   (Beat "fed-float" "fed-float" vik.id
    "Vik goes into his home while you and Tara remain on Willow Run. Through the closed door you hear his boots, then the soft click of the door again. He comes back holding the blue wooden spoon. ‘Float has its flakes,’ he says. ‘It came up when I fed it.’ Tara watches the spoon rather than the door. Vik has not handed it over yet."
    "Vik fed Float inside and returned holding the spoon."
    :after #("make-promise")
    :reveal #(#(spoon.id vik.id))
    :pattern "wait for ?thing to feed float")

   (Beat "lend-spoon" "lend-spoon" vik.id
    "Vik offers you the spoon handle first. Its blue surface is dull, and the wooden edge is round. ‘Here you are. Tara may use it for the outline. Please bring it back to my hand, or leave it on that dry tray for me as we agreed.’ You accept the light spoon. Vik lets go only when you have a firm hold."
    "Vik lent the actual spoon to the visitor for Tara."
    :after #("fed-float")
    :reveal #(#(spoon.id "pack"))
    :pattern "accept the spoon from ?thing")

   (Beat "give-tara" "give-tara" tara.id
    "You give Tara the spoon. She takes it by the handle and holds it above the paper, turning the oval end from side to side. ‘A fish with a spoon for a face,’ she says. ‘Or a spoon with a fish for a tail. I haven't decided which.’ She has not put the spoon on the paper yet; she is looking for a clear place to draw."
    "Tara received the spoon and is thinking about the outline."
    :after #("lend-spoon")
    :carry #(spoon.id)
    :reveal #(#(spoon.id tara.id))
    :pattern "bring the spoon to ?thing")

   (Beat "trace-fish" "trace-fish" tara.id
    "Tara opens the paper flat on the tray, holds the spoon against its clean side and draws around the oval end with her pencil. The first line is crooked where the crease lifts. She holds that bit down and makes a second line beside it. ‘Two faces!’ she says, pleased. She lifts the spoon again, leaving the marked paper on the tray."
    "Tara drew around the spoon and holds it again."
    :after #("give-tara")
    :pattern "trace the fish with ?thing")

   (Beat "choose-hand" "choose-hand" vik.id
    "You tell Vik you will bring the spoon straight back to his hand. He holds out his empty hand but does not reach past Tara. ‘That's fine,’ he says. Tara looks up from the two outlines. ‘I can pass it back now.’ She is still holding the spoon; your choice has not moved it. Vik waits by the tray while you turn toward her."
    "The visitor chose to return the spoon to Vik's hand."
    :after #("trace-fish") :group "return-choice"
    :pattern "choose the hand return with ?thing")

   (Beat "receive-back" "receive-back" tara.id
    "Tara passes you the spoon handle first, just as Vik passed it to you. She lets go when you have it. ‘The round end made a better face than my first one,’ she says, and points at the paper with her pencil. The spoon is in your hand now. Vik is close enough to receive it, but you have not given it to him yet."
    "The visitor received the spoon back from Tara."
    :after #("choose-hand")
    :reveal #(#(spoon.id "pack"))
    :pattern "receive the spoon from ?thing")

   (Beat "give-vik" "give-vik" vik.id
    "You place the spoon in Vik's waiting hand. He closes his fingers around the handle and lifts it clear of the paper. ‘Thank you. I'll put it back inside,’ he says. Tara bends over her drawing, adding an eye to each of the two faces. Vik keeps hold of the spoon; he has not gone back into the house yet."
    "The visitor returned the spoon to Vik's hand."
    :after #("receive-back")
    :carry #(spoon.id)
    :reveal #(#(spoon.id vik.id))
    :pattern "return the spoon to ?thing")

   (Beat "hand-finish" "hand-finish" tara.id
    "Tara folds up the tail again, taking care not to fold either face. She holds the fish up for Vik to see. He has the spoon in his hand and gives the fish a slow, careful nod. ‘Which one spoke to me before?’ he asks. Tara makes the two faces turn toward him. ‘Both of them. You just weren't listening to the second one.’"
    "Vik holds the returned spoon and Tara has her drawing."
    :after #("give-vik")
    :pattern "show the two faces to ?thing")

   (Beat "choose-tray" "choose-tray" tara.id
    "You suggest the dry tray Vik offered as the place to return the spoon. Tara nods, still holding it above the paper. Vik says, ‘That will do. I'll collect it from there.’ Tara points to a clear part of the tray beside her drawing. The spoon has not moved yet. The paper is close to the place she has chosen, and its tail lifts in the air."
    "The visitor chose the tray Vik agreed to for the return."
    :after #("trace-fish") :group "return-choice"
    :pattern "choose the tray return with ?thing")

   (Beat "place-tray" "place-tray" tara.id
    "Tara sets the spoon on the clear part of the dry tray, with its handle toward Vik. She takes her hand away. The spoon and the paper are both visible there, though the paper tail lifts again in the breeze. ‘It wants another trip,’ she says. Vik puts his hand near the tray but leaves the spoon where she set it."
    "Tara placed the spoon on the agreed tray."
    :after #("choose-tray")
    :reveal #(#(spoon.id tray))
    :pattern "settle the spoon with ?thing")

   (Beat "move-paper" "move-paper" paper
    "You lift the paper by its flat edge and move it from the tray to the dry stone beside Tara. She holds the tail down with one finger, away from the grate. The two pencil faces are still visible. The spoon remains alone on the tray. ‘Now my fish won't take Vik's spoon with it,’ she says, and draws a small eye on the first face."
    "The visitor moved the paper to the stone; the spoon stayed on the tray."
    :after #("place-tray")
    :reveal #(#(paper stone))
    :pattern "shift the drawing away with ?thing")

   (Beat "tray-finish" "tray-finish" vik.id
    "Vik looks from the spoon on the tray to the fish on the stone. ‘I'll take the spoon in from here,’ he says. For this moment he leaves it visible on the agreed tray. Tara adds an eye to the second face and asks whether both can see the water. ‘If you draw it for them,’ Vik says. She begins a long blue line."
    "The returned spoon remains on the agreed tray for Vik."
    :after #("move-paper")
    :pattern "leave the tray return with ?thing")

   (Beat "about-float" "about-float" vik.id
    "‘Float is a fish,’ Vik says. ‘It lives inside, and I feed it flakes with that spoon.’ He holds his hands apart to show how small the fish is, then makes a slow motion with one finger, like a fish in water. ‘Its tail is long for its size. Tara's paper one has a rather different tail.’ Tara gives the folded tail an extra point."
    "Vik described Float and its food."
    :pattern "ask ?thing about float")

   (Beat "about-joke" "about-joke" tara.id
    "Tara gives a small bow. ‘I wanted him to think a fish had jumped right at him. I didn't want it to go under the grate.’ Vik says the surprise worked before the trouble began. ‘I jumped too,’ Tara admits. She shows you the movement she made with an empty hand, then laughs at how quickly her fingers close on nothing."
    "Tara described the joke and her mistaken grab."
    :after #("tuck-fish")
    :pattern "ask ?thing about the joke")

   (Beat "test-card" "test-card" card
    "You run a finger along the card's edge. It is thin enough to enter the gap but stiff enough to lift a corner of paper. Tara tries bending the other end and lets it spring back. ‘A hand with a very long finger,’ she says. Vik answers, ‘A hand that doesn't mind a little grit.’ The card stays beside the tray."
    "The visitor and Tara tested the card."
    :after #("free-fish")
    :pattern "test the edge of ?thing")

   (Beat "about-spoon" "about-spoon" vik.id
    "Vik says the spoon is wooden, with a blue finish and a plain face with a round edge. ‘It is Float's food spoon, and it belongs to me. I keep it on the shelf inside when it isn't in use.’ He rubs a thumb against his palm. ‘It's light, but the handle has a good grip. I don't need a large scoop for a little fish.’"
    "Vik described his spoon and its usual shelf."
    :pattern "ask ?thing about the spoon")

   (Beat "about-drawing" "about-drawing" tara.id
    "‘The first fish was only folds,’ Tara says. ‘I wanted another face on the other side, so Vik could see it coming and going.’ She draws an oval in the air with her fingertip. ‘I thought the spoon would make a better shape than my hand. My hand keeps making corners.’ Vik offers his own hand for comparison, and she counts five corners on it."
    "Tara explained why she wanted the shape of the spoon."
    :after #("make-promise")
    :pattern "ask ?thing about the drawing")
  )
  :rooms [street.id dock.id home.id]
  :closed [home.id]
  :cast {vik.id street.id tara.id street.id}
  :props {spoon.id home.id
          paper grate
          grate street.id
          gap street.id
          card street.id
          tray street.id
          stone street.id}
  :local {paper (Entity "item" "paper fish" #("fish" "paper" "drawing")
                       "A sheet of paper Tara used to make a fish.")
          grate (Entity "feature" "street grate" #("grate")
                       "A grate at the edge of Willow Run, with a narrow gap.")
          gap (Entity "feature" "grate gap" #("gap")
                     "A narrow gap at the edge of the grate.")
          card (Entity "feature" "thin card" #("card")
                      "A piece of card with a thin, firm edge.")
          tray (Entity "feature" "dry tray" #("tray")
                      "Tara brought this dry tray outside for her drawing.")
          stone (Entity "feature" "dry stone" #("stone")
                       "A flat, dry stone beside the tray.")}
  :fixtures [paper grate gap card tray stone]
  :open-holders {grate "on" tray "on" stone "on"}
  :aliases {vik.id #("vik") tara.id #("tara")
            spoon.id #("food spoon" "spoon")}
  :answers {"where is floats spoon" spoon-place
            "where is the paper fish" paper-place
            "what did i promise" promise-state
            "has float been fed" float-state
            "what is on the drawing" drawing-state
            "what happened to the joke" joke-state}
  :village v))

(setv fish-question "where is the paper fish"
      spoon-question "where is floats spoon"
      common #("ask vik about float"
               fish-question
               "watch tara rescue the fish"
               fish-question
               "hear what vik needs"
               "ease the fish from grate"
               fish-question
               "promise the spoon to tara"
               spoon-question
               "wait for vik to feed float"
               spoon-question
               "accept the spoon from vik"
               spoon-question
               "bring the spoon to tara"
               spoon-question
               "trace the fish with tara"
               spoon-question))

(setv walkthroughs
 {"hand-finish"
  (+ common #("choose the hand return with vik"
              spoon-question
              "receive the spoon from tara"
              spoon-question
              "return the spoon to vik"
              spoon-question
              "show the two faces to tara"))
  "tray-finish"
  (+ common #("choose the tray return with tara"
              spoon-question
              "settle the spoon with tara"
              spoon-question
              fish-question
              "shift the drawing away with paper fish"
              fish-question
              "leave the tray return with vik"))})

(setv optional-walkthroughs
 {"hand-finish"
  (+ common #("ask tara about the joke"
              "test the edge of card"
              "ask vik about the spoon"
              "ask tara about the drawing"
              "go to dock end"
              "go to willow run"
              "choose the hand return with vik"
              spoon-question
              "receive the spoon from tara"
              spoon-question
              "return the spoon to vik"
              spoon-question
              "show the two faces to tara"))})

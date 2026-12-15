"Two doors and a tin on Well Steps."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      whisk (v.fact "gorsewell-whisk")
      usha (v.fact "usha-patel")
      kiran (v.fact "kiran-patel")
      home (v.fact "gorsewell-23-well-steps")
      cafe (v.fact "haw-lane-lunch-room")
      road (v.fact "well-steps"))

(assert (and (= (whisk.one "owner") usha.id)
             (= (whisk.attribute "cue") "rattle")))
(assert (and (= (get usha.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (in usha.id (cafe.targets "stewards")))
(assert (and (= (road.attribute "access") "open")
             (in "haw-lane" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("gorsewell-whisk" "usha-patel" "kiran-patel"
                     "gorsewell-23-well-steps" "haw-lane-lunch-room"
                     "well-steps")
      tin "whisk-door-grain-tin"
      tray "whisk-door-tray"
      card "whisk-door-picture-card"
      home-door "whisk-door-home-place"
      lunch-door "whisk-door-lunch-place"
      grain "whisk-door-spilled-grain"
      bag "whisk-door-paper-bag"
      lines "whisk-door-chalk-lines"
      lip "whisk-door-paper-lip")

(defn tin-place [w]
  (at-item w tin))

(defn card-place [w]
  (at-item w card))

(defn words-state [w]
  (cond
    (.get w.story "clear-words")
    "Usha has named the home door for the grain tin. She has also agreed that the lunch room door can be a short stop if Kiran stays with the tin."
    (.get w.story "meaning")
    "Usha meant the home door. Kiran heard a request that could also mean the lunch room door."
    (.get w.story "lunch-reading")
    "The card has shown both doors. Usha hasn't yet said which one she meant."
    (.get w.story "home-reading")
    "The card has shown the home door. The lunch room door is another possible reading."
    True
    "Usha said to leave the tin by the door. There are two doors in view, and she hasn't named either one."))

(defn grain-state [w]
  (cond
    (.get w.story "gather-grain")
    "Some grain spilled at the lunch room door. Kiran gathered it into the paper bag on the tray; it won't go back into Whisk's tin."
    (.get w.story "lunch-place")
    "Some grain is on the lunch room step. There is still grain in the tin."
    True
    "The grain is in the tin. None has spilled in the street."))

(defn door-state [w]
  (cond
    (.get w.story "meaning")
    "Usha meant the home door: the grain is for Whisk, who is at home. The lunch room door is a possible short stop, but not the door she meant."
    True
    "Usha hasn't yet said which door she meant."))

(defn whisk-state [w]
  (cond
    (.get w.story "hear-whisk")
    "Whisk is inside at home. After Kiran rattled the tin outside, a cluck came from inside; nobody saw what Whisk did."
    True
    "Whisk is inside at home. The people outside can't see what it is doing now."))

(defn lid-state [w]
  (if (.get w.story "lunch-place")
    "The lid came loose when the tin tipped on the lunch room step. Kiran has pressed it back on."
    "The lid is on the tin. No one has yet seen it come loose."))

(setv story-type
  (connected-story
    "Whisk and the Two Doors"
    road.id
    "A tin rolls across a tray on Well Steps. Kiran makes a grab for it and misses. Inside the home at 23, Whisk gives a small cluck. Usha, already turned toward the lunch room, has just said, ‘Leave it by the door.’ Kiran looks from one door to the other. The tin is almost at the edge."
    "Catch the tin, try both meanings of Usha's words, and decide where to leave Whisk's grain."
    {"home-end" #("tin-by-home" "The grain tin stays by the home door, ready for Usha to bring inside.")
     "lunch-end" #("tin-by-lunch" "The grain tin stays by the lunch room door for a short stop; the spilled grain is in the paper bag.")}

    #((Beat "catch" "catch-tin" kiran.id
       "You catch the tin just before it rolls off the tray. The lid gives a little click under your thumb. Kiran reaches out with both hands, and you pass the tin to them. ‘I thought it would stay there,’ they say, looking at the tilt in the tray. Usha turns back at the sound, her boots on the paving."
       "You caught the tin and passed it to Kiran."
       :reveal #(#(tin kiran.id))
       :pattern "catch the tin with ?thing")

      (Beat "settle" "settle-tin" kiran.id
       "Kiran sets the tin in the middle of the tray and slips a folded edge of paper under the low side. This time the tin stays still when they let go. ‘I heard “by the door”,’ they say. ‘I was about to take it somewhere, but I don't know where.’ Usha is close enough to hear them."
       "Kiran steadied the tin on the tray."
       :after #("catch")
       :reveal #(#(tin tray))
       :pattern "settle the tin with ?thing")

      (Beat "home-reading" "show-home-reading" kiran.id
       "You and Kiran use a little picture card to try the first meaning without moving the grain. Kiran slides the card onto the place outside the home door. ‘Leave the tin here,’ they say, pointing. The card is only a stand for the tin; the tin itself stays on the tray. Usha watches, but doesn't answer yet."
       "Kiran showed the home door reading with the card."
       :after #("settle")
       :reveal #(#(card home-door))
       :pattern "show the home door with ?thing")

      (Beat "lunch-reading" "show-lunch-reading" kiran.id
       "Kiran takes the card to the place outside the lunch room door. ‘Or here,’ they say. ‘You were walking this way when you said it.’ From the tray, both doors can be seen along the street. The card rests by the lunch room now, while the tin remains where Kiran steadied it. Usha looks at both places."
       "Kiran showed the lunch room reading with the same card."
       :after #("home-reading")
       :reveal #(#(card lunch-door))
       :pattern "show the lunch door with ?thing")

      (Beat "meaning" "ask-meaning" usha.id
       "‘I meant our door,’ Usha says. ‘The grain is for Whisk, and I want to bring it in when I get back.’ She looks at the card by the lunch room and gives a quick smile. ‘But I was heading this way. I can see why you heard that door, Kiran.’ Kiran folds their arms and nods."
       "Usha named the home door as the one she meant."
       :after #("lunch-reading")
       :pattern "ask ?thing which door she meant")

      (Beat "weigh-stops" "weigh-stops" kiran.id
       "‘I want to come with you to the lunch room,’ Kiran says. ‘If the tin goes by our door, I'll have to walk back with it first.’ They study the short stretch of paving. ‘We could leave it by the lunch room while we're here, then take it home. That's more walking for the tin, though.’ Usha listens without taking it."
       "Kiran compared a direct trip home with a short lunch room stop."
       :after #("meaning")
       :pattern "weigh the two stops with ?thing")

      (Beat "clear-words" "clear-words" usha.id
       "Usha points toward 23. ‘Please leave the grain tin by our home door if we want the direct way.’ Then she points toward the lunch room. ‘We can make a short stop there instead, if Kiran stays with it. I'll still need to bring it home.’ She lets you and Kiran decide which job to do first."
       "Usha made her request clear and allowed either stop."
       :after #("weigh-stops")
       :pattern "make the words clear with ?thing")

      (Beat "choose-home" "choose-home" kiran.id
       "‘The home door first,’ Kiran says when you point it out. ‘Then the tin won't need to come back along the street with us.’ They put a hand beside the tray, ready to lift the tin. The tin has not moved yet. Usha waits for Kiran to take it rather than reaching across them."
       "Kiran chose the direct stop; the tin is still on the tray."
       :after #("clear-words") :group "door-choice"
       :pattern "choose the home stop with ?thing")

      (Beat "home-place" "place-home-tin" kiran.id
       "Kiran lifts the tin from the tray with both hands. You walk beside them to the place outside 23, and they set it flat by the home door. The lid stays on. There is space beside the tin for Usha to reach it later. ‘That was the door she meant,’ Kiran says, stepping back to see it."
       "Kiran moved the tin from the tray to the home door."
       :after #("choose-home")
       :reveal #(#(tin home-door))
       :pattern "leave the tin at home with ?thing")

      (Beat "home-card" "mark-home-stop" kiran.id
       "Kiran brings the picture card back from the lunch room place and lays it beside the tin. ‘Now the picture and the tin say the same thing,’ they say. The little card is easy to see against the paving. Usha bends to read the picture, then looks toward Kiran rather than picking up the tin."
       "Kiran moved the picture card beside the tin at home."
       :after #("home-place")
       :reveal #(#(card home-door))
       :pattern "match the home picture with ?thing")

      (Beat "hear-whisk" "hear-whisk" kiran.id
       "Kiran gives the closed tin a gentle rattle where it rests. A cluck comes from inside the home. They grin, then stop and listen, but there is no second sound. ‘That might have been Whisk,’ they say. Usha knows the rattle as a cue, but neither of them can see the hen through the closed door."
       "A cluck came from inside after Kiran rattled the tin."
       :after #("home-card")
       :pattern "listen by the home door with ?thing")

      (Beat "home-end" "finish-home-stop" usha.id
       "Usha looks down at the tin and the card together. ‘That's clear enough for me,’ she says. ‘I'll bring the grain inside when I get back.’ Kiran joins her for the walk toward the lunch room, leaving the tin flat by the home door for now. The picture card stays beside it, out in the light."
       "The tin and card remain together by the home door."
       :after #("hear-whisk")
       :pattern "finish the home stop with ?thing")

      (Beat "choose-lunch" "choose-lunch" kiran.id
       "‘Let's make the short stop here,’ Kiran says when you indicate the lunch room. ‘I'll stay with the tin, and then we'll take it home.’ Usha agrees, though she still wants the grain at home afterward. Kiran reaches toward the tray. The tin is still on it; choosing the stop has not carried it anywhere."
       "Kiran chose the lunch room stop; the tin is still on the tray."
       :after #("clear-words") :group "door-choice"
       :pattern "choose the lunch stop with ?thing")

      (Beat "lunch-place" "place-lunch-tin" kiran.id
       "Kiran lifts the tin from the tray and sets it by the lunch room door. The high step catches one edge. The tin tips, its lid comes loose, and a little grain scatters over the step. ‘Oh! I thought it was flat,’ Kiran says. They right the tin and press the lid on, but the spilled grain remains outside."
       "The tin tipped at the lunch room door and some grain spilled."
       :after #("choose-lunch")
       :reveal #(#(tin lunch-door) #(grain lunch-door))
       :pattern "leave the tin at lunch with ?thing")

      (Beat "gather-grain" "gather-grain" kiran.id
       "You hold the paper bag open while Kiran picks up the spilled grain. They shake the last bits from the step into it, then set the bag on the tray. ‘That's less for Whisk,’ they say. Usha looks inside the bag and nods; the grain from the paving will stay out of the tin. Some remains inside the closed tin."
       "Kiran gathered the spilled grain into the paper bag."
       :after #("lunch-place")
       :reveal #(#(grain bag))
       :pattern "gather the spilled grain with ?thing")

      (Beat "lunch-card" "match-lunch-picture" kiran.id
       "The picture card is already by the lunch room door. Kiran slides it beside the righted tin, away from the edge of the step. ‘We meant this stop, even if I didn't mean to spill it,’ they say. Usha smiles at that. The bag of spilled grain stays on the tray, separate from Whisk's closed tin."
       "Kiran set the picture card beside the tin at the lunch room."
       :after #("gather-grain")
       :reveal #(#(card lunch-door))
       :pattern "match the lunch picture with ?thing")

      (Beat "lunch-end" "finish-lunch-stop" usha.id
       "Usha leaves the tin with Kiran by the lunch room door for the short stop they chose. ‘I still want it at home afterward,’ she says. Kiran stays beside it and looks once more at the raised edge. On the tray, the paper bag holds the grain from the paving. There will be less in the tin for Whisk."
       "The tin remains at the lunch room; the spilled grain is separate."
       :after #("lunch-card")
       :pattern "finish the lunch stop with ?thing")

      (Beat "about-whisk" "ask-whisk" kiran.id
       "‘Whisk is small, and it likes grain,’ Kiran says. ‘It's shy, too. I don't want to make a lot of noise outside the house just because we're in a hurry.’ They lower their voice for the last words, then glance at Usha. ‘She knows Whisk better than I do. She can tell you about the rattle.’"
       "Kiran spoke about Whisk and the noise outside."
       :pattern "ask ?thing about whisk")

      (Beat "about-rattle" "ask-rattle" usha.id
       "‘A rattle is a cue Whisk knows,’ Usha says. ‘That doesn't tell us everything the hen is doing when we can't see it.’ Her voice is low. She taps one finger against her palm, a soft sound rather than a rattle, and looks toward the home. ‘I'd rather listen than guess what a cluck means.’"
       "Usha described Whisk's rattle cue."
       :pattern "ask ?thing about the rattle")

      (Beat "draw-lines" "draw-door-lines" kiran.id
       "Kiran finds a short piece of chalk and draws two lines on a clear patch of paving, one pointing toward each door. You point along each line in turn. ‘I can see why the same words fit both,’ they say. The chalk stays on the street when Kiran stands up; it is not a new place for the tin."
       "Kiran drew a line toward each door."
       :after #("settle")
       :reveal #(#(lines road.id))
       :pattern "draw the door lines with ?thing")

      (Beat "fold-lip" "fold-paper-lip" kiran.id
       "Kiran folds a spare piece of paper into a little lip and sets it on the tray. ‘If something rolls, this might stop it for a moment,’ they say. You test the fold with a fingertip; the paper bends, then stands again. It is only paper, not a catch for a heavy tin, and Kiran leaves it where you can see it."
       "Kiran folded a small paper lip and left it on the tray."
       :after #("settle")
       :reveal #(#(lip tray))
       :pattern "fold a paper lip with ?thing"))

    :rooms [road.id home.id cafe.id]
    :closed [home.id]
    :cast {usha.id road.id kiran.id road.id whisk.id home.id}
    :props {tin tray
            tray road.id
            card tray
            home-door road.id
            lunch-door road.id
            grain None
            bag tray
            lines None
            lip None}
    :local {
      tin (Entity "feature" "the grain tin" #("tin")
            "A small tin with a lid. It holds grain for Whisk.")
      tray (Entity "feature" "the street tray" #("tray")
             "A tray set out on the paving, with one low side.")
      card (Entity "feature" "the picture card" #("card")
             "A little card with a picture of a tin.")
      home-door (Entity "feature" "the home door place" #("home door")
                  "A place on the public paving outside 23 Well Steps.")
      lunch-door (Entity "feature" "the lunch door place" #("lunch door")
                   "A place outside the lunch room, beside its high step.")
      grain (Entity "feature" "the spilled grain" #("grain")
              "The grain that came out of the tin.")
      bag (Entity "feature" "the paper bag" #("paper bag" "bag")
            "An open paper bag on the tray.")
      lines (Entity "feature" "the chalk lines" #("lines")
              "Two chalk lines point toward the two doors.")
      lip (Entity "feature" "the paper lip" #("paper lip")
            "A small folded edge of paper.")}
    :fixtures [whisk.id tin tray card home-door lunch-door grain bag lines lip]
    :open-holders {tray "on" home-door "on" lunch-door "on" bag "in"}
    :aliases {usha.id #("usha") kiran.id #("kiran") whisk.id #("whisk")}
    :answers {
      "where is the grain tin" tin-place
      "where is the picture card" card-place
      "what did the words mean" words-state
      "which door did usha mean" door-state
      "what happened to the grain" grain-state
      "where is whisk" whisk-state
      "what happened to the lid" lid-state}
    :village v))

(setv common
  #("ask kiran about whisk"
    "where is the grain tin"
    "catch the tin with kiran"
    "where is the grain tin"
    "where is the grain tin"
    "settle the tin with kiran"
    "where is the grain tin"
    "show the home door with kiran"
    "show the lunch door with kiran"
    "ask usha which door she meant"
    "weigh the two stops with kiran"
    "make the words clear with usha"))

(setv walkthroughs
  {"home-end"
   (+ common
      #("choose the home stop with kiran"
        "where is the grain tin"
        "leave the tin at home with kiran"
        "where is the grain tin"
        "match the home picture with kiran"
        "listen by the home door with kiran"
        "finish the home stop with usha"))
   "lunch-end"
   (+ common
      #("choose the lunch stop with kiran"
        "where is the grain tin"
        "leave the tin at lunch with kiran"
        "where is the grain tin"
        "gather the spilled grain with kiran"
        "match the lunch picture with kiran"
        "finish the lunch stop with usha"))})

(setv optional-walkthroughs
  {"home-end"
   (+ common
      #("ask usha about the rattle"
        "draw the door lines with kiran"
        "fold a paper lip with kiran"
        "what did the words mean"
        "choose the home stop with kiran"
        "where is the grain tin"
        "leave the tin at home with kiran"
        "where is the grain tin"
        "match the home picture with kiran"
        "listen by the home door with kiran"
        "where is whisk"
        "finish the home stop with usha"))
   "lunch-end"
   (+ common
      #("ask usha about the rattle"
        "draw the door lines with kiran"
        "fold a paper lip with kiran"
        "choose the lunch stop with kiran"
        "where is the grain tin"
        "leave the tin at lunch with kiran"
        "where is the grain tin"
        "what happened to the grain"
        "gather the spilled grain with kiran"
        "what happened to the grain"
        "match the lunch picture with kiran"
        "finish the lunch stop with usha"))})

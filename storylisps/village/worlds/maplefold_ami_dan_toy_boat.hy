(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      boat (v.fact "ami-dan-toy-boat")
      ami (v.fact "ami-dan")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-23-red-sill")
      street (v.fact "red-sill"))

(assert (and (= (boat.attribute "base") "wood")
             (= (boat.attribute "trim") "gray")
             (= (get boat.fields "state") "ready")))
(assert (and (= (boat.one "owner") ami.id)
             (boat.allowed? "shift" ami.id)
             (boat.allowed? "lend" ami.id)))
(assert (and (= (get ami.fields "pronouns") "she")
             (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (boat.one "kept-at") home.id)
             (in ami.id (moss.targets "child"))))
(assert (and (= (street.attribute "access") "open")
             (in "acorn-row" (street.targets "joins"))
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("ami-dan-toy-boat" "ami-dan" "moss-dan" "rin-dan"
                     "maplefold-23-red-sill" "red-sill")
      tray "boat-click-tray"
      edge "boat-click-edge"
      strip "boat-click-strip"
      band "boat-click-band"
      card "boat-click-card"
      pencil "boat-click-pencil")

(defn strip-place [w] (at-item w strip))
(defn boat-place [w] (at-item w boat.id))
(defn band-place [w] (at-item w band))

(defn click-story [w]
  (cond
    (in "tip-tray" w.story)
      "Rin heard the click when the gray strip came loose. Later, they tipped the tray and the strip slid toward its edge."
    (in "hear-click" w.story)
      "Rin says their quick turn brought the boat against the tray. They heard a click and saw the gray strip lift."
    True
      "A click has just come from the boat. Rin has not yet explained the quick turn."))

(defn plan-state [w]
  (cond
    (in "bind-boat" w.story)
      "The gray strip is against the boat under a paper band. The band is a temporary hold, not a water test."
    (in "seat-strip" w.story)
      "The strip is against the boat, but the paper band has not yet been fitted."
    (in "choose-band" w.story)
      "The band plan has been chosen. The strip has not yet been fitted to the boat."
    (in "draw-break" w.story)
      "The strip rests on the card beside a drawing of the break. The boat has not been fitted with the strip."
    (in "park-strip" w.story)
      "The strip rests on the card. The drawing has not yet been made."
    (in "choose-card" w.story)
      "The card plan has been chosen. The strip has not yet been moved to the card."
    (in "offer-plans" w.story)
      "Ami has agreed to either a temporary band or a card showing the break. The visitor has not chosen."
    True
      "No plan has been chosen."))

(defn drawing-state [w]
  (cond
    (in "draw-break" w.story)
      "The card has a drawing of the lifted seam and the end of the strip."
    (in "choose-card" w.story)
      "The card plan is chosen, but nobody has drawn the break yet."
    True
      "There is no drawing of the break yet."))

(setv story-type
 (connected-story
  "Ami and the Click at the Tray"
  street.id
  "Click! On the paved walk at Red Sill, Ami holds her tan wooden boat very still. A gray strip has lifted from its side. Rin's hand is beside a tray, and Moss is already reaching to steady it. Ami says, ‘Boat!’ in a small, sharp voice. The three have come outside together; the house behind them stays shut."
  "Help Ami decide what to do with the loose strip: hold it against the boat now, or keep the break visible and draw it."
  {"band-end" #("boat-banded" "Ami can see her boat with its gray strip held in place by the paper band.")
   "card-end" #("break-kept" "The loose strip and a drawing of the break remain together on the card.")}

  #(
   (Beat "hear-click" "hear-click" rin.id
    "Rin looks at their hand. ‘I turned the tray too fast. The boat bumped the side, and I heard that click.’ They bring two fingers close together to show how little room there was. ‘I thought I could make it sail without water.’ Ami watches the lifted gray edge. Moss holds the tray level and waits for her to look up."
    "Rin described the bump and the click."
    :pattern "ask ?thing about the click")

   (Beat "steady-tray" "steady-tray" moss.id
    "You hold one side of the tray while Moss holds the other. Ami lowers her boat onto it. The lifted strip comes away and lands beside the hull with a tiny tap. ‘There,’ says Moss, softly. Ami reaches toward the boat, then leaves her hand on the tray. The gray strip and the tan boat are both in view."
    "Ami set down the boat and its loose strip fell beside it."
    :after #("hear-click")
    :reveal #(#(boat.id tray) #(strip tray))
    :pattern "steady the tray with ?thing")

   (Beat "tip-tray" "tip-tray" rin.id
    "Rin points to the strip. ‘I can get it back!’ Before Moss can answer, they lift one side of the tray, expecting the strip to slide toward them. It goes the other way. The thin gray piece stops at the raised edge, close to the paving. Rin's mouth falls open. Moss keeps a hand under the tray; Ami says, ‘Oh!’"
    "Rin tipped the tray and the strip slid to its edge."
    :after #("steady-tray")
    :reveal #(#(strip edge))
    :pattern "watch the tray tip with ?thing")

   (Beat "slide-strip" "slide-strip" moss.id
    "Moss holds the tray still. You slide a finger behind the strip and bring it back from the edge, leaving it flat beside the boat. Rin lets out a breath. ‘I made it go the wrong way.’ ‘You did,’ says Moss, ‘and now we can see where it went.’ Ami gives the strip a long look but doesn't pick it up."
    "The visitor slid the strip back onto the tray."
    :after #("tip-tray")
    :reveal #(#(strip tray))
    :pattern "slide the strip back with ?thing")

   (Beat "see-seam" "see-seam" ami.id
    "Ami points at the pale line along the boat. ‘There,’ she says. The end of the strip has a small uneven place; the line on the boat has a matching light patch. You look from one to the other without pressing them together. Moss bends close. ‘That's where it lifted. We can see both sides while they're apart.’ Ami nods."
    "Ami pointed out the exposed line on her boat."
    :after #("slide-strip")
    :pattern "follow the line with ?thing")

   (Beat "offer-plans" "offer-plans" moss.id
    "Moss lays out two ideas. A paper band could hold the strip against the boat for now, or the strip could stay apart on a card while someone draws what the break looks like. Rin wants the boat together. Ami touches the card, then points to the boat. Moss asks her about each plan; she says ‘Yes’ to both. They ask you to choose."
    "Ami agreed to either plan and Moss invited the visitor to choose."
    :after #("see-seam")
    :pattern "weigh the two plans with ?thing")

   (Beat "choose-band" "choose-band" ami.id
    "You point to the paper band and tell Ami you will use it to hold the strip against her boat. ‘Boat together,’ she says, and gives a quick smile. Rin leans in, then waits for Moss to make room. The choice has not moved either piece: the strip is still separate, and the boat is still on the tray."
    "The visitor chose the temporary band; nothing moved."
    :after #("offer-plans") :group "boat-plan"
    :pattern "choose the band with ?thing")

   (Beat "align-strip" "align-strip" rin.id
    "Rin crouches until their eyes are level with the tray. ‘This end goes by the light patch,’ they say, pointing rather than turning the tray again. You compare the uneven end with the exposed line. Moss holds the tray steady while Ami watches. The strip is still beside the boat; finding its place is not the same as fastening it."
    "Rin helped find which end of the strip meets the light patch."
    :after #("choose-band")
    :pattern "match the ends with ?thing")

   (Beat "seat-strip" "seat-strip" moss.id
    "You lift the strip and set it against the pale line on the boat, with its uneven end by the light patch. Moss steadies the hull with one finger. Ami watches the gray edge meet the tan wood. ‘Back,’ she says. Moss answers, ‘Against it, yes. It can still come away until the band holds it.’"
    "The visitor placed the strip against the boat."
    :after #("align-strip")
    :reveal #(#(strip boat.id))
    :pattern "fit the strip with ?thing")

   (Beat "bind-boat" "bind-boat" moss.id
    "You bring the paper band around the boat and the gray strip. Moss keeps the strip aligned while you close the band. When they lift their finger, the strip stays against the hull. Rin grins. Ami taps the paper once and says, ‘Hat!’ Moss laughs. The band holds the pieces together for now; nobody has floated the boat."
    "The visitor fitted the paper band around the boat and strip."
    :after #("seat-strip") :carry #(band)
    :reveal #(#(band boat.id))
    :pattern "band the boat with ?thing")

   (Beat "band-end" "band-end" ami.id
    "Ami bends close to the tray. ‘Gray back,’ she says. Rin shows her the paper around the boat without lifting it. Moss leaves the little boat where she can see it and says they can decide later whether it needs a different repair. Ami puts her palm beside the hull, almost as long as the band is wide."
    "The boat with bands remains on the tray for Ami to see."
    :after #("bind-boat")
    :pattern "show the banded boat to ?thing")

   (Beat "choose-card" "choose-card" ami.id
    "You point to the card and tell Ami you will keep the loose strip apart and draw the break. She pats the tray. ‘Boat here.’ Moss says yes, the boat can stay where she can see it. Rin looks disappointed, but brings their face close to the pale line. The choice itself has not moved the strip or the boat."
    "The visitor chose to keep the break visible; nothing moved."
    :after #("offer-plans") :group "boat-plan"
    :pattern "choose the card with ?thing")

   (Beat "compare-break" "compare-break" rin.id
    "You and Rin compare the strip's uneven end with the light patch on the boat. Rin points along the exposed line. ‘It went click here, not at the round end.’ They want to put the strip back, but hold their hands behind their back while you look. Moss turns the card so there will be room for both the strip and a drawing."
    "Rin identified the part of the line they saw lift."
    :after #("choose-card")
    :pattern "compare the break with ?thing")

   (Beat "park-strip" "park-strip" moss.id
    "You lift the strip by its ends and lay it on the card, leaving space beside it. Its uneven end is easy to see against the plain paper. Moss keeps the card from sliding while you let go. ‘Now we can look at that end without holding it,’ they say. Ami looks from the strip to the boat and back."
    "The visitor placed the loose strip on the card."
    :after #("compare-break")
    :reveal #(#(strip card))
    :pattern "place the strip on the card with ?thing")

   (Beat "draw-break" "draw-break" rin.id
    "With the pencil, you draw the pale line on the boat and the uneven end of the strip beside it. Rin watches the pencil move. ‘Make the little bump,’ they say, and point without touching the strip. You add the bump. The drawing stays beside the real piece, not under it, so both remain visible on the card."
    "The visitor drew the exposed line and the end of the strip."
    :after #("park-strip") :carry #(pencil)
    :pattern "draw the break with ?thing")

   (Beat "card-end" "card-end" ami.id
    "Ami points at the drawing, then at the gray strip. ‘Two!’ she says. Rin smiles. ‘One is a picture, and one is the bit that went click.’ Moss leaves the card on the tray beside the boat. They can look at the exposed line and the strip later; the paper has not hidden either one."
    "The loose strip and the drawing remain visible beside the boat."
    :after #("draw-break")
    :pattern "show the break card to ?thing")

   (Beat "ami-voice" "ami-voice" ami.id
    "You wait beside Ami without reaching for her boat. She studies your face, then points toward the tray. ‘Boat here,’ she says. Her voice is quiet again. Moss tells you she likes to see what is happening to it. Ami opens and closes her hand once, then smiles at Rin, who makes a tiny motion in the air like a boat on the water."
    "Ami said she wanted her boat where she could see it."
    :after #("steady-tray")
    :pattern "listen to ?thing about her boat")

   (Beat "rin-sound" "rin-sound" rin.id
    "‘It wasn't a big bang,’ Rin says. They make a small click with their tongue. ‘I heard it when the boat bumped the tray, before I saw the strip lift.’ They rub a finger along the tray's side to show you the place. ‘I thought a boat on a tray would be like a boat on water. It wasn't.’"
    "Rin described the earlier sound and bump."
    :after #("hear-click")
    :pattern "hear the sound from ?thing")

   (Beat "wood-detail" "wood-detail" moss.id
    "Moss points to the tan hull. ‘The boat is wood. The gray is trim, and that pale line is where we saw the strip lift.’ They don't call the small click a broken hull. ‘I'd rather know what came away than press on the first bit I see.’ Ami watches their finger travel through the air above the line."
    "Moss distinguished the wooden hull from its gray trim."
    :after #("see-seam")
    :pattern "ask ?thing about the wood")

   (Beat "edge-detail" "edge-detail" rin.id
    "Rin holds their hands level as if the tray were still between them. ‘When I lifted my side, the strip went away from me. I thought it would come closer.’ They tip their hands a little and stop. ‘Next time I'll look at which side is low.’ Ami copies the little tilt with her own hands and says, ‘Oh!’"
    "Rin remembered how the strip slid when they tipped the tray."
    :after #("slide-strip")
    :pattern "ask ?thing about the sliding")

   (Beat "band-detail" "band-detail" moss.id
    "Moss holds a finger and thumb apart. ‘A paper band can hold the strip against the boat without hiding the whole side. It won't tell us whether the boat will float, and paper and water don't make a lasting repair.’ Rin asks if a band can be a boat's hat. ‘It can look like one,’ Moss says."
    "Moss explained what a paper band can and cannot do."
    :after #("offer-plans")
    :pattern "ask ?thing about the paper band")
  )

  :rooms [street.id home.id]
  :closed [home.id]
  :cast {ami.id street.id moss.id street.id rin.id street.id}
  :props {boat.id ami.id
          tray street.id edge tray strip None
          card tray band tray pencil tray}
  :local {
    tray (Entity "feature" "the small tray" #("tray")
          "A small tray with a raised edge, set on the public walk.")
    edge (Entity "feature" "the tray edge" #("tray edge" "edge")
          "The raised edge of the tray is close to the paving.")
    strip (Entity "feature" "the gray strip" #("gray strip" "strip")
          "A thin gray strip with a small uneven place at one end.")
    card (Entity "feature" "the plain card" #("plain card" "card")
          "A plain card with room for a small piece and a drawing.")
    band (Entity "item" "the paper band" #("paper band" "band")
          "A paper band wide enough to go around the little boat.")
    pencil (Entity "item" "the drawing pencil" #("drawing pencil" "pencil")
            "A pencil for drawing on the card.")}
  :details {boat.id "A tan wooden model boat with gray trim and a rounded edge."
            street.id "The paved walk on Red Sill runs past the closed house. A tray rests on the walk."}
  :aliases {ami.id #("ami") moss.id #("moss") rin.id #("rin")
            boat.id #("boat" "toy boat")}
  :fixtures [boat.id tray edge strip card]
  :open-holders {tray "on" edge "on" card "on" boat.id "on"}
  :answers {"where is the strip" strip-place
            "where is the boat" boat-place
            "where is the band" band-place
            "what made the click" click-story
            "what is the plan" plan-state
            "what is on the card" drawing-state}
  :village v))

(setv common
  #("ask rin about the click"
    "where is the strip"
    "steady the tray with moss"
    "where is the strip"
    "where is the strip"
    "watch the tray tip with rin"
    "where is the strip"
    "where is the strip"
    "slide the strip back with moss"
    "where is the strip"
    "follow the line with ami"
    "weigh the two plans with moss"))

(setv walkthroughs
  {"band-end"
   (+ common
      #("choose the band with ami"
        "match the ends with rin"
        "where is the strip"
        "fit the strip with moss"
        "where is the strip"
        "take paper band"
        "where is the band"
        "band the boat with moss"
        "where is the band"
        "show the banded boat to ami"))
   "card-end"
   (+ common
      #("choose the card with ami"
        "compare the break with rin"
        "where is the strip"
        "place the strip on the card with moss"
        "where is the strip"
        "take drawing pencil"
        "draw the break with rin"
        "show the break card to ami"))})

(setv optional-walkthroughs
  {"band-end"
   (+ common
      #("listen to ami about her boat"
        "hear the sound from rin"
        "ask moss about the wood"
        "ask rin about the sliding"
        "ask moss about the paper band"
        "choose the band with ami"
        "match the ends with rin"
        "fit the strip with moss"
        "take paper band"
        "band the boat with moss"
        "what is the plan"
        "show the banded boat to ami"))
   "card-end"
   (+ common
      #("choose the card with ami"
        "compare the break with rin"
        "place the strip on the card with moss"
        "take drawing pencil"
        "draw the break with rin"
        "listen to ami about her boat"
        "hear the sound from rin"
        "ask moss about the wood"
        "ask rin about the sliding"
        "ask moss about the paper band"
        "what is on the card"
        "show the break card to ami"))})

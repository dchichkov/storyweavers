"A wet line changes Liv and Mo's plan on Leat Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "liv-aster-pocket-ruler")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      beni (v.fact "beni-saab")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      way (v.fact "kingfisher-way"))

(assert (= (ruler.one "owner") liv.id))
(assert (and (= (ruler.attribute "base") "wood")
             (ruler.allowed? "shift" liv.id)))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")
             (= (get beni.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (in way.id (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("liv-aster-pocket-ruler" "liv-aster" "mo-aster"
                     "beni-saab" "kingfisher-23-leat-road"
                     "leat-road" "kingfisher-way")
      sheet "wet-edge-sheet"
      stone "wet-edge-stone"
      tray "wet-edge-tray"
      clip "wet-edge-clip"
      line "wet-edge-line"
      strip "wet-edge-strip")

(defn sheet-place [w] (at-item w sheet))
(defn ruler-place [w] (at-item w ruler.id))
(defn strip-place [w] (at-item w strip))

(defn line-state [w]
  (cond
    (= (.get w.positions line) sheet)
      "A dark wet line is visible on the edge of the picture."
    (in "test-stone" w.story)
      "The little wet line was wiped away during the test."
    True
      "There is no wet line to see yet."))

(defn test-state [w]
  (cond
    (in "test-stone" w.story)
      "The dry strip picked up water from the stone. Beni's first guess was wind, but the test showed water on the stone."
    (in "shield" w.story)
      "The line stayed while you and Beni sheltered the stone. You haven't tested the stone with the strip yet."
    (in "slip" w.story)
      "Beni guessed that wind was moving the edge. Nobody has tested the stone yet."
    True
      "There hasn't been a test yet."))

(defn plan-state [w]
  (cond
    (in "clip-end" w.story)
      "The picture is in the clip, with its edge hanging free."
    (in "tray-end" w.story)
      "The picture is flat on the dry tray."
    (in "clip-place" w.story)
      "The picture is in the clip; Liv hasn't finished checking its edge."
    (in "tray-place" w.story)
      "The picture is on the tray; Liv hasn't finished checking its edge."
    (in "choose-clip" w.story)
      "Mo chose the clip. The picture hasn't moved yet."
    (in "choose-tray" w.story)
      "Mo chose the tray. The picture hasn't moved yet."
    (in "plan" w.story)
      "Mo is studying the dry tray and the clip. The picture hasn't moved."
    True
      "Mo hasn't chosen a place for the picture."))

(setv story-type
  (connected-story
    "Mo's Line on the Stone" road.id
    "A picture flips against Mo's knee on Leat Road. Its blue edge is coming loose, and Mo catches it just before it reaches a damp patch by the curb. Liv has her small green ruler with her. Beni bends to help, but Mo calls, ‘Wait! I want the edge straight.’ A flat stone, a dry tray and a clip are close by."
    "Help Mo find out what is happening to the picture, then set it where they can work on its edge."
    {"tray-end" #("picture-on-tray" "Mo's picture rests flat on the dry tray.")
     "clip-end" #("picture-in-clip" "Mo's picture hangs in the clip with its edge free.")}
    #(
      (Beat "notice" "notice-picture" mo.id
        "Mo holds the picture up by two corners. A blue strip runs along one edge, but one end has lifted. ‘I made the strip straight,’ they say. ‘Now it won't stay where I want it.’ Liv offers a hand; Mo keeps hold of the picture. Beni looks from the moving corner to the open street and suggests a flat place to work."
        "Mo wants the blue edge straight."
        :pattern "call ?thing over")

      (Beat "slip" "try-stone" beni.id
        "Beni says, ‘It's the wind. This stone will hold it still.’ He asks Mo to lay the picture down, and they do. The corner stops moving, but a dark line appears along the edge touching the stone. Mo leans close. ‘That wasn't there!’ Beni lifts his hands away. The picture remains on the stone, and the line is there to inspect."
        "Beni's first attempt leaves the picture on the stone with a visible wet line."
        :after #("notice")
        :reveal #(#(sheet stone) #(line sheet))
        :pattern "watch ?thing try the stone")

      (Beat "glimpse" "trace-line" line
        "You bend close to the narrow dark line. It follows the part of the picture that touches the stone; it doesn't reach the other corners. Your finger comes away damp. Mo watches the drop shine on your finger. ‘So it isn't just a dark pencil line,’ they say. The mark is small, and the picture is already beginning to dry."
        "The brief line feels damp."
        :after #("slip")
        :pattern "trace ?thing with a finger")

      (Beat "shield" "shield-stone" beni.id
        "You and Beni hold your hands on the open side of the stone, making a shelter from the air. The corner of the picture stops flapping, but the dark line stays. Beni looks at it without moving the picture. ‘All right,’ he says in his low voice. ‘I saw the corner move and called it wind. That doesn't tell us what made the line.’"
        "Making a shelter for the picture does not remove the line."
        :after #("slip")
        :pattern "shield the stone with ?thing")

      (Beat "show-ruler" "show-ruler" liv.id
        "Liv draws her small green wooden ruler from her pocket and sets it on the dry tray. ‘We can compare the edge with this,’ she says. ‘It's mine, and I'll move it when we need it.’ Mo looks along its plain face. Beni keeps his hands away from the picture while you make room beside the stone for a better test."
        "Liv makes her ruler visible on the tray."
        :after #("slip")
        :reveal #(#(ruler.id tray))
        :pattern "ask ?thing to show her ruler")

      (Beat "test-stone" "test-stone" liv.id
        "Liv gives you a dry strip of paper. You lift the edge of the picture and press the strip against the stone. It comes away damp. As you lift the picture, you wipe away the little line with your thumb; it can no longer be checked. You leave the test strip on the stone. ‘Water,’ Beni says. ‘I should have checked before I chose that spot.’"
        "The strip picks up water; the brief line is gone."
        :after #("shield" "show-ruler")
        :reveal #(#(strip stone) #(line None))
        :pattern "test the stone with ?thing")

      (Beat "proof" "discuss-proof" beni.id
        "Beni holds up a finger. ‘The wind moved the corner. We saw that. But the dry strip took water from the stone, so the stone gave us another answer.’ He sounds pleased rather than cross with himself. Liv says the two things can happen at once. Mo looks at the stone, then at the dry tray, without reaching for either."
        "Beni separates the moving corner from the water test."
        :after #("test-stone")
        :pattern "discuss the test with ?thing")

      (Beat "plan" "plan-picture" mo.id
        "Mo points first to the tray and then to the clip beside it. ‘Flat, or hanging?’ they ask. The tray would support the whole picture while Liv compares its edge with her ruler. The clip would hold the top and leave the edge hanging free. Liv says either is worth trying. Mo wants you to help, but hasn't moved the picture."
        "Mo considers two places for the picture."
        :after #("test-stone")
        :pattern "plan the picture with ?thing")

      (Beat "choose-tray" "choose-tray" mo.id
        "‘Flat,’ Mo says. They spread their hands to show how they want the picture supported. Liv nods toward the dry tray and keeps her ruler there for the moment. Beni offers to stand back so you have room. Mo has chosen a place, but the picture is still on the stone; choosing hasn't carried it across the path."
        "Mo chooses the tray; the picture remains on the stone."
        :after #("plan") :group "picture-place"
        :pattern "choose the tray with ?thing")

      (Beat "tray-place" "place-tray" mo.id
        "With Mo holding one corner, you lift the picture clear of the stone and lay it flat on the dry tray. The blue edge faces upward, beside Liv's green ruler. Mo lets go slowly, watching the loose end instead of pressing it down. ‘I can see all of it now,’ they say. The stone is left with the damp test strip."
        "You and Mo move the picture onto the tray."
        :after #("choose-tray")
        :reveal #(#(sheet tray))
        :pattern "lay the picture flat with ?thing")

      (Beat "tray-measure" "measure-flat" liv.id
        "Liv picks up her ruler and holds its long edge beside the blue strip. She doesn't claim a number from its plain face. Instead, Mo looks along both edges and points to the lifted end. ‘There,’ they say. Liv shifts the ruler a little, and the difference is easy to see against the flat tray. The ruler stays in her hand."
        "Liv uses her ruler to compare the flat edge."
        :after #("tray-place")
        :reveal #(#(ruler.id liv.id))
        :pattern "compare the flat edge with ?thing")

      (Beat "tray-end" "finish-flat" mo.id
        "Mo presses the lifted blue end back against the picture with a careful fingertip. Liv sets her ruler beside it on the tray, not on top of the picture. ‘Can we leave it flat a little?’ Mo asks. Liv agrees. Beni steps around the wet stone, and Mo stays by the tray to watch the edge settle."
        "The picture and ruler remain visible on the tray."
        :after #("tray-measure")
        :reveal #(#(ruler.id tray))
        :pattern "finish the flat picture with ?thing")

      (Beat "choose-clip" "choose-clip" mo.id
        "‘Hanging,’ Mo says. They hold up two fingers like the jaws of the clip. ‘Then I can see the edge without putting my hand over it.’ Liv agrees to compare the edge once the picture is up. The picture is still on the stone, and Liv's ruler is still on the tray. Mo's choice has not moved either one."
        "Mo chooses the clip; the picture remains on the stone."
        :after #("plan") :group "picture-place"
        :pattern "choose the clip with ?thing")

      (Beat "clip-place" "place-clip" mo.id
        "You lift the picture from the stone with Mo's help. Mo opens the clip, and you slide the top of the picture into it. When they let go, the picture hangs with the blue edge free. A little air moves the bottom, but the clip holds. Mo steps back for a better view. The damp test strip remains on the stone."
        "You and Mo move the picture into the clip."
        :after #("choose-clip")
        :reveal #(#(sheet clip))
        :pattern "hang the picture with ?thing")

      (Beat "clip-measure" "measure-hanging" liv.id
        "Liv takes her ruler from the tray and holds it beside the hanging blue edge. Mo steadies the bottom corner with one finger. Against the straight wooden edge, the lifted end is plain to see. ‘A little to the left,’ Mo says. Liv moves the ruler, not the picture. She keeps it in her hand while Mo reaches for the blue strip."
        "Liv compares the hanging edge with her ruler."
        :after #("clip-place")
        :reveal #(#(ruler.id liv.id))
        :pattern "compare the hanging edge with ?thing")

      (Beat "clip-end" "finish-hanging" mo.id
        "Mo presses the lifted blue end into place, then lets the picture hang without holding the bottom. It moves a little in the air and stays in the clip. Liv keeps her ruler in her hand. ‘I can see both sides like this,’ Mo says, looking around the edge. Beni smiles and leaves them a clear view."
        "The picture remains in the clip; Liv holds her ruler."
        :after #("clip-measure")
        :pattern "finish the hanging picture with ?thing")

      (Beat "picture-story" "hear-picture" mo.id
        "Mo says the picture is for looking at, not for folding into a boat. ‘I made the blue part first,’ they explain, pointing along the edge in the air. ‘Then I made the rest fit beside it.’ They want the blue part to look straight when they show it to Liv. They smile at Beni's suggestion that it could be a very small sail."
        "Mo explains why the blue edge matters."
        :after #("notice")
        :pattern "hear the picture story from ?thing")

      (Beat "first-guess" "hear-guess" beni.id
        "‘I saw the corner move and thought the open air was the whole trouble,’ Beni says. ‘I work with wood, and I still made a quick guess about a piece of paper.’ He gives a short laugh. ‘A moving corner can tell you something about air. It can't tell you on its own whether a stone is dry.’"
        "Beni explains his first guess."
        :after #("slip")
        :pattern "hear the first guess from ?thing")

      (Beat "ruler-story" "hear-ruler" liv.id
        "Liv says she brought her pocket ruler because Mo wanted a straight edge for the picture. The little ruler is green, made of wood and easy for her to hold. ‘I can compare one edge with another even when I don't need a number,’ she says. She smiles at Mo. ‘You were right to ask us to look closely.’"
        "Liv explains how she uses her own ruler."
        :after #("show-ruler")
        :pattern "hear the ruler story from ?thing")

      (Beat "strip-check" "check-strip" strip
        "You touch the test strip where it rests on the stone. The part pressed against the surface is damp; the end you held is drier. Beni points to the difference. ‘That is the part we put down,’ he says. The strip doesn't tell you how long the stone has been wet, but it gives you something to compare with your dry fingers."
        "The test strip retains a damp patch."
        :after #("test-stone")
        :pattern "check the ends of ?thing")

      (Beat "two-places" "hear-places" mo.id
        "Mo says the two places make the picture look different. ‘On the tray I can see it all at once. In the clip I can see behind the edge too.’ They liked having a choice instead of having someone press the blue strip down for them. Liv listens without naming a better answer, and Beni makes the shape of a clip with his fingers."
        "Mo explains what they noticed about the two places."
        :after #("plan")
        :pattern "hear about the places from ?thing")

      (Beat "stone-feel" "feel-stone" stone
        "The flat stone feels cool beneath your fingertips. Its broad top has room for a sheet of paper, though its color alone doesn't tell you whether the surface is dry. Beni crouches beside you and studies the edge nearest the curb. Mo keeps their attention on the picture rather than accepting the stone as the only possible place to work."
        "The stone feels cool."
        :pattern "feel ?thing for coolness")
      )
    :rooms [road.id way.id home.id]
    :closed [home.id]
    :cast {liv.id road.id mo.id road.id beni.id road.id}
    :props {ruler.id liv.id sheet mo.id stone road.id tray road.id
            clip road.id line None strip None}
    :local {
      sheet (Entity "feature" "the picture" #("picture" "sheet")
              "Mo's picture has a blue strip along one edge.")
      stone (Entity "feature" "the flat stone" #("stone")
              "A broad flat stone beside the curb.")
      tray (Entity "feature" "the dry tray" #("tray")
              "A flat tray with room for the picture and the ruler.")
      clip (Entity "feature" "the picture clip" #("clip")
              "A clip that can hold the top of the picture.")
      line (Entity "feature" "the wet line" #("wet line" "line")
              "A narrow dark line along part of the edge of the picture.")
      strip (Entity "feature" "the test strip" #("test strip" "strip")
              "A strip of paper used to test the stone.")}
    :fixtures [ruler.id sheet stone tray clip line strip]
    :open-holders {stone "on" tray "on" clip "in" sheet "on"}
    :aliases {liv.id #("liv") mo.id #("mo") beni.id #("beni")
              ruler.id #("ruler" "pocket ruler")}
    :answers {
      "where is the picture" sheet-place
      "where is livs ruler" ruler-place
      "where is the test strip" strip-place
      "where is the wet line" line-state
      "what did the test show" test-state
      "what is mos plan" plan-state}
    :village v))

(setv beginning
  #("call mo over"
    "where is the picture"
    "watch beni try the stone"
    "where is the picture"
    "where is the wet line"))

(setv common
  (+ beginning
     #("shield the stone with beni"
       "where is livs ruler"
       "ask liv to show her ruler"
       "where is livs ruler"
       "test the stone with liv"
       "where is the wet line"
       "where is the test strip"
       "what did the test show"
       "plan the picture with mo")))

(setv flat-route
  #("choose the tray with mo"
    "what is mos plan"
    "where is the picture"
    "lay the picture flat with mo"
    "where is the picture"
    "where is livs ruler"
    "compare the flat edge with liv"
    "where is livs ruler"
    "finish the flat picture with mo"))

(setv hanging-route
  #("choose the clip with mo"
    "what is mos plan"
    "where is the picture"
    "hang the picture with mo"
    "where is the picture"
    "where is livs ruler"
    "compare the hanging edge with liv"
    "where is livs ruler"
    "finish the hanging picture with mo"))

(setv walkthroughs
  {"tray-end" (+ common flat-route)
   "clip-end" (+ common hanging-route)})

(setv longer-common
  (+ beginning
     #("trace the wet line with a finger"
       "hear the first guess from beni"
       "hear the picture story from mo"
       "feel stone for coolness"
       "shield the stone with beni"
       "where is livs ruler"
       "ask liv to show her ruler"
       "where is livs ruler"
       "hear the ruler story from liv"
       "test the stone with liv"
       "where is the wet line"
       "check the ends of test strip"
       "discuss the test with beni"
       "plan the picture with mo"
       "hear about the places from mo")))

(setv optional-walkthroughs
  {"tray-end" (+ longer-common flat-route)
   "clip-end" (+ longer-common hanging-route)})

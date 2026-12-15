"Two Red Shapes on Fern Road."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "cress-print-room-drying-cord-location-marker")
      print-room (v.fact "cress-print-room")
      cord (v.fact "cress-print-room-drying-cord")
      road (v.fact "fern-road")
      miles (v.fact "miles-knox")
      ewan (v.fact "ewan-knox")
      high "cress-sight-high-stand"
      low "cress-sight-low-rest"
      front "cress-sight-front-rest"
      test "cress-sight-test-rest"
      side "cress-sight-side-rest"
      screen "cress-sight-screen"
      sheet "cress-sight-sheet")

(assert (= (marker.attribute "base") "wood"))
(assert (and (= (marker.one "owner") print-room.id)
             (= (marker.one "kept-at") cord.id)))
(assert (marker.allowed? "shift" miles.id))
(assert (and (= (get cord.fields "access") "staff")
             (= (get print-room.fields "access") "staff")))
(assert (and (= (road.attribute "access") "open")
             (= (get miles.fields "pronouns") "he")
             (= (get ewan.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("cress-print-room-drying-cord-location-marker"
                     "cress-print-room" "cress-print-room-drying-cord"
                     "fern-road" "miles-knox" "ewan-knox"))

(defn marker-place [w]
  (at-item w marker.id))

(defn screen-place [w]
  (at-item w screen))

(defn sheet-place [w]
  (at-item w sheet))

(defn front-view [w]
  (cond
    (in "move-low" w.story)
      "From the front, the red oval is whole on the low rest."
    (in "move-aside" w.story)
      "From the front, the rail of the high stand hides one edge of the red oval. The screen no longer divides it."
    (in "return-screen" w.story)
      "From the front, the screen divides the red oval into two visible red shapes."
    (in "test-screen" w.story)
      "From the front, the red oval is whole while the screen is on the test rest."
    True
      "From the front, the screen divides the red oval into two visible red shapes."))

(defn side-view [w]
  (cond
    (in "move-low" w.story)
      "From the side, the rail of the low rest hides much of the marker."
    (in "move-aside" w.story)
      "From the side, the whole red oval and the stand behind it are visible."
    (in "return-screen" w.story)
      "From the side, the marker looks like one red oval."
    (in "test-screen" w.story)
      "From the side, the screen on the test rest hides the marker."
    True
      "From the side, the marker looks like one red oval."))

(defn ewan-thought [w]
  (cond
    (in "side-first" w.story)
      "Ewan first thought he saw two red tags. From the side he found that the two shapes belonged to one marker."
    True
      "Ewan thinks the two red shapes might be two tags. He has not checked from the side yet."))

(defn miles-plan [w]
  (cond
    (in "move-low" w.story)
      "Miles moved the print room's marker to the low rest himself."
    (in "choose-low" w.story)
      "Miles agreed to move the marker to the low rest; he has not moved it yet."
    (in "move-aside" w.story)
      "Miles left the marker on the high stand while you moved the screen."
    (in "choose-screen" w.story)
      "Miles agreed to leave the marker on the high stand while you move the screen."
    (in "offer" w.story)
      "Miles has offered to move the marker himself, or leave it where it is while you move the screen."
    True
      "Miles has not yet settled on a new position for the marker."))

(setv story-type
  (connected-story
    "Miles and the Two Red Shapes"
    road.id
    "‘There are two of them!’ Ewan says. On Fern Road, two red shapes show on either side of a narrow screen. Miles stands by a small outdoor stand, looking confused. He brought the Drying Cord location marker out from the print room for a short look; he thought he had brought only one. Ewan has a sheet in his hand, and the breeze keeps lifting its corners."
    "Find out what the two red shapes are, then help Miles and Ewan choose how to show the marker."
    {"low-end" #("marker-on-low-rest" "The marker remains on the low rest, whole from the front.")
     "screen-end" #("marker-on-high-stand" "The marker remains on the high stand, with Ewan's sheet on the low rest.")}
    #(
      (Beat "try-front" "try-front" miles.id
        "Miles bends to line up the two red shapes by eye. ‘If I can see the edges, I can tell you what I've done.’ You try with him, but the screen cuts across the middle and neither of you can see both edges at once. He stops with his hand short of the stand. Ewan says, ‘I still think there are two.’"
        "The first attempt from the front failed to show the whole marker."
        :pattern "line up the red shapes with ?thing")

      (Beat "side-first" "side-first" ewan.id
        "You ask Ewan to step to the side with you. The two shapes come together into one small red oval. He takes off his glasses, puts them on again, and laughs. ‘One! I was so sure.’ From here the screen is beside the oval rather than across its middle. Miles stays at the front until Ewan calls him over."
        "Ewan found one marker by looking from the side."
        :after #("try-front") :pattern "compare the side view with ?thing")

      (Beat "source" "source" miles.id
        "Miles turns the little stand toward the light without moving the marker. ‘It belongs to the print room,’ he says softly. ‘I brought it from the Drying Cord shelf for this look outside. I'll take it back when we're done.’ The red wood has a gray edge, and its face is plain. Ewan peers at the edge. ‘No secret second tag, then.’"
        "Miles identified the print room's wooden marker."
        :after #("side-first") :pattern "ask ?thing about the marker")

      (Beat "test-screen" "test-screen" screen
        "You slide the narrow screen from the front rest to the test rest. Its wooden foot makes a small scrape. From the front, the red oval comes into view in one piece. Ewan grins and begins to say, ‘There, that's better,’ but Miles is already walking around the stand. The marker itself has not moved."
        "The screen moved to the test rest; the marker stayed on the high stand."
        :after #("source") :reveal #(#(screen test))
        :pattern "slide ?thing to the test rest")

      (Beat "front-test" "front-test" ewan.id
        "Ewan stands in front of the stand and draws an oval in the air with one finger. ‘That's the whole thing now. I can see the gray edge as well.’ He holds up his sheet as if to show where he wants it, then lowers it again. Miles calls from the side, ‘Before we settle on that, come and see this.’"
        "Ewan saw the whole marker from the front at the test position."
        :after #("test-screen") :pattern "check the front view with ?thing")

      (Beat "side-test" "side-test" miles.id
        "From Miles's place at the side, the screen now hides the red oval completely. He points to the foot of the screen on the test rest. ‘I can see what you did, but I can't see the marker at all from here.’ Ewan comes around and gives a little sigh. ‘I called it better too soon. It's better for one of us.’"
        "The test position made the marker disappear from the side."
        :after #("front-test") :pattern "check the side view with ?thing")

      (Beat "return-screen" "return-screen" screen
        "You slide the screen back onto the front rest. The small scrape comes again, and the two red shapes return from the front. From the side the oval is whole. Ewan follows the change without trying to count the shapes this time. Miles says, ‘Now we know what that move does. We don't have to leave it there.’"
        "The screen returned to the front rest."
        :after #("side-test") :reveal #(#(screen front))
        :pattern "return ?thing to the front rest")

      (Beat "offer" "offer" miles.id
        "Miles points to a low rest. ‘I can move the marker there. The front view will be whole, though its rail gets in the way from the side.’ Ewan points instead to the side rest for the screen. ‘Or move that, leave the marker high, and my sheet can go below it.’ Miles nods. Neither has moved anything yet."
        "Miles and Ewan offered two different arrangements."
        :after #("return-screen") :pattern "weigh the two arrangements with ?thing")

      (Beat "choose-low" "choose-low" miles.id
        "You choose the low rest. Miles looks at it from the front, then gives a quick nod. ‘A whole oval for anyone standing here. I'll move it.’ Ewan holds his sheet against his chest and steps back to give Miles room. The marker is still on the high stand; the screen is still on the front rest."
        "Miles agreed to move the marker to the low rest."
        :after #("offer") :group "cress-sight-choice"
        :pattern "choose the low rest with ?thing")

      (Beat "move-low" "move-low" miles.id
        "Miles lifts the actual wooden marker from the high stand and settles it on the low rest. Its rounded edge makes a soft knock against the wood. He takes his hand away. From the front, the red oval is whole and clear; the narrow screen is now above it. Ewan lowers his sheet and comes closer to look."
        "Miles moved the marker from the high stand to the low rest."
        :after #("choose-low") :reveal #(#(marker.id low))
        :pattern "ask ?thing to move the marker low")

      (Beat "low-front" "low-front" ewan.id
        "You and Ewan stand at the front again. He runs a finger around an oval in the air, this time without a break. ‘One red marker, and I can see both ends.’ The gray trim is easy to pick out against the low rest. He holds his sheet at his side rather than setting it over the marker."
        "Ewan checked the whole oval from the front."
        :after #("move-low") :pattern "study the low front view with ?thing")

      (Beat "low-side" "low-side" ewan.id
        "Ewan goes around to the side. The rail of the low rest hides much of the marker from him. He crouches, then stands again. ‘Not much red from here. But the front view is the one we wanted.’ He glances at the high stand, now empty, and asks Miles whether he can keep holding the sheet for a little longer."
        "Ewan found that the low rail hides much of the marker from the side."
        :after #("low-front") :pattern "study the low side view with ?thing")

      (Beat "low-end" "low-end" miles.id
        "Miles joins Ewan at the front. ‘That's the shape I brought out,’ he says and smiles at the single oval. Ewan holds his sheet up beside him, leaving the low rest clear around the marker. The screen stands above them on its front rest. For this look, Miles leaves the marker low, where the front view shows its full shape."
        "The marker remains on the low rest."
        :after #("low-side") :pattern "finish the low view with ?thing")

      (Beat "choose-screen" "choose-screen" ewan.id
        "You choose Ewan's idea. He points to the side rest for the screen and holds his sheet out for Miles to see. ‘I'd like the sheet underneath, not over the red bit.’ Miles agrees to leave the marker on the high stand. Nothing has moved yet; the screen is still on the front rest, and Ewan still holds his sheet."
        "Ewan chose the side rest for the screen and the low rest for his sheet."
        :after #("offer") :group "cress-sight-choice"
        :pattern "choose the side rest with ?thing")

      (Beat "move-aside" "move-aside" screen
        "You lift the screen by its wooden foot and set it on the side rest. The red no longer appears as two shapes from the front, though the rail of the high stand hides one edge. Ewan walks around the side and finds the whole oval there. With the screen out of the middle, he can also see the stand behind the marker."
        "The screen moved to the side rest; the marker stayed high."
        :after #("choose-screen") :reveal #(#(screen side))
        :pattern "shift ?thing to the side rest")

      (Beat "place-sheet" "place-sheet" ewan.id
        "Ewan lays his sheet on the low rest, below the marker. The breeze lifts one corner until he smooths it against the wood. ‘Now I can show this and still see the red from over here.’ Miles watches from the side. The sheet stays on the low rest; Ewan has not put it over the marker."
        "Ewan placed his sheet on the low rest."
        :after #("move-aside") :reveal #(#(sheet low))
        :pattern "invite ?thing to place the sheet")

      (Beat "high-side" "high-side" ewan.id
        "At the side, Ewan points first to the whole red oval and then to the stand behind it. ‘I can tell where it is now, not just what shape it is.’ From the front, the rail still takes a little piece out of the view. Ewan tries both places once more and keeps his sheet where it is."
        "Ewan checked the whole marker and its stand from the side."
        :after #("place-sheet") :pattern "study the high side view with ?thing")

      (Beat "screen-end" "screen-end" miles.id
        "Miles looks from the partly hidden front edge to the clear side view. ‘That will do for our look,’ he says. Ewan stands beside his sheet, pleased to have it below rather than in front of the marker. The screen stays on the side rest, and the red marker remains high. Miles touches neither as he steps back."
        "The marker remains high and the sheet remains low."
        :after #("high-side") :pattern "finish the high view with ?thing")

      (Beat "ask-cord" "ask-cord" miles.id
        "Miles rubs a little dust from his cuff. ‘The marker is kept at the Drying Cord in the print room. The shelf there is high. I brought the marker out for this look; the cord itself is still inside.’ He smiles at Ewan. ‘A small plain thing can give us quite a lot to look at, can't it?’"
        "Miles described where the marker is kept."
        :after #("source") :pattern "ask ?thing about the drying cord")

      (Beat "ask-mistake" "ask-mistake" ewan.id
        "‘I saw two red bits and called them two tags,’ Ewan says. He holds up two fingers, then brings them together. ‘I didn't see the middle until we went around the side. I thought I was counting things, but I was counting the bits I could see.’ He grins at Miles. ‘You were right to bring just one.’"
        "Ewan described his earlier mistake."
        :after #("side-first") :pattern "ask ?thing about his first guess")

      (Beat "ask-wood" "ask-wood" miles.id
        "Miles describes the marker with his hands rather than reaching for it. ‘Small, light wood, red on the face, gray around the edge. Both sides are plain.’ He makes an oval with his fingers. ‘There's no letter or picture to turn the right way up. The shape and color are what we have to work with.’"
        "Miles described the material and plain faces of the marker."
        :after #("source") :pattern "ask ?thing about the wood")
    )
    :rooms [road.id]
    :cast {miles.id road.id ewan.id road.id}
    :props {marker.id high
            high road.id low road.id front road.id test road.id side road.id
            screen front sheet ewan.id}
    :local {
      high (Entity "feature" "high stand" #("high stand" "stand")
        "A small outdoor stand with a high place for the marker and a narrow rail.")
      low (Entity "feature" "low rest" #("low rest")
        "A low wooden rest with a rail at its side.")
      front (Entity "feature" "front rest" #("front rest")
        "A wooden rest near the front of the stand.")
      test (Entity "feature" "test rest" #("test rest")
        "A wooden rest a little to one side of the front rest.")
      side (Entity "feature" "side rest" #("side rest")
        "A wooden rest beside the stand.")
      screen (Entity "feature" "narrow screen" #("screen" "narrow screen")
        "A narrow screen with a wooden foot.")
      sheet (Entity "feature" "Ewan's sheet" #("sheet")
        "A light sheet with corners that lift in the breeze.")}
    :fixtures [marker.id high low front test side screen sheet]
    :open-holders {high "on" low "on" front "on" test "on" side "on"}
    :aliases {miles.id #("miles") ewan.id #("ewan")
              marker.id #("marker" "drying cord marker")}
    :answers {
      "where is the drying cord location marker" marker-place
      "where is the screen" screen-place
      "where is ewans sheet" sheet-place
      "what is visible from the front" front-view
      "what is visible from the side" side-view
      "what did ewan think" ewan-thought
      "what has miles agreed" miles-plan}
    :village v))

(setv common
  #("line up the red shapes with miles"
    "compare the side view with ewan"
    "ask miles about the marker"
    "where is the drying cord location marker"
    "where is the screen"
    "what is visible from the front"
    "what is visible from the side"
    "slide screen to the test rest"
    "where is the drying cord location marker"
    "where is the screen"
    "what is visible from the front"
    "what is visible from the side"
    "check the front view with ewan"
    "check the side view with miles"
    "where is the screen"
    "return screen to the front rest"
    "where is the screen"
    "what is visible from the front"
    "what is visible from the side"
    "weigh the two arrangements with miles"))

(setv low-route
  #("choose the low rest with miles"
    "what has miles agreed"
    "where is the drying cord location marker"
    "ask miles to move the marker low"
    "where is the drying cord location marker"
    "what is visible from the front"
    "what is visible from the side"
    "study the low front view with ewan"
    "study the low side view with ewan"
    "finish the low view with miles"))

(setv screen-route
  #("choose the side rest with ewan"
    "what has miles agreed"
    "where is the screen"
    "shift screen to the side rest"
    "where is the screen"
    "what is visible from the front"
    "what is visible from the side"
    "where is ewans sheet"
    "invite ewan to place the sheet"
    "where is ewans sheet"
    "study the high side view with ewan"
    "finish the high view with miles"))

(setv walkthroughs
  {"low-end" (+ common low-route)
   "screen-end" (+ common screen-route)})

(setv optional-walkthroughs
  {"low-end" (+ common
                #("ask miles about the drying cord"
                  "ask ewan about his first guess"
                  "ask miles about the wood")
                low-route)
   "screen-end" (+ common
                   #("ask miles about the drying cord"
                     "ask ewan about his first guess"
                     "ask miles about the wood")
                   screen-route)})

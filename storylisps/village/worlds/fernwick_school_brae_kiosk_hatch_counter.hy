"A paper star and a little room at the kiosk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hatch (v.fact "school-brae-kiosk-hatch-counter")
      lane (v.fact "cress-lane")
      kiosk (v.fact "school-brae-kiosk")
      ava (v.fact "ava-watt")
      joan (v.fact "joan-fox"))

(assert (and (= (get hatch.fields "setting") "inside")
             (= (hatch.attribute "cover") "full")))
(assert (= (hatch.one "street") lane.id))
(assert (and (= (hatch.one "building") kiosk.id)
             (kiosk.allowed? "manage" ava.id)))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")
             (< (get ava.fields "age") (get joan.fields "age"))))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("school-brae-kiosk-hatch-counter" "cress-lane"
                     "school-brae-kiosk" "ava-watt" "joan-fox")
      crate "star-shelter-crate"
      patch "star-shelter-patch"
      tray "star-shelter-tray"
      star "star-shelter-star"
      ledge "star-shelter-ledge"
      counter "star-shelter-counter"
      end "star-shelter-counter-end"
      box "star-shelter-box"
      lid "star-shelter-lid"
      cloth "star-shelter-cloth"
      hook "star-shelter-hook")

(defn star-place [w]
  (at-item w star))

(defn crate-place [w]
  (at-item w crate))

(defn cover-state [w]
  (cond
    (in "close-box" w.story)
      "The lid is on the box. The paper star is inside, out of sight."
    (in "place-star" w.story)
      "The star is in the box, but the lid is still off."
    (in "choose-box" w.story)
      "Joan chose the box, but the star is not in it yet."
    (in "shelter" w.story)
      "The box is open and its lid is off."
    True
      "The box and lid have not been brought out yet."))

(defn shelter-state [w]
  (if (in "shelter" w.story)
    "Ava and Joan went inside to the covered Hatch Counter."
    "Ava and Joan are still outside on Cress Lane."))

(defn correction-state [w]
  (cond
    (in "correct-joan" w.story)
      "Ava noticed that folding the star would bend its narrow points. Joan heard her and left it flat."
    (in "slip" w.story)
      "Joan saw the star slip and thought a fold might hold it. Ava has not yet explained what she noticed."
    True
      "Ava has not yet needed to correct Joan about the star."))

(defn plan-state [w]
  (cond
    (in "box-end" w.story)
      "The closed box is at the far end of the counter, with the star inside."
    (in "move-box" w.story)
      "The closed box is at the far end of the counter."
    (in "close-box" w.story)
      "The star is in the closed box; the box has not been moved to the far end."
    (in "place-star" w.story)
      "The star is in the open box; the lid is still off."
    (in "choose-box" w.story)
      "Joan chose the box. The star is still on the tray."
    (in "open-end" w.story)
      "The star is visible on its tray at the far end of the counter."
    (in "slide-tray" w.story)
      "The tray and its visible star are at the far end of the counter."
    (in "choose-tray" w.story)
      "Joan chose the tray. It has not yet been slid to the far end."
    (in "discuss" w.story)
      "Joan has two ideas: leave the star on its tray or close it in a box."
    True
      "Joan has not yet chosen where the star will rest inside."))

(setv story-type
 (connected-story
  "Joan's Star and Ava's Small Correction"
  lane.id
  "A drop lands in the middle of Joan's paper star. Then rain taps all along Cress Lane. Joan holds a tray flat, and Ava is beside her at the kiosk. A crate stands in their way; both want to get under cover, but the narrow points of the star catch on everything. Ava looks from the crate to the door. ‘Could you give us a hand?’"
  "Make room for Ava and Joan, save the paper star, and help Joan settle it under cover."
  {"open-end" #("star-on-tray" "The star stays visible on its tray at the far end of the counter.")
   "box-end" #("star-in-box" "The star stays inside the closed box at the far end of the counter.")}
  #(
    (Beat "call" "call-ava" ava.id
     "Ava catches a drop on her sleeve and looks up. ‘That came quickly. I can let us into the kiosk, but Joan needs both hands for her tray.’ Joan gives the star a worried look. Its thin points are painted yellow, and one is close to the edge. Ava nods toward the crate. ‘Could you move that first? I don't want her to have to turn sideways.’"
     "Ava asked for a clear way to the kiosk."
     :pattern "call to ?thing")

    (Beat "shift-crate" "shift-crate" crate
     "You take hold of the empty crate and shift it onto a clear patch beside the path. Its wooden bottom scrapes over the paving. There is room at the kiosk door now, and the crate is still close enough for Ava to find later. ‘That's better,’ she says. Joan starts forward with her tray held level, taking a careful step around the patch."
     "The crate moved onto the patch."
     :after #("call")
     :reveal #(#(crate patch))
     :pattern "shift ?thing aside")

    (Beat "slip" "watch-slip" joan.id
     "Joan's sleeve catches the tray as she steps forward. The tray tips, and the paper star slides onto the low ledge beside the door. Rain has reached the outer edge of the ledge, though the star itself is still on the dry part. ‘I'll fold it in half,’ Joan says. She reaches toward a long yellow point, thinking a smaller shape will be easier to carry."
     "The star slipped onto the ledge; Joan suggested a fold."
     :after #("shift-crate")
     :reveal #(#(star ledge))
     :pattern "watch the tray with ?thing")

    (Beat "correct-joan" "hear-correction" ava.id
     "‘Wait,’ Ava says softly. ‘Those points are narrow. A fold across them would bend them.’ Joan stops with her hand above the paper. She looks closely and gives a short laugh. ‘I was watching the rain, not the points. You're right.’ Ava asks you to lift the star flat, with a hand under the middle, while Joan steadies the tray."
     "Ava corrected Joan before she folded the star."
     :after #("slip")
     :pattern "hear ?thing out")

    (Beat "rescue-star" "rescue-star" star
     "You slide a hand under the middle of the paper star and lift it from the ledge. Its points wobble, but none needs to be folded. Joan holds the tray close, and you set the star flat on it again. A drop hits the part of the ledge it just left. ‘That was close,’ Joan says. Ava has a hand on the kiosk door."
     "The star moved from the ledge back onto the tray."
     :after #("correct-joan")
     :reveal #(#(star tray))
     :pattern "lift ?thing flat")

    (Beat "shelter" "shelter-together" ava.id
     "Ava leads Joan inside to the Hatch Counter, and you can follow. Joan sets the tray on the public counter, with the star still flat on it. Ava brings out a shallow box, its lid, and a cloth. Rain taps outside, but the tiled space is dry and fully covered. ‘We can both fit here,’ Ava says. ‘Now where would you like the star, Joan?’"
     "Ava and Joan moved inside, bringing the star and supplies."
     :after #("rescue-star")
     :reveal #(#(ava.id hatch.id) #(joan.id hatch.id)
               #(counter hatch.id) #(end hatch.id) #(tray counter)
               #(box hatch.id) #(lid hatch.id) #(cloth hatch.id)
               #(hook hatch.id))
     :pattern "follow ?thing inside")

    (Beat "discuss" "weigh-places" joan.id
     "Joan holds her hands apart over the counter. ‘I like seeing it on the tray. But if the box is big enough, a lid would keep things off the points.’ Ava looks at the shallow box and then at the far end of the counter. ‘Either can go there and leave room for us here.’ Joan asks you which way to try. Neither the tray nor the star moves yet."
     "Joan offered a visible tray or a covered box."
     :after #("shelter")
     :pattern "weigh the places with ?thing")

    (Beat "choose-tray" "choose-tray" joan.id
     "‘Let's leave it where we can see it,’ Joan says, when you suggest the tray. She likes the yellow points spread out, and she can tell at a glance if anything comes near them. Ava points to the far end of the counter, away from their hands. The tray is still where Joan first set it; choosing that end has not moved it."
     "Joan chose the tray without moving it."
     :after #("discuss") :group "star-place"
     :pattern "choose the tray with ?thing")

    (Beat "slide-tray" "slide-tray" tray
     "You slide the tray along the counter to its far end, keeping it level. The paper star travels with it, still flat and open to view. Joan watches a point pass your sleeve without catching. ‘There,’ she says, drawing her hands back. The nearer part of the counter is clear, and the two of them have space to stand together under cover."
     "The tray and star moved to the far end."
     :after #("choose-tray")
     :reveal #(#(tray end))
     :pattern "slide ?thing to the far end")

    (Beat "tray-test" "test-tray-space" ava.id
     "Ava stands beside Joan and puts her hand on the clear part of the counter, well away from the star. Joan has room to stand next to her without leaning over the tray. ‘I can see every point from here,’ Joan says. Ava smiles. ‘And I can see your hand before it gets near one.’ Neither of them touches the paper."
     "Ava and Joan tested the clear space beside the tray."
     :after #("slide-tray")
     :pattern "test the tray space with ?thing")

    (Beat "open-end" "finish-open" joan.id
     "Joan looks across at the yellow star. ‘I want it just like that for a little while,’ she says. The rain makes a soft sound beyond the door. Ava stays beside her, and the tray remains at the far end, its paper points visible. Joan can pick another place later; for now there is room for each woman and no need to fold the star."
     "Joan left the star visible on the tray."
     :after #("tray-test")
     :pattern "settle beside the tray with ?thing")

    (Beat "choose-box" "choose-box" joan.id
     "Joan considers your suggestion and taps the edge of the shallow box. ‘A lid, then. I can't see the star through it, but nothing will catch on those points while we wait.’ Ava holds the box steady so Joan can see its width. The star remains on the tray. Joan has chosen the box, not moved the paper or closed the lid."
     "Joan chose the box without moving the star."
     :after #("discuss") :group "star-place"
     :pattern "choose the box with ?thing")

    (Beat "place-star" "place-star" star
     "You lift the star by its middle, supporting the points, and lower it into the shallow box. It fits flat, with a little room all around. Joan leans close enough to see that no point is caught against the side. ‘That's a better fit than I thought,’ she says. The lid is still off, and the empty tray remains on the counter."
     "The star moved from the tray into the open box."
     :after #("choose-box")
     :reveal #(#(star box))
     :pattern "lay ?thing in the box")

    (Beat "close-box" "close-box" lid
     "You lower the lid onto the box without pressing on the paper. The star disappears beneath it. Joan puts a finger on the edge of the lid and finds it resting evenly. ‘I know it's there,’ she says, ‘even if I can't see it now.’ Ava keeps the box steady until your hands are clear. The closed box is still where Ava brought it."
     "The lid covered the box and hid the star."
     :after #("place-star")
     :reveal #(#(lid box))
     :pattern "lower ?thing onto the box")

    (Beat "move-box" "move-box" box
     "You lift the closed box and set it at the far end of the counter. The lid stays on, and the paper star travels inside. Joan moves the empty tray a little with her hand but leaves it on the counter. Ava stands beside her in the space you have made. The box is out of their way, and its lid is still easy to see."
     "The closed box and its star moved to the far end."
     :after #("close-box")
     :reveal #(#(box end))
     :pattern "carry ?thing to the far end")

    (Beat "box-end" "finish-box" joan.id
     "Joan rests her hands on the clear part of the counter. ‘I thought I'd have to fold it,’ she says, looking at the closed box. ‘I'm glad Ava saw those points.’ Ava gives her a quick smile. Rain continues outside, but both have room under cover. The lid stays on the box; Joan can open it when she wants to see the star again."
     "Joan left the star protected inside the closed box."
     :after #("move-box")
     :pattern "settle beside the box with ?thing")

    (Beat "joan-memory" "hear-joan-memory" joan.id
     "‘My sleeve caught the tray,’ Joan says. ‘I was so busy looking at the way ahead that I didn't notice where my arm was.’ She demonstrates with an empty hand, keeping it well away from the paper and the box. ‘The star slid rather than flew. I saw it stop on the ledge, and then I had my not very good idea about folding it.’"
     "Joan described the slip she saw."
     :after #("slip")
     :pattern "ask ?thing about her sleeve")

    (Beat "ava-memory" "hear-ava-memory" ava.id
     "Ava holds her thumb and finger a little way apart. ‘The points are thin here. I thought a fold might leave them bent, even after we opened the paper again.’ She says she noticed them when Joan reached for the star on the ledge. ‘Joan stopped as soon as I spoke. That gave us a chance to lift it flat instead.’"
     "Ava explained what she noticed about the points."
     :after #("correct-joan")
     :pattern "ask ?thing about the points")

    (Beat "counter-feel" "feel-counter" counter
     "You pass your hand over a clear part of the counter. The surface is dry and smooth, with room for a tray or a shallow box. From here you can hear the rain without feeling it on your hands. Joan says the wide space is what made her think of setting the star down rather than trying to hold it through the whole wait."
     "You felt the dry public counter."
     :after #("shelter")
     :pattern "feel the surface of ?thing")

    (Beat "hang-cloth" "hang-cloth" cloth
     "You dry your damp hands on the cloth and hang it on the hook. A few drops darken the cloth, but none falls near the paper. Ava touches her own sleeve and smiles. ‘I should have brought that out before we came in.’ The cloth hangs where it can dry, instead of taking up space on the counter beside Joan and Ava."
     "The cloth moved to the hook after you dried your hands."
     :after #("shelter")
     :reveal #(#(cloth hook))
     :pattern "dry your hands on ?thing")

    (Beat "shelter-talk" "hear-shelter-talk" joan.id
     "‘I nearly stopped outside to deal with the paper,’ Joan says. ‘Then Ava helped me remember we could come in together.’ She glances toward the door, listening to the rain on the other side. ‘I don't need a seat. I only wanted enough room not to stand in someone's way.’ Ava says the clear counter makes that easier for her too."
     "Joan explained why she wanted room inside."
     :after #("shelter")
     :pattern "ask ?thing about waiting inside")
   )
  :rooms [lane.id hatch.id kiosk.id]
  :cast {ava.id lane.id joan.id lane.id}
  :props {crate lane.id patch lane.id tray joan.id star tray ledge lane.id
          counter None end None box None lid None cloth None hook None}
  :local {
    crate (Entity "feature" "the empty crate" #("crate")
           "An empty wooden crate, light enough to shift.")
    patch (Entity "feature" "the clear patch" #("patch")
           "A clear patch beside the public path.")
    tray (Entity "feature" "the flat tray" #("tray")
          "A flat tray wide enough for the paper star.")
    star (Entity "feature" "the paper star" #("star")
          "A thin paper star with long yellow points.")
    ledge (Entity "feature" "the low ledge" #("ledge")
           "A low ledge beside the kiosk door.")
    counter (Entity "feature" "the public counter" #("counter")
             "The public counter at the Hatch Counter, under full cover.")
    end (Entity "feature" "the far end" #("far end")
         "The far end of the public counter, away from the nearer standing space.")
    box (Entity "feature" "the shallow box" #("box")
         "A shallow box wide enough for the star to lie flat.")
    lid (Entity "feature" "the box lid" #("lid")
         "A lid that fits the shallow box.")
    cloth (Entity "feature" "the dry cloth" #("cloth")
           "A cloth for drying damp hands.")
    hook (Entity "feature" "the cloth hook" #("hook")
          "A hook with room for the cloth.")}
  :fixtures [crate patch tray star ledge counter end box lid cloth hook]
  :open-holders {patch "on" tray "on" ledge "on" counter "on"
                 end "on" box "in" hook "on"}
  :holder-covers {box lid}
  :aliases {ava.id #("ava") joan.id #("joan")}
  :answers {"where is the star" star-place
            "where is the crate" crate-place
            "is the box covered" cover-state
            "who is under cover" shelter-state
            "what did ava notice" correction-state
            "what is the plan" plan-state}
  :village v))

(setv common
 #("call to ava"
   "shift crate aside"
   "watch the tray with joan"
   "hear ava out"
   "lift star flat"
   "follow ava inside"
   "go to school brae kiosk"
   "go to hatch counter"
   "weigh the places with joan"))

(setv tray-route
 #("choose the tray with joan"
   "slide tray to the far end"
   "test the tray space with ava"
   "settle beside the tray with joan"))

(setv box-route
 #("choose the box with joan"
   "lay star in the box"
   "lower lid onto the box"
   "carry box to the far end"
   "settle beside the box with joan"))

(setv walkthroughs
 {"open-end" (+ common tray-route)
  "box-end" (+ common box-route)})

(setv optional-walkthroughs
 {"open-end"
  (+ common
     #("ask joan about her sleeve"
       "ask ava about the points"
       "feel the surface of counter"
       "dry your hands on cloth"
       "ask joan about waiting inside")
     tray-route)
  "box-end"
  (+ common
     #("ask joan about her sleeve"
       "ask ava about the points"
       "feel the surface of counter"
       "dry your hands on cloth"
       "ask joan about waiting inside")
     box-route)})

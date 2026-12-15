"Two errands at the edge of the Dust Porch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "pear-tree-kiln-dust-porch-location-marker")
      kiln (v.fact "pear-tree-kiln")
      porch (v.fact "pear-tree-kiln-dust-porch")
      street (v.fact "church-spinney")
      hamid (v.fact "hamid-reed")
      tari (v.fact "tari-okoro")
      porch-access (get porch.fields "access")
      kiln-access (get kiln.fields "access")
      hamid-pronouns (get hamid.fields "pronouns")
      tari-pronouns (get tari.fields "pronouns")
      shelf "dust-errand-high-shelf"
      counter "dust-errand-counter"
      screen "dust-errand-screen"
      crate "dust-errand-crate"
      slip "dust-errand-slip"
      tray "dust-errand-tray")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "shape") "oval")))
(assert (and (= (marker.one "owner") kiln.id)
             (= (marker.one "kept-at") porch.id)
             (marker.allowed? "shift" hamid.id)
             (marker.allowed? "lend" hamid.id)))
(assert (and (= porch-access "public")
             (= (get porch.fields "setting") "outside")
             (= (get (get porch.slots "shelf") "height") "high")))
(assert (and (= kiln-access "staff")
             (in tari.id (kiln.targets "workers"))
             (= (tari.one "works-at") kiln.id)))
(assert (and (= hamid-pronouns "he")
             (= tari-pronouns "she")
             (in "dove-street" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("pear-tree-kiln-dust-porch-location-marker"
                     "pear-tree-kiln" "pear-tree-kiln-dust-porch"
                     "church-spinney" "hamid-reed" "tari-okoro"
                     "dove-street"))

(defn marker-place [w]
  (at-item w marker.id))

(defn slip-place [w]
  (at-item w slip))

(defn screen-place [w]
  (at-item w screen))

(defn view-state [w]
  (cond
    (in "set-marker" w.story)
    "The screen is on the crate, and the plain green marker is on the porch counter."
    (in "brace-screen" w.story)
    "The screen is on the crate. Hamid has not yet set the marker on the counter."
    (in "sight-test" w.story)
    "Hamid found that the screen blocks the view of the porch counter from the bend."
    True
    "The screen stands at the porch edge. Nobody has tested the view from the bend yet."))

(defn deadline-state [w]
  (cond
    (in "slip-end" w.story)
    "The slip reached the collection tray before the bell. The marker is still on its high shelf."
    (in "marker-end" w.story)
    "The marker is on the counter. The bell came before the slip reached the collection tray."
    (in "wait-signal" w.story)
    "The slip is on the collection tray, and the bell has sounded."
    (in "deliver-slip" w.story)
    "The slip is on the collection tray. The bell has not sounded yet."
    (in "choose-marker" w.story)
    "You chose to make the marker visible first. The bell has not sounded yet."
    (in "choose-slip" w.story)
    "You chose to carry the slip first. The bell has not sounded yet."
    (in "weigh-time" w.story)
    "There is time for one errand before the bell, but the two routes will not both fit."
    True
    "Tari is waiting to see whether the slip can be freed."))

(defn mistake-state [w]
  (if (in "sight-test" w.story)
    "Tari set the screen at the porch edge to keep the slip from blowing away. Hamid's test showed that it also hid the counter from the bend."
    "Tari set the screen at the porch edge to keep the slip from blowing away. Its effect on the view has not yet been tested."))

(setv story-type
  (connected-story
    "The Screen at Hamid's Porch"
    street.id
    "A sheet of paper flies from under Tari's hand and catches beneath a wooden screen at the edge of the Dust Porch. ‘Oh, no. That has to reach Dove Street before the bell,’ she says. Hamid is looking toward the bend in Church Spinney, where someone is due to come looking for the porch. The kiln door is shut; all three of you are outside."
    "Free the slip, test the view, and decide which errand can reach its place before the bell."
    {"marker-end" #("marker-visible" "The green marker is visible on the counter. The collection slip waits at the porch.")
     "slip-end" #("slip-delivered" "The collection slip is on the tray in Dove Street. The marker remains on its high shelf.")}
    #(
      (Beat "free-slip" "free-slip" tari.id
        "Tari holds the screen steady while you ease the paper from beneath its lower edge. A corner has a sharp crease, but the writing is still there. You set it on the porch counter and press the fold flat with your palm. ‘I thought the screen would keep it from blowing away,’ Tari says. ‘I didn't mean to catch it.’"
        "The visitor freed the slip and set it on the counter."
        :reveal #(#(slip counter))
        :pattern "free the slip with ?thing")

      (Beat "read-slip" "read-slip" tari.id
        "Tari turns the slip so you can read it. It asks for a parcel of finished tiles to be collected tomorrow; the collection tray for notes like this is on Dove Street. The person who collects the tiles will lift the tray at the bell this afternoon. ‘The tiles can wait,’ she says, ‘but I want the note in that tray before it goes.’"
        "Tari explained where the slip must go and when."
        :after #("free-slip")
        :pattern "read the slip with ?thing")

      (Beat "sight-test" "sight-test" hamid.id
        "Hamid walks a few paces toward the bend and calls back softly. ‘I can see the post, Tari, but not the counter.’ From beside him you see the screen fill the gap. Tari had thought it was low enough to leave the counter in view. She steps around it and gives a short laugh. ‘I was looking from the wrong side.’"
        "Hamid's test showed that the screen hides the counter from the bend."
        :pattern "test the view with ?thing")

      (Beat "weigh-time" "weigh-time" tari.id
        "Tari points along Church Spinney toward Dove Street. The collection tray is beyond the bend, and the walk there and back takes time. Hamid wants to bring the porch marker down so a visitor coming from that bend can spot it at the counter. The bell is close. ‘One first,’ Tari says. ‘Tell us which. The other will have to wait.’"
        "Tari and Hamid asked the visitor to choose which errand comes first."
        :after #("read-slip" "sight-test")
        :pattern "weigh the errands with ?thing")

      (Beat "choose-marker" "choose-marker" hamid.id
        "You choose the porch marker. Hamid nods toward the screen. ‘Then help me clear that view, and I'll bring the marker down.’ Tari rests a finger on the folded slip. She wants it collected today, but she understands that the walk to the tray will not fit before the bell as well. The screen, slip, and marker have not moved."
        "The visitor chose the marker errand; nothing moved at the choice."
        :after #("weigh-time") :group "errand-choice"
        :pattern "choose the marker with ?thing")

      (Beat "brace-screen" "brace-screen" hamid.id
        "You take the near edge of the wooden screen while Hamid takes the far edge. Together you lift it clear of the counter and lean it on the crate beside the porch. The wood gives a dry clack. From the bend there is now a clear line to the counter. Tari keeps her hand on the slip as the screen passes."
        "The screen was moved from the porch edge onto the crate."
        :after #("choose-marker")
        :reveal #(#(screen crate))
        :pattern "shift the screen with ?thing")

      (Beat "fetch-marker" "fetch-marker" hamid.id
        "Hamid reaches into the covered high shelf at the porch and brings down the small oval marker. Its wood is green with gray trim; both faces are plain. He holds it in his own hand and turns it toward Tari. ‘No arrow on this one,’ he says. ‘I'll set it where it can be seen, and we can give the visitor directions too.’"
        "Hamid brought the kiln's marker down from the high shelf."
        :after #("brace-screen")
        :reveal #(#(marker.id hamid.id))
        :pattern "ask ?thing to bring down the marker")

      (Beat "set-marker" "set-marker" hamid.id
        "Hamid sets the marker on the public counter, green face up, a little way from the folded slip. The light catches its round edge without a shine. You can see it from the path now that the screen is on the crate. He keeps his hand beside it for a moment, then steps away so you can try the view yourself."
        "Hamid placed the marker on the porch counter."
        :after #("fetch-marker")
        :reveal #(#(marker.id counter))
        :pattern "ask ?thing to set the marker")

      (Beat "check-marker" "check-marker" tari.id
        "Tari walks with you to the bend. The green oval is small, but it shows against the counter, and the screen no longer covers it. ‘I can tell someone where to look,’ she says. She does not say that the plain marker points the way by itself. A bell begins to sound farther along the street; she turns her head toward Dove Street."
        "Tari checked the view of the marker from the bend and heard the bell."
        :after #("set-marker")
        :pattern "check the green shape with ?thing")

      (Beat "marker-end" "marker-end" hamid.id
        "The last bell grows quiet. Hamid looks at the slip on the counter, then along the road. ‘The tray will have gone,’ he says. Tari folds the creased corner back into place. ‘I'll take the note for the next collection. I wanted it to go today, but I do know where it is.’ Hamid leaves the green marker in view."
        "The bell passed with the marker visible and the slip still at the porch."
        :after #("check-marker")
        :pattern "finish the porch errand with ?thing")

      (Beat "choose-slip" "choose-slip" tari.id
        "You choose the collection slip. Tari lets out a breath and taps the address on the paper. ‘Dove Street, the tray by the road. Don't wait for me to come too.’ Hamid glances at the screen and the high shelf. He will stay here for now; the marker is still on the shelf, and the screen still stands at the porch edge."
        "The visitor chose the slip errand; nothing moved at the choice."
        :after #("weigh-time") :group "errand-choice"
        :pattern "choose the slip with ?thing")

      (Beat "hand-slip" "hand-slip" tari.id
        "Tari folds the slip once more along its old line and hands it to you. The paper is warm from her hand. ‘Please leave it on the tray, not underneath it. The person who collects the tiles lifts the notes together.’ You tuck it into your pack. Hamid moves out of your way on the path, but the screen stays where it is."
        "Tari gave the collection slip to the visitor."
        :after #("choose-slip")
        :reveal #(#(slip "pack"))
        :pattern "receive the slip from ?thing")

      (Beat "deliver-slip" "deliver-slip" tray
        "You reach the collection tray on Dove Street and take the folded slip from your pack. A few other notes lie flat beneath a light wooden strip. You slide Tari's slip beside them, on the tray and under the strip, with its folded edge showing. There is still time before the bell. The porch is out of sight around the bend."
        "The visitor delivered Tari's slip to the collection tray."
        :after #("hand-slip") :carry #(slip)
        :reveal #(#(slip tray))
        :pattern "deliver the slip at ?thing")

      (Beat "wait-signal" "wait-signal" tray
        "You wait beside the tray. The bell sounds from farther along the road, clear at first and then softer. The folded edge of Tari's slip is still visible beside the other notes. You do not need to follow the person who collects the tiles to know where you left it. You can go back and tell Tari that it reached the tray before the bell."
        "The visitor heard the bell after delivering the slip."
        :after #("deliver-slip")
        :pattern "hear the bell beside ?thing")

      (Beat "slip-end" "slip-end" tari.id
        "You return around the bend and tell Tari where you left the slip. ‘On the tray, under the strip?’ she asks. When you nod, she smiles. Hamid points toward the screen: it still hides the counter from the bend, and the marker is still up on the shelf. ‘I'll deal with that now,’ he says, reaching for the screen."
        "The slip reached the tray; the marker and screen still wait for Hamid."
        :after #("wait-signal")
        :pattern "finish the collection errand with ?thing")

      (Beat "fold-detail" "fold-detail" tari.id
        "Tari shows you the line where she folded the paper earlier. ‘I wrote the collection day on the inside. It isn't a ticket for the tiles themselves; it's a note asking the person who collects the tiles to come tomorrow.’ She rubs a dusty finger against her thumb. ‘I was trying to keep the writing clean when I set that screen down.’"
        "Tari explained the folded collection note."
        :pattern "ask ?thing about the fold")

      (Beat "bend-detail" "bend-detail" hamid.id
        "Hamid holds his hand at the height of the counter and looks toward the bend. ‘From here the gap seems wide,’ he says. ‘From there, the screen and the post are in a line.’ He likes to show a place to people rather than call directions from a doorway. The small change in where you stand makes him smile."
        "Hamid described why the view from the bend surprised him."
        :after #("sight-test")
        :pattern "ask ?thing about the bend")

      (Beat "marker-detail" "marker-detail" hamid.id
        "‘The marker belongs to the kiln,’ Hamid says. ‘I can shift it. The shelf is high and covered, so I keep it there until it's wanted.’ He holds his hands apart to show its small size. ‘It's plain on both sides. I wouldn't ask anyone to read a name or an arrow that isn't there.’"
        "Hamid described the marker and his permission to shift it."
        :after #("weigh-time")
        :pattern "ask ?thing about the plain marker")

      (Beat "bell-detail" "bell-detail" tari.id
        "‘The person who collects the tiles uses the bell as a time to lift the notes,’ Tari says. ‘The tiles aren't leaving this afternoon. I only wanted the request to go with today's notes, so the person who collects the tiles could plan for tomorrow.’ She makes a little square with her fingers. ‘A folded scrap can cause a lot of running when I leave it late.’"
        "Tari explained the bell and the next day's tiles."
        :after #("read-slip")
        :pattern "ask ?thing about the bell")

      (Beat "screen-detail" "screen-detail" tari.id
        "Tari runs a finger along the edge of the wooden screen. ‘I put it there to keep the paper still, and then the paper slipped under it anyway.’ She grins at the crease she remembers. ‘I was so busy watching one corner that I didn't step back and see the whole thing. Hamid saw what I missed from the bend.’"
        "Tari described how she came to place the screen."
        :after #("sight-test")
        :pattern "ask ?thing about the screen")

      (Beat "road-detail" "road-detail" hamid.id
        "Hamid points down the paved street. ‘Dove Street joins Church Spinney past the bend. The collection tray is there, not at the kiln door.’ He pauses to let a passerby move between you and the post. ‘A few paces makes a difference to the view; the whole walk to the tray takes rather more than that.’"
        "Hamid described the road to the collection tray."
        :after #("weigh-time")
        :pattern "ask ?thing about the road")
      )
    :rooms [street.id "dove-street" porch.id kiln.id]
    :closed [kiln.id]
    :cast {hamid.id street.id tari.id street.id}
    :props {marker.id shelf
            shelf street.id
            counter street.id
            screen street.id
            crate street.id
            slip screen
            tray "dove-street"}
    :local
    {shelf (Entity "feature" "the high shelf" #("shelf")
             "A covered high shelf at the edge of the Dust Porch.")
     counter (Entity "feature" "the porch counter" #("counter")
               "The public counter stands at the porch edge.")
     screen (Entity "feature" "the wooden screen" #("screen")
              "A wooden screen with a broad, plain face.")
     crate (Entity "feature" "the wooden crate" #("crate")
             "A low wooden crate beside the porch.")
     slip (Entity "item" "the collection slip" #("slip")
            "A small folded paper note for the person who collects the tiles.")
     tray (Entity "feature" "the collection tray" #("tray")
            "A tray with a light wooden strip across its notes.")}
    :fixtures [marker.id shelf counter screen crate slip tray]
    :open-holders {counter "on" crate "on" tray "on"}
    :aliases {hamid.id #("hamid") tari.id #("tari")
              marker.id #("marker")}
    :details {street.id "Church Spinney is paved. The Dust Porch opens off the street, and the road bends toward Dove Street."
              porch.id "The Dust Porch is outside, with a stone ground and a public counter at its street edge."
              kiln.id "The brick kiln is a staff workshop."
              hamid.id "Hamid Reed speaks softly and wears wire glasses."
              tari.id "Tari Okoro has a quick smile and a dusty finger."}
    :answers {"where is the marker" marker-place
              "where is the slip" slip-place
              "where is the screen" screen-place
              "what can be seen from the bend" view-state
              "what happened to the errands" deadline-state
              "what was the mistake" mistake-state}
    :village v))

(setv common
  #("ask tari about the fold"
    "where is the slip"
    "free the slip with tari"
    "where is the slip"
    "read the slip with tari"
    "test the view with hamid"
    "what was the mistake"
    "weigh the errands with tari"
    "what happened to the errands"))

(setv marker-route
  #("choose the marker with hamid"
    "where is the screen"
    "shift the screen with hamid"
    "where is the screen"
    "where is the marker"
    "ask hamid to bring down the marker"
    "where is the marker"
    "ask hamid to set the marker"
    "where is the marker"
    "what can be seen from the bend"
    "check the green shape with tari"
    "finish the porch errand with hamid"))

(setv slip-route
  #("choose the slip with tari"
    "where is the slip"
    "receive the slip from tari"
    "where is the slip"
    "go to dove street"
    "deliver the slip at collection tray"
    "where is the slip"
    "hear the bell beside collection tray"
    "go to church spinney"
    "finish the collection errand with tari"))

(setv walkthroughs
  {"marker-end" (+ common marker-route)
   "slip-end" (+ common slip-route)})

(setv optional-walkthroughs
  {"marker-end"
   (+ common #("ask hamid about the bend"
               "ask hamid about the plain marker"
               "ask tari about the bell"
               "ask tari about the screen"
               "ask hamid about the road")
      marker-route)
   "slip-end"
   (+ common #("ask tari about the screen"
               "ask hamid about the road"
               "ask tari about the bell")
      slip-route)})

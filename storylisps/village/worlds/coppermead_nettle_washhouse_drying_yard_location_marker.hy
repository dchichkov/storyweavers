"Jay finds the white line behind the green marker."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "nettle-washhouse-drying-yard-location-marker")
      washhouse (v.fact "nettle-washhouse")
      yard (v.fact "nettle-washhouse-drying-yard")
      street (v.fact "nettle-end")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      display "jay-line-display"
      screen "jay-line-screen"
      first-rest "jay-line-first-rest"
      side-rest "jay-line-side-rest"
      paper "jay-line-paper"
      shelf "jay-line-keeper-shelf"
      counter "jay-line-counter")

(assert (and (= (marker.attribute "base") "wood")
             (= (marker.attribute "face") "plain")
             (= (marker.attribute "mark") "none")))
(assert (and (= (marker.one "owner") washhouse.id)
             (= (marker.one "kept-at") yard.id)
             (marker.allowed? "shift" mika.id)))
(assert (and (= (get yard.fields "access") "public")
             (= (get yard.fields "setting") "outside")
             (= (yard.one "street") street.id)))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (< (get jay.fields "age") (get mika.fields "age"))
             (in jay.id (mika.targets "child"))))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("nettle-washhouse-drying-yard-location-marker"
                     "nettle-washhouse" "nettle-washhouse-drying-yard"
                     "nettle-end" "mika-north" "jay-north"))

(defn screen-place [w]
  (at-item w screen))

(defn marker-place [w]
  (cond
    (= (.get w.positions marker.id) shelf)
      "Mika has returned the marker to the high keeper shelf in the yard. It is out of ordinary sight."
    (= (.get w.positions marker.id) counter)
      "The marker is on the public counter in the yard, where its plain face can be seen."
    (= (.get w.positions marker.id) mika.id)
      "Mika has the marker. They are carrying it to the yard."
    True (at-item w marker.id)))

(defn line-state [w]
  (cond
    (.get w.story "compare")
      "Mika first thought the white line was on the marker. After the screen moved, they saw the white paper behind it."
    (.get w.story "check-view")
      "Jay has checked the open view: the white paper is behind the marker, not a mark on its face."
    (.get w.story "slide-screen")
      "The screen has moved aside, but Jay has not yet checked the open view."
    (.get w.story "jay-challenge")
      "Jay thinks the white line comes from behind the marker. The screen still hides part of the view."
    True
      "Mika thinks the bright white line is on the marker. Jay wants another look."))

(defn choice-state [w]
  (cond
    (.get w.story "shelf-place")
      "Mika chose the keeper shelf and has returned the marker there."
    (.get w.story "counter-place")
      "Mika chose the public counter and has placed the marker there."
    (.get w.story "shelf-choice")
      "Mika chose the keeper shelf. The choice itself did not move the marker."
    (.get w.story "counter-choice")
      "Mika chose the public counter. The choice itself did not move the marker."
    True "Mika has not chosen where to leave the marker."))

(defn jay-state [w]
  (cond
    (.get w.story "check-view")
      "Jay showed that the white paper was behind the marker. They wanted the whole shape to be visible before anyone decided."
    (.get w.story "jay-challenge")
      "Jay said the line might be behind the marker and asked for a wider view."
    (.get w.story "listen-jay")
      "Jay noticed that the white line seemed to continue beyond the green edge."
    True "Jay is watching the bright line and wants Mika to look again."))

(defn view-state [w]
  (cond
    (.get w.story "shelf-place")
      "The marker is on the high keeper shelf, out of ordinary sight. The screen is still beside the display on Nettle End."
    (.get w.story "counter-place")
      "The marker is on the yard counter, with its plain face visible. The screen is still beside the display on Nettle End."
    (.get w.story "shelf-carry")
      "Mika is carrying the marker. A person holding it keeps it out of ordinary inspection."
    (.get w.story "counter-carry")
      "Mika is carrying the marker. A person holding it keeps it out of ordinary inspection."
    (.get w.story "slide-screen")
      "The screen is aside. The green oval and the separate white paper can be seen at the display."
    True
      "The screen leaves only a narrow view of the marker and the white paper behind it."))

(setv story-type
  (connected-story
    "Jay and the White Line"
    street.id
    "A white line gleams across a green oval, and Mika says, ‘Oh! Has the marker been marked?’ On Nettle End, they have set the Drying Yard marker on a small display in front of a sheet of white paper. A screen leaves a narrow view. Jay bends to look. ‘I don't think that's on it,’ they say. Mika wants to return the marker; Jay wants a better look first."
    "Help Jay and Mika open the view, then decide where Mika will leave the marker."
    {"shelf-end" #("marker-on-shelf"
                    "The marker rests out of sight on its keeper shelf. Jay's open view has changed Mika's mind.")
     "counter-end" #("marker-on-counter"
                      "The marker rests in view on the yard counter. Jay's open view has changed Mika's mind.")}
    #(
      (Beat "listen-jay" "listen-jay" jay.id
        "Jay points, keeping their finger clear of the display. ‘See the white bit at the edge? It goes on past the green.’ Mika bends down, but the screen is in the way. ‘I saw a line across the face,’ they say quietly. Jay shakes their head. ‘I saw a line. I didn't say where it was.’"
        "Jay noticed white beyond the green edge."
        :pattern "listen to ?thing about the flash")

      (Beat "hear-mika" "hear-mika" mika.id
        "Mika looks through the narrow opening again. ‘I thought someone had drawn on it. The marker was plain when I brought it out.’ They have set it here while looking at the yard entrance. ‘I don't want to put it away with a mark I haven't understood.’ Jay looks from the screen to the white paper and waits."
        "Mika explained their first thought."
        :after #("listen-jay") :pattern "hear ?thing explain the line")

      (Beat "jay-challenge" "jay-challenge" jay.id
        "‘That paper is behind it,’ Jay says. ‘The opening makes the two look like one thing.’ Mika starts to answer, then stops. From their place the white really did seem to cross the green. ‘Can we open the view without moving the marker?’ Jay asks. Mika agrees and points to the empty side rest of the screen."
        "Jay proposed opening the view without moving the marker."
        :after #("hear-mika") :pattern "consider the edge with ?thing")

      (Beat "slide-screen" "slide-screen" screen
        "You lift the screen from its first rest and set it on the side rest. The narrow opening no longer cuts across the display. A whole green oval appears, with white paper standing behind and to one side. Mika leans forward. Jay gives a quick smile but leaves the next look to you and Mika."
        "The screen moved to the side rest."
        :after #("jay-challenge") :reveal #(#(screen side-rest))
        :pattern "slide ?thing aside")

      (Beat "check-view" "check-view" jay.id
        "Jay points to the white paper, then traces the air around the round edge of the marker. ‘There. The white goes behind it, not over it.’ From this wider place the plain green face is clear. Mika steps to Jay's side and sees the gap between paper and wood. ‘I was looking through too small an opening,’ they say."
        "Jay checked the wider view and showed the separate paper."
        :after #("slide-screen") :pattern "check the wider view with ?thing")

      (Beat "compare" "compare-view" mika.id
        "Mika looks from the empty first rest to the screen at the side. ‘From over there I was sure it was a stripe. From here I can see the paper.’ They give Jay a quick smile. ‘You were right to ask.’ Mika wants the marker back in the yard, but pauses over whether to leave it in sight."
        "Mika compared the two views and accepted Jay's correction."
        :after #("check-view") :pattern "compare the two views with ?thing")

      (Beat "jay-first" "recall-edge" jay.id
        "‘I wasn't sure at first,’ Jay says. ‘I just saw a little white beyond the edge, and I wanted to know where the rest went.’ They hold two fingers apart to show how little of the display the opening let them see. ‘It was like looking through a gap in a door. You can miss the next bit.’"
        "Jay described their first small clue."
        :after #("listen-jay") :pattern "ask ?thing about the first clue")

      (Beat "mika-purpose" "recall-purpose" mika.id
        "Mika says they brought the marker out from its place in the yard to look at it near the entrance. ‘I wanted to see it against something light. I didn't expect the paper to become part of the picture.’ They laugh softly. ‘I thought I was making it easier for myself, not making a puzzle for Jay.’"
        "Mika explained why the marker came outside."
        :after #("hear-mika") :pattern "ask ?thing why the marker came out")

      (Beat "jay-height" "recall-height" jay.id
        "Jay bends their knees, then stands up again. ‘Down here I noticed the white at the side. Mika was taller, and the opening gave them another bit to look at.’ They don't claim that being short always helps. ‘I still needed the screen moved. I couldn't see the whole face through that gap either.’"
        "Jay described the difference in their first viewpoints."
        :after #("jay-challenge") :pattern "ask ?thing about looking low")

      (Beat "mika-plain" "recall-plain" mika.id
        "‘It's a small green wooden tag,’ Mika says. ‘Both sides were plain when I brought it out. I remembered that, so the white surprised me.’ They rub a thumb against their own palm, not against the marker. ‘A bright bit seen from one place isn't enough to tell me what happened to the wood.’"
        "Mika remembered the plain sides of the marker."
        :after #("hear-mika") :pattern "ask ?thing about the plain sides")

      (Beat "jay-rest" "recall-rest" jay.id
        "Jay points out the two rests. ‘The first one held the screen in front. The other was there so we could move it to the side without laying it on the ground.’ They smile. ‘I liked that we could change one thing and then look again. We didn't have to guess what the marker would look like.’"
        "Jay explained the two rests."
        :after #("jay-challenge") :pattern "ask ?thing about the rests")

      (Beat "mika-shift" "recall-shift" mika.id
        "Mika says they handle the washhouse marker and can shift it. ‘When Jay asked for a wider view, I agreed to the screen moving instead. That left the marker where it was for the check.’ They glance at Jay. ‘You gave me a chance to see the difference without asking me to change two things at once.’"
        "Mika explained the screen shift."
        :after #("slide-screen") :pattern "ask ?thing about shifting")

      (Beat "jay-paper" "recall-paper" jay.id
        "‘The paper was the surprising bit,’ Jay says. ‘White beside green looked like white on green through the narrow opening.’ They draw a small oval in the air and leave a space beside it. ‘Once we could see the edge, there was room for both things to be different things.’ Mika nods at Jay's drawing."
        "Jay described what the open view showed."
        :after #("check-view") :pattern "ask ?thing about the white paper")

      (Beat "shelf-choice" "choose-shelf" mika.id
        "Mika looks toward the yard. ‘I'd like it back on its high shelf. We know what we saw, and I can bring it down another time.’ Jay nods, though they would like to look at it a little longer. The marker remains on the display. Mika waits for you to clear a way before carrying it."
        "Mika chose the shelf; the marker has not moved."
        :after #("compare") :group "marker-destination"
        :pattern "suggest the shelf to ?thing")

      (Beat "shelf-carry" "carry-to-shelf" mika.id
        "Mika lifts the marker from the display and carries it toward the Drying Yard. The white paper stays behind, and the empty display no longer has a green oval in front of it. ‘I'll meet you by the counter,’ they say. Jay stays on Nettle End beside the screen, looking at the space it used to cover."
        "Mika took the marker to the yard."
        :after #("shelf-choice")
        :reveal #(#(marker.id mika.id) #(mika.id yard.id))
        :pattern "send the marker to the yard with ?thing")

      (Beat "shelf-place" "return-to-shelf" mika.id
        "Mika reaches up and returns the marker to the high keeper shelf. The small oval disappears from the public view. They lower their hand and look at the empty counter. ‘There. I know it wasn't a white mark now.’ The paper and the screen remain on Nettle End; neither came to the yard with the marker."
        "Mika returned the marker to the keeper shelf."
        :after #("shelf-carry") :reveal #(#(marker.id shelf))
        :pattern "ask ?thing to return the marker to the shelf")

      (Beat "shelf-end" "finish-shelf" mika.id
        "Mika stands by the empty counter, listening to Jay call from outside. ‘Can we try the screen again another day?’ Mika smiles. ‘Yes. And next time I'll look around the side before I decide what I've seen.’ The marker stays on its shelf. For now, the only white line is on the paper back at the display."
        "The marker remains on the keeper shelf."
        :after #("shelf-place") :pattern "finish the shelf visit with ?thing")

      (Beat "counter-choice" "choose-counter" mika.id
        "Mika looks toward the yard. ‘Let's leave it on the public counter for a while. Jay can see the whole shape there.’ Jay grins. ‘And the paper won't be behind it.’ The marker is still on the display; agreeing on the counter has not carried it anywhere. Mika waits for a clear way to the yard."
        "Mika chose the counter; the marker has not moved."
        :after #("compare") :group "marker-destination"
        :pattern "suggest the counter to ?thing")

      (Beat "counter-carry" "carry-to-counter" mika.id
        "Mika lifts the marker from the display and carries it toward the Drying Yard. The white paper stays behind, and the empty display no longer has a green oval in front of it. ‘Come and see it on the counter,’ they say. Jay stays on Nettle End for a moment, looking at the screen on its side rest."
        "Mika took the marker to the yard."
        :after #("counter-choice")
        :reveal #(#(marker.id mika.id) #(mika.id yard.id))
        :pattern "walk the marker to the yard with ?thing")

      (Beat "counter-place" "set-on-counter" mika.id
        "Mika sets the marker on the public counter, plain face up. Soft light falls across the green wood, and its rounded edge is clear against the counter. There is no white paper behind it here. Mika steps back to make room for you. ‘That's the shape I brought out,’ they say, with a small laugh, no longer worried."
        "Mika placed the marker on the public counter."
        :after #("counter-carry") :reveal #(#(marker.id counter))
        :pattern "ask ?thing to set the marker on the counter")

      (Beat "counter-end" "finish-counter" mika.id
        "Mika leaves the marker on the counter for Jay to see. From Nettle End comes Jay's voice: ‘Does it still have a stripe?’ ‘Not a bit,’ Mika calls back. They look at the clear green face once more, then make room beside the counter. The screen and the white paper remain at the street display."
        "The marker remains visible on the public counter."
        :after #("counter-place") :pattern "finish the counter visit with ?thing")
    )
    :rooms [street.id yard.id]
    :cast {mika.id street.id jay.id street.id}
    :props {marker.id display
            display street.id
            screen first-rest
            first-rest street.id
            side-rest street.id
            paper street.id
            shelf yard.id
            counter yard.id}
    :local {
      display (Entity "feature" "the marker display" #("display")
        "A small support for the marker on Nettle End.")
      screen (Entity "feature" "the narrow screen" #("screen")
        "A screen with a narrow opening. It can rest in front of the display or at its side.")
      first-rest (Entity "feature" "the first rest" #("first rest")
        "A rest in front of the display.")
      side-rest (Entity "feature" "the side rest" #("side rest")
        "An empty rest to one side of the display.")
      paper (Entity "feature" "the white paper" #("paper")
        "A sheet of white paper standing behind and to one side of the display.")
      shelf (Entity "feature" "the high keeper shelf" #("keeper shelf" "shelf")
        "A high shelf in the Drying Yard, kept for the marker.")
      counter (Entity "feature" "the yard counter" #("counter")
        "The public counter in the Drying Yard.")
    }
    :details {
      marker.id "A small, light green wooden marker with a round edge. Its face and back are plain."
      street.id "Nettle End is paved. The washhouse yard is nearby."
      yard.id "The outside Drying Yard has a firm stone ground, a public counter and a high keeper shelf."
    }
    :aliases {mika.id #("mika") jay.id #("jay") marker.id #("marker")}
    :fixtures [marker.id display screen first-rest side-rest paper shelf counter]
    :open-holders {display "on" first-rest "on" side-rest "on" counter "on"}
    :answers {
      "where is the screen" screen-place
      "where is the marker" marker-place
      "what did mika see" line-state
      "what did jay say" jay-state
      "where will the marker go" choice-state
      "what can be seen" view-state
    }
    :village v))

(setv common
  #("listen to jay about the flash"
    "hear mika explain the line"
    "consider the edge with jay"
    "where is the screen"
    "what did mika see"
    "slide screen aside"
    "where is the screen"
    "what did mika see"
    "check the wider view with jay"
    "compare the two views with mika"))

(setv walkthroughs
  {"shelf-end"
    (+ common
       #("where is the marker"
         "suggest the shelf to mika"
         "where is the marker"
         "send the marker to the yard with mika"
         "where is the marker"
         "go to drying yard"
         "ask mika to return the marker to the shelf"
         "where is the marker"
         "finish the shelf visit with mika"))
   "counter-end"
    (+ common
       #("where is the marker"
         "suggest the counter to mika"
         "where is the marker"
         "walk the marker to the yard with mika"
         "where is the marker"
         "go to drying yard"
         "ask mika to set the marker on the counter"
         "where is the marker"
         "finish the counter visit with mika"))})

(setv optional-walkthroughs
  {"counter-end"
    (+ common
       #("ask jay about the first clue"
         "ask mika why the marker came out"
         "ask jay about looking low"
         "ask mika about the plain sides"
         "ask jay about the rests"
         "ask mika about shifting"
         "ask jay about the white paper"
         "where is the marker"
         "suggest the counter to mika"
         "where is the marker"
         "walk the marker to the yard with mika"
         "where is the marker"
         "go to drying yard"
         "ask mika to set the marker on the counter"
         "where is the marker"
         "finish the counter visit with mika"))})

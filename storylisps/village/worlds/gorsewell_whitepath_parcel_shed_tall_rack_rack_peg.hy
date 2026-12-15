"Two endings and one gray peg on Whitepath."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "whitepath-parcel-shed-tall-rack-rack-peg")
      shed (v.fact "whitepath-parcel-shed")
      rack (v.fact "whitepath-parcel-shed-tall-rack")
      street (v.fact "whitepath")
      lane (v.fact "haw-lane")
      osman (v.fact "osman-yildiz")
      sena (v.fact "sena-yildiz"))

(assert (and (= (peg.attribute "base") "wood")
             (= (peg.one "owner") shed.id)
             (= (peg.one "kept-at") rack.id)
             (peg.allowed? "shift" osman.id)
             (peg.allowed? "lend" osman.id)))
(assert (and (= (get rack.fields "access") "staff")
             (= (rack.one "building") shed.id)))
(assert (and (= (get shed.fields "access") "staff")
             (in osman.id (shed.targets "stewards"))))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))
(assert (and (= (get osman.fields "pronouns") "he")
             (= (get sena.fields "pronouns") "she")
             (in osman.id (sena.targets "parent"))))

(setv entry-room street.id
      anchor-facts #("whitepath-parcel-shed-tall-rack-rack-peg"
                     "whitepath-parcel-shed-tall-rack"
                     "whitepath-parcel-shed"
                     "whitepath"
                     "haw-lane"
                     "osman-yildiz"
                     "sena-yildiz")
      frame "ending-flap-frame"
      flap "ending-flap-cloth"
      tray "ending-flap-tray"
      near-arm "ending-flap-near-arm"
      far-arm "ending-flap-far-arm"
      near-shelf "ending-flap-near-shelf"
      far-shelf "ending-flap-far-shelf"
      near-card "ending-flap-near-card"
      far-card "ending-flap-far-card")

(defn peg-place [w]
  (if (and (= (.get w.positions peg.id) tray)
           (= (.get w.positions flap) tray))
    "The peg is on the tray, but the cloth covers it."
    (at-item w peg.id)))

(defn flap-place [w]
  (at-item w flap))

(defn mistake-state [w]
  (cond
    (in "uncover" w.story)
    "Sena found that the cloth hid the peg. The cloth has since been lifted away."
    (in "discover" w.story)
    "Sena found that the cloth hides the peg on the tray."
    (in "fetch-peg" w.story)
    "Sena thought the cloth would help. The peg is under it, but she has not checked yet."
    (in "cover-tray" w.story)
    "Sena suggested covering the tray. No peg has been brought out yet."
    True
    "Sena has not yet suggested covering the tray."))

(defn choice-state [w]
  (cond
    (in "choose-sena" w.story)
    (if (in "hang-near" w.story)
      "You chose Sena's ending and moved the peg to the near arm."
      "You chose Sena's ending. The peg has not yet been moved to the near arm.")
    (in "choose-osman" w.story)
    (if (in "hang-far" w.story)
      "You chose Osman's ending and moved the peg to the far arm."
      "You chose Osman's ending. The peg has not yet been moved to the far arm.")
    True
    "Neither ending has been chosen."))

(defn card-state [w]
  (cond
    (in "show-near" w.story)
    "Sena's card is on the near shelf. Osman still has his card."
    (in "show-far" w.story)
    "Osman's card is on the far shelf. Sena still has her card."
    True
    "Neither card is on a shelf. Sena and Osman each hold one."))

(setv story-type
  (connected-story
    "Sena's Wind and Osman's Return"
    street.id
    "A cloth snaps across a little frame on Whitepath, and Sena catches its edge just before it covers her face. Osman laughs, then catches the other edge. They have made a story about a letter carried by the wind, but each wants to tell a different ending. Their audience is you. The two arms of the frame are ready for a choice, but the peg they meant to use is still inside the parcel shed."
    "Hear both endings, make the frame readable, and choose who tells the last part."
    {"sena-end" #("sena-tells" "Sena's ending stays on the near shelf, with the gray peg on the near arm.")
     "osman-end" #("osman-tells" "Osman's ending stays on the far shelf, with the gray peg on the far arm.")}
    #(
      (Beat "hear-sena" "hear-sena" sena.id
        "Sena holds the cloth away from her face and grins. ‘It was only meant to shade our little frame. Now it's trying to tell the story itself.’ She and Osman have made up a letter that blows away before anyone can read it. She wants the letter to come back. ‘A good ending can be a surprise without making people feel bad,’ she says."
        "Sena wants the letter to return."
        :pattern "hear the wind story from ?thing")

      (Beat "cover-tray" "cover-tray" flap
        "Sena points to the tray below the frame. ‘Lay the cloth there for now. It'll keep anything on the tray from blowing away.’ You fold the cloth onto it. The frame stops flapping, and Sena gives its two wooden arms a tap. Osman looks at the covered tray, then at the shed. ‘I know something we can use to mark a choice,’ he says."
        "The cloth now covers the tray."
        :after #("hear-sena")
        :reveal #(#(flap tray))
        :pattern "fold ?thing over the tray")

      (Beat "hear-osman" "hear-osman" osman.id
        "Osman speaks quietly, as if the wind might hear him. ‘My ending sends the letter farther than either of us can follow. We never learn who gets it.’ Sena makes a face. ‘That's not an ending. That's a door left open.’ Osman smiles. ‘Sometimes that's the part I like.’ He points to the far arm, beyond the frame's broad edge."
        "Osman wants the journey of the letter to remain unknown."
        :after #("cover-tray")
        :pattern "hear the other ending from ?thing")

      (Beat "fetch-peg" "fetch-peg" osman.id
        "Osman goes into the parcel shed and returns with a small gray wooden peg from the high shelf of the Tall Rack. He is allowed to shift and lend it. He slips it under the cloth onto the tray, as Sena suggested. ‘You may use it on the frame here,’ he says. ‘I'll take it back to the shed afterward.’"
        "Osman lent the peg and placed it under the cloth."
        :after #("hear-osman")
        :reveal #(#(peg.id tray))
        :pattern "ask ?thing to bring the peg")

      (Beat "discover" "discover" sena.id
        "Sena reaches toward the covered tray, then stops. ‘Where did it go?’ Osman lifts one edge of the cloth just enough for her to see the gray peg, then lets the edge fall again. Sena laughs at herself. ‘I thought the cover would keep it ready. I didn't think about seeing it.’ The peg is still hidden beneath the cloth."
        "Sena discovered that her cover hides the peg."
        :after #("fetch-peg")
        :pattern "show the covered tray to ?thing")

      (Beat "uncover" "uncover" flap
        "You lift the cloth from the tray and fold it over the frame instead. The small gray peg appears, plain against the tray. Sena leans over for a better look. ‘There you are.’ The cloth no longer hides the tray, though it still moves in the breeze. Osman steadies the frame with one hand while you look at the two arms."
        "The peg is visible on the uncovered tray."
        :after #("discover")
        :reveal #(#(flap frame))
        :pattern "lift ?thing from the tray")

      (Beat "compare" "compare" sena.id
        "Sena points to the near arm. ‘Put the peg there if you want my ending. I'll show you my card and tell it.’ Osman indicates the far arm, across the wide frame. ‘That one is mine.’ The arms are far enough apart that a peg on one cannot mark the other. Sena waits for your answer; the peg stays on the tray."
        "The two arms offer distinct choices."
        :after #("uncover")
        :pattern "compare the arms with ?thing")

      (Beat "choose-sena" "choose-sena" sena.id
        "‘I'd like to hear your ending,’ you tell Sena. She gives Osman a quick look, as if checking that he heard. ‘The near arm, then. You can move the peg yourself; Dad lent it for the frame.’ Osman takes his hand from the frame but keeps his card. The peg has not moved from the tray just because you spoke."
        "You chose Sena's ending without moving the peg."
        :after #("compare")
        :group "ending-choice"
        :pattern "choose the return with ?thing")

      (Beat "hang-near" "hang-near" peg.id
        "You pick up the gray peg from the tray and hang it on the near arm. Its round edge sits against the wood, and the far arm remains bare. Sena steps back so she can see the mark from the street. ‘That's mine,’ she says, not quite hiding how pleased she is. Osman nods toward the little shelf under the near arm."
        "The peg marks the near arm."
        :after #("choose-sena")
        :reveal #(#(peg.id near-arm))
        :pattern "hang ?thing on the near arm")

      (Beat "show-near" "show-near" sena.id
        "Sena takes her folded card from her hand and opens it on the near shelf. A drawing shows a letter caught against a boot, with a small hand reaching down. ‘I wasn't sure I could draw the wind,’ she says. ‘So I drew what it left behind.’ Osman bends to see the picture. His own card stays folded in his hand."
        "Sena placed her card on the near shelf."
        :after #("hang-near")
        :reveal #(#(near-card near-shelf))
        :pattern "invite ?thing to show the return")

      (Beat "read-near" "read-near" sena.id
        "Sena follows the picture with one finger. ‘The letter blows round the corner and lands at a child's feet. The child runs after the person who dropped it, but the person has already gone. So the child waits by the corner. At last the person comes back, looking for it.’ Sena pauses. ‘Now I get to say what happens next.’"
        "Sena began her chosen ending."
        :after #("show-near")
        :pattern "read the near card with ?thing")

      (Beat "sena-end" "sena-end" sena.id
        "‘The child gives the letter back,’ Sena says. ‘The person laughs and says, “I thought the wind wanted it more than I did.” Then they both go home.’ She shuts her mouth firmly, as if keeping another line from getting out. Osman gives her a small bow. ‘You got your return.’ The card and peg remain where they can be seen."
        "Sena told the return; her card and the peg remain visible."
        :after #("read-near")
        :pattern "finish the return with ?thing")

      (Beat "choose-osman" "choose-osman" osman.id
        "‘I'd like to hear your ending,’ you tell Osman. He glances at Sena, who presses her lips together for a moment and then gives him a little bow. ‘The far arm is his,’ she says. Osman reminds you that he lent the peg for use on the frame. Your answer has not moved it; it is still on the tray."
        "You chose Osman's ending without moving the peg."
        :after #("compare")
        :group "ending-choice"
        :pattern "choose the journey with ?thing")

      (Beat "hang-far" "hang-far" peg.id
        "You lift the peg from the tray and reach around the broad side of the frame. The far arm is farther away than it looked from the tray, but you can reach it from the other side. You hang the peg there. Its gray face catches the soft light. The near arm stays bare, and Osman gives a pleased little nod."
        "The peg marks the far arm."
        :after #("choose-osman")
        :reveal #(#(peg.id far-arm))
        :pattern "hang ?thing on the far arm")

      (Beat "show-far" "show-far" osman.id
        "Osman opens his card on the far shelf. There is a line of blue pencil, a small white shape, and a great deal of empty paper. Sena comes around the frame to see it. ‘That's the sea?’ she asks. ‘It could be,’ Osman says. ‘I couldn't see it from the corner either.’ Sena keeps her own card folded in her hand."
        "Osman placed his card on the far shelf."
        :after #("hang-far")
        :reveal #(#(far-card far-shelf))
        :pattern "invite ?thing to show the journey")

      (Beat "read-far" "read-far" osman.id
        "Osman rests one finger beside the white shape. ‘The letter goes over the wall, past the last house, and down to the water. A person sees it from a boat but cannot reach it. The letter keeps going.’ Sena leans closer. ‘Does it fall in?’ Osman lifts his finger. ‘You chose my ending. Let me finish it.’"
        "Osman began his chosen ending."
        :after #("show-far")
        :pattern "read the far card with ?thing")

      (Beat "osman-end" "osman-end" osman.id
        "‘The person in the boat watches until the letter is too far away to see,’ Osman says. ‘The wind carries it on. That's all the person knows.’ Sena waits, then laughs. ‘You really won't tell me.’ Osman shakes his head with a smile. ‘I can't see that far either.’ His card stays open, and the peg marks the far arm."
        "Osman told the journey; his card and the peg remain visible."
        :after #("read-far")
        :pattern "finish the journey with ?thing")

      (Beat "sena-detail" "sena-detail" sena.id
        "‘The person doesn't need to read the letter to the child,’ Sena says. ‘I like the child waiting even without knowing what's in it.’ She folds a corner of her sleeve between finger and thumb. ‘And I like the person coming back. If it were my letter, I'd want another chance to find it.’ She lets the sleeve fall again."
        "Sena explained why the return matters to her."
        :after #("compare")
        :pattern "ask ?thing about the waiting child")

      (Beat "osman-detail" "osman-detail" osman.id
        "Osman looks along Whitepath, where the road bends out of sight. ‘If I can't see a thing, I don't always need to make up an answer for it,’ he says. ‘But Sena is right that somebody might come back to look.’ He smiles at her. ‘We can both have our ideas. The person listening gets to choose which one we tell today.’"
        "Osman explained why he likes an unknown journey."
        :after #("compare")
        :pattern "ask ?thing about the bend")

      (Beat "sena-reach" "sena-reach" sena.id
        "Sena puts a hand beside the broad edge of the frame without touching either arm. ‘From the tray, I couldn't see the far side very well,’ she says. ‘You can walk around it instead of guessing where your hand will land.’ She steps aside to leave the way open. The small shelf below each arm faces outward."
        "Sena showed a way around the frame."
        :after #("compare")
        :pattern "ask ?thing about the far side")

      (Beat "osman-peg" "osman-peg" osman.id
        "‘The peg belongs to the shed,’ Osman says. ‘It usually stays on the Tall Rack's high shelf. I can shift it, and I've lent it for our frame today.’ He rubs a thumb against the edge of his card. ‘It's small and plain, but it makes a clear mark against the wood. I thought that would be better than my pointing.’"
        "Osman explained the peg's usual place and loan."
        :after #("fetch-peg")
        :pattern "ask ?thing about the gray peg")
      )
    :rooms [street.id lane.id shed.id rack.id]
    :closed [shed.id rack.id]
    :cast {osman.id street.id sena.id street.id}
    :props {peg.id rack.id
            frame street.id flap frame tray street.id
            near-arm street.id far-arm street.id
            near-shelf street.id far-shelf street.id
            near-card sena.id far-card osman.id}
    :local
    {frame (Entity "feature" "the story frame" #("frame")
              "A broad little wooden frame with an arm and a shelf on each side.")
     flap (Entity "feature" "the loose cloth" #("cloth" "flap")
             "A light cloth, loose enough to fold over the tray or the frame.")
     tray (Entity "feature" "the choice tray" #("tray")
             "A shallow tray beside the frame.")
     near-arm (Entity "feature" "the near arm" #("near arm")
                 "The arm for Sena's ending, on the near side of the frame.")
     far-arm (Entity "feature" "the far arm" #("far arm")
                "The arm for Osman's ending, on the far side of the frame.")
     near-shelf (Entity "feature" "the near shelf" #("near shelf")
                   "A small shelf below the near arm.")
     far-shelf (Entity "feature" "the far shelf" #("far shelf")
                  "A small shelf below the far arm.")
     near-card (Entity "feature" "the return card" #("return card")
                  "A drawing of a letter beside a boot and a hand reaching down.")
     far-card (Entity "feature" "the journey card" #("journey card")
                 "A blue line, a small white shape, and a great deal of empty paper.")}
    :fixtures [peg.id frame flap tray near-arm far-arm
               near-shelf far-shelf near-card far-card]
    :open-holders {frame "on" tray "on" near-arm "on" far-arm "on"
                   near-shelf "on" far-shelf "on"}
    :holder-covers {tray flap}
    :aliases {osman.id #("osman")
              sena.id #("sena")
              peg.id #("peg" "gray peg" "rack peg")}
    :details {street.id "Whitepath is paved and open, with the parcel shed beside it. A little story frame stands on the public path."
              lane.id "Haw Lane joins Whitepath."
              shed.id "The stone parcel shed has a wooden door and a wide window."
              rack.id "The Tall Rack is inside the parcel shed."
              osman.id "Osman speaks quietly and carries a folded card."
              sena.id "Sena holds a folded card and watches the cloth move."
              peg.id "A small, plain gray wooden peg with a round edge."}
    :answers {"where is the peg" peg-place
              "where is the cloth" flap-place
              "what did sena discover" mistake-state
              "which ending is chosen" choice-state
              "which card is showing" card-state}
    :village v))

(setv common #("hear the wind story from sena"
               "fold cloth over the tray"
               "hear the other ending from osman"
               "ask osman to bring the peg"
               "show the covered tray to sena"
               "lift cloth from the tray"
               "compare the arms with sena")
      sena-route #("choose the return with sena"
                   "hang peg on the near arm"
                   "invite sena to show the return"
                   "read the near card with sena"
                   "finish the return with sena")
      osman-route #("choose the journey with osman"
                    "hang peg on the far arm"
                    "invite osman to show the journey"
                    "read the far card with osman"
                    "finish the journey with osman")
      extra #("ask sena about the waiting child"
              "ask osman about the bend"
              "ask sena about the far side"
              "ask osman about the gray peg"))

(setv walkthroughs
  {"sena-end" (+ common sena-route)
   "osman-end" (+ common osman-route)}
  optional-walkthroughs
  {"sena-end" (+ common extra sena-route)
   "osman-end" (+ common extra osman-route)})

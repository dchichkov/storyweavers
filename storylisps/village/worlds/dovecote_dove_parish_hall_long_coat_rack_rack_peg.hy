"A gray line, a window, and Nell's promise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "dove-parish-hall-long-coat-rack-rack-peg")
      hall (v.fact "dove-parish-hall")
      rack (v.fact "dove-parish-hall-long-coat-rack")
      street (v.fact "dove-street")
      nell (v.fact "nell-reed")
      jo (v.fact "jo-reed"))

(assert (and (= (peg.attribute "base") "wood")
             (= (peg.attribute "mark") "none")
             (= (get peg.fields "use") "hang")))
(assert (and (= (peg.one "owner") hall.id)
             (= (peg.one "kept-at") rack.id)))
(assert (and (peg.allowed? "shift" nell.id)
             (not (peg.allowed? "take" nell.id))))
(assert (and (= (hall.attribute "access") "public")
             (= (street.attribute "access") "open")))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get jo.fields "pronouns") "they")))

(setv entry-room street.id
      anchor-facts #("dove-parish-hall-long-coat-rack-rack-peg"
                     "dove-parish-hall" "dove-parish-hall-long-coat-rack"
                     "dove-street" "nell-reed" "jo-reed")
      shelf "line-study-keeper-shelf"
      tray "line-study-tray"
      display "line-study-display"
      post "line-study-post"
      window "line-study-window"
      screen "line-study-screen"
      curb "line-study-curb"
      porch "line-study-porch"
      card "line-study-card")

(defn peg-place [w] (at-item w peg.id))
(defn screen-place [w] (at-item w screen))
(defn card-place [w] (at-item w card))

(defn jo-view [w]
  (cond
    (in "porch-view" w.story)
      "From the curb Jo saw a gray line against the oval. From the porch you and Jo saw the line apart from it. That was an earlier view through the window."
    (in "curb-view" w.story)
      "From the curb Jo saw a gray line against the oval. You have not yet compared it with the porch view."
    (in "screen-mistake" w.story)
      "Jo saw a gray line against the oval. Their screen blocked part of the window, so that move did not show whether the peg was marked."
    True
      "Jo has seen a gray line against a cream oval through the window. They think the line might be on the peg."))

(defn promise-state [w]
  (cond
    (in "return-peg" w.story)
      "Nell said she would shift the hall's peg herself. She has returned it to the high shelf."
    (in "display-peg" w.story)
      "Nell said she would shift the hall's peg herself. She has set it on the display while she stays beside it."
    (in "bring-peg" w.story)
      "Nell said she would shift the hall's peg herself. She brought it out and set it on the tray."
    (in "promise" w.story)
      "Nell remembers promising to shift the hall's peg herself. She has not brought it out."
    True
      "Nell has not yet told you about her promise."))

(defn plan-state [w]
  (cond
    (in "return-peg" w.story)
      "Nell returned the peg to the high shelf; the shelf plan has been carried out."
    (in "display-peg" w.story)
      "Nell set the peg on the display; she is staying beside it."
    (in "choose-shelf" w.story)
      "Nell has agreed to return the peg to the shelf, but has not moved it there yet."
    (in "choose-display" w.story)
      "Nell has agreed to set the peg on the display, but has not moved it there yet."
    (in "plans" w.story)
      "Jo and Nell have suggested a watched display or a return to the high shelf. Neither plan has been chosen."
    True
      "There is no agreed plan for the peg yet."))

(defn screen-lesson [w]
  (cond
    (in "clear-display" w.story)
      "You lifted the screen from the window ledge to the post after Nell set out the peg."
    (in "clear-shelf" w.story)
      "You lifted the screen from the window ledge to the post after Nell returned the peg."
    (in "screen-mistake" w.story)
      "Jo set the screen on the window ledge. It blocked part of the view instead of showing whether the peg had a mark."
    True
      "The screen is on the post. Jo has not moved it."))

(setv story-type
  (connected-story
    "Nell and Jo's Gray Line"
    street.id
    "A gray line seems to cut a cream oval in two. Jo is standing on Dove Street, looking through the parish hall window toward the high coat rack. ‘Is that a crack?’ they ask. Nell comes up behind them, carrying a tray. The oval is the rack peg; the line is hard to place from here."
    "Help Jo and Nell change the view, find out what the line shows, and decide where Nell should place the peg."
    {"display-end" #("peg-on-display" "Nell stays beside the peg on its small display, with the window clear behind her.")
     "shelf-end" #("peg-on-shelf" "The peg is back on its high shelf, and the window is clear again.")}
    #(
      (Beat "call-jo" "call-jo" jo.id
        "Jo points through the glass. ‘There! A gray line, right across the cream bit. I thought it was sound yesterday.’ They want to know if the peg has split before anyone hangs a coat. Nell sets her tray on the post and follows their finger. From this place the line and the oval seem to meet, but the glass gives a soft shine."
        "Jo pointed out the line that seemed to be on the peg."
        :pattern "call ?thing over")

      (Beat "promise" "recall-promise" nell.id
        "Nell speaks quietly. ‘I promised I'd shift the hall's peg myself, and ask before lending it. Jo, please don't reach for it.’ She wants to keep that promise and still find out what they are seeing. Jo draws their hand back from the window. ‘I wasn't going inside,’ they say, ‘but I was about to suggest you fetch it at once.’"
        "Nell recalled her promise to handle the hall's peg herself."
        :after #("call-jo") :pattern "ask ?thing about the peg")

      (Beat "screen-mistake" "try-screen" jo.id
        "Jo takes a gray screen from the post and sets it on the window ledge. ‘If I stop the shine, we'll see the crack.’ The screen blocks part of the window instead. The oval vanishes from their place beside the post. Jo gives a short laugh. ‘Oh. I've stopped us seeing anything from here, not just the shine.’"
        "Jo moved the screen to the window and blocked part of the view."
        :after #("promise") :reveal #(#(screen window))
        :pattern "try the screen with ?thing")

      (Beat "curb-view" "mark-curb" jo.id
        "You step to the curb with Jo and set your small card on the curb ledge to mark the place. Looking past the edge of the screen, you can see the cream oval again. The gray line seems to cross it. Jo leans forward. ‘That's just what I saw. But I still can't tell what's in front of what.’"
        "You marked the curb view; the line seemed to cross the oval."
        :after #("screen-mistake") :reveal #(#(card curb))
        :pattern "mark the curb view with ?thing")

      (Beat "porch-view" "mark-porch" jo.id
        "You move your card to the porch ledge and stand beside Jo there. Now the gray line lies beside the oval, not across it. A narrow strip of the window catches the light at that angle. ‘So it moved when we did,’ Jo says. ‘Or it only looked as if it did.’ Nell smiles but waits for a closer look."
        "The porch view separated the line from the oval."
        :after #("curb-view") :reveal #(#(card porch))
        :pattern "mark the porch view with ?thing")

      (Beat "bring-peg" "bring-peg" nell.id
        "Nell goes inside to the coat rack and takes the peg from its high shelf. She comes back and sets it on her tray at the post. In the soft light its wood is cream, with gray trim and a plain face. ‘I can see it properly here,’ she says. Jo bends close without putting a hand on it."
        "Nell brought the actual peg from the shelf to the tray."
        :after #("porch-view") :reveal #(#(peg.id tray))
        :pattern "ask ?thing to bring the peg")

      (Beat "check-face" "check-face" peg.id
        "You look closely at the oval face on the tray. There is no line cut or drawn across it. Nell turns the tray a little so the light falls along the wood; the peg itself stays where she set it. Jo looks from the window to the tray. ‘I was ready to call that a crack,’ they say. ‘I was wrong.’"
        "The close view showed no line on the peg's face."
        :after #("bring-peg") :pattern "check the face of ?thing")

      (Beat "plans" "weigh-plans" jo.id
        "Jo wants to show the clean face to anyone who saw the line. ‘Could it stay out for a little while?’ Nell points to a small display beside her tray. She could set the peg there and stay with it, or return it to the high shelf now. ‘Either way, I'll be the one to move it,’ she says."
        "Jo suggested a watched display; Nell also offered the shelf."
        :after #("check-face") :pattern "weigh the two places with ?thing")

      (Beat "choose-display" "choose-display" nell.id
        "You suggest the little display. Nell considers the street, then nods. ‘I'll stay right here with it. When I leave, I'll take it back to the rack.’ Jo likes the idea of being able to show the plain face without asking anyone to look through glass. The peg remains on the tray while Nell makes room beside it."
        "Nell agreed to a watched display; the peg remained on the tray."
        :after #("plans") :group "peg-plan"
        :pattern "suggest the display to ?thing")

      (Beat "display-peg" "set-display" nell.id
        "Nell lifts the peg from the tray and sets it on the small display, cream face up. The wood makes a light sound against the support. She stays beside it, with the tray at her other hand. Jo steps back to give her room. ‘There,’ they say. ‘Now the line can't hide in the glass.’"
        "Nell moved the peg from the tray to the display."
        :after #("choose-display") :reveal #(#(peg.id display))
        :pattern "ask ?thing to set the peg on display")

      (Beat "clear-display" "clear-display" screen
        "You lift the gray screen off the window ledge and set it back on the post. Light reaches the glass again. Jo looks through, then down at the peg on the display. ‘The shelf looks empty from here,’ they say. Nell puts a hand beside the display, not over the peg, and asks Jo what the open view shows now."
        "You moved the screen from the window to the post."
        :after #("display-peg") :reveal #(#(screen post))
        :pattern "lift ?thing clear of the window")

      (Beat "display-check" "display-check" jo.id
        "Jo walks between the curb and the porch once more. The gray strip in the window seems to shift as they move, but there is no cream oval on the shelf for it to cross. They look at the peg beside Nell. ‘That line was in the view, not in the wood.’ Nell lets them take their time looking."
        "Jo compared the window with the peg on the display."
        :after #("clear-display") :pattern "compare the display with ?thing")

      (Beat "display-end" "finish-display" nell.id
        "Nell remains beside the display, where the plain peg can be seen. ‘I'll put it back when I go in,’ she says. Jo leaves your card on the porch ledge and points out the changing line in the glass without calling it a crack. The street is quiet enough to hear the tray settle against the post."
        "Nell stayed with the peg on the display."
        :after #("display-check") :pattern "leave the display with ?thing")

      (Beat "choose-shelf" "choose-shelf" nell.id
        "You suggest returning the peg to its shelf. Nell nods. ‘I'd rather have it ready where it belongs than leave it out while I do something else.’ Jo looks disappointed for a moment, then points at the window. ‘We can still show people how the line moves. We don't have to leave the peg out to do that.’"
        "Nell agreed to return the peg; it remained on the tray."
        :after #("plans") :group "peg-plan"
        :pattern "suggest the shelf to ?thing")

      (Beat "return-peg" "return-peg" nell.id
        "Nell lifts the peg from the tray, carries it inside, and sets it back on the high shelf at the coat rack. When she comes out again, her hands are empty. Jo looks through the part of the window not covered by the screen. ‘There it is,’ they say, though from here the face is too far away to check."
        "Nell returned the actual peg to the high shelf."
        :after #("choose-shelf") :reveal #(#(peg.id shelf))
        :pattern "ask ?thing to return the peg")

      (Beat "clear-shelf" "clear-shelf" screen
        "You lift the gray screen from the window ledge and set it back on the post. The whole window is open to view again. Jo stands with Nell on the porch side and finds the cream oval on the high shelf. The gray strip is beside it from there. ‘Let's try the curb again,’ Jo says, already turning."
        "You moved the screen from the window to the post."
        :after #("return-peg") :reveal #(#(screen post))
        :pattern "return ?thing to the post")

      (Beat "shelf-check" "shelf-check" jo.id
        "You and Jo stand at the curb, then step back toward the porch. From the curb the gray strip seems to cross the distant oval; from the porch it sits beside it. ‘Same peg, different place for us,’ Jo says. Nell remembers the clean face on the tray. She does not need to move the peg again to see the difference."
        "Jo checked both lines of sight with the peg back on its shelf."
        :after #("clear-shelf") :pattern "compare the shelf views with ?thing")

      (Beat "shelf-end" "finish-shelf" nell.id
        "Nell rests her empty tray against the post. ‘The peg is ready for the rack again,’ she says. Jo leaves your card at the porch ledge and points across the window to show where the line seemed to touch the oval. From here it sits apart. Nell follows their finger, then steps aside so you can see it too."
        "The peg remained on its high shelf."
        :after #("shelf-check") :pattern "settle the shelf plan with ?thing")

      (Beat "jo-memory" "ask-memory" jo.id
        "‘I really did think the line was on it,’ Jo says. ‘I saw the two shapes together from the curb and made up my mind too fast.’ They remember the screen stopping the view rather than stopping the line. ‘Next time I could move my feet before I move a thing in front of the window.’ They smile at their own mistake."
        "Jo described their earlier mistake with the line and screen."
        :after #("porch-view") :pattern "ask ?thing what they first thought")

      (Beat "nell-memory" "ask-promise-memory" nell.id
        "Nell remembers being asked to look after the peg for the hall. ‘I said I'd shift it myself and ask before lending it. It's a small thing, but someone needs to know where it is for coats.’ She does not ask Jo to handle it. Her voice stays easy; she is pleased that Jo called her over rather than reaching for it."
        "Nell explained the promise she had remembered."
        :after #("promise") :pattern "ask ?thing why she promised")

      (Beat "card-talk" "ask-card-talk" jo.id
        "Jo says the little card is useful because it marks where you stood for one view. ‘A step can make more difference than I thought. The card won't make the line stay still, though.’ They hold a finger up and move their head from side to side, watching the finger appear to travel against the brick behind it."
        "Jo explained what the sight card can and cannot mark."
        :after #("porch-view") :pattern "ask ?thing about the card")
     )
    :rooms [street.id hall.id rack.id]
    :cast {nell.id street.id jo.id street.id}
    :props {peg.id shelf shelf rack.id
            tray post display street.id
            post street.id window street.id screen post
            curb street.id porch street.id card "pack"}
    :local {
      shelf (Entity "feature" "the high shelf" #("high shelf" "keeper shelf")
                    "The high shelf at the coat rack is for the keeper.")
      tray (Entity "feature" "Nell's tray" #("tray")
                   "A small tray Nell brought outside.")
      display (Entity "feature" "the small display" #("display")
                      "A low support beside the post, with room for one small peg.")
      post (Entity "feature" "the street post" #("post")
                   "A post beside the hall window, with a ledge.")
      window (Entity "feature" "the window ledge" #("window ledge" "window")
                     "A ledge below the hall window. A narrow strip of the glass catches the light.")
      screen (Entity "feature" "the gray screen" #("screen")
                     "A flat gray screen, large enough to block part of the window.")
      curb (Entity "feature" "the curb ledge" #("curb ledge" "curb")
                   "A small ledge at the curb, marking one place to stand.")
      porch (Entity "feature" "the porch ledge" #("porch ledge" "porch")
                    "A ledge by the deep porch, marking another place to stand.")
      card (Entity "feature" "your sight card" #("sight card" "card")
                   "A small card for marking a place from which you looked.")}
    :details {peg.id "A small cream wooden peg with gray trim and a plain oval face."
              street.id "Dove Street is paved. The hall window faces the public street."
              hall.id "The hall has a wide window and a deep porch."
              rack.id "The long coat rack stands inside the hall. Its keeper shelf is high."}
    :aliases {nell.id #("nell") jo.id #("jo") peg.id #("peg" "rack peg")}
    :fixtures [peg.id shelf tray display post window screen curb porch card]
    :open-holders {shelf "on" tray "on" display "on" post "on"
                   window "on" curb "on" porch "on"}
    :answers {"where is the peg" peg-place
              "where is the screen" screen-place
              "where is the card" card-place
              "what did jo see" jo-view
              "what did nell promise" promise-state
              "what is the plan" plan-state
              "what happened to the screen" screen-lesson}
    :village v))

(setv common
  #("call jo over"
    "ask nell about the peg"
    "try the screen with jo"
    "mark the curb view with jo"
    "mark the porch view with jo"
    "ask nell to bring the peg"
    "check the face of peg"
    "weigh the two places with jo"))

(setv display-route
  #("suggest the display to nell"
    "ask nell to set the peg on display"
    "lift screen clear of the window"
    "compare the display with jo"
    "leave the display with nell"))

(setv shelf-route
  #("suggest the shelf to nell"
    "ask nell to return the peg"
    "return screen to the post"
    "compare the shelf views with jo"
    "settle the shelf plan with nell"))

(setv walkthroughs
  {"display-end" (+ common display-route)
   "shelf-end" (+ common shelf-route)})

(setv optional-common
  (+ common
     #("ask jo what they first thought"
       "ask nell why she promised"
       "ask jo about the card")))

(setv optional-walkthroughs
  {"display-end" (+ optional-common display-route)
   "shelf-end" (+ optional-common shelf-route)})

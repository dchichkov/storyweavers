"Two Brown Ovals on East Avenue."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "eastgate-needle-room-thread-drawers-location-marker")
      needle-room (v.fact "eastgate-needle-room")
      drawers (v.fact "eastgate-needle-room-thread-drawers")
      road (v.fact "east-avenue")
      meg (v.fact "meg-gray")
      bina (v.fact "bina-gray")
      other-road "gravel-cross"
      tag "blue-edge-lost-tag"
      tray "blue-edge-tray"
      board "blue-edge-board"
      card "blue-edge-card"
      thread "blue-edge-thread"
      flowers "blue-edge-flowers")

(assert (and (= (marker.one "owner") needle-room.id)
             (= (marker.one "kept-at") drawers.id)))
(assert (and (marker.allowed? "shift" meg.id)
             (marker.allowed? "take" meg.id)))
(assert (and (= (get needle-room.fields "access") "staff")
             (= (get drawers.fields "access") "staff")))
(assert (and (= (get meg.fields "pronouns") "she")
             (= (get bina.fields "pronouns") "she")))
(assert (and (= (road.attribute "access") "open")
             (in other-road (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("eastgate-needle-room-thread-drawers-location-marker"
                     "eastgate-needle-room"
                     "eastgate-needle-room-thread-drawers"
                     "east-avenue"
                     "meg-gray"
                     "bina-gray"
                     "gravel-cross"))

(defn lost-place [w] (at-item w tag))
(defn marker-place [w] (at-item w marker.id))
(defn thread-place [w] (at-item w thread))
(defn flower-place [w] (at-item w flowers))

(defn reading-state [w]
  (if (in "read-edge" w.story)
    "The first reading failed: there were no words on the lost tag. The blue edge wasn't a name."
    "Nobody has tried to read the lost tag yet."))

(defn claim-state [w]
  (cond
    (in "choose-bina" w.story)
      "Bina has chosen to take the tag for now, without claiming the blue mark proves it is hers."
    (in "choose-display" w.story)
      "Bina has chosen to leave the tag where another person who might claim it can see it."
    (in "weigh-claim" w.story)
      "Bina's lost tag and the one on the tray could be the same, but the blue mark doesn't settle it."
    (in "bina-memory" w.story)
      "Bina remembers a brown tag and blue paint, but she hasn't proved that this is her tag."
    True "Bina thinks the lost tag might be hers. She hasn't yet described the one she lost."))

(defn comparison-state [w]
  (cond
    (in "compare-ovals" w.story)
      "The drawers marker was plain; the lost tag had blue on its edge. They were two different tags."
    (in "fetch-marker" w.story)
      "Meg has brought the drawers marker outside, but the two tags haven't been compared yet."
    (in "offer-comparison" w.story)
      "Meg has offered to bring the drawers marker out for a comparison."
    True "The drawers marker hasn't been brought out for comparison."))

(defn board-state [w]
  (cond
    (in "write-card" w.story)
      "The lost tag and a card asking for a description are on the board."
    (in "display-tag" w.story)
      "The lost tag is on the board. There is no card beside it yet."
    True "The board doesn't have the lost tag or a card on it."))

(setv story-type
  (connected-story
    "Two Brown Ovals on East Avenue"
    road.id
    "A brown oval skips over the paving and taps Bina's boot. ‘That's mine!’ she says, then stops. Meg is carrying a few flowers past the Needle Room. She looks down and says, ‘Or is it the marker from the Thread Drawers?’ The little tag lies beside a tray on East Avenue. A blue line shows along its edge."
    "Find out what the two tags can tell you, then help Bina decide what to do with the lost one."
    {"hand-end" #("tag-with-bina"
                  "Bina holds the lost tag. Meg's flowers rest loose on the tray, and the drawers marker is beside them.")
     "board-end" #("tag-on-board"
                   "The lost tag and a card are on the board. Meg's flowers are tied on the tray, beside the drawers marker.")}
    #(
      (Beat "steady-tag" "steady-tag" bina.id
        "Another breath of air sends the tag turning against Bina's boot. You point to the tray, and she catches the tag before it can slide into the road. She sets it on the tray with a small clack. ‘I lost one like that,’ she says. Meg bends close, keeping her flowers in one hand. ‘I know a place that has one like it too.’"
        "Bina caught the lost tag and placed it on the tray."
        :reveal #(#(tag tray))
        :pattern "steady the lost tag with ?thing")

      (Beat "other-tag" "other-tag" meg.id
        "Meg speaks softly, but her eyes stay on the brown oval. ‘The Thread Drawers have a little wooden location marker. This could be it, if someone brought it out.’ She points toward the Needle Room. ‘It belongs to the room, not to me. I can go and see whether it's still there.’ Bina folds her arms. ‘Mine was brown too.’"
        "Meg suggested that the tag might be the drawers marker."
        :after #("steady-tag")
        :pattern "ask ?thing about the other tag")

      (Beat "read-edge" "read-edge" tag
        "You turn the lost tag on the tray, looking for a name. Both faces are plain. The blue line is only a little paint along the edge, and it makes no letter that you can read. ‘Oh,’ says Bina. ‘I was so sure there would be something written.’ Meg waits while you turn it back. The first test has given neither of them an owner."
        "The attempt to read a name failed; both faces of the tag were plain."
        :after #("other-tag")
        :pattern "read the edge of ?thing")

      (Beat "bina-memory" "bina-memory" bina.id
        "Bina rubs a thumb against her sleeve. ‘I had a brown tag near my paints. I lost it, and there was blue paint on my hands that day.’ She smiles at the little line. ‘I thought I knew it at once.’ Then she looks at the plain faces again. ‘But blue gets on lots of things when I work. I can't say I put that line there.’"
        "Bina remembered a brown tag and blue paint, but could not identify the line."
        :after #("read-edge")
        :pattern "ask ?thing about the blue")

      (Beat "offer-comparison" "offer-comparison" meg.id
        "‘Let me bring the room's marker out,’ Meg says. ‘If it is still on the shelf, this one can't be that one.’ She looks from Bina to you. ‘We can compare them here. I won't need you to come inside.’ Bina gives a quick nod, though she keeps watching the tag. Meg shifts the flowers against her arm, ready to go."
        "Meg offered to bring the drawers marker out for comparison."
        :after #("bina-memory")
        :pattern "ask ?thing for a comparison")

      (Beat "fetch-marker" "fetch-marker" meg.id
        "Meg slips into the Needle Room and returns with a second brown oval. She sets the room's marker on the tray beside the lost tag, taking care not to catch either one with her flowers. ‘It was at the Thread Drawers,’ she says. Bina's eyes go wide. ‘Two of them! From here I could have taken either for the one I lost.’"
        "Meg brought the actual drawers marker out and set it on the tray."
        :after #("offer-comparison")
        :reveal #(#(marker.id tray))
        :pattern "bring the drawers marker with ?thing")

      (Beat "compare-ovals" "compare-ovals" meg.id
        "You point out the blue edge while Meg turns the room's marker. Its gray trim and both faces are plain; there is no blue line. Both ovals lie side by side again when she has finished. ‘I made a mistake,’ she says. ‘I thought the lost one might be the marker. The marker was still inside.’ Bina looks pleased, then less certain."
        "The comparison showed that the lost tag and the drawers marker were different."
        :after #("fetch-marker")
        :pattern "compare the ovals with ?thing")

      (Beat "weigh-claim" "weigh-claim" bina.id
        "‘So it isn't the room's,’ Bina says. ‘That doesn't make it mine.’ She presses her lips together, then gives you a choice. She could take the lost tag for now, using a little of Meg's thread to keep it with her. Or you could leave it on the board with a card, where somebody else might recognize it. ‘Which would you do?’"
        "Bina offered to hold the uncertain tag or leave it on display."
        :after #("compare-ovals")
        :pattern "weigh the claim with ?thing")

      (Beat "choose-bina" "choose-bina" bina.id
        "You suggest that Bina keep the tag for now. She nods, but doesn't reach for it yet. ‘I'll ask around before I call it mine,’ she says. Meg offers her a length of gray thread to keep the small thing from slipping away again. Bina looks at the flowers in Meg's hand. ‘Are you sure you can spare it?’"
        "Bina chose to hold the tag for now; it remained on the tray."
        :after #("weigh-claim") :group "tag-choice"
        :pattern "choose a hand for the tag with ?thing")

      (Beat "hand-tag" "hand-tag" tag
        "You lift the lost tag from the tray and place it in Bina's open hand. She closes her fingers around the little oval, then opens them again for a last look at the blue edge. ‘I'll keep it with me, not put my name on it,’ she says. The room's marker remains on the tray. Meg reaches for the gray thread around her flowers."
        "The visitor transferred the lost tag from the tray to Bina."
        :after #("choose-bina")
        :reveal #(#(tag bina.id))
        :pattern "hand the lost tag to ?thing")

      (Beat "spare-thread" "spare-thread" meg.id
        "Meg undoes the thread around her flowers and gives Bina the gray thread. Bina loops it around the tag and holds both. The flower stems spread across the tray with a soft scrape. ‘Oh, I hadn't thought of that,’ Bina says. Meg gathers the loose ends with a finger, but they won't stay together. She laughs quietly. ‘I'll need another length before I carry them on.’"
        "Meg gave Bina the thread; her loose flowers spread on the tray."
        :after #("hand-tag")
        :reveal #(#(thread bina.id) #(flowers tray))
        :pattern "spare the gray thread with ?thing")

      (Beat "hand-end" "hand-end" bina.id
        "Bina holds the tag and its loop of gray thread close in her hand. ‘If someone asks, I'll ask them to tell me about it first,’ she says. She offers Meg a hand with the flowers, and Meg begins to gather their loose stems. The little room marker stays on the tray for Meg to take back. Bina's question about the lost tag is still open."
        "Bina kept the uncertain tag while Meg gathered her loose flowers."
        :after #("spare-thread")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-display" "choose-display" bina.id
        "You suggest leaving the tag on the board so another person has a chance to notice it. Bina takes a breath. ‘All right. I want it back if it's mine, but I don't want to take somebody else's.’ She points to a clear part of the board. The tag is still on the tray; you haven't placed it there yet."
        "Bina chose a public display; the lost tag remained on the tray."
        :after #("weigh-claim") :group "tag-choice"
        :pattern "choose a place for the tag with ?thing")

      (Beat "display-tag" "display-tag" tag
        "You pick up the lost tag and set it on the small board, with its blue edge showing. It rests against the board's lower lip rather than sliding back onto the paving. Bina steps to one side to see it from the path. ‘That's easy to spot,’ she says. The drawers marker stays on the tray, separate from the tag on display."
        "The visitor moved the lost tag from the tray to the board."
        :after #("choose-display")
        :reveal #(#(tag board))
        :pattern "display the lost ?thing")

      (Beat "write-card" "write-card" meg.id
        "Meg finds a small blank card and writes, ‘Lost brown tag. Please describe it.’ She sets the card beside the tag on the board. ‘I haven't put the blue line in the words,’ she says. Bina smiles. ‘Then someone can tell us about it without reading the answer first.’ The card doesn't give a name, and neither woman adds one."
        "Meg placed a request for a description beside the displayed tag."
        :after #("display-tag")
        :reveal #(#(card board))
        :pattern "write a card with ?thing")

      (Beat "tie-flowers" "tie-flowers" meg.id
        "Meg lays her flowers on the tray and tightens the gray thread around the stems. This time she doesn't need to give the thread away. Bina holds the stems together while Meg knots it, and the little bundle stays in place when they let go. ‘Good,’ says Bina. ‘Now you can carry them without gathering every stem again.’ Meg leaves the bundle on the tray for a moment."
        "Meg tied her flowers with the thread and left the bundle on the tray."
        :after #("write-card")
        :reveal #(#(flowers tray) #(thread tray))
        :pattern "tie the flowers with ?thing")

      (Beat "board-end" "board-end" bina.id
        "Bina reads the card once more, then looks down the avenue. ‘I'll come back and ask whether anyone has described it,’ she says. Meg touches the knot around her flowers and points out the room's marker on the tray. She plans to take it back inside. For now the lost tag is visible on the board, and nobody has had to call it theirs."
        "Bina left the uncertain tag on display for someone who might claim it."
        :after #("tie-flowers")
        :pattern "finish the board plan with ?thing")

      (Beat "room-story" "room-story" meg.id
        "Meg glances toward the wide window of the Needle Room. ‘I help look after that place,’ she says. ‘The drawers are inside, and their marker belongs to the room.’ She smiles at the thought of the two brown ovals. ‘I can bring its marker out when we need to compare it. A quick guess from the street isn't much of a test.’"
        "Meg explained her connection to the room and its marker."
        :pattern "ask ?thing about the needle room")

      (Beat "paint-story" "paint-story" bina.id
        "Bina turns her hands over. There is a little color near one nail, though it isn't the same line as the one on the tag. ‘Paint finds its way onto things,’ she says. ‘I can clean my hands and still find a mark on my sleeve later.’ She grins. ‘That doesn't mean every blue mark in Eastgate followed me home.’"
        "Bina explained why a blue mark alone would not identify her own tag."
        :pattern "ask ?thing about paint")

      (Beat "meg-memory" "meg-memory" meg.id
        "Meg looks up from the tray. ‘When I brought the marker out, I thought I might have to tell Bina the tag wasn't hers. Then we saw the two together.’ She gives a small shake of her head. ‘What I actually found was the room's marker on its shelf. I didn't see where the lost tag came from before it reached the street.’"
        "Meg separated her observation at the drawers from her earlier guess."
        :after #("compare-ovals")
        :pattern "ask ?thing what she found")

      (Beat "bina-memory-test" "bina-memory-test" bina.id
        "‘I expected a name,’ Bina says. ‘When you turned the tag over, I saw plain wood instead.’ She rubs the back of her hand. ‘I was ready to call it mine before I had even looked at both sides. I still want to find the one I lost. I just know that the fact that I want it doesn't make those faces say Bina.’"
        "Bina remembered that the first reading found no name."
        :after #("read-edge")
        :pattern "ask ?thing about the first test")
    )
    :rooms [road.id other-road needle-room.id drawers.id]
    :closed [needle-room.id drawers.id]
    :cast {meg.id road.id bina.id road.id}
    :props {marker.id drawers.id
            tag road.id
            tray road.id
            board road.id
            card None
            thread meg.id
            flowers meg.id}
    :local {tag (Entity "feature" "lost tag" #("tag")
                  "A small brown oval tag with a little blue paint along its edge.")
            tray (Entity "feature" "small tray" #("tray")
                   "A small tray with room for the tags and Meg's flowers.")
            board (Entity "feature" "small board" #("board")
                    "A board beside the path, with a lower lip that can hold a tag and card.")
            card (Entity "feature" "request card" #("card")
                   "A card asking anyone who recognizes the lost tag to describe it.")
            thread (Entity "feature" "gray thread" #("thread")
                     "A length of gray thread.")
            flowers (Entity "feature" "flowers" #("stems")
                      "A few flowers with long stems.")}
    :fixtures [marker.id tag tray board card thread flowers]
    :open-holders {tray "on" board "on"}
    :aliases {meg.id #("meg")
              bina.id #("bina")
              marker.id #("drawers marker" "marker")}
    :answers {"where is the lost tag" lost-place
              "where is the drawers marker" marker-place
              "where is the gray thread" thread-place
              "where are the flowers" flower-place
              "what did the first test show" reading-state
              "what does bina claim" claim-state
              "what did the comparison show" comparison-state
              "what is on the board" board-state}
    :village v))

(setv common
  #("steady the lost tag with bina"
    "ask meg about the other tag"
    "read the edge of lost tag"
    "ask bina about the blue"
    "ask meg for a comparison"
    "bring the drawers marker with meg"
    "compare the ovals with meg"
    "weigh the claim with bina"))

(setv walkthroughs
  {"hand-end"
    (+ common #("choose a hand for the tag with bina"
                "hand the lost tag to lost tag"
                "spare the gray thread with meg"
                "finish the hand plan with bina"))
   "board-end"
    (+ common #("choose a place for the tag with bina"
                "display the lost lost tag"
                "write a card with meg"
                "tie the flowers with meg"
                "finish the board plan with bina"))})

(setv optional-walkthroughs
  {"board-end"
    (+ common #("ask meg about the needle room"
                "ask bina about paint"
                "ask meg what she found"
                "ask bina about the first test"
                "go to gravel cross"
                "go to east avenue"
                "choose a place for the tag with bina"
                "display the lost lost tag"
                "write a card with meg"
                "tie the flowers with meg"
                "finish the board plan with bina"))})

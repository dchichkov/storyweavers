"Vik and Salma test a wet edge at Dock End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      token (v.fact "dock-tea-stall-steam-counter-claim-token")
      stall (v.fact "dock-tea-stall")
      counter (v.fact "dock-tea-stall-steam-counter")
      road (v.fact "dock-end")
      vik (v.fact "vik-crow")
      salma (v.fact "salma-saab")
      tara (v.fact "tara-crow"))

(assert (and (= (token.attribute "base") "wood")
             (= (token.attribute "form") "disc")))
(assert (and (= (token.one "owner") stall.id)
             (= (token.one "kept-at") counter.id)))
(assert (and (token.allowed? "shift" vik.id)
             (token.allowed? "lend" vik.id)))
(assert (and (= (road.attribute "access") "open")
             (in "willow-run" (road.targets "joins"))))
(assert (and (= (get vik.fields "pronouns") "he")
             (= (get salma.fields "pronouns") "she")
             (= (get tara.fields "pronouns") "she")
             (in stall.id (salma.targets "works-at"))))

(setv entry-room road.id
      anchor-facts #("dock-tea-stall-steam-counter-claim-token"
                     "dock-tea-stall" "dock-tea-stall-steam-counter"
                     "dock-end" "vik-crow" "salma-saab" "tara-crow")
      shelf "wet-edge-keeper-shelf"
      tray "wet-edge-dry-tray"
      board "wet-edge-board"
      damp "wet-edge-damp-patch"
      ground "wet-edge-ground"
      slip "wet-edge-paper-slip")

(defn token-place [w]
  (at-item w token.id))

(defn slip-place [w]
  (at-item w slip))

(defn choice-state [w]
  (cond
    (in "shelf-end" w.story)
      "Vik has returned the token to the keeper shelf."
    (in "return-token" w.story)
      "Vik has returned the token to the keeper shelf; the paper still needs attention."
    (in "choose-shelf" w.story)
      "Vik plans to return the token to the shelf. He still has it."
    (in "tray-end" w.story)
      "The token is on the dry tray outside."
    (in "place-token" w.story)
      "Vik has placed the token on the dry tray outside."
    (in "choose-tray" w.story)
      "Vik plans to set the token on the tray. He still has it."
    (in "show-token" w.story)
      "Vik has brought the token outside and is holding it."
    True
      "The token is on its keeper shelf inside the Steam Counter."))

(defn test-state [w]
  (cond
    (in "damp-test" w.story)
      "The dry slip slid when the board was tipped. With one edge on the damp patch, it stayed during the same small tilt. That does not tell you what every gust would do."
    (in "reset-slip" w.story)
      "The dry slip slid from the tipped board and has been reset. The damp edge has not been tested."
    (in "tilt-board" w.story)
      "The dry slip slid from the board when you tipped it. The damp edge has not been tested."
    (in "catch-slip" w.story)
      "You caught the slip and placed it on the board. The small tilt has not been tested."
    True
      "The slip moved on the tray. Salma and Vik have not yet tested what made it move."))

(defn salma-view [w]
  (cond
    (in "damp-test" w.story)
      "Salma first thought the wind had moved the slip. She saw the dry slip slide on a tilted board, and the damp edge hold during the small tilt. She no longer needs the wind to explain every movement."
    (in "salma-saw" w.story)
      "Salma saw the slip move and thought the wind had pushed it. She has not yet seen the tilt test."
    True
      "Salma saw the slip move. She has not yet explained what she thinks happened."))

(defn paper-state [w]
  (cond
    (in "dry-slip" w.story)
      "Tara dried the edge and moved the slip onto the board."
    (in "damp-test" w.story)
      "One edge of the slip rests on the damp patch."
    (in "reset-slip" w.story)
      "The dry slip is back on the board."
    (in "tilt-board" w.story)
      "The dry slip is on the clear patch of ground."
    (in "catch-slip" w.story)
      "The dry slip is on the board."
    True
      "The slip is at the edge of the dry tray."))

(setv story-type
  (connected-story
    "Salma's Wet Edge"
    road.id
    "A paper slip slides across a tray outside the Dock Tea Stall. Tara catches at it and misses; it hangs over the edge instead of falling. Salma points at a little patch of water. ‘The wind did that,’ she says. Vik looks at the tipped tray, then at the stall. He has a claim token to deal with, and suddenly isn't sure where to set it."
    "Catch the slip, test what a tilted surface and a damp edge can do, and help Vik decide where the claim token should rest."
    {"tray-end" #("token-on-tray"
                  "The gray token remains on the dry tray outside, where Vik can see it.")
     "shelf-end" #("token-on-shelf"
                   "The gray token is back on the keeper shelf inside the Steam Counter.")}
    #((Beat "catch-slip" "catch-slip" tara.id
        "You catch the paper before it falls. Tara holds the board steady while you lay the slip on its dry side. Her glasses slide down her nose as she leans close. ‘I nearly had it,’ she says. ‘Nearly isn't the same as having it, is it?’ The tray gives a small clack against the paving."
        "The slip is on the board."
        :reveal #(#(slip board))
        :pattern "catch the slip with ?thing")
      (Beat "salma-saw" "salma-saw" salma.id
        "Salma folds her arms and looks toward the open street. ‘I felt a breeze just then. I thought it sent the paper across the tray.’ Vik points out that the tray was tipped too. ‘It may have helped,’ she says, ‘but I only saw the paper move. I didn't see the air push it.’ Tara asks if they can try the tilt."
        "Salma described what she saw and what she guessed."
        :after #("catch-slip")
        :pattern "ask ?thing what she saw")
      (Beat "tilt-board" "tilt-board" tara.id
        "Tara holds a hand beside the board while you raise one end a little. The dry slip slides down and lands on the clear patch of ground. The air is still for that moment. ‘Oh,’ says Salma. ‘The slope can do it without a gust.’ Tara lowers the board again and grins at the paper."
        "The dry slip slid from the tilted board to the ground."
        :after #("salma-saw")
        :reveal #(#(slip ground))
        :pattern "tilt the board with ?thing")
      (Beat "reset-slip" "reset-slip" tara.id
        "You pick the slip up from the clear ground and lay it back on the dry side of the board. Tara keeps the board level this time. ‘Same little tilt next,’ she says, pointing to the damp patch at the other side. Salma leans in to see where the edge of the paper will touch."
        "The slip is back on the board."
        :after #("tilt-board")
        :reveal #(#(slip board))
        :pattern "reset the slip with ?thing")
      (Beat "damp-test" "damp-test" salma.id
        "You move one edge of the slip onto the damp patch and lift the board by the same small amount. This time the paper stays. When you lower the board, its edge is still touching the water. Salma smiles. ‘I had the wet part wrong. Here it held the paper; it didn't send it off.’"
        "The damp edge held the slip during the small tilt."
        :after #("reset-slip")
        :reveal #(#(slip damp))
        :pattern "test the damp edge with ?thing")
      (Beat "show-token" "show-token" vik.id
        "Vik goes inside and brings out the small gray claim token from its keeper shelf. He turns the plain wooden token in his hand. ‘I wanted it close while I talk to Salma, but I don't want it running off the edge.’ He keeps hold of it. Salma points out that a wooden token isn't a paper slip."
        "Vik brought the token outside and holds it."
        :after #("damp-test")
        :reveal #(#(token.id vik.id))
        :pattern "ask ?thing to show the token")
      (Beat "consider-places" "consider-places" tara.id
        "Tara points to the dry tray, now set level, and then toward the Steam Counter. ‘We could leave it where Vik can see it, or he could put it back on the shelf.’ Vik likes having it near; Salma would rather have the tray clear for her work. Nobody moves the token while they talk."
        "The two places are being considered."
        :after #("show-token")
        :pattern "compare the places with ?thing")

      (Beat "choose-tray" "choose-tray" vik.id
        "You suggest the dry tray. Vik likes that he can see the token while he stays outside. Salma looks at the space beside the tray and says she can work there for now. ‘Level first,’ Tara says, putting a finger near one corner. Vik agrees. The token is still in his hand."
        "Vik chose the tray and still holds the token."
        :after #("consider-places") :group "token-place-choice"
        :pattern "choose the tray with ?thing")
      (Beat "place-token" "place-token" vik.id
        "Vik checks the tray with his fingertips, then sets the actual gray token in its middle. It makes a soft wooden tap. The token lies flat, away from the damp patch and the edge. Tara bends to see its plain face. ‘It hasn't got an arrow,’ she says. ‘It's not telling us which way it wants to go.’"
        "Vik placed the token on the dry tray."
        :after #("choose-tray")
        :reveal #(#(token.id tray))
        :pattern "set the token on the tray with ?thing")
      (Beat "tray-view" "tray-view" salma.id
        "Salma steps back and looks from the street side. She can see the gray token against the tray, though its plain face gives her no direction to read. ‘That will do while we're here,’ she says. Tara checks the tray from the other side without touching it. The token stays where Vik set it."
        "Salma checked the view of the token on the tray."
        :after #("place-token")
        :pattern "check the tray view with ?thing")
      (Beat "tray-end" "tray-end" vik.id
        "Vik stays beside the tray, talking to Salma while the token rests in view. Tara holds the board level and eyes the wet paper. Salma makes room for her work beside the tray. Vik looks at the still token and says, very quietly, ‘A good listener. It hasn't moved a word.’ Tara puts her hand over her mouth."
        "The token remains on the tray while Vik stays nearby."
        :after #("tray-view")
        :pattern "leave the token on the tray with ?thing")

      (Beat "choose-shelf" "choose-shelf" vik.id
        "You suggest the keeper shelf. Salma's face eases; she wants the outside tray clear for her work. Vik will have to go inside when he needs the token, but he agrees that he can do that. Tara points toward the counter. Vik has not put the token away yet; it remains in his hand."
        "Vik chose the shelf and still holds the token."
        :after #("consider-places") :group "token-place-choice"
        :pattern "choose the shelf with ?thing")
      (Beat "return-token" "return-token" vik.id
        "Vik carries the token inside to the Steam Counter and sets it on its keeper shelf. He comes back out with empty hands. ‘I'll go in for it when I need it,’ he says. The outside tray is clear for Salma. Tara looks at the paper still resting with one edge on the damp patch."
        "Vik returned the token to its keeper shelf."
        :after #("choose-shelf")
        :reveal #(#(token.id shelf))
        :pattern "return the token with ?thing")
      (Beat "dry-slip" "dry-slip" tara.id
        "Tara lifts the slip by its dry end and pats the wet edge with a dry part of her sleeve. You steady the board while she lays the paper on its dry side. The corner is a little bent, but the writing is still readable. ‘There,’ she says. ‘Now Salma can use the tray.’"
        "Tara dried the edge of the slip and placed it on the board."
        :after #("return-token")
        :reveal #(#(slip board))
        :pattern "dry the slip with ?thing")
      (Beat "shelf-end" "shelf-end" salma.id
        "Salma draws the clear tray close to her work. Vik looks in through the stall window toward the counter, then joins Tara by the board. The slip rests on its dry side, and the token is on the keeper shelf. Salma says softly, ‘At last, a tray with nothing to say.’ Tara laughs into her sleeve."
        "The token remains on the shelf and the tray is clear."
        :after #("dry-slip")
        :pattern "finish at the clear tray with ?thing")

      (Beat "paper-words" "paper-words" tara.id
        "Tara tells you the slip has a short note for Salma on it. She reads the words close to her glasses rather than passing the paper around. ‘It's only about the tray,’ she says. ‘I wanted her to see it before it went under someone's boot.’ She smiles at the clear patch of ground."
        "Tara explained why she wanted to catch the slip."
        :after #("catch-slip")
        :pattern "ask ?thing about the slip")
      (Beat "tray-tilt" "tray-tilt" vik.id
        "Vik shows you with his hand how one side of the tray had been higher when the slip moved. He doesn't claim to know exactly how much higher. ‘I noticed it after Tara reached for the paper,’ he says. ‘That gives us a reason to try a tilt, not a way to see the air.’"
        "Vik described the tray as he saw it earlier."
        :after #("salma-saw")
        :pattern "ask ?thing about the tray tilt")
      (Beat "wind-question" "wind-question" salma.id
        "Salma holds up a hand, then lets it fall. ‘I felt a breeze before. I can't put that same breeze back for you to look at.’ She is pleased that the little tilt can be tried without it. ‘If the paper moves, we'll know the tilt can move it. We won't know everything the wind can do.’"
        "Salma distinguished the earlier breeze from the tilt test."
        :after #("salma-saw")
        :pattern "ask ?thing about the breeze")
      (Beat "wet-question" "wet-question" salma.id
        "Salma touches the board beside the damp patch, not the slip. ‘A wet edge can hold paper for a moment,’ she says. ‘That doesn't mean water will always hold it, or that a token will behave like paper.’ She rubs her fingertip and looks at the light on the little patch."
        "Salma described the limit of the damp paper test."
        :after #("damp-test")
        :pattern "ask ?thing about the wet edge")
      (Beat "token-question" "token-question" vik.id
        "Vik describes the token: small, gray and wooden, with a plain face and back. It belongs to the stall, and he is the one handling it today. ‘It's for a claim,’ he says. ‘The paper gave us something to test, but I don't need to make the token slide to learn about the paper.’"
        "Vik described the token and kept the paper test separate."
        :after #("show-token")
        :pattern "ask ?thing about the wooden disc")
      (Beat "tara-question" "tara-question" tara.id
        "Tara holds her hands apart to show the two places she suggested earlier. ‘The tray lets Vik see the token from here. The shelf leaves Salma the tray.’ She lifts her shoulders. ‘I like seeing things, but Salma has to work too.’ She looks at each of them, waiting for an answer rather than choosing for them."
        "Tara explained what she liked about the two places."
        :after #("consider-places")
        :pattern "ask ?thing about the two places"))
    :rooms [road.id counter.id]
    :cast {vik.id road.id salma.id road.id tara.id road.id}
    :props {token.id shelf
            shelf counter.id
            tray road.id
            board road.id
            damp board
            ground road.id
            slip tray}
    :local {shelf (Entity "feature" "the keeper shelf" #("shelf")
                    "A high shelf at the Steam Counter, kept for the stall.")
            tray (Entity "feature" "the dry tray" #("tray")
                   "A small tray outside the stall.")
            board (Entity "feature" "the small board" #("board")
                    "A board with a dry side and a small damp patch.")
            damp (Entity "feature" "the damp patch" #("wet patch" "patch")
                   "A little water on one side of the board.")
            ground (Entity "feature" "the clear ground" #("ground")
                     "A clear patch of paving beside the board.")
            slip (Entity "feature" "the paper slip" #("slip" "paper")
                   "A short paper note for Salma.")}
    :fixtures [token.id shelf tray board damp ground slip]
    :open-holders {shelf "on" tray "on" board "on" damp "on" ground "on"}
    :aliases {vik.id #("vik") salma.id #("salma") tara.id #("tara")
              token.id #("token" "claim token")}
    :answers {"where is the token" token-place
              "where is the slip" slip-place
              "what happened to the paper" paper-state
              "what did the test show" test-state
              "what did salma see" salma-view
              "where will vik keep the token" choice-state}
    :village v))

(setv common
  #("catch the slip with tara"
    "where is the token"
    "ask salma what she saw"
    "tilt the board with tara"
    "what did the test show"
    "reset the slip with tara"
    "test the damp edge with salma"
    "what did the test show"
    "ask vik to show the token"
    "where is the token"
    "compare the places with tara"))

(setv tray-route
  #("choose the tray with vik"
    "where will vik keep the token"
    "set the token on the tray with vik"
    "where is the token"
    "check the tray view with salma"
    "leave the token on the tray with vik"))

(setv shelf-route
  #("choose the shelf with vik"
    "where will vik keep the token"
    "return the token with vik"
    "where is the token"
    "dry the slip with tara"
    "finish at the clear tray with salma"))

(setv walkthroughs
  {"tray-end" (+ common tray-route)
   "shelf-end" (+ common shelf-route)})

(setv optional-walkthroughs
  {"tray-end"
    (+ #("catch the slip with tara"
         "ask tara about the slip"
         "ask salma what she saw"
         "ask vik about the tray tilt"
         "ask salma about the breeze"
         "tilt the board with tara"
         "reset the slip with tara"
         "test the damp edge with salma"
         "ask salma about the wet edge"
         "ask vik to show the token"
         "ask vik about the wooden disc"
         "compare the places with tara"
         "ask tara about the two places")
       tray-route)
   "shelf-end"
    (+ #("catch the slip with tara"
         "ask tara about the slip"
         "ask salma what she saw"
         "ask vik about the tray tilt"
         "ask salma about the breeze"
         "tilt the board with tara"
         "reset the slip with tara"
         "test the damp edge with salma"
         "ask salma about the wet edge"
         "ask vik to show the token"
         "ask vik about the wooden disc"
         "compare the places with tara"
         "ask tara about the two places")
       shelf-route)})

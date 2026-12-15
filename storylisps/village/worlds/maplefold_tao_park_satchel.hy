"Two endings wait beside Tao's satchel on Elm Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "tao-park-satchel")
      tao (v.fact "tao-park")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      tao-pronouns (get tao.fields "pronouns")
      sami-pronouns (get sami.fields "pronouns")
      lise-pronouns (get lise.fields "pronouns")
      home-access (get home.fields "access")
      street-access (street.attribute "access")
      board "ending-choice-board"
      page "ending-choice-page"
      stone "ending-choice-stone"
      sun "ending-choice-sun"
      moon "ending-choice-moon"
      mat "ending-choice-mat")

(assert (= #([tao-pronouns sami-pronouns lise-pronouns]
             home-access street-access)
           #(["he" "he" "she"] "family" "open")))
(assert (= (satchel.one "owner") tao.id))
(assert (satchel.allowed? "shift" tao.id))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= (home.one "street") street.id)
             (in "acorn-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("tao-park-satchel" "tao-park" "sami-park" "lise-clay"
                     "maplefold-27-elm-turn" "elm-turn" "acorn-row"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn stone-place [w]
  (at-item w stone))

(defn page-place [w]
  (at-item w page))

(defn promise-state [w]
  (if (in "remember-promise" w.story)
    "Tao and Sami remembered their promise: Sami will ask before touching Tao's satchel, and Tao will move it himself today."
    "Tao and Sami have not yet told you about their promise."))

(defn ending-state [w]
  (cond
    (in "tao-tells" w.story) "Tao has told his ending: the bird opens the door and finds the light."
    (in "sami-tells" w.story) "Sami has told his ending: the bird waits, and a light appears beside it."
    (in "choose-sun" w.story) "The stone points to Tao, but he has not told his ending yet."
    (in "choose-moon" w.story) "The stone points to Sami, but he has not told his ending yet."
    True "No ending has been chosen."))

(defn page-history [w]
  (cond
    (in "recover-page" w.story)
      "Sami's quick slide sent the page onto the street. Tao has since lifted it back onto the board."
    (in "notice-fold" w.story)
      "Lise saw that the fallen page had folded over the last word. It is still on the street."
    (in "slide-page" w.story)
      "Sami slid the page off the board; it landed on the street."
    True "Sami has not slid the page."))

(setv story-type
  (connected-story
    "Tao's Satchel and the Last Light"
    street.id
    "A page flies off the edge of a board on Elm Turn, and Tao catches it against his coat. ‘That wasn't the ending!’ he says. Sami has another ending in mind, and both begin to speak at once. Lise laughs, then holds up one hand. On the board are a small stone and two painted marks. Tao sets the page back beside them."
    "Help the listeners choose a voice, then see what happens to Tao's satchel and the story."
    {"sun-end" #("tao-ending" "Tao's satchel is in his hand, and his ending has been heard.")
     "moon-end" #("sami-ending" "Tao's satchel rests on the mat, and Sami's ending has been heard.")}
    #(
      (Beat "hear-start" "hear-start" tao.id
        "Tao presses the page flat with his palm. ‘A bird finds a dark house,’ he says. ‘There's a light inside, but the door is shut. That's as far as we got.’ He gives Sami a quick look. ‘I know how I want it to end.’ The page lifts at one corner, and Tao catches it again before the wind can take it."
        "Tao gave the beginning of the story."
        :pattern "hear the beginning from ?thing")

      (Beat "hear-sami" "hear-sami" sami.id
        "Sami leans close enough to read the page, then straightens. ‘I want the bird to wait,’ he says. ‘Not forever. Just long enough for someone inside to notice.’ Tao shakes his head. ‘Mine opens the door.’ Sami grins, but he doesn't give way. Lise taps the board. ‘You can't both say the last line first. Let someone listening choose.’"
        "Sami offered an ending that differs from Tao's."
        :after #("hear-start")
        :pattern "hear the other ending from ?thing")

      (Beat "remember-promise" "remember-promise" tao.id
        "Tao points toward his home. ‘My satchel can be the dark house. I'll bring it out.’ Sami starts toward the door, then stops. Tao says, ‘Remember? You promised to ask before touching my things.’ Sami nods. ‘I did. Will you move it yourself?’ ‘Yes,’ Tao says. The promise leaves the fetching to Tao, not to Sami or the visitor."
        "Tao and Sami remembered their promise about Tao's things."
        :after #("hear-sami")
        :pattern "remember the promise with ?thing")

      (Beat "bring-satchel" "bring-satchel" tao.id
        "Tao goes inside and returns with his small tan satchel. He sets it on the story board beside the page. Its gray trim catches the soft light, and the cloth has a faint smell of wood. ‘The bird can find this house,’ he says. Sami keeps his hands at his sides and asks whether the two marks on the board are ready."
        "Tao brought his satchel from home and placed it on the board."
        :after #("remember-promise")
        :reveal #(#(satchel.id board))
        :pattern "ask ?thing to bring the satchel")

      (Beat "slide-page" "slide-page" sami.id
        "Sami sees the page close to the satchel and tries to make more room. He slides the page with one finger, expecting the board to be wider. Instead it slips off the edge and lands on the street. ‘Oh,’ he says. Tao reaches out, but the page has already settled. Sami pulls his finger back and looks at the narrow edge."
        "Sami's mistaken slide sent the page onto the street."
        :after #("bring-satchel")
        :reveal #(#(page street.id))
        :pattern "make room with ?thing")

      (Beat "notice-fold" "notice-fold" lise.id
        "Lise crouches without touching the page. One corner has folded over the last word of the beginning. ‘I can read most of it, but not that,’ she says. Sami bends to see and admits that he thought there was more board beyond his finger. Tao studies the fold. The word matters to him: it tells the listeners where the light is."
        "Lise noticed that a fold hid the last word."
        :after #("slide-page")
        :pattern "inspect the fold with ?thing")

      (Beat "recover-page" "recover-page" tao.id
        "Tao picks up the page, opens the folded corner, and returns it to the board. ‘Inside,’ he reads. ‘The light is inside.’ The word is legible, though the crease remains. Sami lets out a breath. ‘I made the room smaller instead of bigger.’ Tao smiles at him. ‘Now we know where the edge is.’ The satchel stays where Tao placed it."
        "Tao recovered the page and made the last word readable."
        :after #("notice-fold")
        :reveal #(#(page board))
        :pattern "recover the page with ?thing")

      (Beat "offer-choice" "offer-choice" lise.id
        "Lise points to the stone and the two flat marks. ‘The sun is for Tao's ending; the moon is for Sami's. You're listening too, so slide the stone onto one mark.’ Tao wants the bird to act. Sami wants the bird to be noticed. Neither moves the stone. The page is open again, and both voices wait for the listener's hand."
        "Lise offered the listener a physical choice of who would tell the story."
        :after #("recover-page")
        :pattern "arrange the choice with ?thing")

      (Beat "choose-sun" "choose-sun" stone
        "You slide the stone from the board onto the sun mark. It makes a small scraping sound and comes to rest in the center. Tao sees it and draws a breath; Sami looks at the moon, then nods. ‘You get the last line,’ Sami says. Tao hasn't moved the satchel yet. He looks from its handle to the page before he begins."
        "The listener moved the stone onto the sun mark."
        :after #("offer-choice")
        :group "ending-choice"
        :reveal #(#(stone sun))
        :pattern "slide ?thing to the sun")

      (Beat "lift-satchel" "lift-satchel" tao.id
        "Tao lifts his satchel from the board by its firm handle. He holds it against his side, leaving the page open for Lise to read. ‘This is the house,’ he says, turning the plain face toward her. ‘The bird is right here at the door.’ Sami makes a tiny sound like a bird at a window, and Tao laughs before continuing."
        "Tao lifted his satchel and holds it for his ending."
        :after #("choose-sun")
        :reveal #(#(satchel.id tao.id))
        :pattern "ask ?thing to lift the house")

      (Beat "tao-tells" "tao-tells" tao.id
        "Tao holds the satchel close. ‘The bird pushes the door with its beak. It opens! Inside there's a lamp, and beside it there's a bowl of water.’ He pauses, then adds, ‘The bird drinks, and the person who lives there opens the window for the morning.’ Sami's eyebrows rise. ‘Your bird doesn't wait for anybody.’ ‘No,’ says Tao, smiling."
        "Tao told his ending about the bird opening the door."
        :after #("lift-satchel")
        :pattern "hear the sun ending from ?thing")

      (Beat "sun-end" "sun-end" lise.id
        "Lise reads the beginning once more, then lets Tao's last line follow it. The light is inside; the bird opens the door. ‘I like the sound of that window,’ she says. Sami gives the bird another small chirp, and Tao answers with a laugh. Tao keeps the satchel in his hand. The stone remains on the sun mark beside the board."
        "Lise gave Tao's ending a hearing after the beginning."
        :after #("tao-tells")
        :pattern "close the sun story with ?thing")

      (Beat "choose-moon" "choose-moon" stone
        "You slide the stone from the board onto the moon mark. It makes a small scraping sound and settles near the curved painted edge. Sami sees it and draws a breath; Tao looks at the sun, then nods. ‘Your last line,’ Tao says. He hasn't moved the satchel yet. He touches its handle and considers where the house should stand."
        "The listener moved the stone onto the moon mark."
        :after #("offer-choice")
        :group "ending-choice"
        :reveal #(#(stone moon))
        :pattern "slide ?thing to the moon")

      (Beat "place-satchel" "place-satchel" tao.id
        "Tao takes his satchel by the handle and sets it on the small mat beside the board. Its round edge rests against the mat, with the plain face toward Sami. ‘There's your house,’ Tao says. He moves his hand away. Sami crouches to tell the ending at the bird's height, while Lise holds the edge of the page against the board."
        "Tao moved his satchel from the board onto the mat."
        :after #("choose-moon")
        :reveal #(#(satchel.id mat))
        :pattern "ask ?thing to set the house")

      (Beat "sami-tells" "sami-tells" sami.id
        "Sami crouches beside the mat. ‘The bird waits at the door. Inside, someone sees its shadow through the window and brings a lamp outside. They set a bowl of water beside the bird, and sit with it until morning.’ Tao tilts his head. ‘Your bird didn't even knock.’ ‘No,’ Sami says. ‘Someone looked out.’ Lise smiles at the little house."
        "Sami told his ending about the bird being noticed."
        :after #("place-satchel")
        :pattern "hear the moon ending from ?thing")

      (Beat "moon-end" "moon-end" lise.id
        "Lise reads the beginning once more, then lets Sami's last line follow it. The light is inside; someone brings it out to the waiting bird. ‘I like having someone sit beside it,’ she says. Tao makes a quiet chirp, and Sami answers with another. The satchel remains on the mat, and the stone stays on the moon mark."
        "Lise gave Sami's ending a hearing after the beginning."
        :after #("sami-tells")
        :pattern "close the moon story with ?thing")

      (Beat "ask-bird" "ask-bird" tao.id
        "‘Why a bird?’ Tao considers the question. ‘A person could knock, or call. A little bird has to find another way.’ He hooks one finger in the air like a beak and tries to push an imaginary door. Sami makes the same gesture with two fingers. ‘That's a very big bird,’ Tao says, and both of them laugh."
        "Tao explained why he chose a bird."
        :after #("hear-start")
        :pattern "ask ?thing why a bird")

      (Beat "ask-promise" "ask-promise" sami.id
        "Sami remembers the day he made the promise. He had reached for one of Tao's things to help, without asking first. ‘Tao wanted to decide where it went,’ he says. ‘I said I'd ask next time.’ Tao adds, ‘And I can say no, or move it myself.’ Sami gives him a quick nod. Neither needs to go inside to explain it."
        "Sami described the promise he made to Tao."
        :after #("remember-promise")
        :pattern "ask ?thing about that promise")

      (Beat "ask-edge" "ask-edge" lise.id
        "Lise points along the board's edge. ‘From where Sami stood, the light made it look wider. I saw the page go over before I saw him pull his hand back.’ She holds two fingers a short distance apart. ‘That much room can look like more from the other side.’ Sami studies the board from her place and gives a small, surprised laugh."
        "Lise described how the board's edge looked."
        :after #("slide-page")
        :pattern "ask ?thing about the edge")

      (Beat "ask-cloth" "ask-cloth" tao.id
        "Tao describes the satchel he brought out: tan cloth, gray trim, and a plain face. ‘It doesn't have a picture of a house on it,’ he says. ‘That gives us room to imagine one.’ He remembers the handle in his hand on the way from home. Sami says the round edge makes him think of a small hill as well."
        "Tao described his satchel and its part in the game."
        :after #("bring-satchel")
        :pattern "ask ?thing about the cloth")

      (Beat "ask-listener" "ask-listener" lise.id
        "Lise says she likes hearing the beginning before deciding what an ending needs. ‘Tao's bird has a good strong beak. Sami's person has eyes and a lamp. I can picture either one.’ She taps the board with a knuckle, making a light wooden sound. ‘A listener can have a favorite without making the other ending disappear from someone's head.’"
        "Lise described what she likes in the two ideas."
        :after #("offer-choice")
        :pattern "ask ?thing about listening")
    )
    :rooms [street.id "acorn-row" home.id]
    :closed [home.id]
    :cast {tao.id street.id sami.id street.id lise.id street.id}
    :props {satchel.id home.id board street.id page board stone board
            sun street.id moon street.id mat street.id}
    :local {
      board (Entity "feature" "the story board" #("board")
        "A small board with room for a page and a few things.")
      page (Entity "feature" "the story page" #("page")
        "A page carrying the beginning of a story about a bird and a light.")
      stone (Entity "feature" "the choosing stone" #("stone")
        "A smooth stone, small enough to slide with one finger.")
      sun (Entity "feature" "the sun mark" #("sun")
        "A flat mark painted with a sun.")
      moon (Entity "feature" "the moon mark" #("moon")
        "A flat mark painted with a moon.")
      mat (Entity "feature" "the small mat" #("mat")
        "A small mat beside the story board.")}
    :details {satchel.id "A small tan cloth satchel with gray trim and a firm handle."
              street.id "Elm Turn bends past a grassy verge. The paved walk is open, and the sound of steps carries in the soft air."}
    :aliases {tao.id #("tao") sami.id #("sami") lise.id #("lise")
              satchel.id #("tao satchel" "satchel")}
    :fixtures [satchel.id board page stone sun moon mat]
    :open-holders {board "on" sun "on" moon "on" mat "on"}
    :answers {"where is taos satchel" satchel-place
              "where is the choosing stone" stone-place
              "where is the story page" page-place
              "what was the promise" promise-state
              "who tells the ending" ending-state
              "what happened to the page" page-history}
    :village v))

(setv common
  #("hear the beginning from tao"
    "hear the other ending from sami"
    "remember the promise with tao"
    "ask tao to bring the satchel"
    "make room with sami"
    "inspect the fold with lise"
    "recover the page with tao"
    "arrange the choice with lise"))

(setv sun-route
  #("slide stone to the sun"
    "ask tao to lift the house"
    "hear the sun ending from tao"
    "close the sun story with lise"))

(setv moon-route
  #("slide stone to the moon"
    "ask tao to set the house"
    "hear the moon ending from sami"
    "close the moon story with lise"))

(setv walkthroughs
  {"sun-end" (+ common sun-route)
   "moon-end" (+ common moon-route)})

(setv optional-common
  #("hear the beginning from tao park"
    "ask tao why a bird"
    "go to acorn row"
    "go to elm turn"
    "hear the other ending from sami park"
    "remember the promise with tao"
    "ask sami about that promise"
    "ask tao to bring the satchel"
    "ask tao about the cloth"
    "make room with sami"
    "ask lise about the edge"
    "inspect the fold with lise clay"
    "recover the page with tao"
    "arrange the choice with lise"
    "ask lise about listening"))

(setv optional-walkthroughs
  {"sun-end" (+ optional-common sun-route)
   "moon-end" (+ optional-common moon-route)})

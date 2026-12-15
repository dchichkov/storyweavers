"Two paper fish and a borrowed satchel on Willow Run."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "tara-crow-satchel")
      tara (v.fact "tara-crow")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster")
      street (v.fact "willow-run")
      home (v.fact "kingfisher-25-willow-run"))

(assert (and (= (satchel.one "owner") tara.id)
             (satchel.allowed? "lend" tara.id)
             (satchel.allowed? "shift" tara.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")))
(assert (and (= (get tara.fields "pronouns") "she")
             (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "leat-road" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("tara-crow-satchel" "tara-crow" "liv-aster"
                     "mo-aster" "willow-run" "kingfisher-25-willow-run")
      tray "fish-turn-tray"
      sheet "fish-turn-sheet"
      board "fish-turn-board"
      first-fish "fish-turn-blue"
      second-fish "fish-turn-silver")

(defn satchel-place [w]
  (at-item w satchel.id))

(defn fish-place [w]
  (+ (at-item w first-fish) " " (at-item w second-fish)))

(defn mo-notice [w]
  (cond
    (in "separate-corners" w.story)
    "Mo noticed two paper fish tucked together. You separated them; their places may have changed since then."
    (in "try-fold" w.story)
    "Liv tried to lift what she thought was one fish. Mo is looking at its two corners."
    True
    "Mo has not yet shown you what is tucked inside the satchel."))

(defn tara-choice [w]
  (cond
    (in "return-hand" w.story)
    "Tara chose to have her satchel back now. She has it."
    (in "return-choice" w.story)
    "Tara chose to have her satchel back now. It has not yet been handed to her."
    (in "loan-hand" w.story)
    "Tara offered a later return, Liv agreed, and Liv has the satchel."
    (in "loan-terms" w.story)
    "Tara offered a later return and Liv agreed. The satchel has not yet been handed back to Liv."
    (in "loan-choice" w.story)
    "Tara has offered a later return. Liv has not yet agreed to the time."
    True
    "Tara wants her satchel back now unless she and Liv make a different agreement."))

(defn display-plan [w]
  (cond
    (in "return-arrange" w.story)
    "The two fish are on the board on Willow Run."
    (in "return-lift" w.story)
    "The fish are on the sheet. Mo plans to arrange them on the board."
    (in "loan-hand" w.story)
    "Liv has the satchel with the two fish inside. She plans to carry them to the bend for the display."
    (in "loan-pack" w.story)
    "The fish are packed in the satchel, ready for Liv to carry to the bend."
    (in "display-talk" w.story)
    "Liv wants to show the fish at the bend. Tara has pointed out that the board can be used here instead."
    True
    "Liv wants to show the paper fish, but the display is not ready."))

(defn loan-time [w]
  (cond
    (in "loan-terms" w.story)
    "Liv agreed to bring the satchel back to Tara after the display at the bend, before Tara goes home."
    (in "loan-choice" w.story)
    "Tara has offered Liv more time, but Liv has not yet agreed to the return."
    (in "return-choice" w.story)
    "Tara chose to have the satchel back now, rather than offer more time."
    True
    "The time Tara and Liv first agreed has arrived. They have not agreed on a later return."))

(setv story-type
  (connected-story
    "The Fish Inside the Fish"
    street.id
    "Liv tips Tara's cream satchel toward a tray on Willow Run. A blue paper corner catches at the opening. ‘Oh,’ Liv says. ‘I said I'd give it back now, and I haven't finished with it.’ Tara holds out a hand, then stops. Mo is looking at the corner. A breeze rattles a loose sheet beside a small display board."
    "Help the three find out what is in the satchel, then return it now or make a new agreement."
    {"return-end" #("satchel-returned" "Tara has her satchel, and the two fish are displayed on the board here.")
     "loan-end" #("loan-extended" "Liv carries the fish in Tara's satchel under their new agreement.")}
    #(
      (Beat "steady-tray" "steady-tray" liv.id
        "You steady the tray against the breeze. Liv lowers the satchel onto it, taking care not to pull the blue paper corner. ‘Thanks. I borrowed this to carry our fish to the bend,’ she says. Tara watches the satchel land. Mo puts a finger near the opening, then waits for a better look. The loose sheet settles against the tray."
        "Liv placed the borrowed satchel on the tray."
        :reveal #(#(satchel.id tray))
        :pattern "steady the tray with ?thing")

      (Beat "try-fold" "try-fold" liv.id
        "Liv slides the sheet under the blue corner and tries to lift the fish without creasing it. The corner catches, and the paper stays in the satchel. ‘Just one left,’ she says. ‘I can fold the sheet around it.’ Mo leans closer. ‘Wait. That corner has another corner under it.’ Liv stops pulling and lets the sheet lie flat."
        "Liv's attempt left the paper in the satchel; Mo noticed another corner."
        :after #("steady-tray")
        :pattern "try the fold with ?thing")

      (Beat "separate-corners" "separate-corners" mo.id
        "Mo points to a silver edge inside the blue one. You hold the satchel open while they ease the papers apart. Two fish come out, one blue and one silver, and rest side by side on the tray. Liv blinks. ‘Two! I was going to fold them as one.’ Mo smiles. ‘The little tail was hiding.’ Tara laughs softly."
        "Mo found two fish, one inside the other; both are now on the tray."
        :after #("try-fold")
        :reveal #(#(first-fish tray) #(second-fish tray))
        :pattern "separate the corners with ?thing")

      (Beat "due-talk" "due-talk" tara.id
        "Tara touches the gray trim of her satchel. ‘I said Liv could use it until now. I want it for my things when I go home.’ She looks at the two fish and then at Liv. ‘I could have it back now, or we could talk about a little longer. Please ask me before deciding.’ Liv nods and keeps her hands at her sides."
        "Tara explained when the first loan was due."
        :after #("separate-corners")
        :pattern "ask ?thing when the satchel is due")

      (Beat "display-talk" "display-talk" liv.id
        "‘I wanted to show the fish at the bend,’ Liv says. ‘The satchel would keep them together on the way.’ Tara points to the board beside the tray. ‘Or we could put them here. People can see them from the path.’ Mo holds up two fingers. ‘Both fish.’ Liv grins. The board and the empty sheet are within reach."
        "Liv and Tara found two different places to show the fish."
        :after #("due-talk")
        :pattern "ask ?thing about the display")

      (Beat "return-choice" "return-choice" tara.id
        "You point to the board and ask Tara whether she wants the satchel back now. ‘Yes, please,’ she says. ‘Let's show the fish here instead.’ Liv looks toward the bend, then at the board. ‘That will work. I can visit the bend another time.’ The satchel is still on the tray, and the fish are still beside it."
        "Tara chose the return and the nearby board."
        :after #("display-talk") :group "fish-choice"
        :pattern "choose the return with ?thing")

      (Beat "return-lift" "return-lift" mo.id
        "You slide the sheet beneath the two fish while Mo holds its other edge. Together you lift the fish onto the sheet and settle it on the tray. The silver tail catches the light; the blue one lies just beside it. ‘Now they can go together without the bag,’ Mo says. The satchel remains where Liv set it."
        "The two fish are on the sheet."
        :after #("return-choice")
        :reveal #(#(first-fish sheet) #(second-fish sheet))
        :pattern "lift the fish with ?thing")

      (Beat "return-hand" "return-hand" tara.id
        "You lift the empty satchel from the tray and hand it to Tara. She takes it by its firm grip and holds it close. ‘That's just when I needed it,’ she says. Liv brushes a paper edge back onto the sheet before the breeze can turn it. Mo stands by the board, ready to choose a place for each fish."
        "Tara has her satchel back."
        :after #("return-lift")
        :reveal #(#(satchel.id tara.id))
        :pattern "return the satchel to ?thing")

      (Beat "return-arrange" "return-arrange" mo.id
        "Mo chooses the blue fish for the top of the board and the silver one below it. You help slide both off the sheet and onto the board. Their tails point in different directions. ‘They swim past each other,’ Mo says. Liv steps back to see them from the path. Tara watches with her satchel in her hand."
        "The two fish are on the board."
        :after #("return-hand")
        :reveal #(#(first-fish board) #(second-fish board))
        :pattern "arrange the fish with ?thing")

      (Beat "return-end" "return-end" tara.id
        "Tara stands beside you to see the board from a little farther away. The silver fish is visible beneath the blue one. ‘I like them here,’ she says. She tucks her satchel against her side, ready for her own things. Liv asks Mo which fish should go first when someone comes to look. ‘Both,’ Mo says, and Liv laughs."
        "Tara kept her satchel and the fish remain on the board."
        :after #("return-arrange")
        :pattern "finish the display with ?thing")

      (Beat "loan-choice" "loan-choice" tara.id
        "You ask Tara whether she would offer Liv a little more time. Tara considers the two fish. ‘All right. Liv can take them to the bend if she brings my satchel back after the display, before I go home.’ She looks at Liv. ‘Can you do that?’ The satchel stays on the tray while Liv thinks about the offer."
        "Tara offered a later return; Liv has not yet agreed."
        :after #("display-talk") :group "fish-choice"
        :pattern "offer more time with ?thing")

      (Beat "loan-terms" "loan-terms" liv.id
        "Liv looks toward the bend and then back at Tara. ‘Yes. I'll bring it to you after we show the fish, before you go home.’ Tara smiles. ‘Then you can use it a little longer.’ Mo points at the two paper tails. ‘They need to go in separately this time.’ Liv holds the satchel open, still resting on the tray."
        "Liv agreed to Tara's later return time."
        :after #("loan-choice")
        :pattern "agree the later time with ?thing")

      (Beat "loan-pack" "loan-pack" mo.id
        "You hold the satchel open while Mo slides the silver fish inside. The blue fish follows, alongside rather than inside it. Liv uses one finger to keep the tails from folding across each other. ‘There,’ says Mo. ‘You can see both corners.’ The satchel is still on the tray, with the two fish inside it."
        "Both fish are packed in the satchel."
        :after #("loan-terms")
        :reveal #(#(first-fish satchel.id) #(second-fish satchel.id))
        :pattern "pack the fish with ?thing")

      (Beat "loan-hand" "loan-hand" liv.id
        "You lift the satchel from the tray and give it to Liv. She takes its grip and checks that the two paper corners are clear of her hand. ‘I'll take the short way to the bend,’ she says. Tara has room to gather her own things before going home. Mo walks a few steps alongside Liv, watching the satchel."
        "Liv has the satchel and the two fish inside."
        :after #("loan-pack")
        :reveal #(#(satchel.id liv.id))
        :pattern "hand the satchel to ?thing")

      (Beat "loan-end" "loan-end" tara.id
        "Tara waves to Mo, who is choosing where the fish should face at the bend. Liv holds the satchel close as she walks a few steps along Willow Run. ‘I'll find you after the display,’ she calls. ‘Before I go home,’ Tara calls back. The empty board stands beside the tray; the fish have a different place to go."
        "Liv carries the fish for the display at the bend."
        :after #("loan-hand")
        :pattern "finish the loan with ?thing")

      (Beat "corner-story" "corner-story" mo.id
        "Mo holds two fingers close together. ‘The silver tail was under the blue tail. I could see a little bit of it.’ They press their fingers together until only one shows. ‘Liv thought it was one fish. Then we pulled the corners apart.’ Liv tries the finger trick and gets both fingers showing at once. Mo laughs."
        "Mo showed how the second tail had been hidden."
        :after #("separate-corners")
        :pattern "ask ?thing about the corners")

      (Beat "satchel-story" "satchel-story" tara.id
        "Tara describes the satchel's cream cloth and gray trim. ‘It feels light even when I carry it by the grip,’ she says. She brushes a little dust from her sleeve. ‘I lent it to Liv for the fish. I like knowing when I'll have it for my things again.’ Her voice is soft, but she looks straight at you."
        "Tara described her satchel and why the return time matters."
        :after #("due-talk")
        :pattern "ask ?thing about the satchel")

      (Beat "fold-story" "fold-story" liv.id
        "‘I was in a hurry to make the sheet fit,’ Liv says. She makes a small fold in the air with her hands. ‘When the paper caught, I thought the tail was bent. Mo saw another edge before I pulled again.’ Mo watches her fingers and shows her where the silver edge had been. ‘Right there,’ Liv says."
        "Liv described her mistaken attempt to lift the fish."
        :after #("separate-corners")
        :pattern "ask ?thing about the fold")

      (Beat "sheet-story" "sheet-story" mo.id
        "Mo spreads their hands as wide as the sheet. ‘It can hold two if they lie next to each other,’ they say. ‘It doesn't have a grip like the satchel, though.’ They curl a finger as if carrying a bag, then open both hands again. ‘For the board, we can slide them. For the bend, the bag is better.’"
        "Mo compared the sheet with the satchel."
        :after #("display-talk")
        :pattern "ask ?thing about the sheet")

      (Beat "return-detail" "return-detail" tara.id
        "Tara turns the satchel's grip in her hand. ‘I'll carry my things in this when I go home,’ she says. She glances at the board and smiles at Mo's choice of directions. ‘The fish don't have to come with me.’ Liv steps aside so Tara can see the lower fish as well as the one at the top."
        "Tara described what she will do with her returned satchel."
        :after #("return-arrange")
        :pattern "ask ?thing about carrying it")

      (Beat "loan-detail" "loan-detail" liv.id
        "Liv points along the street toward the bend. ‘Mo can choose how the fish face when we get there. After that I'll bring the satchel back to Tara, before she goes home.’ Mo points in the other direction and says, ‘The silver one can face this way.’ Liv turns to follow their finger, keeping the satchel in her hand."
        "Liv described the display and the agreed return."
        :after #("loan-hand")
        :pattern "ask ?thing about the bend")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tara.id street.id liv.id street.id mo.id street.id}
    :props {satchel.id liv.id
            tray street.id
            sheet tray
            board street.id
            first-fish satchel.id
            second-fish satchel.id}
    :local {tray (Entity "feature" "the small tray" #("tray")
                   "A small tray with a flat bottom.")
            sheet (Entity "feature" "the loose sheet" #("sheet")
                    "A plain sheet of paper, wide enough for two paper fish.")
            board (Entity "feature" "the display board" #("board")
                    "A small flat board for showing paper fish.")
            first-fish (Entity "feature" "the blue fish" #("blue fish")
                         "A blue paper fish with a pointed tail.")
            second-fish (Entity "feature" "the silver fish" #("silver fish")
                          "A silver paper fish with a little tail.")}
    :details {satchel.id "Tara's small cream cloth satchel has gray trim and a firm grip."
              street.id "The paved path follows Willow Run past the front of Tara's home. A tray and a small display board are beside the path."
              home.id "The Crow home stands off Willow Run."}
    :aliases {tara.id #("tara") liv.id #("liv") mo.id #("mo")
              satchel.id #("satchel")}
    :fixtures [satchel.id tray sheet board first-fish second-fish]
    :open-holders {tray "on" sheet "on" board "on" satchel.id "in"}
    :answers {"where is the satchel" satchel-place
              "where are the fish" fish-place
              "what did mo notice" mo-notice
              "what did tara decide" tara-choice
              "what is the display plan" display-plan
              "when is the satchel due" loan-time
              "where is the sheet" (fn [w] (at-item w sheet))}
    :village v))

(setv common
  #("where is the satchel"
    "steady the tray with liv"
    "where is the satchel"
    "try the fold with liv aster"
    "what did mo notice"
    "separate the corners with mo"
    "where are the fish"
    "ask tara crow when the satchel is due"
    "ask liv about the display"))

(setv return-route
  #("choose the return with tara"
    "what did tara decide"
    "lift the fish with mo aster"
    "where are the fish"
    "where is the satchel"
    "return the satchel to tara"
    "where is the satchel"
    "arrange the fish with mo"
    "where are the fish"
    "finish the display with tara crow"))

(setv loan-route
  #("offer more time with tara crow"
    "when is the satchel due"
    "agree the later time with liv"
    "pack the fish with mo"
    "where are the fish"
    "where is the satchel"
    "hand the satchel to liv aster"
    "where is the satchel"
    "finish the loan with tara"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "loan-end" (+ common loan-route)})

(setv optional-common
  (+ common #("ask mo about the corners"
              "ask tara about the satchel"
              "ask liv about the fold"
              "ask mo about the sheet")))

(setv optional-walkthroughs
  {"return-end"
   (+ optional-common
      #("choose the return with tara"
        "lift the fish with mo"
        "return the satchel to tara"
        "arrange the fish with mo"
        "ask tara about carrying it"
        "finish the display with tara"))
   "loan-end"
   (+ optional-common
      #("offer more time with tara"
        "agree the later time with liv"
        "pack the fish with mo"
        "hand the satchel to liv"
        "ask liv about the bend"
        "finish the loan with tara"))})

"First Flowers in Dovecote, a neighborhood game with two ways to join in."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ula (village.fact "ula-dunn")
      pencil (village.fact "ula-dunn-pencil")
      gloves (village.fact "ula-dunn-gloves")
      start (village.one ula.id "home")
      green (village.one start.id "street")
      pond (village.fact "pond-walk")
      nettle (village.fact "nettle-end")
      dove (village.fact "dove-street")
      spinney (village.fact "church-spinney")
      row (village.fact "pear-tree-row")
      arch (village.fact "stone-arch")
      home (village.fact "dovecote-21-dove-street")
      nell (village.fact "nell-reed")
      hamid (village.fact "hamid-reed")
      jo (village.fact "jo-reed")
      cards "flower-cards"
      board "reed-porch-board"
      plan "jo-game-plan")

(for [[item slot] [[pencil "desk"] [gloves "hook"]]]
  (assert (= (item.one "owner") ula.id))
  (assert (= (village.initial-placement item.id) #(start.id slot)))
  (assert (item.allowed? "take" ula.id)))
(assert (= (get home.fields "address") "21 Dove Street"))
(assert (= (set (home.targets "residents")) #{nell.id hamid.id jo.id}))
(assert (= (set (jo.targets "parent")) #{nell.id hamid.id}))
(for [[from-room to-room] [[nettle dove] [dove spinney] [spinney row] [row arch]]]
  (assert (in to-room.id (from-room.targets "joins"))))

(defn game-answer [world]
  (cond
    (= (.get world.positions plan) jo.id) "Jo is guiding the flower-color walk from Stone Arch. The paper route has come with them."
    (= (.get world.positions plan) board) "Jo is hosting a no-walk game at 21 Dove Street. The flower plan is up on the porch board."
    True "Jo hasn't picked a game yet."))

(setv FirstFlowersInDovecote
  (connected-story
    "First Flowers in Dovecote" start.id
    (+ "You are Ula Dunn, setting out from " start.name ". Jo Reed asked if you would be one of the first people to try their flower-color game. "
       "Last week you told them that you knew the green of a pea shoot and of a dirty copper roof, and neither ought to have to borrow the other's name. "
       "They have been making a list since.")
    "Cross into Dovecote and help Jo try either a walk using colors found along real streets or a seated flower game on the porch."
    {"lead-the-walk" #("colors-along-the-loop" "Jo waits until you catch up. The first rule they call out is that there is no hurry to name a color.")
     "pin-the-seated-game" #("colors-on-the-porch" "Hamid leaves the other chair turned toward the road. It takes a little while, then the first person stops.")}
    #((Beat "gathered" "bring-drawing-kit" start.id
        (+ "You take your pencil from the desk and pull the " (gloves.attribute "hue" "spring-morning")
           " gloves off the hook. You will be able to draw a quick line or hold a card steady, even if the air stays cold.")
        "Ula packed her own pencil and gloves."
        :reveal #(#(pencil.id "pack") #(gloves.id "pack")) :pattern "gather the drawing kit at ?thing")
      (Beat "found-dove" "find-dove-turn" nettle.id
        "At the end of Nettle End you stop where the lawns give way to a low wall. Dove Street goes off just beyond it, with a pavement all the way around the corner. You can put both feet down here to look before you turn."
        "Ula found the actual turn from Nettle End into Dove Street."
        :after #("gathered") :pattern "find the dove street turn at ?thing")
      (Beat "heard-nell" "ask-flower-rule" nell.id
        "Nell is loosening spilled leaf scraps from the rim of a bucket. “Look at the flowers where they are,” she says. “If the game comes back here, I'll lend our empty cards. Then people can turn over the drawing when they've matched it. They don't need a pile of picked flowers.”"
        "Nell offered a set of flower cards and made it clear that nothing growing should be picked."
        :after #("found-dove") :reveal #(#(cards "pack")) :pattern "ask ?thing about flower colors")
      (Beat "heard-hamid" "ask-about-participation" hamid.id
        "Hamid puts a chair against the wall and draws up another so a visitor can still reach the door. “Some of us would like to walk, and somebody will come and ask if there's a version where they can sit,” he says. “Either is a proper game. Let's settle which one we're starting with.” Jo slides a blank sheet toward you."
        "Hamid made a no-walk plan possible. Jo supplied a sheet to write out whichever game they chose."
        :after #("heard-nell") :carry #(pencil.id) :reveal #(#(plan "pack"))
        :pattern "ask ?thing about making room")
      (Beat "chose-loop" "trace-spinney" spinney.id
        "You write down Church Spinney as the first corner, where yellow blossoms show through the bars but you can stand clear of the gate. Start with two yellows, you write, and underline two. Picking one answer is what always spoils the first round."
        "Church Spinney was mapped as a place to stand and compare two shades of yellow."
        :after #("heard-hamid") :carry #(pencil.id plan) :pattern "mark a first color on ?thing")
      (Beat "checked-row" "trace-row" row.id
        "Along Pear Tree Row there is a seam of green where young leaves throw a shadow over one another. You add a second clue in pencil and press the card flat with a gloved hand when it catches the breeze."
        "Pear Tree Row supplied the second color stop."
        :after #("chose-loop") :carry #(pencil.id gloves.id plan) :pattern "look for leaf green along ?thing")
      (Beat "chose-walk" "choose-walk" jo.id
        "Jo reads the sheet at the porch. “Try the two yellows first. I'll meet you at the arch if you want to help me start.” They set off while you fold the route small enough to hold by one corner."
        "Jo chose to lead the walk from Stone Arch."
        :after #("checked-row") :carry #(plan cards) :group "game-choice"
        :reveal #(#(jo.id arch.id) #(cards nell.id)) :pattern "choose the color walk with ?thing")
      (Beat "lead-the-walk" "give-jo-route" arch.id
        "Under the arch, Jo has found the pale shape of a flower that was painted on a shutter. “We might count the shadow as a color as well,” they say. You give them the route and they run their finger back over the first two stops."
        "Jo took the annotated route at Stone Arch to guide the walk. The unused comparison cards stayed with Nell."
        :after #("chose-walk") :carry #(plan)
        :reveal #(#(plan jo.id)) :pattern "give jo the color route at ?thing")
      (Beat "pin-the-seated-game" "set-porch-game" board
        "You write that anyone can stay in the chair and help name the colors on the cards. One glove holds the stack flat until Jo gets the string around it. Together you pin the plan at a height where the person sitting can read it. Jo tests the first card on Hamid. He says leaf green, but waits to hear what else they saw in it."
        "The no-walk game was set out at 21 Dove Street. Jo stayed there to host it."
        :after #("heard-hamid") :carry #(plan cards pencil.id gloves.id) :group "game-choice"
        :reveal #(#(plan board) #(cards board) #(gloves.id board))
        :pattern "set the seated game on ?thing"))
    :rooms [start.id green.id pond.id nettle.id dove.id home.id spinney.id row.id arch.id]
    :cast {nell.id home.id hamid.id home.id jo.id home.id}
    :props {pencil.id None gloves.id None cards None board home.id plan None}
    :local {cards (Entity "item" "Nell's flower cards" #("cards") "Drawings with enough differences to start an argument about shades.")
            plan (Entity "item" "Jo's game plan" #("plan") "A sheet to hold the game's rules or a route through Dovecote.")
            board (Entity "feature" "the porch board" #("board") "Hamid left the board where a person in the chair can see it.")}
    :details {home.id "Two chairs are set back from the access path at 21 Dove Street."
              dove.id "The pavement on Dove Street stays wide past a low wall."
              spinney.id "You can see a patch of yellow at Church Spinney without going through the gate."
              row.id "Overlapping leaves make darker shapes along Pear Tree Row."
              arch.id "A painted flower on a shutter sits partly in the shade at Stone Arch."}
    :open-holders {board "on"}
    :answers {"where will jo hold the game" game-answer
              "where are the flower cards" (fn [world] (at-item world cards :plural True))
              "where are my gloves" (fn [world] (at-item world gloves.id :plural True))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FirstFlowersInDovecote
    {"lead-the-walk" [["Where will Jo hold the game?" "from Stone Arch"]
                      ["Where are the flower cards?" "Nell Reed has"]
                      ["Where are my gloves?" "You're carrying"]]
     "pin-the-seated-game" [["Where will Jo hold the game?" "no-walk game at 21 Dove Street"]
                            ["Where are the flower cards?" "are on the porch board"]
                            ["Where are my gloves?" "are on the porch board"]]}))

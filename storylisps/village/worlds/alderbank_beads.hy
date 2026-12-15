"Kit's four beads become a game about remembering a sequence."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) beads (village.fact "kit-vale-tally-beads") kit (village.fact "kit-vale")
      mei (village.fact "mei-vale") nora (village.fact "nora-vale") home (village.one kit.id "home")
      street (village.one home.id "street") table "bead-game-table" card "bead-game-card" token "bead-game-token")
(assert (= (beads.one "owner") kit.id))
(assert (= (get beads.fields "count") 4))
(assert (= (get beads.fields "use") "count"))
(assert (beads.allowed? "shift" kit.id))
(assert (beads.allowed? "lend" kit.id))
(assert (not (beads.allowed? "take" mei.id)))
(assert (in nora.id (kit.targets "parent")))
(assert (in mei.id (kit.targets "sibling")))
(setv entry-room street.id anchor-facts #("kit-vale-tally-beads" "kit-vale" "mei-vale" "nora-vale" "four-wren-lane" "wren-lane"))
(defn outcome [w]
 (cond (in "together-finished" w.story) "Kit and Mei made a four-part sequence together, moving one bead after each agreed sound."
       (in "guess-finished" w.story) "Kit left one part of a sequence hidden; Mei asked for a repeat and guessed the missing sound."
       True "The players have not yet finished their chosen bead game."))
(defn count-answer [w] (if (in "counted" w.story) "Kit has four beads. Each bead records one completed part, not an answer in advance." "Kit's beads have not yet been counted for the game."))
(setv story-type
 (connected-story "One Bead for Each Part" street.id
  "Outside on Wren Lane, Kit has four tally beads. Mei wants to make a sound sequence for a game; Nora suggests using the beads to keep the number of parts clear. Kit can build the sequence together with Mei, or make one missing part for her to guess. The first game shares each choice; the second keeps one choice secret until the answer."
  "Count Kit's beads, agree how they record a part, and play the version both children choose."
  {"together-finished" #("shared-sequence" "Kit and Mei made a sequence together.") "guess-finished" #("missing-sound" "Mei guessed the missing part after a repeat.")}
  #((Beat "heard" "ask-beads" kit.id
      "Kit brings out his tally beads and sets them on the table. ‘They are mine, and I use them to count. I can move them for the game, or lend them if I agree.’ Mei wants to make a sequence of sounds. Nora suggests deciding whether a bead means a sound is planned or a sound has actually been made."
      "Kit owns the tally beads and offers them for a sound game." :reveal #(#(beads.id table)) :pattern "ask ?thing about the beads")
    (Beat "counted" "count-beads" beads.id
      "Kit touches each bead once: one, two, three, four. Mei counts back from the other end and also gets four. Nora asks what happens if a player pauses before making a sound. Kit leaves the next bead where it is. ‘It moves after the sound, not before,’ he says. The four beads are now a count of completed parts."
      "The four beads will move only after each sound is made." :after #("heard") :pattern "count ?thing")
    (Beat "test" "test-count" mei.id
      "Mei taps the table once. Kit moves one bead aside. She pauses, and he waits without moving another. Then she makes a soft clap and he moves the second bead. Nora asks whether the pause counts as a third sound. ‘No,’ Mei says. They reset the two beads for the real game."
      "Kit and Mei tested a pause without counting it as a sound." :after #("counted") :pattern "test the count with ?thing")
    (Beat "ask-owner-detail" "ask-owner-detail" kit.id
      "Kit says the tally beads belong to him and he brought them out for this game. He can move them himself, or choose to lend them, but Mei should ask before taking them. Mei says she is happy for Kit to keep the count while she makes sounds. Kit agrees to return the beads to their usual place afterward."
      "Kit owns the beads and will move them during the game." :after #("test") :pattern "ask ?thing who owns the beads")
    (Beat "ask-four-detail" "ask-four-detail" kit.id
      "Kit has four beads, so one bead can mark each of four planned parts. Mei asks whether that means every game must have four sounds. “No,” Kit says. “This one will have four parts because we have agreed how to count them.” Nora suggests saying the rule before playing so a pause is not mistaken for another part."
      "The group chose four parts to match Kit’s four beads." :after #("test") :pattern "ask ?thing why four parts")
    (Beat "ask-pause-detail" "ask-pause-detail" mei.id
      "Mei makes a tap, waits, and makes another tap. She asks whether the waiting is a sound. Kit says not in their first practice: he moves a bead after each tap, not for the silence between. If a later guessing game treats a gap as a planned part, they must say so before starting."
      "An ordinary pause is not a counted sound unless the game explicitly makes it a part." :after #("test") :pattern "ask ?thing about a pause")
    (Beat "ask-repeat-detail" "ask-repeat-detail" mei.id
      "Mei wants to hear a sequence again if she is unsure. Kit agrees to one repeat in the guessing game and asks to reset the beads first so the repeat is not counted as four extra parts. Nora offers to hold the answer card closed until after the guess. Mei says a repeat makes the game feel possible without revealing the answer."
      "The guessing game allows one repeat with the beads reset." :after #("test") :pattern "ask ?thing about a repeat")
    (Beat "ask-card-detail" "ask-card-detail" nora.id
      "Nora offers a card for either a written shared order or a hidden answer. She will not turn the card over early if Kit asks her to hold it. Mei asks whether the card chooses the answer. “No,” Nora says. “The players make the rule; the card helps us remember what they agreed.”"
      "Nora can hold a shared order or a hidden answer card." :after #("test") :pattern "ask ?thing about the card")
    (Beat "ask-sound-detail" "ask-sound-detail" mei.id
      "Mei tries a soft tap and a clap that can both be heard without shouting. Kit asks whether two sounds that are nearly the same would make the game harder. Mei says they can choose different ones for this round and make a harder sequence another time. Nora can hear both from her seat."
      "The players can use distinct soft taps and claps." :after #("test") :pattern "ask ?thing what sounds to use")
    (Beat "ask-quiet-detail" "ask-quiet-detail" kit.id
      "Kit explains that a missing-sound game can have a planned quiet gap. He will move a bead after the gap because it occupies one of the four game parts, not because silence is a sound. Mei asks him to say that before starting. Kit agrees; the ordinary pause rule and the special gap rule should not be mixed up."
      "A planned gap counts as a game part, not as an audible sound." :after #("test") :pattern "ask ?thing about a quiet gap")
    (Beat "ask-together-detail" "ask-together-detail" mei.id
      "Mei likes choosing each sound with Kit because she knows what will happen before it begins. Kit says he enjoys a surprise, so a shared sequence gives that up for today. They can still take turns making the sounds and checking the beads together. Nora says neither player needs to give up the other game forever."
      "A shared sequence gives both players a voice but no hidden surprise." :after #("test") :pattern "ask ?thing about a shared sequence")
    (Beat "ask-guess-detail" "ask-guess-detail" kit.id
      "Kit likes choosing one missing sound and letting Mei work it out. He understands that Mei will not choose that part herself. Mei says she is willing to try if the number of parts is clear and she can request a repeat. Kit agrees to show a bead after the gap so she knows where the missing part belongs."
      "The guessing game adds surprise but reserves one choice for Kit." :after #("test") :pattern "ask ?thing about a hidden answer")
    (Beat "ask-table-detail" "ask-table-detail" nora.id
      "Nora clears a dry space on the table for the four beads. She moves her cup away so no bead can roll into it. Kit chooses one side for uncounted beads and the other for completed parts. Mei checks she can see the movement from her seat without reaching across Kit."
      "The beads have visible starting and counted sides on the table." :after #("test") :pattern "ask ?thing about the table")
    (Beat "ask-error-detail" "ask-error-detail" kit.id
      "Kit says a player may stop and reset rather than forcing the sequence onward. Mei asks whether asking for a repeat counts as a mistake. “No,” Kit says. “It is part of the guessing rule.” Nora can keep the card safe while the beads are reset, so an accidental tap does not reveal a hidden answer."
      "The players can reset and a requested repeat is allowed." :after #("test") :pattern "ask ?thing what happens after a mistake")
    (Beat "ask-vol-detail" "ask-vol-detail" nora.id
      "Nora asks the children to make sounds at a level everyone finds comfortable. Kit tests a soft clap, and Mei hears it. Mei tests a table tap, and Nora hears that too. They do not need a shout to distinguish the sounds. If someone cannot hear one, the group can agree on a different signal."
      "Soft distinct sounds work for the group, and signals can be changed." :after #("test") :pattern "ask ?thing about loudness")
    (Beat "ask-handoff-detail" "ask-handoff-detail" kit.id
      "Kit says he may lend his beads for a turn if asked, but he prefers to keep them for this game and move them when Mei makes a sound. Mei agrees; she still chooses sounds or guesses the missing one. Nora will not shift the beads while holding the card. Kit keeps responsibility for his own item."
      "Kit keeps and moves his beads while the others have their own roles." :after #("test") :pattern "ask ?thing about lending")
    (Beat "ask-ending-detail" "ask-ending-detail" mei.id
      "Mei says four completed parts should end the round, unless someone stops sooner. In the guessing game, the answer is shown after the guess; in the shared version there is no secret card to reveal. Kit likes that the same four beads can count parts under two clearly different rules. They will reset before another round."
      "The round ends after four parts or an earlier stop." :after #("test") :pattern "ask ?thing how the game ends")
    (Beat "choice" "ask-choice" kit.id
      "Kit offers two games. They can choose four sounds together, with no hidden answer, or he can hide one part and let Mei guess after hearing the others. Mei likes a surprise but wants to be able to ask for a repeat. Kit agrees in either version. Nora says she can keep the card without giving the answer away."
      "The children can share every choice or play a missing-sound guessing game." :after #("test") :pattern "ask ?thing about the two games")
    (Beat "together-choice" "choose-together" mei.id
      "Mei chooses a shared sequence. Kit keeps his beads but offers to move them as each sound happens. Mei suggests a tap and Kit suggests a clap. They write those two in order on a card, leaving two spaces for choices they will make together. There will be no secret answer in this version."
      "Mei chose a shared sequence and the players agreed the first two parts." :after #("choice") :group "game" :reveal #(#(card table)) :pattern "choose a shared sequence with ?thing")
    (Beat "together-plan" "choose-sounds" kit.id
      "Kit proposes a second tap; Mei asks for a pause before it so the two taps do not run together. Nora reminds them that the pause is not a sound. They choose a final soft clap and say the four parts slowly: tap, clap, tap, clap. Kit resets the beads to one side, ready to move one after each part."
      "The shared sequence has four sounds; a pause is not counted." :after #("together-choice") :pattern "choose the sounds with ?thing")
    (Beat "together-finished" "play-together" mei.id
      "Mei taps, Kit claps, Mei taps, and Kit claps. After each sound Kit moves one bead. All four beads are on the counted side at the end. Mei says she likes knowing the plan; Kit says he missed having a surprise, but they can play a guessing round another time. Nora keeps the card with the agreed order."
      "The children made four agreed sounds and Kit moved four beads." :after #("together-plan") :reveal #(#(beads.id kit.id) #(card nora.id)) :pattern "play the shared sequence with ?thing")
    (Beat "guess-choice" "choose-guess" mei.id
      "Mei chooses the missing-sound game. Kit keeps one part hidden on a folded card and gives Nora the card to hold. Mei may ask for one repeat before guessing. Kit will still move a bead after each of the four parts, including the quiet gap where the missing sound belongs. The gap is a game part here, not a sound they heard."
      "Mei chose a hidden part and may ask for one repeat." :after #("choice") :group "game" :reveal #(#(card nora.id) #(token table)) :pattern "choose the missing sound with ?thing")
    (Beat "guess-test" "play-clues" kit.id
      "Kit taps, claps, leaves a quiet gap, then claps. He moves one bead after each of the four planned parts, including the gap. Mei asks for her repeat; Kit resets and plays the same order again. She says the gap might be a tap and places a token by that answer. Nora keeps the folded card closed until Kit asks her to open it."
      "Kit played four parts with a quiet gap and repeated them at Mei's request." :after #("guess-choice") :pattern "hear the clues from ?thing")
    (Beat "guess-finished" "reveal-sound" nora.id
      "Nora opens the card: the missing part was a tap. Mei checks the token and laughs. ‘The repeat helped.’ Kit says he liked the surprise; Mei says the quiet gap needed a different rule from the shared game. They reset the beads and leave the card with Nora. The answer was hidden until the guess, so Mei did not choose that part herself."
      "Mei guessed the hidden tap after a repeat; Kit's four beads are reset." :after #("guess-test") :reveal #(#(beads.id kit.id) #(card nora.id) #(token mei.id)) :pattern "reveal the missing sound with ?thing"))
  :rooms [street.id] :cast {kit.id street.id mei.id street.id nora.id street.id}
  :props {beads.id kit.id table street.id card None token None}
  :local {table (Entity "feature" "the bead game table" #("table") "A table for arranging Kit's four beads.") card (Entity "item" "the sequence card" #("card") "A card for the shared order or hidden answer.") token (Entity "item" "the answer token" #("token") "A token for Mei's guess.")}
  :fixtures [beads.id table card token] :open-holders {table "on"} :aliases {kit.id #("kit") mei.id #("mei") nora.id #("nora") beads.id #("beads")}
  :answers {"how did the bead game end" outcome "how many beads are there" count-answer "where are the beads" (fn [w] (at-item w beads.id True)) "where is the sequence card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"together-finished" #("ask kit about the beads" "count beads" "test the count with mei" "ask kit about the two games" "choose a shared sequence with mei" "choose the sounds with kit" "play the shared sequence with mei")
 "guess-finished" #("ask kit about the beads" "count beads" "test the count with mei" "ask kit about the two games" "choose the missing sound with mei" "hear the clues from kit" "reveal the missing sound with nora")})
(setv optional-walkthroughs {"guess-finished" #("ask kit about the beads" "count beads" "test the count with mei" "ask kit who owns the beads" "ask kit why four parts" "ask mei about a pause" "ask mei about a repeat" "ask nora about the card" "ask mei what sounds to use" "ask kit about a quiet gap" "ask mei about a shared sequence" "ask kit about a hidden answer" "ask nora about the table" "ask kit what happens after a mistake" "ask nora about loudness" "ask kit about lending" "ask mei how the game ends" "ask kit about the two games" "choose the missing sound with mei" "hear the clues from kit" "reveal the missing sound with nora")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

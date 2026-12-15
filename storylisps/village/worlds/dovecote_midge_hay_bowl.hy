"A welcome that nearly takes the whole path."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bowl (v.fact "dovecote-midge-hay-bowl")
      em (v.fact "em-daw")
      ivo (v.fact "ivo-daw")
      nell (v.fact "nell-reed")
      midge (v.fact "dovecote-midge")
      home (v.fact "dovecote-23-church-spinney")
      road (v.fact "church-spinney"))

(assert (and (= (bowl.attribute "base") "clay")
             (= (bowl.one "owner") em.id)
             (= (bowl.one "used-with") midge.id)))
(assert (bowl.allowed? "shift" em.id))
(assert (and (= (get em.fields "pronouns") "they")
             (= (get ivo.fields "pronouns") "he")
             (= (get nell.fields "pronouns") "she")
             (= (get midge.fields "pronouns") "it")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in "pear-tree-row" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("dovecote-midge-hay-bowl" "em-daw" "ivo-daw"
                     "nell-reed" "dovecote-midge"
                     "dovecote-23-church-spinney" "church-spinney")
      verge "midge-welcome-verge"
      walk "midge-welcome-walk"
      patch "midge-welcome-patch"
      tray "midge-welcome-tray"
      stand "midge-welcome-stand"
      ledge "midge-welcome-ledge"
      mat "midge-welcome-mat"
      sheet "midge-welcome-sheet")

(defn bowl-place [w] (at-item w bowl.id))
(defn sheet-place [w] (at-item w sheet))
(defn stand-place [w] (at-item w stand))

(defn arrival-state [w]
  (if (in "late-arrival" w.story)
    "Em came out of the house with Midge's bowl. They had stopped to fetch it before coming to meet Ivo."
    "Em has not come out to meet Ivo yet."))

(defn path-state [w]
  (cond
    (in "clear-path" w.story)
    "The stand is back on the verge, leaving the paved walk clear."
    (in "try-stand" w.story)
    "The stand is on the paved walk. There is not enough room to pass it comfortably."
    True
    "The stand is on the verge and the paved walk is clear."))

(defn welcome-state [w]
  (cond
    (in "finish-display" w.story)
    "The welcome is open on the stand, where Em can see it from the street."
    (in "finish-fold" w.story)
    "The welcome is folded on the ledge, ready for Em to carry inside."
    (in "fold-sheet" w.story)
    "The sheet is folded on the ledge; Em has not yet finished with the bowl."
    (in "raise-sheet" w.story)
    "The sheet is open on the stand; Em has not yet finished with the bowl."
    (in "choose-display" w.story)
    "Ivo chose the open display, but the sheet is still on the tray."
    (in "choose-fold" w.story)
    "Ivo chose a folded welcome, but the sheet is still on the tray."
    (in "rescue-sheet" w.story)
    "The sheet is on the tray. Ivo has not yet chosen where to finish the welcome."
    True
    "The sheet has fallen onto the patch beside the walk."))

(defn bowl-plan [w]
  (cond
    (in "return-bowl" w.story)
    "Em carried the bowl back inside. Midge can have it there."
    (in "rest-bowl" w.story)
    "Em set the bowl on the clean mat outside so they can give it another wipe."
    (in "choose-display" w.story)
    "Em plans to carry the bowl inside; they have not moved it there yet."
    (in "choose-fold" w.story)
    "Em plans to set the bowl on the mat; they have not set it down yet."
    (in "late-arrival" w.story)
    "Em is holding the bowl and wants to wipe it before it goes back to Midge."
    True
    "Em has not brought Midge's bowl outside."))

(setv story-type
  (connected-story
    "Midge's Bowl and the Flying Welcome"
    road.id
    "A sheet of paper hits Nell's hat and drops beside the paved walk on Church Spinney. Ivo gives a surprised laugh, then sees the wet mark his boot nearly left on his bright WELCOME. He and Nell are making a surprise for Em, who has just come home from work. The paper, a small stand and the open path all need attention before Em comes out again."
    "Help Ivo give Em a welcome without leaving the stand in the public walk."
    {"finish-display" #("welcome-on-stand" "The open welcome stays on its stand, and Midge's bowl is back inside.")
     "finish-fold" #("welcome-on-ledge" "The folded welcome stays on the ledge, and Midge's bowl rests on the clean mat.")}
    #(
      (Beat "rescue-sheet" "rescue-sheet" ivo.id
        "You catch the sheet before another gust can take it. Ivo holds the tray still while you lay the paper on it, clear of the damp edge of the patch. The blue letters run nearly from side to side. ‘I made them big so Em would see them at once,’ he says. Nell presses one corner with a finger until the air is still."
        "The welcome sheet moved from the patch to the tray."
        :reveal #(#(sheet tray))
        :pattern "rescue the sheet with ?thing")

      (Beat "try-stand" "try-stand" ivo.id
        "Ivo lifts the little stand from the verge and sets it in the middle of the paved walk. ‘There! Em can't miss it.’ Nell steps back to see. Her smile slowly disappears when she tries to pass: her satchel brushes one side, and she has to turn. Ivo's bright idea has made a narrow place where there was a clear way through."
        "Ivo's first position for the stand made the walk narrower."
        :after #("rescue-sheet") :reveal #(#(stand walk))
        :pattern "try the stand with ?thing")

      (Beat "late-arrival" "late-arrival" nell.id
        "The door at number 23 opens. Em comes out carrying Midge's brown clay bowl, later than Ivo expected. They stop at the stand and turn sideways to pass, holding the bowl close. ‘I went back for this,’ they say. A little hay clings to its round edge. Ivo opens his mouth, then closes it; the surprise is already in plain sight."
        "Em arrived with the bowl and had to turn to pass the stand."
        :after #("try-stand")
        :reveal #(#(em.id road.id) #(bowl.id em.id) #(mat verge))
        :pattern "welcome the late arrival with ?thing")

      (Beat "clear-path" "clear-path" nell.id
        "At Nell's quiet ‘This way,’ you take one end of the stand and she takes the other. Together you lift it back onto the verge. Em can walk straight past now, and the bowl stays in their hands. Ivo looks at the space where the stand was. ‘I thought the middle was the best place,’ he says. ‘I didn't try walking through.’"
        "You and Nell moved the stand off the paved walk."
        :after #("late-arrival") :reveal #(#(stand verge))
        :pattern "clear the walk with ?thing")

      (Beat "hear-em" "hear-em" em.id
        "Em turns the bowl in their hands. Its plain clay is dull brown, with a gray trim. ‘I wanted to wipe the edge before I put it back for Midge,’ they say. ‘I can finish outside, or carry it in and finish there.’ They look at the blue letters on the tray. ‘I didn't expect a welcome, even a flying one.’"
        "Em explained why they brought Midge's bowl outside."
        :after #("clear-path") :pattern "hear the bowl plan from ?thing")

      (Beat "consider-welcome" "consider-welcome" ivo.id
        "Ivo wants the letters standing tall. Nell suggests folding the sheet instead: a smaller welcome would not catch so much wind, and Em could carry it inside. ‘But then it won't look like a big surprise,’ Ivo says. Em smiles. ‘I can see the work you put into it either way.’ Ivo asks you to help him settle on one."
        "Ivo considered an open display and a folded welcome."
        :after #("hear-em") :pattern "weigh the welcome with ?thing")

      (Beat "choose-display" "choose-display" ivo.id
        "‘Let's keep it big,’ Ivo says when you point toward the stand on the verge. He likes the way the blue letters can be read from a few steps away. Em offers to take the bowl inside before coming back to see it. The sheet is still flat on the tray; Ivo waits for you to help lift it."
        "Ivo chose the open display without moving the sheet."
        :after #("consider-welcome") :group "welcome-choice"
        :pattern "choose the open welcome with ?thing")

      (Beat "raise-sheet" "raise-sheet" ivo.id
        "You lift the sheet from the tray and hold it against the stand. Ivo slips its top edge under the two clips already on the frame. The paper moves in the breeze but stays open, blue letters facing the street. He steps back onto the verge to read it. ‘That's what I wanted Em to see,’ he says, very softly."
        "You and Ivo moved the welcome sheet onto the stand."
        :after #("choose-display") :reveal #(#(sheet stand))
        :pattern "raise the sheet with ?thing")

      (Beat "return-bowl" "return-bowl" em.id
        "Em wipes the edge of the bowl with their cloth, carries it through their door and sets it back inside for Midge. They return to the street without the bowl. ‘It can stay where it belongs while I look at this,’ they say. Ivo holds his breath as Em reads the large blue letters. The stand remains on the verge, not in their way."
        "Em returned Midge's bowl inside and came back out."
        :after #("raise-sheet") :reveal #(#(bowl.id home.id))
        :pattern "return the bowl with ?thing")

      (Beat "finish-display" "finish-display" em.id
        "Em reads the welcome aloud, giving each big letter its own careful place. Ivo begins to laugh halfway through, and Nell joins him. ‘I saw the paper fly before I saw the words,’ Em says, ‘but I like the words best.’ The sheet stays open on the stand. A passerby has room to continue along the paved walk."
        "Em received the open welcome on the stand."
        :after #("return-bowl") :pattern "share the open welcome with ?thing")

      (Beat "choose-fold" "choose-fold" ivo.id
        "Ivo looks once more at the tall stand, then nods toward the ledge. ‘All right. It can be small on the outside and big when Em opens it.’ Em offers to rest the bowl on the clean mat while they finish wiping it. Neither the bowl nor the sheet has moved yet. Nell holds the tray steady for you."
        "Ivo chose the folded welcome without moving the sheet."
        :after #("consider-welcome") :group "welcome-choice"
        :pattern "choose the folded welcome with ?thing")

      (Beat "fold-sheet" "fold-sheet" ivo.id
        "You fold the sheet along Ivo's careful pencil line. He folds the other half, so the blue letters are hidden inside, then you lay it on the little ledge beside the tray. The wind lifts one corner but cannot open it. ‘Now Em gets to open it,’ he says. His first disappointment gives way to a quick smile."
        "You and Ivo folded the welcome and placed it on the ledge."
        :after #("choose-fold") :reveal #(#(sheet ledge))
        :pattern "fold the sheet with ?thing")

      (Beat "rest-bowl" "rest-bowl" em.id
        "Em sets Midge's bowl on the clean mat at the edge of the verge and wipes the round rim once more. In the soft light they spot a small piece of hay still caught there and brush it away. ‘I missed that inside,’ they say. They leave the bowl on the mat for the moment and turn toward Ivo's folded paper."
        "Em placed the bowl on the clean mat and wiped its edge."
        :after #("fold-sheet") :reveal #(#(bowl.id mat))
        :pattern "rest the bowl with ?thing")

      (Beat "finish-fold" "finish-fold" em.id
        "Em opens the folded sheet on the ledge. The big blue welcome appears all at once, and Ivo makes a small, proud sound. ‘That was a surprise after all,’ Em says. They fold it again so they can take it inside later. The bowl rests on its mat, the paper stays on the ledge, and the paved walk is clear."
        "Em opened and folded the welcome again on the ledge."
        :after #("rest-bowl") :pattern "share the folded welcome with ?thing")

      (Beat "ask-ivo-welcome" "ask-ivo-welcome" ivo.id
        "‘Em's had a long day,’ Ivo says, keeping his voice low even though the door is shut. ‘I wanted them to come out and see something good.’ He points at the sheet beside the walk, then at the stand Nell brought. The letters took him a long time. He doesn't want a wet boot to turn the blue into a blur."
        "Ivo wanted a bright surprise for Em."
        :pattern "ask ?thing about the welcome")

      (Beat "ask-nell-wind" "ask-nell-wind" nell.id
        "Nell touches her hat where the paper struck it. ‘I should have held that corner,’ she says with a smile for Ivo. She had brought the little stand because he wanted the words high enough to read. A gust is easy to miss when it is quiet between breaths. She glances at the trees before speaking again, and this time holds her hat."
        "Nell remembered the gust and the flying sheet."
        :pattern "ask ?thing about the gust")

      (Beat "ask-ivo-letters" "ask-ivo-letters" ivo.id
        "Ivo traces a letter in the air with one finger. ‘The W was the hard one. I kept making one side shorter.’ He tried again on the same sheet and chose the blue line he liked best. ‘If Em looks close, they'll see the first line too.’ He sounds a little worried, then decides he likes that both lines are there."
        "Ivo described making the blue letters."
        :after #("rescue-sheet") :pattern "ask ?thing about the letters")

      (Beat "ask-nell-space" "ask-nell-space" nell.id
        "‘I saw how Ivo's stand looked from one side,’ Nell says. ‘I didn't try walking past it either, not until it was in the middle.’ She turns her shoulder as she did then, showing how her satchel brushed the frame. ‘A welcome can be easy to see and still leave someone a way through. I should have noticed sooner.’"
        "Nell described how she found the stand too close."
        :after #("clear-path") :pattern "ask ?thing about passing")

      (Beat "ask-em-clay" "ask-em-clay" em.id
        "‘The bowl is clay,’ Em says. ‘It's light enough for me to carry in one hand, though I like to keep the other hand free when I open the door.’ They explain that the bowl is Midge's hay bowl and that they brought it out to wipe the edge. ‘A bit of hay can cling there even when the bowl looks clean.’"
        "Em described Midge's light clay hay bowl."
        :after #("late-arrival") :pattern "ask ?thing about the clay bowl")

      (Beat "ask-em-midge" "ask-em-midge" em.id
        "Em smiles at the mention of Midge. ‘It likes hay, and it knows the sound of a rustle,’ they say. ‘I left it inside while I came out to meet you.’ They make a small rustling sound with their fingers, then stop and listen to Ivo's laugh. Em says they will see to Midge when they go back in."
        "Em spoke about Midge, which stayed inside."
        :after #("late-arrival") :pattern "ask ?thing about midge")

      (Beat "ask-ivo-surprise" "ask-ivo-surprise" ivo.id
        "‘I wanted Em to see it before they saw me,’ Ivo says. ‘That part didn't work.’ He presses his lips together, thinking, then adds, ‘But they didn't know what the letters said until they looked.’ Nell tells him she heard Em laugh at the flying sheet. Ivo laughs too, though he still sounds a little sorry about his first plan."
        "Ivo described the surprise he had imagined."
        :after #("late-arrival") :pattern "ask ?thing about the surprise")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ivo.id road.id nell.id road.id em.id home.id}
    :props {bowl.id home.id
            verge road.id walk road.id patch verge tray verge stand verge
            ledge verge mat None sheet patch}
    :local {
      verge (Entity "feature" "the grassy verge" #("verge")
              "A grassy edge beside the paved walk.")
      walk (Entity "feature" "the paved walk" #("walk" "path")
             "The public walk runs along Church Spinney.")
      patch (Entity "feature" "the clear patch" #("patch")
              "A small patch beside the paved walk.")
      tray (Entity "feature" "the paper tray" #("tray")
             "A shallow tray with room for a sheet of paper.")
      stand (Entity "feature" "the welcome stand" #("stand" "frame")
              "A little frame with two clips for a sheet of paper.")
      ledge (Entity "feature" "the paper ledge" #("ledge")
              "A low, flat ledge beside the tray.")
      mat (Entity "feature" "the clean mat" #("mat")
            "Em's clean mat has room for Midge's bowl.")
      sheet (Entity "feature" "the welcome sheet" #("sheet" "paper")
              "A sheet with large blue letters and a careful pencil line.")}
    :details {
      bowl.id "Midge's light brown clay hay bowl has gray trim and a round edge."
      em.id "Em has a bright voice and a quick smile."
      ivo.id "Ivo has blue eyes and a quick smile."
      nell.id "Nell speaks quietly and carries a satchel."
      road.id "Church Spinney has a paved walk and a grassy verge."
      home.id "The Daw home stands on Church Spinney."}
    :aliases {em.id #("em") ivo.id #("ivo") nell.id #("nell")
              bowl.id #("bowl" "hay bowl")}
    :fixtures [bowl.id verge walk patch tray stand ledge mat sheet]
    :open-holders {verge "on" walk "on" patch "on" tray "on"
                   stand "on" ledge "on" mat "on"}
    :answers {"where is the bowl" bowl-place
              "where is the sheet" sheet-place
              "where is the stand" stand-place
              "has em arrived" arrival-state
              "is the walk clear" path-state
              "what happened to the welcome" welcome-state
              "what is the bowl plan" bowl-plan}
    :village v))

(setv common
  #("ask ivo about the welcome"
    "where is the sheet"
    "rescue the sheet with ivo"
    "where is the sheet"
    "where is the stand"
    "try the stand with ivo"
    "where is the stand"
    "where is the bowl"
    "welcome the late arrival with nell"
    "where is the bowl"
    "where is the stand"
    "clear the walk with nell"
    "where is the stand"
    "hear the bowl plan from em"
    "weigh the welcome with ivo"))

(setv walkthroughs
  {"finish-display"
   (+ common
      #("choose the open welcome with ivo"
        "where is the sheet"
        "raise the sheet with ivo"
        "where is the sheet"
        "where is the bowl"
        "return the bowl with em"
        "where is the bowl"
        "share the open welcome with em"))
   "finish-fold"
   (+ common
      #("choose the folded welcome with ivo"
        "where is the sheet"
        "fold the sheet with ivo"
        "where is the sheet"
        "where is the bowl"
        "rest the bowl with em"
        "where is the bowl"
        "share the folded welcome with em"))})

(setv optional-walkthroughs
  {"finish-fold"
   (+ common
      #("ask nell about the gust"
        "ask ivo about the letters"
        "ask nell about passing"
        "ask em about the clay bowl"
        "ask em about midge"
        "ask ivo about the surprise"
        "choose the folded welcome with ivo"
        "what happened to the welcome"
        "fold the sheet with ivo"
        "what happened to the welcome"
        "rest the bowl with em"
        "what is the bowl plan"
        "share the folded welcome with em"))})

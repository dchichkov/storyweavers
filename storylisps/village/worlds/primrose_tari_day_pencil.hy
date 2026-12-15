"A welcome catches the wind on Rose Bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "tari-day-pencil")
      tari (v.fact "tari-day")
      will (v.fact "will-day")
      dian (v.fact "dian-webb")
      home (v.fact "primrose-27-rose-bend")
      street (v.fact "rose-bend")
      road "primrose-road"
      sheet "tari-welcome-sheet"
      patch "tari-welcome-patch"
      ledge "tari-welcome-ledge"
      frame "tari-welcome-frame"
      stone "tari-welcome-stone")

(assert (and (= (pencil.one "owner") tari.id)
             (= (pencil.attribute "base") "wood")
             (pencil.allowed? "lend" tari.id)))
(assert (and (= (get tari.fields "pronouns") "he")
             (= (get will.fields "pronouns") "he")
             (= (get dian.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (pencil.one "kept-at") home.id)))
(assert (and (in dian.id (tari.targets "neighbor"))
             (= (get tari.fields "role") "baker")))
(assert (and (in road (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("tari-day-pencil" "tari-day" "will-day" "dian-webb"
                     "primrose-27-rose-bend" "rose-bend" "primrose-road"))

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn stone-place [w]
  (at-item w stone))

(defn sheet-words [w]
  (if (in "write-welcome" w.story)
    "The sheet says WELCOME HOME TARI, in large pencil letters."
    "The sheet has no welcome written on it yet."))

(defn dian-view [w]
  (cond
    (in "hear-reason" w.story)
    "Dian saw the sheet lift and hide part of the view along the bend. She no longer wants it left on the frame."
    (in "watch-flap" w.story)
    "Dian saw the sheet lift and hide part of the view along the bend. She hasn't explained what that made her think of yet."
    (in "try-frame" w.story)
    "The sheet is on the frame. Dian hasn't watched it in the next gust yet."
    True
    "Dian hasn't tried the sheet on the frame yet."))

(defn welcome-plan [w]
  (cond
    (in "ledge-end" w.story)
    "The welcome is on the ledge, with the stone on the sheet."
    (in "hand-end" w.story)
    "Dian is holding the welcome up for Tari."
    (in "weight-sheet" w.story)
    "The stone is on the sheet on the ledge; Tari hasn't read it there yet."
    (in "swing-sheet" w.story)
    "The sheet is on the ledge; Will hasn't placed the stone on it yet."
    (in "lift-sheet" w.story)
    "Dian has the sheet in her hand; she hasn't turned it toward Tari yet."
    (in "choose-ledge" w.story)
    "Will chose the ledge, but the sheet is still on the frame."
    (in "choose-hand" w.story)
    "Dian chose to hold the sheet, but it is still on the frame."
    (in "weigh-options" w.story)
    "Dian can hold the sheet, or Will can place it on the ledge under the stone."
    True
    "The two ways to show the welcome haven't been settled yet."))

(defn tari-arrival [w]
  (if (in "late-arrival" w.story)
    "Tari arrived while the welcome was still being made. He saw the blank sheet before the words were written."
    "Tari hasn't arrived at the welcome yet."))

(setv story-type
 (connected-story
  "Tari's Welcome in the Wind"
  street.id
  "A sheet of paper hits the paving on Rose Bend. Will reaches for one corner and misses; the wind takes the other toward the middle of the path. Dian catches it with her boot. ‘That was to be Tari's surprise,’ Will says. ‘He'll be home late from the cake shop.’ Dian looks along the bend. ‘First, let's get it out of the way.’"
  "Help Will and Dian make a welcome for Tari, then find a way to show it without filling the path."
  {"hand-end" #("welcome-in-hand" "Dian holds the welcome where Tari can read it.")
   "ledge-end" #("welcome-on-ledge" "The welcome stays on the ledge under the stone.")}
  #(
   (Beat "call-will" "call-will" will.id
    "Will lifts his foot clear of the paper and gives you a quick, rather worried smile. ‘I brought a sheet out to make Tari a welcome. I thought we'd have time to finish before he got back.’ Dian keeps her boot on the corner. The paper makes a dry tapping sound against the paving. Will points to a low ledge beside the path."
    "Will asked for help with the sheet blown by the wind."
    :pattern "call ?thing over")

   (Beat "clear-sheet" "clear-sheet" will.id
    "You catch the free corner while Dian lifts her boot. Together you slide the sheet onto the low ledge, out of the path. Its folded corner flips up, but the rest lies flat. ‘Much better,’ Dian says. Will lets out a breath. A smooth stone is already on the ledge; there is room beside it for the paper."
    "The visitor moved the sheet from the paving to the ledge."
    :after #("call-will") :reveal #(#(sheet ledge))
    :pattern "slide the sheet with ?thing")

   (Beat "try-frame" "try-frame" dian.id
    "Dian points to a small frame at the side of the path. ‘If we stand it there, he'll see it as he comes round the bend.’ You and Will set the sheet on the frame. For a moment the blank paper faces the street neatly. Dian steps back to look, while Will holds his hands up as if the letters were already there."
    "The sheet was set on the frame for a trial."
    :after #("clear-sheet") :reveal #(#(sheet frame))
    :pattern "try the frame with ?thing")

   (Beat "watch-flap" "watch-flap" dian.id
    "A gust lifts the loose sheet. It flaps across the frame, hiding part of the bend from where Dian stands. A person coming along the far side appears only when the paper falls again. ‘Oh,’ says Dian, much more quietly. Will reaches toward the frame, then waits. The sheet settles back; neither of them has moved it away yet."
    "Dian saw the sheet interrupt her view along the bend."
    :after #("try-frame") :pattern "watch the wind with ?thing")

   (Beat "hear-reason" "hear-reason" dian.id
    "You ask what made Dian stop. ‘I drive this bend. I like to see who's coming before I move, and that flap made someone disappear for a moment.’ She looks at the frame again. ‘I was wrong to want it left there. I can hold the paper low, or we can use the ledge.’ Will nods, though he still likes the big welcome."
    "Dian changed her mind after seeing the view disappear."
    :after #("watch-flap") :pattern "ask ?thing about the missing view")

   (Beat "late-arrival" "late-arrival" will.id
    "Boots sound on the paving. Tari comes out from the direction of home, turning a small blue pencil between his fingers. He stops at the blank sheet. ‘Am I late for something?’ Will laughs. ‘Only for your own surprise. You weren't meant to see it until it had words.’ Tari grins. The surprise will have to become a welcome made with him."
    "Tari arrived with his pencil before the welcome was written."
    :after #("hear-reason")
    :reveal #(#(tari.id street.id) #(pencil.id tari.id))
    :pattern "greet the arrival with ?thing")

   (Beat "borrow-pencil" "borrow-pencil" tari.id
    "You ask Tari if you may borrow his pencil. ‘Of course,’ he says, and places the small wooden pencil in your hand. Its blue surface is smooth, and the grip feels firm. ‘I took it from my desk before I came out. I didn't know I'd be lending it for a welcome to myself.’ Will laughs and offers to suggest the words."
    "Tari lent his pencil to the visitor."
    :after #("late-arrival") :reveal #(#(pencil.id "pack"))
    :pattern "borrow the pencil from ?thing")

   (Beat "write-welcome" "write-welcome" will.id
    "Will says, ‘Big enough for him to read, please. Not a whole story; he has been on his feet all day.’ You write WELCOME HOME TARI across the sheet with Tari's pencil. The letters are a little uneven where the paper rests on the frame. Tari watches your hand and reads the last word before you finish it. ‘That's me,’ he says."
    "The visitor wrote a welcome on the sheet."
    :after #("borrow-pencil") :carry #(pencil.id)
    :pattern "write the welcome with ?thing")

   (Beat "return-pencil" "return-pencil" tari.id
    "You put the pencil back into Tari's hand. He turns it once, looking at the tip, and slips it into his pocket. ‘It has done more work on the way home than I expected,’ he says. Will asks whether the writing can be seen from a little farther back. Dian glances at the loose edge of the sheet before answering."
    "The visitor returned the pencil to Tari."
    :after #("write-welcome") :carry #(pencil.id)
    :reveal #(#(pencil.id tari.id))
    :pattern "return the pencil to ?thing")

   (Beat "weigh-options" "weigh-options" will.id
    "Will looks from Dian to the ledge. ‘I still want Tari to see the whole thing at once.’ Dian offers to hold the sheet low for him. Will points to the stone: the sheet could instead lie on the ledge with the stone on top. Both would leave the path open. Tari says he is happy to come close enough to read either one."
    "Will and Dian offered two ways to show the sheet."
    :after #("return-pencil") :pattern "compare the ways with ?thing")

   (Beat "choose-hand" "choose-hand" dian.id
    "You choose Dian's offer. She spreads her hands, ready to hold the sheet by its corners, and asks Tari to stand where he can see it. ‘I'll keep it low,’ she says. Will makes room beside her. The sheet has not moved yet; it still rests on the frame, with the pencil words facing toward the street."
    "Dian will hold the sheet; it remains on the frame for now."
    :after #("weigh-options") :group "welcome-choice"
    :pattern "choose the hand welcome with ?thing")

   (Beat "lift-sheet" "lift-sheet" dian.id
    "You lift the sheet from the frame and pass it to Dian. She takes both corners, and the middle bends toward her in the breeze. The frame is bare. Dian holds the writing against her coat for a moment while Tari steps closer; she has not yet turned it around for him to read. Will stands beside them, trying not to smile."
    "Dian took the sheet from the frame."
    :after #("choose-hand") :reveal #(#(sheet dian.id))
    :pattern "pass the sheet to ?thing")

   (Beat "turn-sheet" "turn-sheet" dian.id
    "At your nod, Dian turns the sheet toward Tari and holds it below her shoulders. The folded corner shakes, but her hands keep the words open. Tari leans forward, reading each one aloud with a long pause between them. Will gives a little bow. ‘I was going to add more,’ he says. ‘I'm glad you didn't,’ Tari says with a smile."
    "Dian turned the sheet so Tari could read it."
    :after #("lift-sheet") :pattern "show the words with ?thing")

   (Beat "hand-end" "hand-end" tari.id
    "Tari reads the welcome once more, this time without the imposing voice. ‘It's a good thing to come home to,’ he says. Dian keeps the paper in her hands, and Will stands close enough to see the uneven letters. A breeze lifts Tari's hair, woven together. He puts his hand over his pocket, finds the pencil there, and laughs at his own part in the surprise."
    "Tari received the welcome held by Dian."
    :after #("turn-sheet") :pattern "finish the hand welcome with ?thing")

   (Beat "choose-ledge" "choose-ledge" will.id
    "You choose the ledge. Will taps the stone with one finger. ‘That should keep a corner from lifting. We can leave most of the writing clear.’ Tari comes nearer to see where Will means. Dian steps aside from the frame. The sheet is still on it: choosing the ledge has not put the paper or the stone there yet."
    "Will will use the ledge; the sheet remains on the frame for now."
    :after #("weigh-options") :group "welcome-choice"
    :pattern "choose the ledge welcome with ?thing")

   (Beat "swing-sheet" "swing-sheet" will.id
    "You lift the sheet from the frame and lay it on the ledge with Will. He smooths the folded corner with his palm, then takes his hand away. The paper lies beside the stone, its writing facing up. The frame is bare. ‘Before it lifts again,’ he says, reaching toward the stone but waiting for you to make room."
    "The visitor moved the sheet from the frame to the ledge."
    :after #("choose-ledge") :reveal #(#(sheet ledge))
    :pattern "settle the sheet with ?thing")

   (Beat "weight-sheet" "weight-sheet" will.id
    "You place the smooth stone on the folded corner. Will presses the opposite edge briefly, then lets go. The sheet stays on the ledge, and the stone covers only a little blank paper. ‘There,’ he says. ‘Even my larger letters have room.’ Dian looks along the bend and can see past the bare frame; Tari bends toward the ledge."
    "The visitor placed the stone on the sheet."
    :after #("swing-sheet") :reveal #(#(stone sheet))
    :pattern "weight the corner with ?thing")

   (Beat "ledge-end" "ledge-end" tari.id
    "Tari bends to read the welcome, his hand resting on his knee. He traces the air above the letters without touching them. ‘You saved me a place right here,’ he says. Will points out the slightly crooked last letter, and Tari says that makes it his favorite. The paper stays on the ledge under the stone while the three of them talk."
    "Tari received the welcome on the ledge."
    :after #("weight-sheet") :pattern "finish the ledge welcome with ?thing")

   (Beat "will-idea" "will-idea" will.id
    "Will tells you how the idea began. ‘Tari was working, and I thought he might like to come home to something that wasn't another job.’ He had wanted a large sheet because Tari could read it from a distance. ‘I didn't count on the wind being so keen to help.’ He rubs his hands together, still amused by his own plan."
    "Will explained why he wanted to make a welcome."
    :after #("call-will") :pattern "ask ?thing about his idea")

   (Beat "dian-memory" "dian-memory" dian.id
    "Dian describes the moment the paper lifted. ‘I could see along the bend, then I couldn't see that person for a breath. When the sheet fell, there they were.’ She holds two fingers apart to show the part of the view she means. ‘I saw it then. I can't tell you what the paper is doing now without looking again.’"
    "Dian described the interrupted view she saw earlier."
    :after #("watch-flap") :pattern "ask ?thing what she saw")

   (Beat "pencil-story" "pencil-story" tari.id
    "Tari says the blue pencil is the one he keeps at his desk at home. ‘It's small, but I like how it sits in my hand. I brought it out because I had a word to write later.’ He smiles at the welcome. ‘I hadn't planned on this word first.’ He makes no claim about where the pencil is at this moment."
    "Tari explained why he brought his pencil."
    :after #("late-arrival") :pattern "ask ?thing about his pencil")

   (Beat "letters-story" "letters-story" will.id
    "Will studies the shape you gave the letters. ‘That last I leans a little. I like it. It looks as though it got here in a hurry, just like us.’ He had imagined a long message at first, then chose a few big words. ‘There was more room to say the rest aloud. I can still do that whenever Tari is listening.’"
    "Will explained his choice of short, large words."
    :after #("write-welcome") :pattern "ask ?thing about the letters")
   )
  :rooms [street.id road home.id]
  :closed [home.id]
  :cast {will.id street.id dian.id street.id tari.id home.id}
  :props {pencil.id home.id
          sheet patch
          patch street.id
          ledge street.id
          frame street.id
          stone ledge}
  :local {sheet (Entity "feature" "the welcome sheet" #("sheet" "paper")
                       "A large sheet of paper with one folded corner.")
          patch (Entity "feature" "the paving patch" #("patch" "paving")
                       "A patch of paving on the public path.")
          ledge (Entity "feature" "the low ledge" #("ledge")
                       "A low ledge beside the path, with a flat top.")
          frame (Entity "feature" "the small frame" #("frame")
                       "A small frame at the side of the path, facing the bend.")
          stone (Entity "feature" "the smooth stone" #("stone")
                       "A smooth stone, small enough to hold in one hand.")}
  :fixtures [sheet patch ledge frame stone]
  :open-holders {patch "on" ledge "on" frame "on" sheet "on"}
  :aliases {tari.id #("tari") will.id #("will") dian.id #("dian")
            pencil.id #("pencil")}
  :answers {"where is the sheet" sheet-place
            "where is the pencil" pencil-place
            "where is the stone" stone-place
            "what is on the sheet" sheet-words
            "what did dian see" dian-view
            "what is the welcome plan" welcome-plan
            "when did tari arrive" tari-arrival}
  :village v))

(setv common
 #("call will over"
   "slide the sheet with will"
   "try the frame with dian"
   "watch the wind with dian"
   "ask dian about the missing view"
   "greet the arrival with will"
   "borrow the pencil from tari"
   "write the welcome with will"
   "return the pencil to tari"
   "compare the ways with will"))

(setv walkthroughs
 {"hand-end"
  (+ common #("choose the hand welcome with dian"
              "pass the sheet to dian"
              "show the words with dian"
              "finish the hand welcome with tari"))
  "ledge-end"
  (+ common #("choose the ledge welcome with will"
              "settle the sheet with will"
              "weight the corner with will"
              "finish the ledge welcome with tari"))})

(setv optional-walkthroughs
 {"hand-end"
  (+ common #("go to primrose road"
              "go to rose bend"
              "ask will about his idea"
              "ask dian what she saw"
              "ask tari about his pencil"
              "ask will about the letters"
              "what is the welcome plan"
              "choose the hand welcome with dian"
              "where is the sheet"
              "pass the sheet to dian"
              "show the words with dian"
              "finish the hand welcome with tari"))
  "ledge-end"
  (+ common #("ask will about his idea"
              "ask dian what she saw"
              "ask tari about his pencil"
              "ask will about the letters"
              "what is on the sheet"
              "choose the ledge welcome with will"
              "where is the stone"
              "settle the sheet with will"
              "weight the corner with will"
              "finish the ledge welcome with tari"))})

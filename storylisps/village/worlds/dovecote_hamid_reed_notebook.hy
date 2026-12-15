"An audience chooses which ending comes first on Dove Street."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "hamid-reed-notebook")
      hamid (v.fact "hamid-reed")
      jo (v.fact "jo-reed")
      nell (v.fact "nell-reed")
      home (v.fact "dovecote-21-dove-street")
      street (v.fact "dove-street")
      spinney (v.fact "church-spinney"))

(assert (and (= (notebook.one "owner") hamid.id)
             (notebook.allowed? "shift" hamid.id)
             (notebook.allowed? "lend" hamid.id)))
(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.attribute "hue") "red")
             (= (get notebook.fields "use") "record")))
(assert (and (= (get hamid.fields "pronouns") "he")
             (= (get jo.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (notebook.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in spinney.id (street.targets "joins"))
             (in street.id (spinney.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("hamid-reed-notebook" "hamid-reed" "jo-reed"
                     "nell-reed" "dovecote-21-dove-street"
                     "dove-street" "church-spinney")
      draft "boat-ending-draft"
      gutter "boat-ending-gutter"
      board "boat-ending-board"
      tray "boat-ending-tray"
      cup "boat-ending-cup"
      red "boat-ending-red-square"
      blue "boat-ending-blue-square"
      rest "boat-ending-book-rest"
      token "boat-ending-token")

(defn notebook-place [w] (at-item w notebook.id))
(defn draft-place [w] (at-item w draft))
(defn token-place [w] (at-item w token))

(defn audience-choice [w]
  (cond
    (in "choose-written" w.story)
      "The token is for Hamid's written ending. The choice alone did not move the notebook or the draft."
    (in "choose-spoken" w.story)
      "The token is for Jo's spoken ending. The choice alone did not move the notebook or the draft."
    (in "offer-token" w.story)
      "The audience has a token, but has not chosen an ending."
    True
      "The audience has not yet been offered a token."))

(defn ending-voice [w]
  (cond
    (in "spoken-end" w.story) "Jo told their ending aloud, and Hamid has taken his notebook back."
    (in "spoken-read" w.story) "Jo has begun telling their ending aloud."
    (in "written-end" w.story) "Hamid read his written ending aloud from the notebook."
    (in "written-write" w.story) "Hamid has written his ending; he has not read it aloud yet."
    (in "choose-written" w.story) "Hamid's written ending was chosen, but he has not written it yet."
    (in "choose-spoken" w.story) "Jo's spoken ending was chosen, but they have not told it yet."
    True "Neither ending has been chosen."))

(defn ink-state [w]
  (cond
    (in "spoken-spill" w.story)
      "Water made the arrow and some words on the draft a blur. Jo still knows their own ending."
    (in "wrong-reading" w.story)
      "Jo read the arrow on the draft the wrong way. Hamid showed them the direction in his notebook."
    True "The arrow on the draft has not been tested yet."))

(setv story-type
  (connected-story
    "The Red Square and the Boat"
    street.id
    "A sheet slides across Dove Street and catches in the dry gutter. Jo makes a grab for it, misses, and laughs once in surprise. Hamid holds a small red notebook against his coat; Nell steadies a board on a low stand. They have been preparing a story about a little boat, but Hamid and Jo want different endings. Nell asks you to help them give their audience a real choice."
    "Free the draft, hear both endings, and choose which one the audience will hear first."
    {"written-end" #("the-written-ending" "The red notebook rests open for the audience, with the chosen ending in Hamid's hand.")
     "spoken-end" #("the-spoken-ending" "Jo's ending has been heard. The damp draft lies on the tray, and Hamid holds his notebook.")}
    #(
      (Beat "free-draft" "free-draft" jo.id
        "Jo crouches at the gutter. ‘That corner is caught. Can you hold the other one?’ Together you ease the sheet free without tearing it. Jo lays it on the board and smooths it with a palm. A drawn boat and an arrow show through the thin paper. Hamid lets out a breath. ‘I thought it was going all the way to Church Spinney.’"
        "Jo and the visitor freed the draft and placed it on the board."
        :reveal #(#(draft board))
        :pattern "free the sheet with ?thing")

      (Beat "hamid-ending" "hamid-ending" hamid.id
        "Hamid touches the red notebook under his arm. ‘My boat finds the open water,’ he says softly. ‘The person on the bank lets it go, even though they want to keep it.’ He smiles at the drawn boat. ‘I'd like to write that ending down, so someone can read it again after we've all gone home.’"
        "Hamid offered an ending in which the boat reaches open water."
        :after #("free-draft")
        :pattern "hear the first ending from ?thing")

      (Beat "jo-ending" "jo-ending" jo.id
        "‘Mine comes back,’ Jo says. They point to the little boat. ‘Not because it has to. It chooses to come back, and the person gets another chance to sail it.’ Jo wants to tell that ending aloud, with a pause before the boat turns. ‘You can't put my pause on a page quite the way I can say it.’"
        "Jo offered an ending in which the boat chooses to return."
        :after #("hamid-ending")
        :pattern "hear the other ending from ?thing")

      (Beat "wrong-reading" "wrong-reading" jo.id
        "Jo bends over the draft and reads the arrow as a turn back toward the bank. ‘There, even the drawing agrees with me.’ Hamid opens his notebook in his hands and points to his own small arrow. It points out to the water. Jo turns their head and looks again. ‘Oh. I had the paper the wrong way round.’"
        "Jo discovered that they had read the arrow on the draft backward."
        :after #("jo-ending")
        :pattern "test the arrow with ?thing")

      (Beat "show-notebook" "show-notebook" hamid.id
        "Hamid sets his notebook open on the board beside the draft. Its red cover is small and plain, and the paper has a faint smell of wood. ‘The arrow was only my first plan,’ he says. ‘Jo's boat could turn. But I'd still like my ending written here if the audience chooses it.’ He keeps his hand near the page."
        "Hamid placed his notebook on the board for comparison."
        :after #("wrong-reading")
        :reveal #(#(notebook.id board))
        :pattern "compare the notebook with ?thing")

      (Beat "offer-token" "offer-token" nell.id
        "Nell brings out a small wooden token and places it in your hand. ‘You're our audience for now,’ she says. ‘One token, one choice. Put it on the red square for Hamid's written ending, or the blue square for Jo's spoken one.’ The two squares sit apart on the stand. Neither Jo nor Hamid reaches for the token."
        "Nell gave the visitor the audience token."
        :after #("show-notebook")
        :reveal #(#(token "pack"))
        :pattern "accept the audience token from ?thing")

      (Beat "set-vote" "set-vote" nell.id
        "Nell holds a finger over each square in turn. ‘Red means Hamid writes first. Blue means Jo speaks first. The other ending isn't wrong; it simply won't be the one we finish today.’ Hamid looks at Jo, who gives a quick nod. Nell steps back from the stand, leaving you room to reach either square."
        "Nell explained what each physical choice will do."
        :after #("offer-token")
        :pattern "settle the choice with ?thing")

      (Beat "choose-written" "choose-written" hamid.id
        "You place the token on the red square. It makes a small wooden click. Hamid looks at it, then at the open notebook, and his quick smile returns. ‘I'll write it,’ he says. Jo draws their hand away from the blue square. The notebook and the draft are still where Hamid and Jo left them."
        "The visitor placed the token on red for Hamid's written ending."
        :after #("set-vote") :carry #(token) :group "ending-choice"
        :reveal #(#(token red))
        :pattern "vote for the written ending with ?thing")

      (Beat "written-write" "written-write" hamid.id
        "Hamid takes a pencil from his pocket and writes in his notebook. He stops once, crosses out a word, and writes another. ‘The boat goes beyond the bend,’ he reads quietly to himself. ‘The person stays until it is out of sight.’ Jo listens without filling the pause. The pencil makes a soft sound against the paper."
        "Hamid wrote his chosen ending in the notebook."
        :after #("choose-written")
        :pattern "invite the written ending from ?thing")

      (Beat "written-fold" "written-fold" jo.id
        "Jo lifts the loose draft from the board and folds it once, carefully, with the drawn boat inside. ‘I'll keep my turn in mind,’ they say. ‘It doesn't need to go away just because we used his today.’ They hold the folded sheet in one hand. The space beside Hamid's notebook is clear, and the red token remains in view."
        "Jo folded the draft and kept it in their hand."
        :after #("written-write")
        :reveal #(#(draft jo.id))
        :pattern "save the draft with ?thing")

      (Beat "written-stand" "written-stand" hamid.id
        "Hamid lifts the open notebook from the board and sets it on the book rest, where the page faces the street. The red cover supports the page against the low wooden edge. Nell leans in to read a line, then steps aside. ‘That is much easier to see,’ she says. Hamid keeps his pencil but leaves the book open."
        "Hamid moved the open notebook to the book rest."
        :after #("written-fold")
        :reveal #(#(notebook.id rest))
        :pattern "face the notebook outward with ?thing")

      (Beat "written-end" "written-end" hamid.id
        "Hamid reads the ending from his notebook. His voice is soft, so Nell moves closer, and Jo makes room for her. The little boat passes the bend and the person on the bank stays until it is gone. For a moment nobody speaks. Then Jo says, ‘I can see it.’ Hamid leaves the page open on the rest."
        "Hamid read his written ending and left the notebook open."
        :after #("written-stand")
        :pattern "hear the written ending from ?thing")

      (Beat "choose-spoken" "choose-spoken" jo.id
        "You place the token on the blue square. It rocks once and comes to rest. Jo grins at the little sound. ‘All right. I'll tell it, and you have to wait for the turn.’ Hamid closes his fingers around his pencil but does not write. His notebook and Jo's loose draft remain on the board."
        "The visitor placed the token on blue for Jo's spoken ending."
        :after #("set-vote") :carry #(token) :group "ending-choice"
        :reveal #(#(token blue))
        :pattern "vote for the spoken ending with ?thing")

      (Beat "spoken-read" "spoken-read" jo.id
        "Jo takes the draft from the board and holds it up, using the drawing to show where the boat starts. ‘It goes past the bend,’ they say, ‘and the person thinks that's the end.’ Jo pauses, just as they wanted. Nell leans forward. Hamid watches Jo rather than his notebook, waiting to hear where the boat will go."
        "Jo lifted the draft and began their spoken ending."
        :after #("choose-spoken")
        :reveal #(#(draft jo.id))
        :pattern "invite the spoken ending from ?thing")

      (Beat "spoken-spill" "spoken-spill" jo.id
        "Jo opens both hands to show the boat turning. The draft slips from one hand and lands in Nell's cup of water on the stand. ‘Oh no, my arrow!’ Jo cries. The ink begins to spread before anyone can lift the sheet. Nell catches the cup before it tips. Hamid reaches for a dry corner, but waits for Jo."
        "Jo dropped the draft into the water; its ink became a blur."
        :after #("spoken-read")
        :reveal #(#(draft cup))
        :pattern "catch the spill with ?thing")

      (Beat "spoken-dry" "spoken-dry" jo.id
        "Jo lifts the wet sheet from the cup with your help and lays it flat on the tray. The arrow has a blue edge now, and a few words have run together. ‘I didn't mean to lose the drawing,’ they say. Nell holds the tray steady. Hamid offers his pencil, but Jo shakes their head. They remember the turn without it."
        "Jo and the visitor placed the damp draft on the tray."
        :after #("spoken-spill")
        :reveal #(#(draft tray))
        :pattern "rescue the wet sheet with ?thing")

      (Beat "spoken-end" "spoken-end" jo.id
        "Jo begins again without the sheet. This time their hands stay at their sides until the little boat reaches the bend. Then one hand turns slowly back. ‘It comes home because it wants to,’ they say. Nell laughs, no longer worried. Hamid lifts his notebook from the board and holds it against his coat while the damp draft dries on the tray."
        "Jo finished the spoken ending; Hamid took his notebook."
        :after #("spoken-dry")
        :reveal #(#(notebook.id hamid.id))
        :pattern "hear the spoken ending from ?thing")

      (Beat "notebook-use" "notebook-use" hamid.id
        "Hamid says he uses his notebook to keep a record. ‘A page lets me come back to a word and see whether it still says what I meant.’ He taps his pencil against his thumb. ‘That doesn't mean a spoken story is less of a story. Jo can do things with a pause that my pencil can't do.’"
        "Hamid explained why he likes to record words."
        :after #("show-notebook")
        :pattern "ask ?thing why he writes")

      (Beat "jo-memory" "jo-memory" jo.id
        "‘I really thought the arrow pointed back,’ Jo says. ‘I saw the boat where I wanted it to go, not where Hamid had drawn it.’ They laugh at their own mistake, then make a small turning motion with one finger. ‘Still, now I know which way his boat goes. Mine can have a different turn.’"
        "Jo described their earlier mistake with the arrow."
        :after #("wrong-reading")
        :pattern "ask ?thing about the arrow")

      (Beat "nell-audience" "nell-audience" nell.id
        "Nell says she wanted the audience to have a hand in the ending, not just listen while Jo and Hamid spoke over each other. ‘A token is easy to see,’ she says. ‘And it gives me a chance to be quiet for once.’ She smiles at Jo and Hamid. ‘They both had something ready before I brought the squares.’"
        "Nell explained why she offered the audience a token."
        :after #("set-vote")
        :pattern "ask ?thing about the audience")

      (Beat "sound-test" "sound-test" spinney.id
        "You walk a little way up Church Spinney and say, ‘The boat comes back,’ in an ordinary voice. The words carry less far than you expected. From here the bend hides part of Dove Street. You try again, a little louder, and hear your own voice return from a wall. A story told outdoors needs a listener nearby."
        "The visitor tested how a spoken line carries along Church Spinney."
        :after #("jo-ending")
        :pattern "test the sound along ?thing")
      )
    :rooms [street.id spinney.id home.id]
    :closed [home.id]
    :cast {hamid.id street.id jo.id street.id nell.id street.id}
    :props {notebook.id hamid.id
            draft gutter
            gutter street.id
            board street.id
            tray street.id
            cup street.id
            red street.id
            blue street.id
            rest street.id
            token None}
    :local {
      draft (Entity "feature" "the story draft" #("draft" "sheet")
                    "A loose sheet with a little boat, words and an arrow.")
      gutter (Entity "feature" "the dry gutter" #("gutter")
                     "The low edge beside the paved street.")
      board (Entity "feature" "the story board" #("board")
                    "A flat board on a low stand, with room for a book and a sheet.")
      tray (Entity "feature" "the drying tray" #("tray")
                   "A shallow tray on the stand.")
      cup (Entity "feature" "the water cup" #("cup")
                  "Nell's cup of water stands on the low stand.")
      red (Entity "feature" "the red square" #("red square")
                  "A red square on the stand marks the written ending.")
      blue (Entity "feature" "the blue square" #("blue square")
                   "A blue square on the stand marks the spoken ending.")
      rest (Entity "feature" "the book rest" #("book rest")
                   "A low wooden rest faces the street.")
      token (Entity "item" "the audience token" #("token")
                    "A small wooden token for choosing an ending.")}
    :fixtures [notebook.id draft gutter board tray cup red blue rest]
    :open-holders {gutter "in" board "on" tray "on" cup "in"
                   red "on" blue "on" rest "on"}
    :aliases {hamid.id #("hamid") jo.id #("jo") nell.id #("nell")
              notebook.id #("notebook")}
    :answers {"where is hamids notebook" notebook-place
              "where is the draft" draft-place
              "where is the token" token-place
              "what did the audience choose" audience-choice
              "who gets to tell the ending" ending-voice
              "what happened to the ink" ink-state}
    :village v))

(setv q #("where is the draft" "where is hamids notebook" "where is the token")
      common (+ #("free the sheet with jo") q
                #("hear the first ending from hamid") q
                #("hear the other ending from jo") q
                #("test the arrow with jo") q
                #("compare the notebook with hamid") q
                #("accept the audience token from nell") q
                #("settle the choice with nell") q)
      written (+ #("vote for the written ending with hamid") q
                 #("what did the audience choose"
                   "invite the written ending from hamid") q
                 #("save the draft with jo") q
                 #("face the notebook outward with hamid") q
                 #("hear the written ending from hamid") q
                 #("who gets to tell the ending"))
      spoken (+ #("vote for the spoken ending with jo") q
                #("what did the audience choose"
                  "invite the spoken ending from jo") q
                #("catch the spill with jo") q
                #("what happened to the ink"
                  "rescue the wet sheet with jo") q
                #("hear the spoken ending from jo") q
                #("who gets to tell the ending")))

(setv walkthroughs
  {"written-end" (+ common written)
   "spoken-end" (+ common spoken)})

(setv optional-walkthroughs
  {"spoken-end"
   (+ common
      #("ask hamid why he writes") q
      #("ask jo about the arrow") q
      #("ask nell about the audience") q
      #("go to church spinney") q
      #("test the sound along church spinney") q
      #("go to dove street") q
      spoken)})

"An uncertain story travels faster than a small wooden peg."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      peg (v.fact "fernwick-bike-shed-winter-rack-rack-peg")
      rack (v.fact "fernwick-bike-shed-winter-rack")
      shed (v.fact "fernwick-bike-shed")
      road (v.fact "bracken-hill")
      beth (v.fact "beth-knox")
      sam (v.fact "sam-flint")
      ewan (v.fact "ewan-knox"))

(assert (and (= (peg.attribute "base") "wood")
             (= (peg.one "owner") shed.id)
             (= (peg.one "kept-at") rack.id)))
(assert (and (peg.allowed? "shift" beth.id)
             (peg.allowed? "lend" beth.id)))
(assert (and (= (get rack.fields "access") "staff")
             (= (get shed.fields "access") "staff")
             (= (shed.one "street") road.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get beth.fields "pronouns") "she")
             (= (get sam.fields "pronouns") "they")
             (= (get ewan.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("fernwick-bike-shed-winter-rack-rack-peg"
                     "fernwick-bike-shed-winter-rack"
                     "fernwick-bike-shed"
                     "bracken-hill"
                     "beth-knox"
                     "sam-flint"
                     "ewan-knox")
      tray "peg-story-work-tray"
      board "peg-story-board"
      cloth "peg-story-gray-cloth"
      strip "peg-story-rumor-strip"
      note "peg-story-check-note")

(defn peg-place [w]
  (if (= (.get w.positions peg.id) rack.id)
    "The peg is on the high shelf inside Winter Rack. You cannot see it from the street."
    (at-item w peg.id)))

(defn cloth-place [w]
  (cond
    (= (.get w.positions cloth) sam.id)
      "Sam has the gray cloth. It is not spread out for you to see."
    (= (.get w.positions cloth) tray)
      "The gray cloth is spread on the work tray."
    (= (.get w.positions cloth) road.id)
      "The gray cloth is on the pavement beside the tray. Sam will need a clean cloth for the next bike."
    True (at-item w cloth)))

(defn board-state [w]
  (cond
    (= (.get w.positions note) board)
      "The strip with the unconfirmed claim and Beth's check note are on the board. The note says she found the peg on the shelf when she checked."
    (= (.get w.positions strip) board)
      "The strip with the unconfirmed claim is on the board. It says the peg was taken; that is the claim, not a check of the shelf."
    True
      "The board is clear. Ewan has the strip on which he wrote the unconfirmed claim."))

(defn ewan-view [w]
  (cond
    (in "eye-line" w.story)
      "Ewan saw Sam at the door with something gray. From his place on the pavement he could not see the high shelf or the peg."
    (in "trace-rumor" w.story)
      "Ewan heard that the peg was gone, then saw something gray in Sam's hand. He has not yet shown you where he stood."
    (in "repeat-rumor" w.story)
      "Ewan has repeated a story that Sam took the peg. You have not yet asked how he came to say it."
    True
      "Ewan is ready to tell you the story he heard."))

(defn beth-check [w]
  (cond
    (in "inside-check" w.story)
      "Beth checked inside and found the peg on its shelf. Her note records what she found at that time."
    (in "show-peg" w.story)
      "Beth found the peg on its shelf and brought it out. It is on the work tray."
    (in "beth-shelf" w.story)
      "Beth knows where the peg is kept, but has not yet checked it during this visit."
    True
      "Beth has not yet said what she knows about the shelf."))

(defn choice-state [w]
  (cond
    (in "choose-show" w.story)
      "Beth agreed to bring the peg out for a look."
    (in "choose-check" w.story)
      "Beth agreed to check inside and bring back a note, leaving the peg on its shelf."
    (in "weigh-claims" w.story)
      "Beth is waiting for your choice: a look at the peg outside, or her check inside."
    True
      "No plan for checking the peg has been chosen."))

(setv story-type
  (connected-story
    "The Gray Cloth and the High Peg"
    road.id
    "‘Sam took the peg!’ Ewan calls across Bracken Hill. Sam stops beside a small work tray, a gray cloth in their hand. ‘I moved a cloth,’ they say. Beth looks from one to the other. The peg is kept on a high shelf inside the bike shed. Ewan has written the story on a strip of paper, and he is about to show it to Beth."
    "Trace the story to what each person actually saw, then help Beth decide how to check the peg."
    {"show-end" #("peg-on-tray"
                  "Beth stays beside the tray with the peg. Sam looks down at the cloth on the pavement and goes to find a clean one.")
     "note-end" #("peg-on-shelf"
                  "Beth's note stays beside Ewan's strip. Inside, the peg remains on its shelf; Sam still has a clean cloth for the next bike.")}
    #(
      (Beat "repeat-rumor" "repeat-rumor" ewan.id
        "Ewan holds up a narrow strip of paper. ‘I wrote it down so I wouldn't get it wrong. Sam took the peg from the shed.’ Sam's hand stops over the tray. ‘That's a big thing to say,’ they answer, not loudly. Beth asks Ewan to keep the paper for a moment. She wants to know where the words came from before anyone carries them farther."
        "Ewan repeated the claim to Beth and Sam."
        :pattern "hear the story from ?thing")

      (Beat "trace-rumor" "trace-rumor" ewan.id
        "Ewan turns the strip over between his fingers. ‘Someone said the peg was gone. Then I saw Sam come out with something gray, and I thought that was it.’ He looks at Sam. ‘I told Beth you took it. I didn't ask you first.’ His voice gets very small on the last sentence. Beth waits, giving him time to say the rest."
        "Ewan separated what he heard from what he thought."
        :after #("repeat-rumor")
        :pattern "trace the words with ?thing")

      (Beat "sam-account" "sam-account" sam.id
        "Sam opens their hand a little. ‘I came out with a cloth for my work. I didn't take the peg.’ They glance at Ewan, then at the strip. ‘I can tell you what I carried. I can't tell you what someone else told him.’ Beth nods. She asks Sam to show the cloth rather than asking Ewan to guess at it again."
        "Sam said they carried a cloth, not the peg."
        :after #("trace-rumor")
        :pattern "hear the door account from ?thing")

      (Beat "spread-cloth" "spread-cloth" sam.id
        "Sam lays the gray cotton cloth flat on the work tray. One corner has been folded in, making it look smaller in the hand. Ewan bends toward it. ‘That was the color,’ he says. ‘But I only saw a bit of it.’ Sam lets him look without handing it to him. The cloth is clean, ready for their next bike."
        "Sam spread the cloth on the tray."
        :after #("sam-account")
        :reveal #(#(cloth tray))
        :pattern "spread the cloth with ?thing")

      (Beat "eye-line" "eye-line" ewan.id
        "You stand where Ewan stood, a little way along the pavement. He points toward the shed door. ‘I saw Sam there, and that gray corner. I didn't see inside the rack.’ Even with the door in view, the high shelf is not in sight from here. Ewan pushes his glasses up. ‘I made the rest fit what I'd heard,’ he says."
        "Ewan showed the limit of his view."
        :after #("spread-cloth")
        :pattern "find the sightline with ?thing")

      (Beat "beth-shelf" "beth-shelf" beth.id
        "Beth tells you that the Winter Rack peg is kept on a high shelf inside the shed. ‘It's small and wooden, with gray trim. I'm allowed to shift it, but I haven't looked on the shelf during this visit.’ She does not ask you to go inside. ‘I can check it myself. First, let's make sure we know what that bit of paper says.’"
        "Beth described the shelf and her right to shift the peg."
        :after #("eye-line")
        :pattern "ask ?thing about the high shelf")

      (Beat "post-claim" "post-claim" ewan.id
        "Ewan gives you the strip, and you set it on the little board beside the tray. In his writing it says, ‘Sam took the peg.’ He reads it once and draws a breath. ‘I wrote that as if I'd seen it.’ He leaves the words visible rather than rubbing them out. Beth says they can set a checked account beside them."
        "The visitor placed Ewan's claim on the board."
        :after #("beth-shelf")
        :reveal #(#(strip board))
        :pattern "place the claim with ?thing")

      (Beat "weigh-claims" "weigh-claims" sam.id
        "Sam points first to the strip, then to the cloth. ‘He saw me with this. I say I didn't take the peg. Neither tells us what is on the shelf now.’ Beth offers two ways to check. She can bring the peg out for everyone to see, or look inside and bring back a note. ‘Which would help?’ she asks you."
        "Sam distinguished the claim from a present check."
        :after #("post-claim")
        :pattern "weigh the accounts with ?thing")

      (Beat "choose-show" "choose-show" beth.id
        "You ask Beth to bring the peg out. Ewan wants to see whether it could really have looked like the gray corner in Sam's hand. Beth agrees to fetch it herself and set it on the work tray. Sam shifts aside to make room. Beth has not gone inside yet, and the peg is still on its high shelf."
        "The visitor chose an outside look."
        :after #("weigh-claims")
        :group "peg-check-choice"
        :pattern "choose the outside look with ?thing")

      (Beat "show-peg" "show-peg" beth.id
        "Beth goes into the shed and comes back with the peg she found on the high shelf. She sets it on the work tray beside Sam's cloth. The wood is cream, with gray trim; its edge is round. ‘Here it is,’ she says. Ewan comes closer, but Beth keeps a hand near the tray. She has not lent the peg to anyone."
        "Beth moved the peg from its shelf to the tray."
        :after #("choose-show")
        :reveal #(#(peg.id tray))
        :pattern "bring the peg with ?thing")

      (Beat "compare-peg" "compare-peg" sam.id
        "Sam holds one edge of the cloth up without taking the peg. The gray is close in color, but the folded cotton bends where the peg does not. ‘From the door I could only have seen that little corner,’ Ewan says. Beth lets him compare them from beside the tray. He can see the peg now; he could not see it on the shelf earlier."
        "Sam compared the cloth with the peg."
        :after #("show-peg")
        :pattern "compare the gray things with ?thing")

      (Beat "cloth-falls" "cloth-falls" ewan.id
        "Ewan leans in for another look and catches the cloth with his sleeve. It slides off the tray onto the pavement. ‘Oh, no. Sorry, Sam.’ Sam picks at one edge, then stops. ‘I needed that clean for the next bike. I'll have to get another one.’ Ewan steps back. Seeing the peg has answered his question, but it has cost Sam time."
        "Ewan knocked Sam's clean cloth onto the pavement."
        :after #("compare-peg")
        :reveal #(#(cloth road.id))
        :pattern "make room beside ?thing")

      (Beat "show-end" "show-end" beth.id
        "Beth remains beside the tray while Sam goes for another cloth. Ewan reads his strip aloud again, then says, ‘I saw Sam carry a gray cloth. I didn't see them take the peg.’ Beth asks him to tell that to anyone he gave the first story to. He agrees. The peg stays on the tray for the moment, under Beth's eye."
        "Ewan corrected his account while Beth kept watch over the peg."
        :after #("cloth-falls")
        :pattern "finish the outside look with ?thing")

      (Beat "choose-check" "choose-check" beth.id
        "You ask Beth to check inside and bring back a note instead. ‘I'd like the peg to stay where it belongs,’ she says. Ewan is disappointed that he will not get a close look, but he wants to know whether it is there. Sam leaves the cloth spread out, ready for work. Beth has not yet gone to the shelf."
        "The visitor chose Beth's inside check."
        :after #("weigh-claims")
        :group "peg-check-choice"
        :pattern "choose the inside check with ?thing")

      (Beat "inside-check" "inside-check" beth.id
        "Beth goes into the shed alone. After a little while she comes back holding a small note. ‘The peg is on the high shelf,’ she says. ‘I found it there just now and left it there.’ She has written those words on the note. Ewan reaches for a closer look at her writing, and she holds the note where he can read it."
        "Beth found the peg on its shelf and wrote a note."
        :after #("choose-check")
        :reveal #(#(note beth.id))
        :pattern "check the shelf with ?thing")

      (Beat "post-note" "post-note" beth.id
        "Beth gives you her note, and you set it on the board beside Ewan's strip. The two pieces of paper do not say the same thing. Ewan reads Beth's words slowly: the peg was on the shelf when she checked. He draws a line under ‘when.’ Sam's cloth stays on the tray, with its folded corner pointing toward the board."
        "The visitor placed Beth's note beside the claim."
        :after #("inside-check")
        :reveal #(#(note board))
        :pattern "set the check beside the claim with ?thing")

      (Beat "read-together" "read-together" sam.id
        "Sam reads both pieces of paper. ‘Beth's check tells us where the peg was just now. It doesn't show every move anyone made before that.’ Ewan nods. ‘And my strip doesn't show that you took it at all.’ He asks Beth whether he can tell people what she found. ‘Yes,’ she says, ‘and tell them when I found it.’"
        "Sam and Ewan read the claim beside the timed check."
        :after #("post-note")
        :pattern "read the two papers with ?thing")

      (Beat "note-end" "note-end" ewan.id
        "Ewan touches the edge of his strip. ‘I'll tell people I was wrong to say I saw Sam take it. I saw a gray corner, and Beth found the peg later.’ Sam folds the clean cloth once, ready to use it. Beth leaves her note on the board beside his words. The peg remains inside, where she found it."
        "Ewan corrected his account; Beth's check remained visible."
        :after #("read-together")
        :pattern "finish the written check with ?thing")

      (Beat "door-detail" "door-detail" sam.id
        "Sam points back toward the shed. ‘When Ewan saw me, I was coming out through that door. I had a fold of cloth in my hand; I wasn't holding it up for anyone to inspect.’ They smile at Ewan. ‘You can ask me next time.’ Ewan says he will. Sam's account is about that earlier moment, not a claim about what anyone can see now."
        "Sam described their earlier movement at the door."
        :after #("sam-account")
        :pattern "ask ?thing about the door")

      (Beat "light-detail" "light-detail" ewan.id
        "Ewan returns to the place where he first saw Sam and points with one finger. ‘The light was soft. I saw gray against Sam's hand, but not the shape of the whole thing.’ He lowers his arm. ‘I didn't see the shelf from here.’ He is careful to say what he saw then, even though there is more to ask about now."
        "Ewan described the light and his earlier view."
        :after #("eye-line")
        :pattern "ask ?thing about the light")

      (Beat "loan-detail" "loan-detail" beth.id
        "Beth rolls a finger along the edge of the board. ‘The peg belongs to the shed. I can lend it, but someone should ask me first. Showing it and lending it aren't the same thing.’ She gives Ewan a quick smile. ‘And being allowed to move it doesn't mean I've already moved it. Ask me what I've done, not just what I can do.’"
        "Beth distinguished permission to lend from an actual loan."
        :after #("beth-shelf")
        :pattern "ask ?thing about lending")
      )
    :rooms [road.id shed.id rack.id]
    :closed [shed.id rack.id]
    :cast {beth.id road.id sam.id road.id ewan.id road.id}
    :props {peg.id rack.id
            tray road.id
            board road.id
            cloth sam.id
            strip ewan.id
            note None}
    :local {tray (Entity "feature" "work tray" #("tray")
                   "Sam's small work tray stands beside the pavement.")
            board (Entity "feature" "small board" #("board")
                    "A small board stands beside the work tray.")
            cloth (Entity "feature" "gray cloth" #("cloth")
                    "A piece of gray cotton, folded at one corner.")
            strip (Entity "feature" "rumor strip" #("strip")
                    "A narrow strip of paper with Ewan's words.")
            note (Entity "feature" "check note" #("note")
                   "Beth's small note records what she found when she checked.")}
    :details {road.id "Bracken Hill is paved, with a low kerb. The bike shed stands beside the street."
              shed.id "The brick bike shed has a wooden door."
              rack.id "Winter Rack is inside the bike shed."
              peg.id "A small, light wooden peg with gray trim and a round edge."}
    :aliases {beth.id #("beth") sam.id #("sam") ewan.id #("ewan")
              peg.id #("peg")}
    :fixtures [peg.id tray board cloth strip note]
    :open-holders {tray "on" board "on"}
    :answers {"where is the peg" peg-place
              "where is the cloth" cloth-place
              "what is on the board" board-state
              "what did ewan see" ewan-view
              "what did beth check" beth-check
              "what was chosen" choice-state}
    :village v))

(setv common
  #("hear the story from ewan"
    "what did ewan see"
    "trace the words with ewan"
    "hear the door account from sam"
    "where is the cloth"
    "spread the cloth with sam"
    "where is the cloth"
    "find the sightline with ewan"
    "ask beth about the high shelf"
    "what is on the board"
    "place the claim with ewan"
    "what is on the board"
    "weigh the accounts with sam"))

(setv walkthroughs
  {"show-end"
   (+ common
      #("choose the outside look with beth"
        "what was chosen"
        "where is the peg"
        "bring the peg with beth"
        "where is the peg"
        "compare the gray things with sam"
        "where is the cloth"
        "make room beside ewan"
        "where is the cloth"
        "finish the outside look with beth"))
   "note-end"
   (+ common
      #("choose the inside check with beth"
        "what was chosen"
        "where is the peg"
        "what did beth check"
        "check the shelf with beth"
        "where is the peg"
        "what did beth check"
        "what is on the board"
        "set the check beside the claim with beth"
        "what is on the board"
        "read the two papers with sam"
        "finish the written check with ewan"))})

(setv optional-walkthroughs
  {"show-end"
   (+ common
      #("ask sam about the door"
        "ask ewan about the light"
        "ask beth about lending"
        "choose the outside look with beth"
        "where is the peg"
        "bring the peg with beth"
        "where is the peg"
        "compare the gray things with sam"
        "where is the cloth"
        "make room beside ewan"
        "where is the cloth"
        "finish the outside look with beth"))
   "note-end"
   (+ common
      #("choose the inside check with beth"
        "where is the peg"
        "check the shelf with beth"
        "where is the peg"
        "what is on the board"
        "set the check beside the claim with beth"
        "what is on the board"
        "ask sam about the door"
        "ask ewan about the light"
        "ask beth about lending"
        "read the two papers with sam"
        "finish the written check with ewan"))})

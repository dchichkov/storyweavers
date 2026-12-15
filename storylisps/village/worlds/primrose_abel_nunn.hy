"A rumor on Primrose Road gives a folded seed list a second use."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      abel (v.fact "abel-nunn")
      tari (v.fact "tari-day")
      blythe (v.fact "blythe-pope")
      road (v.fact "primrose-road")
      home (v.fact "primrose-29-primrose-road")
      potting (v.fact "primrose-potting-house")
      watchmaker (v.fact "violet-watchmaker")
      board "abel-rumor-board"
      tray "abel-rumor-tray"
      card "abel-rumor-card"
      packet "abel-rumor-packet"
      seed-list "abel-rumor-seed-list"
      correction "abel-rumor-correction"
      weight "abel-rumor-weight")

(assert (= #((get abel.fields "pronouns") (get tari.fields "pronouns")
             (get blythe.fields "pronouns")) #("he" "he" "she")))
(assert (= (abel.one "works-at") watchmaker.id))
(assert (and (in abel.id (potting.targets "stewards"))
             (potting.allowed? "manage" abel.id)))
(assert (and (= (get potting.fields "access") "staff")
             (= (get home.fields "access") "family")))
(assert (and (= (road.attribute "access") "open")
             (= (home.one "street") road.id)
             (in tari.id (abel.targets "neighbor"))
             (in blythe.id (abel.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("abel-nunn" "tari-day" "blythe-pope"
                     "primrose-road" "primrose-29-primrose-road"
                     "primrose-potting-house" "violet-watchmaker"))

(defn card-place [w] (at-item w card))
(defn list-place [w] (at-item w seed-list))
(defn weight-place [w] (at-item w weight))

(defn card-words [w]
  (cond
    (in "write-correction" w.story)
      "The card says the potting house is closing. A strip on it says Tari doesn't know whether it is closing and suggests asking Abel."
    True
      "The card says the potting house is closing. There is no correction on it."))

(defn tari-belief [w]
  (cond
    (in "show-tari" w.story)
      "Tari no longer thinks the words he heard are enough to say the potting house is closing. He doesn't know whether it is."
    True
      "Tari thinks the potting house is closing because he heard Abel say shut it. He has not yet heard the whole account."))

(defn tari-heard [w]
  (if (in "hear-tari" w.story)
    "Tari heard Abel say shut it. He was looking away and did not see what Abel meant."
    "Tari has said he heard Abel say shut it; he has not yet explained where he was looking."))

(defn blythe-saw [w]
  (cond
    (in "hear-blythe" w.story)
      "Blythe saw Abel offer her a packet and heard him ask her to shut it. She did not hear him say the potting house was closing."
    True
      "Blythe has not yet told you what she saw."))

(defn abel-meaning [w]
  (if (in "ask-abel" w.story)
    "Abel says he meant the seed packet. His words were not a notice about the potting house."
    "Abel has not yet explained what he meant by shut it."))

(setv story-type
 (connected-story
  "Abel's Two Words"
  road.id
  "A card swings on a small board beside a tray on Primrose Road. POTting HOUSE CLOSING, it says. Tari is holding the board steady with one hand. ‘I heard Abel say “shut it,”’ he tells you. ‘People ought to know.’ Abel turns, his quiet face suddenly still. Blythe has a little seed packet beside her. A breeze lifts one corner of the card."
  "Find out what Tari heard and help him decide what to do with his card."
  {"write-end" #("correction-on-board"
                 "The card stays on the board with the new strip in plain sight.")
   "remove-end" #("card-under-weight"
                  "The card stays on the tray under the weight; the board is empty.")}
  #(
   (Beat "hear-tari" "hear-tari" tari.id
    "Tari catches the card before the breeze can turn it. ‘I was passing when Abel said “shut it.” The potting house came into my head. I thought I should tell people before they made the walk.’ His voice is bright, but his grip is tight. Abel opens his mouth, then waits. Tari asks you to read the card before it blows round again."
    "Tari explained why he made the card."
    :pattern "ask ?thing why he stopped")

   (Beat "read-card" "read-card" card
    "You steady the board and read the large words: POTting HOUSE CLOSING. There is space beneath them, but no date and no name. Tari watches your face. ‘I wrote it quickly,’ he says. ‘I didn't want anyone to make a trip for nothing.’ Blythe looks from the card to the small packet on the tray, then puts a finger on its folded edge."
    "The card makes a definite claim without a date."
    :after #("hear-tari") :pattern "read the words on ?thing")

   (Beat "hear-blythe" "hear-blythe" blythe.id
    "‘I was beside Abel,’ Blythe says. ‘He offered me that packet and said, “Will you shut it?” I folded the top for him.’ She gives Tari a warm but level look. ‘I didn't hear him say the house was closing.’ The packet has come open again. A narrow piece of paper is just visible inside its mouth."
    "Blythe described the packet and the words she heard."
    :after #("read-card") :pattern "ask ?thing what she noticed")

   (Beat "slide-list" "slide-list" packet
    "With Blythe's nod, you ease the narrow paper out of the packet and lay it on the tray. The paper catches against the fold before it comes free. On it are the words SEED LIST, followed by a short row of names. ‘That was inside when I shut it,’ Blythe says. Tari leans closer; he had been looking away when Abel spoke."
    "The seed list came out of the packet onto the tray."
    :after #("hear-blythe") :reveal #(#(seed-list tray))
    :pattern "slide the list from ?thing")

   (Beat "ask-abel" "ask-abel" abel.id
    "Abel touches the folded edge of the packet. ‘My hands were full. I asked Blythe to shut the seed packet, not the potting house.’ His quiet voice carries as far as Tari. ‘Those two words on their own don't say what I meant.’ He glances at the card. ‘I work with watches, and I help at the potting house. I didn't make that notice.’"
    "Abel said he meant the packet, not a closing notice."
    :after #("slide-list") :pattern "ask ?thing what he meant")

   (Beat "show-tari" "show-tari" tari.id
    "You point out the seed list and repeat Blythe's account to Tari. He looks at the packet, then at Abel. ‘I heard the end and made the rest up in my head. I didn't see what was in his hands.’ He lets go of the board. ‘I don't know whether the house is closing. That card says more than I know.’"
    "Tari changed his mind about what his evidence showed."
    :after #("ask-abel") :pattern "show the evidence to ?thing")

   (Beat "discuss-card" "discuss-card" tari.id
    "Tari rubs a thumb over a mark on the board. ‘We could leave the card up and add what I really know. Or we could take it off and keep it here while I think of better words.’ Abel wants the definite claim dealt with; Blythe wants any new words large enough to read. Tari asks which you would help him do. The card stays where it is."
    "Tari offered two ways to deal with his card."
    :after #("show-tari") :pattern "discuss the card with ?thing")

   (Beat "choose-write" "choose-write" tari.id
    "‘Let's add the correction,’ Tari says when you suggest it. ‘Someone who saw the first words can see the change in the same place.’ He finds a blank paper strip and offers it to you, but does not attach it. Abel asks that the new words say only what Tari knows. The original card is still on the board, just as it was."
    "Tari chose a correction; the card has not moved."
    :after #("discuss-card") :group "card-choice"
    :pattern "suggest a correction to ?thing")

   (Beat "write-correction" "write-correction" tari.id
    "Tari holds the strip against the board while you write: I DON'T KNOW WHETHER THE POTTING HOUSE IS CLOSING. ASK ABEL. Together you fix the strip across the lower part of the card, leaving the first words visible above it. Tari reads the new words aloud, slowly this time. The strip stays on the card when he takes his hand away."
    "The visitor added a correction strip to the card."
    :after #("choose-write") :reveal #(#(correction card))
    :pattern "write the correction with ?thing")

   (Beat "read-correction" "read-correction" blythe.id
    "Blythe steps back and reads both parts, first the large claim and then the strip beneath. ‘I can see the change from here,’ she says. ‘The old words are still there, so the new ones need to be read with them.’ Tari asks her to read the strip once more. She does, and he nods at the words he chose."
    "Blythe read the correction from the road."
    :after #("write-correction") :pattern "invite ?thing to read the correction")

   (Beat "write-end" "write-end" tari.id
    "Tari presses the strip's corners once more. The card remains on its board, the correction below the first words. ‘I'll be here for a while,’ he says. ‘If someone asks, I can tell them what I heard and what I missed.’ Abel gives a small, quick smile. Blythe returns her attention to the packet on the tray."
    "The corrected card remains on the board."
    :after #("read-correction") :pattern "leave the correction with ?thing")

   (Beat "choose-remove" "choose-remove" tari.id
    "Tari looks at the card, then at the tray. ‘All right. Let's take it off the board. I can keep it here while I find words I can stand by.’ He points to a clear place beside the packet. Blythe offers the small weight already on the tray. No one has moved the card yet; it still faces the road."
    "Tari chose to remove the card; it is still on the board."
    :after #("discuss-card") :group "card-choice"
    :pattern "suggest removing the card to ?thing")

   (Beat "move-card" "move-card" tari.id
    "Tari steadies the board while you slide the card free. Its edge makes a dry scrape. You lay it on the tray beside the packet, with the writing still visible. The board now faces the road without a card. ‘That's better than leaving my guess up there,’ Tari says, though the breeze is already lifting a corner on the tray."
    "The visitor moved the card from the board to the tray."
    :after #("choose-remove") :reveal #(#(card tray))
    :pattern "slide the card free with ?thing")

   (Beat "weigh-card" "weigh-card" blythe.id
    "Blythe points to the weight. You set it on the card, and the lifted corner settles against the tray. The large words can still be read around the weight, but they no longer face people from the board. ‘There,’ she says. ‘Tari can take his time with the next words, and this bit of paper won't go down the road.’"
    "The visitor put the weight on the card."
    :after #("move-card") :reveal #(#(weight card))
    :pattern "steady the card with ?thing")

   (Beat "remove-end" "remove-end" tari.id
    "Tari studies the empty board for a moment, then the card under the weight. ‘I'll ask before I write another one,’ he says. He leaves the card on the tray, where he can find it, and turns the board so it no longer rocks in the breeze. Abel thanks him quietly. Blythe smiles and folds the top of the packet again."
    "The card remains under the weight on the tray."
    :after #("weigh-card") :pattern "leave the empty board with ?thing")

   (Beat "detail-hearing" "detail-hearing" tari.id
    "‘I was looking down at my hands,’ Tari says. ‘I heard Abel's voice and those two words. I didn't see the packet then, and I didn't hear the beginning of the question.’ He gives a short, disappointed laugh. ‘I know that's not the same as hearing someone say the house is closing. It sounded enough to me at the time.’"
    "Tari distinguished the words he heard from his guess."
    :after #("hear-tari") :pattern "ask ?thing about the sound")

   (Beat "detail-sight" "detail-sight" blythe.id
    "Blythe holds her hands a little way apart to show the size of the packet she saw. ‘I was close enough to take it from Abel. I folded its top, and then I set it down.’ She pauses. ‘Tari was passing. I didn't see where he was looking, so I can't tell you what he saw.’"
    "Blythe separated her own sight from Tari's."
    :after #("hear-blythe") :pattern "ask ?thing about her view")

   (Beat "detail-packet" "detail-packet" abel.id
    "‘I wanted the top folded so the little paper would stay with the seeds,’ Abel says. ‘I could have said “the packet” again, but Blythe was right there and could see what I was holding.’ He gives a quick smile. ‘Tari was farther away. I didn't know he had heard only the end of it.’"
    "Abel explained why he asked Blythe to shut the packet."
    :after #("ask-abel") :pattern "ask ?thing about his packet")

   (Beat "detail-neighbors" "detail-neighbors" tari.id
    "Tari looks toward Abel and Blythe. ‘They're my neighbors. I could have asked either of them before I wrote that.’ He pauses, then adds, ‘Being near someone isn't the same as knowing what they meant.’ Abel raises a hand to him. Tari's voice sounds a little brighter. ‘Next time I'll use the whole question, not just the end.’"
    "Tari considered whom he could have asked."
    :after #("show-tari") :pattern "ask ?thing about his neighbors")

   (Beat "detail-list" "detail-list" seed-list
    "The narrow paper is creased where it was folded into the packet. The seed names are written in a small, careful hand. There is no date for a closing and no instruction to shut a building. The paper tells you what was in the packet; it does not tell you the potting house's hours or whether anyone is working there now."
    "The list identifies the contents of the packet, not the house's hours."
    :after #("slide-list") :pattern "read the names on ?thing")

   (Beat "detail-words" "detail-words" blythe.id
    "‘I heard the whole little question,’ Blythe says. ‘Will you shut it? Abel was holding the packet out to me as he said it.’ She taps her own hand to show how he offered it. ‘I can tell you what I heard and saw then. I can't tell you what Tari thought until he tells us himself.’"
    "Blythe described the question and the gesture she witnessed."
    :after #("hear-blythe") :pattern "ask ?thing about the question")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {abel.id road.id tari.id road.id blythe.id road.id}
  :props {board road.id tray road.id card board packet tray
          seed-list None correction None weight tray}
  :local
   {board (Entity "feature" "the small board" #("board")
            "A small board faces the public road.")
    tray (Entity "feature" "the seed tray" #("tray")
           "A shallow tray rests beside the board.")
    card (Entity "feature" "the notice card" #("card")
           "A card with large writing and room for more words.")
    packet (Entity "feature" "the seed packet" #("packet")
             "A little paper packet with a folded top.")
    seed-list (Entity "feature" "the seed list" #("list")
                "A narrow, creased piece of paper with seed names.")
    correction (Entity "feature" "the correction strip" #("strip")
                 "A paper strip with Tari's new words.")
    weight (Entity "feature" "the small weight" #("weight")
             "A small, smooth weight, useful for keeping paper still.")}
  :fixtures [board tray card packet seed-list correction weight]
  :open-holders {board "on" tray "on" card "on"}
  :aliases {abel.id #("abel") tari.id #("tari") blythe.id #("blythe")}
  :answers {"where is the card" card-place
            "where is the seed list" list-place
            "where is the weight" weight-place
            "what is on the card" card-words
            "what does tari believe" tari-belief
            "what did tari hear" tari-heard
            "what did blythe see" blythe-saw
            "what did abel mean" abel-meaning}
  :village v))

(setv common
 #("ask tari why he stopped"
   "what does tari believe"
   "read the words on card"
   "ask blythe what she noticed"
   "where is the seed list"
   "slide the list from packet"
   "where is the seed list"
   "ask abel what he meant"
   "show the evidence to tari"
   "what does tari believe"
   "discuss the card with tari"
   "where is the card"))

(setv walkthroughs
 {"write-end"
  (+ common
     #("suggest a correction to tari"
       "where is the card"
       "what is on the card"
       "write the correction with tari"
       "what is on the card"
       "where is the card"
       "invite blythe to read the correction"
       "leave the correction with tari"))
  "remove-end"
  (+ common
     #("suggest removing the card to tari"
       "where is the card"
       "slide the card free with tari"
       "where is the card"
       "where is the weight"
       "steady the card with blythe"
       "where is the weight"
       "leave the empty board with tari"))})

(setv optional-walkthroughs
 {"write-end"
  (+ common
     #("ask tari about the sound"
       "ask blythe about her view"
       "ask abel about his packet"
       "ask tari about his neighbors"
       "read the names on list"
       "ask blythe about the question"
       "suggest a correction to tari"
       "where is the card"
       "write the correction with tari"
       "what is on the card"
       "invite blythe to read the correction"
       "leave the correction with tari"))
  "remove-end"
  (+ common
     #("ask tari about the sound"
       "ask blythe about her view"
       "ask abel about his packet"
       "ask tari about his neighbors"
       "read the names on list"
       "ask blythe about the question"
       "suggest removing the card to tari"
       "where is the card"
       "slide the card free with tari"
       "where is the card"
       "where is the weight"
       "steady the card with blythe"
       "where is the weight"
       "leave the empty board with tari"))})

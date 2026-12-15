"Fia finds a use for the grain at the door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "kingfisher-21-kingfisher-way-doormat")
      home (v.fact "kingfisher-21-kingfisher-way")
      street (v.fact "kingfisher-way")
      road (v.fact "leat-road")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      liv (v.fact "liv-aster")
      tray "grain-guide-tray"
      sheet "grain-guide-sheet"
      scrap "grain-guide-scrap"
      stone "grain-guide-stone"
      crayon "grain-guide-crayon")

(assert (and (= (get home.fields "access") "family")
             (= (mat.one "owner") home.id)
             (= (mat.one "kept-at") home.id)))
(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "grip") "firm")
             (not (mat.allowed? "shift" beni.id))))
(assert (and (= (get fia.fields "pronouns") "she")
             (= (get beni.fields "pronouns") "he")
             (= (get liv.fields "pronouns") "she")
             (< (get fia.fields "age") (get beni.fields "age"))
             (< (get fia.fields "age") (get liv.fields "age"))))
(assert (in liv.id (beni.targets "neighbor")))
(assert (and (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("kingfisher-21-kingfisher-way-doormat"
                     "kingfisher-21-kingfisher-way"
                     "kingfisher-way" "leat-road"
                     "beni-saab" "fia-saab" "liv-aster"))

(defn sheet-place [w]
  (at-item w sheet))

(defn sheet-mark [w]
  (cond
    (in "hand-rub" w.story)
      "Beni made a grain mark on the sheet. Liv wanted it folded for carrying."
    (in "tray-rub" w.story)
      "Beni made a grain mark on the sheet. Liv wanted it flat for the tray."
    (or (in "hand-set" w.story) (in "tray-set" w.story))
      "The sheet is on the mat, but Beni has not rubbed it yet."
    True
      "The guide sheet is still plain. The scrap is a separate test."))

(defn chosen-plan [w]
  (cond
    (in "choose-tray" w.story)
      "Liv chose a flat guide for the tray."
    (in "choose-hand" w.story)
      "Liv chose a folded guide to carry."
    (in "compare" w.story)
      "Liv has two ideas: a flat guide on the tray or a folded guide in her hand."
    True
      "Liv has not chosen how to keep the guide."))

(defn scrap-state [w]
  (cond
    (in "test-grain" w.story)
      "Beni tried the mat's grain on the scrap. The marked scrap is on the tray."
    (in "smooth-test" w.story)
      "Beni tried the smooth tray with the scrap. He left the pale scrap on the tray."
    True
      "Beni has not brought out the scrap."))

(defn stone-place [w]
  (at-item w stone))

(defn mat-use [w]
  (cond
    (or (in "tray-rub" w.story) (in "hand-rub" w.story))
      "Beni used the mat's coir grain to mark the guide sheet. The mat stayed at home."
    (in "test-grain" w.story)
      "Beni used the mat's coir grain to mark the scrap. The mat stayed at home."
    (in "fia-corrects" w.story)
      "Fia suggested rubbing over the mat's coir grain. Nobody has tried it yet."
    True
      "The gray coir mat is kept at 21 Kingfisher Way. It is ready for wiping shoes."))

(setv story-type
 (connected-story
  "Fia and the Grain on the Guide"
  street.id
  "A sheet of paper skips across Kingfisher Way. Liv makes a grab for it and catches only air. Beni and Fia are outside 21 Kingfisher Way; Fia points as the sheet turns toward the curb. Liv calls, ‘Please catch that! I need it for my class.’ A shallow tray waits beside her, and a small stone lies near its edge."
  "Help Liv make a guide she can tell from her other papers."
  {"tray-end" #("guide-on-tray" "Liv has a flat, marked guide on the tray.")
   "hand-end" #("guide-in-hand" "Liv has a folded, marked guide in her hand.")}
  #(
   (Beat "catch-sheet" "catch-sheet" sheet
    "You catch the sheet against the pavement before it reaches the curb. Its edge gives a dry little crackle under your hand. Liv brings the shallow tray close, and you slide the sheet onto it. ‘That's the one,’ she says, pressing a hand to her coat. Beni picks up the tray so the paper won't go flying again."
    "The visitor caught the guide sheet and placed it on the tray."
    :reveal #(#(sheet tray))
    :pattern "catch ?thing before it flies")

   (Beat "liv-purpose" "liv-purpose" liv.id
    "Liv sets the tray down where everyone can see it. ‘I'm making a guide for my class,’ she says. ‘I want to find it quickly among the other white sheets. I haven't a printed cover, and writing the title bigger didn't help when the papers were turned over.’ She turns the guide to show its plain back, then leaves it on the tray."
    "Liv needs to distinguish the guide from her other papers."
    :after #("catch-sheet")
    :pattern "ask ?thing why the sheet matters")

   (Beat "smooth-test" "smooth-test" beni.id
    "Beni brings out a scrap and a wax crayon. ‘A mark across the back, then,’ he says. He puts the scrap on the smooth tray and rubs the crayon over it. The pale wax is hard to see against the paper. ‘Oh. I thought that would show.’ He leaves the scrap on the tray beside the guide."
    "Beni's rubbing on the smooth tray made only a pale mark."
    :after #("liv-purpose")
    :reveal #(#(scrap tray))
    :pattern "try the smooth tray with ?thing")

   (Beat "fia-corrects" "fia-corrects" fia.id
    "‘Dad, that's the smooth bit,’ Fia says. She points toward their door. ‘The mat has all those little coir bits. Put paper over them and rub again.’ Beni looks at the pale scrap, then smiles. ‘I was too quick. The mat stays where it is, but I can take the paper to it.’ Liv leans closer to hear."
    "Fia corrected Beni and suggested using the mat's grain."
    :after #("smooth-test")
    :pattern "hear the other idea from ?thing")

   (Beat "test-grain" "test-grain" beni.id
    "Beni takes the scrap and crayon inside his home. A moment later he returns and lays the scrap on the tray. Fine gray lines cross it where the crayon caught the coir grain. ‘You were right, Fia. I pressed the paper onto the mat and rubbed over it.’ The mat has not moved, and the guide is still plain."
    "Beni made a grain rubbing on the scrap."
    :after #("fia-corrects")
    :reveal #(#(scrap tray))
    :pattern "ask ?thing to test the grain")

   (Beat "read-scrap" "read-scrap" liv.id
    "Liv turns the scrap in the soft light. The lines are not letters; they make a broken gray patch that is easy to pick out against the white paper. ‘That would do it,’ she says. ‘My guide could have that on its back, and I could still read the front.’ She puts the scrap beside the untouched guide again."
    "Liv found the grain mark useful as a visible guide."
    :after #("test-grain")
    :pattern "show the grain test to ?thing")

   (Beat "compare" "compare" liv.id
    "Liv rests a finger on the tray. ‘I could leave the guide flat here while I sort the papers. Or I could fold it after Beni marks it and carry it in my hand until class.’ Fia likes the little gray lines. Beni holds the crayon ready, but waits. The guide remains on the tray while Liv considers the two uses."
    "Liv considered a flat guide and a folded guide."
    :after #("read-scrap")
    :pattern "weigh the two ideas with ?thing")

   (Beat "choose-tray" "choose-tray" liv.id
    "‘Flat on the tray,’ Liv decides when you point to the space beside her. ‘I can bring the other papers over and sort them against it.’ Fia offers to keep an eye on the wind. Beni reaches for the crayon, but not yet for the guide; Liv wants him to mark the back rather than the writing on the front."
    "Liv chose the flat tray guide."
    :after #("compare") :group "guide-choice"
    :pattern "choose the flat guide with ?thing")

   (Beat "tray-set" "tray-set" beni.id
    "At Liv's request, Beni lifts the guide from the tray and takes it into his home. He returns to the door and tells you what he has done: the sheet is writing side down on the doormat, with its plain back facing up. He has not rubbed it yet. Fia asks him to make the mark broad enough for Liv to see."
    "Beni placed the sheet on the mat with its back facing up."
    :after #("choose-tray")
    :reveal #(#(sheet mat.id))
    :pattern "send the flat guide inside with ?thing")

   (Beat "tray-rub" "tray-rub" beni.id
    "Beni goes back to the mat with his crayon. You hear the door, then his boots on the path as he returns. ‘A broad patch, just as Fia asked,’ he says. He left the sheet on the mat for a moment rather than carrying it out with the crayon in the same hand. Liv waits for him to fetch it."
    "Beni rubbed a broad grain mark on the guide."
    :after #("tray-set")
    :pattern "ask ?thing to mark the flat guide")

   (Beat "tray-return" "tray-return" beni.id
    "Beni brings the guide outside and lays it on the tray, marked side up. Gray lines cross the back in a patch wider than his hand. Fia holds a corner while Liv looks; the words on the other side haven't been rubbed over. ‘I can see that in a stack,’ Liv says. The scrap remains beside the guide."
    "Beni returned the marked sheet to the tray."
    :after #("tray-rub")
    :reveal #(#(sheet tray))
    :pattern "bring the flat guide back with ?thing")

   (Beat "weigh-guide" "weigh-guide" stone
    "You lift the small stone from beside the tray and set it on a clear corner of the guide. The paper settles with a faint tap. Fia lets go and watches its other edge lift a little, then fall again. Liv can still see the gray patch and reach the writing side without the stone covering the title."
    "The visitor weighted the guide on the tray."
    :after #("tray-return")
    :reveal #(#(stone sheet))
    :pattern "settle ?thing on the guide")

   (Beat "tray-end" "tray-end" liv.id
    "Liv slips another white sheet beside the tray, then finds the guide at once by its gray back. ‘There you are,’ she says, pleased. She starts a small stack beside it, leaving the marked guide flat under the stone. Fia grins at Beni. He gives her a little bow, and she answers with an even deeper one."
    "Liv can use the marked guide while sorting papers."
    :after #("weigh-guide")
    :pattern "start sorting beside ?thing")

   (Beat "choose-hand" "choose-hand" liv.id
    "‘Folded, please,’ Liv says. ‘I can keep it in my hand and find it again when I reach class.’ Fia offers to help make the fold after the mark is dry enough to handle. Beni holds up the crayon. The sheet stays on the tray for now; Liv points out which side carries the writing before he takes it."
    "Liv chose a folded guide to carry."
    :after #("compare") :group "guide-choice"
    :pattern "choose the folded guide with ?thing")

   (Beat "hand-set" "hand-set" beni.id
    "Beni takes the guide from the tray into his home. He comes back to the door to tell Liv he has laid it writing side down on the doormat. The plain back faces up, ready for the crayon. ‘Not folded yet,’ he adds to Fia, who is already holding her hands a paper's width apart."
    "Beni placed the sheet on the mat with its back facing up."
    :after #("choose-hand")
    :reveal #(#(sheet mat.id))
    :pattern "send the folded guide inside with ?thing")

   (Beat "hand-rub" "hand-rub" beni.id
    "Beni goes inside again and rubs the crayon across the back of the sheet. When he returns to the door, he shows you his gray fingertips. ‘I made the patch across the middle, so it will show when the paper is folded.’ The sheet is still on the mat; he goes back for it with an empty hand."
    "Beni rubbed a central grain mark on the guide."
    :after #("hand-set")
    :pattern "ask ?thing to mark the folded guide")

   (Beat "hand-return" "hand-return" beni.id
    "Beni brings the marked guide out and passes it to Liv. She holds it up: the gray grain crosses the middle of the back, and the writing on the front is clear. Fia studies where the patch falls. The pale and marked scrap is still on the tray, but the guide itself is in Liv's hands."
    "Beni handed the marked guide to Liv."
    :after #("hand-rub")
    :reveal #(#(sheet liv.id))
    :pattern "bring the folded guide back with ?thing")

   (Beat "fold-guide" "fold-guide" fia.id
    "Fia points out the middle, and Liv folds the guide with the writing inside. A strip of the gray patch remains visible on the outside. Fia runs a finger along the crease while Liv holds both ends. ‘Now it looks different even folded,’ Liv says. She keeps it in her own hand rather than returning it to the tray."
    "Liv folded the guide with Fia's help."
    :after #("hand-return")
    :pattern "make the crease with ?thing")

   (Beat "hand-end" "hand-end" liv.id
    "Liv slides the folded guide between her other papers, then pulls it out by its gray edge. ‘That saves me turning every one over,’ she says. She keeps the guide in her hand, ready to carry to class. Fia waves the crayon at Beni until he takes it back, and Liv thanks them both."
    "Liv can carry and recognize her folded guide."
    :after #("fold-guide")
    :pattern "find the folded guide with ?thing")

   (Beat "ask-fia" "ask-fia" fia.id
    "‘I noticed the little bits when I wiped my boots,’ Fia says. ‘They go all across the mat, not just round the edge.’ She curls her fingers like a row of short bristles. ‘I didn't know how the paper would look until Dad tried the scrap.’ Beni nods; the two of them remember the test rather differently from his first guess."
    "Fia explained how she noticed the mat's grain."
    :after #("test-grain")
    :pattern "ask ?thing about the little bits")

   (Beat "ask-beni" "ask-beni" beni.id
    "Beni taps the side of his crayon against his palm. ‘I wanted a quick mark and reached for the smooth tray first. It hardly showed at all.’ He glances at Fia. ‘She knew what was under our feet better than I did. The scrap was worth trying before we used Liv's good sheet.’ His voice stays low, but his smile is quick."
    "Beni described his first attempt and Fia's correction."
    :after #("test-grain")
    :pattern "ask ?thing about the first mark")

   (Beat "ask-liv" "ask-liv" liv.id
    "‘I teach with a lot of loose papers,’ Liv says. ‘A cover can get separated from the sheet it belongs to. A mark on the back travels with the guide, and I can see it without covering the words.’ She smiles at the scrap. ‘I like that Fia thought of something we already had nearby.’"
    "Liv explained why a mark on the guide helps her."
    :after #("read-scrap")
    :pattern "ask ?thing about her papers")
   )
  :rooms [street.id road.id home.id]
  :closed [home.id]
  :cast {beni.id street.id fia.id street.id liv.id street.id}
  :props {mat.id home.id
          tray street.id
          sheet street.id
          scrap None
          stone street.id
          crayon beni.id}
  :local {tray (Entity "feature" "shallow tray" #("tray")
                       "A shallow tray with a smooth bottom.")
          sheet (Entity "feature" "guide sheet" #("guide" "sheet")
                        "Liv's guide has writing on one side and room for a mark on the back.")
          scrap (Entity "feature" "paper scrap" #("scrap")
                        "A small piece of paper for trying a mark.")
          stone (Entity "feature" "small stone" #("stone")
                        "A small, smooth stone.")
          crayon (Entity "feature" "wax crayon" #("crayon")
                         "Beni's gray wax crayon.")}
  :details {mat.id "A coir mat in a shade of gray between light and dark, with a plain face and a round edge. It stays on the floor at 21 Kingfisher Way."
            home.id "The family home at 21 Kingfisher Way."
            street.id "The paved way runs past the houses and joins Leat Road."
            road.id "Leat Road joins Kingfisher Way."}
  :aliases {beni.id #("beni") fia.id #("fia") liv.id #("liv")
            mat.id #("doormat" "mat")}
  :fixtures [mat.id tray sheet scrap stone crayon]
  :open-holders {tray "on" mat.id "on" sheet "on"}
  :answers {"where is the guide sheet" sheet-place
            "what mark is on the guide" sheet-mark
            "what has liv chosen" chosen-plan
            "what happened to the scrap" scrap-state
            "where is the small stone" stone-place
            "how has the mat been used" mat-use}
  :village v))

(setv common
 #("catch guide sheet before it flies"
   "where is the guide sheet"
   "ask liv why the sheet matters"
   "what happened to the scrap"
   "try the smooth tray with beni"
   "what happened to the scrap"
   "hear the other idea from fia"
   "how has the mat been used"
   "ask beni to test the grain"
   "how has the mat been used"
   "what happened to the scrap"
   "show the grain test to liv"
   "weigh the two ideas with liv"
   "what has liv chosen"))

(setv tray-route
 #("choose the flat guide with liv"
   "what has liv chosen"
   "where is the guide sheet"
   "send the flat guide inside with beni"
   "where is the guide sheet"
   "what mark is on the guide"
   "ask beni to mark the flat guide"
   "what mark is on the guide"
   "where is the guide sheet"
   "bring the flat guide back with beni"
   "where is the guide sheet"
   "where is the small stone"
   "settle small stone on the guide"
   "where is the small stone"
   "start sorting beside liv"))

(setv hand-route
 #("choose the folded guide with liv"
   "what has liv chosen"
   "where is the guide sheet"
   "send the folded guide inside with beni"
   "where is the guide sheet"
   "what mark is on the guide"
   "ask beni to mark the folded guide"
   "what mark is on the guide"
   "where is the guide sheet"
   "bring the folded guide back with beni"
   "where is the guide sheet"
   "make the crease with fia"
   "find the folded guide with liv"))

(setv walkthroughs
 {"tray-end" (+ common tray-route)
  "hand-end" (+ common hand-route)})

(setv optional-walkthroughs
 {"tray-end"
  (+ common
     #("ask fia about the little bits"
       "ask beni about the first mark"
       "ask liv about her papers")
     tray-route)
  "hand-end"
  (+ common
     #("go to leat road"
       "go to kingfisher way"
       "ask fia about the little bits"
       "ask beni about the first mark"
       "ask liv about her papers")
     hand-route)})

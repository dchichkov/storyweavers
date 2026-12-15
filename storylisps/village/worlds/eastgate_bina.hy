"Bina and Nia share a single sheet of paper."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) bina (village.fact "bina-gray") nia (village.fact "nia-gray") meg (village.fact "meg-gray")
      comb (village.fact "bina-gray-paint-comb") home (village.one bina.id "home") street (village.one home.id "street")
      table "bina-picture-table" sheet "bina-picture-sheet" scrap "bina-picture-scrap" card "bina-picture-card")
(assert (= (get bina.fields "role") "painter"))
(assert (in bina.id (nia.targets "parent")))
(assert (in meg.id (nia.targets "parent")))
(assert (= (comb.one "owner") bina.id))
(assert (comb.allowed? "lend" bina.id))
(assert (not (comb.allowed? "take" nia.id)))
(setv entry-room street.id anchor-facts #("bina-gray" "nia-gray" "meg-gray" "bina-gray-paint-comb" "eastgate-27-gravel-cross" "gravel-cross"))
(defn outcome [w]
 (cond (in "together-finished" w.story) "Bina and Nia each made a mark on the shared picture; Nia's mark is beside Bina's line."
       (in "separate-finished" w.story) "Bina kept her picture whole and Nia made a separate picture on the spare sheet."
       True "The picture plan has not yet been completed."))
(defn choice-answer [w]
 (cond (in "together-choice" w.story) "Bina chose to share the one picture, giving Nia a place for her own mark."
       (in "separate-choice" w.story) "Bina chose to keep her picture whole and offer Nia the spare sheet."
       True "Bina has not yet chosen how to share the paper."))
(setv story-type
 (connected-story "A Mark Beside Mine" street.id
  "Bina is making a picture outside her home on Gravel Cross. Nia wants to add a mark, and Meg has brought one spare sheet. Bina likes the picture as it is and is unsure whether another mark will change the part she worked hard on. Nia wants her mark to be her own, not a mark Bina makes for her."
  "Ask both painters what matters, choose how to share the paper, and let each person make a real mark."
  {"together-finished" #("shared-picture" "Bina and Nia made a picture together.") "separate-finished" #("two-pictures" "Each painter made a separate picture.")}
  #((Beat "heard-bina" "ask-picture" bina.id
      "Bina shows you the long painted line on her sheet. ‘I worked on this bend for a while. Nia wants to add something, and I want her to have a turn, but I don't want the bend painted over.’ Nia says she does not know where Bina wants the mark. Meg places a spare sheet on the table and asks them to talk before either uses the paint."
      "Bina wants to protect the bend; Nia wants a place for her own mark." :pattern "ask ?thing about the picture")
    (Beat "heard-nia" "ask-nia" nia.id
      "Nia points beside the bend. ‘I wanted to make a little line that goes toward yours, not across it.’ Bina asks whether Nia would be happy to work on a second sheet instead. ‘Maybe. I would like you to look at it with me if I do.’ Meg says the spare sheet is available, but the choice should be agreed before anyone changes the first picture."
      "Nia wants her own mark and would like Bina to look at it with her." :after #("heard-bina") :pattern "ask ?thing what she wants to make")
    (Beat "ask-bend" "ask-bend" bina.id
      "Bina traces the air above the line without touching the wet paint. She wanted it to turn slowly and not end in a sharp point. Nia says she thought it looked like a path seen from above. Bina smiles at the new idea, though she did not paint a path on purpose. She wants the bend to remain visible whatever they choose."
      "Bina values the slow bend; Nia sees a path in it." :after #("heard-nia") :pattern "ask ?thing about the bend")
    (Beat "ask-mark" "ask-mark" nia.id
      "Nia moves her finger beside the bend. “I want a line that comes close, like a friend walking next to it.” Meg asks if the line has to be the same color. Nia says no; she would rather choose after seeing the space. Bina agrees that Nia should choose her own color and shape if she makes the mark."
      "Nia wants a line of her own that comes near Bina’s bend." :after #("heard-nia") :pattern "ask ?thing about her mark")
    (Beat "ask-paper" "ask-paper" meg.id
      "Meg brought one spare sheet from home. It can be used for a small test and then kept, or it can become a separate finished picture. Nia asks if drawing a test uses up the whole sheet. Meg points to its blank side and says they can decide which side to use after trying a small mark. There is not a second spare today."
      "Meg offered one spare sheet for a test or a separate picture." :after #("heard-nia") :pattern "ask ?thing about the spare sheet")
    (Beat "ask-comb" "ask-comb" bina.id
      "Nia notices Bina’s paint comb and asks if it can make the mark. Bina says it is her own tool and Nia must ask before taking it. Today Bina offers a brush instead; the comb stays with her. “The brush will let you make the line you described,” she says. Nia accepts the brush without moving the comb."
      "Bina kept her own paint comb and offered Nia a brush for her line." :after #("heard-nia") :pattern "ask ?thing about the paint comb")
    (Beat "ask-color" "ask-color" nia.id
      "Nia points to two colors and asks whether either would cover Bina’s line. Bina explains that a dark mark over wet paint could hide some of it, regardless of which color Nia chooses. Nia decides to choose color after deciding where the mark belongs. Meg puts the paint where both can see it but no one needs to reach across the wet sheet."
      "Nia will choose a color after settling where her mark belongs." :after #("heard-nia") :pattern "ask ?thing about color")
    (Beat "ask-wet" "ask-wet" bina.id
      "Bina says the bend is still wet and a hand dragged through it would change the edge. Nia asks how to get close without touching it. Meg offers to hold the sheet while they point, then move her hand before any painting begins. Bina likes the idea because it gives Nia room to act without treating her as a person who needs to be controlled."
      "Meg can steady the sheet for planning and clear her hand before painting." :after #("heard-nia") :pattern "ask ?thing about the wet paint")
    (Beat "ask-feeling" "ask-feeling" nia.id
      "Nia says she wants to be part of Bina’s picture because the line looks like a path for two. A separate sheet would let her paint anything, but the marks would not actually touch. Bina says she hears the disappointment and does not promise a shared sheet before deciding. Meg suggests keeping both feelings in view while they talk about the actual space."
      "Nia values a shared picture but understands that a separate sheet offers more freedom." :after #("heard-nia") :pattern "ask ?thing how the choice feels")
    (Beat "ask-space" "ask-space" meg.id
      "Meg moves a cup of water away from the table edge and checks that the path outside remains clear. One sheet leaves room beside it; two sheets will need a wider area. Nia tries reaching the spare paper without leaning over the wet bend. Meg turns it slightly so Nia can work from her own side."
      "Meg made room for Nia to reach the paper without crossing the wet picture." :after #("heard-nia") :pattern "ask ?thing about the table")
    (Beat "ask-time" "ask-time" bina.id
      "Bina says the picture does not have to be finished in the next minute. She would rather make a choice she can explain than rush a mark and wish she had asked Nia first. Nia says she can wait for Bina to decide if she knows her own turn is still coming. Meg agrees to keep the paper flat while they think."
      "Bina has time to decide, and Nia will still have a turn." :after #("heard-nia") :pattern "ask ?thing about waiting")
    (Beat "ask-sign" "ask-sign" nia.id
      "Nia wants people who see the picture to know which mark she made. Bina says they can sign a shared picture together, or put a name on each separate sheet. Nia does not want Meg to sign for her. Meg agrees to leave the pencil where Nia can reach it and let each painter make their own name."
      "Nia wants to identify her own work and sign for herself." :after #("heard-nia") :pattern "ask ?thing about a name")
    (Beat "ask-change" "ask-change" bina.id
      "Bina asks what would happen if the line on the shared sheet ended closer to the bend than the practice line. Nia says they would need to accept that a real mark might differ from a test. Bina agrees: the practice can inform her choice, but cannot make the result perfectly predictable. They will not paint until both accept the space."
      "A test can inform the choice but cannot guarantee the exact final mark." :after #("heard-nia") :pattern "ask ?thing about a lasting mark")
    (Beat "ask-listener" "ask-listener" meg.id
      "Meg says she can listen while Bina and Nia decide, but she will not choose for them. Bina owns the first picture; Nia owns the mark she wants to make. Meg offers the spare sheet and a steady hand when asked. Nia says that is enough help. Bina thanks Meg for giving them time to reach an agreement themselves."
      "Meg offers materials and help without deciding for either painter." :after #("heard-nia") :pattern "ask ?thing how she can help")
    (Beat "together-choice" "choose-together" bina.id
      "Bina chooses to share the first picture. She points to an open space beside the bend and asks Nia if that gives her enough room. Nia says yes, provided she can decide the shape herself. Meg puts the spare sheet aside for a test, because once paint goes on the first sheet the new mark cannot simply be taken away."
      "Bina offered space on the shared picture; Nia keeps control of her mark." :after #("heard-nia") :group "paper" :pattern "choose the shared picture with ?thing")
    (Beat "together-test" "test-mark" nia.id
      "Nia draws her planned line on the spare sheet first. It approaches the bend but stops short. Bina looks at it and says the shape leaves the bend visible. Nia asks whether Bina wants an exact copy. ‘No,’ Bina says. ‘I only wanted to know where it might go. The mark is yours.’ Nia folds the test aside."
      "Nia tested a line beside the bend without changing the shared picture." :after #("together-choice") :pattern "test the shared mark with ?thing")
    (Beat "together-space" "check-space" meg.id
      "Meg holds the shared sheet flat while Nia points to the place she chose. Bina confirms that the bend will stay clear. Meg then lets go so Nia can reach without painting over another person's hand. The group checks that the paint is on the side Nia can reach and that the sheet will not slide."
      "Meg steadied the sheet for a check and cleared Nia's reach." :after #("together-test") :pattern "check the shared space with ?thing")
    (Beat "together-finished" "make-together" nia.id
      "Nia paints her own line beside Bina's bend. It stops a little nearer than the test line, but does not cross it. Bina looks and says, ‘I can see both our lines.’ The new mark is now part of the picture; it cannot be taken back as if the choice had not happened. Nia signs the corner beside Bina, and Meg keeps the sheet flat while it dries."
      "Nia added her own lasting mark beside Bina's bend." :after #("together-space") :reveal #(#(sheet meg.id) #(scrap nia.id)) :pattern "make the shared mark with ?thing")
    (Beat "separate-choice" "choose-separate" bina.id
      "Bina chooses to keep her first picture as it is and offers the spare sheet to Nia. Nia looks disappointed that her mark will not touch the bend. Bina acknowledges that cost and promises to look at Nia's finished picture beside hers. Meg puts the two sheets apart so nobody mistakes the spare for the first picture."
      "Bina kept the first picture unchanged and offered Nia her own sheet." :after #("heard-nia") :group "paper" :pattern "choose separate pictures with ?thing")
    (Beat "separate-test" "plan-separate" nia.id
      "Nia draws a line on her sheet that approaches an empty space. ‘That can be where Bina's bend would be if the pictures were next to each other,’ she says. Bina asks whether Nia wants her to add a bend. Nia says no; she wants the space to remain hers. Bina agrees to look without changing it."
      "Nia planned her own picture and declined an added mark from Bina." :after #("separate-choice") :pattern "plan the second picture with ?thing")
    (Beat "separate-place" "place-pictures" meg.id
      "Meg sets the sheets side by side without letting their wet edges touch. Nia can see how her line relates to Bina's bend while each picture remains separate. Bina notices that the two sheets take more table space. Meg moves the paint away from the edge and leaves the path past the table clear."
      "Meg arranged both sheets side by side, taking more space but keeping each separate." :after #("separate-test") :pattern "place the two pictures with ?thing")
    (Beat "separate-finished" "finish-separate" nia.id
      "Nia paints her own line on the spare sheet. Bina keeps her first picture unchanged and stands beside Nia to look. The two lines do not touch, which Nia still regrets a little, but she likes the space she made. Bina points to a place where the pictures seem to meet when placed together. Meg leaves a gap between them while they dry."
      "Nia made a separate picture; Bina preserved the first and looked at both." :after #("separate-place") :reveal #(#(sheet bina.id) #(scrap nia.id)) :pattern "finish the second picture with ?thing"))
  :rooms [street.id] :cast {bina.id street.id nia.id street.id meg.id street.id}
  :props {table street.id sheet table scrap table card None}
  :local {table (Entity "feature" "the picture table" #("table") "A table with a clear path beside it.") sheet (Entity "item" "Bina's picture" #("picture" "sheet") "A picture with a long painted bend.") scrap (Entity "item" "the spare sheet" #("spare") "A spare sheet for a test or a second picture.") card (Entity "item" "the picture card" #("card") "A card for remembering who made a mark.")}
  :fixtures [table sheet scrap card] :open-holders {table "on"} :aliases {bina.id #("bina") nia.id #("nia") meg.id #("meg")}
  :answers {"what happened to the pictures" outcome "what did bina choose" choice-answer "where is bina's picture" (fn [w] (at-item w sheet)) "where is the spare sheet" (fn [w] (at-item w scrap))} :village village))
(setv walkthroughs {"together-finished" #("ask bina about the picture" "ask nia what she wants to make" "choose the shared picture with bina" "test the shared mark with nia" "check the shared space with meg" "make the shared mark with nia")
 "separate-finished" #("ask bina about the picture" "ask nia what she wants to make" "choose separate pictures with bina" "plan the second picture with nia" "place the two pictures with meg" "finish the second picture with nia")})
(setv optional-walkthroughs {"together-finished" #("ask bina about the picture" "ask nia what she wants to make" "ask bina about the bend" "ask nia about her mark" "ask meg about the spare sheet" "ask bina about the paint comb" "ask nia about color" "ask bina about the wet paint" "ask nia how the choice feels" "ask meg about the table" "ask bina about waiting" "ask nia about a name" "ask bina about a lasting mark" "choose the shared picture with bina" "test the shared mark with nia" "check the shared space with meg" "make the shared mark with nia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

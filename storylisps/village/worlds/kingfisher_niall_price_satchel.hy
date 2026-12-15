"An unexpected catch on Kingfisher Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "niall-price-satchel")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      sue (v.fact "sue-hale")
      home (v.fact "kingfisher-29-kingfisher-way")
      way (v.fact "kingfisher-way")
      road (v.fact "leat-road")
      board "snag-scene-board"
      clip "snag-scene-clip"
      slip "snag-scene-slip"
      tray "snag-scene-tray"
      thread "snag-scene-thread"
      stitches "snag-scene-stitches")

(assert (and (= (satchel.one "owner") niall.id)
             (satchel.allowed? "shift" niall.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "join") "seam")))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")
             (= (get sue.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") way.id)))
(assert (and (= (way.attribute "access") "open")
             (in road.id (way.targets "joins"))))

(setv entry-room way.id
      anchor-facts #("niall-price-satchel" "niall-price" "zora-fay"
                     "sue-hale" "kingfisher-29-kingfisher-way"
                     "kingfisher-way" "leat-road"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn seam-state [w]
  (cond
    (in "mend" w.story)
    "Sue has sewn the open seam. New stitches cross the place where the old thread broke."
    (in "pull" w.story)
    "The seam opened when Niall pulled. The broken edge is still not sewn."
    True
    "The satchel is caught at the clip; its seam has not yet opened."))

(defn evidence-state [w]
  (cond
    (in "trace" w.story)
    "The slip has a drawing of the open seam. The little piece of old thread remains on the clip."
    (in "compare" w.story)
    "A piece of old thread is caught on the clip. It matches the broken thread at the seam."
    (in "pull" w.story)
    "Something small is caught on the clip, but nobody has compared it with the seam yet."
    True
    "No broken thread has been found."))

(defn niall-plan [w]
  (cond
    (in "choose-preserve" w.story)
    "Niall chose to leave the seam as it broke, so he can show the original edge."
    (in "choose-repair" w.story)
    "Niall chose to make a drawing first and then have Sue sew the seam."
    (in "change-mind" w.story)
    "Niall wanted the seam sewn at once. After seeing the caught thread, he wants a record or the original edge kept."
    (in "pull" w.story)
    "Niall wants Sue to sew the seam at once."
    True
    "Niall wants to free his satchel from the clip."))

(defn slip-state [w]
  (+ (at-item w slip)
     (if (in "trace" w.story)
       " It has a drawing of the broken seam."
       " It has no drawing of the seam.")))

(defn clip-state [w]
  (cond
    (in "compare" w.story)
    "The clip caught a piece of the old seam thread. The clip and thread are still on the board."
    (in "pull" w.story)
    "Something caught on the clip when Niall pulled; it has not been compared with the seam."
    True
    "The clip is on the board, with the satchel caught against it."))

(setv story-type
  (connected-story
    "Niall and the Thread on the Clip"
    way.id
    "A sharp little snap stops Niall on Kingfisher Way. His green cloth satchel is caught against the metal clip on a board of papers. A slip has landed on the paving. Zora catches the board before it tips, while Sue reaches for the slip with her foot. ‘Wait,’ Niall says. ‘I don't know which way it caught.’"
    "Help Niall deal with the caught satchel and decide what to do with its broken seam."
    {"repair-end" #("seam-sewn" "The satchel rests on the board with new stitches; the slip keeps a drawing of the old break.")
     "preserve-end" #("seam-kept" "The satchel, still not sewn, rests on the tray, with its broken edge available to show.")}
    #(
      (Beat "steady" "steady-board" niall.id
        "You steady the board while Niall eases the satchel down onto it. The clip still holds a fold of cloth, but the weight is no longer pulling on his hand. Zora keeps one finger on the board's edge. ‘That's better,’ she says. Sue watches the little gap between the metal and the green cloth. The slip stays on the paving."
        "Niall set the caught satchel on the board."
        :reveal #(#(satchel.id board))
        :pattern "steady the board with ?thing")

      (Beat "pull" "free-fold" niall.id
        "Niall tries to lift the fold straight off the clip. The cloth comes free, but a dry little tear follows it: the seam has opened, and a short bit of thread catches on the metal. He stops with his hand in the air. ‘I thought it was only the fold,’ he says. ‘Sue, could you sew it for me now?’"
        "Niall freed the cloth but opened the seam."
        :after #("steady")
        :reveal #(#(thread clip))
        :pattern "free the fold with ?thing")

      (Beat "witness" "hear-snag" zora.id
        "Zora bends close without touching the cloth. ‘I saw the fold catch before Niall pulled,’ she says. ‘I didn't see the seam open until afterward.’ Her finger follows the air above the clip, not the edge itself. ‘I drive with a route to keep. I like knowing which turn came first, particularly when two things happen so close together.’"
        "Zora distinguished the first catch from the later tear."
        :after #("pull")
        :pattern "hear the snag from ?thing")

      (Beat "compare" "compare-threads" niall.id
        "You point out the little thread on the clip. Niall leans in beside you and holds the broken seam near it. The color and twist match; the end on the clip lies against the sharp corner that caught the cloth. ‘Oh,’ he says quietly. ‘That can show where my pull ended.’ He leaves the old thread on the metal."
        "Niall noticed the matching thread on the clip."
        :after #("witness")
        :pattern "compare the threads with ?thing")

      (Beat "slip" "rescue-slip" sue.id
        "Sue catches the slip under her shoe before the breeze can take it farther. You lift it from the paving and smooth it on the board beside the satchel. There is a clean side with room for a drawing. ‘A useful bit of paper,’ Sue says. ‘Though paper won't hold a bag together.’ Niall smiles, but keeps looking at the seam."
        "The visitor moved the slip onto the board."
        :after #("compare")
        :reveal #(#(slip board))
        :pattern "rescue the slip with ?thing")

      (Beat "corner" "study-corner" sue.id
        "Sue points to the corner of the clip. ‘There. It isn't the whole clip that caught; it's that little raised edge.’ You look along it and see where the old thread bends around the metal. Sue offers to sew, then holds back her hand. ‘If I close that seam, the broken ends won't sit in quite the same place.’"
        "Sue identified the raised corner and the effect of sewing."
        :after #("slip")
        :pattern "study the corner with ?thing")

      (Beat "change-mind" "reconsider-seam" niall.id
        "Niall starts to bring the broken edges together, then stops. ‘I asked you to sew it at once, Sue. I didn't know the clip had kept that thread.’ He wants to show how the seam broke, not merely say that it did. ‘Let's keep the original edge, or draw it before we change it. I can wait a little.’"
        "The caught thread made Niall think again about immediate sewing."
        :after #("corner")
        :pattern "reconsider the seam with ?thing")

      (Beat "options" "weigh-options" sue.id
        "Sue lays a finger on the blank part of the slip. ‘Draw the broken ends, and I can sew afterward. Or leave them just as they are and put the satchel where the edge can be seen.’ Zora likes the drawing: she wants Niall to have a usable bag. Niall studies the seam. He has not chosen either way yet."
        "Sue offered a drawing before sewing or the unchanged edge."
        :after #("change-mind")
        :pattern "weigh the options with ?thing")

      (Beat "choose-repair" "choose-sewing" niall.id
        "‘A drawing first, then the sewing,’ Niall says. ‘I want to carry things in it again, and I want to remember what we saw.’ Sue brings her hands together, ready to work when the drawing is done. Zora holds the slip flat against the breeze. The satchel remains on the board, with the seam open."
        "Niall chose a drawing followed by sewing."
        :after #("options")
        :group "seam-choice"
        :pattern "choose sewing with ?thing")

      (Beat "trace" "draw-break" zora.id
        "Zora holds the slip while you draw the two broken ends and the little corner of the clip. Niall points out the place where the cloth folded, and you add a short line for it. ‘That looks like what I saw,’ Zora says, ‘though I didn't see the thread until Niall showed me.’ The drawing stays on the slip."
        "The visitor drew the broken seam on the slip."
        :after #("choose-repair")
        :pattern "draw the break with ?thing")

      (Beat "mend" "sew-seam" sue.id
        "Sue takes her time with the cloth on the board. Her needle goes in and out, and a line of new stitches brings the broken edges together. She leaves the old thread on the clip alone. Niall watches the last stitch settle. ‘It's different now,’ he says, touching the drawing rather than the newly sewn seam."
        "Sue sewed the seam; the new stitches are visible."
        :after #("trace")
        :reveal #(#(stitches satchel.id))
        :pattern "sew the seam with ?thing")

      (Beat "test-sewing" "check-stitches" niall.id
        "Niall puts a hand under the satchel and gently lifts one side, then settles it back on the board. The new stitches hold through that small movement. ‘That's enough for me to see today,’ he says. He does not fill the bag or pull hard on the seam. Sue leans close to look at the line of sewing."
        "Niall tested the new stitches with a small lift."
        :after #("mend")
        :pattern "check the stitches with ?thing")

      (Beat "repair-end" "finish-sewing" niall.id
        "Niall turns the slip so the drawing faces up beside his satchel. ‘I can see the old break here and the new stitches there,’ he says. Sue pats the board lightly, well away from the clip. Zora smiles at Niall. ‘You can decide when to fill it again. For now, your drawing won't blow off.’"
        "The sewn satchel and the drawing remain on the board."
        :after #("test-sewing")
        :pattern "finish the sewing with ?thing")

      (Beat "choose-preserve" "choose-original" niall.id
        "Niall looks from the slip to the broken seam. ‘I'd rather keep the edge itself,’ he says. ‘A drawing would help, but I want to show exactly where the thread came away.’ Sue puts her needle aside without sewing. Zora nods toward the shallow tray. The satchel is still on the board; Niall has not moved it yet."
        "Niall chose not to sew the broken edge."
        :after #("options")
        :group "seam-choice"
        :pattern "choose the original with ?thing")

      (Beat "move-tray" "shift-satchel" niall.id
        "Niall lifts the satchel clear of the board and sets it on the shallow tray, with the open seam facing up. You steady the tray as he lowers it. No new stitch crosses the broken ends. ‘Now the clip can't catch it again,’ he says. The old bit of thread remains on the clip, and the slip stays on the board."
        "Niall moved the satchel, still not sewn, onto the tray."
        :after #("choose-preserve")
        :reveal #(#(satchel.id tray))
        :pattern "shift the satchel with ?thing")

      (Beat "angle" "show-edge" zora.id
        "Zora moves to the other side of the tray and points out a thin line of light between the broken edges. You crouch beside her. From here the end of the old thread is easy to see without opening the seam any wider. ‘That's the view I wanted,’ Niall says. Sue keeps her hands in her lap."
        "Zora found a clear view of the edge that was still not sewn."
        :after #("move-tray")
        :pattern "show the edge with ?thing")

      (Beat "describe-break" "describe-break" sue.id
        "Sue looks from the satchel to the clip without moving either. ‘The thread on the clip and the end on the bag make a good pair to show,’ she says. ‘I can still sew the seam another day if Niall wants me to.’ Niall thanks her. The slip is blank on the board; the original edge is on the tray."
        "Sue described what can be shown before any later sewing."
        :after #("angle")
        :pattern "describe the break with ?thing")

      (Beat "preserve-end" "finish-preserving" niall.id
        "Niall leaves the satchel on the tray, its broken seam facing up. He sets the tray where he can show the edge without lifting the cloth against the clip. ‘I'll carry my papers another way for now,’ he says. Zora holds the board steady while he takes another look at the little thread caught on its metal corner."
        "The satchel, still not sewn, remains visible on the tray."
        :after #("describe-break")
        :pattern "finish preserving with ?thing")

      (Beat "old-snag" "recall-snag" zora.id
        "Zora remembers the first movement clearly: the fold caught against the clip, and Niall stopped. ‘I saw the cloth pull toward the metal,’ she says. ‘The seam opened on his next try.’ She holds her hands apart to show the two moments. ‘I don't want my first glimpse to stand in for what happened afterward.’"
        "Zora recalled the catch and the later pull separately."
        :after #("witness")
        :pattern "recall the first snag with ?thing")

      (Beat "sewing-talk" "discuss-sewing" sue.id
        "Sue rubs a thumb against her fingertip. ‘A stitch can bring two edges together, but it can't put the old thread back exactly as it was,’ she says. She likes a neat line of sewing, and she also likes knowing what she is sewing over. ‘A drawing can show a lot. The cloth itself can show a little more.’"
        "Sue explained what new stitches change."
        :after #("corner")
        :pattern "discuss sewing with ?thing")

      (Beat "paper-talk" "discuss-paper" niall.id
        "Niall touches the board beside the slip. ‘A drawing can travel with me without making anyone handle the broken cloth,’ he says. ‘But it depends on what we notice while we draw it.’ He glances at the clip. ‘The bit of thread there gave me a question I didn't know to ask when I first heard the tear.’"
        "Niall explained what a drawing can and cannot show."
        :after #("change-mind")
        :pattern "discuss the paper with ?thing")
    )
    :rooms [way.id road.id home.id]
    :closed [home.id]
    :cast {niall.id way.id zora.id way.id sue.id way.id}
    :props {satchel.id niall.id
            board way.id
            clip board
            slip way.id
            tray way.id
            thread None
            stitches None}
    :local {board (Entity "feature" "the paper board" #("board")
                    "A flat board with a small metal clip at one edge.")
            clip (Entity "feature" "the metal clip" #("clip")
                   "A small metal clip with a raised corner.")
            slip (Entity "feature" "the paper slip" #("slip" "paper")
                   "A small slip of paper with a clean side.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with room for the satchel.")
            thread (Entity "feature" "the old thread" #("thread")
                     "A short piece of old thread.")
            stitches (Entity "feature" "the new stitches" #("stitches")
                       "A line of new stitches in the cloth.")}
    :details {way.id "The paved way runs past Niall's home. The board and tray are out on the public path."
              road.id "Leat Road bends away from Kingfisher Way."
              niall.id "Niall speaks quietly and watches the satchel closely."
              zora.id "Zora has a quick smile and a careful eye for what happened first."
              sue.id "Sue watches the cloth and keeps her hands ready."
              satchel.id "Niall's green cloth satchel is neither dark nor light, and it has gray trim."}
    :aliases {niall.id #("niall")
              zora.id #("zora")
              sue.id #("sue")
              satchel.id #("satchel" "bag")}
    :fixtures [satchel.id board clip slip tray thread stitches]
    :open-holders {board "on" clip "on" tray "on" satchel.id "on"}
    :answers {"where is the satchel" satchel-place
              "what happened to the seam" seam-state
              "what evidence is there" evidence-state
              "what does niall want" niall-plan
              "where is the slip" slip-state
              "what is on the clip" clip-state}
    :village v))

(setv common
  #("steady the board with niall"
    "free the fold with niall"
    "hear the snag from zora"
    "compare the threads with niall"
    "rescue the slip with sue"
    "study the corner with sue"
    "reconsider the seam with niall"
    "weigh the options with sue"))

(setv repair-route
  #("choose sewing with niall"
    "draw the break with zora"
    "sew the seam with sue"
    "check the stitches with niall"
    "finish the sewing with niall"))

(setv preserve-route
  #("choose the original with niall"
    "shift the satchel with niall"
    "show the edge with zora"
    "describe the break with sue"
    "finish preserving with niall"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "preserve-end" (+ common preserve-route)})

(setv optional-walkthroughs
  {"repair-end"
   (+ common #("recall the first snag with zora"
               "discuss sewing with sue"
               "discuss the paper with niall")
      repair-route)
   "preserve-end"
   (+ common #("recall the first snag with zora"
               "discuss sewing with sue"
               "discuss the paper with niall")
      preserve-route)})

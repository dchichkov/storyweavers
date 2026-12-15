"A pressing problem: whether to report an uncertain taste or repeat the test."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.rules [RuleError])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      press (village.fact "orchard-press")
      chute (village.fact "orchard-press-apple-chute")
      marker (village.fact "orchard-press-apple-chute-location-marker")
      crate-room (village.fact "orchard-press-crate-room")
      mae (village.one press.id "stewards")
      erin (village.fact "erin-cole")
      fold (village.one press.id "street")
      sample "juice-sample" cup "sample-cup" record "press-record")
(assert (press.allowed? "manage" mae.id))
(assert (marker.allowed? "shift" mae.id))
(assert (= (get (village.initial-placement marker.id) 0) chute.id))
(assert (= (chute.one "building") press.id))
(assert (= (crate-room.one "building") press.id))
(assert (= (get crate-room.fields "access") "staff"))
(assert (in erin.id (mae.targets "child")))

(defn result-answer [w]
  (cond (in "reported" w.story) "Mae reported a tart taste with a note that only one cup was tried."
        (in "repeated" w.story) "Erin and Mae repeated the taste with a clean cup before recording the result."
        (in "compared" w.story) "The first taste may have come from the cup; no conclusion is recorded yet."
        True "The taste has not been checked."))
(defn comparison-answer [w]
  (cond (in "checked-method" w.story)
          "Erin and Mae agreed to use the same sample, a clean cup, and a fresh sip for a second test."
        (in "made-table" w.story)
          "The comparison table has a place for each cup and its result, but the method has not been checked."
        (in "asked-delay" w.story)
          "Mae asked the neighbor about waiting; the neighbor can spare a few minutes."
        True "No comparison has been prepared."))
(defn neighbor-answer [w]
  (cond (in "reported" w.story) "The neighbor received the first taste with its uncertainty."
        (in "repeated" w.story) "The neighbor waited for a clean-cup test and received both observations."
        (in "asked-delay" w.story) "The neighbor said a few minutes would be all right, but wants the uncertainty recorded."
        True "Mae has not asked the neighbor whether they can wait."))
(defn cup-answer [w]
  (cond (in "repeated" w.story) "The clean cup has been used for the second test and returned to Mae."
        (in "reported" w.story) "The first cup remains with Mae; no second cup was used."
        (in "compared" w.story) "Mae has offered a clean cup for a second test."
        True "The cup is beside Mae at the press."))
(defn record-answer [w]
  (cond (in "reported" w.story) "The record says tart, with a clear note that the cup may have affected it."
        (in "repeated" w.story) "The record says the second sample tasted mild; the first result remains as a note."
        (in "heard-choice" w.story) "The record has room for the first result and its uncertainty."
        True "The record is still blank."))
(setv story-type
 (connected-story "The Taste in the Cup" fold.id
   "You are Erin Cole, waiting with Mae on Lime Fold outside Orchard Press. A neighbor wants the result of a small apple pressing. Earlier you tasted the first cup and said it was tart; then you noticed a little juice from an earlier pressing in the bottom. Mae manages the press, and she can invite you in to look at the sample and record together. You are no longer sure what your first taste means."
   "Work out what the first taste shows and decide how to report it."
   {"reported" #("reported" "The neighbor gets an answer now, with the uncertainty plainly attached. Nobody can mistake the first taste for a settled result.")
    "repeated" #("repeated" "The neighbor waits a little longer. The new taste gives Mae a clearer result, and Erin's first observation stays on the record too.")}
   #((Beat "invited-inside" "invite-inside" mae.id
       "You tell Mae you want to check the cup before she reports the taste. She looks through the press door toward the work table. ‘Come in with me, Erin. I manage the press and I'll stay with you while we look. The work table and apple chute are all we need; the crate room is for staff.’ She opens the door, calls to the neighbor that you are checking the result, and leads the way inside. You may follow her into the press now."
       "Mae, the press steward, invited Erin inside for the tasting and will supervise the visit." :pattern "ask ?thing to invite me inside" :reveal #(#(mae.id press.id)))
     (Beat "mae-memory" "ask-mistakes" mae.id
       "‘Have you ever written down the wrong thing?’ you ask. Mae turns the pencil in her fingers. ‘Once I wrote down the right number beside the wrong day. I crossed it out, left it legible, and wrote why. If someone follows my work later, they deserve to know what changed.’ You look again at the space beside your own first answer."
       "Mae explained why she keeps a readable account of corrections." :pattern "ask ?thing about mistakes")
     (Beat "sample-look" "inspect-sample" sample
       "The sample is pale and still. Looking at it cannot tell you whether it is tart or mild. Mae says the color can be useful for comparing two cups, but a taste needs a clean cup. You hold it up to the light and see no loose pieces of apple."
       "The sample's appearance alone cannot settle the question of taste." :pattern "look closely at ?thing")
     (Beat "heard-mae" "ask-taste" mae.id
       "‘I said tart too quickly,’ you tell Mae. ‘There was something already in the cup.’ Mae puts down her pencil. ‘Thank you for telling me. A wrong answer is less trouble when we know how it happened. Show me the cup before I write anything.’"
       "Erin told Mae that the first cup contained a little earlier juice." :after #("invited-inside") :pattern "tell ?thing about the cup")
     (Beat "examined-cup" "check-cup" cup
       "A thin ring of old juice sits below the mark where Mae poured the new sample. You smell the cup: the old juice is sharp. Mae says, ‘That could explain the taste. It doesn't prove the new juice is mild, either.’ You agree that the first taste cannot settle the question."
       "The old juice in the cup could have changed the first taste." :after #("heard-mae") :pattern "check ?thing")
     (Beat "compared" "check-marker" chute.id
       (+ "At the apple chute, the " (marker.attribute "base" "autumn-afternoon") " marker shows where Mae keeps the pressing lots apart. Mae points to the little sample she drew from today's lot. ‘We know where this came from,’ she says. ‘The doubt is the cup, not which apples went through.’ She offers to fetch a clean cup herself.")
       "The chute marker confirmed the sample's lot; the cup remains uncertain." :after #("examined-cup") :pattern "inspect the lot at ?thing")
     (Beat "heard-choice" "discuss-record" mae.id
       "You ask, ‘Must we throw the first answer away?’ ‘No,’ says Mae. ‘We can report it now and say what was in the cup. Or we can try again in a clean cup and give the neighbor both observations. That takes a few minutes.’ You point to the empty space on the record. ‘Either way, let's write the doubt where they can see it.’"
       "Mae offered an immediate qualified report or a second taste in a clean cup." :after #("compared") :pattern "discuss the record with ?thing")
     (Beat "asked-delay" "ask-delay" mae.id
       "You look toward the door. ‘Can the neighbor wait while we try again?’ Mae says she will ask, and steps out to the public side of the press. You can hear the exchange through the open door. ‘A few minutes is fine,’ the neighbor says, ‘but please write down what was uncertain. I need to know whether this is a result or a guess.’ Mae comes back and repeats the answer to you. ‘We still have a choice,’ she says. ‘A careful report now is useful too.’ The neighbor's answer removes the pressure to hurry without deciding for you."
       "The neighbor can wait a few minutes and wants the uncertainty recorded." :after #("heard-choice") :pattern "ask ?thing about the wait")
     (Beat "made-table" "prepare-comparison" record
       "You turn the record sideways and draw two columns. Over the first you write FIRST CUP; under it you write TART and OLD JUICE. You leave the second column empty. Mae reads it and asks whether the word old describes the apples. ‘No, the juice left in the cup,’ you say. You add IN CUP so the next reader won't have to guess. The second column is only a place to write a result. Drawing it does not mean you have already decided to run the test."
       "Erin made a comparison table and made clear that the old juice was in the first cup." :after #("asked-delay") :pattern "prepare a comparison on ?thing")
     (Beat "checked-method" "plan-repeat" mae.id
       "‘If we taste again, what must stay the same?’ Mae asks. You point to the sample from the marked lot. ‘The juice. We change only the cup.’ Mae adds that you should each take a fresh sip rather than taste what is already on a spoon. You say the plan back to her: same sample, clean cup, fresh sip. She nods. ‘Then if it tastes different, we have a better reason to suspect the first cup.’ She places a clean cup within reach, but leaves the sample where it is until you choose."
       "The second-test plan keeps the sample the same and changes the cup." :after #("made-table") :pattern "plan the repeat with ?thing")
     (Beat "checked-place" "check-room" mae.id
       "You look toward the Crate Room. Its door is marked for staff. You ask Mae whether the clean cup came from there. ‘I brought it out myself,’ she says. ‘You don't need to go through that door. The sample and record can stay here where we can both see them.’ You stand back from the door and check the table instead: sample on one side, record on the other, enough room between them to keep the paper dry."
       "Mae kept the staff room private and brought the clean cup to the public work area." :after #("checked-method") :pattern "ask ?thing about the staff room")
     (Beat "smelled-sample" "smell-sample" sample
       "You smell the sample without putting the old cup near it. The smell is gentle, but Mae asks whether that is enough to write MILD. You think about it. ‘It tells us what it smells like. It doesn't tell us what it tastes like.’ Mae writes SMELL beside a separate blank space rather than adding it to the taste column. ‘Two observations can sit next to one another without becoming the same observation,’ she says. You both smell it once more and agree that neither of you notices the sharp smell from the cup."
       "The sample smelled gentle, a separate observation from its taste." :after #("heard-choice") :pattern "smell ?thing")
     (Beat "read-back" "read-comparison" record
       "You read the first column to Mae, including the words IN CUP. She asks you to cover the second column with your hand and imagine that you have arrived after the tasting. ‘Could you tell which answer was checked twice?’ You look at the blank second space. ‘Not yet. We haven't done it.’ Mae agrees. She adds a small heading, NUMBER OF TASTES, so that a later reader can see the difference between one uncertain taste and a repeat. You leave the number blank until you choose."
       "Erin checked that the record distinguishes the first taste from any later test." :after #("made-table") :pattern "read the comparison on ?thing")
     (Beat "reported" "report-now" mae.id
       "‘Let's tell them now,’ you say. Mae writes TART, then adds: FIRST CUP HAD EARLIER JUICE. She reads the whole line back to you. ‘Will they know we aren't sure?’ you ask. ‘That's why the second part is beside the first,’ she says. She takes the record to the waiting neighbor, who can choose whether to wait for another test."
       "Mae reported the first taste with the cup's uncertainty beside it." :after #("heard-choice") :group "report" :pattern "report the first taste with ?thing" :reveal #(#(record mae.id) #(cup mae.id)))
     (Beat "repeated" "repeat-taste" mae.id
       "‘I'd like to try again,’ you say. Mae uses a clean cup and pours a little of the same sample. You taste it. ‘Mild this time.’ Mae tastes it too and nods. She writes both results and circles the note about the first cup. ‘Now the neighbor can see what we changed,’ she says. The extra test took time, but the first mistake helped you find the answer."
       "A clean cup produced a mild second taste; Mae recorded both observations." :after #("heard-choice") :group "report" :pattern "repeat the taste with ?thing" :reveal #(#(cup mae.id) #(record mae.id))))
   :rooms [press.id fold.id chute.id crate-room.id]
   :cast {mae.id fold.id}
   :props {marker.id None sample press.id cup press.id record press.id}
   :local {sample (Entity "feature" "the juice sample" #("sample") "A small sample from today's pressing.")
           cup (Entity "feature" "the first cup" #("cup") "There is a faint ring at the bottom.")
           record (Entity "feature" "the press record" #("record") "A sheet with room for an observation and a note.")}
   :fixtures [marker.id sample cup record] :closed [crate-room.id]
   :aliases {mae.id #("mae") chute.id #("apple chute")}
   :answers {"what was the result" result-answer "where is the cup" cup-answer "what is on the record" record-answer "how would we compare" comparison-answer "what did the neighbor say" neighbor-answer}
   :village village))
(defclass InvitedPress [story-type]
  (defn before-travel [self room]
    (when (and (= room press.id) (not (in "invited-inside" self.story)))
      (raise (RuleError "Mae manages the press. Ask her for an invitation before entering.")))
    (.before-travel (super) room)))
(setv story-type InvitedPress)
(setv entry-room fold.id
      anchor-facts #("lime-fold" "orchard-press" "orchard-press-apple-chute" "orchard-press-apple-chute-location-marker" "orchard-press-crate-room" "mae-cole" "erin-cole")
      walkthroughs {"reported" #("ask mae to invite me inside" "go to orchard press" "tell mae about the cup" "check cup" "go to apple chute" "inspect the lot at apple chute" "go to orchard press" "discuss the record with mae" "report the first taste with mae")
                    "repeated" #("ask mae to invite me inside" "go to orchard press" "tell mae about the cup" "check cup" "go to apple chute" "inspect the lot at apple chute" "go to orchard press" "discuss the record with mae" "repeat the taste with mae")})
(setv optional-walkthroughs
  {"reported" #("ask mae to invite me inside" "go to orchard press" "tell mae about the cup" "check cup" "go to apple chute" "inspect the lot at apple chute" "go to orchard press" "discuss the record with mae" "ask mae about the wait" "prepare a comparison on record" "plan the repeat with mae" "report the first taste with mae")
   "repeated" #("ask mae to invite me inside" "go to orchard press" "tell mae about the cup" "check cup" "go to apple chute" "inspect the lot at apple chute" "go to orchard press" "discuss the record with mae" "ask mae about the wait" "prepare a comparison on record" "plan the repeat with mae" "repeat the taste with mae")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

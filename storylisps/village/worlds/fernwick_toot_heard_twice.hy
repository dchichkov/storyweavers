"A sound on Cress Lane and what a listener can honestly say."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) toot (v.fact "fernwick-toot") sam (v.one toot.id "owner") scoop (v.fact "fernwick-toot-seed-scoop")
 home (v.one toot.id "home") lane (v.one home.id "street") mat (v.fact "fernwick-23-cress-lane-doormat")
 lake (v.fact "lake-flint") notebook (v.fact "lake-flint-notebook")
 library (v.fact "cress-steps-library") alcove (v.fact "cress-steps-library-picture-alcove") marker (v.fact "cress-steps-library-picture-alcove-location-marker")
 slot (v.fact "cress-steps-library-return-slot") slot-marker (v.fact "cress-steps-library-return-slot-location-marker")
 drawer (v.fact "cress-steps-library-label-drawer") tab (v.fact "cress-steps-library-label-drawer-index-tab")
 card "toot-listen-card" marks "toot-listen-marks" clock "toot-listen-clock" pocket "toot-listen-pocket" seat "toot-listen-seat")
(assert (= (get toot.fields "species") "finch")) (assert (= (scoop.one "owner") sam.id))
(assert (= (scoop.one "used-with") toot.id)) (assert (scoop.allowed? "shift" sam.id))
(assert (not (scoop.allowed? "take" lake.id))) (assert (= (v.initial-placement scoop.id) #(home.id "shelf")))
(assert (= (lake.one "parent") sam.id)) (assert (= (notebook.one "owner") lake.id))
(assert (not (notebook.allowed? "take" sam.id))) (assert (= (mat.one "owner") home.id))
(assert (= (get library.fields "access") "public")) (assert (library.allowed? "manage" sam.id))
(for [item [marker slot-marker tab]] (assert (= (item.one "owner") library.id))
 (assert (item.allowed? "shift" sam.id)) (assert (not (item.allowed? "take" lake.id))))

(defn report-answer [w]
 (cond (in "report-two" w.story) "Lake shares two sound marks with their listening places; neither mark claims the unseen source."
       (in "listen-together" w.story) "Sam and Lake listen from the same place and compare what each heard before naming a sound."
       (in "keep-question" w.story) "Lake keeps the question in their notebook and waits for a time when Sam can look and listen together."
       True "Lake and Sam have not chosen what to share about the sound."))
(defn evidence-answer [w]
 (if (in "compare-sounds" w.story) "Lake heard two short sounds from Cress Lane, but did not see their source. Sam saw Toot inside at a different moment." "The sounds and Sam's separate look have not yet been compared."))
(defn care-answer [w]
 (if (in "ask-care" w.story) "Sam handles Toot's own seed scoop and keeps the bird's routine inside; Lake does not take the scoop." "Sam has not yet described Toot's seed routine."))
(setv story-type
 (connected-story "A Sound Heard Twice" lane.id
  (+ "Outside " (get home.fields "address") ", Lake hears two short sounds and points toward the window. ‘Toot sang twice,’ they say. Sam asks what Lake could actually see from the path. The window is turned away, and the bird is inside. Lake is disappointed: they wanted to tell someone about Toot. Sam says a sound can still be worth sharing when its source is uncertain, and offers either a careful listening note or a chance to look and listen together later.")
  "Help Lake keep the sound, the listening place, and the uncertainty together."
  {"report-two" #("two-marks-with-a-place" "A visitor sees two marks and asks which bird made them. Lake points to the listening place and says, ‘I heard them from here; I didn't see who made them.’ The visitor listens too, without adding a name to the marks.")
   "listen-together" #("two-listeners-one-place" "Sam and Lake listen from the same place and compare their accounts before looking toward the window. Neither has to win an argument about a sound the other did not hear.")
   "keep-question" #("a-question-kept-open" "Lake closes the notebook with a question mark beside the two sounds. Sam will make time for a look and a listen later. The blank space is a promise to check, not an answer already chosen.")}
  #((Beat "ask-lake" "ask-about-sound" lake.id
     "‘Two little sounds, close together,’ Lake says. ‘I thought Toot because Toot lives here.’ Sam asks whether Lake saw the bird. ‘No. I was out here.’ Sam says that being nearby is a reason to check, but not proof of who made a particular sound. Lake asks if the note must be put away. ‘No,’ Sam says. ‘Write what you heard and where. We can leave the name open.’"
     "Lake heard two short sounds but did not see their source." :pattern "ask ?thing about the sound")
    (Beat "ask-care" "ask-about-toot" sam.id
     (+ "Toot is Sam's " (str (get toot.fields "age")) "-year-old finch. Sam keeps the bird's seed scoop on the home shelf and handles the feeding routine himself. The scoop belongs to Sam and is used with Toot; Lake cannot take it without permission. Sam says they will not move the bird or disturb its routine to make a sound for a visitor. Lake can listen from the public path while Sam decides when to look inside.")
     "Sam keeps Toot and the seed scoop in the family home and does not disturb the bird for a demonstration." :after #("ask-lake") :pattern "ask ?thing about toot")
    (Beat "check-door" "check-home-approach" mat.id
     "The doormat belongs to the family home and stays on its floor. You remain on the public path while Sam opens the door enough to speak with Lake. A person carrying a bag can pass when everyone stands to one side. Lake points toward the window but cannot see the bird from there. Sam closes the door gently and says a second sound may come from elsewhere even if Toot is at home."
     "The family doorway stays clear, and the listener on Cress Lane cannot see Toot." :after #("ask-care") :pattern "check the home approach by ?thing")
    (Beat "choose-note" "choose-to-note" lake.id
     "Lake chooses to make a note of what they heard before asking Sam to look. ‘Two short marks, and no bird name yet,’ they say. Sam agrees not to fill in the source for them. They set aside the look-together-first plan for this round. Lake will decide later whether the note is something to show a visitor or keep as a question."
     "Lake chooses to record the sounds and listening place before checking their source." :after #("check-door") :group "first-choice" :pattern "choose to make a note with ?thing")
    (Beat "choose-together" "choose-to-listen-together" lake.id
     "Lake chooses to wait until Sam can listen from the same place. ‘I want you to hear it too,’ they say. Sam agrees, but explains that two listeners can still be unsure of a source they cannot see. They set aside the note-first plan for this round and arrange a short listen after Sam has checked Toot's routine. Lake can stop the listen whenever a passerby needs the path."
     "Lake chooses a shared listen before making a report; both may still be unsure of the source." :after #("check-door") :group "first-choice" :pattern "choose to listen together with ?thing")
    (Beat "ask-notebook" "ask-about-notebook" lake.id
     (+ "Lake brought their " (notebook.attribute "hue" "spring-morning") " notebook from the family's home. It belongs to Lake; Sam asks before turning a page. Lake opens to a blank page and draws two short marks with space for a place beside them. ‘I can keep this even if we don't know the bird,’ they say. Sam agrees and leaves Lake holding the notebook rather than filling the space himself.")
     "Lake controls their own notebook and records two marks without assigning a source." :after #("choose-note") :pattern "ask ?thing about the notebook")
    (Beat "mark-first" "mark-the-first-listen" lake.id
     "Lake makes two small marks and writes CRESS LANE beside them. You ask whether the marks show two birds or two sounds. Lake crosses out neither; they add SOUNDS under the marks. Sam says that one bird can make two sounds, and two birds can each make one. The note does not yet choose between those possibilities. Lake closes the page while a person passes the home door."
     "Lake records two sounds and a place, without claiming how many birds made them." :after #("ask-notebook") :reveal #(#(marks lane.id)) :pattern "mark the first listen with ?thing")
    (Beat "check-inside" "ask-about-sams-look" sam.id
     "Sam goes into the family home to check Toot's usual care, while the visitor stays outside. He sees Toot inside and returns to say so. Lake asks whether that proves the earlier sound was Toot. ‘I saw the bird now, after you heard the sounds,’ Sam says. ‘That is a different moment. I can't add my later look to your earlier listen as if they were the same observation.’ Lake leaves a space beside the marks."
     "Sam sees Toot at a later moment, which does not identify the earlier sound." :after #("choose-together") :pattern "ask ?thing about the later look")
    (Beat "set-listen" "arrange-a-shared-listen" lake.id
     "Sam stands with Lake at the same public place on Cress Lane. They agree to listen for a short interval and tell each other what they hear before naming a source. A visitor walks past, so they pause and begin again after the path is clear. Lake chooses when to start. Sam says he will not move Toot or use the seed scoop to make the bird respond."
     "Sam and Lake agree a short same-place listen without disturbing Toot." :after #("check-inside") :reveal #(#(clock lane.id)) :pattern "arrange a shared listen with ?thing")
    (Beat "compare-sounds" "compare-what-was-heard" lake.id
     "Lake repeats the description: two short sounds, heard from Cress Lane. Sam repeats his separate observation: Toot was inside when he looked later. They consider two accounts: the sounds might have come from Toot, or from another source nearby. Both fit what they know. Lake draws a question mark instead of choosing one. ‘I can tell the part I heard,’ they say. ‘And you can tell the part you saw.’"
     "The earlier sounds and Sam's later look do not establish a common source." :after #("check-door") :pattern "compare what was heard with ?thing")
    (Beat "check-library" "ask-about-library" sam.id
     (+ "Sam manages the public library at " (get library.fields "address") ". He offers the picture alcove for a short listening note while people wait for a reading. ‘We'll keep the entrance and return slot open, and take the note down before the next activity.’ Lake asks whether their notebook must be displayed. ‘No,’ Sam says. ‘A separate card can show only what you agree to share.’")
     "Sam offers a temporary public card at the library while Lake keeps control of their notebook." :after #("compare-sounds") :pattern "ask ?thing about the library")
    (Beat "check-alcove" "check-listening-place" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " picture-alcove marker belongs to the library and stays on its shelf. Lake stands at one side and tries listening while a visitor walks past. The footsteps cover one soft sound. ‘I heard something, but not all of it,’ Lake says. Sam leaves a gap on the practice card rather than filling it with a sound Lake could not hear. They leave room for the visitor to reach the reading place.")
     "The alcove offers a listening place, but passing footsteps can cover a sound." :after #("check-library") :reveal #(#(card alcove.id)) :pattern "check the listening place by ?thing")
    (Beat "check-return" "check-return-route" slot-marker.id
     "At Return Slot a library visitor brings a book back. Sam leaves the location marker on its shelf and moves the separate listening card aside until the visitor passes. Lake asks if a quiet listener can stand in front of the slot. ‘Not while someone needs it,’ Sam says. Lake chooses the alcove side for the activity and leaves the return route open."
     "The library return route remains open; the listening activity stays at the alcove side." :after #("check-library") :pattern "check the return route by ?thing")
    (Beat "ask-tab" "ask-about-index-tab" tab.id
     (+ "The " (tab.attribute "hue" "spring-morning") " index tab belongs to the library's label drawer. Sam explains that it helps readers find labels and stays where it is. Lake folds a separate paper tab for the listening card, with a question mark rather than a bird name. The library tab is not borrowed, and the private notebook is not put into the drawer.")
     "Lake makes a separate question tab while the library index stays in its drawer." :after #("check-library") :pattern "ask sam about ?thing")
    (Beat "write-listen-card" "write-a-listening-card" lake.id
     "Lake writes TWO SHORT SOUNDS and CRESS LANE on the separate card. Sam asks whether it should say TOOT. Lake looks at the question mark and says, ‘Not until we know.’ They add DID NOT SEE THE SOURCE. A visitor can read the two marks and the place without opening Lake's notebook or thinking Sam's later look proves the earlier sound."
     "A separate card reports the two sounds and place while leaving the source open." :after #("compare-sounds" "check-alcove") :reveal #(#(card alcove.id)) :pattern "write a listening card with ?thing")
    (Beat "practice-listen" "practice-a-shared-listen" sam.id
     "Sam and Lake stand together at the alcove side for one short interval. A soft sound comes while a visitor turns a page. Lake says it was short; Sam says he heard it too but cannot tell which object made it. They record both accounts separately. Sam asks if they should call it Toot. Lake shakes their head. ‘We were together this time, but we still couldn't see the source.’"
     "Two people listen together and keep their separate accounts without guessing the source." :after #("compare-sounds" "check-alcove") :pattern "practice a shared listen with ?thing")
    (Beat "discuss-listening" "discuss-the-note" lake.id
     "Lake looks at the marks and the blank source. ‘I can show the note, listen with Sam, or keep the question for later,’ they say. Sam adds that a public card should tell readers where Lake stood, while a later look should have its own time. Lake does not have to give anyone the notebook to share a sentence. They choose one plan before the library reading begins."
     "Lake can show a separate sound note, listen with Sam, or keep the question for later." :after #("compare-sounds") :pattern "discuss the note with ?thing")
    (Beat "report-two" "show-the-two-marks" lake.id
     "Lake sets the separate listening card at the side of the picture alcove. It says two short sounds, Cress Lane, and source not seen. Sam checks that the return route remains clear and agrees to remove the card before the reading begins. Lake keeps their own notebook. A visitor can ask about the marks, and Lake can describe exactly what was heard without naming a bird they did not see."
     "Lake shares a separate card with two sounds and the listening place, leaving the source open." :after #("discuss-listening" "mark-first" "write-listen-card") :group "result" :reveal #(#(card alcove.id) #(notebook.id lake.id)) :pattern "show the two marks with ?thing")
    (Beat "listen-together" "begin-a-shared-listen" lake.id
     "Sam and Lake stand at the agreed side place and listen for the short interval. They tell each other what they heard before naming any source. When a visitor comes through, they pause and leave room. Lake records a short sound and adds that both heard it but neither saw its source. Sam does not bring Toot or the seed scoop out. The result is a shared observation, not proof about the earlier two sounds."
     "Sam and Lake make a new shared observation without changing Toot's routine." :after #("discuss-listening" "set-listen" "practice-listen") :group "result" :reveal #(#(lake.id alcove.id) #(sam.id alcove.id) #(notebook.id lake.id)) :pattern "begin a shared listen with ?thing")
    (Beat "keep-question" "save-the-question" lake.id
     "Lake closes the notebook with the two marks and question together. Sam agrees to find a later time when they can look and listen without disturbing Toot. He will say when he saw the bird, and Lake will say when and where they heard a sound. No separate card is left at the library today. The bird and its seed scoop stay at home under Sam's care."
     "Lake keeps the question for a later look and listen without posting a source claim." :after #("discuss-listening" "mark-first") :group "result" :reveal #(#(notebook.id lake.id) #(toot.id home.id) #(scoop.id home.id)) :pattern "save the question with ?thing"))
  :rooms [lane.id home.id library.id alcove.id slot.id drawer.id] :closed [home.id] :cast {sam.id lane.id lake.id lane.id toot.id home.id}
  :props {scoop.id None mat.id lane.id notebook.id lane.id marker.id None slot-marker.id None tab.id None card None marks None clock None pocket None seat None}
  :local {card (Entity "item" "the listening card" #("card") "Two sound marks include a place and an open question.") marks (Entity "feature" "the two sound marks" #("marks") "Two marks show sounds, not the number of birds.") clock (Entity "feature" "the listening time" #("time") "A short agreed interval for listening together.") pocket (Entity "feature" "the card pocket" #("pocket") "A separate place for a temporary card.") seat (Entity "feature" "the listening seat" #("seat") "A side place clear of the return route.")}
  :fixtures [scoop.id mat.id notebook.id marker.id slot-marker.id tab.id card] :aliases {sam.id #("sam") lake.id #("lake") toot.id #("toot") scoop.id #("seed scoop") mat.id #("doormat") notebook.id #("notebook") marker.id #("alcove marker") slot-marker.id #("slot marker") tab.id #("index tab")}
  :answers {"what is the listening plan" report-answer "what do the observations show" evidence-answer "who handles toot's scoop" care-answer "where is lake's notebook" (fn [w] (at-item w notebook.id)) "where is the seed scoop" (fn [w] (at-item w scoop.id))}
  :village v))
(setv entry-room lane.id anchor-facts #("fernwick-toot" "fernwick-toot-seed-scoop" "sam-flint" "lake-flint" "lake-flint-notebook" "fernwick-23-cress-lane-doormat" "cress-steps-library" "cress-steps-library-picture-alcove-location-marker" "cress-steps-library-return-slot-location-marker" "cress-steps-library-label-drawer-index-tab"))
(setv walkthroughs {"report-two" #("Ask Lake Flint about the sound." "Ask Sam Flint about toot." "Check the home approach by 23 Cress Lane doormat." "Compare what was heard with Lake Flint." "Discuss the note with Lake Flint." "Choose to make a note with Lake Flint." "Ask Lake Flint about the notebook." "Mark the first listen with Lake Flint." "Ask Sam Flint about the library." "Go to Cress Steps Library." "Go to Picture Alcove." "Check the listening place by Picture Alcove location marker." "Go to Cress Steps Library." "Go to Cress Lane." "Write a listening card with Lake Flint." "Show the two marks with Lake Flint.")
 "listen-together" #("Ask Lake Flint about the sound." "Ask Sam Flint about toot." "Check the home approach by 23 Cress Lane doormat." "Compare what was heard with Lake Flint." "Discuss the note with Lake Flint." "Choose to listen together with Lake Flint." "Ask Sam Flint about the later look." "Arrange a shared listen with Lake Flint." "Ask Sam Flint about the library." "Go to Cress Steps Library." "Go to Picture Alcove." "Check the listening place by Picture Alcove location marker." "Go to Cress Steps Library." "Go to Cress Lane." "Practice a shared listen with Sam Flint." "Begin a shared listen with Lake Flint.")
 "keep-question" #("Ask Lake Flint about the sound." "Ask Sam Flint about toot." "Check the home approach by 23 Cress Lane doormat." "Compare what was heard with Lake Flint." "Discuss the note with Lake Flint." "Choose to make a note with Lake Flint." "Ask Lake Flint about the notebook." "Mark the first listen with Lake Flint." "Save the question with Lake Flint.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

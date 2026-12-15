"The Words Across the Ramp"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) ramp (v.fact "cress-steps-library-curb-ramp") library (v.one ramp.id "building") street (v.one library.id "street") sam (v.one library.id "stewards") hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") marker (v.fact "cress-steps-library-curb-ramp-location-marker") cone "ramp-story-cone" lower "ramp-speaker-place" upper "ramp-listener-place" sound "ramp-paper-sound" words "ramp-story-words" note "ramp-listening-note")
(assert (= "public" (get library.fields "access") (get ramp.fields "access")))
(assert (library.allowed? "manage" sam.id))
(assert (in hal.id (library.targets "workers")))
(assert (= hal.id (ivy.one "parent")))
(assert (= ramp.id (get (v.initial-placement marker.id) 0)))
(assert (marker.allowed? "shift" sam.id))
(defn result-answer [w] (cond (in "finish-near" w.story) "Sam moved to Ivy's upper place and said the whole line nearby; the cone stayed at the lower place." (in "finish-cone" w.story) "Sam stayed at the lower place and used the paper cone; Ivy heard the whole line at the upper place." True "Sam and Ivy have not chosen how to finish the reading."))
(defn hearing-answer [w] (if (in "test-cone" w.story) "At these two places, Ivy missed part of Sam's ordinary voice during the paper sound but heard the whole test line when Sam used the cone." "The ordinary and cone tests have not both been checked."))
(defn limit-answer [w] "The checks concern Sam and Ivy at these places during the paper sound. They do not promise that a cone makes all speech clear in every place.")
(setv story-type (connected-story "The Words Across the Ramp" street.id
 "At Cress Steps Library, Sam wants to read Ivy a short line while she waits at the upper side of the public Curb Ramp. A nearby paper sound masks part of Sam's quiet voice from the lower side. Hal suggests trying a separate paper speaking cone, then letting Ivy choose whether Sam should come closer or stay at the lower place to read."
 "Test what Ivy hears at the two places, then choose how Sam will finish the line."
 {"finish-near" #("finish-near" "Sam comes closer and reads the whole line to Ivy.") "finish-cone" #("finish-cone" "Sam uses the speaking cone from the lower place.")}
 #((Beat "ask-sam" "ask-sam" sam.id
   "Sam manages Cress Steps Library. Ivy is waiting by the upper side of its public Curb Ramp while Hal sorts paper nearby. Sam wants to read her a short line from the lower side without making her move. ‘I can come closer if that is better,’ Sam says. ‘First let's check what she actually hears.’"
   "Sam offered to check the words Ivy hears at the public ramp." :pattern "ask ?thing about the reading")
   (Beat "ask-ivy" "ask-ivy" ivy.id
   "Ivy says she likes the line about a red boat but missed a word when the paper made a sound. She can tell Sam which words she heard. Hal asks her to say when she wants another try, rather than pretending the first reading was clear. Ivy points to the upper waiting place."
   "Ivy heard part of the line and can ask for another try." :pattern "ask ?thing about the words" :after #("ask-sam"))
   (Beat "ask-hal" "ask-hal" hal.id
   "Hal works at the library and is Ivy's father. He folds a clean separate sheet into a paper cone with a narrow speaking end and a wide end pointing toward the listener. He says they can try it at their actual positions, but it will not promise clear speech for everyone or in every room."
   "Hal offered a paper speaking cone for a local hearing test." :pattern "ask ?thing about the cone" :after #("ask-ivy"))
   (Beat "visit-ramp" "visit-ramp" sam.id
   "Sam, Hal and Ivy enter the public library and go to the Curb Ramp with you. Sam stands at the lower side and Ivy at the upper side, each beside the clear way rather than across it. Hal sets his paper at the side. The library's ramp location marker remains in its own place; the cone is separate."
   "The group reached the public ramp and kept the way through clear." :pattern "visit the curb ramp with ?thing" :after #("ask-hal") :reveal #(#(sam.id lower) #(hal.id ramp.id) #(ivy.id upper) #(lower ramp.id) #(upper ramp.id) #(cone ramp.id) #(sound ramp.id) #(words sam.id) #(note ramp.id)))
   (Beat "agree-line" "agree-line" ivy.id
   "Sam shows Ivy the short line on a separate card: ‘Red boat goes home.’ Ivy repeats it once when Sam is beside her, then returns to the upper place. They will use those same four words in each test so Ivy can say what was clear and what she missed. Hal keeps the card with Sam."
   "Ivy and Sam agreed the same four-word line for both tests." :pattern "agree the test line with ?thing" :after #("visit-ramp"))
   (Beat "test-voice" "test-voice" sam.id
   "Sam stands at the lower place and says the agreed line in a quiet ordinary voice while Hal moves the paper once at the side. Ivy hears ‘red’ and ‘home’ but misses the middle words in this try. Sam does not count a nod as proof she heard everything; Ivy says exactly which words she caught."
   "Ivy reported hearing only the first and last words in the ordinary-voice test." :pattern "test the quiet voice with ?thing" :after #("agree-line"))
   (Beat "test-cone" "test-cone" sam.id
   "From the same lower place, Sam speaks the same line into the narrow end of Hal's paper cone, with the wide end aimed toward Ivy at the upper place. Hal makes the same paper sound once. This time Ivy repeats ‘red boat goes home.’ The group records that result for these positions and this sound, not for every situation."
   "Ivy heard the whole line in the local speaking-cone test." :pattern "test the speaking cone with ?thing" :after #("test-voice"))
   (Beat "compare" "compare" ivy.id
   "Ivy compares the two tries: with Sam's ordinary quiet voice she missed the middle, and with the cone she heard all four words here. Hal asks whether the cone proves every listener will hear it anywhere. Ivy says no. Sam offers to move closer or use the cone from the lower place for the final reading."
   "Ivy compared her two actual hearing reports and their limits." :pattern "compare the two readings with ?thing" :after #("test-cone"))
   (Beat "choose-near" "choose-near" ivy.id
   "Ivy asks Sam to come closer. Sam puts the cone at the lower place and walks to Ivy at the upper side, keeping the ramp way clear. Hal stops moving the paper for the final reading. Ivy says she is ready to hear the line again."
   "Ivy chose a nearby reading and Sam moved to the upper place." :pattern "choose the nearby reading with ?thing" :after #("compare") :group "plan" :reveal #(#(sam.id upper) #(cone lower)))
   (Beat "read-near" "read-near" sam.id
   "Beside Ivy, Sam says ‘Red boat goes home’ in a quiet voice. Ivy repeats all four words. Hal writes on the note that Sam moved close for the final reading; he does not claim the distant ordinary voice had been clear. The cone remains at the lower place."
   "Sam read the full line beside Ivy and Hal recorded the nearby setup." :pattern "read beside ivy with ?thing" :after #("choose-near") :reveal #(#(note ivy.id)))
   (Beat "finish-near" "finish-near" ivy.id
   "Ivy keeps the note of the nearby reading. Sam remains at the upper place with her, and Hal gathers his paper at the side. The cone stays at the lower place for Sam to collect later. The public way through the Curb Ramp remains clear."
   "Sam and Ivy are together at the upper place after the nearby reading." :pattern "finish the nearby reading with ?thing" :after #("read-near") :group "ending")
   (Beat "choose-cone" "choose-cone" ivy.id
   "Ivy asks Sam to stay at the lower place and use the paper cone. Sam agrees and picks up Hal's cone with his permission. Hal will make the same paper sound once for the final reading, so Ivy can report whether this particular setup works again."
   "Ivy chose a reading through the cone from the lower place." :pattern "choose the cone reading with ?thing" :after #("compare") :group "plan" :reveal #(#(cone sam.id)))
   (Beat "read-cone" "read-cone" sam.id
   "Sam points the wide end of the cone toward Ivy and says ‘Red boat goes home’ from the lower place. Hal makes the paper sound once. Ivy repeats all four words. Hal records the actual positions and result on the note; Sam does not claim a different listener would necessarily hear it."
   "Sam read the full line through the cone from the lower place." :pattern "read through the cone with ?thing" :after #("choose-cone") :reveal #(#(note ivy.id)))
   (Beat "finish-cone" "finish-cone" ivy.id
   "Ivy keeps the note at the upper place. Sam stays at the lower place holding Hal's cone, which Hal will take back after the reading. The public ramp way remains clear. The result records Ivy's hearing in this setup, not a general promise about a paper cone."
   "Ivy heard the cone reading while Sam remained at the lower place." :pattern "finish the cone reading with ?thing" :after #("read-cone") :group "ending")
   (Beat "ask-ramp" "ask-ramp" sam.id
   "Sam manages the public library and points out its Curb Ramp inside. The two waiting places are at its sides, leaving the way through open. The location marker belongs at the ramp. Sam can shift it, but it stays in place; neither the paper cone nor the words card is that marker."
   "Sam kept the public ramp way clear and its marker in place." :pattern "ask ?thing about the ramp" :after #("visit-ramp"))
   (Beat "ask-words" "ask-words" ivy.id
   "Ivy repeats the four words when Sam is nearby: ‘Red boat goes home.’ She says knowing the line before the test helps her report which words she caught, but she still has to listen to the actual reading. Hal agrees not to count a guessed line as a clear distant hearing."
   "Ivy knew the test words but agreed to report what she actually heard." :pattern "ask ?thing about the test line" :after #("agree-line"))
   (Beat "ask-paper" "ask-paper" hal.id
   "Hal says he can move the same sheet once for each try, making a small paper sound beside the ramp. It is part of this short comparison, not a claim about the library being noisy all day. He can stop it for the nearby final reading if Ivy chooses that plan."
   "Hal described the repeated local paper sound." :pattern "ask ?thing about the paper sound" :after #("agree-line"))
   (Beat "ask-voice" "ask-voice" ivy.id
   "Ivy says she heard the first and last words in the quiet-voice try but missed the middle. Sam thanks her for naming the gap. She does not say she heard none of the line, and Sam does not write a full hearing on the note before another test."
   "Ivy described exactly the gap in the ordinary-voice try." :pattern "ask ?thing about the quiet try" :after #("test-voice"))
   (Beat "ask-cone" "ask-cone" hal.id
   "Hal points to the narrow speaking end and the wider end aimed toward Ivy. The cone is a separate folded piece of paper, not the library's location marker. The group can test the words at these positions; the cone itself is not a guarantee of clear hearing at another place."
   "Hal explained the cone orientation and the limit of its test." :pattern "ask ?thing about the cone ends" :after #("test-cone"))
   (Beat "ask-near" "ask-near" ivy.id
   "Ivy says a nearby reading would let Sam speak from beside her and leave the cone unused. Sam would need to move from the lower place. She likes that she can choose, rather than having someone assume she must stay with the distant setup."
   "Ivy considered Sam moving close for the final reading." :pattern "ask ?thing about the nearby plan" :after #("compare"))
   (Beat "ask-stay" "ask-stay" sam.id
   "Sam says using the cone keeps the two people at their original places for this reading. It only worked in the test they just did; Ivy should say if she misses a word in the final try. Sam is happy to come closer if it does not work again."
   "Sam offered to remain below while accepting Ivy's hearing report." :pattern "ask ?thing about staying below" :after #("compare"))
   (Beat "ask-note" "ask-note" hal.id
   "Hal will write whether Sam moved beside Ivy or stayed below with the cone. The note will identify Ivy as the listener and the local paper sound as part of the test. It will not say all listeners can hear through every cone."
   "Hal planned a note of the actual final setup and listener." :pattern "ask ?thing about the note" :after #("compare")))
 :rooms [street.id library.id ramp.id] :cast {sam.id street.id hal.id street.id ivy.id street.id}
 :props {marker.id None cone None lower None upper None sound None words None note None}
 :local {cone (Entity "feature" "Hal's paper speaking cone" #("speaking cone" "cone") "A folded paper cone with a narrow speaking end and a wider end.") lower (Entity "feature" "the lower waiting place" #("lower place") "A place beside the lower side of the public ramp.") upper (Entity "feature" "the upper waiting place" #("upper place") "A place beside the upper side of the public ramp.") sound (Entity "feature" "Hal's paper sound" #("paper sound") "The separate sheet Hal moves once for each local test.") words (Entity "feature" "the four-word line" #("line" "words card") "A separate card reading Red boat goes home.") note (Entity "feature" "Hal's listening note" #("note") "A note of the listener, places, and chosen reading.")}
 :fixtures [marker.id cone lower upper sound words note] :open-holders {lower "on" upper "on"} :aliases {sam.id #("sam") hal.id #("hal") ivy.id #("ivy")}
 :answers {"how did sam finish the reading" result-answer "what did ivy hear in the tests" hearing-answer "what does the cone test prove" limit-answer} :village v))
(defclass RampCone [story-type]
 (setv entities (| story-type.entities {"sam-spare-speaking-cone" (Entity "item" "Sam's spare speaking cone" #("spare speaking cone" "paper speaking cone") "A separate paper cone with a narrow speaking end and a wider end. Sam and Ivy tested it at the library ramp; another place and listener need their own test.")})
       beats (+ story-type.beats #((Beat "received-speaking-cone" "receive-speaking-cone" sam.id
         "You ask Sam for a speaking cone to try elsewhere. Sam makes a separate spare from his own clean paper, with a narrow speaking end and a wide end. He uses that spare to say the same line from the lower place while Hal repeats the paper sound; Ivy reports hearing all four words at the upper place. Sam gives you the spare to keep. ‘Try it with the people and places there,’ he says. Hal keeps the first cone for their chosen reading."
         "Sam tested and gave the visitor a separate speaking cone; its result is limited to the ramp test." :pattern "ask ?thing for a speaking cone" :after #("compare") :reveal #(#("sam-spare-speaking-cone" "pack")))))
       answers (| story-type.answers {"what did sam's spare cone show" (fn [w] (if (in "received-speaking-cone" w.story) "Sam tested the separate spare from the lower ramp place and Ivy heard the four words at the upper place during the paper sound. Another setup still needs a test." "Sam has not given the visitor the separate spare cone."))}))
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "received-speaking-cone") (or (!= (.get self.positions sam.id) lower) (!= (.get self.positions ivy.id) upper))) "Sam and Ivy need to be at their tested places to try the spare."))))
(setv story-type RampCone entry-room street.id anchor-facts #("cress-steps-library-curb-ramp" "cress-steps-library-curb-ramp-location-marker" "cress-steps-library" "cress-lane" "sam-flint" "hal-amin" "ivy-amin")
 walkthroughs {"finish-near" #("ask sam about the reading" "ask ivy about the words" "ask hal about the cone" "visit the curb ramp with sam" "go to cress steps library" "go to curb ramp" "agree the test line with ivy" "test the quiet voice with sam" "test the speaking cone with sam" "compare the two readings with ivy" "choose the nearby reading with ivy" "read beside ivy with sam" "finish the nearby reading with ivy") "finish-cone" #("ask sam about the reading" "ask ivy about the words" "ask hal about the cone" "visit the curb ramp with sam" "go to cress steps library" "go to curb ramp" "agree the test line with ivy" "test the quiet voice with sam" "test the speaking cone with sam" "compare the two readings with ivy" "choose the cone reading with ivy" "read through the cone with sam" "finish the cone reading with ivy")})
(setv optional-walkthroughs {"finish-near" #("ask sam about the reading" "ask ivy about the words" "ask hal about the cone" "visit the curb ramp with sam" "go to cress steps library" "go to curb ramp" "ask sam about the ramp" "agree the test line with ivy" "ask ivy about the test line" "ask hal about the paper sound" "test the quiet voice with sam" "ask ivy about the quiet try" "test the speaking cone with sam" "ask hal about the cone ends" "compare the two readings with ivy" "ask ivy about the nearby plan" "ask sam about staying below" "ask hal about the note" "ask sam for a speaking cone" "choose the nearby reading with ivy" "read beside ivy with sam" "finish the nearby reading with ivy")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"The Light Without a Name"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      edna (village.fact "edna-marsh") tess (village.fact "tess-lark") notebook (village.fact "edna-marsh-notebook")
      home (village.one edna.id "home") rise (village.one home.id "street") walk (village.fact "birch-walk")
      steps (village.fact "birchfield-reading-room-reading-steps") library (village.one steps.id "building"))
(assert (= 79 (get edna.fields "age")))
(assert (in tess.id (edna.targets "neighbor")))
(assert (= edna.id (notebook.one "owner")))
(assert (= (village.initial-placement notebook.id) #(home.id "desk")))
(assert (notebook.allowed? "shift" edna.id))
(assert (not (notebook.allowed? "take" tess.id)))
(assert (= "public" (get steps.fields "access")))
(assert (= "outside" (get steps.fields "setting")))
(assert (in walk.id (rise.targets "joins")))
(defn audience-answer [w]
  (cond (in "finish-private" w.story) "Edna told Tess alone; Tess agreed not to pass it on without asking." (in "finish-shared" w.story) "Edna told two invited listeners and approved a limited card." (in "choose-private" w.story) "Edna chose a private telling to Tess." (in "choose-shared" w.story) "Edna agreed to two listeners and a short version." True "Edna has not chosen who will hear the story."))
(defn name-answer [w]
  (cond (in "ask-name" w.story) "Edna does not remember the name and asked others not to suggest one." (in "heard-edna" w.story) "Edna remembers the light but not the name." True "Edna has not explained the gap yet."))
(defn notebook-answer [w]
  (cond (in "ask-notebook" w.story) "Edna kept her notebook closed and did not offer the pages for copying." True "Edna is holding her notebook."))
(defn stop-answer [w]
  (cond (in "ask-stop" w.story) "Edna will say that is all and close her notebook when she is finished." True "Edna has not chosen a stopping signal."))

(setv story-type
 (connected-story "The Light Without a Name" rise.id
 "On Kite Rise, Edna Marsh has a memory of light at an old window and a name she cannot quite recover. Tess has asked about the window. Edna wants to decide who hears the story and how much of it is shared before anyone writes down an answer for her."
 "Help Edna choose an audience and tell only what she wants to share."
 {"finish-private" #("finish-private" "Edna tells Tess alone and keeps the choice to share later.") "finish-shared" #("finish-shared" "Edna tells two listeners and approves a card that leaves the name unknown.")}
 #(
  (Beat "heard-edna" "heard-edna" edna.id
   "Edna is standing on Kite Rise with her notebook closed under one arm. ‘Tess asked me about the old window on Birch Walk,’ she says. ‘I remember the light on it, but I don't remember the name of the person who lived there. I'd like to tell her what I do remember without turning a guess into a name.’ You ask if she wants the story written down. ‘Only after I decide which parts I want to share,’ she replies."
   "Edna wants to tell Tess what she remembers while keeping an uncertain name out of the story." :pattern "ask ?thing about the window")
  (Beat "heard-tess" "heard-tess" tess.id
   "On Birch Walk Tess listens while you explain that Edna has a memory but not a name. ‘I asked because I remember the window too,’ she says. ‘I don't need her to fill a gap for me. I could listen to her privately, or she could tell the neighbors a short version if she wants to. Please ask which she prefers before I invite anyone.’ You agree that Tess will not turn a question into an audience without Edna's permission."
   "Tess offers a private listening turn or a small shared story, but will wait for Edna’s choice." :pattern "ask ?thing about listening" :after #("heard-edna"))
  (Beat "ask-order" "ask-order" edna.id
   "You ask Edna where she wants to begin. She places one finger on the closed notebook. ‘The light first, then the curtain if I want to mention it. If I begin by explaining the missing name, I may never get to the part I came to tell.’ You repeat the order and leave a pause after the light. Edna says the pause is for her to decide what comes next, not an invitation for someone else to complete the sentence. She has not chosen her audience yet."
   "Edna chose to begin with the light and decide afterward whether to mention the curtain." :pattern "ask ?thing where to begin" :after #("heard-edna"))
  (Beat "ask-own-memory" "ask-own-memory" tess.id
   "Tess says she remembers a different window with a red curtain. You ask whether the two might be the same. ‘They might, but that is not something I can settle by hearing Edna's story once,’ she says. She makes a separate note of her own memory and does not write it into Edna's. If Edna wants to compare later, Tess can offer the note as another person's account. For today she will listen to the light Edna remembers."
   "Tess kept her own window memory separate from Edna’s account." :pattern "ask ?thing about her own memory" :after #("heard-tess"))
  (Beat "ask-card" "ask-card" edna.id
   "You ask what a card may say if she chooses the small audience. Edna considers. ‘One afternoon, light crossed the window and reached the floor. I don't remember the name.’ She asks you to read those words back without adding a street number. You do, and she agrees that this much could be shared if she chooses that plan. If she chooses the private talk instead, the practice does not authorize a public card. The choice still belongs to her."
   "Edna proposed a limited card only if she later chooses the shared telling." :pattern "ask ?thing what a card may say" :after #("heard-edna"))
  (Beat "choose-private" "choose-private" edna.id
   "Back on Kite Rise you describe Tess's offer. Edna closes the notebook. ‘I'd like just Tess to hear it first. If I lose the thread, I can stop without wondering who is waiting for an ending.’ You agree to tell Tess to come alone. Edna chooses not to write the memory on a public card. This first choice gives her a private rehearsal and limits who can hear the story today."
   "Edna chose to tell Tess alone and asked that no public card be made." :pattern "choose a private telling with ?thing" :after #("heard-tess") :group "audience")
  (Beat "choose-shared" "choose-shared" edna.id
   "You describe Tess's offer. Edna opens her notebook to a blank page. ‘I can tell a short version to the neighbors, as long as they know the name is missing. Ask Tess to invite two people, not a crowd, and let me stop after the window light.’ She draws a line under the space where a name might have gone. The first choice permits a small audience, but only for the version she has agreed to give."
   "Edna agreed to two listeners and a short version that leaves the uncertain name blank." :pattern "choose a small audience with ?thing" :after #("heard-tess") :group "audience")
  (Beat "prepare-private" "prepare-private" tess.id
   "You tell Tess that Edna wants to speak alone. Tess puts away the extra chairs she had considered and walks with you to Kite Rise. ‘I'll ask if she wants a question before I ask it,’ she says. Edna greets her and holds the notebook shut. Tess does not ask for the name. She asks where Edna wants her to sit, and Edna chooses the place where they can see one another without anyone else needing to pass between them."
   "Tess came alone and agreed to ask before putting questions to Edna." :pattern "prepare the private talk with ?thing" :after #("choose-private") :reveal #(#(tess.id rise.id)))
  (Beat "prepare-shared" "prepare-shared" tess.id
   "You tell Tess that Edna agreed to two listeners and a short version. Tess asks two neighbors to meet at the public reading steps, explaining that Edna will speak only about the window light. She does not supply the missing name. She returns to Edna with the exact invitation, so Edna can hear what was promised before the audience arrives. Edna nods and asks you to leave a clear place for her to stop speaking."
   "Tess invited two listeners only and repeated the limited invitation to Edna." :pattern "prepare the small audience with ?thing" :after #("choose-shared") :reveal #(#(edna.id steps.id) #(tess.id steps.id)))
  (Beat "finish-private" "finish-private" edna.id
   "Edna tells Tess how the window caught the late light in a narrow gold shape. She pauses where the name would have come. Tess asks, ‘Would a question help, or would you like me to wait?’ Edna asks her to wait, then adds that she remembers a red curtain but cannot say whose it was. Tess keeps the memory between them as agreed. Edna says she may choose a part to share later; today she got to finish at her own pace."
   "Edna told Tess privately, kept the name uncertain, and retained the choice to share later." :pattern "tell tess privately with ?thing" :after #("prepare-private") :group "ending")
  (Beat "finish-shared" "finish-shared" edna.id
   "At the Reading Steps, Edna tells the two invited listeners about the late light on the window. ‘I don't remember whose house it was,’ she says before anyone can supply a name for her. Tess thanks her and does not ask for more. Edna stops at the line she chose. Tess leaves a short card with only the light and the missing name marked unknown, with Edna's permission. Other readers can enjoy the image without mistaking the gap for a fact."
   "Edna shared the limited window story with two listeners and approved a card marking the name unknown." :pattern "tell the small audience with ?thing" :after #("prepare-shared") :group "ending")
  (Beat "ask-name" "ask-name" edna.id
   "You ask what the missing name feels like to her. Edna smiles without opening the notebook. ‘Sometimes I can see the shape of the window so clearly that I think the name must be nearby. Then someone offers a name and it starts to feel familiar simply because I've heard it.’ She asks you not to suggest one. You agree to leave a blank. Edna says that makes it easier to trust the rest of what she remembers."
   "Edna explained that a suggested name could feel familiar without being remembered." :pattern "ask ?thing about the missing name" :after #("heard-edna"))
  (Beat "ask-notebook" "ask-notebook" edna.id
   "Edna shows you the outside of her notebook but keeps the pages closed. It belongs to her and she decides what to open. ‘I write little things so I can find my way back to a thought,’ she says. ‘That doesn't mean everything in here is for an audience.’ You ask if you may hold it; she prefers to keep it. You leave room for her hands and tell her you will not copy from it unless she asks."
   "Edna kept her notebook and did not offer its private pages to be copied." :pattern "ask ?thing about her notebook" :after #("heard-edna"))
  (Beat "ask-question" "ask-question" tess.id
   "Tess practices a question with you: ‘What color was the curtain?’ You ask what she would do if Edna stopped before answering. ‘Wait, and let her decide if she wants to go on,’ Tess says. She tries again, this time adding ‘May I ask?’ before the question. You answer no as a test, and Tess lets the silence stand. She says a good listener has to be able to stop as well as ask."
   "Tess practiced asking permission and accepting a refusal before questioning Edna." :pattern "ask ?thing to practice a question" :after #("heard-tess"))
  (Beat "ask-light" "ask-light" edna.id
   "Edna holds her hand out to show a thin patch of afternoon light. ‘It crossed the sill, then reached the floor. The floor was darker, so you could see the edge of the shape.’ You ask if it was every afternoon. ‘I remember one afternoon. Please don't make it every day for me.’ You repeat the smaller claim, and Edna says that is the one she can stand behind. A vivid picture and a modest claim can sit in the same sentence."
   "Edna remembers one afternoon’s light, not a daily event." :pattern "ask ?thing about the light" :after #("heard-edna"))
  (Beat "ask-blank" "ask-blank" tess.id
   "You show Tess a blank space on a spare piece of paper. ‘Would people think the name has been forgotten by mistake?’ you ask. Tess writes UNKNOWN beside it, then crosses out a name she nearly supplied from her own memory. ‘I can say this is my guess separately, but it doesn't belong in Edna's story,’ she says. You leave the paper with Tess as a practice, not as a public card or a claim that Edna has approved one."
   "Tess practiced marking an uncertain name without inserting her own guess." :pattern "ask ?thing about leaving a blank" :after #("heard-tess"))
  (Beat "ask-stop" "ask-stop" edna.id
   "You ask how Edna will signal that she has finished. She puts her palm on the notebook. ‘I can say that's all, and then close it. I'd like people to believe me the first time.’ You practice ending with her words, then stop instead of asking for another detail. Edna says the pause afterward is welcome; what she does not want is for a listener to fill it by guessing. The signal will work whether she speaks to Tess alone or chooses a small audience."
   "Edna chose the words that is all and a closed notebook as her stopping signal." :pattern "ask ?thing how she will stop" :after #("heard-edna"))
  (Beat "ask-after" "ask-after" tess.id
   "You ask Tess what she will do if someone repeats Edna's story and adds a name. ‘I'll say Edna did not remember one,’ Tess replies. ‘I won't correct her memory with mine.’ She also promises that if the conversation is private she will not pass it on without asking. You repeat both promises back to her. Tess says the audience Edna chooses changes what she may share later, and she wants that difference to be clear before Edna begins."
   "Tess will preserve the uncertainty and honor Edna’s choice of audience." :pattern "ask ?thing about later" :after #("heard-tess")))
 :rooms [rise.id walk.id steps.id library.id]
 :cast {edna.id rise.id tess.id walk.id}
 :props {notebook.id edna.id}
 :local {}
 :fixtures [notebook.id]
 :aliases {edna.id #("edna") tess.id #("tess") steps.id #("reading steps" "steps")}
 :answers {"audience" audience-answer "name" name-answer "notebook" notebook-answer "stop" stop-answer}
 :village village))
(setv entry-room rise.id anchor-facts #("edna-marsh" "edna-marsh-notebook" "birchfield-31-kite-rise" "tess-lark" "kite-rise" "birch-walk" "birchfield-reading-room-reading-steps")
 walkthroughs {"finish-private" #("ask edna about the window" "go to birch walk" "ask tess about listening" "go to kite rise" "choose a private telling with edna" "go to birch walk" "prepare the private talk with tess" "go to kite rise" "tell tess privately with edna") "finish-shared" #("ask edna about the window" "go to birch walk" "ask tess about listening" "go to kite rise" "choose a small audience with edna" "go to birch walk" "prepare the small audience with tess" "go to reading steps" "tell the small audience with edna")})
(setv optional-walkthroughs {"finish-private" #("ask edna about the window" "ask edna about the missing name" "ask edna about her notebook" "ask edna about the light" "ask edna how she will stop" "ask edna where to begin" "ask edna what a card may say" "go to birch walk" "ask tess about listening" "ask tess to practice a question" "ask tess about leaving a blank" "ask tess about later" "ask tess about her own memory" "go to kite rise" "choose a private telling with edna" "go to birch walk" "prepare the private talk with tess" "go to kite rise" "tell tess privately with edna")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

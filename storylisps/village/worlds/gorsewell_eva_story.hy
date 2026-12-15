"Eva asks Ott what part of his story may be shared."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) eva (village.fact "eva-piper") ott (village.fact "ott-piper") book (village.fact "ott-piper-notebook") sena (village.fact "sena-yildiz") home (village.one eva.id "home") street (village.one home.id "street") public "eva-approved-story-card" new "eva-new-story-card" cue "eva-story-cue")
(assert (in ott.id (eva.targets "child")))
(assert (= (book.one "owner") ott.id))
(assert (book.allowed? "lend" ott.id))
(assert (not (book.allowed? "take" sena.id)))
(assert (= (get eva.fields "role") "weaver"))
(setv entry-room street.id anchor-facts #("eva-piper" "ott-piper" "ott-piper-notebook" "sena-yildiz" "gorsewell-27-whitepath" "whitepath"))
(defn outcome [w] (cond (in "approved-end" w.story) "Eva shared the one sentence Ott said yes to. His private part stayed in his notebook." (in "new-end" w.story) "Eva told her own new story instead. Ott's story and notebook stayed with him." True "Eva has not yet chosen what story to share."))
(defn permission-answer [w] (if (in "heard-ott" w.story) "Ott offered one sentence for sharing and kept the rest private. He can also choose not to share it." "Ott has not yet described what he wants kept private."))
(setv story-type
 (connected-story "The Part Ott Offers" street.id
  "Eva promised to tell a short story at a gathering on Whitepath. Ott has a story in his own notebook, but now says part of it is private. Sena asks Eva what she will tell. Ott is willing to offer one sentence if he can check it first, or Eva can make a different story of her own. Eva will keep her promise without treating Ott's whole notebook as public."
  "Ask Ott about the boundary, try a sentence, and choose what Eva will share."
  {"approved-end" #("ott-approved-line" "Eva shared the sentence Ott said yes to.") "new-end" #("eva-new-story" "Eva shared a different story of her own.")}
  #((Beat "heard" "ask-story" eva.id
      "Eva says, ‘I promised Sena a story for the gathering. Ott showed me one in his own notebook, but I haven't asked which parts he wants shared.’ Sena says she can hear a different story if Ott prefers. Eva asks Ott to explain before she writes anything for the gathering."
      "Eva will ask Ott before sharing his story." :pattern "ask ?thing about the story")
    (Beat "heard-ott" "ask-boundary" ott.id
      "Ott holds his notebook. ‘The part about a bird by a boat can be told. The part about why I drew it is just for me.’ Eva says she will not read his notebook aloud or explain the private part. Ott offers to check one sentence before deciding whether it can be shared."
      "Ott offered a bird-and-boat sentence and kept his reason private." :after #("heard") :pattern "ask ?thing what he wants shared")
    (Beat "test-line" "test-line" sena.id
      "Sena suggests, ‘A bird sat beside a boat.’ Ott says that sentence is fine, but asks her not to add why he drew it. Eva repeats only the sentence. Ott nods; he may still choose whether they share it. His notebook stays in his hands, and no one copies the private part."
      "Ott checked a single sentence without sharing his private reason." :after #("heard-ott") :pattern "test the offered sentence with ?thing")
    (Beat "heard-choice" "ask-choice" ott.id
      "Ott says he can let Eva tell the checked sentence, or he can keep the whole story for himself while Eva tells a new one. Eva offers to make up a separate story about a small tree if he chooses the second plan. Sena says either keeps the gathering promise; Ott's choice decides whether his sentence is used."
      "Ott can say yes to the checked line or keep his story and hear Eva's new one." :after #("test-line") :pattern "ask ?thing about the two stories")
    (Beat "detail-notebook" "detail-notebook" ott.id
      "Ott says the notebook is his. He showed Eva a story in it, but showing it once did not give everyone permission to read it. He keeps it in his hands while they talk. Sena says she will not take or copy the book, even if Ott chooses to offer one sentence."
      "Eva and Ott discussed notebook." :after #("heard-choice") :pattern "ask ?thing about the notebook")
    (Beat "detail-reason" "detail-reason" ott.id
      "Ott says the reason he drew the bird is private. He does not need to tell Sena or the visitor what it is. Eva agrees not to ask him to explain it for the gathering. The group can discuss the boundary without repeating the thing Ott wants to keep to himself."
      "Eva and Ott discussed reason." :after #("heard-choice") :pattern "ask ?thing about the private part")
    (Beat "detail-sentence" "detail-sentence" sena.id
      "Sena repeats the checked line: “A bird sat beside a boat.” Ott says those words can be offered if he chooses that plan. Sena asks whether she may explain why the bird was there. Eva says no reason was offered. Sena agrees to use only the checked words."
      "Eva and Ott discussed sentence." :after #("heard-choice") :pattern "ask ?thing about the offered sentence")
    (Beat "detail-change" "detail-change" ott.id
      "Ott says he first showed Eva his story, then saw he did not want the whole thing shared. Eva says he may change his mind before the gathering. She will not say that his first offer gave her the whole notebook. Sena accepts a new story if Ott prefers."
      "Eva and Ott discussed change." :after #("heard-choice") :pattern "ask ?thing about changing his mind")
    (Beat "detail-promise" "detail-promise" eva.id
      "Eva promised Sena she would tell a short story. She did not promise that it would come from Ott’s notebook. She can keep the promise with the one sentence he offers or with a new story of her own. Sena says a shorter story is welcome if it follows the choice."
      "Eva and Ott discussed promise." :after #("heard-choice") :pattern "ask ?thing about the gathering promise")
    (Beat "detail-bird" "detail-bird" ott.id
      "Ott likes the plain picture of a bird beside a boat. He is willing to let that sentence stand on its own, without telling why he drew it. Eva asks him to check the exact words before any card is used. He can still choose to keep even that sentence private."
      "Eva and Ott discussed bird." :after #("heard-choice") :pattern "ask ?thing about the bird sentence")
    (Beat "detail-tree" "detail-tree" eva.id
      "Eva offers a different story about a small tree beside a gate. It is her own sentence, not a copy of the private part of Ott’s notebook. Sena asks whether that meets the gathering promise. Eva says yes; a new story can be short and complete."
      "Eva and Ott discussed tree." :after #("heard-choice") :pattern "ask ?thing about the tree story")
    (Beat "detail-card" "detail-card" eva.id
      "Eva will write the chosen public sentence on a separate card. She will not take Ott’s notebook to the gathering. If he offers the bird sentence, he can read the card before she uses it. If he chooses no sharing, she will write only her own tree sentence."
      "Eva and Ott discussed card." :after #("heard-choice") :pattern "ask ?thing about a separate card")
    (Beat "detail-check" "detail-check" sena.id
      "Sena suggests reading the card aloud to Ott before the gathering. If it contains anything beyond what he offered, Eva can remove that card and write only the agreed words. Ott says he would rather hear the full sentence than be asked to say yes without hearing the words."
      "Eva and Ott discussed check." :after #("heard-choice") :pattern "ask ?thing how to check the words")
    (Beat "detail-private" "detail-private" eva.id
      "Eva says she can tell people that Ott offered one sentence without explaining why he drew it. Sena asks whether a curious listener may ask for more. Eva says Ott can decide what to answer; she will not answer for him or reveal the part he kept private."
      "Eva and Ott discussed private." :after #("heard-choice") :pattern "ask ?thing about keeping the boundary")
    (Beat "detail-choice" "detail-choice" ott.id
      "Ott says the offered line lets a small part of his story be heard, while the rest stays private. Eva’s tree story keeps all of his notebook out of the gathering. Eva says either is fine. Sena waits for Ott to choose rather than treating his earlier offer as final."
      "Eva and Ott discussed choice." :after #("heard-choice") :pattern "ask ?thing what each story means")
    (Beat "detail-extra" "detail-extra" sena.id
      "Sena enjoys adding lines to stories, but asks before adding to Ott’s. He says the checked bird sentence is all he is thinking about. Eva suggests Sena can introduce whichever card they choose without adding a reason for the bird. Sena agrees to keep that role separate."
      "Eva and Ott discussed extra." :after #("heard-choice") :pattern "ask ?thing about adding a line")
    (Beat "detail-later" "detail-later" ott.id
      "Ott may choose differently another day. Sharing one sentence today would not open the rest of his notebook for later use; keeping it today would not stop him from offering it another time. Eva says she will ask again if a new occasion comes up."
      "Eva and Ott discussed later." :after #("heard-choice") :pattern "ask ?thing about another gathering")
    (Beat "detail-heard" "detail-heard" sena.id
      "Sena says listeners will hear either the exact bird sentence or Eva’s tree sentence. They do not need to hear the private reason to understand that Ott made a choice. Eva agrees not to turn the missing part into a puzzle for the gathering."
      "Eva and Ott discussed heard." :after #("heard-choice") :pattern "ask ?thing what listeners will hear")
    (Beat "detail-owner" "detail-owner" eva.id
      "Eva says Ott owns his notebook. As his mother she can help him explain his choice, but she does not take the book or decide to share his private part. Sena can offer an idea, and Ott can say yes or no. Eva will keep her promise with a story they agree to use."
      "Eva and Ott discussed owner." :after #("heard-choice") :pattern "ask ?thing who makes the choice")
    (Beat "detail-finish" "detail-finish" ott.id
      "Ott says he wants his notebook back with him after the gathering. Eva points out that he has kept it throughout. A separate story card can stay with Eva, while Sena keeps her cue. Ott asks them to name the actual story used, not claim he shared the entire notebook."
      "Eva and Ott discussed finish." :after #("heard-choice") :pattern "ask ?thing what happens afterward")
    (Beat "approved-choice" "choose-approved" ott.id
      "Ott chooses to offer the checked sentence. Eva writes ‘A bird sat beside a boat’ on a separate card and reads it back. Ott confirms those words and asks her not to add the private reason. Eva agrees. He keeps his notebook; the card carries only the words he approved."
      "Ott approved one sentence for the gathering." :after #("heard-choice") :group "story" :reveal #(#(public street.id)) :pattern "choose the offered sentence with ?thing")
    (Beat "approved-check" "check-approved" sena.id
      "Sena reads the separate card. She asks Eva whether she may add why the bird was there. Eva says they did not agree to that; the card has only the approved sentence. Ott confirms the words again. Sena accepts the limit and practices saying the line without naming the private part."
      "Sena checked and accepted the boundary around the sentence." :after #("approved-choice") :reveal #(#(cue street.id)) :pattern "check the offered sentence with ?thing")
    (Beat "approved-end" "finish-approved" eva.id
      "At the small gathering, Eva tells the sentence Ott said yes to: ‘A bird sat beside a boat.’ Sena presents it as a sentence Ott offered. Ott keeps his notebook and its private part. The shared story is short, but Eva kept both her gathering promise and the limit Ott set."
      "Eva shared exactly the offered sentence." :after #("approved-check") :reveal #(#(public eva.id) #(cue sena.id)) :pattern "finish the offered story with ?thing")
    (Beat "new-choice" "choose-new" ott.id
      "Ott chooses to keep his whole story to himself. Eva accepts and makes a different story: ‘A small tree stood beside a gate.’ She writes it on a separate card without using Ott's words. Sena asks Ott if he is comfortable with that plan. He says yes and keeps his notebook closed."
      "Eva made her own story while Ott kept his notebook private." :after #("heard-choice") :group "story" :reveal #(#(new street.id)) :pattern "choose the new story with ?thing")
    (Beat "new-check" "check-new" sena.id
      "Sena reads Eva's tree sentence and checks that it is Eva's own story, not a copy of Ott's private part. Eva confirms it. Ott asks whether anyone will read from his notebook. Sena says no. Eva practices telling the sentence without saying what Ott kept private."
      "The new story is separate from Ott's notebook." :after #("new-choice") :reveal #(#(cue street.id)) :pattern "check the new story with ?thing")
    (Beat "new-end" "finish-new" eva.id
      "Eva tells her small tree story at the gathering. Sena presents it as Eva's own sentence, and Ott keeps his notebook closed. Ott's offered bird sentence was not used today. Eva kept her promise to tell a story while allowing Ott to keep his story entirely to himself."
      "Eva shared her own new story instead of Ott's." :after #("new-check") :reveal #(#(new eva.id) #(cue sena.id)) :pattern "finish the new story with ?thing"))
  :rooms [street.id] :cast {eva.id street.id ott.id street.id sena.id street.id}
  :props {book.id ott.id public None new None cue None}
  :local {public (Entity "item" "the approved sentence card" #("approved card" "offered card") "A separate card carrying the one bird-and-boat sentence Ott said yes to.") new (Entity "item" "Eva's new story card" #("new card") "Eva's own tree sentence, separate from Ott's notebook.") cue (Entity "item" "the story start cue" #("story start cue" "cue") "A cue for Sena to introduce the story that was actually chosen.")}
  :fixtures [book.id public new cue] :aliases {eva.id #("eva") ott.id #("ott") sena.id #("sena")}
  :answers {"what did eva share" outcome "what did ott permit" permission-answer "where is ott's notebook" (fn [w] (at-item w book.id)) "where is the offered card" (fn [w] (at-item w public)) "where is the new card" (fn [w] (at-item w new))} :village village))
(defclass StoryBoundary [story-type]
 (defn description [self item]
  (if (= item cue)
   (cond (in "approved-choice" self.story) "Sena's cue presents the one sentence Ott offered, with no private reason." (in "new-choice" self.story) "Sena's cue presents Eva's own separate tree story." True (.description (super) item))
   (.description (super) item))))
(setv story-type StoryBoundary)
(setv walkthroughs {"approved-end" #("ask eva about the story" "ask ott what he wants shared" "test the offered sentence with sena" "ask ott about the two stories" "choose the offered sentence with ott" "check the offered sentence with sena" "finish the offered story with eva") "new-end" #("ask eva about the story" "ask ott what he wants shared" "test the offered sentence with sena" "ask ott about the two stories" "choose the new story with ott" "check the new story with sena" "finish the new story with eva")})
(setv optional-walkthroughs {"approved-end" #("ask eva about the story" "ask ott what he wants shared" "test the offered sentence with sena" "ask ott about the two stories" "ask ott about the notebook" "ask ott about the private part" "ask sena about the offered sentence" "ask ott about changing his mind" "ask eva about the gathering promise" "ask ott about the bird sentence" "ask eva about the tree story" "ask eva about a separate card" "ask sena how to check the words" "ask eva about keeping the boundary" "ask ott what each story means" "ask sena about adding a line" "ask ott about another gathering" "ask sena what listeners will hear" "ask eva who makes the choice" "ask ott what happens afterward" "choose the offered sentence with ott" "check the offered sentence with sena" "finish the offered story with eva")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"Lou and Kit reconcile two memories about Pompom's hay."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) lou (village.fact "lou-hart") kit (village.fact "kit-hart")
      rabbit (village.fact "gorsewell-pompom") basket (village.fact "gorsewell-pompom-hay-basket")
      home (village.one lou.id "home") street (village.one home.id "street")
      pump (village.fact "gorse-pump-house") forecourt (village.fact "gorse-pump-house-gravel-forecourt")
      dev (village.fact "dev-patel") card "care-round-card" bag "care-paper-bag" note "care-next-note" bench "care-waiting-bench")
(assert (= (rabbit.one "owner") lou.id))
(assert (= (rabbit.one "home") home.id))
(assert (= (basket.one "owner") lou.id))
(assert (= (basket.one "used-with") rabbit.id))
(assert (basket.allowed? "shift" lou.id))
(assert (not (basket.allowed? "take" kit.id)))
(assert (in lou.id (kit.targets "parent")))
(assert (= (get pump.fields "access") "staff"))
(assert (= (get forecourt.fields "access") "public"))
(setv entry-room street.id anchor-facts #("gorsewell-pompom" "gorsewell-pompom-hay-basket" "lou-hart" "kit-hart" "gorse-pump-house" "gorse-pump-house-gravel-forecourt" "dev-patel"))
(defn result [w]
 (cond (and (in "lou-checks" w.story) (not (in "lou-returned" w.story))) "Lou went home to check Pompom and the basket. Kit and Dev wait at the forecourt with the card."
       (and (in "kit-checks" w.story) (not (in "together-returned" w.story))) "Kit went home with Lou to check Pompom and the basket. Dev keeps the card at the forecourt until they return."
       (in "lou-returned" w.story) "Lou checked Pompom, found hay low, and added a fresh portion. Kit heard Dev's explanation while Lou was away."
       (in "together-returned" w.story) "Lou and Kit checked together, found hay low, and Lou added a fresh portion. Dev saved the explanation for their return."
       True "Lou and Kit have not yet agreed who will check Pompom."))
(defn memory [w]
 (if (in "compare-card" w.story) "Kit remembers seeing hay yesterday; Lou remembers filling the basket this morning. The card records yesterday only, so it cannot settle the morning." "Lou and Kit have not yet compared their memories with the card."))
(setv story-type
 (connected-story "The Mark for Morning" street.id
  "On Gorse Way, Lou and Kit are on their way to meet Dev at the pump house forecourt. Kit remembers seeing Pompom's hay basket full yesterday. Lou remembers filling it this morning, but cannot remember whether that was before or after putting on a coat. Their small care card has one mark on it. They would rather check than guess, and want to keep their meeting with Dev if they can."
  "Compare what the card and their memories say, then agree who will check Pompom and who will keep Dev informed."
  {"lou-returned" #("lou-goes" "Lou checks while Kit keeps Dev company.") "together-returned" #("together-go" "Lou and Kit check together while Dev holds their place.")}
  #((Beat "heard-worry" "ask-worry" lou.id
      "Lou takes the card from a pocket. ‘I remember a full basket and I remember putting on my coat. I cannot put those two things in order.’ Kit says, ‘I saw hay yesterday, after I put my bag away.’ Lou agrees that both memories matter, but neither is the same as seeing the basket now. Dev is waiting at the public forecourt, so Lou suggests showing him the card before anyone makes a plan."
      "Lou cannot place the morning memory in order; Kit remembers seeing hay yesterday." :pattern "ask ?thing about pompom")
    (Beat "move-forecourt" "walk-together" lou.id
      "Lou leads you and Kit toward the Gravel Forecourt. The pump house itself is staff space; the forecourt outside is open to visitors. Dev waves from there, with a few minutes before his next task. Lou keeps the card rather than handing it to Kit in the wind. ‘We can tell him what we know and what we still need to check,’ they say."
      "Lou and Kit went to meet Dev at the public forecourt." :after #("heard-worry") :reveal #(#(lou.id forecourt.id) #(kit.id forecourt.id) #(dev.id forecourt.id) #(card lou.id) #(bench forecourt.id)) :pattern "walk to the forecourt with ?thing")
    (Beat "tell-dev" "tell-dev" dev.id
      "Lou tells Dev about the uncertain morning. Dev says, ‘I can wait a little, and I can keep your place here. I cannot see the basket from this forecourt.’ Kit offers to show the card. Lou puts it flat on a bench where the three of them can read it together. Dev holds one corner down against the wind but does not add a mark."
      "Dev can wait and keep their place, but cannot inspect the basket from here." :after #("move-forecourt") :reveal #(#(card bench)) :pattern "tell ?thing about the worry")
    (Beat "hear-kit" "ask-kit" kit.id
      "Kit points at the card. ‘I made this mark yesterday after I saw the hay. I thought it would help us remember.’ Lou asks what the little line beside it means. ‘That was my pencil slipping, not another mark,’ Kit says. He wants to help check now, but he also promised to hear Dev explain the small tool he brought. Dev says he can show it another time."
      "Kit made one mark yesterday; a nearby line is a pencil slip, not a second entry." :after #("tell-dev") :pattern "ask ?thing about the mark")
    (Beat "hear-lou" "ask-lou" lou.id
      "Lou describes the morning again. They remember opening the hay basket, but the image could be from yesterday. ‘I do not want to mark this card as done just because it feels familiar.’ Kit asks if that means anyone did something wrong. ‘No. It means our card did not tell us enough. We can check and then make the next mark clearer.’"
      "Lou will not record an uncertain memory as a completed morning check." :after #("hear-kit") :pattern "ask ?thing what they remember")
    (Beat "compare-card" "compare-card" card
      "You put a finger under the date Kit wrote beside the mark. It is yesterday's date. There is no separate entry for this morning, and the short pencil slip has no date at all. Dev reads it aloud without turning either line into an answer it cannot give. ‘We know the basket was seen yesterday,’ he says. ‘The morning is still open.’ Lou folds the card so the date remains visible."
      "The dated mark records yesterday, leaving this morning unconfirmed." :after #("hear-lou") :pattern "compare the date on ?thing")
    (Beat "hear-care" "ask-care" lou.id
      "Lou explains that Pompom is their rabbit and the hay basket belongs to them. ‘I should be the one to open the house and check the basket. Kit can come with me if he wants, but I will not send him to decide alone from a guess.’ Kit says he would like to look with Lou. Dev offers to hold the card and keep their meeting place if they both go."
      "Lou takes responsibility for checking their rabbit and basket; Kit may accompany them." :after #("compare-card") :pattern "ask ?thing who can check")
    (Beat "check-time" "ask-time" dev.id
      "Dev shows the time on his watch. He can wait at the forecourt while Lou goes home and returns. He can also wait for Lou and Kit together, although Kit would miss hearing the tool explanation now. ‘I will not go into the staff pump house to fetch it for him,’ Dev says. ‘I brought it out already, and it can wait with me.’ Kit looks at Lou, then at the little bag beside Dev."
      "Dev can hold their place for either trip; Kit can hear the tool explanation now only if he stays." :after #("hear-care") :pattern "ask ?thing how long he can wait")
    (Beat "hear-kit-choice" "ask-choice" kit.id
      "Kit says he wants Pompom checked and he wants to see the tool. ‘I don't want you to think the mark proves I checked this morning,’ he adds. Lou says they understand. If he stays, Lou will report what they actually see. If he comes, he can help write the result. Dev promises not to open his bag until Kit has chosen."
      "Kit wants the check and the explanation, and does not claim his old mark proves a new check." :after #("check-time") :pattern "ask ?thing what he would choose")
    (Beat "ask-hay" "ask-hay" lou.id
      "Kit asks whether an almost empty basket means Pompom went without hay. Lou says they cannot know that from here: some may have been eaten, some may be elsewhere, and the basket has not yet been seen today. ‘I will look at Pompom as well as the basket,’ they say. Kit agrees that an empty mark on a card cannot tell them how the rabbit is doing."
      "Lou will look at Pompom and the basket rather than infer their condition from the card." :after #("hear-care") :pattern "ask ?thing what the basket can show")
    (Beat "ask-basket" "ask-basket" kit.id
      "Kit describes the basket's place at home. ‘It is on the shelf where Lou keeps it, and it is for Pompom's hay.’ Lou confirms that the basket belongs to them and that they are responsible for handling it. Kit asks to help carry it someday. ‘Ask me when we're there,’ Lou says. ‘Today we can decide together once we see what needs doing.’"
      "Kit knows the basket's place and will ask Lou before moving it." :after #("hear-care") :pattern "ask ?thing where the basket belongs")
    (Beat "ask-meeting" "ask-meeting" dev.id
      "Dev describes the tool he brought: a small gauge he uses to explain a reading, already in the paper bag outside. Kit asks whether seeing it now is more important than checking Pompom. ‘No,’ Dev says. ‘I can wait or show you now. The check is Lou's job, and you get to decide whether to go with them.’ Kit likes having both choices stated without a rush."
      "Dev can show his tool now or later and leaves the care decision to Lou and Kit." :after #("check-time") :pattern "ask ?thing about the meeting")
    (Beat "ask-memory" "ask-memory" kit.id
      "Kit tries to remember what he was wearing when he saw the full basket. ‘My rain hat was on the hook, and I put my bag down first.’ Lou remembers that Kit came in wearing the hat yesterday. Kit looks at the mark again. That fits yesterday, but does not prove what happened this morning. ‘I thought a good memory had to answer everything,’ he says. Lou tells him a memory can be useful even when it has a limit."
      "Kit's detail supports the dated memory without settling the later morning." :after #("compare-card") :pattern "ask ?thing for another detail")
    (Beat "ask-record" "ask-record" dev.id
      "Dev suggests keeping the old card, rather than erasing the uncertain mark. ‘It is a true record of what Kit saw yesterday. A new line can say who checked today and what they found.’ Kit asks if the pencil slip should be rubbed out. Lou says they can label it ‘slip’ instead, so nobody mistakes it for a check and the card still shows what they discussed. Dev writes the word only after Kit agrees."
      "The old card keeps its true entry and labels the stray line as a pencil slip." :after #("hear-kit-choice") :pattern "ask ?thing about keeping the record")
    (Beat "make-note" "make-note" lou.id
      "You help Lou make a note with a blank space for today's date and what they find. The note says ‘check basket’ rather than ‘fed’, because nobody has yet seen its current contents. Kit draws a small box beside it. Lou says only the person who sees the basket should fill that box. Dev offers to keep the older card separate so the two marks will not be confused."
      "The new note has a blank for the actual check, separate from yesterday's card." :after #("hear-kit-choice") :reveal #(#(note bench)) :pattern "make a check note with ?thing")
    (Beat "lou-plan" "choose-lou" lou.id
      "You suggest Lou go while Kit stays with Dev. Lou agrees and takes the blank check note. Kit hands Dev the old card to keep flat. ‘Please tell me what you see, not what you think was there earlier,’ he says. ‘I will,’ Lou replies. Dev promises to wait with Kit at the public forecourt and show him the tool while Lou is away."
      "Lou will check alone and report; Kit will stay with Dev." :after #("make-note") :group "check" :reveal #(#(note lou.id) #(card dev.id)) :pattern "ask ?thing to check while kit waits")
    (Beat "lou-checks" "send-lou" lou.id
      "Lou leaves for home with the blank note. Kit watches until they turn the corner, then Dev opens his bag and begins the promised explanation. The old card stays with Dev, unaltered. Lou has not yet reported back, so nobody calls the basket full or empty. Kit says he will write the answer on the note with Lou when they return."
      "Lou left to check; Kit hears Dev's explanation while the result remains pending." :after #("lou-plan") :reveal #(#(lou.id street.id)) :pattern "send ?thing to check")
    (Beat "together-plan" "choose-together" kit.id
      "You suggest Kit go with Lou. Kit chooses the check over hearing the tool explanation right now. Dev takes the old card and promises to hold their place; the tool stays in its bag until they return. Lou takes the blank note and explains that they will open the basket, while Kit can look and help write what they both see."
      "Lou and Kit will check together; Dev will hold the card and their place." :after #("make-note") :group "check" :reveal #(#(note lou.id) #(card dev.id) #(bag dev.id)) :pattern "ask ?thing to check with lou")
    (Beat "kit-checks" "send-together" kit.id
      "Lou and Kit leave together for home. Kit gives Dev a wave and says, ‘Keep the place, not the answer.’ Dev puts the old card safely in the bag and waits. The tool explanation will happen later, and the blank note travels with Lou. Until they return, everyone knows the morning check is still pending."
      "Lou and Kit left to check together; Dev waits with the old card." :after #("together-plan") :reveal #(#(lou.id street.id) #(kit.id street.id) #(card bag)) :pattern "send ?thing with lou")
    (Beat "lou-returned" "hear-return" dev.id
      "Lou returns with the note. They found Pompom by the basket, with only a little hay left, and added a fresh portion from the supply at home. They wrote the date and ‘checked, hay added’ after doing it. Kit tells Lou one thing he learned from Dev's tool. Lou shows him the note and says, ‘We know this because I looked, not because the old mark told us.’ Dev returns yesterday's card for Lou to keep separately."
      "Lou checked the basket, added hay, and recorded what happened; Kit heard the tool explanation." :after #("lou-checks") :reveal #(#(lou.id forecourt.id) #(note bench) #(card lou.id)) :pattern "hear the report with ?thing")
    (Beat "together-returned" "hear-together" dev.id
      "Lou and Kit return. Together they saw Pompom beside the basket and found the hay low; Lou added a fresh portion. Kit wrote today's date and ‘checked, hay added’ on the note while Lou watched. Dev takes the old card out of his bag and returns it separately. ‘Now for the tool,’ he says. Kit sits beside him, knowing the check is done and the explanation was saved rather than lost."
      "Lou and Kit checked together, Lou added hay, and Kit recorded the result." :after #("kit-checks") :reveal #(#(lou.id forecourt.id) #(kit.id forecourt.id) #(note bench) #(card lou.id)) :pattern "hear their report with ?thing"))
  :rooms [street.id forecourt.id] :cast {lou.id street.id kit.id street.id dev.id forecourt.id}
  :props {card None bag forecourt.id note None bench None}
  :local {card (Entity "item" "the old care card" #("card") "A dated mark and a short pencil slip.") bag (Entity "item" "Dev's paper bag" #("bag") "A bag holding the tool Dev brought out.") note (Entity "item" "the new check note" #("note") "A blank space for what is actually seen today.") bench (Entity "feature" "the waiting bench" #("bench") "A place to keep the card flat at the forecourt.")}
  :fixtures [card bag note bench] :open-holders {bench "on" bag "in"} :aliases {lou.id #("lou") kit.id #("kit") dev.id #("dev")}
  :answers {"who is checking pompom" result "what does the card prove" memory "where is the old card" (fn [w] (at-item w card)) "where is the check note" (fn [w] (at-item w note))} :village village))
(setv walkthroughs {"lou-returned" #("ask lou about pompom" "walk to the forecourt with lou" "go to gravel forecourt" "tell dev about the worry" "ask kit about the mark" "ask lou what they remember" "compare the date on card" "ask lou who can check" "ask dev how long he can wait" "ask kit what he would choose" "make a check note with lou" "ask lou to check while kit waits" "send lou to check" "hear the report with dev")
 "together-returned" #("ask lou about pompom" "walk to the forecourt with lou" "go to gravel forecourt" "tell dev about the worry" "ask kit about the mark" "ask lou what they remember" "compare the date on card" "ask lou who can check" "ask dev how long he can wait" "ask kit what he would choose" "make a check note with lou" "ask kit to check with lou" "send kit with lou" "hear their report with dev")})
(setv optional-walkthroughs {"together-returned" #("ask lou about pompom" "walk to the forecourt with lou" "go to gravel forecourt" "tell dev about the worry" "ask kit about the mark" "ask lou what they remember" "compare the date on card" "ask kit for another detail" "ask lou who can check" "ask lou what the basket can show" "ask kit where the basket belongs" "ask dev how long he can wait" "ask dev about the meeting" "ask kit what he would choose" "ask dev about keeping the record" "make a check note with lou" "ask kit to check with lou" "send kit with lou" "hear their report with dev")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

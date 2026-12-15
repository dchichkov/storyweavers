"Ida helps two visitors settle how to begin a gathering."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) hall (village.fact "alderbank-hall") event (village.fact "alderbank-event-card") board (village.fact "alderbank-notice-board") street (village.one hall.id "street") ida (village.fact "ida-vale") kit (village.fact "kit-vale") ada (village.fact "ada-firth") shared "hall-shared-bench" quiet "hall-quiet-bench" kitbag "hall-kit-bag" apron "hall-ada-apron" offer "ida-drawing-offer" note "hall-gathering-note")
(assert (= (get hall.fields "access") "booked"))
(assert (= (get event.fields "event") "mending"))
(assert (= (get event.fields "day") "saturday"))
(assert (= (get event.fields "hour") 14))
(assert (= (event.one "kept-at") board.id))
(assert (in ida.id (hall.targets "stewards")))
(assert (in kit.id (ida.targets "grandchild")))
(setv entry-room street.id anchor-facts #("alderbank-hall" "alderbank-event-card" "alderbank-notice-board" "wren-lane" "ida-vale" "kit-vale" "ada-firth"))
(defn outcome [w] (cond (in "shared-end" w.story) "Kit and Ada mended together at the shared bench; Kit chose to speak to the group and Ada heard his story." (in "quiet-end" w.story) "Kit began quietly beside Ida; Ada started her apron at the shared bench and joined them after Kit invited her." True "The gathering has not yet settled how Kit and Ada will begin."))
(defn offer-answer [w] (if (in "made-offer" w.story) "Ida signed an offer to receive one small drawing at Alderbank Notice Board when she is there. If she is not there, the carrier keeps it and checks with Ida later." "Ida has not made a drawing offer to carry."))
(setv story-type
 (connected-story "A Place to Begin" street.id
  "It is Saturday at two, the time on the mending event card outside Alderbank Hall. Ida has opened the booked hall for this gathering. Kit wants help with a tear in his bag but is shy about speaking to everyone. Ada brought an apron and hopes to work and talk together. Ida invites you inside to help them choose whether to start together or give Kit a quieter first turn."
  "Hear both people, arrange the gathering, and mend the two items with their owners."
  {"shared-end" #("together-first" "Kit and Ada began at the shared bench.") "quiet-end" #("quiet-first" "Kit began quietly and invited Ada later.")}
  #((Beat "invited" "ask-gathering" ida.id
      "Ida points to the card: the booked mending event is Saturday at two, and it is time to begin. As steward she invites you, Kit, and Ada into the hall for this event. ‘We can arrange the seats so everyone has a place. Let's ask what each person wants before we start.’ The public notice board and event card stay outside."
      "Ida admitted the group for the booked mending gathering." :reveal #(#(ida.id hall.id) #(kit.id hall.id) #(ada.id hall.id)) :pattern "ask ?thing about the gathering")
    (Beat "heard-kit" "ask-bag" kit.id
      "Inside the hall, Kit shows a small tear in his bag. ‘I want to help mend it, but I don't want everyone looking at me while I explain.’ Ida says he can speak beside Ada at the shared bench, or begin quietly with her at a second bench. Kit asks to hear what Ada wants too."
      "Kit wants to help mend his bag without being put on display." :after #("invited") :reveal #(#(kitbag kit.id) #(shared hall.id) #(quiet hall.id)) :pattern "ask ?thing about the bag")
    (Beat "heard-ada" "ask-apron" ada.id
      "Ada brought an apron with a loose edge. ‘I hoped we could work and talk together,’ she says. ‘But I can start by myself if Kit needs a quiet first turn.’ Kit says he would like to hear about her garden once he is ready. Ida asks them to choose the beginning, not promise they will feel the same all afternoon."
      "Ada wants company and can allow Kit a quiet beginning." :after #("heard-kit") :reveal #(#(apron ada.id)) :pattern "ask ?thing about the apron")
    (Beat "detail-booking" "detail-booking" ida.id
      "Ida points to the event card outside the hall. It says mending on Saturday at two, and this gathering is at that time. The hall is booked, so Ida invites the visitors for this event instead of treating it as open for any use. The public notice board remains outside."
      "The group discussed booking." :after #("heard-ada") :pattern "ask ?thing about the booking")
    (Beat "detail-bag" "detail-bag" kit.id
      "Kit shows a small tear in his own bag. He wants to try a stitch himself while Ida helps. He does not want someone else to take the bag and finish without him. Ada says she can work beside him or wait for an invitation, whichever beginning he chooses."
      "The group discussed bag." :after #("heard-ada") :pattern "ask ?thing about his bag")
    (Beat "detail-apron" "detail-apron" ada.id
      "Ada points to a loose edge on her apron. She wants to hold it and try a short line of stitches. If Kit chooses a quiet start, she can begin at the shared bench before joining him. She says waiting for conversation is a real cost, but she can accept it."
      "The group discussed apron." :after #("heard-ada") :pattern "ask ?thing about her apron")
    (Beat "detail-together" "detail-together" kit.id
      "Kit says he likes Ada and would enjoy hearing about her garden. He is nervous about everyone watching him explain his bag. Ada offers to sit beside him and talk while each works on their own item. Kit can try that shared start if he wants; Ida will not make the choice for him."
      "The group discussed together." :after #("heard-ada") :pattern "ask ?thing about beginning together")
    (Beat "detail-quiet" "detail-quiet" kit.id
      "Kit could sit with Ida at the second bench and ask for one stitch quietly. Ada can start her apron at the shared bench and join them when he invites her. Kit likes having control over that first invitation. Ada understands she would begin without company."
      "The group discussed quiet." :after #("heard-ada") :pattern "ask ?thing about a quiet start")
    (Beat "detail-path" "detail-path" ida.id
      "Ida checks the space between the two seats. People can pass without moving Kit’s bag or Ada’s apron. If another visitor arrives, the group can pause and make room. Ida says neither arrangement should block the door or claim the whole booked hall for one person."
      "The group discussed path." :after #("heard-ada") :pattern "ask ?thing about the hall path")
    (Beat "detail-voice" "detail-voice" ada.id
      "Ada hoped to tell someone about her garden while she works on the apron. She asks Kit whether talking nearby would help or make the first stitch harder. He says he may like it after he settles. Ada agrees not to answer for him or begin his bag without asking."
      "The group discussed voice." :after #("heard-ada") :pattern "ask ?thing about talking")
    (Beat "detail-help" "detail-help" ida.id
      "Ida can show a short stitch on each person’s own item. Kit and Ada will hold and work on their things with her help. She asks them to say if they want a pause. Showing a stitch does not mean taking over either the bag or the apron."
      "The group discussed help." :after #("heard-ada") :pattern "ask ?thing about helping")
    (Beat "detail-seats" "detail-seats" kit.id
      "Kit points to the shared bench and the second bench. If he chooses together, Ada can sit beside him from the beginning. If he chooses quiet, Ida sits beside him and Ada starts at the other bench. Kit can invite Ada over later rather than have the decision made for him."
      "The group discussed seats." :after #("heard-ada") :pattern "ask ?thing about the two seats")
    (Beat "detail-choice" "detail-choice" ada.id
      "Ada says the shared start gives her company immediately but asks Kit to speak alongside her from the start. The quiet start gives Kit room to begin but leaves her working alone for a while. She can accept either. Ida asks Kit which one he actually wants."
      "The group discussed choice." :after #("heard-ada") :pattern "ask ?thing what each start costs")
    (Beat "detail-offer" "detail-offer" ida.id
      "Ida says a visitor from Rose Bend may have a small drawing to share. She is willing to receive one at Alderbank Notice Board on Wren Lane when she is there. If she is not present, the carrier should keep the drawing and check with her later. This is an offer, not a fixed time or a report of delivery."
      "The group discussed offer." :after #("heard-ada") :pattern "ask ?thing about a drawing")
    (Beat "detail-note" "detail-note" ida.id
      "Ida can write and sign a separate note with her drawing offer for someone to carry. The hall event card stays on the public board and does not become a drawing receipt. A signed offer can state the place and what to do if she is not there, without claiming a delivery occurred."
      "The group discussed note." :after #("heard-ada") :pattern "ask ?thing about a signed offer")
    (Beat "detail-later" "detail-later" kit.id
      "Kit asks whether a quiet start means Ada must stay away the whole time. Ida says no: he may invite her once he feels ready, and Ada can decide to join. Ada says she would be glad to come over. The invitation remains Kit’s choice, not a move Ida makes for him."
      "The group discussed later." :after #("heard-ada") :pattern "ask ?thing about inviting ada later")
    (Beat "made-offer" "make-offer" ida.id
      "Ida says she would be glad to receive one small drawing from a visitor coming from Rose Bend. She writes and signs a separate offer: ‘I agree to receive one small drawing at Alderbank Notice Board on Wren Lane when I am there. If I am not there, keep the drawing and check with me later.’ Ida gives you the note to carry. It does not name a fixed time or claim that a drawing has been delivered."
      "Ida gave you a signed offer to receive a drawing at the public board when present." :after #("heard-ada") :reveal #(#(offer "pack")) :pattern "ask ?thing for a drawing offer")
    (Beat "shared-choice" "choose-shared" kit.id
      "Kit chooses to begin at the shared bench after Ada offers to sit beside him. Ida moves the two seats together and keeps a clear path through the hall. Kit and Ada sit at the same bench. Ada will have company at once; Kit will speak with her nearby rather than begin privately."
      "Kit and Ada chose to begin together at the shared bench." :after #("heard-ada") :group "start" :reveal #(#(kit.id shared) #(ada.id shared)) :pattern "choose to begin together with ?thing")
    (Beat "shared-work" "mend-shared" ada.id
      "Ada holds the loose edge of her apron while Kit points to the tear in his bag. Ida shows each of them a short line of stitches on their own item. Kit makes the short line to join his tear; Ada finishes holding her loose edge with stitches. Kit tells Ada he caught the bag on a gate. Ada tells him about her garden apron; he asks a question. They work together without Ida speaking for either owner."
      "Kit and Ada began mending and spoke together." :after #("shared-choice") :pattern "mend together with ?thing")
    (Beat "shared-end" "finish-shared" ida.id
      "Ida checks with Kit and Ada before they stop. Kit's small tear is joined and Ada's loose edge is held; both keep their own items. Kit is glad he spoke with Ada, though he had to begin at the shared bench. Ada enjoyed company from the start. The seats and path remain ready for the gathering."
      "Kit and Ada mended together at the shared bench." :after #("shared-work") :reveal #(#(note ida.id)) :pattern "finish the shared start with ?thing")
    (Beat "quiet-choice" "choose-quiet" kit.id
      "Kit chooses a quiet first turn. Ida sits beside him at the second bench; Ada takes her apron to the shared bench and begins on her own. The path stays clear between them. Ada waits for company, while Kit gets space to ask for help without speaking to the whole group."
      "Kit began quietly with Ida while Ada started separately." :after #("heard-ada") :group "start" :reveal #(#(kit.id quiet) #(ida.id quiet) #(ada.id shared)) :pattern "choose the quiet first turn with ?thing")
    (Beat "quiet-work" "mend-quiet" kit.id
      "Ida shows Kit one small stitch while he holds his bag. He tries it, then asks to bring Ada over. Ada carries her apron to the quiet bench and tells him she began the loose edge while waiting. Kit asks about her garden; she answers. They continue together only after his invitation; Kit joins the tear and Ada secures the loose edge."
      "Kit began with Ida and then invited Ada to join." :after #("quiet-choice") :reveal #(#(ada.id quiet)) :pattern "mend the quiet first turn with ?thing")
    (Beat "quiet-end" "finish-quiet" ida.id
      "Ida checks with Kit and Ada before they stop. Kit's small tear is joined and Ada's loose edge is held; both keep their own items. Kit is glad he could invite Ada when ready. Ada had to begin alone, but later got the conversation she hoped for. The seats and path remain ready for the gathering."
      "Kit began quietly and Ada joined after he asked." :after #("quiet-work") :reveal #(#(note ida.id)) :pattern "finish the quiet start with ?thing"))
  :rooms [street.id hall.id board.id] :cast {ida.id street.id kit.id street.id ada.id street.id}
  :props {shared None quiet None kitbag None apron None offer None note None}
  :local {shared (Entity "feature" "the shared bench" #("shared bench") "A bench where Kit and Ada can begin together.") quiet (Entity "feature" "the quiet bench" #("quiet bench") "A second bench where Kit can begin beside Ida.") kitbag (Entity "item" "Kit's mending bag" #("kit bag" "bag") "Kit's bag has a small tear to mend.") apron (Entity "item" "Ada's mending apron" #("apron") "Ada's apron has a loose edge to mend.") offer (Entity "item" "Ida's signed drawing offer" #("drawing offer" "ida offer") "Ida agrees to receive one small drawing at Alderbank Notice Board when present; if she is not there, keep it and check with her later.") note (Entity "item" "the gathering note" #("gathering note" "note") "A note about how Kit and Ada began their mending.")}
  :fixtures [shared quiet kitbag apron note] :open-holders {shared "on" quiet "on"} :aliases {ida.id #("ida") kit.id #("kit") ada.id #("ada")}
  :answers {"how did the gathering begin" outcome "what did ida offer to receive" offer-answer "where is kit's bag" (fn [w] (at-item w kitbag)) "where is ada's apron" (fn [w] (at-item w apron)) "where is the gathering note" (fn [w] (at-item w note))} :village village))
(defclass HallGathering [story-type]
 (defn before-travel [self room]
  (when (and (= room hall.id) (not (in "invited" self.story)))
   (raise (RuleError "The hall is booked. Ask Ida to admit you to the mending event first.")))
  (.before-travel (super) room))
 (defn description [self item]
  (cond (and (= item kitbag) (or (in "shared-work" self.story) (in "quiet-work" self.story))) "Kit's bag has its small tear joined after the mending." (and (= item apron) (or (in "shared-work" self.story) (in "quiet-work" self.story))) "Ada's apron has its loose edge held after the mending." True (.description (super) item))))
(setv story-type HallGathering)
(setv walkthroughs {"shared-end" #("ask ida about the gathering" "go to alderbank hall" "ask kit about the bag" "ask ada about the apron" "choose to begin together with kit" "mend together with ada" "finish the shared start with ida") "quiet-end" #("ask ida about the gathering" "go to alderbank hall" "ask kit about the bag" "ask ada about the apron" "choose the quiet first turn with kit" "mend the quiet first turn with kit" "finish the quiet start with ida")})
(setv optional-walkthroughs {"quiet-end" #("ask ida about the gathering" "go to alderbank hall" "ask kit about the bag" "ask ada about the apron" "ask ida about the booking" "ask kit about his bag" "ask ada about her apron" "ask kit about beginning together" "ask kit about a quiet start" "ask ida about the hall path" "ask ada about talking" "ask ida about helping" "ask kit about the two seats" "ask ada what each start costs" "ask ida about a drawing" "ask ida about a signed offer" "ask kit about inviting ada later" "ask ida for a drawing offer" "choose the quiet first turn with kit" "mend the quiet first turn with kit" "finish the quiet start with ida")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

"Kit Remembers Who Kept It"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) kit (v.fact "kit-vale") mei (v.fact "mei-vale") nora (v.fact "nora-vale") home (v.one kit.id "home") road (v.one home.id "street") book (v.fact "kit-vale-notebook") cover "kit-remembers-cover" table "kit-remembers-table" card "kit-remembers-apology" view "kit-remembers-card-view")
(assert (= "family" (get home.fields "access"))) (assert (= nora.id (kit.one "parent"))) (assert (= mei.id (kit.one "sibling"))) (assert (= kit.id (book.one "owner"))) (assert (book.allowed? "shift" kit.id))
(defn book-answer [w] (cond (in "return-book" w.story) "Kit holds his own notebook. Nora returned it from her separate cover after explaining that Kit had asked her to keep it." (in "ask-nora" w.story) "Nora says Kit asked her to keep the notebook; it is still in her separate cover and has not been returned." (in "ask-kit" w.story) "Kit thinks Mei borrowed his notebook. Mei says she did not; Nora's account has not yet been heard." True "Kit has not yet explained why he is looking for his notebook."))
(defn apology [w] (cond (in "give-note" w.story) "Kit wrote the apology and Mei accepted and read his separate card; she asked for a little time." (in "write" w.story) "Kit wrote the apology card; it is still on the table and Mei has not yet accepted it." (in "speak" w.story) "Kit said sorry aloud to Mei, who heard him and asked for a little time." (in "choose-speak" w.story) "Kit chose to speak, but has not yet said sorry." (in "choose-write" w.story) "Kit chose to write, but the apology card is still blank." True "Kit has not yet chosen how to apologize."))
(defn cover-answer [w] (if (in "return-book" w.story) "Nora holds her own empty paper cover; Kit holds his notebook." "Nora holds her own paper cover with Kit's notebook inside, at Kit's earlier request."))
(setv base (connected-story "Kit Remembers Who Kept It" road.id
 "Kit says Mei borrowed his notebook, but Nora explains that Kit had asked her to keep it safe. After the notebook is actually returned, Kit decides whether to apologize aloud or give Mei a separate written apology."
 "Hear both accounts, return the actual notebook to Kit, and let him apologize in a way Mei agrees to hear."
 {"finish-speak" #("finish-speak" "Kit apologizes aloud; Mei asks for a little time.") "finish-write" #("finish-write" "Mei accepts Kit's written apology and asks for a little time.")}
 #(
 (Beat "ask-kit" "ask-kit" kit.id
  "Kit says his notebook is missing and tells Mei he thinks she borrowed it without asking. Mei says she did not take it. Nora asks Kit what he remembers doing with it before deciding who moved it. Kit owns the notebook, but ownership does not tell him where it is now."
  "Kit says his notebook is missing and tells Mei he thinks she borrowed it without asking." :pattern "ask ?thing about his notebook")
 (Beat "ask-mei" "ask-mei" mei.id
  "Mei says she has not borrowed Kit's notebook and does not know where it was put. She says it matters that Kit said she took it before asking. She wants him to hear Nora's account and then decide what to say to her. Kit agrees to listen. Mei does not demand that he give her the notebook."
  "Mei says she has not borrowed Kit's notebook and does not know where it was put." :pattern "ask ?thing about kits notebook" :after #("ask-kit"))
 (Beat "ask-nora" "ask-nora" nora.id
  "Nora says Kit asked her to keep his notebook for him while he played. She put it inside her separate paper cover and kept it with her. Kit says he remembers asking her now. Nora has not returned it yet. Mei says that explains why she did not have it; what Kit said earlier was mistaken."
  "Nora says Kit asked her to keep his notebook for him while he played." :pattern "ask ?thing about the safekeeping" :after #("ask-mei"))
 (Beat "show-cover" "show-cover" nora.id
  "Nora opens the outside of her paper cover enough to show Kit his actual notebook inside. Kit recognizes the notebook he asked her to keep. Nora keeps the cover in her hand and asks if he wants the notebook back. Mei can see the notebook without handling it. The return has not happened yet."
  "Nora opens the outside of her paper cover enough to show Kit his actual notebook inside." :pattern "show the notebook cover with ?thing" :after #("ask-nora"))
 (Beat "ask-return" "ask-return" kit.id
  "Kit says he would like his notebook back and thanks Nora for keeping it. He agrees that Nora may take it out of her cover and hand it to him. He also says he should speak to Mei about saying she had taken it. Nora will keep her own cover; the notebook belongs to Kit."
  "Kit says he would like his notebook back and thanks Nora for keeping it." :pattern "ask ?thing about getting it back" :after #("show-cover"))
 (Beat "return-book" "return-book" nora.id
  "Nora takes Kit's actual notebook out of her cover and gives it to him. Kit accepts it and holds it himself. Nora keeps her separate empty cover. Mei has not received or handled the notebook. Kit says the handoff makes clear where it was, and that he still owes Mei a response to his mistake."
  "Nora takes Kit's actual notebook out of her cover and gives it to him." :pattern "return kits notebook with ?thing" :after #("ask-return") :reveal #(#(book.id kit.id)))
 (Beat "check-holder" "check-holder" kit.id
  "Kit checks that he is holding his own notebook and that Nora's cover is separate. He remembers asking her to keep it and says Mei did not borrow it. Mei thanks him for saying what happened, but says hearing the fact is not quite the same as hearing an apology. Kit agrees he can choose how to make one."
  "Kit checks that he is holding his own notebook and that Nora's cover is separate." :pattern "check the returned notebook with ?thing" :after #("return-book"))
 (Beat "hear-mei" "hear-mei" mei.id
  "Mei says Kit can apologize to her in person now, or write a short note for her to read. Either is acceptable if the words acknowledge that he said she took it without asking. She does not promise how she will feel afterward. Kit keeps his notebook; the apology is not a reason to give it away."
  "Mei says Kit can apologize to her in person now, or write a short note for her to read." :pattern "ask ?thing about an apology" :after #("check-holder"))
 (Beat "hear-kit" "hear-kit" kit.id
  "Kit says he can speak directly, or write his own words on a separate small card. He wants Mei to know she did not have the notebook. Nora says she can listen if asked, but the choice and apology belong to Kit. Mei says she will accept either chance to hear him."
  "Kit says he can speak directly, or write his own words on a separate small card." :pattern "ask ?thing how he wants to apologize" :after #("hear-mei"))
 (Beat "discuss" "discuss" nora.id
  "Nora repeats the two possibilities: Kit can speak to Mei now, or write and hand her a separate apology card. In both, Kit keeps the returned notebook and Nora keeps her empty cover. A blank card sits on a small table if Kit chooses to write. The card is not already an apology."
  "Nora repeats the two possibilities: Kit can speak to Mei now, or write and hand her a separate apology card." :pattern "discuss kits two apologies with ?thing" :after #("hear-kit") :reveal #(#(table road.id) #(card table) #(view road.id)))
 (Beat "choose-speak" "choose-speak" kit.id
  "Kit chooses to speak to Mei directly. Mei agrees to listen, and Nora stays nearby. Kit still holds his notebook. The separate card on the table remains blank and has not been given to Mei. Choosing to speak is not itself the apology; Kit will say the words next."
  "Kit chooses to speak to Mei directly." :pattern "choose to speak to mei with ?thing" :after #("discuss") :group "choice")
 (Beat "speak" "speak" kit.id
  "Kit tells Mei, ‘I am sorry I said you took my notebook. I should have asked. I had asked Nora to keep it.’ Mei says she heard him and wants a little time before they start their next game. Kit agrees. The actual notebook stays with Kit, and the blank card remains on the table."
  "Kit tells Mei, ‘I am sorry I said you took my notebook." :pattern "apologize to mei with ?thing" :after #("choose-speak"))
 (Beat "finish-speak" "finish-speak" mei.id
  "Mei says Kit's spoken apology named what he did and she has heard it. She still wants a little time; no one says that she must feel differently. Kit holds his notebook and Nora holds her empty cover. The unused blank card remains on the table and no written apology has been handed over."
  "Mei says Kit's spoken apology named what he did and she has heard it." :pattern "finish the spoken apology with ?thing" :after #("speak") :group "ending")
 (Beat "choose-write" "choose-write" kit.id
  "Kit chooses to write his apology on the separate card. Mei agrees to read it when he gives it to her. The card is still blank on the table, the notebook remains with Kit, and Nora keeps her cover. Kit has not handed Mei an apology merely by choosing to write."
  "Kit chooses to write his apology on the separate card." :pattern "choose to write to mei with ?thing" :after #("discuss") :group "choice")
 (Beat "write" "write" kit.id
  "Kit writes on the actual card: ‘I am sorry I said you took my notebook. I should have asked. Nora was keeping it for me.’ He reads it over. The written card remains on the table until Mei agrees to take it. Kit keeps his notebook; Nora keeps her empty cover."
  "Kit writes on the actual card: ‘I am sorry I said you took my notebook." :pattern "write meis apology card with ?thing" :after #("choose-write"))
 (Beat "give-note" "give-note" mei.id
  "Kit offers Mei the written card and asks whether she wants it. Mei says yes and takes it. She reads the apology and says she wants a little time before their next game. The card is now in Mei's hand, not on the table. Kit still holds his own notebook, and Nora still has her cover."
  "Kit offers Mei the written card and asks whether she wants it." :pattern "accept kits apology card with ?thing" :after #("write") :reveal #(#(card mei.id)))
 (Beat "finish-write" "finish-write" nora.id
  "Nora sees Mei holding and reading Kit's actual written apology card. Mei has asked for a little time and no one decides her feelings for her. Kit has his notebook and Nora has her empty cover. The words on the card describe the mistaken claim and do not suggest Mei took the notebook."
  "Nora sees Mei holding and reading Kit's actual written apology card." :pattern "finish the written apology with ?thing" :after #("give-note") :group "ending")
 (Beat "ask-cover" "ask-cover" nora.id
  "Nora says the paper cover is hers and she used it to protect Kit's notebook at his request. It is not a gift to Kit or Mei. She can return the notebook while keeping the cover. The notebook remains inside until Nora actually gives it back."
  "Nora says the paper cover is hers and she used it to protect Kit's notebook at his request." :pattern "ask ?thing about the paper cover" :after #("show-cover"))
 (Beat "ask-mistake" "ask-mistake" kit.id
  "Kit says he said Mei took it before asking, but now remembers asking Nora to keep his notebook. Nora has returned it and he holds it himself. Mei did not borrow it. Kit wants to apologize in a way Mei agrees to hear, without asking her to pretend his claim did not matter."
  "Kit says he said Mei took it before asking, but now remembers asking Nora to keep his notebook." :pattern "ask ?thing about blaming mei" :after #("check-holder"))
 ) :rooms [road.id home.id] :closed [home.id] :cast {kit.id road.id mei.id road.id nora.id road.id} :props {book.id cover cover nora.id table None card None view None}
 :local {cover (Entity "feature" "Nora's paper cover" #("paper cover" "cover") "Nora's own cover for keeping Kit's notebook.") table (Entity "feature" "the apology card table" #("card table" "table") "A small table for the separate card.") view (Entity "feature" "the visible apology card" #("visible card" "card view") "A view of the separate card, not another card.") card (Entity "feature" "Kit's apology card" #("apology card" "card") "A separate card for Kit's words to Mei.")}
 :fixtures [book.id cover table card view] :open-holders {cover "in" table "on"} :aliases {kit.id #("kit") mei.id #("mei") nora.id #("nora") book.id #("kit notebook")} :answers {"where is kits notebook" book-answer "what happened to the apology" apology "where is noras cover" cover-answer "who has the notebook" (fn [w] (at-item w book.id))} :village v))
(defclass KitRemembers [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "return-book") (not (in "ask-return" self.story))) "Nora must explain and Kit must ask for his notebook before she returns it.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat] (cond
  (and (= beat.id "ask-mistake") (or (in "speak" self.story) (in "give-note" self.story))) (.play-beat (super) (beat._replace :reply (+ "Kit says he was wrong to blame Mei, and Nora returned his notebook. " (apology self))))
  (and (= beat.id "ask-cover") (in "return-book" self.story)) (.play-beat (super) (beat._replace :reply (cover-answer self)))
  True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item view) (if (in "write" self.story) "Kit wrote that he is sorry he said Mei took the notebook; Nora was keeping it." "The separate apology card is blank.") (= item card) (cond (in "write" self.story) "Kit's written card apologizes for saying Mei took the notebook and says Nora was keeping it." True "The separate apology card is blank.") (= item cover) (cover-answer self) True (.description (super) item))))
(setv story-type KitRemembers entry-room road.id anchor-facts #("kit-vale" "kit-vale-notebook" "mei-vale" "nora-vale" "four-wren-lane" "wren-lane")
 walkthroughs {"finish-speak" #("ask kit about his notebook" "ask mei about kits notebook" "ask nora about the safekeeping" "show the notebook cover with nora" "ask kit about getting it back" "return kits notebook with nora" "check the returned notebook with kit" "ask mei about an apology" "ask kit how he wants to apologize" "discuss kits two apologies with nora" "choose to speak to mei with kit" "apologize to mei with kit" "finish the spoken apology with mei") "finish-write" #("ask kit about his notebook" "ask mei about kits notebook" "ask nora about the safekeeping" "show the notebook cover with nora" "ask kit about getting it back" "return kits notebook with nora" "check the returned notebook with kit" "ask mei about an apology" "ask kit how he wants to apologize" "discuss kits two apologies with nora" "choose to write to mei with kit" "write meis apology card with kit" "accept kits apology card with mei" "finish the written apology with nora")})
(setv optional-walkthroughs {"finish-speak" #("ask kit about his notebook" "ask mei about kits notebook" "ask nora about the safekeeping" "show the notebook cover with nora" "ask nora about the paper cover" "ask kit about getting it back" "return kits notebook with nora" "check the returned notebook with kit" "ask kit about blaming mei" "ask mei about an apology" "ask kit how he wants to apologize" "discuss kits two apologies with nora" "choose to speak to mei with kit" "apologize to mei with kit" "finish the spoken apology with mei")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

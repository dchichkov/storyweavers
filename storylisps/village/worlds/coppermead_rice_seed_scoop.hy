"An overwide gift on Pond Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "coppermead-rice-seed-scoop")
      zaki (v.fact "zaki-ames")
      safa (v.fact "safa-ames")
      june (v.fact "june-cope")
      rice (v.fact "coppermead-rice")
      home (v.fact "coppermead-25-pond-walk")
      pond (v.fact "pond-walk")
      bell (v.fact "bell-green")
      tray "rice-gift-tray"
      soil "rice-gift-soil"
      patch "rice-gift-patch"
      cart "rice-gift-cart"
      board "rice-gift-board"
      stand "rice-gift-stand")

(assert (and (= (scoop.attribute "base") "tin")
             (= (scoop.one "owner") zaki.id)
             (scoop.allowed? "shift" zaki.id)))
(assert (and (= (scoop.one "used-with") rice.id)
             (= (get rice.fields "pronouns") "it")))
(assert (and (= (get zaki.fields "pronouns") "he")
             (= (get safa.fields "pronouns") "she")
             (= (get june.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (pond.attribute "access") "open")))
(assert (in bell.id (pond.targets "joins")))

(setv entry-room pond.id
      anchor-facts #("coppermead-rice-seed-scoop" "zaki-ames" "safa-ames"
                     "june-cope" "coppermead-rice" "coppermead-25-pond-walk"
                     "pond-walk" "bell-green"))

(defn tray-place [w] (at-item w tray))
(defn scoop-place [w] (at-item w scoop.id))
(defn soil-place [w] (at-item w soil))
(defn june-place [w] (at-item w june.id))

(defn cart-result [w]
  (cond
    (in "cart-test" w.story)
      "The tray tipped during the test, and some soil fell onto the patch. The cart is still on Pond Walk."
    (in "fit-cart" w.story)
      "The tray is balanced across the cart. It has not yet been tested."
    True
      "The cart is waiting beside the tray. No one has tried the arrangement yet."))

(defn gift-plan [w]
  (cond
    (in "stand-tray" w.story)
      "June came to Pond Walk, and the tray is on the wide stand."
    (in "invite-june" w.story)
      "June has set off for Pond Walk. The tray has not been lifted onto the stand."
    (in "choose-june" w.story)
      "Zaki and Safa want to invite June to the tray. They have not asked her yet."
    (in "carry-tray" w.story)
      "Zaki carried the tray to Bell Green."
    (in "choose-carry" w.story)
      "Zaki plans to carry the tray to June. He has not lifted it yet."
    True
      "The gift has not yet been given. Safa wants June to see the little plants."))

(defn spill-result [w]
  (cond
    (in "scoop-soil" w.story)
      "Zaki used Rice's scoop to return the fallen soil to the tray."
    (in "cart-test" w.story)
      "Some soil fell onto the patch when the tray tipped."
    True
      "No soil has fallen in this test yet."))

(setv story-type
 (connected-story
  "Safa's Tray for June"
  pond.id
  "A broad tray of little plants leans on its edge on Pond Walk. Safa catches it with both hands as a small cart rolls away from her boot. ‘It's for June!’ she says. Zaki reaches for the cart. June is on Bell Green, and Safa had hoped to carry the gift to her. The tray is wider than Safa's arms and wider than the cart."
  "Help Safa and Zaki find a way for June to see the gift."
  {"carry-end" #("gift-on-bell-green"
                  "June has the tray on Bell Green. Safa can join them when she is ready.")
   "visit-end" #("gift-on-pond-walk"
                  "June has come to the gift. The tray rests on the wide stand on Pond Walk.")}
  #((Beat "steady" "steady-gift" safa.id
     "You hold the near edge while Safa moves her hands apart. The tray settles with its bottom edge on the patch instead of rocking toward the curb. Tiny green leaves shake above the dark soil. ‘I wanted to surprise June,’ Safa says. ‘She knows we're growing something, but she hasn't seen this.’ Zaki stops the cart with his boot and smiles at her."
     "You helped Safa steady the gift."
     :pattern "steady the tray with ?thing")

    (Beat "fit-cart" "fit-gift-cart" zaki.id
     "Zaki lifts the broad tray across the little cart while you hold the cart still. The ends project on both sides, but the middle rests on the cart. ‘There,’ he says. ‘I thought it might fit sideways.’ Safa peers along the edge. The leaves are upright, and for a moment the arrangement looks better than either of them expected."
     "Zaki balanced the tray across the cart."
     :after #("steady") :reveal #(#(tray cart))
     :pattern "fit the tray across the cart with ?thing")

    (Beat "cart-test" "test-gift-cart" safa.id
     "Safa gives the cart a gentle push while Zaki keeps a hand near the tray. A wheel meets a raised edge in the paving. The tray tilts before he can catch it, and some soil falls onto the clear patch. Zaki lowers the tray to the patch. ‘I was wrong about sideways,’ he says. Safa looks at the dark scatter, then at the plants."
     "The cart test failed and soil fell onto the patch."
     :after #("fit-cart") :reveal #(#(tray patch) #(soil patch))
     :pattern "test the little cart with ?thing")

    (Beat "fetch-scoop" "fetch-rice-scoop" zaki.id
     "Zaki looks at the loose soil. ‘Rice's scoop will reach it without pushing the little plants around.’ He goes home and returns with the small green tin scoop in his hand. It belongs to him, and he has brought it out himself. Safa holds the tray steady this time. The round edge of the scoop catches a little soft light."
     "Zaki brought Rice's scoop outside."
     :after #("cart-test") :reveal #(#(scoop.id zaki.id))
     :pattern "ask ?thing to fetch the scoop")

    (Beat "scoop-soil" "return-gift-soil" zaki.id
     "Zaki crouches by the patch. You point out a thin line of soil near the tray's edge, and he gathers it with Rice's scoop. He tips the soil back around the little plants, a scoop at a time. Safa watches a bent leaf rise as he presses the soil down beside it. ‘That one's still here,’ she says, very softly."
     "Zaki returned the fallen soil to the tray."
     :after #("fetch-scoop") :reveal #(#(soil tray))
     :pattern "guide the scoop with ?thing")

    (Beat "rest-scoop" "rest-rice-scoop" zaki.id
     "Zaki wipes the scoop with a cloth and lays it on a small board beside the patch. Its green side shows against the pale wood. ‘I'll take it back in when we're done,’ he says. Safa leans close to the plants without touching them. The cart is still beside them, but nobody puts the tray back across it."
     "Zaki placed his scoop on the board."
     :after #("scoop-soil") :reveal #(#(scoop.id board))
     :pattern "ask ?thing to rest the scoop")

    (Beat "discuss" "weigh-gift-ways" safa.id
     "Safa spreads her arms, then laughs when they don't reach both ends of the tray. ‘I want June to see all of it,’ she says. Zaki can carry it himself with both hands, though Safa cannot. Or June might come here, and the tray could go on the wide stand. The cart has shown them what a small bump can do."
     "Safa considered carrying the gift or inviting June."
     :after #("rest-scoop") :pattern "weigh the two ways with ?thing")

    (Beat "choose-carry" "choose-zaki-carry" zaki.id
     "‘I'll carry it,’ Zaki says when you suggest taking the gift to June. He spreads his hands to show how he will support the two ends. Safa likes the thought of June seeing it on Bell Green. The tray remains on the patch while Zaki makes room to lift it; he has not moved it yet."
     "Zaki chose to carry the tray."
     :after #("discuss") :group "gift-route"
     :pattern "plan to carry the gift with ?thing")

    (Beat "carry-tray" "carry-gift-to-bell" zaki.id
     "Zaki bends, slides a hand under each end, and lifts the tray. ‘Keep the way clear for me,’ he says. He carries it along Pond Walk to Bell Green and sets it down near June. Safa stays beside you for now, watching him go. The leaves shake, but the soil stays in the tray. You can follow him to Bell Green."
     "Zaki carried the tray to Bell Green."
     :after #("choose-carry") :reveal #(#(tray bell.id) #(zaki.id bell.id))
     :pattern "send the tray ahead with ?thing")

    (Beat "show-june" "show-june-gift" june.id
     "June bends over the tray, her quiet voice almost lost under the sound of a passing bicycle. ‘All those little leaves,’ she says. Zaki points to the one that bent during the cart test. ‘Safa noticed it first.’ June looks from that leaf to the other plants, then makes space beside her for you to see them too."
     "June saw the gift on Bell Green."
     :after #("carry-tray") :pattern "show the plants to ?thing")

    (Beat "carry-end" "finish-gift-delivery" zaki.id
     "June touches the edge of the tray, not the leaves. ‘Please tell Safa I want her to show me each one,’ she says. Zaki grins. He can go back for her after a moment; the tray is safely down beside June. A little soil marks his cuff where he held the broad end. He brushes it off with one finger."
     "June received the tray on Bell Green."
     :after #("show-june") :pattern "finish the delivery with ?thing")

    (Beat "choose-june" "choose-june-visit" zaki.id
     "‘Let's ask June to come here,’ Zaki says when you suggest changing who travels. Safa points to the wide stand beside the path. ‘She could see the small ones from there.’ Zaki likes that she can show June the plants herself. The tray stays on the patch, and June is still on Bell Green; no one has invited her yet."
     "They chose to invite June to Pond Walk."
     :after #("discuss") :group "gift-route"
     :pattern "plan to invite june with ?thing")

    (Beat "invite-june" "invite-june-here" june.id
     "You find June on Bell Green and tell her Safa has a broad tray of plants to show her. June's eyes open wide. ‘Then I'll come to Safa,’ she says. She sets off for Pond Walk while you make room for her to pass. The gift hasn't moved. Follow June back when you're ready; Zaki and Safa are waiting by the patch."
     "June went to Pond Walk to see the gift."
     :after #("choose-june") :reveal #(#(june.id pond.id))
     :pattern "invite ?thing to pond walk")

    (Beat "stand-tray" "lift-gift-to-stand" june.id
     "Back on Pond Walk, June takes one end of the tray and you take the other. Together you lift it onto the wide stand. Safa points to the bent leaf before June can ask about it. ‘That one had a ride on the cart,’ she says. June leans close, and Safa shows her where the leaf is beginning to rise."
     "You and June lifted the tray onto the stand."
     :after #("invite-june") :reveal #(#(tray stand))
     :pattern "lift the tray onto the stand with ?thing")

    (Beat "visit-end" "finish-junes-visit" safa.id
     "Safa stands beside June and gives each little plant a turn. June listens to the names, then asks which one Safa likes best. Safa points to the bent leaf. ‘It nearly went away, but it didn't.’ Zaki rests his hand on the edge of the stand. June smiles and asks Safa if she can show her how much water they need."
     "June saw the gift with Safa on Pond Walk."
     :after #("stand-tray") :pattern "finish the visit with ?thing")

    (Beat "gift-detail" "hear-safas-gift" safa.id
     "‘June likes growing things,’ Safa says. ‘I wanted her to have lots, not just one.’ She makes a row in the air with her finger, then adds another row beside it. Zaki says that explains why the tray became so broad. Safa gives him a quick look. ‘You helped,’ she says. He admits that he did."
     "Safa explained why the gift has so many plants."
     :after #("steady") :pattern "ask ?thing about the gift")

    (Beat "spill-detail" "hear-safas-spill" safa.id
     "Safa describes the wheel of the cart meeting the raised edge. ‘The soil went this way,’ she says, drawing a short arc in the air. ‘I thought the whole tray would go too.’ Zaki tells her he caught the tray after it tipped, not before. She nods. She remembers the little leaves shaking more than she remembers the sound of the wheel."
     "Safa described what she saw during the spill."
     :after #("cart-test") :pattern "ask ?thing about the spill")

    (Beat "cart-detail" "hear-safas-cart" safa.id
     "Safa studies the little cart from one end. ‘The tray was wider than this,’ she says, holding her hands apart again. ‘I thought that was all right when it was standing still.’ She traces the path of the wheel with her boot, stopping short of the raised edge. ‘It looked different when it moved.’ She leaves the cart where it is."
     "Safa noticed the difference between balancing and moving."
     :after #("cart-test") :pattern "ask ?thing about the cart")

    (Beat "scoop-detail" "hear-zakis-scoop" zaki.id
     "Zaki describes the scoop's round edge and firm grip. ‘It's Rice's seed scoop, and it's mine to look after,’ he says. ‘I use it for feeding Rice.’ The little scoop is made of tin, not wood, though it has a faint smell of wood from where it is kept. He likes that it can reach into a small space without disturbing everything around it."
     "Zaki described the scoop he uses for Rice."
     :after #("fetch-scoop") :pattern "ask ?thing about the scoop")

    (Beat "rice-detail" "hear-zakis-finch" zaki.id
     "‘Rice is a finch,’ Zaki says. ‘It eats seed, and it has a very clear chirp.’ He makes a small sound that makes Safa laugh. She says it isn't quite right. Zaki tries once more, then gives up and laughs too. Rice is at home; the visitor has not been inside to see it."
     "Zaki spoke about Rice."
     :after #("steady") :pattern "ask ?thing about rice")

    (Beat "june-detail" "hear-junes-plants" june.id
     "June says she likes the first little leaves best, before a plant becomes tall enough to shade its neighbors. ‘You have to come close to see the difference between them,’ she says. Her voice is quiet, but her smile is quick. She asks what Safa likes growing; you tell her Safa will want to answer that herself."
     "June spoke about the plants she likes."
     :after #("discuss") :pattern "ask ?thing about little plants"))

  :rooms [pond.id bell.id home.id]
  :closed [home.id]
  :cast {zaki.id pond.id safa.id pond.id june.id bell.id}
  :props {scoop.id home.id
          tray patch soil tray patch pond.id cart pond.id
          board pond.id stand pond.id}
  :local {tray (Entity "feature" "the plant tray" #("tray" "plant tray")
                 "A broad tray with little plants growing in soil.")
          soil (Entity "feature" "the loose soil" #("soil" "loose soil")
                 "Dark soil from around the little plants.")
          patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                  "A clear patch beside the public path.")
          cart (Entity "feature" "the little cart" #("cart" "little cart")
                 "A small cart with wheels and a narrow top.")
          board (Entity "feature" "the small board" #("board" "small board")
                  "A small board beside the patch.")
          stand (Entity "feature" "the wide stand" #("stand" "wide stand")
                  "A low, wide stand beside the path.")}
  :details {scoop.id "A small, green, dull tin scoop with a round edge and a firm grip."}
  :aliases {zaki.id #("zaki") safa.id #("safa") june.id #("june")
            scoop.id #("scoop" "seed scoop")}
  :fixtures [scoop.id tray soil patch cart board stand]
  :open-holders {patch "on" cart "on" tray "in" board "on" stand "on"}
  :answers {"where is the tray" tray-place
            "where is the scoop" scoop-place
            "where is the soil" soil-place
            "where is june" june-place
            "what happened to the cart" cart-result
            "what is the plan" gift-plan
            "what happened to the soil" spill-result}
  :village v))

(setv common
 #("steady the tray with safa"
   "where is the tray"
   "fit the tray across the cart with zaki"
   "where is the tray"
   "where is the soil"
   "test the little cart with safa"
   "where is the tray"
   "where is the soil"
   "where is the scoop"
   "ask zaki to fetch the scoop"
   "where is the scoop"
   "where is the soil"
   "guide the scoop with zaki"
   "where is the soil"
   "where is the scoop"
   "ask zaki to rest the scoop"
   "where is the scoop"
   "weigh the two ways with safa"))

(setv walkthroughs
 {"carry-end"
  (+ common #("plan to carry the gift with zaki"
              "where is the tray"
              "send the tray ahead with zaki"
              "where is the tray"
              "go to bell green"
              "show the plants to june"
              "finish the delivery with zaki"))
  "visit-end"
  (+ common #("plan to invite june with zaki"
              "go to bell green"
              "where is june"
              "invite june to pond walk"
              "where is june"
              "go to pond walk"
              "where is the tray"
              "lift the tray onto the stand with june"
              "where is the tray"
              "finish the visit with safa"))})

(setv optional-walkthroughs
 {"carry-end"
  (+ common #("ask safa about the gift"
              "ask safa about the spill"
              "ask safa about the cart"
              "ask zaki about the scoop"
              "ask zaki about rice"
              "plan to carry the gift with zaki"
              "where is the tray"
              "send the tray ahead with zaki"
              "where is the tray"
              "go to bell green"
              "ask june about little plants"
              "show the plants to june"
              "finish the delivery with zaki"))})

"From Stone Arch, a walk rehearsal between Dovecote and Eastgate."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tari (village.fact "tari-okoro")
      emmett (village.fact "emmett-reed")
      tari-home (village.one tari.id "home")
      emmett-home (village.one emmett.id "home")
      tari-keys (village.fact "tari-okoro-key-ring")
      mat (village.fact "dovecote-31-church-spinney-doormat")
      case (village.fact "emmett-reed-needle-case")
      notebook (village.fact "emmett-reed-notebook")
      tin (village.fact "emmett-reed-pocket-tin")
      keys (village.fact "emmett-reed-key-ring")
      dove (village.one tari-home.id "street")
      spinney (village.one emmett-home.id "street")
      arch (village.fact "stone-arch")
      avenue (village.fact "east-avenue")
      market (village.fact "market-walk")
      milk (village.fact "milk-row")
      gravel (village.fact "gravel-cross")
      card "walk-card"
      gap "stone-arch-gap"
      wall "avenue-wall"
      bend "market-bend"
      verge "milk-row-verge"
      corner "gravel-cross-corner")

(assert (in tari.id (emmett.targets "neighbor")))
(assert (= (village.initial-placement mat.id) #(emmett-home.id "floor")))
(assert (= "coir" (mat.attribute "base" "baseline")))
(for [[thing owner home slot] [[tari-keys tari tari-home "hook"] [case emmett emmett-home "shelf"]
                               [notebook emmett emmett-home "desk"] [tin emmett emmett-home "shelf"]
                               [keys emmett emmett-home "hook"]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(home.id slot)))
  (assert (thing.allowed? "shift" owner.id)))
(for [[street next-street] [[spinney dove] [dove arch] [arch avenue] [avenue market] [market milk]
                             [milk gravel] [gravel avenue]]]
  (assert (in next-street.id (street.targets "joins"))))
(assert (!= arch.district avenue.district))

(defn starting-point [world]
  (cond
    (= (.get world.positions card) wall)
      "Meet at East Avenue. Emmett will meet the group there and lead the short part after a rest."
    (= (.get world.positions card) gap)
      "Meet at Stone Arch. Emmett gives directions there and Tari can lead the full loop."
    True "Emmett and Tari are still trying the two starting points."))

(setv FromStoneArch
  (connected-story
    "From Stone Arch" tari-home.id
    "You are Tari Okoro. Emmett has offered to show a few neighbors where the road names change on the walk into Eastgate. It's the first clear morning in a week. He says he'd rather find a way to walk part of it with them than wave them off from his own step. He wants to know where he can catch his breath before the rest of the group arrives."
    "Rehearse both sides of the boundary and agree with Emmett where the walk should start."
    {"start-east" #("a-rest-on-east-avenue" "You hear Emmett give someone the name of the road while your back is still turned. He has already started.")
     "start-arch" #("a-start-at-stone-arch" "Emmett holds the card low where the shorter walkers can read it. You wait to see which way he points before taking the lead.")}
    #((Beat "locked-tari" "lock-up" tari-home.id
         "You take your key ring from the hook and lock number 29. You have time to go round once before the neighbors set off. If you draw a card for them, you want the turn to be plain enough to use in the rain."
         "Tari took her own keys and made time for a full rehearsal."
         :reveal #(#(tari-keys.id "pack")) :pattern "lock up ?thing")
      (Beat "planned-with-emmett" "draw-route" emmett.id
         "Emmett wipes both boots on his coir mat. He holds his notebook straight against the side of his needle case while he marks the two places where the road changes name. He puts the case back and slips the loose card into his pocket tin against the morning damp. “Take the whole tin. Mine's the shaky line up to the Arch. You tell me where you'd stop if you were holding a conversation.”"
         "Emmett drew a card from his notebook and lent his pocket tin to keep it dry."
         :after #("locked-tari") :reveal #(#(tin.id "pack") #(card tin.id)) :pattern "draw a route with ?thing")
      (Beat "checked-arch" "test-gap" gap
         "You stand inside the gap and speak at the volume you use at the kitchen table. A neighbor beside you would hear it. Across at the pavement edge you can hear the traffic and very little else. This would work for a short briefing if everyone stayed near the wall."
         "Inside the Stone Arch gap, a group can hear directions without standing on the kerb."
         :after #("planned-with-emmett") :carry #(tin.id) :pattern "try giving directions at ?thing")
      (Beat "checked-avenue" "cross-boundary" wall
         "The name changes as you come out of Stone Arch. At the top of East Avenue's rise, the wall is low enough to rest against and you can see who's coming round from Dovecote. If Emmett starts here, he can take the rise at his own pace before the others get there."
         "Tari crossed into Eastgate and found a resting point on East Avenue."
         :after #("checked-arch") :pattern "check the rest spot at ?thing")
      (Beat "checked-market" "test-bend" bend
         "The Market Walk pavement rises and bends. You can see the name on the sign from this side, but you'd lose sight of anyone several paces ahead. It would be easier for Emmett to point it out before a group moves on."
         "The bend on Market Walk is a clear place to name the turn, before the longer leg."
         :after #("checked-avenue") :pattern "follow the sign at ?thing")
      (Beat "checked-milk" "try-verge" verge
         "The pavement on Milk Row is level. At the grass verge there is room to pause without blocking a gate. Someone on a full round could take questions here while the people behind catch up."
         "Milk Row gives the longer round a level regrouping spot."
         :after #("checked-market") :pattern "try a pause at ?thing")
      (Beat "checked-gravel" "find-return" corner
         "Loose stones have spread from the verge across one edge of the pavement at Gravel Cross. The other side is clear. You add a line to the card for anyone carrying cups or watching the street signs instead of their feet, then close the tin and follow the corner back toward East Avenue."
         "Tari marked the clear pavement at Gravel Cross and finished the Eastgate loop."
         :after #("checked-milk") :pattern "find the clear way at ?thing")
      (Beat "emmett-ready" "agree-walk" emmett.id
         "You tell Emmett about the gap, the rise, and the wall. He turns his own key ring once around his finger and locks number 31 after checking his boots on the mat. “I can show them both names if I go ahead to East Avenue and sit before we start. If they're keen on the whole loop, meet me at the Arch, let me give the directions, and I'll send you round with them.”"
         "Emmett locked his own house and walked ahead to Stone Arch with both ways of joining open."
         :after #("checked-gravel") :carry #(tin.id)
         :reveal #(#(keys.id emmett.id) #(notebook.id emmett.id) #(emmett.id arch.id))
         :pattern "tell ?thing about the full round")
      (Beat "start-arch" "post-arch" gap
         "You mark Stone Arch clearly on the card and slip it into the clip inside the gap. Emmett reads out the two road names, pointing first back the way you came and then across to East Avenue. He takes his tin from you. “I'll stay until I've told the last of them where to turn. You take the group as far as Gravel Cross.”"
         "The card starts the full route at Stone Arch. Emmett holds the briefing there and Tari leads the loop."
         :after #("emmett-ready") :group "starting-point" :carry #(tin.id)
         :reveal #(#(card gap) #(tin.id emmett.id)) :pattern "start the long route at ?thing")
      (Beat "take-east" "walk-with-emmett" emmett.id
         "Emmett takes the short rise at his own pace ahead of you. At the low wall he rests both hands squarely on his knees. You call out about the bend. “Give us that in a minute,” he says, breathing carefully. A little later he waves you over to show him the line on the card."
         "Emmett crossed into Eastgate and rested before leading the shorter walk."
         :after #("emmett-ready") :group "starting-point" :reveal #(#(emmett.id avenue.id))
         :pattern "ask ?thing to walk ahead to east avenue")
      (Beat "start-east" "post-east" wall
         "You put the card where people can read it beside the wall and hand back the empty tin. Emmett opens his notebook to the first crooked line. “We've done that part,” he says, touching the page. “I'll show you Market Walk.” His finger stays on the line as the first neighbor comes up and waits for him to finish."
         "The walk meets at East Avenue after Emmett's rest. He leads the short part to Market Walk."
         :after #("take-east") :carry #(tin.id)
         :reveal #(#(card wall) #(tin.id emmett.id)) :pattern "start the short route at ?thing"))
    :rooms [tari-home.id emmett-home.id dove.id spinney.id arch.id avenue.id market.id milk.id gravel.id]
    :cast {emmett.id spinney.id}
    :props {tari-keys.id None mat.id None case.id None notebook.id None tin.id None keys.id None card None
            gap arch.id wall avenue.id bend market.id verge milk.id corner gravel.id}
    :local {card (Entity "item" "the route card" #("card") "A hand-drawn route with named turns and space for a meeting place.")
            gap (Entity "feature" "the Stone Arch gap" #("gap") "A hollow off the pavement with a clip on the wall.")
            wall (Entity "feature" "the low East Avenue wall" #("wall") "A place to lean before walking toward Market Walk.")
            bend (Entity "feature" "the Market Walk bend" #("bend") "The road sign is in easy view from this end of the curve.")
            verge (Entity "feature" "the Milk Row grass verge" #("verge") "A level place beside the pavement.")
            corner (Entity "feature" "the Gravel Cross corner" #("corner") "One edge of the paved corner is clear of loose stones.")}
    :aliases {emmett.id #("emmett")}
    :fixtures [tari-keys.id mat.id case.id notebook.id tin.id keys.id]
    :closed [emmett-home.id]
    :open-holders {gap "on" wall "on"}
    :answers {"where does the walk start" starting-point
              "where is emmett now" (fn [world] (at-item world emmett.id))
              "where is the card" (fn [world] (at-item world card))
              "who has the tin" (fn [world] (at-item world tin.id))
              "where is the needle case" (fn [world] (at-item world case.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FromStoneArch
    {"start-arch" [["Where does the walk start?" "Meet at Stone Arch"]
                   ["Where is Emmett now?" "at Stone Arch"]
                   ["Where is the card?" "on the Stone Arch gap"]
                   ["Who has the tin?" "Emmett Reed has"]
                   ["Where is the needle case?" "at 31 Church Spinney"]]
     "start-east" [["Where does the walk start?" "Meet at East Avenue"]
                   ["Where is Emmett now?" "at East Avenue"]
                   ["Where is the card?" "on the low East Avenue wall"]
                   ["Who has the tin?" "Emmett Reed has"]
                   ["Where is the needle case?" "at 31 Church Spinney"]]}))

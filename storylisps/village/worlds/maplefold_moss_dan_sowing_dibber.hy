"A seed rolls while a borrowed tool is due back."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      dibber (v.fact "moss-dan-sowing-dibber")
      moss (v.fact "moss-dan")
      tom (v.fact "tom-soto")
      road (v.fact "red-sill")
      home (v.fact "maplefold-23-red-sill"))

(assert (and (= (dibber.attribute "base") "wood")
             (= (dibber.attribute "care") "wipe")))
(assert (and (= (dibber.one "owner") moss.id)
             (dibber.allowed? "lend" moss.id)
             (dibber.allowed? "shift" moss.id)))
(assert (= (get moss.fields "pronouns") "they"))
(assert (and (= (get tom.fields "pronouns") "he")
             (in tom.id (moss.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (in "maple-drive" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("moss-dan-sowing-dibber" "moss-dan" "tom-soto"
                     "red-sill" "maplefold-23-red-sill")
      tray "sowing-pause-tray"
      bed "sowing-pause-bed"
      seed "sowing-pause-seed"
      stick "sowing-pause-stick"
      stick-mark "sowing-pause-stick-mark"
      dibber-mark "sowing-pause-dibber-mark")

(defn dibber-place [w]
  (at-item w dibber.id))

(defn seed-place [w]
  (at-item w seed))

(defn loan-state [w]
  (cond
    (.get w.story "hand-back")
      "Tom returned the dibber to Moss. They hold it."
    (.get w.story "set-aside")
      "Moss agreed to one more hole, then set the dibber on the tray."
    (.get w.story "extend-loan")
      "Moss agreed that Tom can use the dibber for one more hole. Tom still has it."
    (.get w.story "choose-return")
      "Tom chose to return the dibber. He still has it until he hands it back."
    (.get w.story "choose-ask")
      "Tom chose to ask for more time. Moss has not answered yet."
    True
      "Tom borrowed the dibber from Moss. They have asked for it back now."))

(defn mark-state [w]
  (cond
    (.get w.story "stick-hole")
      "A small stick mark is visible in the soil."
    (.get w.story "dibber-hole")
      "A round dibber mark is visible in the soil."
    True
      "There is no new mark in the soil yet."))

(defn seed-history [w]
  (cond
    (or (.get w.story "stick-plant") (.get w.story "dibber-plant"))
      "The seed rolled off the tray, was recovered, and is now in the new mark."
    (.get w.story "recover-seed")
      "The seed rolled off the tray. You recovered it and set it back on the tray."
    (.get w.story "spill-seed")
      "The seed rolled off the tray onto the paving."
    True
      "The seed is on the tray, close to its edge."))

(setv story-type
  (connected-story
    "The Seed at the Edge"
    road.id
    "Tom is pressing Moss's red dibber into a little bed of soil when the tray beside him tips. One seed starts toward the edge. Moss has come along Red Sill and asked for their dibber back; Tom borrowed it, but he still has one seed to plant. ‘Wait,’ he says. ‘I nearly had it.’"
    "Save the seed, then help Tom return the dibber or ask Moss for a little more time."
    {"return-end" #("returned-and-planted" "Moss has the dibber; the seed rests in a stick mark.")
     "extend-end" #("extended-and-planted" "The seed rests in a dibber mark, and the dibber is on the tray.")}

    #((Beat "spill-seed" "steady-tray" tom.id
       "You catch the tray, but not quite in time. The seed rolls over its lip and clicks onto the paving. Tom lifts the dibber out of the soil so he can see where the seed went. ‘I thought the tray was level,’ he says. Moss points to the little brown dot beside his boot."
       "The seed rolled from the tray onto the paving."
       :reveal #(#(seed road.id))
       :pattern "steady the tray with ?thing")

      (Beat "hear-loan" "hear-loan" moss.id
       "Moss crouches beside the tray. ‘I lent Tom my dibber for his planting. I need it back now for a job of my own.’ Their voice is low, but Tom hears. He looks from the seed to the red wooden handle. ‘I still have that one to do,’ he says. ‘I should have asked before trying to hurry.’"
       "Moss asked Tom to return their dibber."
       :after #("spill-seed")
       :pattern "hear about the loan from ?thing")

      (Beat "recover-seed" "recover-seed" seed
       "You pick up the seed from the paving and set it in the middle of the tray. A little grit comes with it; you brush that aside. Tom lets out a breath. ‘I was looking for a much bigger thing,’ he says. Moss steadies the tray with one hand while you move yours away."
       "You recovered the seed and put it on the tray."
       :after #("hear-loan")
       :reveal #(#(seed tray))
       :pattern "rescue ?thing to the tray")

      (Beat "check-gap" "check-gap" tom.id
       "Tom points to the last clear space in the little bed. His first hole is close to the next one; the new seed needs a space of its own. He had aimed beside the first mark, but the tipped tray made him stop before he pressed. ‘A good stop, then,’ he says, with a small laugh."
       "Tom found a clear space for the last seed."
       :after #("recover-seed")
       :pattern "check the gap with ?thing")

      (Beat "compare-plans" "compare-plans" moss.id
       "Moss looks at the short stick on the tray. ‘You could give my dibber back and use that for the last hole.’ Tom turns the stick with a finger. ‘Or I could ask you for one more hole with the dibber.’ Moss nods. ‘Ask, or return it. Either way, let us know which you want.’"
       "Moss and Tom offered two ways to make the last hole."
       :after #("check-gap")
       :pattern "compare the plans with ?thing")

      (Beat "choose-return" "choose-return" tom.id
       "‘I'll give it back now,’ Tom says. He wants Moss to have their tool when they asked for it, even if the stick takes a little more work. Moss holds out a hand, but Tom pauses to make sure the tray is steady. The dibber is still in his hand; he has not returned it yet."
       "Tom chose to return the dibber before making the last hole."
       :after #("compare-plans") :group "sowing-choice"
       :pattern "choose the return with ?thing")

      (Beat "hand-back" "hand-back" tom.id
       "Tom passes the dibber to Moss. They wipe the soil from its round end with their sleeve and hold it by the firm grip. ‘Thank you,’ they say. Tom reaches toward the tray, then stops short of the stick. He looks at the clear space in the bed as if it has suddenly become much larger."
       "Tom returned the dibber; Moss wiped and holds it."
       :after #("choose-return")
       :reveal #(#(dibber.id moss.id))
       :pattern "return the dibber with ?thing")

      (Beat "stick-hole" "stick-hole" tom.id
       "At your suggestion Tom picks up the short stick and presses its end into the clear space. The soil gives a little, then holds. He turns the stick once and lifts it. The new mark is small and uneven, but there is room for the seed. ‘Not as neat,’ he says, ‘but I can see it.’"
       "Tom made a small mark with the stick."
       :after #("hand-back")
       :reveal #(#(stick tom.id) #(stick-mark bed))
       :pattern "try the stick with ?thing")

      (Beat "stick-plant" "plant-with-stick" seed
       "You lift the seed from the tray and set it in the stick mark. Tom bends close to check that it has not caught on the side. ‘There it is,’ he says. Moss holds the dibber clear of the bed while Tom keeps the stick in his hand. The seed remains visible in the little mark."
       "You set the seed in the stick mark."
       :after #("stick-hole")
       :reveal #(#(seed bed))
       :pattern "set ?thing in the stick mark")

      (Beat "return-end" "finish-return" moss.id
       "Moss looks at the small mark and smiles. ‘That will do for now.’ Tom holds the stick up beside their red dibber; the ends are not much alike. ‘I thought I needed the same tool for every hole,’ he says. Moss keeps the dibber in their hand, ready for their own job, while the seed rests in the soil."
       "Moss holds the returned dibber and the seed is in the stick mark."
       :after #("stick-plant")
       :pattern "finish the return with ?thing")

      (Beat "choose-ask" "choose-ask" tom.id
       "Tom studies the clear patch, then looks at Moss. ‘I'd like to use the dibber once more. The stick might work, but I know how this end goes into the soil.’ He has not made another hole or received more time. Moss waits for him to put the question to them rather than simply carry on."
       "Tom chose to ask Moss for one more hole."
       :after #("compare-plans") :group "sowing-choice"
       :pattern "choose to ask with ?thing")

      (Beat "extend-loan" "extend-loan" moss.id
       "Tom asks, ‘Could I use it for just one more hole?’ Moss considers the bed and the seed on the tray. ‘Yes, one more. Then please give it to me.’ Tom thanks them and keeps the dibber in his hand. The agreement has changed, but neither the seed nor the tool has moved."
       "Moss agreed to one more hole before the dibber is returned."
       :after #("choose-ask")
       :pattern "request one more hole from ?thing")

      (Beat "dibber-hole" "make-dibber-hole" tom.id
       "You point to the clear space Tom found. He presses the round end of the dibber into it, lifts it straight out, and shows Moss the little round mark. The red handle is still in his hand. ‘There,’ he says. ‘I was in a hurry and almost lost the seed before I made that.’"
       "Tom made a round mark with the borrowed dibber."
       :after #("extend-loan")
       :reveal #(#(dibber-mark bed))
       :pattern "mark the soil with ?thing")

      (Beat "dibber-plant" "plant-with-dibber" seed
       "You lift the seed from the tray and set it in the round mark. Tom watches it settle at the bottom. Moss leans in too, then steps back to leave the bed clear. ‘One seed, one hole,’ Tom says, pleased. The seed remains visible; he has not covered it with soil."
       "You set the seed in the dibber mark."
       :after #("dibber-hole")
       :reveal #(#(seed bed))
       :pattern "set ?thing in the dibber mark")

      (Beat "set-aside" "set-aside" moss.id
       "Tom offers the dibber back. Moss takes it, wipes its round end on their sleeve, and sets it on the tray beside the stick. ‘I'll take it when I go,’ they say. Tom moves his hand away so they can see the red handle. The seed stays in the bed; the tool is no longer in his hand."
       "Moss took the dibber back and placed it on the tray."
       :after #("dibber-plant")
       :reveal #(#(dibber.id tray))
       :pattern "settle the dibber with ?thing")

      (Beat "extend-end" "finish-extension" tom.id
       "Tom looks at the round mark and then at Moss. ‘Asking was quicker than trying to hide that I needed another minute.’ Moss gives him a quick smile. The dibber lies on the tray where they placed it, and the seed rests in the mark. Tom leaves the tray steady for Moss to pick up their tool."
       "The seed is in the dibber mark and Moss's tool is on the tray."
       :after #("set-aside")
       :pattern "finish the extra hole with ?thing")

      (Beat "talk-spacing" "talk-spacing" tom.id
       "Tom holds a finger over the bed without touching it. ‘I nearly aimed too close to the first hole. I was watching the dibber, not the space beside it.’ He gives a bright, rather shy laugh. ‘You saw me stop and look again. That's the bit I want to remember next time.’"
       "Tom described his earlier mistake with the spacing."
       :after #("check-gap")
       :pattern "ask ?thing about the spacing")

      (Beat "talk-wood" "talk-wood" moss.id
       "Moss describes the dibber's plain wooden end and its red handle. ‘I like the round end for this work,’ they say. ‘And I wipe the soil off before I put it away.’ They point out the short stick as a different shape. ‘It can make a mark too. It doesn't have to look just like mine.’"
       "Moss described the dibber and the stick."
       :after #("compare-plans")
       :pattern "ask ?thing about the wood"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {moss.id road.id tom.id road.id}
    :props {dibber.id tom.id
            tray road.id bed road.id seed tray stick tray
            stick-mark None dibber-mark None}
    :local {tray (Entity "feature" "the seed tray" #("tray")
                   "A small tray with a low lip.")
            bed (Entity "feature" "the seed bed" #("bed" "soil")
                  "A little bed of loose soil beside the paving.")
            seed (Entity "feature" "the seed" #("seed")
                   "One small brown seed.")
            stick (Entity "feature" "the short stick" #("stick")
                    "A short stick with an uneven end.")
            stick-mark (Entity "feature" "the stick mark" #("stick mark")
                         "A small uneven mark in the soil.")
            dibber-mark (Entity "feature" "the dibber mark" #("dibber mark")
                          "A small round mark in the soil.")}
    :fixtures [dibber.id tray bed seed stick stick-mark dibber-mark]
    :open-holders {tray "on" bed "in"}
    :aliases {moss.id #("moss") tom.id #("tom") dibber.id #("dibber")}
    :answers {"where is the dibber" dibber-place
              "where is the seed" seed-place
              "what is the loan agreement" loan-state
              "what mark is in the soil" mark-state
              "what happened to the seed" seed-history}
    :village v))

(setv common #("steady the tray with tom"
               "hear about the loan from moss"
               "rescue seed to the tray"
               "check the gap with tom"
               "compare the plans with moss"))

(setv return-route #("choose the return with tom"
                     "return the dibber with tom"
                     "try the stick with tom"
                     "set seed in the stick mark"
                     "finish the return with moss")
      extend-route #("choose to ask with tom"
                     "request one more hole from moss"
                     "mark the soil with tom"
                     "set seed in the dibber mark"
                     "settle the dibber with moss"
                     "finish the extra hole with tom"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "extend-end" (+ common extend-route)})

(setv optional-walkthroughs
  {"return-end" (+ common
                   #("ask tom about the spacing" "ask moss about the wood")
                   return-route)
   "extend-end" (+ common
                   #("ask tom about the spacing" "ask moss about the wood")
                   extend-route)})

"Two parcels and a folded slip on Wren Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "alderbank-25-wren-lane")
      street (v.fact "wren-lane")
      ada (v.fact "ada-firth")
      jules (v.fact "jules-penn")
      store (v.fact "alder-boat-store")
      tray "wren-rush-tray"
      mat "wren-rush-mat"
      path-tray "wren-rush-path-tray"
      boat-box "wren-rush-boat-box"
      ground "wren-rush-ground"
      slip "wren-rush-slip"
      seeds "wren-rush-seed-packet"
      bolts "wren-rush-bolt-pouch")

(assert (= (get home.fields "access") "family"))
(assert (and (= (home.one "street") street.id)
             (in ada.id (home.targets "residents"))))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get jules.fields "pronouns") "he")))
(assert (and (= (get store.fields "access") "staff")
             (store.allowed? "manage" jules.id)))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("alderbank-25-wren-lane" "wren-lane" "ada-firth"
                     "jules-penn" "alder-boat-store"))

(defn seed-place [w]
  (at-item w seeds))

(defn bolt-place [w]
  (at-item w bolts))

(defn slip-state [w]
  (cond
    (and (in "read-slip" w.story) (in "fold-slip" w.story))
      "You read the slip before Jules folded it. The blue line meant seeds, and the dot meant the bolt set. Jules has the folded slip now."
    (in "read-slip" w.story)
      "You read the slip: the blue line means seeds, and the dot means the bolt set. It is still face up on the tray."
    (in "fold-slip" w.story)
      "Jules folded the slip before you read it. He has it now, and you cannot see the marks."
    (in "catch-slip" w.story)
      "The slip is face up on the tray. You can read its marks before it is folded."
    True
      "Ada has the slip. A corner is moving in the air, but you cannot read it from here."))

(defn choice-state [w]
  (cond
    (in "seed-end" w.story)
      "You chose the seeds first. The bell has rung; the bolt pouch is still waiting on the tray."
    (in "bolt-end" w.story)
      "You chose the bolt set first. The bell has rung; the seed packet is still waiting on the tray."
    (in "choose-seeds" w.story)
      "You chose the seed packet first. The bolt pouch must wait."
    (in "choose-bolts" w.story)
      "You chose the bolt pouch first. The seed packet must wait."
    (in "discuss-time" w.story)
      "There is time to get one parcel to its place before the bell. You have not chosen which."
    True
      "No order has been chosen."))

(defn mistake-state [w]
  (cond
    (in "sort-parcels" w.story)
      "Jules thought the seed packet was his bolt pouch and slid it off the tray. You have returned it to the tray."
    (in "jules-mistake" w.story)
      "Jules thought the seed packet was his bolt pouch. It fell onto the clear patch beside the tray."
    True
      "Jules has not slid either parcel off the tray."))

(setv story-type
  (connected-story
    "Ada and Jules Against the Bell"
    street.id
    "A slip of paper snaps in the air outside 25 Wren Lane. Ada catches one corner, but the other is already pulling away. On a low tray beside her are a seed packet and a small bolt pouch. Jules comes up the lane with an empty box for the boat store. A bell will ring before either of them leaves, and both parcels need to be set out by then."
    "Help Ada and Jules decide which parcel reaches its place before the bell."
    {"seed-end" #("seeds-first"
                  "The seed packet is at Ada's front path. The bolt pouch is still on the low tray when the bell rings.")
     "bolt-end" #("bolts-first"
                  "The bolt pouch is outside the boat store. The seed packet is still on the low tray when the bell rings.")}
    #(
      (Beat "catch-slip" "catch-slip" ada.id
        "You catch the loose corner before the slip can fly into the lane. Ada laughs, bright and a little out of breath. ‘That was close. I wrote the marks for the two parcels on there.’ Together you lay it face up on the low tray. Jules sets his empty box down farther along the lane and comes back to see what you have saved."
        "The slip is face up on the tray."
        :reveal #(#(slip tray))
        :pattern "catch the slip with ?thing")

      (Beat "read-slip" "read-slip" slip
        "The blue pencil line means the seed packet; the little dot means the bolt pouch. The marks are close together, and a fold across the paper almost joins them. Ada says she made the slip in a hurry, before putting the two parcels on the tray. Jules leans in to see, but his hand shades the dot. You tell him what you found."
        "You read the two marks while the slip was open."
        :after #("catch-slip")
        :pattern "read the marks on ?thing")

      (Beat "fold-slip" "fold-slip" jules.id
        "Jules folds the slip into a small square and slips it into his pocket before another breath of air can catch it. ‘I thought it would stay flat,’ he says softly. ‘It nearly went all the way down the lane.’ The writing is hidden inside the fold. Ada keeps a hand near the parcels, but neither one has moved yet."
        "Jules folded the slip and has it in his pocket."
        :after #("catch-slip")
        :reveal #(#(slip jules.id))
        :pattern "save the slip with ?thing")

      (Beat "jules-mistake" "jules-mistake" jules.id
        "Jules reaches for the parcel he thinks holds the bolt set. ‘This one, isn't it?’ He slides the seed packet toward himself, catches its edge on the tray and sends it onto the paving. Ada bends to see the blue line on its side. ‘That's mine,’ she says. Jules looks at the packet, then at the pouch. ‘Oh. I was wrong.’"
        "Jules thought the seed packet was the pouch and it fell."
        :after #("fold-slip")
        :reveal #(#(seeds ground))
        :pattern "watch the parcels with ?thing")

      (Beat "sort-parcels" "sort-parcels" ada.id
        "You lift the seed packet from the clear patch and put it back on the tray beside the pouch. The packet is still closed. Ada points out its blue line; Jules turns the pouch so its dot faces up. ‘I can tell them apart now,’ he says. Ada gives him a quick smile. ‘Good. We still have to decide where to start.’"
        "The seed packet is back beside the bolt pouch."
        :after #("jules-mistake")
        :reveal #(#(seeds tray))
        :pattern "sort the parcels with ?thing")

      (Beat "discuss-time" "discuss-time" jules.id
        "Jules listens for the bell, then looks down the lane. His bolt pouch needs to be in the box outside the boat store before he goes in. Ada wants her seed packet in the tray by her front path before she leaves in the other direction. There is time to set out one, not both, before the bell. They ask you to choose which goes first."
        "Ada and Jules need one order for the two errands."
        :after #("sort-parcels")
        :pattern "weigh the time with ?thing")

      (Beat "choose-seeds" "choose-seeds" ada.id
        "‘The seeds first,’ you say. Ada nods toward the front path at 25. ‘I can collect them on my way out, if they're in the little tray there.’ Jules looks at the bolt pouch, then moves his hand away from it. ‘Mine can wait here. I'll have to come back for it after the bell.’ Both parcels remain on the low tray."
        "You chose the seed packet first; neither parcel has moved."
        :after #("discuss-time")
        :group "parcel-order"
        :pattern "choose the seeds with ?thing")

      (Beat "stage-seeds" "stage-seeds" ada.id
        "You slide the seed packet from the low tray onto the mat at its near side. Ada steadies the mat with her boot so it does not follow the packet. The blue line is facing up, and the closed edge is clear of the paving. ‘That's the one,’ she says. The bolt pouch stays on the tray, its dot turned toward Jules."
        "You moved the seed packet onto the near mat."
        :after #("choose-seeds")
        :reveal #(#(seeds mat))
        :pattern "slide the seed packet with ?thing")

      (Beat "deliver-seeds" "deliver-seeds" ada.id
        "You carry the seed packet along the public lane and set it in the small tray at the edge of Ada's front path. The tray keeps it above the paving. Ada follows and checks the blue line without opening the packet. ‘There. I can see it when I come out,’ she says. You both return to Jules and the low tray."
        "The seed packet is in the tray by Ada's front path."
        :after #("stage-seeds")
        :reveal #(#(seeds path-tray))
        :pattern "deliver the seed packet with ?thing")

      (Beat "defer-bolts" "defer-bolts" jules.id
        "Jules touches the dot on his pouch but leaves it on the low tray. ‘I wanted that in the box before I went in,’ he says. ‘Now I'll come back for it instead.’ He turns the empty boat box so its open side is easy to see from the lane. Ada says she can wait beside the pouch until he returns."
        "Jules plans to return for the pouch after the bell."
        :after #("deliver-seeds")
        :pattern "plan the later bolts with ?thing")

      (Beat "seed-end" "seed-end" ada.id
        "The bell rings while Ada stands beside the low tray. She looks along the lane to the small tray by her front path; the blue packet is there. Jules hears the bell too and gives the pouch a last look before heading toward the boat store. ‘Don't let me forget that dot,’ he says. Ada taps the tray beside it."
        "The bell rang with the seeds set out and the bolt set waiting."
        :after #("defer-bolts")
        :pattern "hear the bell with ?thing")

      (Beat "choose-bolts" "choose-bolts" jules.id
        "‘The bolt set first,’ you say. Jules nods toward the box outside the boat store. ‘I can carry it in when I go.’ Ada glances toward her front path. ‘Then my seeds can stay here until I come back. I'll have to make another trip.’ She keeps her hand off the packet. Both parcels are still on the low tray."
        "You chose the bolt pouch first; neither parcel has moved."
        :after #("discuss-time")
        :group "parcel-order"
        :pattern "choose the bolts with ?thing")

      (Beat "stage-bolts" "stage-bolts" jules.id
        "You slide the bolt pouch from the low tray onto the mat at its near side. Something inside gives a small metal clink. Jules steadies the mat with his boot and points to the dot. ‘That one really is mine.’ The seed packet stays on the tray. Ada turns its blue line upward so she can find it again."
        "You moved the bolt pouch onto the near mat."
        :after #("choose-bolts")
        :reveal #(#(bolts mat))
        :pattern "slide the bolt pouch with ?thing")

      (Beat "deliver-bolts" "deliver-bolts" jules.id
        "You carry the bolt pouch along the public lane and lower it into Jules's open box outside the boat store. The metal gives another little clink against the bottom. Jules looks in and sees the dot. ‘Now I can take the box in with me,’ he says. You leave the pouch in the box and return with him to Ada."
        "The bolt pouch is in the box outside the boat store."
        :after #("stage-bolts")
        :reveal #(#(bolts boat-box))
        :pattern "deliver the bolt pouch with ?thing")

      (Beat "defer-seeds" "defer-seeds" ada.id
        "Ada touches the blue line on her packet but leaves it on the low tray. ‘I wanted it by my path before I went,’ she says. ‘I'll come back for it instead.’ She turns the small path tray so its open side is easy to see from the lane. Jules says he can wait beside the packet until she returns."
        "Ada plans to return for the seed packet after the bell."
        :after #("deliver-bolts")
        :pattern "plan the later seeds with ?thing")

      (Beat "bolt-end" "bolt-end" jules.id
        "The bell rings while Jules stands beside the low tray. He looks along the lane to his box outside the boat store; the pouch is inside. Ada hears the bell too and gives the seed packet a last look before heading toward her front path. ‘Don't let me forget that blue line,’ she says. Jules taps the tray beside it."
        "The bell rang with the bolt set set out and the seeds waiting."
        :after #("defer-seeds")
        :pattern "count the bell with ?thing")

      (Beat "ask-seeds" "ask-seeds" ada.id
        "‘I have been saving those seeds for a patch that gets the afternoon sun,’ Ada says. ‘I don't want to open the packet here and let them blow about.’ She holds her fingers a little way apart to show how small they are. ‘The blue line is only my mark on the outside. It doesn't say what's growing yet.’"
        "Ada explained why she wants the seed packet closed."
        :after #("sort-parcels")
        :pattern "ask ?thing about the seeds")

      (Beat "ask-bolts" "ask-bolts" jules.id
        "Jules makes a circle with his thumb and finger. ‘They're small fastenings for a job at the boat store. The bolt pouch keeps them together until I'm ready to use them.’ He speaks so softly that Ada asks him to repeat the last bit. He does, and adds, ‘I don't want to hear them all rolling down the lane.’"
        "Jules explained why the bolt set is in a pouch."
        :after #("sort-parcels")
        :pattern "ask ?thing about the bolts")

      (Beat "ask-fall" "ask-fall" ada.id
        "Ada points to the clear patch beside the tray. ‘I saw the packet catch on the edge. Jules meant to move his pouch, but he had the wrong parcel.’ She rubs a finger along the edge of the tray. ‘It didn't open when it fell. I could see the blue line when I bent down, though Jules couldn't from where he stood.’"
        "Ada described what she saw when the packet fell."
        :after #("sort-parcels")
        :pattern "ask ?thing about the fall")

      (Beat "test-mat" "test-mat" mat
        "You press a corner of the mat and let it go. It curls up a little, then settles flat again. Jules puts his boot beside it and shows how he can hold it still while a parcel is moved across. ‘That'll do,’ he says. Ada tries the other side with her boot and finds there is room for her to help too."
        "You tested the mat without moving either parcel."
        :after #("sort-parcels")
        :pattern "test the edge of ?thing")

      (Beat "ask-fold" "ask-fold" jules.id
        "Jules takes a breath. ‘I folded the slip because I thought it would blow away. I didn't think about the writing being inside.’ He pats his pocket but does not bring the paper out. ‘Next time I can hold it flat until we've all had a look.’ Ada says the marks were close together even when the slip was open."
        "Jules explained why he folded the slip."
        :after #("fold-slip")
        :pattern "ask ?thing about the fold")
      )
    :rooms [street.id home.id store.id]
    :closed [home.id store.id]
    :cast {ada.id street.id jules.id street.id}
    :props {tray street.id
            mat street.id
            path-tray street.id
            boat-box street.id
            ground street.id
            slip ada.id
            seeds tray
            bolts tray}
    :local {
      tray (Entity "feature" "the low tray" #("low tray" "tray")
             "A low tray beside the lane, with room for two small parcels.")
      mat (Entity "feature" "the near mat" #("near mat" "mat")
            "A small mat at the near side of the low tray.")
      path-tray (Entity "feature" "the path tray" #("path tray")
                  "A small tray at the public edge of the front path to 25 Wren Lane.")
      boat-box (Entity "feature" "the boat box" #("boat box" "box")
                 "An open box outside the boat store, set out by Jules.")
      ground (Entity "feature" "the clear patch" #("clear patch" "patch")
               "A clear patch of paving beside the low tray.")
      slip (Entity "feature" "the marked slip" #("marked slip" "slip")
             "The blue line means seeds; the dot means the bolt set.")
      seeds (Entity "feature" "the seed packet" #("seed packet" "seeds")
              "A closed packet with a blue line on its side.")
      bolts (Entity "feature" "the bolt pouch" #("bolt pouch" "pouch")
              "A small closed pouch with a dot on its side.")}
    :fixtures [tray mat path-tray boat-box ground slip seeds bolts]
    :open-holders {tray "on" mat "on" path-tray "in" boat-box "in" ground "on"}
    :aliases {ada.id #("ada") jules.id #("jules")}
    :answers {
      "where is the seed packet" seed-place
      "where is the bolt pouch" bolt-place
      "what is on the slip" slip-state
      "which parcel goes first" choice-state
      "what happened to the seed packet" mistake-state}
    :village v))

(setv common
  #("catch the slip with ada"
    "where is the seed packet"
    "save the slip with jules"
    "watch the parcels with jules"
    "where is the seed packet"
    "sort the parcels with ada"
    "where is the seed packet"
    "weigh the time with jules"))

(setv walkthroughs
  {"seed-end"
    (+ common
      #("choose the seeds with ada"
        "where is the seed packet"
        "slide the seed packet with ada"
        "where is the seed packet"
        "deliver the seed packet with ada"
        "where is the seed packet"
        "plan the later bolts with jules"
        "hear the bell with ada"))
   "bolt-end"
    (+ common
      #("choose the bolts with jules"
        "where is the bolt pouch"
        "slide the bolt pouch with jules"
        "where is the bolt pouch"
        "deliver the bolt pouch with jules"
        "where is the bolt pouch"
        "plan the later seeds with ada"
        "count the bell with jules"))})

(setv optional-common
  #("catch the slip with ada"
    "what is on the slip"
    "read the marks on slip"
    "what is on the slip"
    "save the slip with jules"
    "what is on the slip"
    "ask jules about the fold"
    "watch the parcels with jules"
    "what happened to the seed packet"
    "sort the parcels with ada"
    "test the edge of mat"
    "weigh the time with jules"
    "which parcel goes first"))

(setv optional-walkthroughs
  {"seed-end"
    (+ optional-common
      #("choose the seeds with ada"
        "slide the seed packet with ada"
        "ask jules about the bolts"
        "deliver the seed packet with ada"
        "ask ada about the fall"
        "ask ada about the seeds"
        "plan the later bolts with jules"
        "hear the bell with ada"))
   "bolt-end"
    (+ optional-common
      #("choose the bolts with jules"
        "slide the bolt pouch with jules"
        "ask ada about the seeds"
        "deliver the bolt pouch with jules"
        "ask ada about the fall"
        "ask jules about the bolts"
        "plan the later seeds with ada"
        "count the bell with jules"))})

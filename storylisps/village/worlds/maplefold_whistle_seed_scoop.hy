"Whistle's Wide Tray."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "maplefold-whistle-seed-scoop")
      moss (v.fact "moss-dan")
      rin (v.fact "rin-dan")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-23-red-sill")
      road (v.fact "red-sill")
      row (v.fact "acorn-row")
      tray "whistle-gift-tray"
      patch "whistle-gift-patch"
      stand "whistle-gift-stand"
      mat "whistle-gift-mat"
      cord "whistle-gift-cord"
      loops "whistle-gift-loops"
      paper "whistle-gift-paper"
      seeds "whistle-gift-seeds")

(assert (and (= (scoop.one "owner") moss.id)
             (scoop.allowed? "shift" moss.id)
             (scoop.allowed? "take" moss.id)))
(assert (and (= (scoop.attribute "base") "tin")
             (= (get scoop.fields "portable") True)))
(assert (and (= (get moss.fields "pronouns") "they")
             (= (get rin.fields "pronouns") "they")
             (= (get tom.fields "pronouns") "he")))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in row.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("maplefold-whistle-seed-scoop" "moss-dan" "rin-dan"
                     "tom-soto" "maplefold-23-red-sill" "red-sill" "acorn-row"))

(defn tray-place [w]
  (at-item w tray))

(defn scoop-place [w]
  (at-item w scoop.id))

(defn trial-state [w]
  (cond
    (in "trial" w.story)
      "The narrow cord slipped off when Tom and the visitor tried it around the tray. The tray reached the stand; the cord didn't hold it."
    (in "predict" w.story)
      "The visitor predicted that the cord would hold the tray. Nobody has tried it yet."
    True
      "The cord and tray are ready for a try. No prediction has been made yet."))

(defn route-state [w]
  (cond
    (in "door-end" w.story)
      "Rin chose the doorstep. The tray has reached the mat outside, with the loops on it."
    (in "slide" w.story)
      "Rin chose the doorstep, and the tray is on the mat outside."
    (in "choose-door" w.story)
      "Rin chose to move the tray to the doorstep. That choice didn't move it."
    (in "stay-end" w.story)
      "Rin chose the stand. The tray is there with the scoop and a few seeds on it."
    (in "fetch-scoop" w.story)
      "Rin chose the stand. Moss brought the scoop out to the tray."
    (in "choose-stay" w.story)
      "Rin chose the stand. Moss hasn't brought the scoop out yet."
    True
      "Rin hasn't chosen where the tray will be used."))

(defn travel-state [w]
  (cond
    (in "back" w.story)
      "Tom went to Acorn Row for the loops and came back to Red Sill."
    (in "send-tom" w.story)
      "Tom has gone to Acorn Row for the loops; he hasn't come back yet."
    (in "fetch-scoop" w.story)
      "Moss went inside for their scoop and came back to the tray."
    (in "choose-stay" w.story)
      "Moss plans to go inside for their scoop; they haven't fetched it yet."
    (in "choose-door" w.story)
      "Tom has offered to fetch his loops, but hasn't set off."
    True
      "Nobody has set off for the loops or the scoop."))

(defn gift-state [w]
  (cond
    (in "try-seed" w.story)
      "Rin gave Moss a few seeds. Moss used the scoop to tip them onto the paper in the tray."
    (in "paper" w.story)
      "Rin's paper is in the tray, ready for a few seeds."
    (in "fetch-scoop" w.story)
      "The scoop is in the tray. Rin hasn't spread the paper there yet."
    (in "slide" w.story)
      "The tray is on the doorstep mat, with the carrying loops resting on it."
    (in "trial" w.story)
      "The tray is on the stand. The narrow cord slipped off during the try."
    True
      "The wide tray is on the clear patch, beside the narrow cord."))

(setv story-type
  (connected-story
    "Whistle's Wide Tray"
    road.id
    "A wooden tray gives a sudden clatter on Red Sill. Rin catches one edge before it can tip, but the blue paper tucked inside flies into their hand. ‘It was meant to be a surprise for Whistle,’ they say. Tom holds a short cord and looks at the wide tray. Moss stands beside them with a smile at the gift, wondering how it will reach the doorstep."
    "Help Rin try the cord, then find a place where Whistle's new tray can be used."
    {"door-end" #("tray-at-door" "The wide tray waits outside the home, with the loops on its rim.")
     "stay-end" #("scoop-at-tray" "The tray stays on the stand, with Moss's scoop and a few seeds inside.")}

    #((Beat "greet" "hear-surprise" rin.id
       "Rin holds up the folded blue paper. ‘The tray is for Whistle's seed,’ they say. ‘Tom helped me make it wide, so the little bits won't all fall on the floor.’ Tom gives the tray a pleased tap, then looks at its long sides. Moss says, ‘Whistle may like that. I didn't know you two were making anything.’"
       "Rin showed Moss the planned gift."
       :pattern "hear the surprise from ?thing")

      (Beat "predict" "predict-cord" tom.id
       "Tom stretches the narrow cord between his hands. ‘I thought this would go around it, and then I could carry the tray to the door.’ You predict that the cord will hold when he lifts. Tom grins. ‘Good. You take one side and I'll take the other. We'll know more when we try it than we do from here.’"
       "The visitor predicted that the cord would hold."
       :after #("greet") :pattern "predict the cord with ?thing")

      (Beat "trial" "try-cord" tom.id
       "You and Tom lift the tray onto the low stand and draw the cord around it. The cord reaches the far edge, slips up, and falls with a soft tap. The tray stays on the stand. ‘I was wrong about the length,’ Tom says. He picks up an end but doesn't try to lift the tray by it again."
       "The tray reached the stand; the narrow cord slipped off."
       :after #("predict")
       :reveal #(#(tray stand) #(cord stand))
       :pattern "try the cord with ?thing")

      (Beat "edge" "trace-edge" rin.id
       "Rin runs a finger along the tray's long rim. ‘It has to go all the way round, not just across,’ they say. The cord is much shorter than the path their finger follows. Tom laughs at himself. ‘I measured the short way with my hands. That was a very tidy way to get the wrong answer.’"
       "Rin showed why Tom's cord was too short."
       :after #("trial") :pattern "trace the edge with ?thing")

      (Beat "scoop-talk" "hear-scoop" moss.id
       "Moss points toward the home. ‘Whistle has a little blue scoop on the shelf. It's tin, with a round edge, and I use it for seed.’ They curve a hand to show its size. ‘The scoop is easy to carry. This tray is another matter.’ Rin looks from Moss's hand to the broad wooden rim and smiles."
       "Moss described their small tin scoop."
       :after #("edge") :pattern "hear about the scoop from ?thing")

      (Beat "offer" "offer-help" moss.id
       "You offer to help with the gift. ‘Thank you,’ Moss says. ‘I'll handle my scoop. You can help us find a good place for Rin's tray.’ Tom sets the loose cord along the stand. He has a pair of longer cotton loops on Acorn Row, while Moss can bring the scoop out if the tray stays here."
       "Moss offered to handle their scoop while the visitor helps with the tray."
       :after #("scoop-talk") :pattern "offer help to ?thing")

      (Beat "routes" "weigh-routes" rin.id
       "Rin looks at the doorstep, then back at the stand. ‘I wanted it near Whistle,’ they say, ‘but I want Moss to see how the scoop works in it, too.’ Tom offers to fetch his loops so two people can carry the tray to the mat. Moss offers to bring the scoop here instead. Rin has not chosen yet."
       "Rin considered the doorstep and the stand."
       :after #("offer") :pattern "weigh the routes with ?thing")

      (Beat "choose-door" "choose-door" rin.id
       "‘The mat by the door,’ Rin says. ‘Then it's near Whistle, even if Whistle is still inside.’ Tom nods toward Acorn Row, where he left the cotton loops. Moss offers to take one side of the tray when he returns. For now the tray remains on the stand; Rin only points out where they want it."
       "Rin chose the doorstep; the tray stayed on the stand."
       :after #("routes") :group "tray-route"
       :pattern "choose the doorstep with ?thing")

      (Beat "send-tom" "send-tom" tom.id
       "Tom gives the narrow cord a last look. ‘I'll bring the longer pair. They're cotton, with a loop for each hand.’ He walks along Red Sill toward Acorn Row, leaving Moss and Rin beside the stand. The tray doesn't move. You can follow Tom if you want to see what he brings back."
       "Tom went to Acorn Row for his loops."
       :after #("choose-door")
       :reveal #(#(tom.id row.id))
       :pattern "send for loops with ?thing")

      (Beat "fetch-loops" "fetch-loops" tom.id
       "On Acorn Row, Tom brings out two long cotton loops. He pulls them between his hands to show you the length. ‘These are the ones I meant to bring in the first place,’ he says. They are still just loops, not a promise that the tray will carry itself. He gathers them in one hand for the walk back."
       "Tom fetched his longer cotton loops."
       :after #("send-tom")
       :reveal #(#(loops tom.id))
       :pattern "fetch the loops with ?thing")

      (Beat "back" "return-loops" tom.id
       "Tom heads back to Red Sill with the loops. At the doorstep mat he lays them down where Moss and Rin can see both ends. ‘Now we can try the long way round,’ he says. The tray is still on the stand, and the short cord is still beside it. Tom waits for you to return before lifting anything."
       "Tom returned and laid the loops by the doorstep."
       :after #("fetch-loops")
       :reveal #(#(tom.id road.id) #(loops mat))
       :pattern "return the loops with ?thing")

      (Beat "slide" "carry-tray" rin.id
       "You help Moss pass the long loops under the tray. Moss takes one side and you take the other; together you carry it to the mat outside the door. Rin walks beside you, watching the rim. Tom eases the loops free and lays them in the tray. The stand is left with only the short cord."
       "The visitor and Moss carried the tray to the doorstep mat."
       :after #("back")
       :reveal #(#(tray mat) #(loops tray))
       :pattern "carry the tray with ?thing")

      (Beat "door-end" "finish-door" moss.id
       "Moss crouches beside the mat and gives the tray a gentle tap. It sits flat. ‘I'll bring it in when I'm ready to use it,’ they say. Rin points out the loops resting inside and asks Tom if he wants them back. ‘In a minute,’ he says with a smile. ‘First I want another look at that wide rim.’"
       "The tray rests outside the home with the loops in it."
       :after #("slide") :pattern "finish by the door with ?thing")

      (Beat "choose-stay" "choose-stand" rin.id
       "Rin touches the stand. ‘Let's leave it here and bring the scoop to it. I want to see the seed land.’ Moss agrees and points toward their home. They will fetch their own scoop; Rin's choice hasn't moved either object. Tom folds the short cord into a loose circle, still finding his first guess funny."
       "Rin chose the stand; Moss had not yet fetched the scoop."
       :after #("routes") :group "tray-route"
       :pattern "choose the stand with ?thing")

      (Beat "fetch-scoop" "fetch-scoop" moss.id
       "Moss goes inside and returns with Whistle's small blue tin scoop. They set it in the broad tray, where its round edge looks tiny against the wood. ‘That's quite a difference,’ Tom says. Rin leans close without touching. The scoop is out in the open now; Moss hasn't lent it to anyone."
       "Moss brought their scoop out and set it in the tray."
       :after #("choose-stay")
       :reveal #(#(scoop.id tray))
       :pattern "fetch the scoop with ?thing")

      (Beat "paper" "spread-paper" rin.id
       "Rin unfolds the blue paper they caught when the tray tipped. You help them spread it across one end of the tray, clear of the scoop. A crease rises up; Rin presses it flat with a small palm. ‘Now I can see the seed,’ they say. Moss waits with a hand near the tray while Rin finishes."
       "Rin and the visitor spread the paper in the tray."
       :after #("fetch-scoop")
       :reveal #(#(paper tray))
       :pattern "spread the paper with ?thing")

      (Beat "try-seed" "try-seed" moss.id
       "Rin offers a few seeds from their pocket. Moss gathers them with the scoop and tips them onto the blue paper. The seeds make a quick, light patter and stay in the tray. Rin brings their face close. ‘I can see every one!’ Moss sets the scoop down beside the paper, ready to collect the seeds again."
       "Moss used the scoop to tip Rin's seeds into the tray."
       :after #("paper")
       :reveal #(#(seeds tray))
       :pattern "try the seed with ?thing")

      (Beat "stay-end" "finish-stand" rin.id
       "Rin points to a seed near the crease. ‘That one nearly went under!’ Moss lifts the edge of the paper just enough to show it, and Rin laughs. Tom looks at the wide rim again. ‘You wanted room for the bits, and you got it.’ The tray remains on the stand with the scoop, paper and seeds inside."
       "The tray stays on the stand with the scoop and seeds."
       :after #("try-seed") :pattern "finish by the stand with ?thing")

      (Beat "detail-gift" "hear-making" rin.id
       "‘I wanted Whistle to have something wide,’ Rin says. ‘Tom helped me with the wood, and I chose the blue paper.’ They remember trying to keep the gift out of sight until Moss came along. ‘Then it went clatter, and the paper came out, and Moss saw it anyway.’ Rin's quick smile makes the lost surprise sound almost as good as the planned one."
       "Rin described making and revealing the gift."
       :after #("greet") :pattern "hear how it was made from ?thing")

      (Beat "detail-measure" "hear-measure" tom.id
       "Tom holds his hands apart. ‘I looked across the tray like this, and I thought the cord would do. I didn't follow the sides all the way round.’ He opens his hands wider and gives a small laugh. ‘Rin's finger made the difference plain. Next time I'll look at the whole path before I say a length is enough.’"
       "Tom explained the mistake he made with the cord."
       :after #("edge") :pattern "hear about the length from ?thing")

      (Beat "detail-whistle" "hear-whistle" moss.id
       "Moss tells you about Whistle's quick chirp when seed is coming. ‘The scoop is small and light in my hand. I know its blue face even when I'm in a hurry.’ They smile at Rin. ‘This gift is for Whistle, but I'll be the one using it with the scoop. I'm glad you showed me what you had in mind.’"
       "Moss described using the scoop for Whistle."
       :after #("scoop-talk") :pattern "hear about whistle from ?thing"))

    :rooms [road.id row.id home.id]
    :closed [home.id]
    :cast {moss.id road.id rin.id road.id tom.id road.id}
    :props {scoop.id home.id
            tray patch
            patch road.id
            stand road.id
            mat road.id
            cord patch
            loops None
            paper rin.id
            seeds None}
    :local {tray (Entity "feature" "the wide tray" #("tray")
                   "A shallow wooden tray with a broad rim.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the public path.")
            stand (Entity "feature" "the low stand" #("stand")
                    "A low, steady stand with room for the wide tray.")
            mat (Entity "feature" "the doorstep mat" #("mat")
                  "A small mat outside the home, beside the public path.")
            cord (Entity "feature" "the short cord" #("cord")
                   "A narrow length of cord.")
            loops (Entity "feature" "the cotton loops" #("loops")
                    "Two long cotton loops for carrying the tray together.")
            paper (Entity "feature" "the blue paper" #("paper")
                    "A folded sheet of blue paper.")
            seeds (Entity "feature" "the few seeds" #("seeds")
                    "A few small seeds from Rin's pocket.")}
    :fixtures [scoop.id tray patch stand mat cord loops paper seeds]
    :open-holders {patch "on" stand "on" mat "on" tray "in"}
    :aliases {moss.id #("moss") rin.id #("rin") tom.id #("tom")
              scoop.id #("scoop")}
    :answers {"where is the tray" tray-place
              "where is whistles scoop" scoop-place
              "what happened to the cord" trial-state
              "what did rin choose" route-state
              "who has traveled" travel-state
              "what is in the gift" gift-state}
    :village v))

(setv common
  #("hear the surprise from rin"
    "where is the tray"
    "predict the cord with tom"
    "try the cord with tom"
    "where is the tray"
    "what happened to the cord"
    "trace the edge with rin"
    "hear about the scoop from moss"
    "where is whistles scoop"
    "offer help to moss"
    "weigh the routes with rin"))

(setv walkthroughs
  {"door-end"
   (+ common
      #("choose the doorstep with rin"
        "send for loops with tom"
        "go to acorn row"
        "fetch the loops with tom"
        "return the loops with tom"
        "go to red sill"
        "where is the tray"
        "carry the tray with rin"
        "where is the tray"
        "finish by the door with moss"))
   "stay-end"
   (+ common
      #("choose the stand with rin"
        "where is whistles scoop"
        "fetch the scoop with moss"
        "where is whistles scoop"
        "spread the paper with rin"
        "try the seed with moss"
        "what is in the gift"
        "finish by the stand with rin"))})

(setv optional-common
  #("hear the surprise from rin"
    "hear how it was made from rin"
    "where is the tray"
    "predict the cord with tom"
    "try the cord with tom"
    "where is the tray"
    "trace the edge with rin"
    "hear about the length from tom"
    "hear about the scoop from moss"
    "hear about whistle from moss"
    "offer help to moss"
    "weigh the routes with rin"))

(setv optional-walkthroughs
  {"door-end"
   (+ optional-common
      #("choose the doorstep with rin"
        "send for loops with tom"
        "go to acorn row"
        "fetch the loops with tom"
        "return the loops with tom"
        "go to red sill"
        "where is the tray"
        "carry the tray with rin"
        "where is the tray"
        "who has traveled"
        "finish by the door with moss"))
   "stay-end"
   (+ optional-common
      #("choose the stand with rin"
        "where is whistles scoop"
        "fetch the scoop with moss"
        "where is whistles scoop"
        "spread the paper with rin"
        "try the seed with moss"
        "what did rin choose"
        "what is in the gift"
        "finish by the stand with rin"))})

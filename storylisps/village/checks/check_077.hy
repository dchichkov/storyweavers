"The Rain Line, an observation and shelter story on School Brae."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      ramp-marker (village.fact "cress-steps-library-curb-ramp-location-marker")
      stamp (village.fact "cress-steps-library-kit-return-stamp")
      bothy (village.fact "bracken-bothy")
      hook (village.fact "bracken-bothy-lost-mittens-hook")
      loop (village.fact "bracken-bothy-lost-mittens-hook-loop")
      tap (village.fact "bracken-bothy-water-tap")
      cup (village.fact "bracken-bothy-water-tap-rinse-cup")
      bench (village.fact "bracken-bothy-west-bench")
      brush (village.fact "bracken-bothy-west-bench-bench-brush")
      guide (village.fact "bracken-bothy-kit-route-card")
      ramp (village.one ramp-marker.id "kept-at")
      library (village.one stamp.id "kept-at")
      sam (village.one library.id "stewards")
      mara (village.one bothy.id "stewards")
      tom (village.fact "tom-gill")
      joan (village.fact "joan-fox")
      cress (village.one library.id "street")
      brae (village.one bothy.id "street")
      booklet "returned-weather-booklet"
      page "new-rain-line-page"
      board "bothy-sloped-board"
      cloth "bothy-weather-cloth"
      coat "bothy-dripping-coat"
      dry-seat "bothy-door-chair")

(assert (= mara.id (tom.one "parent")))
(assert (in brae.id (cress.targets "joins")))
(assert (and (library.allowed? "manage" sam.id) (bothy.allowed? "manage" mara.id)))
(for [room [hook tap bench]]
  (assert (= bothy.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(assert (= library.id (ramp.one "building")))
(for [[thing owner room slot keeper] [[ramp-marker library ramp "shelf" sam] [stamp library library "hook" sam]
                                     [loop bothy hook "shelf" mara] [cup bothy tap "shelf" mara]
                                     [brush bothy bench "shelf" mara] [guide bothy bothy "hook" mara]]]
  (assert (= owner.id (thing.one "owner")))
  (assert (= (village.initial-placement thing.id) #(room.id slot)))
  (assert (thing.allowed? "shift" keeper.id)))

(defn bench-answer [world]
  (cond
    (= (.get world.positions cloth) bench.id)
      "The cloth covers the damp West Bench. Joan sat there and the rain line is recorded on the route card."
    (= (.get world.positions cloth) board)
      "The cloth shows the rain line on a sloped board out of the way. The West Bench is still drying. Joan has the door chair."
    True "Mara has not set out the dry cloth."))

(setv RainLine
  (connected-story
    "The Rain Line" library.id
    "You are Tom Gill. You're returning a small book about storms before you go up School Brae to meet Mara at Bracken Bothy. The storm outside is over. There's still a black shine on people's coat sleeves, and you can see the marks they make beside the library ramp. You'd like to make a weather page about what stays wet after rain has stopped."
    "Look where the water goes. Help Mara decide how to use the one dry cover at the bothy."
    {"cover-west-bench" #("a-dry-place-to-sit" "From the wide bench Joan can see the bit of sky that has got lighter. Your rain line stays beside the route card for anyone else who looks for it.")
     "set-rain-board" #("the-line-on-the-cloth" "A fresh drop joins the dark line. Joan can see it from the door chair and points before it reaches the lower edge.")}
    #((Beat "stamped-return" "return-weather-book" sam.id
         "Sam turns the weather booklet over to find its date and stamps the return. They hang the stamp back behind them. “Take a clean page if you're drawing today. The last person drew the rain in the sky. It might be nice to see what the rain did once it landed.”"
         "Sam recorded the return and gave Tom a weather page. The library's stamp went back on its hook."
         :reveal #(#(booklet sam.id) #(page "pack")) :pattern "return the weather booklet to ?thing")
      (Beat "saw-wet-edge" "notice-ramp" ramp-marker.id
         "You wait clear of the ramp beside its marker. On the far side of the boards the footprints are dull. Along the side nearest the door they're still dark. You draw the line between them and let a person pass before checking where their shoe lands."
         "The library ramp stayed open. Tom drew the visible wet edge from the side."
         :after #("stamped-return") :carry #(page) :pattern "look for the wet edge by ?thing")
      (Beat "asked-shelter" "read-route" guide.id
         "At Bracken Bothy, Mara reads the route card with you. From the hook by the door it points to the back of the West Bench as a resting place. That's where Joan would normally sit while her boots dry. A drop has been falling from a wet coat onto the long seat. The other chair, near the door, is dry but much smaller."
         "The route card promises a broad West Bench rest spot. The coat made that bench damp."
         :after #("saw-wet-edge") :pattern "ask about resting at ?thing")
      (Beat "cleared-dripping-coat" "move-drip" hook.id
         "Mara hangs the dripping coat where the spare loop on the Lost Mittens Hook can take its weight. The water falls into the old boot tray under it. “Now we can tell what's already wet,” she says, “without putting another drop on the seat.”"
         "Mara moved the source of the drip off the bench with the keeper's spare loop."
         :after #("asked-shelter") :reveal #(#(coat loop.id)) :pattern "check the hanging space at ?thing")
      (Beat "tried-slope" "test-a-drop" tap.id
         "Mara takes the rinse cup from its shelf by the Water Tap and wets one finger. You hold the smooth board over the sink while she lets a single drop run down it. On the dry cloth it would make a dark line visitors could follow. She rinses the cup and puts it back. You leave the whole tap clear for the next wet pair of hands."
         "Mara tested how a drop follows a tilted board at the Water Tap. The cup went back to its shelf."
         :after #("cleared-dripping-coat") :pattern "test one drop at ?thing")
      (Beat "swept-seat" "show-dry-cover" mara.id
         "At the West Bench, Mara sweeps grit off the side with the bench brush, then puts it back. “The coat mark will take a while to dry. That clean cloth can cover the broad seat, or I can put it on the sloped board for your rain line. There's room by the door for Joan to watch from the little chair, if she's happy with that.”"
         "Mara made the bench clear of grit. One cloth can cover the seat or show the rain line."
         :after #("tried-slope") :reveal #(#(cloth mara.id)) :pattern "ask ?thing about the bench and the cloth")
      (Beat "heard-joan" "ask-seat" joan.id
         "Joan rubs her boots together. “I came for somewhere to sit while the road dries. The wide bench is easy when I've got the shopping. If you're doing something with the drops, move the chair a little nearer the wall and I'll keep my bag between my feet.” You tell her what you drew at the library. She says the dark bit will have shrunk by the time she goes back."
         "Joan can use either seat, with room for her bag. She noticed the change in the wet line over time."
         :after #("swept-seat") :pattern "ask ?thing which seat helps")
      (Beat "cover-west-bench" "choose-bench-cover" mara.id
         "You ask Mara to put the dry cover along the West Bench. It goes right to the end where Joan puts her bag. You draw in the last drop and Mara clips your page alongside the route card. “This still says where to sit,” she tells Joan. “The page shows why it was damp.”"
         "Joan can use the broad bench now. Tom's observation page stayed by the guide as a drawing."
         :after #("heard-joan") :group "cloth-job" :carry #(page)
         :reveal #(#(cloth bench.id) #(page guide.id) #(joan.id bench.id))
         :pattern "ask ?thing to cover the west bench")
      (Beat "set-rain-board" "choose-rain-board" mara.id
         "Mara clips the cloth to the tilted board in the recess beside the low window. She puts a few drops from the cup along the top edge and returns it to the tap. You clip the page above the cloth so people can draw where the dark line ends. Joan takes the little chair against the wall where she can watch. Her bag goes between her feet, clear of the doorway."
         "The dry cloth is a rain-line activity in the window recess. Joan used the smaller chair while the bench dried."
         :after #("heard-joan") :group "cloth-job" :carry #(page)
         :reveal #(#(cloth board) #(page board) #(joan.id dry-seat))
         :pattern "ask ?thing to set up the rain board"))
    :rooms [library.id ramp.id cress.id brae.id bothy.id hook.id tap.id bench.id]
    :cast {sam.id library.id mara.id bench.id joan.id bothy.id}
    :props {ramp-marker.id None stamp.id None loop.id None cup.id None brush.id None guide.id None
            booklet "pack" page None cloth None board bothy.id dry-seat bothy.id coat bench.id}
    :local {booklet (Entity "item" "the weather booklet" #("booklet") "A little book with a return date at the back.")
            page (Entity "item" "the rain line page" #("page") "A drawing of the boundary between damp and dry.")
            cloth (Entity "item" "the dry cloth" #("cloth") "One clean cover, long enough for the broad part of the bench.")
            coat (Entity "item" "the wet coat" #("coat") "A coat set aside while it drips.")
            board (Entity "feature" "the sloped board" #("board") "A smooth board in a recess clear of the doorway.")
            dry-seat (Entity "feature" "the door chair" #("chair") "A small chair that can stand against the wall.")}
    :aliases {sam.id #("sam") mara.id #("mara") joan.id #("joan")}
    :fixtures [ramp-marker.id stamp.id loop.id cup.id brush.id guide.id cloth coat]
    :open-holders {board "on" dry-seat "on" loop.id "on"}
    :answers {"what happened to the bench" bench-answer
              "where is the page" (fn [world] (at-item world page))
              "where is joan" (fn [world] (at-item world joan.id))
              "where is the coat" (fn [world] (at-item world coat))
              "where is the rinse cup" (fn [world] (at-item world cup.id))
              "where is the return stamp" (fn [world] (at-item world stamp.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check RainLine
    {"cover-west-bench" [["What happened to the bench?" "covers the damp West Bench"]
                         ["Where is the page?" "with Bracken Bothy route card"]
                         ["Where is Joan?" "at West Bench"]
                         ["Where is the coat?" "on Lost Mittens Hook loop"]
                         ["Where is the rinse cup?" "at Water Tap"]
                         ["Where is the return stamp?" "at Cress Steps Library"]]
     "set-rain-board" [["What happened to the bench?" "shows the rain line"]
                       ["Where is the page?" "on the sloped board"]
                       ["Where is Joan?" "on the door chair"]
                       ["Where is the coat?" "on Lost Mittens Hook loop"]
                       ["Where is the rinse cup?" "at Water Tap"]
                       ["Where is the return stamp?" "at Cress Steps Library"]]}))

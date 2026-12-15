"A small boat finds two ways out from behind a box."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "hazel-stage-store-loading-step-grip-mat")
      store (v.fact "hazel-stage-store")
      step (v.fact "hazel-stage-store-loading-step")
      road (v.fact "hazel-crescent")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      oded "boat-step-oded"
      box "boat-step-box"
      gap "boat-step-gap"
      boat "boat-step-boat"
      shelf "boat-step-shelf"
      floor "boat-step-floor"
      counter "boat-step-counter"
      far-end "boat-step-counter-far"
      near-end "boat-step-counter-near"
      box-start "boat-step-box-start"
      box-edge "boat-step-box-edge")

(assert (and (= (mat.attribute "base") "rubber")
             (= (mat.attribute "reach") "high")
             (= (mat.one "owner") store.id)))
(assert (and (mat.allowed? "shift" femi.id)
             (mat.allowed? "lend" femi.id)))
(assert (and (= (get step.fields "access") "public")
             (= (get store.fields "access") "staff")
             (= (step.one "street") road.id)))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")
             (in "oded-lowe" (deniz.targets "child"))))
(assert (and (in "cross-piece" (road.targets "joins"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("hazel-stage-store-loading-step-grip-mat"
                     "hazel-stage-store"
                     "hazel-stage-store-loading-step"
                     "hazel-crescent"
                     "femi-blake"
                     "deniz-lowe"))

(defn mat-place [w] (at-item w mat.id))
(defn boat-place [w] (at-item w boat))
(defn box-place [w] (at-item w box))

(defn play-plan [w]
  (cond
    (in "choose-floor" w.story)
      "Oded chose a low place for the boat. That choice did not move the mat or the box."
    (in "choose-counter" w.story)
      "Oded chose the counter for the boat. That choice did not move the mat or the box."
    True "Oded has not chosen a place for the boat yet."))

(defn reaching [w]
  (cond
    (in "counter-reach" w.story)
      "Oded first tried the gap behind the box and couldn't reach the boat. Later, Oded could touch the counter but not the boat at its far end."
    (in "try-gap" w.story)
      "Oded tried to reach behind the box, but the boat was too far in."
    True "Oded has not yet tried to reach the boat."))

(defn mat-agreement [w]
  (if (in "ask-mat" w.story)
    "Femi agreed to bring the store's mat down for Oded's play. He will move it himself."
    "Femi has not yet agreed to bring the mat down."))

(setv story-type
 (connected-story
  "Oded and the Boat Behind the Box"
  road.id
  "A little wooden boat darts across Hazel Crescent with a clack and disappears behind a box by the Loading Step. Oded drops to the paving and reaches after it. ‘I was going to make it sail all by myself!’ Deniz comes over, and Femi turns from the store. The box is in the way; a blue grip mat is kept on a high shelf nearby."
  "Help Oded get the boat out and make a place to play."
  {"floor-end" #("boat-on-low-mat" "The boat rests on the mat at the low place, with Oded beside it.")
   "counter-end" #("boat-on-counter-mat" "The boat rests on the mat at the near end of the counter, within Oded's reach.")}
  #(
   (Beat "try-gap" "try-gap" oded
    "Oded lies on one side and stretches an arm behind the box. Fingertips brush the stone, but the boat is farther back. ‘I can feel the ground, not my boat.’ A little scrape answers when Oded tries again, and then the arm comes out empty. Deniz crouches beside Oded and looks into the narrow space without reaching in."
    "Oded tried to reach the boat and could not." 
    :pattern "watch ?thing reach the boat")

   (Beat "deniz-guess" "deniz-guess" deniz.id
    "‘Try from the other side,’ Deniz says. They think the gap is wider there. Oded goes round the box and reaches in again, but the box closes off that side too. Deniz peers down and gives a short laugh. ‘I was wrong. I could see the end of the boat, but that doesn't mean your hand can get to it.’"
    "Deniz's guess failed when Oded tried the other side."
    :after #("try-gap") :pattern "test the other side with ?thing")

   (Beat "compare-places" "compare-places" femi.id
    "Femi points to the low stone outside the Loading Step, then to its public counter. ‘We could make a little place down here, or use the counter,’ he says. ‘The box still has to move before anyone can get the boat.’ Oded looks from the stone to the counter. ‘I want to make it go, not just watch you do it.’"
    "Femi offered a low place or the counter for Oded's play."
    :after #("deniz-guess") :pattern "compare the places with ?thing")

   (Beat "ask-mat" "ask-mat" femi.id
    "Femi looks up at the store's high shelf. ‘There's a small grip mat there. I can bring it down for this.’ He says the store owns it and he can lend and shift it. Oded asks if the boat will stick. ‘Let's find out,’ Femi says. ‘It has a firm rubber base, but your boat may still slide.’"
    "Femi agreed to bring down the store's mat for play."
    :after #("compare-places") :pattern "ask ?thing for the grip mat")

   (Beat "choose-floor" "choose-floor" oded
    "Oded crouches again and pats the low stone. ‘Here. I can get both hands down here, and the boat can go past me.’ Deniz is ready to make room. Femi looks at the shelf, then waits for a word from you. The box is still over the gap, and the mat is still on its high shelf."
    "Oded chose the low place; nothing moved yet."
    :after #("ask-mat") :group "play-place"
    :pattern "choose the low place with ?thing")

   (Beat "floor-mat" "floor-mat" femi.id
    "Femi reaches up to the keeper's shelf and brings down the small blue mat. Its gray edge bends in his hand, then settles flat on the low stone. He presses a corner; the rubber stays where he puts it. ‘There's room for the boat when it comes out,’ he says. Oded holds both hands above the mat, waiting."
    "Femi moved the mat from the high shelf to the low stone."
    :after #("choose-floor") :reveal #(#(mat.id floor))
    :pattern "ask ?thing to set the mat low")

   (Beat "floor-box" "floor-box" box
    "You slide the wooden box toward the edge of the paving. It makes a low scrape, and the little boat comes into view on the stone where it stopped. Oded leans forward. ‘There you are!’ The boat is still beside the box, not on the mat. Deniz steadies the box at its new place while Oded reaches for the boat."
    "You shifted the box and exposed the boat on the low stone."
    :after #("floor-mat") :reveal #(#(box box-edge) #(boat floor))
    :pattern "slide ?thing toward the edge")

   (Beat "floor-boat" "floor-boat" oded
    "Oded picks up the little boat and sets it on the blue mat. One end rocks; Oded turns it so the flat bottom rests against the rubber. ‘Now I can make it sail.’ Femi takes his hand away from the edge of the mat. Deniz sits back on their heels, close enough to watch but leaving the boat to Oded."
    "Oded moved the boat onto the low mat."
    :after #("floor-box") :reveal #(#(boat mat.id))
    :pattern "invite ?thing to set the boat low")

   (Beat "floor-sail" "floor-sail" oded
    "Oded gives the boat a small push. It travels a short way, then stops on the mat instead of racing across the paving. ‘Again!’ Oded draws it back and pushes a little harder. This time its nose reaches the gray edge. Femi smiles. ‘You found out how much push it needed.’ Oded turns the boat without asking anyone to do it."
    "Oded pushed and turned the boat on the low mat."
    :after #("floor-boat") :pattern "watch ?thing sail on the low mat")

   (Beat "floor-end" "floor-end" oded
    "Oded leaves the boat on the blue mat and makes a little wave with one hand. ‘The sea can stay down here,’ Oded says. Deniz asks for a turn to watch the next trip, and Oded agrees on one condition: ‘No pushing my boat for me.’ Femi sits beside the low place, his boots clear of the mat."
    "The boat remains on the low mat for Oded's play."
    :after #("floor-sail") :pattern "leave the low sea with ?thing")

   (Beat "choose-counter" "choose-counter" oded
    "Oded reaches up toward the public counter. ‘I want my sea up there. Then I can see the boat from this side.’ Deniz says the counter has a near edge and a far edge, and Oded nods. Femi waits by the shelf. The choice has not moved anything: the boat is still behind the box and the mat is still high up."
    "Oded chose the counter; nothing moved yet."
    :after #("ask-mat") :group "play-place"
    :pattern "choose the counter with ?thing")

   (Beat "counter-box" "counter-box" box
    "You slide the wooden box away from the gap and toward the edge of the paving. It scrapes over the stone. The little boat is left in the open, its nose pointing toward the counter. ‘It didn't get far before the box caught it,’ Deniz says. Oded crouches to look at the boat, then points up to the counter."
    "You shifted the box and exposed the boat on the low stone."
    :after #("choose-counter") :reveal #(#(box box-edge) #(boat floor))
    :pattern "shift ?thing clear of the boat")

   (Beat "counter-boat" "counter-boat" boat
    "You lift the boat from the stone and place it at the far end of the counter, where there is a clear space. Oded stands on the paving and reaches up. ‘That's my sea,’ Oded says, looking pleased. Deniz looks at the distance between the little hand and the boat, but waits to see what Oded can do."
    "You moved the boat from the low stone to the far end of the counter."
    :after #("counter-box") :reveal #(#(boat far-end))
    :pattern "set ?thing at the far end")

   (Beat "counter-reach" "counter-reach" oded
    "Oded can put a hand on the counter, but the boat is beyond the fingertips. Oded stretches once more, then puts both feet flat again. ‘I can touch the counter. I can't make the boat go from here.’ Deniz nods. ‘I thought that end would be all right. The near end may work better. What do you think?’"
    "Oded reached the counter but not the boat at its far end."
    :after #("counter-boat") :pattern "watch ?thing try the counter")

   (Beat "counter-near" "counter-near" boat
    "At Oded's request, you slide the boat along the counter to the near end. The wood makes a soft rasp. Oded touches its nose with one finger, then puts a hand beside it without stretching. ‘That's better. I can turn it here.’ The boat is on the counter itself; Femi has not brought the mat down yet."
    "You moved the boat to the reachable near end of the counter."
    :after #("counter-reach") :reveal #(#(boat near-end))
    :pattern "bring ?thing to the near end")

   (Beat "counter-mat" "counter-mat" femi.id
    "Femi brings the blue mat down from the high shelf and lays it at the near end of the counter, beside the boat. He smooths its gray edge. Oded reaches the mat with a flat hand and presses it. ‘It stays!’ Femi lifts his hands away. ‘There's space for your boat on it, if you want to try.’"
    "Femi moved the mat from the high shelf to the near end of the counter."
    :after #("counter-near") :reveal #(#(mat.id near-end))
    :pattern "ask ?thing to set the mat high")

   (Beat "counter-sail" "counter-sail" oded
    "Oded lifts the boat onto the mat and gives it a push. It travels a little way and stops. Oded pulls it back, turns it, and sends it toward Deniz. ‘You can be the shore,’ Oded says. Deniz holds one hand beside the mat. Oded steers around it with a laugh, and brings the boat to rest on the blue rubber."
    "Oded moved the boat onto the counter mat and played with it."
    :after #("counter-mat") :reveal #(#(boat mat.id))
    :pattern "watch ?thing sail on the counter")

   (Beat "counter-end" "counter-end" oded
    "Oded keeps one hand beside the boat at the near end of the counter. ‘The shore has to stay there,’ Oded tells Deniz. They hold their hand still, and the boat turns toward it again. Femi watches the blue mat stay flat. The boat rests within Oded's reach, ready for another trip without a lift from anyone else."
    "The boat remains on the counter mat within Oded's reach."
    :after #("counter-sail") :pattern "leave the counter sea with ?thing")

   (Beat "boat-story" "boat-story" oded
    "‘It's a boat with a very fast nose,’ Oded says. ‘I pushed it, and it went all the way across the paving.’ Oded makes a quick line in the air with one finger, then a sharp turn. ‘I wanted it to stop at my shore. Next time I'll try a little push first.’ Deniz asks what the shore should be called."
    "Oded described the boat's first fast trip."
    :after #("try-gap") :pattern "ask ?thing about the fast boat")

   (Beat "deniz-story" "deniz-story" deniz.id
    "Deniz holds two hands a short distance apart. ‘From where I was, I could see the boat through the gap. I thought Oded's hand could follow the same line.’ They turn one hand sideways. ‘The box was in the way, though. I should have waited to see the reach instead of deciding just by looking.’"
    "Deniz explained the earlier mistake about the gap."
    :after #("deniz-guess") :pattern "ask ?thing about the wrong guess")

   (Beat "mat-story" "mat-story" femi.id
    "‘The mat is small and light, with a plain blue face,’ Femi says. ‘It's rubber underneath, and the edge is round. It is for grip, not for making a boat stop every time.’ He rubs a finger against his thumb. ‘A small push and a big push may do different things. Oded can find out by trying.’"
    "Femi described the mat and what Oded might try."
    :after #("ask-mat") :pattern "ask ?thing about the blue mat")

   (Beat "shore-story" "shore-story" deniz.id
    "‘I was going to paint a shore,’ Deniz says, ‘but I think a hand will do for now.’ They open their fingers and make a quiet curve in the air. ‘Oded can tell me where to put it, or tell me to take it away.’ Deniz grins. ‘A shore that listens is useful when the boat has its own captain.’"
    "Deniz offered to make a shore with their hand."
    :after #("compare-places") :pattern "ask ?thing about a shore")
  )
  :rooms [road.id store.id step.id]
  :closed [store.id]
  :cast {femi.id road.id deniz.id road.id oded road.id}
  :props {mat.id shelf
          shelf road.id
          floor road.id
          counter road.id
          far-end counter
          near-end counter
          box-start road.id
          box-edge road.id
          box box-start
          gap road.id
          boat gap}
  :local {oded (Entity "person" "Oded" #("oded lowe")
                 "Oded wants to make the little boat go without someone else pushing it.")
          shelf (Entity "feature" "the high shelf" #("shelf")
                  "The Loading Step has a high keeper's shelf.")
          floor (Entity "feature" "the low stone" #("stone" "low place")
                  "A low place on the stone outside the Loading Step.")
          counter (Entity "feature" "the public counter" #("counter")
                    "The Loading Step's counter has a near end and a far end.")
          far-end (Entity "feature" "the far end of the counter" #("far end")
                    "The end of the counter farther from Oded.")
          near-end (Entity "feature" "the near end of the counter" #("near end")
                     "The end of the counter nearest Oded.")
          box-start (Entity "feature" "the place by the gap" #("place by the gap")
                      "A place on the paving beside the narrow gap.")
          box-edge (Entity "feature" "the edge of the paving" #("paving edge")
                     "A place at the edge of the paving.")
          box (Entity "feature" "the wooden box" #("box")
                "A wooden box, broad enough to get in the way of a small hand.")
          gap (Entity "feature" "the space behind the box" #("gap" "space")
                "A narrow space where the box stopped the boat.")
          boat (Entity "item" "the little boat" #("boat" "wooden boat")
                 "A little wooden boat with a flat bottom and a pointed nose.")}
  :fixtures [mat.id shelf floor counter far-end near-end box-start box-edge box gap boat]
  :open-holders {floor "on" counter "on" far-end "on" near-end "on"
                 box-start "on" box-edge "on" mat.id "on"}
  :aliases {femi.id #("femi") deniz.id #("deniz") mat.id #("mat" "grip mat")
            store.id #("stage store") step.id #("loading step")}
  :answers {"where is the mat" mat-place
            "where is the boat" boat-place
            "where is the box" box-place
            "what place did oded choose" play-plan
            "what could oded reach" reaching
            "what did femi agree" mat-agreement}
  :village v))

(setv common #("watch oded reach the boat"
               "what could oded reach"
               "test the other side with deniz"
               "compare the places with femi"
               "ask femi for the grip mat"
               "where is the mat"
               "where is the boat"
               "where is the box"
               "what place did oded choose"))

(setv floor-route #("choose the low place with oded"
                    "what place did oded choose"
                    "where is the mat"
                    "ask femi to set the mat low"
                    "where is the mat"
                    "slide box toward the edge"
                    "where is the box"
                    "where is the boat"
                    "invite oded to set the boat low"
                    "where is the boat"
                    "watch oded sail on the low mat"
                    "leave the low sea with oded"))

(setv counter-route #("choose the counter with oded"
                      "what place did oded choose"
                      "where is the boat"
                      "shift box clear of the boat"
                      "where is the box"
                      "where is the boat"
                      "set boat at the far end"
                      "watch oded try the counter"
                      "what could oded reach"
                      "where is the boat"
                      "bring boat to the near end"
                      "ask femi to set the mat high"
                      "where is the mat"
                      "watch oded sail on the counter"
                      "where is the boat"
                      "leave the counter sea with oded"))

(setv walkthroughs
  {"floor-end" (+ common floor-route)
   "counter-end" (+ common counter-route)})

(setv optional-walkthroughs
  {"floor-end" (+ common
                   #("ask oded about the fast boat"
                     "ask deniz about the wrong guess"
                     "ask femi about the blue mat"
                     "ask deniz about a shore"
                     "what did femi agree")
                   floor-route)
   "counter-end" (+ common
                     #("ask oded about the fast boat"
                       "ask deniz about the wrong guess"
                       "ask femi about the blue mat"
                       "ask deniz about a shore"
                       "what did femi agree")
                     counter-route)})

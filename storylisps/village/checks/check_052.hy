"The Measure That Fits, a Dovecote sorting table with room for another pair of hands."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      season "autumn-afternoon"
      mat (village.fact "dovecote-21-dove-street-doormat")
      gauge (village.fact "nell-reed-stem-gauge")
      n-tin (village.fact "nell-reed-pocket-tin")
      satchel (village.fact "nell-reed-satchel")
      n-book (village.fact "nell-reed-notebook")
      ruler (village.fact "hamid-reed-pocket-ruler")
      h-book (village.fact "hamid-reed-notebook")
      h-tin (village.fact "hamid-reed-pocket-tin")
      bag (village.fact "hamid-reed-cloth-bag")
      beads (village.fact "jo-reed-tally-beads")
      nell (village.one gauge.id "owner")
      hamid (village.one ruler.id "owner")
      jo (village.one beads.id "owner")
      home (village.one mat.id "kept-at")
      street (village.one home.id "street")
      desk "reed-desk" hook "reed-hook" shelf "reed-shelf"
      stand "check-stand" board "low-sorting-board" strip "marked-cord")

(assert (= (get nell.fields "role") "florist"))
(assert (= (get hamid.fields "role") "setter"))
(assert (<= #{nell.id hamid.id} (set (jo.targets "parent"))))
(assert (= (village.initial-placement mat.id) #(home.id "floor")))
(assert (not (get mat.fields "portable")))
(assert (= (get beads.fields "count") 3))
(for [[item owner slot use]
      [[gauge nell "hook" "measure"] [n-tin nell "shelf" "keep"] [satchel nell "hook" "carry"] [n-book nell "desk" "record"]
       [ruler hamid "hook" "measure"] [h-book hamid "desk" "record"] [h-tin hamid "shelf" "keep"] [bag hamid "hook" "shop"]
       [beads jo "hook" "count"]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= use (get item.fields "use")))
  (assert (item.allowed? "shift" owner.id)))

(defn sorting-answer [world]
  (cond
    (= (.get world.positions strip) board) "Children can sort at the low board on the front step. The cord marks the three bundle sizes."
    (= (.get world.positions strip) satchel.id) "Jo is taking the cord and Hamid's cloth bag to help Nell run three bundles at a time."
    True "The front step has no sorting plan yet."))

(setv MeasureThatFits
  (connected-story
    "The Measure That Fits" home.id
    (+ "At " home.name ", wind has slipped a dry stem under the front door. Nell draws it out of the "
       (mat.attribute "base" season) " mat by its bent end. “Before people bring theirs, we need somewhere to put the short ones.” "
       "Neighbors are bringing stems for a table at the parish hall. Both your parents brought home the tool they use at work. "
       "You've found your tally beads. You want a way for the smallest helpers to sort a bundle on their own.")
    "Find a useful measure with Nell and Hamid, then choose what Jo should leave at home or carry to the hall."
    {"set-board" #("sorting-at-child-height"
                   "Nell puts the first bent stem across the short mark. The next person won't have to ask where it goes.")
     "packed-kit" #("three-at-a-time"
                    "Hamid holds the front door while you lift the bag. The hall has time for a conversation with every helper anyway.")}
    #((Beat "compared-stems" "ask-stem-gauge" nell.id
        (+ "Nell brings down the " (gauge.attribute "base" season) " stem gauge and sets it beside her notebook. "
           "“It tells me where to trim a stem when I know which jar it's for,” she says. “People turning up with garden cuttings won't have my jars.” "
           "She tips three spare ties from her tin onto the notebook and opens her satchel. “I can carry whatever you leave me. How will the next person know which tie to pick?”")
        "Nell made her florist's gauge and three ties available for comparison."
        :reveal #(#(gauge.id stand) #(n-tin.id stand) #(n-book.id stand) #(satchel.id stand))
        :pattern "ask ?thing about the stem measure")
      (Beat "marked-cord" "measure-for-carrying" hamid.id
        (+ "Hamid unfolds his pocket ruler over a page of his notebook. “This tells me what will fit along an edge. "
           "Try it across the mouth of my cloth bag.” He puts its shorter handle over the stand and takes a piece of cord from his tin. "
           "You move three beads on the string while Nell ties the three different lengths onto the cord. "
           "Hamid slides the tiniest knot back half a finger. “A lot easier to feel that one now.”")
        "Hamid measured what the bag could hold, and Jo counted three marks by touch."
        :after #("compared-stems") :reveal #(#(ruler.id stand) #(h-book.id stand) #(h-tin.id stand) #(bag.id stand) #(beads.id stand) #(strip stand))
        :pattern "ask ?thing how to make three marks")
      (Beat "set-board" "set-up-board" board
        "You pin the cord to the board above the mat. The three knots run just far enough apart for a small hand to tell one from the next. Nell draws three lines of the same lengths in her notebook and leaves it with the board. Hamid takes his ruler back to the hook. “I'll keep hold of the long bag,” he says, “in case an armful turns up.”"
        "Jo made the front step a place to sort by touch and left Nell's notebook open beside the marks."
        :after #("marked-cord") :group "sorting-plan"
        :reveal #(#(strip board) #(beads.id board) #(n-book.id board) #(ruler.id hook) #(bag.id hamid.id))
        :pattern "set the marks on ?thing")
      (Beat "packed-kit" "pack-with-nell" nell.id
        "You fold the cord into Nell's satchel with her notebook. Hamid holds his cloth bag open for the stems, and you take it from him. “One bundle per knot,” Nell says. “I'll hold a stem while they find where it fits. You tell me when you've counted three.” You pull Hamid's notebook out from under his ruler so he can still see the page."
        "Jo chose to help Nell sort three bundles at a time using the cord and cloth bag at the hall."
        :after #("marked-cord") :group "sorting-plan"
        :reveal #(#(strip satchel.id) #(n-book.id satchel.id) #(satchel.id nell.id) #(beads.id "pack") #(bag.id "pack") #(ruler.id h-book.id))
        :pattern "pack the sorting kit with ?thing"))
    :rooms [home.id street.id]
    :cast {nell.id home.id hamid.id home.id}
    :props {mat.id None gauge.id hook n-tin.id shelf satchel.id hook n-book.id desk ruler.id hook
            h-book.id desk h-tin.id shelf bag.id hook beads.id hook desk home.id hook home.id shelf home.id
            stand home.id board home.id strip None}
    :local {desk (Entity "feature" "the writing desk" #() "The two work notebooks lie side by side.")
            hook (Entity "feature" "the hall hook" #("hook") "The family's bags hang beside the two measuring tools and the beads.")
            shelf (Entity "feature" "the hall shelf" #("shelf") "There is room on the shelf for both pocket tins.")
            stand (Entity "feature" "the check stand" #("stand") "There is space here to mark cord and lay out a bag.")
            board (Entity "feature" "the low board" #("board") "A board at the step low enough for a child to reach.")
            strip (Entity "item" "the marked cord" #("cord") "Three soft ties make marks you can feel.")}
    :fixtures [mat.id gauge.id n-tin.id satchel.id n-book.id ruler.id h-book.id h-tin.id bag.id beads.id strip]
    :open-holders {desk "on" hook "on" shelf "on" stand "on" board "on" satchel.id "in"}
    :aliases {nell.id #("nell") hamid.id #("hamid")}
    :details {home.id "The low board sits by the front step. The hall hook and shelf are within reach."
              street.id "Stems and brown leaves catch at the edges of Dove Street."}
    :answers {"how will they sort the stems" sorting-answer
              "where is the marked cord" (fn [world] (at-item world strip))
              "where are the tally beads" (fn [world] (at-item world beads.id :plural True))
              "where is hamid's bag" (fn [world] (at-item world bag.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check MeasureThatFits
    {"set-board" [["How will they sort the stems?" "Children can sort at the low board"]
                  ["Where is the marked cord?" "on the low board"]
                  ["Where are the tally beads?" "on the low board"]
                  ["Where is Hamid's bag?" "Hamid Reed has"]]
     "packed-kit" [["How will they sort the stems?" "three bundles at a time"]
                   ["Where is the marked cord?" "Nell's satchel"]
                   ["Where are the tally beads?" "You're carrying"]
                   ["Where is Hamid's bag?" "You're carrying"]]}))

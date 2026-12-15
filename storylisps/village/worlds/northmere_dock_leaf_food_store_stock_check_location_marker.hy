"A blue marker and two ends on Basin Edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "dock-leaf-food-store-stock-check-location-marker")
      store (v.fact "dock-leaf-food-store")
      stock (v.fact "dock-leaf-food-store-stock-check")
      basin (v.fact "basin-edge")
      dock (v.fact "dock-leaf")
      orla (v.fact "orla-finn")
      asha (v.fact "asha-finn")
      chart "ends-chart"
      near-end "ends-store-end"
      far-end "ends-street-end"
      middle "ends-middle"
      token "ends-paper-token")

(assert (and (= (marker.one "owner") store.id)
             (= (marker.one "kept-at") stock.id)))
(assert (and (= (marker.attribute "base") "wood")
             (= (get marker.fields "slot") "shelf")
             (marker.allowed? "shift" orla.id)))
(assert (and (= (get store.fields "access") "staff")
             (= (get stock.fields "access") "staff")
             (= (stock.one "building") store.id)))
(assert (and (= (get orla.fields "pronouns") "she")
             (= (get asha.fields "pronouns") "she")
             (in orla.id (asha.targets "parent"))))
(assert (and (= (basin.attribute "access") "open")
             (in dock.id (basin.targets "joins"))))

(setv entry-room basin.id
      anchor-facts #("dock-leaf-food-store-stock-check-location-marker"
                     "dock-leaf-food-store"
                     "dock-leaf-food-store-stock-check"
                     "basin-edge"
                     "dock-leaf"
                     "orla-finn"
                     "asha-finn"))

(defn paper-place [w]
  (at-item w token))

(defn marker-place [w]
  (if (in "return-marker" w.story)
    "Orla returned the marker to the high shelf at Stock Check, inside the store."
    (at-item w marker.id)))

(defn first-reading [w]
  (cond
    (in "try-far" w.story)
    "The paper token first went to the store end. Asha then moved it to the street end; both ends fit the first words."
    (in "read-near" w.story)
    "The paper token is at the store end. Asha has shown how someone could read that end as the place to stop."
    (in "try-near" w.story)
    "The paper token is at the store end. Orla meant the other end, but the words didn't say which."
    (in "suggest-near" w.story)
    "You suggested the store end. Orla didn't agree; the paper token hasn't moved yet."
    True
    "The paper token is in the middle. No end has been tried yet."))

(defn better-end [w]
  (cond
    (in "compare-ends" w.story)
    "For a street chart, Orla and Asha chose the street end: it meets a person approaching along Basin Edge. The store end is also an end, so the instruction needs its name."
    (in "try-far" w.story)
    "Both ends have been tried, but nobody has chosen the better end for the street chart yet."
    True
    "The two readings haven't both been tried yet."))

(defn plan-state [w]
  (cond
    (in "chart-end" w.story)
    "The blue marker remains at the street end of the outside chart."
    (in "shelf-end" w.story)
    "The blue marker is back on its high shelf at Stock Check."
    (in "return-marker" w.story)
    "Orla has returned the blue marker to its high shelf; Asha hasn't finished with you yet."
    (in "lift-marker" w.story)
    "Orla has lifted the blue marker from the chart and is holding it for the return."
    (in "place-marker" w.story)
    "The blue marker is at the street end of the chart. Asha hasn't tested the point yet."
    (in "choose-shelf" w.story)
    "Orla has agreed to return the marker to its shelf. It is still in the middle of the chart."
    (in "choose-chart" w.story)
    "Orla has agreed to use the street end. The marker is still in the middle of the chart."
    (in "show-marker" w.story)
    "The blue marker is in the middle of the chart. Orla is waiting for your choice."
    (in "bring-marker" w.story)
    "Orla has brought the marker outside and holds it. The choice hasn't been made."
    True
    "The marker hasn't been brought outside for the trial."))

(defn words-state [w]
  (if (in "compare-ends" w.story)
    "For the outside chart, say: put the marker at the street end of the chart. For the shelf, name the shelf instead."
    "Orla's first words were: put it at the end of the chart. They didn't name an end."))

(setv story-type
  (connected-story
    "Orla and the Two Ends"
    basin.id
    "Asha catches a sheet before it blows into the street. On it is a chart with an end by the store and an end by the street. Orla says, ‘Put it at the end of the chart,’ then stops. She meant the blue Stock Check marker, but Asha is already pointing at the other end. Orla looks at you. ‘Which end did you hear?’"
    "Try both readings, decide which end works for the chart, and help Orla settle the marker."
    {"chart-end" #("marker-on-chart" "The blue marker stays at the street end of the outside chart for this stop.")
     "shelf-end" #("marker-on-shelf" "The blue marker is back on the high shelf at Stock Check.")}
    #(
      (Beat "suggest-near" "suggest-near" orla.id
        "You point to the end nearest the store. ‘That end?’ Orla shakes her head. ‘I meant the street end. A person coming along the road would meet it first.’ Asha holds the sheet flat with both hands. ‘But you didn't say street,’ she says. Orla looks at the two ends again and lets out a small breath. ‘No. I didn't.’"
        "Orla didn't agree with the first reading."
        :pattern "suggest the store end to ?thing")

      (Beat "try-near" "try-near" orla.id
        "You slide a small paper token from the middle to the store end of the chart. It catches on a crease and tips. Orla presses the sheet flat. ‘That is an end,’ she says, ‘but it isn't the one I had in mind.’ Asha points along the paper from the street. ‘Let me show you what I thought it meant.’"
        "The first reading put the paper token at the store end."
        :after #("suggest-near")
        :reveal #(#(token near-end))
        :pattern "try the store end with ?thing")

      (Beat "read-near" "read-near" asha.id
        "Asha comes to the street side of the sheet and follows a line with her finger. At the store end she stops beside the paper token. ‘I thought it meant the end where the line stops,’ she says. Orla follows the same line and sees the problem. Her quick instruction could send a person to that end with good reason."
        "Asha showed why the store end fit the first instruction."
        :after #("try-near")
        :pattern "follow the line with ?thing")

      (Beat "try-far" "try-far" asha.id
        "Asha slides the paper token to the other end. ‘Now it is at the end a person reaches first,’ she says. The breeze lifts one corner, and you hold it until she finishes. Orla points from the pavement to the token. ‘That's the end I meant.’ Neither position broke the first instruction; the words allowed both readings."
        "The second reading put the paper token at the street end."
        :after #("read-near")
        :reveal #(#(token far-end))
        :pattern "try the street end with ?thing")

      (Beat "compare-ends" "compare-ends" orla.id
        "Orla stands where someone coming along Basin Edge would stand. Asha points to the street end without crossing the sheet. ‘For this chart, that one helps first,’ Asha says. Orla agrees. You give the better instruction: ‘Put the marker at the street end of the chart.’ Orla repeats it, then adds, ‘Or we could return it to its shelf instead.’"
        "They chose the street end as the better reading for the outside chart."
        :after #("try-far")
        :pattern "compare the ends with ?thing")

      (Beat "bring-marker" "bring-marker" orla.id
        "Orla goes into the store and returns with something held between her fingers. The small blue oval has a gray edge and a plain face. ‘This is the Stock Check marker,’ she says. ‘It lives on the high shelf there. I'll handle it while we try the chart.’ Asha keeps the paper flat, leaving the middle clear for Orla."
        "Orla brought the marker outside and holds it."
        :after #("compare-ends")
        :reveal #(#(marker.id orla.id))
        :pattern "ask ?thing to bring the marker")

      (Beat "show-marker" "show-marker" orla.id
        "Orla lowers the blue marker onto the middle of the chart. Its dull face is easy to see against the pale paper. Asha keeps her finger away from it. ‘So we can leave it at the street end for this stop,’ Orla says, ‘or I can put it back on the shelf now.’ She waits for you to choose; she hasn't moved it to either place."
        "Orla placed the marker in the middle for the choice."
        :after #("bring-marker")
        :reveal #(#(marker.id middle))
        :pattern "show the marker with ?thing")

      (Beat "choose-chart" "choose-chart" orla.id
        "You choose the street end of the chart. Orla nods. ‘I'll place it there while we're outside. When we are done, I'll take it back in.’ Asha holds the sheet by its two corners and leaves the street end clear. The marker remains in the middle; choosing a place hasn't carried it across the paper."
        "The visitor chose the street end, without moving the marker."
        :after #("show-marker")
        :group "marker-choice"
        :pattern "choose the street chart with ?thing")

      (Beat "place-marker" "place-marker" orla.id
        "Orla picks up the blue oval and sets it at the street end, beside the paper token. The sheet shifts, so Asha pulls it straight again. From the pavement the blue face shows before the line leading toward the store. Orla takes her hand away. ‘Now try coming from that side,’ she tells Asha, ‘and tell me where you would point.’"
        "Orla moved the marker to the street end."
        :after #("choose-chart")
        :reveal #(#(marker.id far-end))
        :pattern "place the marker on the chart with ?thing")

      (Beat "point-test" "point-test" asha.id
        "Asha takes a few steps along the pavement, turns, and points to the blue oval. ‘There. Then I follow the line toward the store.’ She stops short of the paper rather than touching it. Orla watches from beside the chart. ‘That gives the words a place to begin,’ she says. The marker stays where Orla put it."
        "Asha found the marker from the street side."
        :after #("place-marker")
        :pattern "test the street approach with ?thing")

      (Beat "chart-end" "finish-chart" orla.id
        "Orla holds the corner that the breeze keeps lifting. ‘Street end of the chart,’ she says, and Asha points there without waiting for another hint. The blue marker remains beside the paper token. Orla plans to return it when this outside stop is over. For now Asha can show the line from the pavement without reaching across the sheet."
        "The marker remains at the street end for the outside stop."
        :after #("point-test")
        :pattern "finish the chart stop with ?thing")

      (Beat "choose-shelf" "choose-shelf" orla.id
        "You choose the high shelf instead. Orla considers the paper, then nods. ‘We have the paper token to show the street end. The blue marker can go back where I found it.’ Asha leaves the chart in place for a moment. The marker is still in the middle; Orla hasn't lifted it yet."
        "The visitor chose the shelf, without moving the marker."
        :after #("show-marker")
        :group "marker-choice"
        :pattern "choose the high shelf with ?thing")

      (Beat "lift-marker" "lift-marker" orla.id
        "Orla lifts the blue oval from the middle of the chart and holds it in her hand. Asha checks the paper token at the street end; it is still there to show their better reading. ‘I'll take the marker straight back,’ Orla says. The empty middle of the sheet is visible now, with the crease running through it."
        "Orla picked up the marker for its return."
        :after #("choose-shelf")
        :reveal #(#(marker.id orla.id))
        :pattern "lift the marker with ?thing")

      (Beat "return-marker" "return-marker" orla.id
        "Orla takes the marker inside. Asha waits with you by the chart, pressing the crease flat. When Orla comes back out, she says she has put the blue oval on its high shelf at Stock Check. Asha points to the paper token at the street end. ‘We can still show the words,’ she says. Orla smiles. ‘And the marker is home.’"
        "Orla returned the marker to the Stock Check shelf."
        :after #("lift-marker")
        :reveal #(#(marker.id stock.id))
        :pattern "return the marker with ?thing")

      (Beat "shelf-end" "finish-shelf" asha.id
        "Asha runs her finger from the paper token toward the store end. ‘Street end first,’ she says. Orla answers from beside her, ‘That's much clearer than what I said.’ The blue marker is on its high shelf inside; the paper token stays outside on the chart. Asha folds one corner back under her hand before the breeze can lift it."
        "The marker is on its shelf and the paper token marks the street end."
        :after #("return-marker")
        :pattern "finish the shelf stop with ?thing")

      (Beat "remember-words" "remember-words" asha.id
        "Asha repeats the first instruction in Orla's soft voice: ‘Put it at the end of the chart.’ Then she gives a little smile. ‘I heard the end of the line, not the end near the person coming along the street.’ Orla smiles back. ‘I can hear that now.’ Asha taps the line, careful not to move anything."
        "Asha remembered how she heard the first instruction."
        :after #("suggest-near")
        :pattern "recall the first words with ?thing")

      (Beat "marker-detail" "marker-detail" orla.id
        "Orla holds up a finger and draws an oval in the air. ‘Blue, with gray trim. It is small and light, and the face is plain.’ Asha says that makes it easy to see against their paper. ‘Yes,’ Orla says, ‘but it won't tell anyone which end I meant. The words still have to do that part.’"
        "Orla described the plain blue marker."
        :after #("suggest-near")
        :pattern "ask ?thing about the blue oval")

      (Beat "crease-detail" "crease-detail" asha.id
        "Asha points to the crease in the chart. ‘When the token caught here, I nearly said it was at the end already. Then you slid it past the crease to the store end.’ She presses the paper with her palm. ‘A line can have a mark in the middle and still go on. I had to follow it all the way.’"
        "Asha remembered the token catching on the crease."
        :after #("try-near")
        :pattern "trace the crease with ?thing")

      (Beat "two-meanings" "two-meanings" asha.id
        "Asha holds one hand at each end of the chart. ‘The end where the line stops, or the end where a person starts. I can make both fit what Orla said.’ She moves her hands away without touching the paper. ‘I don't think either of us was making it up.’ Orla agrees that her first words left room for both."
        "Asha explained the two readings."
        :after #("try-far")
        :pattern "discuss the two meanings with ?thing")

      (Beat "shelf-detail" "shelf-detail" orla.id
        "Orla describes the high shelf at Stock Check, inside the store. ‘That's where the blue marker is kept. I can reach it and bring it out if we want to use it here.’ She glances at the little chart. ‘The paper token can show an end too. We don't have to leave the marker outside to understand the words.’"
        "Orla described the usual shelf for the marker and the paper alternative."
        :after #("suggest-near")
        :pattern "ask ?thing about the shelf")

      (Beat "chart-detail" "chart-detail" asha.id
        "Asha traces the route in the air above the chart, starting at the street end. ‘I like seeing the start before the line,’ she says. ‘If I come from the other side, I can still read the whole thing, but I have to turn around first.’ She laughs at herself turning on the pavement and then stands beside Orla again."
        "Asha explained why she prefers the street end on the chart."
        :after #("compare-ends")
        :pattern "ask ?thing about the chart")
    )
    :rooms [basin.id dock.id store.id stock.id]
    :closed [store.id stock.id]
    :cast {orla.id basin.id asha.id basin.id}
    :props {marker.id stock.id
            chart basin.id
            near-end chart
            far-end chart
            middle chart
            token middle}
    :local {chart (Entity "feature" "the outside chart" #("chart" "sheet")
                          "A paper chart with a line between a store end and a street end.")
            near-end (Entity "feature" "the store end" #("store end")
                             "The end of the chart nearest the store.")
            far-end (Entity "feature" "the street end" #("street end")
                            "The end of the chart nearest the street approach.")
            middle (Entity "feature" "the chart middle" #("middle")
                           "The middle of the paper chart, crossed by a crease.")
            token (Entity "feature" "the paper token" #("token" "paper token")
                          "A small paper token for trying a position on the chart.")}
    :fixtures [marker.id chart near-end far-end middle token]
    :open-holders {chart "on" near-end "on" far-end "on" middle "on"}
    :aliases {orla.id #("orla") asha.id #("asha") marker.id #("marker" "blue marker")}
    :answers {"where is the paper token" paper-place
              "where is the blue marker" marker-place
              "what happened to the first reading" first-reading
              "which end is better" better-end
              "what is the marker plan" plan-state
              "what words should they use" words-state}
    :village v))

(setv common
  #("suggest the store end to orla"
    "where is the paper token"
    "where is the blue marker"
    "what happened to the first reading"
    "try the store end with orla"
    "where is the paper token"
    "what happened to the first reading"
    "follow the line with asha"
    "try the street end with asha"
    "where is the paper token"
    "what happened to the first reading"
    "which end is better"
    "compare the ends with orla"
    "which end is better"
    "what words should they use"
    "where is the blue marker"
    "ask orla to bring the marker"
    "where is the blue marker"
    "show the marker with orla"
    "where is the blue marker"
    "what is the marker plan"))

(setv chart-route
  #("choose the street chart with orla"
    "where is the blue marker"
    "what is the marker plan"
    "place the marker on the chart with orla"
    "where is the blue marker"
    "what is the marker plan"
    "test the street approach with asha"
    "finish the chart stop with orla"))

(setv shelf-route
  #("choose the high shelf with orla"
    "where is the blue marker"
    "what is the marker plan"
    "lift the marker with orla"
    "where is the blue marker"
    "what is the marker plan"
    "return the marker with orla"
    "where is the blue marker"
    "what is the marker plan"
    "finish the shelf stop with asha"))

(setv walkthroughs
  {"chart-end" (+ common chart-route)
   "shelf-end" (+ common shelf-route)})

(setv optional-walkthroughs
  {"chart-end"
   (+ common
      #("recall the first words with asha"
        "ask orla about the blue oval"
        "trace the crease with asha"
        "discuss the two meanings with asha"
        "ask orla about the shelf"
        "ask asha about the chart")
      chart-route)
   "shelf-end"
   (+ common
      #("ask orla about the shelf"
        "ask asha about the chart"
        "recall the first words with asha"
        "discuss the two meanings with asha")
      shelf-route)})

"Before the Next Group"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      room (village.fact "hazelcross-clock-room") porch (village.fact "hazelcross-clock-room-queue-porch")
      marker (village.fact "hazelcross-clock-room-queue-porch-location-marker")
      huw (village.one room.id "stewards") rosa (village.fact "rosa-dale") pio (village.fact "pio-kish")
      lane (village.one room.id "street") hazel (village.fact "hazel-crescent"))
(assert (= "public" (get porch.fields "access")))
(assert (= "outside" (get porch.fields "setting")))
(assert (= room.id (porch.one "building") (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) porch.id))
(assert (room.allowed? "manage" huw.id))
(assert (marker.allowed? "shift" huw.id))
(assert (= "inspector" (get pio.fields "role")))
(assert (in hazel.id (lane.targets "joins")))
(defn time-answer [w]
  (cond (in "full-sequence" w.story) "The full sequence took seven minutes and left three for questions." (in "short-sequence" w.story) "The short sequence took five minutes and left five for questions." (in "tested-order" w.story) "The tested full sequence takes seven of the ten available minutes." True "The group has ten minutes, but has not tested the sequence."))
(defn story-answer [w]
  (cond (in "full-sequence" w.story) "Rosa told the full three-minute story, starting with the bell." (in "short-sequence" w.story) "Rosa told the two-minute story, keeping the bell and leaving out the walk." (in "heard-rosa" w.story) "Rosa wants the bell before the watering." True "Rosa has not explained the story yet."))
(defn handoff-answer [w]
  (cond (in "practice-cue" w.story) "Pio waits for Rosa to finish before pointing to the first mark." True "The handoff has not been practiced."))
(defn questions-answer [w]
  (cond (in "ask-questions" w.story) "Huw will give a last-question warning before the next group starts." True "The group has not arranged how to end questions."))

(setv story-type
 (connected-story "Before the Next Group" porch.id
 "At the Queue Porch outside Hazelcross Clock Room, Huw has ten minutes before the next group arrives. Rosa wants to tell a garden story and Pio has a clock demonstration. They need a sequence that gives each person a clear turn and leaves the doorway open."
 "Work out the order and choose how to use the ten minutes."
 {"full-sequence" #("full-sequence" "The full story and demonstration leave three minutes for questions.") "short-sequence" #("short-sequence" "The shorter sequence leaves five minutes for questions.")}
 #(
  (Beat "heard-huw" "heard-huw" huw.id
   "Huw is waiting on the Queue Porch with his watch. ‘The next group arrives in ten minutes,’ he says. ‘Rosa wants to tell the story of the garden bell, and Pio wants to show how the clock tells us when to water. We have time for both if we plan the order, but not for two full talks and a long change in between.’ You ask to see what each person needs. ‘That is exactly what the ten minutes are for,’ Huw says."
   "Huw has ten minutes before the next group and asks you to plan the order." :pattern "ask ?thing about the time")
  (Beat "heard-rosa" "heard-rosa" rosa.id
   "Rosa holds up three fingers. ‘My story takes three minutes if I tell it straight through. It starts with the bell before the garden opens and ends with the first watering.’ Pio asks if she can begin with the watering. ‘Then the bell would have no reason to ring,’ she says. ‘I can tell a shorter version, but the bell must come first.’ You draw three small marks, one for each minute, and put the bell at the first."
   "Rosa needs three minutes for her full story and insists the bell comes before watering." :pattern "ask ?thing about her story" :after #("heard-huw"))
  (Beat "heard-pio" "heard-pio" pio.id
   "Pio points to Huw's watch. ‘My demonstration takes four minutes. I need one minute to lay out the hands and four to show the sequence. I must begin with the hands at twelve; otherwise the last mark looks like the first.’ Rosa asks whether she can speak while he prepares. ‘Yes, if the table is clear and I don't interrupt you to ask where to stand.’ You mark one minute for his setup and four for the demonstration."
   "Pio needs one minute of setup and four for his demonstration, with a clear table." :pattern "ask ?thing about the demonstration" :after #("heard-rosa"))
  (Beat "checked-marker" "checked-marker" marker.id
   "The marker at the porch belongs to the clock room. Huw, its steward, turns it toward the clear side of the entrance and puts it back on its shelf after you have seen the line. ‘A group can gather here without filling the doorway,’ he says. You place the paper clock on the outside table, not on the marker. Pio tries laying out the hands while Rosa speaks a sentence. He can do both, provided they know whose turn comes next."
   "Huw used and returned the porch marker; the demonstration can be set up during the story." :pattern "check the entrance by ?thing" :after #("heard-pio"))
  (Beat "tested-order" "tested-order" huw.id
   "Huw starts his watch as Rosa speaks the first line. While she tells the three-minute story, Pio lays out his hands during the first minute. He waits until she says the bell has rung and the watering is done before he begins his four-minute demonstration. At the end the watch shows seven minutes. ‘That leaves three before the group arrives,’ you say. Huw nods. ‘Enough to invite questions, or to use a different order if someone needs it.’"
   "The story followed by the demonstration takes seven of the available ten minutes." :pattern "test the order with ?thing" :after #("checked-marker"))
  (Beat "heard-choice" "heard-choice" rosa.id
   "You tell Rosa the seven-minute plan. ‘I'd like people to hear the whole story before the hands move,’ she says. Pio has another idea: ‘I could show the first mark as Rosa starts the short version, then prepare the rest while she speaks. It would leave more time for questions, but her story would be shorter.’ Rosa thinks for a moment. ‘I can leave out the walk to the garden, but not the bell. Either plan is all right if we tell everyone what comes next.’"
   "Rosa accepts either the full seven-minute sequence or a shorter shared sequence." :pattern "discuss the sequence with ?thing" :after #("tested-order"))
  (Beat "check-minute" "check-minute" huw.id
   "You ask Huw what he means by a minute on the watch. He puts a fingertip beside the moving hand and waits for it to return to the next mark. ‘One interval, not the moment at which we start,’ he says. You place a small paper mark at the beginning and another at the end. Rosa says she had counted the first point as a whole minute. Huw shows her the space between the marks, and she moves her count to the end of that space. Now everyone is counting the same thing."
   "Huw showed that a minute is the interval between two marks." :pattern "ask ?thing to show a minute" :after #("heard-huw"))
  (Beat "find-start" "find-start" pio.id
   "Pio lays the paper hands at twelve. You ask what happens if the demonstration starts in the middle. He moves the long hand forward and Rosa guesses that the bell has already sounded. ‘Exactly,’ he says. ‘A starting mark tells the audience what has and hasn't happened.’ He returns the hands to twelve and asks you to say the first event. You say the bell, then the watering. Pio writes START beside twelve so the next reader can follow the same order."
   "Pio marked the start so the first event is not confused with something already done." :pattern "find the start with ?thing" :after #("heard-pio"))
  (Beat "try-overlap" "try-overlap" rosa.id
   "Rosa tells just the opening of her story while Pio silently places the hands on the table. You watch the people rather than the watch. Pio keeps his elbows beside him and does not cover the paper Rosa is using to point at the garden. When she stops, he stops too. ‘I can prepare while you speak without asking you to make room halfway through,’ he says. Rosa asks him to tell her before he starts moving the hands for the audience; he agrees to wait for her final word."
   "Pio practiced the quiet setup during Rosa's story without covering her view." :pattern "try the overlap with ?thing" :after #("tested-order"))
  (Beat "check-audience" "check-audience" huw.id
   "You stand where the next group will wait and ask Huw to point to the paper clock. From the far side of the porch his hand covers the twelve. He moves one step aside and asks you to look again. Now the hands and the starting mark are visible, and the door still opens. Rosa tries pointing toward the garden from the same place. ‘I can see both,’ you say. Huw leaves the clock room marker where he returned it and uses his own position to make room."
   "Huw found a place where the audience can see the clock without blocking the door." :pattern "check the audience view with ?thing" :after #("checked-marker"))
  (Beat "ask-last-turn" "ask-last-turn" pio.id
   "Pio asks what he should do if the last question arrives just as the next group appears. You suggest answering the first part and asking the visitor to wait. Rosa says that could sound as if the answer were complete. Together they try a clearer sentence: ‘I have time for the first part now; may I finish after the next group has come in?’ Huw likes the named end because it gives the visitor a real choice. Pio practices saying it without moving the paper hands out of view."
   "Pio practiced offering a later complete answer when the question period ends." :pattern "ask ?thing about the last question" :after #("heard-choice"))
  (Beat "walk-out" "walk-out" rosa.id
   "Rosa points toward Clock Lane. ‘The sound of the bell carried as far as this turn,’ she says. ‘Would you walk there with me? I want to be sure I remember what the people at the far end could hear.’ Huw agrees to hold the porch while you look. Rosa walks out to the lane, leaving the paper clock and the porch marker in their places. The question is about the story, not about moving any of the clock room's equipment."
   "Rosa went to Clock Lane to show how far the old bell could be heard." :pattern "ask ?thing to show the turn" :after #("heard-choice") :reveal #(#(rosa.id lane.id)))
  (Beat "walk-back" "walk-back" rosa.id
   "At the turn Rosa asks you to face away from the garden while she speaks the line about the bell. You hear her from the other side of the lane, but not when a cart passes. ‘Then I should wait for the street to clear before that line,’ she says. ‘Not make it louder and lose the quiet bit after.’ She walks back to the porch to tell Pio the cue may need a brief pause. You can follow her and finish choosing the order."
   "Rosa tested the bell line on Clock Lane and returned to the porch with a clearer cue." :pattern "test the bell line with ?thing" :after #("walk-out") :reveal #(#(rosa.id porch.id)))
  (Beat "full-sequence" "full-sequence" huw.id
   "You ask for the full sequence. Rosa tells the three-minute story, bell first and watering last, while Pio sets up without speaking over her. At her final word he starts his four-minute demonstration. Huw checks the watch: seven minutes have gone, leaving three for the visitors' questions before the next group arrives. One visitor asks why the bell came first. Rosa answers that it called the people who did the watering. Both full contributions fit because their setup overlapped."
   "The complete story and demonstration took seven minutes, leaving three for questions." :pattern "run the full sequence with ?thing" :after #("heard-choice") :group "sequence")
  (Beat "short-sequence" "short-sequence" pio.id
   "You ask Pio to show the first mark as Rosa begins her short version. She tells the two-minute version: the bell calls the gardeners, then they water. Pio finishes the remaining three minutes of his demonstration. The shared sequence takes five minutes in all, leaving five for questions. Rosa misses the walk through the garden from her longer story, but a child has time to ask where the bell was hung, and Rosa answers before the next group comes."
   "The shorter sequence took five minutes and left five for questions; Rosa omitted the walk." :pattern "run the short sequence with ?thing" :after #("heard-choice") :group "sequence")
  (Beat "ask-bell" "ask-bell" rosa.id
   "You ask why the bell matters so much. Rosa turns toward the street. ‘People used to arrive one at a time and start watering wherever they stood. The bell meant we could hear who was ready, and then start together.’ You ask if she misses the sound. ‘I miss knowing the others had come,’ she says. She agrees to point to the garden when she says the word bell, so a listener can place the story even in its shorter form."
   "Rosa explained that the bell meant the gardeners were ready to begin together." :pattern "ask ?thing about the bell" :after #("heard-rosa"))
  (Beat "ask-hands" "ask-hands" pio.id
   "Pio shows you the paper hands. ‘The long one moves first in my example. If I put both down together, you can't see which change came first.’ You arrange them in the wrong order deliberately. He waits for you to notice that the last mark no longer matches the beginning. Together you return the long hand to twelve. ‘A clock can tell us the time, but a demonstration also has to tell us what changed,’ he says."
   "Pio showed why the starting position and order of the hands matter." :pattern "ask ?thing about the hands" :after #("heard-pio"))
  (Beat "practice-cue" "practice-cue" rosa.id
   "Rosa and Pio try a spoken handoff. ‘The bell has rung, and the watering can begin,’ Rosa says. Pio raises one hand, waits for her to finish, and points to the first mark. You ask whether the hand is meant to interrupt her. ‘No,’ he says. ‘It tells me I'm ready, not that she has to stop.’ They try again without either talking over the other. Huw says the handoff itself takes no extra minute when they are both ready."
   "Rosa and Pio practiced a handoff that does not interrupt the story." :pattern "practice the handoff with ?thing" :after #("tested-order"))
  (Beat "ask-questions" "ask-questions" huw.id
   "You ask what happens if a question takes longer than the time left. Huw points to the watch and then to the waiting space outside. ‘We can say we have time for one more answer, then offer to speak afterward. The next group should know when it is their turn.’ Rosa says she can answer a garden question while people leave. Pio offers to stay by the paper clock. Neither promise takes time from the next group's start."
   "Huw will give a last-question warning and protect the next group’s start." :pattern "ask ?thing about questions" :after #("heard-choice"))
  (Beat "count-again" "count-again" pio.id
   "You put seven marks in a row for the full plan and five for the short one. Pio adds three empty marks after the first row and five after the second. Both rows reach ten. ‘The setup minute overlaps the story, so it does not add a separate minute,’ he says, when you nearly count it twice. You move that mark back under the first story mark. Now the two sequences can be compared without inventing time or losing a minute."
   "The full plan leaves three minutes; the short plan leaves five." :pattern "count the minutes with ?thing" :after #("heard-choice")))
 :rooms [porch.id lane.id hazel.id]
 :cast {huw.id porch.id rosa.id porch.id pio.id porch.id}
 :props {marker.id None}
 :local {}
 :fixtures [marker.id]
 :aliases {huw.id #("huw") rosa.id #("rosa") pio.id #("pio") marker.id #("porch marker" "marker")}
 :answers {"time" time-answer "story" story-answer "handoff" handoff-answer "questions" questions-answer}
 :village village))
(setv entry-room porch.id anchor-facts #("hazelcross-clock-room-queue-porch" "hazelcross-clock-room" "hazelcross-clock-room-queue-porch-location-marker" "huw-lang" "rosa-dale" "pio-kish" "clock-lane")
 walkthroughs {"full-sequence" #("ask huw about the time" "ask rosa about her story" "ask pio about the demonstration" "check the entrance by porch marker" "test the order with huw" "discuss the sequence with rosa" "run the full sequence with huw") "short-sequence" #("ask huw about the time" "ask rosa about her story" "ask pio about the demonstration" "check the entrance by porch marker" "test the order with huw" "discuss the sequence with rosa" "run the short sequence with pio")})
(setv optional-walkthroughs {"full-sequence" #("ask huw about the time" "ask huw to show a minute" "ask rosa about her story" "ask rosa about the bell" "ask pio about the demonstration" "ask pio about the hands" "find the start with pio" "check the entrance by porch marker" "check the audience view with huw" "test the order with huw" "practice the handoff with rosa" "try the overlap with rosa" "discuss the sequence with rosa" "ask rosa to show the turn" "go to clock lane" "test the bell line with rosa" "go to queue porch" "ask huw about questions" "ask pio about the last question" "count the minutes with pio" "run the full sequence with huw")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

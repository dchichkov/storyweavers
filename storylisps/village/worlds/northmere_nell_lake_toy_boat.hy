"Two errands at the water."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      boat (v.fact "nell-lake-toy-boat")
      nell (v.fact "nell-lake")
      bryn (v.fact "bryn-lake")
      orla (v.fact "orla-finn")
      home (v.fact "northmere-23-mirror-turn")
      road (v.fact "mirror-turn")
      ground "nell-water-patch"
      sheet "nell-water-sample"
      tray "nell-water-tray"
      board "nell-water-board"
      basin "nell-water-basin"
      saucer "nell-water-saucer"
      stone "nell-water-stone")

(assert (and (= (boat.one "owner") nell.id)
             (= (boat.one "kept-at") home.id)))
(assert (and (= (boat.attribute "base") "wood")
             (= (boat.attribute "trim") "gray")))
(assert (boat.allowed? "shift" nell.id))
(assert (and (= (get nell.fields "pronouns") "she")
             (= (get bryn.fields "pronouns") "they")
             (= (get orla.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")
             (in orla.id (bryn.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("nell-lake-toy-boat" "nell-lake" "bryn-lake"
                     "orla-finn" "northmere-23-mirror-turn" "mirror-turn"))

(defn boat-place [w]
  (at-item w boat.id))

(defn sample-place [w]
  (if (in "send-sample" w.story)
    "Orla has the sample. She has left for the shop."
    (at-item w sheet)))

(defn prediction-state [w]
  (cond
    (or (in "watch-late" w.story) (in "watch-early" w.story))
    "You predicted that the loaded boat would tip over. It leaned, but it stayed afloat."
    (in "predict" w.story)
    "You predicted that the boat would tip over with the stone on it. It has not been tested yet."
    True
    "You have not made a prediction about the stone and the boat."))

(defn test-state [w]
  (cond
    (in "watch-early" w.story)
    "The boat leaned but stayed afloat. Nell lifted it out and holds it; the stone is on the saucer."
    (in "watch-late" w.story)
    "The boat leaned but stayed afloat. It remains in the basin; the stone is on the saucer."
    (or (in "launch-early" w.story) (in "launch-late" w.story))
    "The loaded boat is in the basin. You have not watched the result yet."
    (or (in "load-early" w.story) (in "load-late" w.story))
    "The stone is on the boat, which Nell holds. It has not been launched yet."
    True
    "The stone is on the saucer. Nell has not tested it on the boat."))

(defn errand-state [w]
  (cond
    (in "leave-sample" w.story)
    "Orla left without the sample. It is on the waiting board for Bryn to take later."
    (in "miss-orla" w.story)
    "Orla left without the sample. It is still on the tray."
    (in "send-sample" w.story)
    "Orla left with the sample for the shop. The boat test had to wait."
    (in "hand-sample" w.story)
    "Orla has the sample but has not left yet."
    (in "choose-boat" w.story)
    "You chose the boat test first. Orla has not left yet."
    (in "choose-sample" w.story)
    "You chose the sample first. It has not been handed to Orla yet."
    True
    "Neither errand has been chosen first. Orla is still here."))

(defn deadline-state [w]
  (cond
    (in "send-sample" w.story)
    "Orla has gone with the sample. Nell's test is for after Orla's departure."
    (in "miss-orla" w.story)
    "Orla has gone without the sample. Bryn will need another trip."
    (in "arrange" w.story)
    "Orla will leave when the bell sounds. There is time for one errand first."
    True
    "Bryn has not yet explained when Orla must leave."))

(setv story-type
  (connected-story
    "Nell's Stone and Orla's Bell"
    road.id
    "A gust sends a paper sample sliding across Mirror Turn. It catches at the edge of a little water basin, just short of the wet. Nell holds her wooden toy boat; Bryn reaches for the paper and stops. Orla is ready to walk to the shop. A small bell sounds in the distance, and Orla listens for the next one."
    "Help with the sample and Nell's boat. Decide which can be ready before Orla leaves."
    {"sample-end" #("sample-away" "Orla is on her way with the sample; Nell's boat floats in the basin.")
     "boat-end" #("boat-first" "Nell holds her tested boat; the sample waits on the board for Bryn.")}
    #(
      (Beat "notice" "hear-the-bell" bryn.id
        "Bryn catches the tray before the wind can send it after the paper. ‘That sample is for the shop,’ they say. ‘Orla offered to carry it. Nell also wanted to try her boat before Orla goes, so Orla can see it.’ Nell points at the basin. ‘And the stone! I want to see what the stone does.’"
        "Bryn explains the two errands."
        :pattern "hear the bell with ?thing")

      (Beat "rescue" "rescue-the-sample" sheet
        "You reach the paper before its corner touches the water and lay it on the tray. A blue line runs across the sample, with a small fold at one end. Bryn lets out a breath. ‘That's the one. I thought it was under the tray, not beside it.’ Orla holds the tray steady until the paper stops moving."
        "You moved the sample from the patch to the tray."
        :after #("notice")
        :reveal #(#(sheet tray))
        :pattern "rescue the sample with ?thing")

      (Beat "hear-nell" "hear-the-boat-plan" nell.id
        "Nell holds the brown boat up for you. Its gray trim catches the light; the round wooden edge fits neatly in her hand. ‘The stone goes here,’ she says, pointing to the middle. Bryn thought the wood might be too heavy to float with a stone. Nell isn't sure. She wants to try, not just hear a guess."
        "Nell proposes a test with the stone."
        :after #("notice")
        :pattern "hear the boat plan from ?thing")

      (Beat "predict" "predict-a-tip" nell.id
        "You tell Nell you think the stone will make the boat tip over. She looks at the stone, then turns the boat in her hands. ‘All the way over?’ she asks. You nod. ‘I think it might lean,’ she says, ‘but I don't know about over.’ She keeps the boat in her hands; the stone stays on its saucer."
        "You predicted that the loaded boat would tip over."
        :after #("hear-nell")
        :pattern "predict a tip with ?thing")

      (Beat "arrange" "agree-the-deadline" bryn.id
        "Orla says the next bell is her signal to leave for the shop. She can carry the sample if it is handed to her before then. There is time either to hand it over or to watch Nell's test first, not both. Bryn wants the sample to arrive today; Nell wants Orla to see the boat. Neither has moved the paper yet."
        "The next bell leaves time for one errand first."
        :after #("rescue" "predict")
        :pattern "agree the deadline with ?thing")

      (Beat "choose-sample" "choose-the-sample" bryn.id
        "You choose to send the sample first. Bryn smiles at Orla. ‘That gives you time to reach the shop with it.’ Nell presses her lips together. ‘Then Orla won't see my boat?’ Orla shakes her head. ‘Not this time. Tell me what happened when I see you again.’ The sample remains on the tray."
        "You chose the sample before the boat test."
        :after #("arrange")
        :group "first-errand"
        :pattern "choose the sample with ?thing")

      (Beat "hand-sample" "hand-over-the-sample" orla.id
        "You lift the sample from the tray and hand it to Orla. She takes it by the folded end and holds it against her coat, with the blue line turned inward. ‘I've got it,’ she says. Bryn points out the fold so she can find the right end again. Nell keeps her boat out of the water while Orla waits for the bell."
        "You handed the sample to Orla."
        :after #("choose-sample")
        :reveal #(#(sheet orla.id))
        :pattern "hand the sample to ?thing")

      (Beat "send-sample" "send-orla-on" orla.id
        "The bell sounds again, thin and clear over the street. Orla gives Nell a quick wave and heads along the turn with the sample. ‘Don't let Bryn tell me the result before you do,’ she calls. Nell waves her boat after her, then looks at the basin. Bryn stays beside you, with an empty tray between them and the water."
        "Orla left for the shop with the sample."
        :after #("hand-sample")
        :reveal #(#(orla.id None))
        :pattern "send ?thing on her way")

      (Beat "load-late" "load-after-the-bell" nell.id
        "Nell holds the boat steady while you lift the little stone from the saucer and set it in the middle. The boat dips in her hands. ‘It feels heavier already,’ she says, and gives a small laugh. Bryn bends down to see where the stone rests. The boat is still in Nell's hands, not in the water."
        "You placed the stone on Nell's boat."
        :after #("send-sample")
        :reveal #(#(stone boat.id))
        :pattern "load the boat after the bell with ?thing")

      (Beat "launch-late" "launch-after-the-bell" nell.id
        "Nell lowers the loaded boat into the basin. For a moment her fingers stay at its sides; then she lets go. Water rises against the brown wood, and the gray trim comes close to the surface. Bryn holds their breath. A little ring of water spreads to the edge of the basin, while Nell watches the boat rather than the street."
        "Nell launched the loaded boat after Orla left."
        :after #("load-late")
        :reveal #(#(boat.id basin))
        :pattern "launch the boat after the bell with ?thing")

      (Beat "watch-late" "watch-after-the-bell" nell.id
        "The boat leans under the stone, then settles. It doesn't tip over. ‘You said over,’ Nell reminds you, with a smile. Bryn touches the water beside the boat. ‘I thought the wood and stone would sink. I was wrong too.’ Nell takes the stone off and puts it on the saucer. The boat stays afloat in the basin."
        "The boat stayed afloat; Nell removed the stone."
        :after #("launch-late")
        :reveal #(#(stone saucer))
        :pattern "watch the result after the bell with ?thing")

      (Beat "sample-end" "finish-with-the-floating-boat" bryn.id
        "Bryn watches a little water line shine along the boat's side. ‘Orla can hear about the lean from Nell,’ they say. Nell bends close but doesn't touch the boat again. She starts working out how to show Orla with her hands: one palm flat, then tilted. The empty tray is still beside the basin, and the boat is still afloat."
        "The sample went with Orla; Nell's boat remains afloat."
        :after #("watch-late")
        :pattern "finish by the floating boat with ?thing")

      (Beat "choose-boat" "choose-the-boat" nell.id
        "You choose Nell's test first. She gives Orla a quick smile, and Orla comes close enough to see the basin. Bryn looks toward the bend, then at the sample. ‘I'll have to take it myself if the bell comes before we can hand it over.’ The paper stays on the tray. Nell is still holding the boat."
        "You chose the boat test before the sample."
        :after #("arrange")
        :group "first-errand"
        :pattern "choose the boat with ?thing")

      (Beat "load-early" "load-before-the-bell" nell.id
        "Nell holds the boat steady while you lift the stone from its saucer and set it in the middle. Orla crouches beside the basin. ‘It's a little stone,’ she says, ‘but the boat is little too.’ Nell tips the boat a fraction in her hands, then levels it again. The stone stays in place; the boat is not yet in the water."
        "You placed the stone on Nell's boat."
        :after #("choose-boat")
        :reveal #(#(stone boat.id))
        :pattern "load the boat before the bell with ?thing")

      (Beat "launch-early" "launch-before-the-bell" nell.id
        "Nell lowers the loaded boat into the basin. For a moment she holds its sides; then she lets go. Orla's hair slips forward as she leans in. Water rises against the brown wood, and the gray trim comes close to the surface. The paper is still on the tray, beyond Bryn's elbow. Nobody has handed it to Orla."
        "Nell launched the loaded boat while Orla watched."
        :after #("load-early")
        :reveal #(#(boat.id basin))
        :pattern "launch the boat before the bell with ?thing")

      (Beat "watch-early" "watch-before-the-bell" nell.id
        "The boat leans under the stone, then settles without turning over. ‘Not over!’ Nell says. Bryn laughs. ‘I thought it would sink. I was wrong too.’ Orla sees the lean before Nell lifts the boat out. Nell takes the stone off and puts it back on the saucer, then holds the boat against her coat."
        "Orla saw the boat float; Nell lifted it out."
        :after #("launch-early")
        :reveal #(#(stone saucer) #(boat.id nell.id))
        :pattern "watch the result before the bell with ?thing")

      (Beat "miss-orla" "see-orla-leave" orla.id
        "The bell sounds as Orla stands. Bryn reaches for the sample, but Orla is already turning toward the bend. ‘I'll be late if I wait,’ she says. ‘I'm sorry.’ Bryn lets their hand fall. Orla waves to Nell and goes without the paper. The sample remains on the tray, its folded end lifting slightly in the air."
        "Orla left without the sample."
        :after #("watch-early")
        :reveal #(#(orla.id None))
        :pattern "see ?thing leave without the sample")

      (Beat "leave-sample" "set-the-sample-aside" sheet
        "You move the sample from the tray to the waiting board, under a little raised edge that holds its folded end. Bryn tests the edge with a finger. ‘It can wait there until I can make the trip,’ they say. Nell looks after Orla, then at the boat in her own hands. The tray beside the basin is empty."
        "You moved the waiting sample onto the board."
        :after #("miss-orla")
        :reveal #(#(sheet board))
        :pattern "set the waiting sample on ?thing")

      (Beat "boat-end" "finish-with-the-waiting-sample" bryn.id
        "Bryn traces the blue line in the air above the waiting sample. ‘I'll take it later,’ they say. Nell holds her boat level, then leans it just as it leaned in the water. ‘Orla saw that bit,’ she says. Bryn leans their hand beside hers. The stone rests on its saucer, and the board keeps the sample in sight."
        "The sample waits for Bryn; Nell holds her tested boat."
        :after #("leave-sample")
        :pattern "finish by the waiting sample with ?thing")

      (Beat "ask-trim" "ask-about-the-gray-trim" nell.id
        "Nell points out the gray trim against the brown wood. ‘That's the bit I watch near the water,’ she says. She runs one finger in the air along the round edge, without asking you to take the boat. ‘It's my boat. I can hold it.’ Her low voice gets louder on the last word, and Bryn smiles at her."
        "Nell described the trim and kept her boat."
        :after #("hear-nell")
        :pattern "ask ?thing about the gray trim")

      (Beat "ask-fold" "ask-about-the-fold" bryn.id
        "Bryn shows you the fold with a bend of their finger. ‘That end was folded before the wind got the paper. The blue line is the part I want the shop to see.’ They shake their head. ‘I shouldn't have put the tray so close to the basin.’ A little water taps the side of the basin as they speak."
        "Bryn explained the fold and their mistake."
        :after #("notice")
        :pattern "ask ?thing about the folded end")

      (Beat "ask-orla" "ask-about-the-walk" orla.id
        "Orla points along Mirror Turn toward the bend. ‘I can take the sample on my way,’ she says. ‘I can't wait after the bell and still get there when I planned.’ She glances at Nell. ‘I would like to see the boat too.’ Her voice is soft, but Nell hears and raises her hand in a small wave."
        "Orla explained her walk and her wish to see the boat."
        :after #("notice")
        :pattern "ask ?thing about her walk")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {nell.id road.id bryn.id road.id orla.id road.id}
    :props {boat.id nell.id ground road.id sheet ground tray road.id
            board road.id basin road.id saucer road.id stone saucer}
    :local {
      ground (Entity "feature" "the dry patch" #("patch")
               "A dry patch of paving beside the basin.")
      sheet (Entity "feature" "the sample sheet" #("sample" "sheet")
              "A paper sample with a blue line and a folded end.")
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray beside the water basin.")
      board (Entity "feature" "the waiting board" #("board")
              "A board with a raised edge that can hold the sample's folded end.")
      basin (Entity "feature" "the water basin" #("basin")
              "A shallow basin of water with room for Nell's boat.")
      saucer (Entity "feature" "the stone saucer" #("saucer")
               "A small saucer beside the basin.")
      stone (Entity "feature" "the little stone" #("stone")
              "A small smooth stone for Nell's test.")}
    :fixtures [boat.id ground sheet tray board basin saucer stone]
    :open-holders {ground "on" tray "on" board "on" basin "in"
                   saucer "on" boat.id "on"}
    :aliases {nell.id #("nell") bryn.id #("bryn") orla.id #("orla")
              boat.id #("boat" "toy boat")}
    :answers {"where is the boat" boat-place
              "where is the sample" sample-place
              "what was my prediction" prediction-state
              "what happened in the test" test-state
              "what happened to the errands" errand-state
              "when does orla leave" deadline-state}
    :village v))

(setv common
  #("hear the bell with bryn"
    "where is the sample"
    "rescue the sample with sample"
    "where is the sample"
    "hear the boat plan from nell"
    "predict a tip with nell"
    "agree the deadline with bryn"))

(setv sample-route
  #("choose the sample with bryn"
    "where is the sample"
    "hand the sample to orla"
    "where is the sample"
    "send orla on her way"
    "where is the sample"
    "what happened in the test"
    "load the boat after the bell with nell"
    "what happened in the test"
    "where is the boat"
    "launch the boat after the bell with nell"
    "where is the boat"
    "watch the result after the bell with nell"
    "what was my prediction"
    "finish by the floating boat with bryn"))

(setv boat-route
  #("choose the boat with nell"
    "what happened in the test"
    "load the boat before the bell with nell"
    "what happened in the test"
    "where is the boat"
    "launch the boat before the bell with nell"
    "where is the boat"
    "watch the result before the bell with nell"
    "where is the boat"
    "see orla leave without the sample"
    "where is the sample"
    "set the waiting sample on sample"
    "where is the sample"
    "finish by the waiting sample with bryn"))

(setv walkthroughs
  {"sample-end" (+ common sample-route)
   "boat-end" (+ common boat-route)})

(setv optional-walkthroughs
  {"sample-end" (+ common
                   #("ask nell about the gray trim"
                     "ask bryn about the folded end"
                     "ask orla about her walk")
                   sample-route)
   "boat-end" (+ common
                 #("ask nell about the gray trim"
                   "ask bryn about the folded end"
                   "ask orla about her walk")
                 boat-route)})

"A quiet listening game with Fern safely at home."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) fern (village.fact "alderbank-fern") cup (village.fact "alderbank-fern-seed-cup")
      morgan (village.fact "morgan-dill") ada (village.fact "ada-firth") home (village.one fern.id "home")
      street (village.one home.id "street") mat "fern-listening-mat" card "fern-listening-card" sign "fern-quiet-sign")
(assert (= (fern.one "owner") morgan.id))
(assert (= (cup.one "owner") morgan.id))
(assert (= (cup.one "used-with") fern.id))
(assert (= (get fern.fields "species") "canary"))
(assert (cup.allowed? "shift" morgan.id))
(assert (in ada.id (morgan.targets "neighbor")))
(setv entry-room street.id anchor-facts #("alderbank-fern" "alderbank-fern-seed-cup" "morgan-dill" "ada-firth" "alderbank-27-alder-close" "alder-close"))
(defn result [w]
 (cond (in "listen-finished" w.story) "The group waited quietly outside. Fern sang once from inside, and Ada marked one heard song on the card."
       (in "draw-finished" w.story) "The group made a picture from Morgan's earlier account. The card says it was remembered, not heard today."
       True "The group has not yet finished its listening or drawing plan for the child."))
(defn bird [w] "Fern is at home with Morgan's seed cup. Morgan looks after both; the visitors remain outside.")
(setv story-type
 (connected-story "A Song If It Comes" street.id
  "Morgan stands outside their home on Alder Close with Ada. Fern, Morgan's canary, is safely inside. Ada would like to show a child how to listen for a bird without making it sing on command. Morgan says Fern may sing or may stay quiet. The group can wait for a short time or make a picture from something Morgan remembers hearing."
  "Choose a way to learn about Fern, respect the bird's own pace, and record only what the group knows."
  {"listen-finished" #("heard-one-song" "The group recorded one song heard during the wait.") "draw-finished" #("remembered-song" "The group made a picture from an earlier memory.")}
  #((Beat "hear-owner" "ask-fern" morgan.id
      "Morgan points to the window without asking anyone to approach it. ‘Fern is my canary. The seed cup stays inside with Fern, and I look after it.’ Ada asks if Fern will sing for the child. ‘Perhaps. A quiet bird has not failed a game,’ Morgan says. ‘We can wait a little, or I can tell you about a song I heard earlier.’"
      "Morgan explained that Fern may sing or remain quiet and will stay safely inside." :pattern "ask ?thing about fern")
    (Beat "hear-ada" "ask-ada" ada.id
      "Ada wants the child to learn that listening is different from calling for an answer. ‘We could count one quiet wait and stop, even if we hear nothing.’ Morgan offers another idea: draw the rise and fall of a song they remember, then label it as a memory. Ada likes both. She asks you to help choose before the group starts, because the rules for a quiet wait differ from the rules for a drawing."
      "Ada wants a lesson in patient listening; Morgan offers a remembered-song drawing." :after #("hear-owner") :pattern "ask ?thing what she hopes to teach")
    (Beat "ask-cup" "ask-cup" morgan.id
      "Ada asks whether the seed cup is part of the game. Morgan says it belongs to them and is used with Fern, but it stays inside with the bird. ‘I look after it; we do not need to move it to listen.’ Ada repeats the point for the child: the group is visiting the street, not entering the house or handling Fern's things. Morgan says that leaves Fern's familiar place undisturbed."
      "Morgan keeps Fern's seed cup inside and remains responsible for it." :after #("hear-ada") :pattern "ask ?thing about the seed cup")
    (Beat "ask-quiet" "ask-quiet" ada.id
      "Ada explains why she will not promise that Fern sings. ‘If I say a song must happen, a child may think we should make more noise until it does. If I say we can notice what happens, quiet has a place too.’ Morgan says a remembered drawing is also honest if its label says where it came from. They leave the choice open."
      "Ada wants quiet to count as an observation rather than a failure." :after #("hear-ada") :pattern "ask ?thing why quiet matters")
    (Beat "ask-home" "ask-home" morgan.id
      "Morgan describes the place inside only as much as needed: Fern is at home, with the seed cup nearby, and the visitors cannot see the bird from their place on the pavement. Ada asks if opening the door would help. Morgan says no; their plan is to leave Fern in familiar surroundings and listen from outside. Ada agrees to explain that boundary before the child arrives."
      "Morgan chose to leave Fern in familiar surroundings while the group remains outside." :after #("hear-ada") :pattern "ask ?thing about the bird home")
    (Beat "ask-count" "ask-count" ada.id
      "Ada opens her hand and says that a count of one needs a unit. ‘One song in one minute is different from one song all morning.’ Morgan suggests writing the length beside the mark rather than on the back of the card. Ada likes that a reader can see the number and its limit together. They practice saying it aloud without making a claim about the rest of the day."
      "Ada will put the duration beside any count of songs." :after #("hear-ada") :pattern "ask ?thing how to count")
    (Beat "ask-label" "ask-label" morgan.id
      "Morgan explains that a memory may change a little when told again. ‘I can tell you the parts I remember, but I cannot promise this line is a recording.’ Ada asks whether a picture can still be useful. ‘Yes, if we say what it is,’ Morgan replies. They decide that a reader should be able to tell who remembers the sound and whether it was heard today."
      "Morgan distinguishes a remembered picture from a recording." :after #("hear-ada") :pattern "ask ?thing about a memory")
    (Beat "ask-road" "ask-road" ada.id
      "A neighbor walks past and Ada makes room. ‘Whatever we choose, we should leave this part of the pavement free,’ she says. Morgan indicates the gate as well. They agree that no card, mat, or listener needs to cover the way in. The neighbor thanks them and keeps walking; the group returns to its plan without calling after them."
      "The group will keep the public pavement and gate clear." :after #("hear-ada") :pattern "ask ?thing about the pavement")
    (Beat "ask-choice" "ask-choice" morgan.id
      "Ada asks whether choosing one plan means the other is forbidden. Morgan shakes their head. ‘We can do it another day. Today we should keep the two accounts apart: a wait has a start and an end; a drawing is my memory.’ Ada repeats the choices back, and Morgan confirms them. They leave space for you to choose which activity the child will try first."
      "Morgan separates a timed observation from a remembered drawing." :after #("hear-ada") :pattern "ask ?thing how the plans differ")
    (Beat "choose-listen" "choose-listen" ada.id
      "You choose a short quiet wait. Ada puts a small mat on the public pavement, clear of the gate. Morgan agrees on a single minute and asks everyone not to tap the window or call to Fern. The drawing can still happen another day; for now the card will record only a sound actually heard during this wait."
      "The group chose one quiet minute without calling or tapping." :after #("hear-ada") :group "approach" :reveal #(#(mat street.id) #(card mat)) :pattern "choose a quiet wait with ?thing")
    (Beat "listen-place" "check-place" mat
      "You stand on the mat and check that people can still pass. Ada moves it a little away from the gate. Morgan stands where they can see the window without blocking anyone's view of the street. ‘If Fern is quiet, we will write zero,’ Ada says. ‘That is still a useful result.’ The card has a clear space for a count, not a promise of a song."
      "The quiet wait has a clear place and allows a count of zero." :after #("choose-listen") :pattern "check the listening place on ?thing")
    (Beat "listen-rule" "practice-wait" ada.id
      "Ada raises one finger for the start and lowers it for the end. The first practice is silent and short. Morgan points out that a passing voice could sound like a bird if the group guesses too quickly. They agree to count only a sound they recognize as Fern's song, and to leave a question mark if they are unsure. Ada puts the card beside the mat."
      "The group practiced a silent start and agreed not to guess at uncertain sounds." :after #("listen-place") :pattern "practice the wait with ?thing")
    (Beat "listen-signal" "agree-signal" morgan.id
      "Morgan asks what Ada will do if someone needs to stop before the minute is over. Ada holds up an open hand. ‘We can stop and write that the wait was shortened. We do not need an explanation.’ Morgan likes that the same sign works without speaking toward the window. They try the start, the stop, and the end once, without starting the real count."
      "The group agreed on a quiet signal to stop the wait early if needed." :after #("listen-rule") :pattern "agree a stop signal with ?thing")
    (Beat "listen-note" "prepare-count" card
      "Ada draws one box for the wait and leaves room for a number or question mark. Morgan asks her to add ‘one minute’ so that a future reader does not mistake the count for the number of songs in a whole day. She writes the time beside the box. The group checks that the pencil will not make a loud tap on the mat."
      "The count card records the length of the wait and allows uncertainty." :after #("listen-signal") :pattern "prepare a count on ?thing")
    (Beat "listen-finished" "listen" mat
      "Ada raises her finger. A cart rolls past, and the group lets it go without marking the card. Then one clear song comes from inside Morgan's home. Ada waits for the end of the minute before writing one mark. Morgan smiles. ‘Fern chose the time.’ Nobody taps the window for another. The mat is folded away and the card says one song was heard during one wait."
      "The group heard and recorded one song in the agreed quiet minute." :after #("listen-note") :reveal #(#(mat ada.id) #(card ada.id)) :pattern "listen from ?thing")
    (Beat "choose-draw" "choose-draw" morgan.id
      "You choose Morgan's remembered song. Morgan draws a line that rises, rests, and falls on a blank card. Ada writes ‘Morgan remembers’ above it. The group will not count today's sounds during this version; it is a picture of an earlier experience, not evidence that Fern sang at a particular moment now."
      "Morgan began a drawing labeled as a memory, with no claim about today's sounds." :after #("hear-ada") :group "approach" :reveal #(#(card street.id)) :pattern "choose a remembered song with ?thing")
    (Beat "draw-question" "ask-shape" morgan.id
      "Ada asks whether the line shows how loud the song was. ‘No,’ Morgan says. ‘I drew it going up because the note seemed to rise, not because it got louder.’ Ada adds two small marks for the pause. They agree the drawing is a way to talk about what Morgan recalls, rather than a full copy of the sound."
      "Morgan's rising line represents a change in the note, not loudness." :after #("choose-draw") :pattern "ask ?thing about the drawn line")
    (Beat "draw-label" "label-memory" ada.id
      "You ask Ada to read the card as if she had not been present. She says, ‘Fern sang like this today.’ Morgan points to the words at the top. Ada revises: ‘Morgan remembers a song with a rise, a pause, and a fall.’ She makes the word ‘remembers’ larger and puts the card where a child can see it without approaching the window."
      "Ada revised the label so the picture is clearly an earlier memory." :after #("draw-question") :pattern "check the memory label with ?thing")
    (Beat "draw-second" "compare-memory" ada.id
      "Ada draws her own line for a sound she remembers from the lane: it starts low, rises briefly, then ends. She almost labels it as Fern's song. Morgan asks whose memory it is. ‘Mine, and it was a cart wheel,’ Ada says, changing the label. The two lines can look alike without being the same sound. That makes the words beside each picture useful."
      "Ada compared a cart sound with Morgan's remembered bird song and labeled each source." :after #("draw-label") :pattern "compare another memory with ?thing")
    (Beat "draw-place" "find-drawing-place" morgan.id
      "Morgan points to a place on the public pavement where the child can see the card without crowding the home window. Ada holds the card there and checks that she can still read ‘Morgan remembers’. A neighbor passes between the group and the gate without needing to stop. Morgan thanks Ada for making the drawing a way to look at the card, not a reason to call to Fern."
      "The group found a clear viewing place away from Fern's window." :after #("draw-second") :pattern "find a place for the drawing with ?thing")
    (Beat "draw-finished" "show-drawing" card
      "Ada follows the line with a finger and asks Morgan where the pause belongs. Morgan points between the two marks. ‘That is how I remember it,’ they say. Ada invites the child to draw a different line from a sound they remember. Fern remains inside; the finished card does not say whether Fern sang during the drawing."
      "Ada used Morgan's remembered line to invite a separate drawing." :after #("draw-place") :reveal #(#(card ada.id)) :pattern "show ?thing"))
  :rooms [street.id] :cast {morgan.id street.id ada.id street.id}
  :props {mat None card None sign None}
  :local {mat (Entity "feature" "the listening mat" #("mat") "A place to wait without blocking the gate.") card (Entity "item" "the listening card" #("card") "A card for a count or a remembered line.") sign (Entity "item" "the quiet sign" #("sign") "A reminder to wait without calling.")}
  :fixtures [mat card sign] :open-holders {mat "on"} :aliases {morgan.id #("morgan") ada.id #("ada")}
  :answers {"what happened with fern" result "where is fern" bird "where is the listening card" (fn [w] (at-item w card)) "where is the listening mat" (fn [w] (at-item w mat))} :village village))
(setv walkthroughs {"listen-finished" #("ask morgan about fern" "ask ada what she hopes to teach" "choose a quiet wait with ada" "check the listening place on mat" "practice the wait with ada" "agree a stop signal with morgan" "prepare a count on card" "listen from mat")
 "draw-finished" #("ask morgan about fern" "ask ada what she hopes to teach" "choose a remembered song with morgan" "ask morgan about the drawn line" "check the memory label with ada" "compare another memory with ada" "find a place for the drawing with morgan" "show card")})
(setv optional-walkthroughs {"listen-finished" #("ask morgan about fern" "ask ada what she hopes to teach" "ask morgan about the seed cup" "ask ada why quiet matters" "ask morgan about the bird home" "choose a quiet wait with ada" "check the listening place on mat" "practice the wait with ada" "agree a stop signal with morgan" "prepare a count on card" "listen from mat")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

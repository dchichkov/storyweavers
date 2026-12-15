"An imaginary parcel takes a real turn on Red Sill."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "maplefold-31-red-sill")
      street (v.fact "red-sill")
      ron (v.fact "ron-ford")
      tom (v.fact "tom-soto")
      shop (v.fact "acorn-woodshop")
      child "sill-post-nell"
      patch "sill-post-patch"
      board "sill-post-board"
      boat "sill-post-boat"
      tray "sill-post-tray"
      parcel "sill-post-parcel"
      ticket "sill-post-ticket")

(assert (and (= (get home.fields "access") "family")
             (= (home.attribute "trim") "blue")))
(assert (in ron.id (home.targets "residents")))
(assert (and (= (get ron.fields "pronouns") "he")
             (= (get tom.fields "pronouns") "he")
             (in tom.id (ron.targets "neighbor"))))
(assert (and (= (street.attribute "access") "open")
             (= (get street.fields "surface") "paved")))
(assert (and (= (get shop.fields "access") "staff")
             (= (shop.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("maplefold-31-red-sill" "red-sill" "ron-ford"
                     "tom-soto" "acorn-woodshop"))

(defn parcel-place [w]
  (at-item w parcel))

(defn ticket-place [w]
  (at-item w ticket))

(defn boat-state [w]
  (if (.get w.story "rub-mark")
    "Tom rubbed the damp mark and made a tear in a little corner. The boat can still hold the parcel, but its edge is soft."
    "The paper boat has a damp mark. Nobody has rubbed it yet."))

(defn promise-state [w]
  (if (.get w.story "hear-promise")
    "Ron promised Nell that he would leave the blue ticket for her to move, and ask a visitor to do the same. Nell has not given that part of the game away."
    "Ron remembers a promise about the blue ticket. Nell can tell you what it was."))

(defn route-state [w]
  (cond
    (.get w.story "shop-end")
    "The parcel is at the little shop. Nell's ticket is there too."
    (.get w.story "boat-end")
    "The parcel and Nell's ticket are aboard the paper boat."
    (.get w.story "choose-shop")
    "You chose the shop. The choice itself did not move the parcel."
    (.get w.story "choose-boat")
    "You chose the boat. The choice itself did not move the parcel."
    True "Nell has offered you the choice of a boat journey or a little shop, but you have not chosen yet."))

(defn game-state [w]
  (cond
    (.get w.story "shop-end")
    "Nell has opened her little shop. The parcel is waiting in its tray."
    (.get w.story "boat-end")
    "Nell has given the paper boat a destination. The parcel is aboard."
    (.get w.story "offer-part")
    "Nell wants you to decide where the parcel goes. She will move her own ticket."
    (.get w.story "answer-alarm")
    "Nell is making a shop and a journey out of paper. Her parcel has fallen before either can begin."
    True
    "Nell's paper parcel has fallen out of her boat. Her game has come to a sudden stop."))

(setv story-type
 (connected-story
  "Nell's Parcel at the Blue Trim"
  street.id
  "A paper boat tips on Red Sill, and a little parcel rolls onto the paving. ‘My shop has fallen into the sea!’ cries Nell. She is a child visiting Ron and Tom outside 31 Red Sill. A blue ticket waits on her card board; Ron remembers a promise about who may move it. Nell points at you. ‘You can decide where my parcel goes.’"
  "Help Nell decide the parcel's part in her game, while leaving her ticket for her to move."
  {"boat-end" #("parcel-by-boat" "The paper boat waits with its small cargo on the street.")
   "shop-end" #("parcel-in-shop" "The little shop is open on the street, with the parcel in its tray.")}
  #(
   (Beat "answer-alarm" "answer-alarm" child
    "‘The sea is this bit of paving,’ Nell says, pointing at the clear patch. ‘The boat was going to my shop, but the parcel jumped out before I could say land.’ She crouches beside it without picking it up. Ron's quick smile gives way to a careful look at the paper. Tom says, ‘That is a very short sea.’ Nell tells him it can be as big as she needs."
    "Nell showed you where the parcel fell."
    :pattern "answer the alarm with ?thing")

   (Beat "remember-ticket" "remember-ticket" ron.id
    "Ron looks from Nell's blue ticket to the parcel. ‘I remember what I said about that ticket,’ he tells her. His voice is quiet enough that she leans closer. ‘I won't lift it for you, even when I think I know where you want it.’ Nell presses a finger beside the ticket, not on it. ‘And you said you'd tell visitors,’ she adds. Ron nods."
    "Ron remembered his promise to Nell."
    :after #("answer-alarm")
    :pattern "remember the ticket with ?thing")

   (Beat "rub-mark" "rub-mark" tom.id
    "Tom spots a damp mark on the boat. ‘I can get that off,’ he says, and rubs it with one finger. The paper catches, and a little corner tears. He stops at once. Nell's mouth opens; then she bends down to see. ‘Oh,’ Tom says. ‘I thought it was only a mark.’ The boat still has room for the parcel, though the torn edge is soft."
    "Tom rubbed the damp boat and made a tear in its corner."
    :after #("remember-ticket")
    :pattern "inspect the damp mark with ?thing")

   (Beat "hear-promise" "hear-promise" child
    "Nell points to the blue ticket on her board. ‘Ron promised he'd leave it for me to move, and ask anyone visiting to leave it too. It's my ticket, and I want to be the one who sends it.’ Ron says he remembers now. Nell offers you the parcel instead. ‘You can move that when you've chosen. You don't have to wait for me to carry it.’"
    "Nell explained who may move the ticket and offered you the parcel."
    :after #("rub-mark")
    :pattern "hear the promise from ?thing")

   (Beat "offer-part" "offer-part" child
    "Nell turns the tray so its open side faces the parcel. ‘This can be my shop. Or the boat can take the parcel to an island with no shops at all.’ She likes both ideas and cannot settle on one. ‘You decide which story we play today. Then put the parcel where it belongs. I'll send the ticket after it.’ Ron waits for your answer."
    "Nell gave you the choice of shop or boat."
    :after #("hear-promise")
    :pattern "accept the parcel game from ?thing")

   (Beat "choose-boat" "choose-boat" ron.id
    "‘The boat,’ you tell Ron. Nell gives a small hop. ‘Then the shop is closed today, and the island needs a delivery!’ Tom holds his hands behind his back and watches the soft corner. Ron points to the parcel on the patch. ‘The captain still has to load it,’ he says. Nell has given you that job; the parcel has not moved yet."
    "You chose the boat; the parcel is still on the patch."
    :after #("offer-part") :group "parcel-route"
    :pattern "choose the boat with ?thing")

   (Beat "load-boat" "load-boat" parcel
    "You lift the little parcel and set it in the middle of the paper boat, away from the torn corner. The boat bends under it, then stays open. Nell leans close enough to see the string. ‘The island can have that,’ she says. Tom lets out a breath and grins. The patch is empty now; the parcel is plainly visible on the boat."
    "You moved the parcel from the patch to the boat."
    :after #("choose-boat") :reveal #(#(parcel boat))
    :pattern "load the boat with ?thing")

   (Beat "make-sail" "make-sail" child
    "Nell folds one edge of the boat up like a sail, keeping her fingers away from the torn corner. ‘It doesn't have to be fast,’ she says. ‘The island can wait for it.’ Tom offers to blow, then catches himself and asks first. Nell laughs and says no: she wants the parcel to arrive in the same place it started, until the ticket is ready or longer."
    "Nell made a sail and kept the boat still."
    :after #("load-boat")
    :pattern "make a sail with ?thing")

   (Beat "send-boat-ticket" "send-boat-ticket" child
    "Nell lifts the blue ticket from the board herself. She pauses with it above the boat, as if listening for a call from the island, then lays it beside the parcel. ‘That's the passenger,’ she says. Ron keeps his hands at his sides. The ticket and the parcel can both be seen on the boat; the board has no ticket on it now."
    "Nell moved her ticket from the board to the boat."
    :after #("make-sail") :reveal #(#(ticket boat))
    :pattern "send the boat ticket with ?thing")

   (Beat "boat-end" "boat-end" ron.id
    "Ron bends toward the little boat. ‘Can the passenger see the island?’ he asks. Nell moves her head until her eye is level with the blue ticket. ‘Yes. It's right there, past Tom's boot.’ Tom moves his boot a little and gives the island a much wider shore. Nobody touches the boat. Nell calls out, ‘Land ahead!’ in a voice fit for a much larger sea."
    "Nell's boat is ready for its imaginary arrival."
    :after #("send-boat-ticket")
    :pattern "greet the island with ?thing")

   (Beat "choose-shop" "choose-shop" ron.id
    "‘The shop,’ you tell Ron. Nell draws a breath as if she is about to call out a sale, then covers her mouth. ‘Not open yet,’ she whispers. Tom points to the empty tray. ‘The shop needs something to sell.’ Nell says the parcel can be its first thing. It remains on the patch until you put it in the tray."
    "You chose the shop; the parcel is still on the patch."
    :after #("offer-part") :group "parcel-route"
    :pattern "choose the shop with ?thing")

   (Beat "stock-shop" "stock-shop" parcel
    "You lift the little parcel and set it in Nell's open tray. It settles against one side, with its string still tied. Nell peers over the edge. ‘That is a very good shop,’ she says, although there is only one thing in it. Tom asks how much it costs. ‘You have to wait until I open,’ she tells him. The patch is empty."
    "You moved the parcel from the patch to the tray."
    :after #("choose-shop") :reveal #(#(parcel tray))
    :pattern "stock the shop with ?thing")

   (Beat "make-door" "make-door" child
    "Nell stands two fingers at the edge of the tray. ‘These are the doors,’ she says, and brings them together. Tom puts on a stern face and waits outside her fingers. ‘Do you have anything for a very hungry customer?’ he asks. ‘Maybe,’ says Nell. She opens one finger a little, sees him peering in, and closes it again. ‘The ticket comes first.’"
    "Nell made an imaginary shop door and kept Tom waiting."
    :after #("stock-shop")
    :pattern "make a shop door with ?thing")

   (Beat "send-shop-ticket" "send-shop-ticket" child
    "Nell picks her blue ticket up from the board herself and lays it in the tray beside the parcel. ‘That's the shop sign,’ she says. Ron reads the blank side aloud: ‘Open when Nell says so.’ Nell turns the ticket over, though that side is blank too. The board is clear of the ticket, and both ticket and parcel are visible in the tray."
    "Nell moved her ticket from the board to the tray."
    :after #("make-door") :reveal #(#(ticket tray))
    :pattern "send the shop ticket with ?thing")

   (Beat "shop-end" "shop-end" tom.id
    "Nell opens her finger doors. Tom lowers his head and asks for the parcel. ‘One song, please,’ says the keeper of the shop. He gives her two quiet notes and stops, looking at Ron for help. Ron adds a third, rather louder one. Nell laughs so hard that the doors fall open. ‘A sale!’ she cries, but she leaves the parcel in its tray for the next customer to see."
    "Nell opened her imaginary shop with the parcel in its tray."
    :after #("send-shop-ticket")
    :pattern "visit the open shop with ?thing")

   (Beat "ask-house" "ask-house" ron.id
    "Ron glances back toward his home, where the blue trim stands out around the wide window. ‘I can see the game from here,’ he says, ‘and I can hear it even better.’ Nell calls that the window is now a great glass hill. Ron considers it. ‘A hill that lets me see both sides? I think your map has room for that.’ He stays beside the others."
    "Ron noticed the game beside his home."
    :after #("answer-alarm")
    :pattern "ask ?thing about the blue trim")

   (Beat "ask-rubbing" "ask-rubbing" tom.id
    "‘I was trying to make the boat look better,’ Tom says, showing you the finger he used. ‘I didn't think the paper was damp enough to catch.’ He looks at the little torn corner, then at Nell. ‘Next time I'll ask before I try to fix your things.’ Nell says he can still be a customer or an island visitor. Tom looks pleased with both jobs."
    "Tom explained why he rubbed the boat."
    :after #("rub-mark")
    :pattern "ask ?thing about the torn corner")

   (Beat "ask-ticket" "ask-ticket" child
    "‘The ticket can be a passenger or a sign,’ Nell says. ‘I haven't drawn either on it, so it can change when I want.’ She holds up two fingers for the two jobs. ‘But it's still my ticket. Ron said he'd leave it for me, and tell visitors too.’ She folds her fingers down again. ‘You get a different job, and it's an important one.’"
    "Nell explained the two possible parts of the ticket."
    :after #("hear-promise")
    :pattern "ask ?thing about the blue ticket")

   (Beat "ask-shop-game" "ask-shop-game" child
    "‘My shop doesn't sell the same things every day,’ Nell says. ‘Once it had clouds for sale, but Tom said he couldn't carry one home.’ Tom says a cloud would fit in a very large bag. Nell shakes her head. ‘Not if rain fell.’ She likes making up what the customer must pay, too. It might be a song, a funny word, or a promise to come back."
    "Nell described the changing shop in her game."
    :after #("offer-part")
    :pattern "ask ?thing about her shop")

   (Beat "ask-visitor" "ask-visitor" ron.id
    "Ron says he likes being able to watch a story take a turn he did not choose. ‘I used to think a visitor had to be the customer,’ he says. ‘Nell has given you more to do than that.’ Nell says a customer can have a turn another day. Ron smiles at her. ‘Then I won't tell our visitor which way I would send it.’"
    "Ron welcomed the visitor's part in Nell's game."
    :after #("offer-part")
    :pattern "ask ?thing about the visitor")

   (Beat "ask-sea" "ask-sea" tom.id
    "Tom crouches to put his eyes near the paving. ‘From down here, that patch really is a very big sea,’ he says. Nell joins him and points out an imaginary wave near a pale stone. Tom points at another stone. ‘Is that an island?’ ‘Not unless we need one,’ Nell says. He agrees to leave it a stone until the story has a use for it."
    "Tom and Nell found shapes in the paving."
    :after #("answer-alarm")
    :pattern "find the sea with ?thing")
   )
  :rooms [street.id home.id shop.id]
  :closed [home.id shop.id]
  :cast {ron.id street.id tom.id street.id child street.id}
  :props {patch street.id board street.id boat street.id tray street.id
          parcel patch ticket board}
  :local {child (Entity "person" "Nell" #("nell")
                 "A child with a lively voice and a paper game.")
          patch (Entity "feature" "the clear patch" #("patch")
                 "A clear patch beside the paved walk.")
          board (Entity "feature" "the card board" #("board")
                 "A flat piece of card with pencil lines on it.")
          boat (Entity "feature" "the paper boat" #("boat")
                "A small paper boat with folded sides.")
          tray (Entity "feature" "the shop tray" #("tray")
                "An open cardboard tray for Nell's game.")
          parcel (Entity "feature" "the little parcel" #("parcel")
                  "A little paper parcel tied with string.")
          ticket (Entity "feature" "the blue ticket" #("ticket")
                  "Nell's blue ticket has a blank side and another blank side.")}
  :fixtures [patch board boat tray parcel ticket]
  :open-holders {patch "on" board "on" boat "on" tray "in"}
  :aliases {ron.id #("ron") tom.id #("tom")}
  :answers {"where is the parcel" parcel-place
            "where is the ticket" ticket-place
            "what happened to the boat" boat-state
            "what did ron promise" promise-state
            "which route did i choose" route-state
            "what is nell playing" game-state}
  :village v))

(setv common
 #("answer the alarm with nell"
   "remember the ticket with ron"
   "inspect the damp mark with tom"
   "hear the promise from nell"
   "accept the parcel game from nell"))

(setv boat-route
 #("choose the boat with ron"
   "where is the parcel"
   "load the boat with parcel"
   "where is the parcel"
   "make a sail with nell"
   "where is the parcel"
   "where is the ticket"
   "send the boat ticket with nell"
   "where is the parcel"
   "where is the ticket"
   "greet the island with ron"))

(setv shop-route
 #("choose the shop with ron"
   "where is the parcel"
   "stock the shop with parcel"
   "where is the parcel"
   "make a shop door with nell"
   "where is the parcel"
   "where is the ticket"
   "send the shop ticket with nell"
   "where is the parcel"
   "where is the ticket"
   "visit the open shop with tom"))

(setv walkthroughs
 {"boat-end" (+ common boat-route)
  "shop-end" (+ common shop-route)})

(setv optional-common
 (+ common
    #("ask ron about the blue trim"
      "ask tom about the torn corner"
      "ask nell about the blue ticket"
      "ask nell about her shop"
      "ask ron about the visitor"
      "find the sea with tom"
      "what happened to the boat"
      "what did ron promise")))

(setv optional-walkthroughs
 {"boat-end" (+ optional-common boat-route)
  "shop-end" (+ optional-common shop-route)})

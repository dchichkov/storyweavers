(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shed (v.fact "willow-fuel-shed")
      street (v.fact "willow-run")
      road (v.fact "leat-road")
      liv (v.fact "liv-aster")
      mo (v.fact "mo-aster"))

(assert (= (get shed.fields "access") "staff"))
(assert (shed.allowed? "manage" liv.id))
(assert (and (= (shed.one "street") street.id)
             (in road.id (street.targets "joins"))))
(assert (and (= (get liv.fields "pronouns") "she")
             (= (get mo.fields "pronouns") "they")))
(assert (and (in liv.id (mo.targets "parent"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("willow-fuel-shed" "willow-run" "leat-road" "liv-aster" "mo-aster")
      tray "willow-tale-tray"
      board "willow-tale-board"
      curb "willow-tale-curb"
      card "willow-tale-card"
      boat "willow-tale-boat")

(defn boat-place [w]
  (if (and (= (.get w.positions boat) tray)
           (= (.get w.positions card) tray))
    "The paper boat is hidden under the card on the tray."
    (at-item w boat)))

(defn card-place [w]
  (at-item w card))

(defn bridge-story [w]
  (cond
    (in "lift-card" w.story)
      (+ "Liv's card fell over the boat when she tried to make a bridge. "
         "It has been lifted since then. " (card-place w))
    (in "try-gap" w.story)
      "Liv's card has fallen over the boat. The gap is too low to reach the boat through."
    True
      "Liv's card has fallen over the boat on the tray."))

(defn ending-story [w]
  (cond
    (in "hill-story" w.story)
      "Mo told the ending in which the captain takes the bun up a hill. The boat's present place may have changed since then."
    (in "water-story" w.story)
      "Mo told the ending in which the captain sails the bun home. The boat's present place may have changed since then."
    (in "choose-hill" w.story)
      "Mo has chosen the hill ending, but hasn't told it yet."
    (in "choose-water" w.story)
      "Mo has chosen the ending with the sail, but hasn't told it yet."
    True
      "Mo hasn't chosen an ending for the captain and the bun yet."))

(defn liv-discovery [w]
  (cond
    (in "test-gap" w.story)
      "Liv found that the low gap wouldn't let the boat pass. She has stopped calling it a good bridge."
    (in "lift-card" w.story)
      "Liv saw that her card had covered the boat. She hasn't tested the gap yet."
    (in "try-gap" w.story)
      "Liv saw the attempt fail: the boat was covered and the gap was too low."
    True
      "Liv thought her card would make a bridge, but it fell over the boat."))

(defn captain-state [w]
  (cond
    (in "hill-story" w.story)
      "In Mo's story the captain has taken the bun up the hill."
    (in "water-story" w.story)
      "In Mo's story the captain has sailed the bun home."
    (in "captain" w.story)
      "The captain has a bun that is much too big for a hat. Mo hasn't finished the story."
    True
      "Mo hasn't yet told you what the captain is carrying."))

(setv story-type
  (connected-story
    "Mo's Captain and the Fallen Bridge"
    street.id
    "A cardboard bridge falls flat with a clap. Mo's little paper boat vanishes under it, and Liv looks at her own hands. ‘I thought it would stand,’ she says. Mo points at the card. ‘The captain is stuck with a very large bun!’ They are playing outside Willow Fuel Shed on Willow Run. A tray and a flat board make two places for their story."
    "Free the paper boat, then help Mo give the captain and the bun an ending."
    {"water-end" #("captain-sails" "Mo's captain has an ending with a sail.")
     "hill-end" #("captain-climbs" "Mo's captain has a hill ending.")}
    #(
      (Beat "invite-story" "invite-story" mo.id
        "Mo gives the fallen card a long look, then gives you a quick smile. ‘The captain was just going to have tea,’ they say. ‘But the bun is bigger than the boat, and now there's a bridge on both of them.’ Liv laughs. ‘I made the bridge. I didn't mean to make a lid.’ Mo asks if you'd like to hear what happens next."
        "Mo invited the visitor into the story."
        :pattern "invite ?thing to tell a story")

      (Beat "try-gap" "try-gap" mo.id
        "You try to send the boat through the little gap at the edge of the card. Your fingertip meets the tray, but the boat is farther in and the card lies too low. Nothing moves. ‘The captain can't get out that way,’ Mo says. Liv bends down too, then admits, ‘I made the gap much smaller than I thought.’"
        "The attempt through the low gap failed."
        :after #("invite-story")
        :pattern "try the gap with ?thing")

      (Beat "lift-card" "lift-card" mo.id
        "You lift the card off the tray and set it on the curb. The little paper boat is there underneath, still folded. Mo gives a shout that turns into a laugh. ‘The captain thought it was night!’ Liv holds one hand over her eyes and says in a deep voice, ‘Is it morning, or is that a bun?’"
        "The card was lifted from the tray to the curb."
        :after #("try-gap")
        :reveal #(#(card curb))
        :pattern "lift the card with ?thing")

      (Beat "captain" "captain" mo.id
        "Mo points to the boat. ‘The captain bought a bun for tea, but it was so big the baker had to roll it down the path.’ They spread their arms wide. ‘The captain tried to wear it as a hat. A bird landed on it and ate the top.’ Liv asks, ‘Was the captain still in the hat?’ ‘Yes,’ says Mo. ‘Very surprised.’"
        "Mo presented the captain and the enormous bun."
        :after #("lift-card")
        :pattern "hear the captain from ?thing")

      (Beat "bridge-mistake" "bridge-mistake" liv.id
        "Liv picks up the story in a low, important voice. ‘Then the captain saw a fine bridge and said, I shall sail under that.’ She glances at the card she had set up. ‘I thought this would stand by itself. It didn't, and I couldn't see the boat at all.’ Mo says the captain has learned to ask a bridge before the captain sails."
        "Liv admitted that her bridge fell and hid the boat."
        :after #("captain")
        :pattern "ask ?thing about the bridge")

      (Beat "test-gap" "test-gap" liv.id
        "Liv bends beside the tray and holds her fingers as low as the fallen edge had been. ‘The boat is taller than that,’ she says. ‘Even if I'd left a little gap, the captain couldn't have sailed through.’ Mo considers this. ‘The bun couldn't either.’ Liv gives a short laugh. ‘Not the bun, of course. I withdraw my fine bridge.’"
        "Liv tested the imagined gap against the boat's height."
        :after #("bridge-mistake")
        :pattern "measure the gap with ?thing")

      (Beat "compare" "compare" mo.id
        "Mo looks from the tray to the flat board a little way off. ‘The tray can be water. The board can be a hill,’ they say. ‘The captain could sail the bun home, or carry it up the hill for a picnic.’ Liv likes the picnic; Mo likes both. They ask you to help them choose, and wait without moving the boat."
        "Mo offered an ending with a sail and a hill ending."
        :after #("test-gap")
        :pattern "weigh the endings with ?thing")

      (Beat "choose-water" "choose-water" mo.id
        "‘The sail,’ Mo says when you point to the tray. They make a soft splash sound and give the captain a voice like Liv's. ‘I have a bun and I know how to use it.’ Liv raises an eyebrow. ‘As a boat?’ ‘That would be another story,’ Mo says. The choice is made; neither of you has moved the paper boat by choosing."
        "Mo chose the ending with the sail without moving the boat."
        :after #("compare") :group "ending-choice"
        :pattern "choose sailing with ?thing")

      (Beat "place-water" "place-water" mo.id
        "You set the paper boat from your hand onto the tray. Mo watches its point face across the little space. ‘That's the water,’ they say. ‘The captain has to go all the way across, even if the bun wants to stay and have another bird on it.’ Liv leans near the tray and makes a gentle sound like water against a boat."
        "The visitor placed the boat on the tray for the ending with the sail."
        :after #("choose-water") :carry #(boat)
        :reveal #(#(boat tray))
        :pattern "sail the boat with ?thing")

      (Beat "water-story" "water-story" mo.id
        "Mo speaks for the captain. ‘No more bridges today. We shall sail around them.’ The bun rolls from one side of the boat to the other, in the story, and the captain calls, ‘Everybody sit still!’ ‘There's only the bun,’ Liv says. ‘That's why it's so hard,’ Mo replies. At last the captain sails the bun home for tea."
        "Mo told the ending with the sail."
        :after #("place-water")
        :pattern "hear the sailing ending from ?thing")

      (Beat "water-end" "water-end" liv.id
        "Liv puts on the captain's deep voice again. ‘One bun, safely home. One hat, slightly eaten.’ Mo laughs so hard they have to start their answer twice. ‘The bun was the hat!’ Liv gives them a bow. ‘Then I shall have tea without a hat.’ Mo tells you that the captain can have a different exciting story another day."
        "Liv and Mo finished the story of the sail."
        :after #("water-story")
        :pattern "finish the sailing tale with ?thing")

      (Beat "choose-hill" "choose-hill" mo.id
        "‘The hill,’ Mo says when you point to the board. ‘The captain can have a picnic at the top.’ Liv smiles. ‘With a very large bun.’ Mo nods. ‘And the bird can come, but it has to ask first.’ They have chosen the hill ending, but the paper boat has not moved just because you pointed."
        "Mo chose the hill ending without moving the boat."
        :after #("compare") :group "ending-choice"
        :pattern "choose the hill with ?thing")

      (Beat "place-hill" "place-hill" mo.id
        "You carry the paper boat across the little distance and set it on the flat board. Mo follows your hand with their eyes. ‘That's the hill now,’ they say. ‘The captain can see the picnic place from here.’ Liv points to a corner of the board and offers to make that the very top. Mo agrees, after a moment of thought."
        "The visitor placed the boat on the board for the hill ending."
        :after #("choose-hill") :carry #(boat)
        :reveal #(#(boat board))
        :pattern "climb the hill with ?thing")

      (Beat "hill-story" "hill-story" mo.id
        "Mo speaks for the captain. ‘This bun is too big to carry, so I shall roll it up the hill.’ Liv asks how anyone can roll a bun uphill. ‘Very slowly,’ Mo says. Halfway up, the bun rolls down again, taking the captain with it. They both laugh as they arrive, then share a picnic at the top with the polite bird."
        "Mo told the hill and picnic ending."
        :after #("place-hill")
        :pattern "hear the hill ending from ?thing")

      (Beat "hill-end" "hill-end" liv.id
        "Liv becomes the bird, with a small, careful voice. ‘May I have a piece, please?’ Mo, as the captain, says, ‘Yes, but not the hat part.’ Liv looks confused. Mo points to their own head, and Liv laughs. ‘Of course. The captain still has to get home.’ Mo gives you a little bow for helping the boat reach the hill."
        "Liv and Mo finished the hill story."
        :after #("hill-story")
        :pattern "finish the hill tale with ?thing")

      (Beat "bird-voice" "bird-voice" mo.id
        "Mo tries the bird's voice: a tiny ‘Please?’ followed by a much louder ‘BUN!’ They clap a hand over their mouth. ‘That was too loud. The captain would fall in.’ Liv suggests that the bird might be very hungry. Mo tries again, quieter this time, and adds a small cough. ‘Now the bird sounds polite.’"
        "Mo tried two voices for the bird."
        :after #("captain")
        :pattern "ask ?thing for the bird voice")

      (Beat "captain-name" "captain-name" mo.id
        "‘Does the captain have a name?’ you ask. Mo thinks for a long moment. ‘Captain Bun,’ they say. Liv points out that this might be confusing for the bird. ‘Good,’ says Mo. ‘The bird can ask, “Are you a captain or a bun?” and the captain can say, “I'm wearing the answer.”’ Liv takes a moment to get the joke, then laughs."
        "Mo named the captain."
        :after #("captain")
        :pattern "ask ?thing for the captain name")

      (Beat "liv-voice" "liv-voice" liv.id
        "Liv demonstrates her captain voice once more, very low and very firm. ‘A captain must never sit on the tea.’ Mo asks what happens if the tea is on a chair. Liv opens her mouth, then closes it. ‘Then the chair is the captain,’ she says. Mo looks very pleased. ‘That can be in the next story.’"
        "Liv invented a firm voice for the captain."
        :after #("captain")
        :pattern "request a captain voice from ?thing")

      (Beat "shed-view" "shed-view" liv.id
        "Liv looks toward the wooden shed and its slate roof. ‘I help look after the place,’ she says. ‘Today we're telling our story out here.’ Mo points out that the captain's boat is made of paper, not wood. ‘A very important difference,’ Liv says. ‘A paper captain must be very careful not to sail into a cup of tea.’"
        "Liv spoke about the shed and the paper boat."
        :after #("lift-card")
        :pattern "ask ?thing about the shed")

      (Beat "bun-size" "bun-size" mo.id
        "Mo holds their hands apart to show the size of the bun, then moves them farther apart. ‘No, bigger than that.’ Liv stretches both arms wide. Mo nods. ‘The baker said it would feed the whole street. The captain said, “Good, I'll have two.”’ Liv asks how the captain paid. ‘With a very big thank you,’ Mo says."
        "Mo described the captain's enormous bun."
        :after #("captain")
        :pattern "ask ?thing how big the bun was")

      (Beat "other-ending" "other-ending" liv.id
        "Liv says a story can have more than one ending, though Mo can tell only one of these at a time. ‘I like the picnic because I want to know whether the bird asks in a polite way. But the one with the sail has a captain going home for tea.’ She grins at Mo. ‘I wouldn't mind hearing either, even more with that captain voice.’"
        "Liv explained why she likes the picnic ending."
        :after #("compare")
        :pattern "ask ?thing which ending she likes")
      )
    :rooms [street.id road.id shed.id]
    :closed [shed.id]
    :cast {liv.id street.id mo.id street.id}
    :props {tray street.id board street.id curb street.id card tray boat tray}
    :local {
      tray (Entity "feature" "the story tray" #("tray")
        "A shallow tray for Mo's story.")
      board (Entity "feature" "the flat board" #("board")
        "A flat board that Mo can use in a story.")
      curb (Entity "feature" "the curb" #("curb")
        "The low curb beside the paved street.")
      card (Entity "feature" "the bridge card" #("card" "bridge")
        "A piece of cardboard Liv used to make a little bridge.")
      boat (Entity "item" "the paper boat" #("boat")
        "A small boat folded from paper.")}
    :fixtures [tray board curb card]
    :open-holders {tray "on" board "on" curb "on"}
    :holder-covers {tray card}
    :aliases {liv.id #("liv") mo.id #("mo")}
    :answers {
      "where is the paper boat" boat-place
      "where is the bridge card" card-place
      "what happened to the bridge" bridge-story
      "how does mos story end" ending-story
      "what did liv discover" liv-discovery
      "what is the captain carrying" captain-state}
    :village v))

(setv common
  #("invite mo to tell a story"
    "try the gap with mo"
    "where is the paper boat"
    "lift the card with mo"
    "where is the paper boat"
    "hear the captain from mo"
    "ask liv about the bridge"
    "measure the gap with liv"
    "weigh the endings with mo"
    "where is the paper boat"))

(setv water-path
  #("choose sailing with mo"
    "where is the paper boat"
    "take paper boat"
    "where is the paper boat"
    "sail the boat with mo"
    "where is the paper boat"
    "hear the sailing ending from mo"
    "finish the sailing tale with liv"))

(setv hill-path
  #("choose the hill with mo"
    "where is the paper boat"
    "take paper boat"
    "where is the paper boat"
    "climb the hill with mo"
    "where is the paper boat"
    "hear the hill ending from mo"
    "finish the hill tale with liv"))

(setv walkthroughs
  {"water-end" (+ common water-path)
   "hill-end" (+ common hill-path)})

(setv long-common
  (+ common
     #("ask mo for the bird voice"
       "ask mo for the captain name"
       "request a captain voice from liv"
       "ask liv about the shed"
       "ask mo how big the bun was"
       "ask liv which ending she likes")))

(setv optional-walkthroughs
  {"water-end" (+ long-common water-path)
   "hill-end" (+ long-common hill-path)})

"A bottle, two voices, and a small audience on Brook Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "rafi-penn-water-bottle")
      rafi (v.fact "rafi-penn")
      jules (v.fact "jules-penn")
      mara (v.fact "mara-venn")
      home (v.fact "alderbank-23-brook-turn")
      road (v.fact "brook-turn")
      shed (v.fact "brook-cycle-shed"))

(assert (and (= (bottle.one "owner") rafi.id)
             (= (bottle.attribute "base") "steel")
             (= (get bottle.fields "slot") "shelf")))
(assert (and (bottle.allowed? "shift" rafi.id)
             (bottle.allowed? "lend" rafi.id)))
(assert (and (= (get rafi.fields "pronouns") "he")
             (= (get jules.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in rafi.id (jules.targets "child"))))
(assert (and (= (get shed.fields "access") "staff")
             (= (shed.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("rafi-penn-water-bottle" "rafi-penn" "jules-penn"
                     "mara-venn" "alderbank-23-brook-turn" "brook-turn"
                     "brook-cycle-shed")
      board "bottle-ending-board"
      patch "bottle-ending-patch"
      middle "bottle-ending-middle"
      boat "bottle-ending-boat-card"
      train "bottle-ending-train-card"
      marker "bottle-ending-marker")

(defn bottle-place [w]
  (at-item w bottle.id))

(defn marker-place [w]
  (at-item w marker))

(defn ending-voice [w]
  (cond
    (in "boat-story" w.story) "Rafi has told the boat ending."
    (in "train-story" w.story) "Jules has told the train ending."
    (in "choose-boat" w.story) "The audience chose Rafi's boat ending. He hasn't told it yet."
    (in "choose-train" w.story) "The audience chose Jules's train ending. He hasn't told it yet."
    True "Both Rafi and Jules want to tell an ending. The audience hasn't chosen one."))

(defn audience-choice [w]
  (cond
    (in "choose-boat" w.story) "The audience marker is on the boat card. Rafi's ending was chosen."
    (in "choose-train" w.story) "The audience marker is on the train card. Jules's ending was chosen."
    True "The audience marker is in the middle. No ending has been chosen."))

(defn jules-mistake [w]
  (cond
    (in "tilt-board" w.story)
      "Jules tipped the board while pointing. The bottle rolled onto the patch; Rafi picked it up afterward if you asked him to."
    (in "set-board" w.story)
      "Jules hasn't tipped the board."
    True
      "Jules hasn't touched the board."))

(defn bottle-story [w]
  (cond
    (in "boat-story" w.story) "In Rafi's ending, the bottle is a boat that comes home with a song."
    (in "train-story" w.story) "In Jules's ending, the bottle is a train that stops to let a small bird aboard."
    (in "choose-boat" w.story) "Rafi's boat ending has been chosen, but he hasn't told it yet."
    (in "choose-train" w.story) "Jules's train ending has been chosen, but he hasn't told it yet."
    True "The bottle can stand for a boat or a train. Neither ending has been chosen."))

(setv story-type
 (connected-story
  "Rafi's Bottle and the Last Word"
  road.id
  "‘It's a boat, and it's just going to—’ Rafi stops as his green bottle wobbles in his hand. Jules is already making a low train sound. ‘It could be a train,’ he says. On the paving, Mara has set out a board, two cards and a round marker. She wants to hear an ending, but there is room for only one last turn. The bottle is Rafi's; he brought it out from home."
  "Help the small audience choose which ending to hear, then let the one telling it finish."
  {"boat-end" #("boat-ending" "The marker and the bottle remain on the boat card. Rafi's song is the last sound in the story.")
   "train-end" #("train-ending" "The marker and the bottle remain on the train card. Jules's little bird gets the last sound in the story.")}

  #((Beat "set-board" "start-bottle-story" rafi.id
     "Rafi crouches beside the board. ‘It needs somewhere to stand while I tell it,’ he says. He sets his small green bottle upright on the board and lets go. The steel base makes a clear little tap. Jules stops his train sound for a breath. Mara puts her finger beside the round marker, ready to listen but not yet ready to choose."
     "Rafi set his bottle upright on the board."
     :reveal #(#(bottle.id board))
     :pattern "invite ?thing to start")

    (Beat "tilt-board" "point-at-bend" jules.id
     "Jules points at a bend in the wood. ‘The train could turn here.’ His hand presses the edge by mistake. The board tips, and the bottle rolls off onto the clear patch of paving with a hollow clunk. ‘Oh! I was only pointing,’ he says, pulling his hand back. Rafi looks at the bottle, then at Jules. Mara keeps the marker where it is."
     "Jules tipped the board; the bottle rolled onto the patch."
     :after #("set-board")
     :reveal #(#(bottle.id patch))
     :pattern "ask ?thing to show the bend")

    (Beat "recover-bottle" "right-the-bottle" rafi.id
     "Rafi picks up his bottle from the patch and stands it on the board again. He gives it a small turn until its base sits flat. ‘It didn't go far,’ he says, though he keeps one hand close for a moment. Jules holds the board at the other end without lifting it. Mara asks them both to leave enough room for the cards."
     "Rafi returned his bottle to the board."
     :after #("tilt-board")
     :reveal #(#(bottle.id board))
     :pattern "ask ?thing to right the bottle")

    (Beat "audience-plan" "hear-audience-plan" mara.id
     "Mara slides a finger between the two cards without moving either one. ‘This one has a boat. This one has a train. I want to hear both ideas, but then I want one proper ending, not two voices at once.’ She points to the marker in the middle. ‘You can be the audience with me. Move that to the card you choose.’"
     "Mara offered the marker to the audience for a choice."
     :after #("recover-bottle")
     :pattern "hear the audience plan from ?thing")

    (Beat "sound-test" "try-a-bottle-sound" rafi.id
     "Rafi taps the board beside the bottle with a fingertip. ‘That could be a boat coming in,’ he says in his low voice. Then he makes a long, soft sound with his mouth. Jules tries a shorter sound for a train, and Rafi laughs. ‘That's all right too. But I want mine to come home singing.’ The bottle stays where Rafi set it."
     "Rafi tried a sound for his boat."
     :after #("audience-plan")
     :pattern "try the story sound with ?thing")

    (Beat "train-idea" "hear-train-idea" jules.id
     "Jules bends close enough to see the train card. ‘Mine comes round the bend and stops for a bird,’ he says. ‘A very small bird, with a very loud voice.’ He gives a short whistle, then smiles when Rafi makes a louder one. ‘You see? The bird could have the last word.’ Mara turns the marker a little with her finger but leaves it in the middle."
     "Jules offered a train ending with a loud bird."
     :after #("sound-test")
     :pattern "hear the train idea from ?thing")

    (Beat "choose-boat" "choose-boat-card" marker
     "You slide the round audience marker from the middle onto the boat card. It stops beside the little drawing. ‘Boat,’ Mara reads, and Rafi's face lights up. Jules lifts his hands away from the board. Rafi's bottle is still standing on the board; the marker has chosen the voice, not moved the bottle. Rafi reaches toward it, waiting for his turn."
     "The audience placed the marker on the boat card."
     :after #("train-idea")
     :group "ending-choice"
     :reveal #(#(marker boat))
     :pattern "slide ?thing to the boat")

    (Beat "place-boat" "set-out-boat" rafi.id
     "Rafi lifts his own bottle from the board and sets it upright on the boat card, beside the audience marker. He leaves the drawing showing at the edge. ‘Now it's at the water,’ he says. There is no water on the paving, only a little blue card and the green bottle. Mara leans in to see; Jules keeps his hands in his lap."
     "Rafi moved his bottle to the boat card."
     :after #("choose-boat")
     :reveal #(#(bottle.id boat))
     :pattern "invite ?thing to set out the boat")

    (Beat "boat-story" "tell-boat-ending" rafi.id
     "Rafi takes a breath. ‘The boat went round the bend and couldn't see home. So it sang, very low.’ He hums until Mara hums back. ‘Then home sang too, and the boat knew where to go.’ He points to the bottle without touching it. ‘It came in slowly, and nobody had to pull it.’ Jules listens with his mouth closed."
     "Rafi told the boat ending."
     :after #("place-boat")
     :pattern "hear the boat ending from ?thing")

    (Beat "boat-echo" "echo-the-boat" mara.id
     "Mara hums Rafi's little tune again, softer this time. The sound stops under the open sky, and Rafi hums the last bit back to her. ‘I heard home answering,’ she says. Jules tries the same note, misses it and grins. Rafi shows him the note once more. The bottle and the marker stay side by side on the boat card."
     "Mara repeated Rafi's boat song."
     :after #("boat-story")
     :pattern "echo the boat song with ?thing")

    (Beat "boat-end" "close-boat-story" jules.id
     "Jules gives the last note another try. This time Rafi nods. ‘That's the one.’ Jules says, ‘I wanted the bird to be loud, but I like a home that can sing too.’ He lets the note fade instead of making a train sound over it. Mara points to the bottle standing by the marker, and Rafi gives the boat a small bow."
     "Jules left Rafi's song as the end."
     :after #("boat-echo")
     :pattern "close the boat story with ?thing")

    (Beat "choose-train" "choose-train-card" marker
     "You slide the round audience marker from the middle onto the train card. It stops beside the little drawing. ‘Train,’ Mara reads. Jules's eyes go wide, and he takes a breath as if to whistle. Rafi's bottle is still standing on the board; the marker has chosen the voice, not moved the bottle. Rafi reaches toward it, waiting for his turn."
     "The audience placed the marker on the train card."
     :after #("train-idea")
     :group "ending-choice"
     :reveal #(#(marker train))
     :pattern "slide ?thing to the train")

    (Beat "place-train" "set-out-train" rafi.id
     "Rafi lifts his own bottle from the board and sets it upright on the train card, beside the audience marker. He leaves the drawing showing at the edge. ‘It can be the train for this one,’ he says. Jules puts two fingers on the paving as if they were little walking feet, but doesn't touch the bottle. Mara leans forward to listen."
     "Rafi moved his bottle to the train card."
     :after #("choose-train")
     :reveal #(#(bottle.id train))
     :pattern "invite ?thing to set out the train")

    (Beat "train-story" "tell-train-ending" jules.id
     "Jules makes a low train sound. ‘Round the bend it came, and there was a bird beside the line. The bird was too small to see over the grass.’ He stops the sound. ‘So the train stopped, and the bird got aboard. Then the bird sang so loudly that the train didn't need a whistle.’ Rafi opens his mouth, ready to be that bird."
     "Jules told the train ending."
     :after #("place-train")
     :pattern "hear the train ending from ?thing")

    (Beat "train-echo" "voice-the-bird" rafi.id
     "Rafi makes one bright, loud chirp. Mara jumps and laughs; Jules puts a hand over his ear. ‘That's a very small bird?’ Mara asks. Rafi makes an even smaller shape with his fingers and gives another enormous chirp. Jules says, ‘That's exactly the bird.’ The bottle and the marker stay side by side on the train card while the sound grows quiet."
     "Rafi gave Jules's bird a voice."
     :after #("train-story")
     :pattern "give the bird a voice with ?thing")

    (Beat "train-end" "close-train-story" mara.id
     "Mara waits until Rafi has finished his chirps. Then she gives a tiny whistle of her own. ‘That was the train trying to answer,’ she says. Rafi shakes his head. ‘It doesn't need to!’ Jules laughs and lets his own whistle go. The bottle stands beside the marker on the train card, and the little bird has the final sound."
     "Mara left the bird's chirp as the end."
     :after #("train-echo")
     :pattern "close the train story with ?thing")

    (Beat "bottle-detail" "hear-bottle-detail" rafi.id
     "Rafi holds up a finger as he describes his bottle. ‘It's green and it has a steel bottom. There's no mark on it, so it can be lots of things in a story.’ He explains that he brought it out for this game and wants to move it himself. ‘It can be a bottle again afterward. That's still a good thing to be.’"
     "Rafi described his bottle and how he wants to use it."
     :after #("set-board")
     :pattern "hear about the bottle from ?thing")

    (Beat "mistake-detail" "hear-about-slip" jules.id
     "Jules shows you the edge of his hand, keeping it clear of the board. ‘I thought I was only showing the bend. Then I put my weight there and the bottle rolled.’ He looks at Rafi. ‘I should have watched the board as well as the picture in my head.’ Rafi says the clunk was a good sound, even if it wasn't the one Jules meant to make."
     "Jules explained how his pointing tipped the board."
     :after #("tilt-board")
     :pattern "hear about the slip from ?thing")

    (Beat "audience-detail" "hear-about-listening" mara.id
     "Mara says, ‘A choice is easier to see when it has somewhere to sit.’ She points at the two cards and the round marker. ‘I'm listening for an ending, not for the loudest person. A quiet voice can make me lean closer, and a loud bird can make me jump.’ She smiles at Rafi. ‘Either way, I want to hear the whole thing.’"
     "Mara explained what she wants from the ending."
     :after #("audience-plan")
     :pattern "hear about listening from ?thing")

    (Beat "boat-detail" "hear-about-boat" rafi.id
     "‘The boat doesn't have to be big,’ Rafi says. He spreads his hands only as far apart as his boots. ‘It can go round a bend and not know which way is home. But home knows its song.’ He hums a short note, then another. ‘I like that bit because the boat can hear an answer, even when it can't see very far.’"
     "Rafi described the boat he imagined."
     :after #("sound-test")
     :pattern "hear about the boat from ?thing")

    (Beat "bird-detail" "hear-about-bird" jules.id
     "Jules makes a tiny space between his thumb and finger. ‘The bird is about this big in my head. It can get aboard because the train stops for it.’ He gives a soft whistle, then shakes his head. ‘No, the bird ought to sound much bigger than that.’ He asks you to imagine the grass moving as the small bird opens its mouth."
     "Jules described the bird in his train idea."
     :after #("train-idea")
     :pattern "hear about the bird from ?thing")

    (Beat "witness-detail" "hear-what-mara-saw" mara.id
     "‘I saw Jules point, and then I saw the board tip,’ Mara says. ‘The bottle rolled onto the paving. It made quite a clunk.’ She taps her own knee to make a smaller sound. ‘I didn't see a train or a boat then, only Rafi's bottle. It was interesting how quickly the story came back after that sound.’ She leaves the cards and marker alone."
     "Mara described what she saw when the bottle rolled."
     :after #("tilt-board")
     :pattern "hear what ?thing saw"))

  :rooms [road.id home.id shed.id]
  :closed [home.id shed.id]
  :cast {rafi.id road.id jules.id road.id mara.id road.id}
  :props {bottle.id rafi.id
          board road.id patch road.id middle road.id
          boat road.id train road.id marker middle}
  :local {board (Entity "feature" "story board" #("board")
             "A small wooden board on the paving.")
          patch (Entity "feature" "clear patch" #("patch")
             "A clear patch of paving beside the board.")
          middle (Entity "feature" "middle place" #("middle")
             "A small place between the two cards.")
          boat (Entity "feature" "boat card" #("boat card")
             "A blue card with a little boat drawn on it.")
          train (Entity "feature" "train card" #("train card")
             "A yellow card with a little train drawn on it.")
          marker (Entity "feature" "audience marker" #("marker")
             "A round wooden marker for the choice of the audience.")}
  :fixtures [bottle.id board patch middle boat train marker]
  :open-holders {board "on" patch "on" middle "on" boat "on" train "on"}
  :aliases {rafi.id #("rafi") jules.id #("jules") mara.id #("mara")
            bottle.id #("bottle" "water bottle")}
  :answers {"where is rafis bottle" bottle-place
            "where is the audience marker" marker-place
            "who tells the ending" ending-voice
            "what did the audience choose" audience-choice
            "what did jules do" jules-mistake
            "what is the bottle story" bottle-story}
  :village v))

(setv questions
  #("where is rafis bottle"
    "where is the audience marker"
    "who tells the ending"
    "what did the audience choose"
    "what did jules do"
    "what is the bottle story"))

(setv common
  (+ #("invite rafi to start") questions
     #("ask jules to show the bend") questions
     #("ask rafi to right the bottle") questions
     #("hear the audience plan from mara") questions
     #("try the story sound with rafi") questions
     #("hear the train idea from jules") questions))

(setv walkthroughs
  {"boat-end"
   (+ common
      #("slide marker to the boat") questions
      #("invite rafi to set out the boat") questions
      #("hear the boat ending from rafi") questions
      #("echo the boat song with mara") questions
      #("close the boat story with jules"))
   "train-end"
   (+ common
      #("slide marker to the train") questions
      #("invite rafi to set out the train") questions
      #("hear the train ending from jules") questions
      #("give the bird a voice with rafi") questions
      #("close the train story with mara"))})

(setv optional-walkthroughs
  {"boat-end"
   (+ common
      #("hear about the bottle from rafi"
        "hear about the slip from jules"
        "hear about listening from mara"
        "hear about the boat from rafi"
        "hear about the bird from jules"
        "hear what mara saw"
        "slide marker to the boat"
        "invite rafi to set out the boat"
        "hear the boat ending from rafi"
        "echo the boat song with mara"
        "close the boat story with jules"))
   "train-end"
   (+ common
      #("slide marker to the train"
        "hear about the bottle from rafi"
        "hear about the slip from jules"
        "hear about listening from mara"
        "hear about the boat from rafi"
        "hear about the bird from jules"
        "hear what mara saw"
        "invite rafi to set out the train"
        "hear the train ending from jules"
        "give the bird a voice with rafi"
        "close the train story with mara"))})

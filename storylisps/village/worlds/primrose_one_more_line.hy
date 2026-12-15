"A family rehearsal as the light fades at Meadow Board Room."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) hall (v.fact "meadow-board-room") street (v.one hall.id "street")
 farah (v.one hall.id "stewards") suri (v.fact "suri-noel") arno (v.fact "arno-noel")
 lamp (v.fact "meadow-board-room-front-lamp") ring (v.fact "meadow-board-room-front-lamp-shade-ring")
 rail (v.fact "meadow-board-room-queue-rail") clip (v.fact "meadow-board-room-queue-rail-spring-clip")
 table (v.fact "meadow-board-room-vote-table") table-marker (v.fact "meadow-board-room-vote-table-place-marker")
 bay (v.fact "meadow-board-room-stacking-bay") bay-marker (v.fact "meadow-board-room-stacking-bay-location-marker")
 slate (v.fact "meadow-board-room-kit-booking-slate")
 picture "noel-rehearsal-picture" card "noel-rehearsal-card" chair "noel-rehearsal-chair" stars "noel-rehearsal-stars" cue "noel-rehearsal-cue")
(assert (= (get hall.fields "access") "public"))
(assert (hall.allowed? "manage" farah.id))
(assert (= (suri.one "sibling") arno.id))
(assert (= (suri.one "parent") (arno.one "parent")))
(for [room [lamp rail table bay]] (assert (= (room.one "building") hall.id)))
(for [item [ring clip table-marker bay-marker slate]]
 (assert (= (item.one "owner") hall.id))
 (assert (item.allowed? "shift" farah.id))
 (assert (not (item.allowed? "take" arno.id))))
(assert (= (v.initial-placement slate.id) #(hall.id "hook")))

(defn ending-answer [w]
 (cond (in "together" w.story) "Arno tells the family story with Suri beside him; she places the star and gives the last line."
       (in "picture-turn" w.story) "Suri controls the picture while Arno tells the story, and the audience waits for her signal to turn it."
       (in "quiet-first" w.story) "Arno gave Suri a private first telling by Stacking Bay; she may choose whether to say the last line at the gathering."
       True "Arno and Suri have not chosen how to share the story."))
(defn promise-answer [w]
 (if (in "hear-promise" w.story) "Arno promised Suri the last line; they agreed she may speak it, point to it, or pass it back when she is ready." "Arno has not yet explained his promise to Suri."))
(defn light-answer [w]
 (if (in "test-light" w.story) "The picture is clear beside the front lamp; the shade ring stays in place, and the doorway must remain free." "The children have not yet tested the picture in the evening light."))
(setv story-type
 (connected-story "The Last Line at Dusk" street.id
  (+ "The light is going from Low Meadow when you reach " (get hall.fields "address") ". Arno has brought a picture for tonight's family gathering. His little sister Suri follows with a paper star held in both hands. Arno promised her the last line of their story, but at the first practice he says the whole thing himself. Suri sets the star down and turns away. ‘You said my bit,’ she tells him. Arno looks at the picture. ‘I was afraid I'd forget the rest if I stopped.’")
  "Help Arno and Suri keep the promise in a way both can use when the family arrives."
  {"together" #("the-star-and-the-last-line" "Arno reaches the last page and stops. Suri puts the star beside the drawn window. ‘There you are,’ she says. Their family answers her, and Arno does not need to fill the silence before they do.")
   "picture-turn" #("suri-turns-the-picture" "Suri holds the picture still until Arno finishes his line. He looks at her and waits. She turns it to reveal the star, and the family leans forward together. She has made the pause her own.")
   "quiet-first" #("one-listener-before-the-room" "Suri gives the star back to Arno after the private telling. When the family settles, she chooses the chair beside him. He starts the story knowing she has already heard it and can decide what to do next.")}
  #((Beat "hear-promise" "ask-about-promise" arno.id
     "‘I told her she could say “there you are” when the star comes back,’ Arno says. ‘She says it when Mum comes home late.’ Suri picks up the star again. ‘My words,’ she says. Arno kneels beside her. ‘They are. I said them because I was worried, not because I wanted to take them.’ He offers to let her say the line, point to a card, or give it back to him if she doesn't want to speak. Suri holds the star against the picture."
     "Arno promised Suri the last line and offers her a choice about how to give it." :pattern "ask ?thing about the promise")
    (Beat "ask-suri" "ask-about-star" suri.id
     "‘Where does your star go?’ you ask. Suri puts it over the little window in Arno's picture, then pulls it away. ‘Gone. Back!’ Arno smiles despite himself. ‘That's the part where everyone is looking for it.’ Suri makes the star return to the window and looks at him until he stops speaking. He puts a hand over his mouth. She laughs, then says, very softly, ‘There you are.’"
     "Suri wants to make the star disappear and return, then give the last line." :after #("hear-promise") :reveal #(#(picture table.id) #(stars suri.id)) :pattern "ask ?thing about the star")
    (Beat "ask-farah" "ask-about-room" farah.id
     "Farah has the hall's booking slate on its hook. ‘The family has the room this evening,’ she says. ‘You may rehearse while I set out the chairs. Please leave the way from the door to the table clear, and tell me before you shift anything the room owns.’ Arno asks if they can stand by the front lamp when it gets dark. ‘Try it together first,’ Farah says. ‘The lamp stays as it is, but we can choose where the picture goes.’"
     "Farah confirms the evening booking and permits a rehearsal that keeps the door route clear." :after #("ask-suri") :pattern "ask ?thing about the room")
    (Beat "check-table" "check-table-space" table-marker.id
     (+ "The " (table-marker.attribute "hue" "autumn-dusk") " place marker identifies the vote table. Farah leaves it on its shelf for the next meeting. You set the picture at the side of the table while Suri stands at the low end. She can reach the window without climbing. Arno tries standing behind her, then moves alongside when he realizes his arm hides the picture. ‘I can see you there,’ Suri says.")
     "The table's low end lets Suri reach the picture; Arno can stand beside her without blocking it." :after #("ask-farah") :pattern "check the space by ?thing")
    (Beat "test-light" "test-evening-light" ring.id
     (+ "The " (ring.attribute "base" "autumn-dusk") " shade ring holds the front lamp's shade in place. Farah explains that it belongs to the room and must stay there. You bring the separate picture close enough to see its window, without touching the lamp. From the doorway Arno can see the star but not Suri's small hand. He steps to the side of the picture. ‘Now I can see when she moves it,’ he says. Farah keeps a clear path for the chairs.")
     "The picture is visible by the lamp, and Arno can see Suri's hand from beside it." :after #("check-table") :pattern "test the light by ?thing")
    (Beat "first-practice" "practice-first-telling" arno.id
     "Arno begins: ‘The house was dark, and the star had gone out to look for the road home.’ Suri covers the window. He watches the picture and says the next line too quickly. She has not moved the star back. He stops himself. ‘I did it again.’ Suri presses the paper to the table. You ask him what would help him remember to stop. ‘Something I can see,’ he says. ‘Not a reminder shouted from across the room.’"
     "Arno notices he rushed past Suri's turn and asks for a visible reminder." :after #("test-light") :pattern "practice the story with ?thing")
    (Beat "make-cue" "make-a-pause-cue" suri.id
     "You fold a small card with a star on one side and a blank side on the other. Suri holds up the star side when she wants Arno to wait. Arno practices stopping as soon as he sees it, even in the middle of a sentence. Suri turns it blank and he continues. Then she holds it up again and keeps it there. Arno waits. ‘You're allowed a long pause,’ he tells her. She puts the card down only when she is ready."
     "Suri can show a star card to ask Arno to wait; a long pause is allowed." :after #("first-practice") :reveal #(#(cue suri.id)) :pattern "make a pause cue with ?thing")
    (Beat "second-practice" "practice-the-pause" arno.id
     "Arno begins again, more slowly. At the dark window Suri lifts the star card. He stops and looks at her instead of the doorway. She hides the paper star behind the picture, brings it back, and says ‘there you are.’ Arno breathes out. ‘I remembered the rest even though I stopped.’ Suri asks for the first part again. This time Arno asks her if she wants to hold the card before he starts."
     "The pause cue lets Suri return the star and say the line; Arno can resume afterward." :after #("make-cue") :pattern "practice the pause with ?thing")
    (Beat "check-rail" "check-waiting-rail" clip.id
     "At Queue Rail, Farah points to the spring clip on its shelf. It belongs to the hall; visitors may read a notice there, but Arno cannot take it. She clips a separate family welcome card beside the rail and leaves the passage open. Arno tests walking in with the picture while Suri carries the star. He has to turn the picture sideways for a moment, so she waits beside Farah rather than trying to squeeze past him."
     "Farah posts a separate welcome card while keeping the queue rail and passage usable." :after #("second-practice") :pattern "check the welcome by ?thing")
    (Beat "check-bay" "check-chair-bay" bay-marker.id
     "At Stacking Bay, Farah shows you the location marker and two chairs she has set out for the gathering. The marker stays on its shelf. Suri tries one chair with her feet off the floor, then chooses to sit on the edge of a lower seat. Arno sits beside her. ‘Could I tell it to you here first?’ he asks. Suri nods. Farah leaves the remaining chairs stacked and gives them space for a private first telling."
     "The chair bay offers a private first telling before the family gathers." :after #("second-practice") :reveal #(#(chair bay.id)) :pattern "check the chairs by ?thing")
    (Beat "ask-choice" "discuss-the-telling" suri.id
     "You ask Suri how she wants the family to hear the story. She puts the star on the window and points to herself, then to Arno. ‘Together?’ he asks. She nods. You also show her how she could turn the whole picture to reveal the star while Arno tells the words, or hear it once beside him before deciding about the room. Farah says there is time for one more practice before the family arrives. Arno tells Suri he will wait for whichever signal she chooses."
     "Suri can give the final line beside Arno, control the picture, or hear a private first telling." :after #("second-practice") :pattern "discuss the telling with ?thing")
    (Beat "together" "rehearse-together" arno.id
     "Arno and Suri stand side by side at the low end of the table. He tells the first part and stops when she raises the star card. Suri hides the star, then brings it back to the window. She gives the final line in a voice just loud enough for you and Farah to hear. Arno does not repeat it. He asks, ‘Shall we keep that place for you tonight?’ Suri puts the star beside her and says yes."
     "Suri holds the star and final line while Arno tells the rest beside her." :after #("ask-choice") :group "telling" :reveal #(#(arno.id table.id) #(suri.id table.id) #(picture table.id) #(stars suri.id)) :pattern "rehearse together with ?thing")
    (Beat "picture-turn" "rehearse-picture-turn" suri.id
     "Suri holds the picture with the plain side toward the empty chairs. Arno tells the part about the dark house, then looks at her. She turns the picture when she is ready, revealing the star already on the window. Farah claps once, softly. ‘You made us wait for the best part,’ she says. Suri turns it back and tries again, this time keeping it hidden through a longer pause. Arno waits without saying the last line for her."
     "Suri controls when the picture reveals the star while Arno tells the story." :after #("ask-choice") :group "telling" :reveal #(#(picture suri.id) #(stars picture) #(arno.id table.id) #(suri.id table.id)) :pattern "rehearse the picture turn with ?thing")
    (Beat "quiet-first" "give-private-telling" arno.id
     "At the lower chair by Stacking Bay, Arno tells the story to Suri alone while you and Farah give them room. He stops at the window and shows her the star. Suri holds it, but does not say the words. Arno waits. ‘I want to hear you,’ she says. He asks, ‘Shall I say it this time?’ She nods, and he says ‘there you are.’ He tells her the line is still hers at the gathering if she wants it. She puts the star in his hand and chooses the chair beside his."
     "Arno tells Suri the story privately and keeps the final line available to her later." :after #("ask-choice" "check-bay") :group "telling" :reveal #(#(arno.id bay.id) #(suri.id bay.id) #(stars arno.id) #(picture bay.id)) :pattern "give a private telling with ?thing"))
  :rooms [street.id hall.id lamp.id rail.id table.id bay.id] :cast {farah.id hall.id arno.id table.id suri.id table.id}
  :props {ring.id None clip.id None table-marker.id None bay-marker.id None slate.id None picture None card None chair None stars None cue None}
  :local {picture (Entity "item" "the house picture" #("picture") "A paper house has a small window for the star.") card (Entity "feature" "the welcome card" #("welcome card") "A separate card welcomes the family.") chair (Entity "feature" "the low chair" #("chair") "A place for a private first telling.") stars (Entity "item" "the paper star" #("star") "Suri can hide and return the star to the window.") cue (Entity "item" "the pause card" #("pause card") "A star on one side asks Arno to wait.")}
  :fixtures [ring.id clip.id table-marker.id bay-marker.id slate.id picture stars cue]
  :aliases {farah.id #("farah") arno.id #("arno") suri.id #("suri") ring.id #("shade ring") clip.id #("spring clip") table-marker.id #("table marker") bay-marker.id #("bay marker") slate.id #("booking slate")}
  :answers {"how will the story be told" ending-answer "what did arno promise" promise-answer "what did the light test show" light-answer "where is the paper star" (fn [w] (at-item w stars)) "where is the booking slate" (fn [w] (at-item w slate.id))}
  :village v))
(setv entry-room street.id anchor-facts #("meadow-board-room" "meadow-board-room-front-lamp-shade-ring" "meadow-board-room-queue-rail-spring-clip" "meadow-board-room-vote-table-place-marker" "meadow-board-room-stacking-bay-location-marker" "meadow-board-room-kit-booking-slate" "farah-bakr" "suri-noel" "arno-noel"))
(setv walkthroughs {"together" #("Go to Meadow Board Room." "Go to Vote Table." "Ask Arno Noel about the promise." "Ask Suri Noel about the star." "Go to Meadow Board Room." "Ask Farah Bakr about the room." "Go to Vote Table." "Check the space by Vote Table place marker." "Go to Meadow Board Room." "Go to Front Lamp." "Test the light by Front Lamp shade ring." "Go to Meadow Board Room." "Go to Vote Table." "Practice the story with Arno Noel." "Make a pause cue with Suri Noel." "Practice the pause with Arno Noel." "Discuss the telling with Suri Noel." "Rehearse together with Arno Noel.")
 "picture-turn" #("Go to Meadow Board Room." "Go to Vote Table." "Ask Arno Noel about the promise." "Ask Suri Noel about the star." "Go to Meadow Board Room." "Ask Farah Bakr about the room." "Go to Vote Table." "Check the space by Vote Table place marker." "Go to Meadow Board Room." "Go to Front Lamp." "Test the light by Front Lamp shade ring." "Go to Meadow Board Room." "Go to Vote Table." "Practice the story with Arno Noel." "Make a pause cue with Suri Noel." "Practice the pause with Arno Noel." "Discuss the telling with Suri Noel." "Rehearse the picture turn with Suri Noel.")
 "quiet-first" #("Go to Meadow Board Room." "Go to Vote Table." "Ask Arno Noel about the promise." "Ask Suri Noel about the star." "Go to Meadow Board Room." "Ask Farah Bakr about the room." "Go to Vote Table." "Check the space by Vote Table place marker." "Go to Meadow Board Room." "Go to Front Lamp." "Test the light by Front Lamp shade ring." "Go to Meadow Board Room." "Go to Vote Table." "Practice the story with Arno Noel." "Make a pause cue with Suri Noel." "Practice the pause with Arno Noel." "Discuss the telling with Suri Noel." "Go to Meadow Board Room." "Go to Stacking Bay." "Check the chairs by Stacking Bay location marker." "Go to Meadow Board Room." "Go to Vote Table." "Give a private telling with Arno Noel.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

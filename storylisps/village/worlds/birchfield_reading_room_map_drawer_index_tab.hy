"An early arrival changes a welcome on Birch Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tab (v.fact "birchfield-reading-room-map-drawer-index-tab")
      drawer (v.fact "birchfield-reading-room-map-drawer")
      room (v.fact "birchfield-reading-room")
      road (v.fact "birch-walk")
      iona (v.fact "iona-bell")
      lee (v.fact "lee-bell")
      edna (v.fact "edna-marsh"))

(assert (and (= (tab.attribute "base") "card")
             (= (tab.one "owner") room.id)
             (= (tab.one "kept-at") drawer.id)))
(assert (tab.allowed? "shift" iona.id))
(assert (= (get (get drawer.slots "shelf") "access") "keeper"))
(assert (and (= (get iona.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")
             (= (get edna.fields "pronouns") "she")))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("birchfield-reading-room-map-drawer-index-tab"
                     "birchfield-reading-room-map-drawer"
                     "birchfield-reading-room"
                     "birch-walk"
                     "iona-bell"
                     "lee-bell"
                     "edna-marsh")
      tray "early-welcome-tray"
      rail "early-welcome-rail"
      stand "early-welcome-stand"
      card "early-welcome-card"
      slip "early-welcome-invitation"
      arrow "early-welcome-arrow"
      strip "early-welcome-strip")

(defn invitation-place [w] (at-item w slip))
(defn tab-place [w] (at-item w tab.id))
(defn card-place [w] (at-item w card))

(defn invitation-words [w]
  (cond
    (in "show-invitation" w.story)
      "The open invitation said, ‘Come early if you can. Help us choose where to meet.’ Edna had seen the first part while it was folded."
    True
      "Edna saw the first part of a folded invitation. Iona has not opened it for you."))

(defn edna-understanding [w]
  (cond
    (in "hear-edna" w.story)
      "Edna thought arriving early meant waiting until everyone else came. She didn't know Iona wanted her help choosing a place."
    True
      "Edna says she came early, but she hasn't yet explained why she stepped aside."))

(defn welcome-plan [w]
  (cond
    (in "rail-arrow" w.story)
      "Edna chose the direction for an arrow. The arrow is on the card at the rail."
    (in "rail-card" w.story)
      "Edna chose an arrow. The card is at the rail, but the arrow isn't on it yet."
    (in "choose-arrow" w.story)
      "Edna chose an arrow for the rail. The card hasn't been moved for that plan yet."
    (in "stand-strip" w.story)
      "Edna chose a welcome at the stand. The welcome strip is on the card there."
    (in "stand-card" w.story)
      "Edna chose a welcome at the stand. The card is there, but the strip isn't on it yet."
    (in "choose-welcome" w.story)
      "Edna chose a welcome at the stand. The card hasn't been moved for that plan yet."
    True
      "Edna hasn't chosen a way to welcome the others yet."))

(defn tab-story [w]
  (cond
    (in "return-tab" w.story)
      "Iona showed the plain tab and has it again. She plans to return it to the Map Drawer."
    (in "show-tab" w.story)
      "Iona set the tab on the tray. Both faces are plain; it isn't a written invitation."
    True
      "Iona has the Map Drawer index tab. She brought it to show Lee and plans to return it."))

(setv story-type
 (connected-story
  "Edna's Early Arrow"
  road.id
  "A card slides across a tray on Birch Walk. Lee catches its edge just before it falls. ‘Wait here,’ it says in large letters. Edna, who has arrived early, is already standing well away from the card. ‘I thought I wasn't meant to start,’ she says. Iona holds a folded invitation and looks from Edna to Lee."
  "Find out what Edna understood, then help her make a welcome for the others."
  {"arrow-end" #("arrow-at-rail" "The card at the rail points the way Edna chose.")
   "welcome-end" #("welcome-at-stand" "The card at the stand carries Edna's welcome.")}

  #((Beat "greet-edna" "greet-edna" edna.id
     "Edna gives the card a careful look. ‘I came early, as it said. Then I saw “wait here” and thought I should stay out of the way until the others arrived.’ Lee lets go of the card; it stays on the tray this time. Iona says, very softly, ‘Oh. I hoped you would help us before they came.’ Edna turns toward her."
     "Edna and Iona discover they understood the invitation differently."
     :pattern "greet ?thing at the edge")

    (Beat "show-invitation" "show-invitation" iona.id
     "Iona opens the folded invitation and lays it on the tray beside the card. The paper has a sharp crease through its middle. ‘I gave this to Edna, and she brought it back to show me,’ she says. ‘The fold hid a bit of what I wrote.’ Edna leans near it. Lee keeps a hand beside the tray, ready if the paper moves."
     "Iona opened the invitation on the tray."
     :after #("greet-edna")
     :reveal #(#(slip tray))
     :pattern "open the invitation with ?thing")

    (Beat "read-invitation" "read-invitation" slip
     "Above the crease are the words ‘Come early if you can.’ Below it, in smaller writing, are ‘Help us choose where to meet.’ The lower line was inside the fold. Edna taps the first line. ‘That's the bit I saw. I thought the rest was only the time.’ Iona bends closer too. The small writing is clear while the invitation is open."
     "The open invitation showed the invitation to help choose."
     :after #("show-invitation")
     :pattern "read ?thing closely")

    (Beat "fold-invitation" "fold-invitation" iona.id
     "A little breeze lifts one corner. Iona folds the invitation and takes it back into her hand before it can slide away. ‘I'll keep this with me,’ she says. Edna has had time to see the lower line now. Lee watches the empty part of the tray and says, ‘I made my letters big, but I didn't ask what they sounded like.’"
     "Iona folded the invitation and took it from the tray."
     :after #("show-invitation")
     :reveal #(#(slip iona.id))
     :pattern "fold the invitation with ?thing")

    (Beat "hear-edna" "hear-edna" edna.id
     "‘I didn't see that I was asked to choose,’ Edna says. ‘I thought being early was a favor because I could wait without making anyone hurry.’ She smiles at Iona, then looks at Lee. ‘Your card was very clear about waiting. I just took it to mean me, too.’ Lee presses their lips together. ‘I can change what people see.’"
     "Edna explained why she waited instead of joining in."
     :after #("fold-invitation")
     :pattern "hear the mistake from ?thing")

    (Beat "test-words" "test-words" lee.id
     "Lee points to the large words on the card. ‘I wanted the others to know where to stop. I didn't think someone already here would read it as a job for them.’ They try saying the words aloud and wait, quite still, beside the tray. Edna laughs. ‘That's just what I did.’ Lee turns the card around for everyone to see."
     "Lee tested the words and understood the meaning no one had intended."
     :after #("hear-edna")
     :pattern "test the waiting words with ?thing")

    (Beat "show-tab" "show-tab" iona.id
     "Iona takes the Map Drawer index tab from her hand and sets it on the tray. Its brown card has a gray trim and a rounded edge. ‘I brought this to show Lee before it goes back to its shelf,’ she says. ‘I thought a tab might help us find the right words. But it isn't a note to anyone.’ Lee bends over it."
     "Iona placed the Map Drawer index tab on the tray."
     :after #("test-words")
     :reveal #(#(tab.id tray))
     :pattern "set out the tab with ?thing")

    (Beat "compare-tab" "compare-tab" lee.id
     "Lee looks at the tab, then at the card. ‘Both sides of the tab are plain,’ they say. ‘It can help someone find a place, but it doesn't tell Edna to wait.’ Edna points to the card instead. ‘That one talks, whether you meant it for me or not.’ Lee nods. ‘Then let's make it say who is welcome.’"
     "Lee distinguished the plain index tab from the written card."
     :after #("show-tab")
     :pattern "compare the card with ?thing")

    (Beat "return-tab" "return-tab" iona.id
     "Iona lifts the tab from the tray and keeps it in her hand. ‘I'll put it back at the Map Drawer when we're done here,’ she says. She leaves Lee's card where it is. Edna watches the tab disappear into Iona's hand and points to the open space on the tray. ‘Now we have room to decide what the card should do.’"
     "Iona took the tab from the tray to return it later."
     :after #("compare-tab")
     :reveal #(#(tab.id iona.id))
     :pattern "give the tab back to ?thing")

    (Beat "hear-wish" "hear-wish" edna.id
     "Edna looks along the walk and then at the small stand. ‘I can point people toward this spot, or I can stand here and say hello. I don't mind being early if I have something to do.’ Lee offers the card. ‘We can make either clear.’ Iona asks Edna to choose the one she would rather do. The card remains on the tray."
     "Edna offered two ways to take part in the welcome."
     :after #("return-tab")
     :pattern "hear the welcome ideas from ?thing")

    (Beat "iona-intent" "iona-intent" iona.id
     "Iona rubs the fold in the invitation between finger and thumb. ‘I wrote the first line because Edna said she might have time. I wrote the second because I wanted her to help choose, not because I wanted her to stand about waiting.’ Her voice is quiet, but Edna hears her. ‘Next time I'll make sure the whole message can be seen,’ Iona says."
     "Iona explained what she intended by the invitation."
     :after #("fold-invitation")
     :pattern "ask ?thing about her invitation")

    (Beat "lee-words" "lee-words" lee.id
     "Lee makes a little shape in the air with one finger. ‘I like letters that people can read from the other side of the walk,’ they say. ‘But big letters aren't much help if they say the wrong thing.’ They glance at Edna and give her a quick smile. ‘I can make the next part big too, once we know what it needs to say.’"
     "Lee explained why the words on the card matter."
     :after #("test-words")
     :pattern "ask ?thing about big letters")

    (Beat "edna-memory" "edna-memory" edna.id
     "‘I remember the top line very well,’ Edna says. ‘I read it twice on my way here. I didn't unfold the paper, because I thought I already knew what was inside.’ She lifts her shoulders a little. ‘That was my mistake. I saw the lower line when Iona opened it on the tray; before that, I hadn't known it was there.’"
     "Edna recalled what she saw before the invitation was opened."
     :after #("fold-invitation")
     :pattern "ask ?thing what she saw")

    (Beat "choose-arrow" "choose-arrow" edna.id
     "Edna points toward the rail. ‘I'd like to choose the way in. An arrow there would let people find us without having to stop and ask.’ Lee holds up a blue arrow, but doesn't put it on the card. Iona looks along the walk with Edna. The card is still on the tray; Edna has chosen a plan, not moved it."
     "Edna chose an arrow at the rail."
     :after #("hear-wish")
     :group "welcome-choice"
     :pattern "choose the arrow with ?thing")

    (Beat "rail-card" "rail-card" lee.id
     "You and Lee lift the card from the tray and set it on the rail, facing along Birch Walk. Lee steadies one edge while you let go. Edna walks a few steps away and looks back. ‘I can see that from here,’ she says. The old waiting words are on the other side now. Lee holds the blue arrow ready."
     "The card moved from the tray to the rail."
     :after #("choose-arrow")
     :reveal #(#(card rail))
     :pattern "set the card at the rail with ?thing")

    (Beat "rail-arrow" "rail-arrow" edna.id
     "Edna points along the walk toward the group. ‘That way,’ she says. You turn the blue arrow to match her hand, and Lee presses it onto the card. From a few steps away the arrow is easy to see against the pale card. Edna checks it again and gives a quick nod. ‘That's the way I wanted them to come.’"
     "The blue arrow was placed on the card in Edna's chosen direction."
     :after #("rail-card")
     :reveal #(#(arrow card))
     :pattern "set the arrow with ?thing")

    (Beat "arrow-end" "arrow-end" iona.id
     "Iona steps back beside Edna and looks toward the rail. Lee walks a little way down Birch Walk, turns, and follows the arrow back with deliberately large steps. Edna laughs. ‘You found us.’ Iona keeps the tab in her hand for its return to the drawer. The arrow stays on the card, ready for the people still on their way."
     "Edna's arrow remains on the card at the rail."
     :after #("rail-arrow")
     :pattern "try the arrow with ?thing")

    (Beat "choose-welcome" "choose-welcome" edna.id
     "Edna rests a hand on the small stand. ‘I'd rather say hello here. If the card says welcome, people can see where I am, and I can ask them to join us.’ Lee shows her a strip with large letters. It is still in Lee's hand, and the card remains on the tray. Iona smiles. ‘Then let's make you a place to greet them.’"
     "Edna chose a spoken welcome at the stand."
     :after #("hear-wish")
     :group "welcome-choice"
     :pattern "choose the welcome with ?thing")

    (Beat "stand-card" "stand-card" lee.id
     "You lift one side of the card while Lee lifts the other. Together you set it on the small stand, where Edna can stay beside it. Lee turns the old waiting words away from the walk. ‘There's room for the strip on this side,’ they say. Edna stands at the end of the stand and tries a quiet ‘hello’ toward the road."
     "The card moved from the tray to the stand."
     :after #("choose-welcome")
     :reveal #(#(card stand))
     :pattern "set the card at the stand with ?thing")

    (Beat "stand-strip" "stand-strip" edna.id
     "Edna chooses the top of the card for the strip. You hold the card steady while Lee presses the strip into place. ‘Welcome,’ it says in large letters. Edna reads it aloud, then tries the word again in a more welcoming voice. Lee grins. ‘I can hear that from here.’ Iona takes a few steps away to see the card from the walk."
     "The welcome strip was placed on the card at the stand."
     :after #("stand-card")
     :reveal #(#(strip card))
     :pattern "set the welcome with ?thing")

    (Beat "welcome-end" "welcome-end" iona.id
     "Iona comes back along the walk as if she has just arrived. Edna says, ‘Hello! Come and join us.’ Iona answers, ‘I will,’ and comes to stand beside her. Lee gives a small bow as though the words were a song. The welcome strip stays on the card at the stand. Iona still holds the tab for its return to the drawer."
     "Edna has a welcome place beside the card at the stand."
     :after #("stand-strip")
     :pattern "try the welcome with ?thing"))

  :rooms [road.id]
  :cast {iona.id road.id lee.id road.id edna.id road.id}
  :props {tab.id iona.id
          tray road.id
          rail road.id
          stand road.id
          card tray
          slip iona.id
          arrow None
          strip None}
  :local {tray (Entity "feature" "the low tray" #("tray")
                  "A low tray with room for a card and a small piece of paper.")
          rail (Entity "feature" "the wooden rail" #("rail")
                  "A wooden rail beside the walk, visible from along the street.")
          stand (Entity "feature" "the small stand" #("stand")
                  "A small stand beside the walk, with room for a card.")
          card (Entity "feature" "the welcome card" #("card")
                  "A large card with room for words on both sides.")
          slip (Entity "feature" "the invitation" #("invitation" "invitation slip")
                  "The open invitation says, ‘Come early if you can. Help us choose where to meet.’ A crease runs between the two lines.")
          arrow (Entity "feature" "the blue arrow" #("arrow" "blue arrow")
                  "A blue arrow, large enough to see from a few steps away.")
          strip (Entity "feature" "the welcome strip" #("strip" "welcome strip")
                  "A strip with the word ‘Welcome’ in large letters.")}
  :fixtures [tab.id tray rail stand card slip arrow strip]
  :open-holders {tray "on" rail "on" stand "on" card "on"}
  :aliases {iona.id #("iona")
            lee.id #("lee")
            edna.id #("edna")
            tab.id #("tab" "index tab")}
  :answers {"where is the invitation" invitation-place
            "where is the tab" tab-place
            "where is the card" card-place
            "what did the invitation say" invitation-words
            "what did edna understand" edna-understanding
            "how is edna included" welcome-plan
            "what happened to the tab" tab-story}
  :village v))

(setv common #("greet edna at the edge"
               "open the invitation with iona"
               "fold the invitation with iona"
               "hear the mistake from edna"
               "test the waiting words with lee"
               "set out the tab with iona"
               "compare the card with lee"
               "give the tab back to iona"
               "hear the welcome ideas from edna"))

(setv walkthroughs
 {"arrow-end" (+ common #("choose the arrow with edna"
                          "set the card at the rail with lee"
                          "set the arrow with edna"
                          "try the arrow with iona"))
  "welcome-end" (+ common #("choose the welcome with edna"
                            "set the card at the stand with lee"
                            "set the welcome with edna"
                            "try the welcome with iona"))})

(setv optional-common
 #("greet edna at the edge"
   "open the invitation with iona"
   "read invitation closely"
   "fold the invitation with iona"
   "ask iona about her invitation"
   "ask edna what she saw"
   "hear the mistake from edna"
   "test the waiting words with lee"
   "ask lee about big letters"
   "set out the tab with iona"
   "compare the card with lee"
   "give the tab back to iona"
   "hear the welcome ideas from edna"))

(setv optional-walkthroughs
 {"arrow-end" (+ optional-common #("choose the arrow with edna"
                                   "set the card at the rail with lee"
                                   "set the arrow with edna"
                                   "try the arrow with iona"))
  "welcome-end" (+ optional-common #("choose the welcome with edna"
                                     "set the card at the stand with lee"
                                     "set the welcome with edna"
                                     "try the welcome with iona"))})

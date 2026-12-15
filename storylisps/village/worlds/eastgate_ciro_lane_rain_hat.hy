"Two endings and a hat on Market Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "ciro-lane-rain-hat")
      ciro (v.fact "ciro-lane")
      enzo (v.fact "enzo-lane")
      reem (v.fact "reem-moss")
      home (v.fact "eastgate-23-market-walk")
      road (v.fact "market-walk"))

(assert (= (hat.attribute "base") "nylon"))
(assert (and (= (hat.one "owner") ciro.id) (hat.allowed? "lend" ciro.id)))
(assert (and (= (get ciro.fields "pronouns") "he")
             (= (get enzo.fields "pronouns") "he")
             (= (get reem.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in ciro.id (enzo.targets "child"))))

(setv entry-room road.id
      anchor-facts #("ciro-lane-rain-hat" "ciro-lane" "enzo-lane" "reem-moss"
                     "eastgate-23-market-walk" "market-walk")
      page "hat-ending-page"
      perch "hat-ending-perch"
      pavement "hat-ending-pavement"
      pad "hat-ending-pad"
      stone "hat-ending-stone"
      middle "hat-ending-middle"
      ciro-side "hat-ending-ciro-side"
      enzo-side "hat-ending-enzo-side")

(defn hat-place [w] (at-item w hat.id))
(defn page-place [w] (at-item w page))
(defn stone-place [w] (at-item w stone))

(defn page-history [w]
  (cond
    (in "save-page" w.story)
      "Enzo let the page slip. You and Reem caught it from the pavement and set it on the pad."
    (in "page-falls" w.story)
      "Enzo let the page slip; it landed on the pavement."
    True
      "The page has not fallen."))

(defn ending-choice [w]
  (cond
    (in "choose-ciro" w.story) "The stone is on Ciro's side. Ciro is chosen to tell the story."
    (in "choose-enzo" w.story) "The stone is on Enzo's side. Enzo is chosen to tell the story."
    (in "set-stone" w.story) "The stone is in the middle. Neither person has been chosen to tell the story."
    True "The audience has not yet set out the stone."))

(defn story-progress [w]
  (cond
    (in "ciro-end" w.story) "Ciro finished with the bell waiting on shore."
    (in "enzo-end" w.story) "Enzo finished with the bell going out in the boat."
    (in "ciro-turn" w.story) "Ciro has set the bell beside the water in his story."
    (in "enzo-turn" w.story) "Enzo has set the bell in the boat in his story."
    (in "ciro-begin" w.story) "Ciro has begun his ending."
    (in "enzo-begin" w.story) "Enzo has begun his ending."
    (in "page-falls" w.story) "Enzo tried to tell an ending before the audience chose."
    (in "ciro-start" w.story) "Ciro has begun the story, but not its ending."
    True "Ciro has not begun the story yet."))

(setv story-type
  (connected-story
    "Ciro's Hat and the Bell"
    road.id
    "‘The boat comes back!’ Enzo calls, so suddenly that Reem nearly drops her cup. Ciro stops with his rain hat in his hands. ‘You haven't heard the rest,’ he says. On Market Walk, the three have been making up a story about a boat and a bell. Enzo wants a bright ending; Ciro wants a quiet one. Reem looks at you. ‘We need an audience, don't we?’"
    "Hear the story, then let the audience choose who tells its ending."
    {"ciro-end" #("ciro-tells" "Ciro holds his rain hat while the last sound of his story grows quieter.")
     "enzo-end" #("enzo-tells" "Enzo holds the borrowed rain hat while the last sound of his story grows quieter.")}
    #(
      (Beat "quiet-enzo" "quiet-enzo" enzo.id
        "You raise a hand. Enzo stops in the middle of another ‘back!’ and gives a quick smile. ‘All right. I was saving the boat too soon.’ His bright voice drops, though his foot still taps on the paving. Ciro looks up from the tan hat he is holding. Reem takes a sip and says, ‘Good. I want to hear how it got lost.’"
        "Enzo gave Ciro room to begin."
        :pattern "quiet ?thing for a moment")
      (Beat "ciro-start" "ciro-start" ciro.id
        "Ciro speaks quietly, and Reem leans closer. ‘A little boat was tied by the water. A bell hung inside it, for anyone who couldn't find the shore.’ One morning, he says, the boat was gone. The bell was still ringing, but the sound came from somewhere in the low cloud. Enzo opens his mouth, then closes it. Ciro smiles at that."
        "Ciro began the story of the boat and bell."
        :after #("quiet-enzo") :pattern "listen to ?thing begin")
      (Beat "page-falls" "page-falls" enzo.id
        "Enzo points at the story page on its low perch. ‘Then the boat comes straight back, with the bell ringing!’ He lifts the page to show you a little drawing, but a breeze catches its edge. The page slips from his fingers and lands on the pavement. ‘Oh,’ he says. Ciro looks at the page, then at Enzo. ‘That wasn't the end I had in mind.’"
        "Enzo's early ending sent the page onto the pavement."
        :after #("ciro-start") :reveal #(#(page pavement))
        :pattern "watch ?thing try the ending")
      (Beat "save-page" "save-page" reem.id
        "You reach the page with Reem before the breeze can turn it again. She holds one corner while you lift the other, and together you set it on a flat pad beside the perch. A little grit marks the blank edge, but the drawing is clear. ‘I thought I had a good grip,’ Enzo says. ‘I was looking at the boat, not the paper.’"
        "The page moved from the pavement to the pad."
        :after #("page-falls") :reveal #(#(page pad))
        :pattern "rescue the page with ?thing")
      (Beat "lend-hat" "lend-hat" ciro.id
        "Ciro turns his rain hat in his hands. ‘Let's use this. Whoever tells the ending can hold it, but it's still mine.’ He offers it to Reem, who takes it by the round edge. ‘You can give it to either of us after the choice,’ he tells her. Enzo nods. Reem holds the light hat close while you look at the saved page."
        "Ciro lent the hat to Reem for the choice."
        :after #("save-page") :reveal #(#(hat.id reem.id))
        :pattern "ask ?thing to lend the hat")
      (Beat "hear-plans" "hear-plans" reem.id
        "Reem points to two clear places beside the pad. ‘One for Ciro, one for Enzo. Put a stone on the side of the voice you want to hear finish.’ Ciro wants the bell to wait on shore for someone else. Enzo wants it to travel in the boat. ‘I'll hand the hat to the one you choose,’ Reem says. ‘Ciro has agreed to either loan.’"
        "Reem explained the two endings and the hat loan."
        :after #("lend-hat") :pattern "hear the choices from ?thing")
      (Beat "set-stone" "set-stone" reem.id
        "Reem finds a smooth stone in her pocket and sets it in the middle between the two places. It makes a small click. ‘That's the whole audience for now,’ she says to you. ‘One stone, one choice.’ Enzo bends to look at the two sides. Ciro keeps his eyes on the stone, as if it might roll before you touch it."
        "Reem set the voting stone in the middle."
        :after #("hear-plans") :reveal #(#(stone middle))
        :pattern "set out the stone with ?thing")

      (Beat "choose-ciro" "choose-ciro" reem.id
        "You slide the stone onto Ciro's side. Its smooth bottom makes a short, dry sound against the paving. Ciro takes a breath; Enzo looks at the stone and then gives his boy an open hand. ‘Go on, then. I want to hear where you leave it.’ Reem still holds the hat. She waits for you to ask for the handover."
        "The stone chose Ciro; Reem still holds the hat."
        :after #("set-stone") :group "teller-choice"
        :reveal #(#(stone ciro-side))
        :pattern "place the stone by ciro with ?thing")
      (Beat "hat-to-ciro" "hat-to-ciro" reem.id
        "Reem passes the rain hat back to Ciro. He takes it with both hands, his thumb resting along its gray trim. ‘Thank you,’ he says, and turns the plain cap so its edge faces him. Enzo moves his foot away from the stone. The page stays on the pad, where its small drawing can be seen without anyone lifting it."
        "Reem handed the hat to Ciro."
        :after #("choose-ciro") :reveal #(#(hat.id ciro.id))
        :pattern "return the hat to ciro with ?thing")
      (Beat "ciro-begin" "ciro-begin" ciro.id
        "Ciro holds the hat and begins again. ‘The person on shore listened. The sound was small, but it kept coming back between the waves.’ He gives the bell a little ring with his voice. Reem smiles without speaking. Enzo has his hands in his pockets now. The boat, Ciro says, was nearer than the person had first thought."
        "Ciro began his chosen ending."
        :after #("hat-to-ciro") :pattern "invite ?thing to begin the quiet ending")
      (Beat "ciro-turn" "ciro-turn" ciro.id
        "‘The person found the boat caught close to shore,’ Ciro says. ‘The rope had come loose, but the bell was still inside.’ He pauses, looking at the hat rather than at Enzo. In the story, the person lifts the bell out and sets it beside the water. Enzo starts to say something, then presses his lips together and listens."
        "Ciro placed the story bell beside the water."
        :after #("ciro-begin") :pattern "follow the bell with ?thing")
      (Beat "ciro-end" "ciro-end" ciro.id
        "‘The next person who came down to the water could ring it,’ Ciro says. ‘Then someone on shore would know where to look.’ He lets the last word go softly. Reem taps one finger against her cup, once, like a small bell. Enzo smiles. ‘It doesn't have to come back all the way,’ he says. Ciro keeps his hat in his hands."
        "Ciro finished with the bell waiting on shore."
        :after #("ciro-turn") :pattern "hear the quiet finish from ?thing")

      (Beat "choose-enzo" "choose-enzo" reem.id
        "You slide the stone onto Enzo's side. It clicks against a little bit of grit and comes to rest. Enzo looks surprised. ‘Mine? All right, I'll try not to tell it all in one breath.’ Ciro watches the stone, then nods to Reem. She still holds his hat; the choice has not yet passed it to Enzo."
        "The stone chose Enzo; Reem still holds the hat."
        :after #("set-stone") :group "teller-choice"
        :reveal #(#(stone enzo-side))
        :pattern "place the stone by enzo with ?thing")
      (Beat "hat-to-enzo" "hat-to-enzo" reem.id
        "Reem offers the rain hat to Enzo. He takes it carefully by the edge and looks to Ciro. ‘Just while I tell it,’ he says. Ciro nods. The hat sits between Enzo's hands, not on his head. Reem steps back beside you, leaving the page flat on the pad. Enzo draws a breath, then lets it out slowly."
        "Reem handed Ciro's hat to Enzo for the story."
        :after #("choose-enzo") :reveal #(#(hat.id enzo.id))
        :pattern "pass the hat to enzo with ?thing")
      (Beat "enzo-begin" "enzo-begin" enzo.id
        "Enzo holds the borrowed hat and lowers his voice. ‘The person on shore listened. The bell rang once, then twice, then not at all.’ He waits. Even Ciro looks up at the silence. ‘So the person called out,’ Enzo continues, ‘and heard the little boat bump against a stone.’ Reem lifts her cup as if to drink, but forgets."
        "Enzo began his chosen ending."
        :after #("hat-to-enzo") :pattern "invite ?thing to begin the bright ending")
      (Beat "enzo-turn" "enzo-turn" enzo.id
        "‘The person pulled the boat free,’ Enzo says, ‘but left the bell inside.’ He rocks Ciro's hat a little between his hands, as though it were the boat. ‘Someone farther out might need that sound too.’ Ciro watches the movement. ‘Make the rope long enough,’ he says. Enzo grins. In the story, he ties a long rope to the boat."
        "Enzo placed the story bell in the boat."
        :after #("enzo-begin") :pattern "follow the boat with ?thing")
      (Beat "enzo-end" "enzo-end" enzo.id
        "‘Out went the boat, ringing, with the rope running out behind it,’ Enzo says. ‘And someone in the low cloud heard it and followed the sound home.’ He gives the bell a bright, uneven ring. Reem laughs; Ciro adds a quieter ring of his own. Enzo still holds the borrowed hat. ‘I didn't bring the boat straight back after all,’ he says."
        "Enzo finished with the bell traveling in the boat."
        :after #("enzo-turn") :pattern "hear the bright finish from ?thing")

      (Beat "hat-detail" "hat-detail" ciro.id
        "Ciro describes his rain hat without reaching for it. ‘It's nylon, and the edge is round. There's no picture on either side.’ He likes that it can stand for a boat in a story without already having a boat drawn on it. ‘It's light, too. Enzo can make it move without needing to pull at the edge.’ He gives a quick smile."
        "Ciro described his plain nylon hat."
        :after #("lend-hat") :pattern "ask ?thing about the plain hat")
      (Beat "page-witness" "page-witness" reem.id
        "‘I saw the page leave Enzo's hand,’ Reem says. ‘He was showing us the drawing, not trying to throw it.’ She remembers the corner lifting before the rest of the sheet. ‘For a moment I thought it would go right along the walk.’ She holds her cup still to show how little room there was between the page and the breeze."
        "Reem described seeing the page fall."
        :after #("save-page") :pattern "ask ?thing what she saw fall")
      (Beat "enzo-memory" "enzo-memory" enzo.id
        "Enzo laughs at himself. ‘I heard a lost boat and wanted to get it home at once. I didn't even wait to hear what Ciro wanted the bell to do.’ He rubs a finger against his thumb. ‘And I thought I had that page by the corner. I had less of it than I thought.’ His voice stays bright, but he doesn't call out another ending."
        "Enzo recalled his early guess and his loose grip."
        :after #("page-falls") :pattern "ask ?thing about his first guess")
      (Beat "loan-detail" "loan-detail" ciro.id
        "‘I said Reem could hand my hat to either person telling the story,’ Ciro explains. ‘That doesn't make it a prize for keeping. I just wanted the person with the last words to have something to hold.’ He touches his own sleeve. ‘Sometimes my hands don't know what to do when people are listening. The hat gives them a place to be.’"
        "Ciro explained the limited loan."
        :after #("lend-hat") :pattern "ask ?thing why the hat matters")
      (Beat "audience-detail" "audience-detail" reem.id
        "Reem turns her cup between her palms. ‘I like hearing a story change,’ she says. ‘But if both voices speak at once, I miss the little bits.’ She gives you a kind look. ‘That's why I offered you the stone. I can listen while you decide which ending we hear today. The other idea doesn't have to be forgotten.’"
        "Reem explained why she offered the audience a choice."
        :after #("hear-plans") :pattern "ask ?thing about listening")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ciro.id road.id enzo.id road.id reem.id road.id}
    :props {hat.id ciro.id
            page perch
            perch road.id
            pavement road.id
            pad road.id
            stone None
            middle road.id
            ciro-side road.id
            enzo-side road.id}
    :local {page (Entity "feature" "the story page" #("page")
                   "A page with a small drawing of a boat and a bell.")
            perch (Entity "feature" "the low perch" #("perch")
                    "A low, flat place beside the walk.")
            pavement (Entity "feature" "the pavement" #("paving")
                       "The paving beside the low perch.")
            pad (Entity "feature" "the flat pad" #("pad")
                  "A flat pad beside the perch, with room for a page.")
            stone (Entity "feature" "the voting stone" #("stone")
                    "A small, smooth stone for the choice of the audience.")
            middle (Entity "feature" "the middle place" #("middle")
                     "The place between the two sides.")
            ciro-side (Entity "feature" "Ciro's side" #("ciro side")
                        "The place for choosing Ciro's voice.")
            enzo-side (Entity "feature" "Enzo's side" #("enzo side")
                        "The place for choosing Enzo's voice.")}
    :fixtures [hat.id page perch pavement pad stone middle ciro-side enzo-side]
    :open-holders {perch "on" pavement "on" pad "on" middle "on"
                   ciro-side "on" enzo-side "on"}
    :aliases {ciro.id #("ciro") enzo.id #("enzo") reem.id #("reem")
              hat.id #("rain hat" "hat")}
    :answers {"where is ciros rain hat" hat-place
              "where is the story page" page-place
              "where is the voting stone" stone-place
              "what happened to the page" page-history
              "who may tell the ending" ending-choice
              "how far has the story gone" story-progress}
    :village v))

(setv common
  #("quiet enzo for a moment"
    "listen to ciro begin"
    "watch enzo try the ending"
    "rescue the page with reem"
    "ask ciro to lend the hat"
    "hear the choices from reem"
    "set out the stone with reem"))

(setv walkthroughs
  {"ciro-end"
    (+ common #("place the stone by ciro with reem"
                "return the hat to ciro with reem"
                "invite ciro to begin the quiet ending"
                "follow the bell with ciro"
                "hear the quiet finish from ciro"))
   "enzo-end"
    (+ common #("place the stone by enzo with reem"
                "pass the hat to enzo with reem"
                "invite enzo to begin the bright ending"
                "follow the boat with enzo"
                "hear the bright finish from enzo"))})

(setv optional-walkthroughs
  {"ciro-end"
    (+ common #("ask enzo about his first guess"
                "ask reem what she saw fall"
                "ask ciro about the plain hat"
                "ask ciro why the hat matters"
                "ask reem about listening"
                "place the stone by ciro with reem"
                "return the hat to ciro with reem"
                "invite ciro to begin the quiet ending"
                "follow the bell with ciro"
                "hear the quiet finish from ciro"))
   "enzo-end"
    (+ common #("ask enzo about his first guess"
                "ask reem what she saw fall"
                "ask ciro about the plain hat"
                "ask ciro why the hat matters"
                "ask reem about listening"
                "place the stone by enzo with reem"
                "pass the hat to enzo with reem"
                "invite enzo to begin the bright ending"
                "follow the boat with enzo"
                "hear the bright finish from enzo"))})

"A paper fish and two strips on Pond Walk."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "safa-ames-notebook")
      safa (v.fact "safa-ames")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-25-pond-walk")
      street (v.fact "pond-walk")
      fish "ames-fish-paper-fish"
      wet "ames-fish-wet-patch"
      dry "ames-fish-dry-patch"
      landing "ames-fish-landing"
      dry-strip "ames-fish-dry-strip"
      wet-strip "ames-fish-wet-strip"
      tray "ames-fish-tray"
      board "ames-fish-board"
      dot "ames-fish-chalk-dot")

(assert (= (notebook.one "owner") safa.id))
(assert (and (= (notebook.attribute "base") "paper")
             (= (notebook.attribute "form") "book")
             (= (notebook.attribute "loan") "ask")))
(assert (and (notebook.allowed? "shift" safa.id)
             (= (get safa.fields "pronouns") "she")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (in zaki.id (safa.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in "bell-green" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("safa-ames-notebook" "safa-ames" "zaki-ames"
                     "coppermead-25-pond-walk" "pond-walk"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn fish-place [w]
  (at-item w fish))

(defn dry-place [w]
  (at-item w dry-strip))

(defn wet-place [w]
  (at-item w wet-strip))

(defn test-state [w]
  (cond
    (in "compare" w.story)
      "The dry strip slid when you blew; the wet strip stayed where Safa had laid it. The wet edge may have held it, but this was one small test."
    (in "wet-breath" w.story)
      "Your breath moved the dry strip. Safa's breath did not move the strip on the wet patch. You haven't compared the two results yet."
    (in "dry-breath" w.story)
      "Your breath moved the dry strip. The strip on the wet patch is still waiting for its turn."
    (in "set-strips" w.story)
      "The two strips are in place, one on a dry patch and one on the wet patch. Neither has had a breath across it yet."
    True
      "The strips haven't been set out or tested yet."))

(defn book-plan [w]
  (cond
    (in "board-end" w.story)
      "Safa wrote with the notebook on the board and then picked it up. She is holding it."
    (in "board-write" w.story)
      "Safa wrote with the notebook on the board. She hasn't picked it up yet."
    (in "board-place" w.story)
      "Safa put the notebook on the board. She hasn't written her line yet."
    (in "choose-board" w.story)
      "Safa chose the board, but she hasn't moved the notebook onto it yet."
    (in "tray-end" w.story)
      "Safa wrote with the notebook on the tray and left it there for the moment."
    (in "tray-write" w.story)
      "Safa wrote with the notebook on the tray. It is still there."
    (in "tray-place" w.story)
      "Safa put the notebook on the tray. She hasn't written her line yet."
    (in "choose-tray" w.story)
      "Safa chose the tray, but she hasn't moved the notebook onto it yet."
    True
      "Safa hasn't chosen the tray or the board."))

(defn spill-state [w]
  (if (in "wet-breath" w.story)
      "The wet patch is still beside the path. The wet strip stayed on it when Safa blew."
      "The wet patch is beside the path, with the paper fish on it."))

(setv story-type
 (connected-story
  "Safa's Fish and the Stubborn Strip"
  street.id
  "‘Help! A fish is going for a swim up Pond Walk!’ Safa points at a paper fish beside a fresh spill. Zaki looks down so fast that Safa laughs. The fish isn't going for a swim at all: one edge is stuck to the wet paving. Safa holds her small notebook and wants to write down a pond sound, but now she isn't sure where to set the book. A dry tray and a board are close by."
  "Help Safa test what the wet edge does, then make a place for her to write."
  {"tray-end" #("notebook-on-tray" "The notebook rests on the tray while Safa looks at her new line.")
   "board-end" #("notebook-in-hand" "Safa holds her notebook after writing on the board.")}
  #(
   (Beat "fish-joke" "fish-joke" safa.id
    "Safa waits until Zaki has bent close before she gives the fish a little wave. ‘It got you!’ she says. He laughs too, though he keeps looking at the paper. ‘For a moment I thought we'd have to catch it.’ The fish's tail lifts in the air, but its round head stays on the wet paving. Safa wants to know why."
    "Safa's paper fish made Zaki think it could swim."
    :pattern "greet ?thing about the fish")
   (Beat "spill-story" "spill-story" zaki.id
    "Zaki shows you his small cup. He had brought a little water outside, and he tipped some onto the paving when Safa called out. ‘I thought the wind was keeping the fish down,’ he says. Safa looks at the wet head and shakes hers. ‘Wind lifts it. Water sticks it.’ Zaki admits that he spoke before he looked closely."
    "Zaki spilled water and guessed that wind held the fish."
    :after #("fish-joke") :pattern "hear ?thing about the spill")
   (Beat "book-wish" "book-wish" safa.id
    "Safa opens her hand just enough to show you the cream edge of her notebook, then closes her fingers around it again. ‘I heard a plip at the pond,’ she says. ‘I want to write it before I forget.’ She had meant to set the book on the paving. Zaki points to the spill; she pulls the book closer and asks for another idea."
    "Safa wants to record a pond sound without setting her book on the wet paving."
    :after #("spill-story") :pattern "hear ?thing about the plip")
   (Beat "set-strips" "set-strips" zaki.id
    "Zaki offers two small strips of paper from his pocket. At his request, you lay one on a dry patch and the other across the edge of the spill. Their ends point the same way. Safa keeps her notebook in her hand and crouches beside you. ‘Now blow them,’ she says. Zaki asks for a gentle breath across each, not a great shout."
    "The visitor set one strip on each patch."
    :after #("book-wish")
    :reveal #(#(dry-strip dry) #(wet-strip wet))
    :pattern "set out strips with ?thing")
   (Beat "dry-breath" "dry-breath" zaki.id
    "You blow gently across the dry strip. It lifts, slides over the paving and stops at a little chalk mark beyond the dry patch. Zaki follows it with one finger without touching it. ‘That moved more than I thought it would.’ Safa peers at the other strip, still lying across the spill, and draws a breath. The two papers started in the same direction."
    "A gentle breath moved the dry strip to the landing."
    :after #("set-strips")
    :reveal #(#(dry-strip landing))
    :pattern "blow across the dry strip with ?thing")
   (Beat "wet-breath" "wet-breath" safa.id
    "Safa blows gently across the strip on the wet patch. Its dry tip lifts, but its wet edge stays against the paving. She blows once more, about as softly, and the strip still doesn't slide. Zaki crouches on the other side. ‘Oh,’ he says. ‘I called it wind without trying the water.’ Safa grins, but lets him see the paper before she speaks."
    "The wet strip stayed in place under Safa's breath."
    :after #("dry-breath")
    :pattern "blow across the wet strip with ?thing")
   (Beat "compare" "compare" safa.id
    "You point from the strip that slid to the one still on the spill. Safa touches the wet paving beside it. ‘The wet edge held this one,’ she says. Zaki nods. ‘It looks that way here. We tried two strips, not every bit of paper in the world.’ He no longer wants to set her notebook on the paving, even on the dry patch."
    "The two strips gave different results in the small test."
    :after #("wet-breath")
    :pattern "compare the strips with ?thing")
   (Beat "choose-tray" "choose-tray" safa.id
    "Safa studies the shallow tray. ‘I could put my book there and leave it open while I listen again.’ Zaki likes the raised edge, though he points out that she will still need to hold the page if the air lifts it. Safa chooses the tray and points to its dry bottom. Her notebook is still in her hand; she hasn't put it down."
    "Safa chose the tray; the notebook has not moved."
    :after #("compare") :group "writing-place"
    :pattern "choose the tray with ?thing")
   (Beat "tray-place" "tray-place" safa.id
    "Safa carries the notebook the short way to the tray and sets it in the dry bottom. She turns it so the open edge faces her, then rests a fingertip on the cover. The cream book is visible between the sides of the tray. Zaki doesn't touch it. ‘There's room for your hand too,’ he says, moving his own hand out of her light."
    "Safa placed her notebook on the tray."
    :after #("choose-tray")
    :reveal #(#(notebook.id tray))
    :pattern "settle the notebook on the tray with ?thing")
   (Beat "tray-write" "tray-write" safa.id
    "Safa opens the notebook on the tray. With Zaki's pencil she writes ‘plip’ in a careful line, then adds another ‘plip’ beside it. The second one is smaller. ‘That was the little sound after the big one,’ she says. A page lifts; she holds its corner while she finishes. Zaki watches the pencil rather than guessing what she will write next."
    "Safa wrote her pond sounds with the notebook on the tray."
    :after #("tray-place")
    :pattern "write the pond sound on the tray with ?thing")
   (Beat "tray-end" "tray-end" safa.id
    "Safa closes the notebook and leaves it on the tray while she listens. There is a soft plip from the pond, then nothing for a moment. ‘That one was smaller still,’ she says, holding up a finger. Zaki smiles. He offers the pencil again, but she wants to wait and hear whether the sound comes back before she opens the book."
    "Safa left her closed notebook on the tray."
    :after #("tray-write")
    :pattern "listen beside the tray with ?thing")
   (Beat "choose-board" "choose-board" safa.id
    "Safa looks at the board instead. ‘I want to bring my book close again as soon as I've written,’ she says. The board gives her a flat place for the short line, and she can lift the book afterward. Zaki moves aside so she can reach it. Safa chooses the board, but she is still holding her notebook; she hasn't set it down."
    "Safa chose the board; the notebook has not moved."
    :after #("compare") :group "writing-place"
    :pattern "choose the board with ?thing")
   (Beat "board-place" "board-place" safa.id
    "Safa sets her notebook on the dry board and opens it toward herself. You steady the near edge of the board while she finds a clear page. Zaki offers his pencil, point first and then, catching himself, turns it around so she can take it by the other end. ‘Better,’ Safa says. The notebook lies flat and visible on the board."
    "Safa placed her notebook on the board."
    :after #("choose-board")
    :reveal #(#(notebook.id board))
    :pattern "settle the notebook on the board with ?thing")
   (Beat "board-write" "board-write" safa.id
    "Safa writes ‘plip’ and then draws a small round ring beside the word. ‘That's where the sound went,’ she says. Zaki leans close to see the ring, but she asks him to give her a little more light. He shifts aside, and she adds a second, smaller ring. The notebook stays on the board while she finishes the drawing."
    "Safa wrote and drew with the notebook on the board."
    :after #("board-place")
    :pattern "write the pond sound on the board with ?thing")
   (Beat "board-end" "board-end" safa.id
    "Safa closes her notebook and lifts it from the board. She holds it against her coat while she listens for another plip. Zaki takes back his pencil, and you let go of the board. A small sound comes from the pond. Safa smiles into the book's plain cover. ‘I'll put that one in later,’ she says, and keeps the notebook in her hand."
    "Safa lifted her notebook from the board and holds it."
    :after #("board-write")
    :reveal #(#(notebook.id safa.id))
    :pattern "listen beside the board with ?thing")
   (Beat "fish-memory" "fish-memory" zaki.id
    "Zaki puts a hand on his chest. ‘She said fish, and I was already thinking where to find a bowl.’ Safa laughs at that. He says the paper tail made him think the fish could swim for a moment because it lifted, but he had not seen the head move. ‘Next time I'll look at both ends before I go looking for a bowl.’ Safa gives him a nod without a smile."
    "Zaki recalled what he thought when Safa called out."
    :after #("fish-joke")
    :pattern "ask ?thing about the bowl")
   (Beat "book-owner" "book-owner" safa.id
    "‘It's mine,’ Safa says of the notebook. ‘I keep things I want to remember in it.’ She likes its small size because it fits her hand, and she likes the plain cover because she can tell which way round she has it by the seam. She doesn't offer the book to you; she would rather make the marks herself."
    "Safa described her notebook and wants to write in it herself."
    :after #("fish-joke")
    :pattern "ask ?thing about her notebook")
   (Beat "feel-spill" "feel-spill" zaki.id
    "Zaki points to a clear edge of the spill, away from the paper. You touch the paving there; your fingertip comes away wet. ‘That's where my cup went,’ he says. Safa holds out her own finger and compares the wet place with a dry bit beside it. She doesn't lift either strip. Zaki lets her make up her own mind about what she feels."
    "The visitor and Safa felt the wet paving beside the strips."
    :after #("set-strips")
    :pattern "feel the spill with ?thing")
   (Beat "mark-landing" "mark-landing" zaki.id
    "You make a small chalk dot beside the place where the dry strip stopped. Zaki bends to see it. ‘That gives us a place to point to,’ he says. He doesn't call it a measure of every breath: you only tried that strip there once. Safa likes the dot because it looks like a tiny pond seen from high above."
    "The visitor marked the dry strip's landing with a chalk dot."
    :after #("compare")
    :reveal #(#(dot landing))
    :pattern "mark the landing with ?thing")
   (Beat "shade-talk" "shade-talk" zaki.id
    "Zaki looks at the shade across the paving and then at the two dry supports. ‘I can stand where I don't put my shadow over your page,’ he tells Safa. She says a little shade is fine, but she wants to see her pencil marks. He steps to one side to show her the difference, and she chooses where she would like him to stand."
    "Zaki and Safa considered the light for her writing."
    :after #("compare")
    :pattern "discuss the shade with ?thing")
   (Beat "sound-talk" "sound-talk" safa.id
    "Safa makes a little ‘plip’ with her lips. ‘The first one was big, and the next one was little,’ she says. She doesn't know what made the sound at the pond. Zaki suggests a drop of water, and she says it might have been, but she wants to remember the sound rather than write down his guess as if she saw it."
    "Safa described the sound without claiming to know its cause."
    :after #("book-wish")
    :pattern "listen to the sound with ?thing")
   (Beat "paper-talk" "paper-talk" zaki.id
    "Zaki holds up his empty hands. ‘I was too quick with my answer about the fish,’ he says. ‘Seeing that tail lift made me think about air, and I missed the wet bit underneath.’ Safa says she liked finding out more than simply telling him he was wrong. He asks her what else they might try another day, and she suggests a bigger fish."
    "Zaki remembered why he first guessed wind."
    :after #("compare")
    :pattern "ask ?thing about his guess")
  )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {safa.id street.id zaki.id street.id}
  :props {notebook.id safa.id
          fish wet wet street.id dry street.id landing street.id
          dry-strip None wet-strip None tray street.id board street.id dot None}
  :local {fish (Entity "feature" "the paper fish" #("fish")
                 "A small paper fish with a round head and a pointed tail.")
          wet (Entity "feature" "the wet patch" #("wet patch" "spill")
                "A patch of water on the paving beside the path.")
          dry (Entity "feature" "the dry patch" #("dry patch")
                "A dry patch of paving beside the spill.")
          landing (Entity "feature" "the landing" #("landing")
                    "A place on the paving beyond the dry patch.")
          dry-strip (Entity "feature" "the dry strip" #("dry strip")
                      "A narrow strip of paper.")
          wet-strip (Entity "feature" "the wet strip" #("wet strip")
                      "A narrow strip of paper.")
          tray (Entity "feature" "the dry tray" #("tray")
                 "A shallow tray with a flat bottom and raised sides.")
          board (Entity "feature" "the dry board" #("board")
                  "A small board with a flat face.")
          dot (Entity "feature" "the chalk dot" #("dot")
                "A small chalk dot beside the strip's landing.")}
  :details {notebook.id "A small cream notebook with a plain cover and a seam."}
  :aliases {safa.id #("safa") zaki.id #("zaki") notebook.id #("notebook")}
  :fixtures [notebook.id fish wet dry landing dry-strip wet-strip tray board dot]
  :open-holders {wet "on" dry "on" landing "on" tray "on" board "on"}
  :answers {"where is safas notebook" notebook-place
            "where is the paper fish" fish-place
            "where is the dry strip" dry-place
            "where is the wet strip" wet-place
            "what did the strips show" test-state
            "what has safa chosen" book-plan
            "where is the spill" spill-state}
  :village v))

(setv common #("greet safa about the fish"
               "hear zaki about the spill"
               "hear safa about the plip"
               "set out strips with zaki"
               "blow across the dry strip with zaki"
               "blow across the wet strip with safa"
               "compare the strips with safa")
      walkthroughs
      {"tray-end" (+ common #("choose the tray with safa"
                              "settle the notebook on the tray with safa"
                              "write the pond sound on the tray with safa"
                              "listen beside the tray with safa"))
       "board-end" (+ common #("choose the board with safa"
                               "settle the notebook on the board with safa"
                               "write the pond sound on the board with safa"
                               "listen beside the board with safa"))}
      optional-walkthroughs
      {"tray-end" (+ common #("ask zaki about the bowl"
                              "ask safa about her notebook"
                              "feel the spill with zaki"
                              "mark the landing with zaki"
                              "discuss the shade with zaki"
                              "listen to the sound with safa"
                              "ask zaki about his guess"
                              "choose the tray with safa"
                              "settle the notebook on the tray with safa"
                              "write the pond sound on the tray with safa"
                              "listen beside the tray with safa"))
       "board-end" (+ common #("ask zaki about the bowl"
                               "ask safa about her notebook"
                               "feel the spill with zaki"
                               "mark the landing with zaki"
                               "discuss the shade with zaki"
                               "listen to the sound with safa"
                               "ask zaki about his guess"
                               "choose the board with safa"
                               "settle the notebook on the board with safa"
                               "write the pond sound on the board with safa"
                               "listen beside the board with safa"))})

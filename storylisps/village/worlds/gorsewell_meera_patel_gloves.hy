"An old page and a pair of green gloves bring an afternoon back in pieces."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "meera-patel-gloves")
      meera (v.fact "meera-patel")
      kiran (v.fact "kiran-patel")
      lou (v.fact "lou-hart")
      home (v.fact "gorsewell-23-well-steps")
      street (v.fact "well-steps")
      page "green-fold-page"
      board "green-fold-board"
      envelope "green-fold-envelope")

(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (gloves.one "owner") meera.id)
             (gloves.allowed? "shift" meera.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get meera.fields "pronouns") "she")
             (= (get kiran.fields "pronouns") "they")
             (= (get lou.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("meera-patel-gloves" "meera-patel" "kiran-patel"
                     "lou-hart" "gorsewell-23-well-steps" "well-steps"))

(defn page-place [w]
  (at-item w page))

(defn gloves-place [w]
  (at-item w gloves.id))

(defn page-words [w]
  (cond
    (in "read-writing" w.story)
    "Meera wrote that Lou wore her gloves while she folded the page. She says she wrote it that afternoon; it is a record, not another person's memory."
    (in "open-page" w.story)
    "There is pencil writing inside the open page, but you have not read it yet."
    True
    "The writing is inside the old fold. You have not opened it."))

(defn lou-memory [w]
  (if (in "read-writing" w.story)
    "Lou first remembered wearing the gloves and folding the page. Meera's old writing makes them less sure about who folded it."
    "Lou has not yet compared their memory with the writing inside the page."))

(defn meera-memory [w]
  (cond
    (in "read-writing" w.story)
    "Meera first remembered wearing the gloves herself. She now thinks her old writing is a good reason to question that memory."
    (in "hear-meera" w.story)
    "Meera remembers wearing the gloves herself, though she is not certain."
    True
    "Meera has not yet told you how she remembers the afternoon."))

(defn kiran-news [w]
  (cond
    (in "tell-fold" w.story)
    "You told Kiran about Meera's old account of the fold, including that Lou remembered it differently."
    (in "tell-loan" w.story)
    "You told Kiran about the glove loan in Meera's old account, including that Meera first remembered it differently."
    (in "choose-fold" w.story)
    "You have chosen the fold to tell Kiran about, but you have not told them yet."
    (in "choose-loan" w.story)
    "You have chosen the glove loan to tell Kiran about, but you have not told them yet."
    (in "kiran-request" w.story)
    "Kiran has asked for one part of the afternoon to draw. You have not chosen which part to tell them."
    True
    "Kiran has not yet asked which part of the afternoon to draw."))

(setv story-type
  (connected-story
    "The Green Gloves and the Old Fold"
    street.id
    "A page slides out of Meera's bag and stops under her boot on Well Steps. She has her green gloves in one hand. Lou sets a small board on the curb, and Kiran waits a few steps away with a pencil. The page is from an afternoon Meera and Lou remember differently. Kiran wants to make a drawing of it, but first someone needs to catch the page."
    "Save the page, hear both memories, and help Kiran choose a part of the afternoon to draw."
    {"loan-end" #("gloves-on-board" "Kiran begins a drawing beside the gloves. Meera leaves them on the board for the moment.")
     "fold-end" #("page-in-envelope" "Kiran begins a drawing while the old page rests in its envelope. Meera keeps her gloves in hand.")}
    #(
      (Beat "page-start" "page-start" meera.id
        "Meera lifts her boot a little, then brings it down beside the page as the breeze turns an edge. ‘That came out of my bag,’ she says. ‘It's from the afternoon Lou and I made a paper boat. I wanted to show Kiran, but I don't want a boot mark across it.’ Lou points to the board on the curb. Kiran holds their pencil still."
        "Meera recognized the old page and asked for help with it."
        :pattern "ask ?thing about the loose page")

      (Beat "catch-page" "catch-page" meera.id
        "You crouch as Meera lifts her boot. The page slips once against your fingers, but you catch the corner and slide it onto the board. Lou holds the board steady by its edge. The old fold stays shut, with a little chalk on the outside. ‘Good catch,’ Meera says. Kiran steps closer, then stops to give you room."
        "The visitor caught the page and placed it on the board."
        :after #("page-start")
        :reveal #(#(page board))
        :pattern "catch the page with ?thing")

      (Beat "first-idea" "first-idea" lou.id
        "You suggest that Meera must have worn the gloves while she made the boat. Lou shakes their head at once. ‘I remember those green gloves on my hands. They were too small for me, and I kept pulling at the cuffs.’ Meera looks down at the pair she is holding. ‘I thought I had them on,’ she says. Neither reaches for the page yet."
        "Lou didn't agree with the visitor's first idea."
        :after #("catch-page")
        :pattern "suggest meera wore them to ?thing")

      (Beat "hear-meera" "hear-meera" meera.id
        "‘I remember warm hands and a cold bit of paper,’ Meera says. ‘I thought the warm hands were mine, inside the gloves.’ She rubs a gray cuff with her thumb. ‘I can almost see the boat on the curb. But I can't see who was sitting on which side.’ Lou listens without interrupting. Kiran draws a small circle in the air with their pencil."
        "Meera described her memory of wearing the gloves."
        :after #("first-idea")
        :pattern "hear the warm hands from ?thing")

      (Beat "hear-lou" "hear-lou" lou.id
        "Lou holds out their bare hands, then curls their fingers as if working a crease. ‘I remember borrowing the gloves, and I remember folding the paper. I thought I did both.’ They smile at Meera. ‘You were having a good laugh because I couldn't get a neat point.’ Meera laughs again, but says she cannot remember who made the point. The closed page lies between them."
        "Lou remembered the loan and thought they had made the fold."
        :after #("hear-meera")
        :pattern "hear the other memory from ?thing")

      (Beat "open-page" "open-page" page
        "You ease the old crease apart on the board. The paper gives a dry little crackle, and a pencil line appears inside. There is writing there too, tucked below a rough drawing of a boat. Meera leans in. Lou moves a hand away from the edge so the light falls across the page. Kiran waits with their pencil above their own blank paper."
        "The visitor opened the old page."
        :after #("hear-lou")
        :pattern "unfold ?thing on the board")

      (Beat "read-writing" "read-writing" meera.id
        "You read the pencil words aloud: ‘Lou wore my gloves. I folded the page.’ Meera recognizes her own writing. ‘I wrote that for Kiran that afternoon, before we came home,’ she says. Lou bends closer. ‘Then perhaps I only watched you fold it. I was so sure it was me.’ Meera looks at the gloves again. Her old note gives her a reason to doubt her warm hands."
        "Meera's old writing called both memories into question."
        :after #("open-page")
        :pattern "read the writing with ?thing")

      (Beat "kiran-request" "kiran-request" kiran.id
        "Kiran comes over with their blank paper. ‘I want to draw that afternoon, but I only have room for one part,’ they say. ‘Tell me about the gloves, or tell me about the fold. Please tell me if someone remembers it another way.’ They set the pencil against the paper without drawing. Meera and Lou look at you; neither chooses for Kiran."
        "Kiran asked for one part of the afternoon, including the fact that they didn't agree."
        :after #("read-writing")
        :pattern "ask ?thing what they want to draw")

      (Beat "choose-loan" "choose-loan" kiran.id
        "You offer Kiran the part about the gloves. ‘The loan, then,’ they say, and hold their pencil over the blank paper. Meera opens her hand a little so the green wool shows, but keeps the pair in her grip. Lou looks at the small gray cuffs. The gloves and the page have not moved; you still need to tell Kiran what the writing says."
        "The visitor chose the glove loan to tell Kiran."
        :after #("kiran-request") :group "drawing-choice"
        :pattern "choose the glove story for ?thing")

      (Beat "tell-loan" "tell-loan" kiran.id
        "You tell Kiran that Meera wrote of Lou wearing the gloves, although Meera first remembered wearing them herself. Kiran makes two small shapes on their paper. ‘I'll draw them on Lou's hands,’ they say. Meera nods, then points at the narrow cuffs. ‘You can see why Lou remembers pulling at those.’ Lou holds up their hands for Kiran to compare, still without the gloves."
        "Kiran heard the account of the loan and Meera's different memory."
        :after #("choose-loan")
        :pattern "tell the glove account to ?thing")

      (Beat "show-gloves" "show-gloves" meera.id
        "At your request, Meera lays her gloves side by side on the board, clear of the old page. The green wool looks darker against the pale paper, and the gray trim makes a small line at each cuff. ‘You can look as long as you need,’ she tells Kiran. She keeps a finger near one glove to stop the breeze turning it over."
        "Meera placed her gloves on the board for Kiran to see."
        :after #("tell-loan")
        :reveal #(#(gloves.id board))
        :pattern "ask ?thing to show the gloves")

      (Beat "draw-cuffs" "draw-cuffs" kiran.id
        "Kiran crouches by the board and studies the gray trim. Their pencil makes two short lines, then a longer one for Lou's sleeve. ‘The cuffs looked bigger in my head,’ they say. Lou laughs softly. ‘They felt smaller on my hands.’ Kiran adds a little space between the glove and the sleeve. Meera leaves the pair where Kiran can see them."
        "Kiran used the visible cuffs in their drawing."
        :after #("show-gloves")
        :pattern "help ?thing draw the cuffs")

      (Beat "loan-end" "loan-end" lou.id
        "Lou holds one hand out while Kiran adds the last pencil line. ‘Not too neat,’ Lou says. ‘I was pulling at those cuffs.’ Kiran gives the drawing a crooked finger and grins. Meera picks a bit of chalk from the board, leaving her gloves beside the open page. The three look at the drawing together, with room left around it for Kiran to add more later."
        "Kiran finished the first part of the glove drawing."
        :after #("draw-cuffs")
        :pattern "finish the glove drawing with ?thing")

      (Beat "choose-fold" "choose-fold" kiran.id
        "You offer Kiran the part about the fold. They turn their pencil in their fingers. ‘I can draw a boat with a hand making the point,’ they say. Meera looks at the old crease; Lou looks at their own hands. The page stays open on the board and Meera still holds her gloves. You have chosen what to tell, not moved either thing."
        "The visitor chose the paper fold to tell Kiran."
        :after #("kiran-request") :group "drawing-choice"
        :pattern "choose the fold story for ?thing")

      (Beat "tell-fold" "tell-fold" kiran.id
        "You tell Kiran that Meera wrote she folded the page, though Lou first remembered doing it. Kiran draws a long line, then stops. ‘Whose hand should I draw?’ Meera points to the writing. ‘I think mine, from what I wrote then. Lou remembers it another way.’ Lou nods. ‘I might have been watching. I can't be sure now.’ Kiran starts a hand beside the line."
        "Kiran heard the account of the fold and Lou's different memory."
        :after #("choose-fold")
        :pattern "tell the fold account to ?thing")

      (Beat "shelter-page" "shelter-page" page
        "You fold the old page along its existing crease and slide it into the open envelope on the board. Meera holds the envelope steady while you work. The paper's corner stays visible at the mouth, but the writing is sheltered inside. ‘That will fit in my bag later,’ she says. Kiran watches the angle of your hands, then turns back to their drawing."
        "The visitor folded the page and put it in the envelope."
        :after #("tell-fold")
        :reveal #(#(page envelope))
        :pattern "shelter ?thing in the envelope")

      (Beat "draw-point" "draw-point" kiran.id
        "Kiran makes a sharp point on the paper boat in their drawing, then rubs it out. ‘I want it a bit crooked,’ they say. Lou holds a finger beside the line without touching the paper. ‘That looks more like the one I remember.’ Meera keeps her gloves in her hand and shows Kiran how she would have pressed a crease with her thumb."
        "Kiran drew the remembered boat point."
        :after #("shelter-page")
        :pattern "help ?thing draw the point")

      (Beat "fold-end" "fold-end" meera.id
        "Meera watches Kiran add a thumb beside the crease. ‘That's the part I wanted to show you,’ she says. Kiran leaves a small space by the boat for Lou to add a line later. The envelope remains on the board, with the old page inside; Meera's green gloves are still in her hand. Lou asks to see the drawing from the other side."
        "Kiran finished the first part of the fold drawing."
        :after #("draw-point")
        :pattern "finish the fold drawing with ?thing")

      (Beat "cuff-memory" "cuff-memory" lou.id
        "‘I remember the cuffs because I kept trying to pull them down,’ Lou says. They pull at their bare sleeve to show you the movement. ‘That part feels clear. The fold doesn't feel quite so clear after seeing Meera's words.’ They turn their palm up and study it. ‘I wish I could ask my hands which bit they did, but they're not telling.’"
        "Lou separated their clear memory of the cuffs from the uncertain fold."
        :after #("read-writing")
        :pattern "ask ?thing about the cuffs")

      (Beat "writing-memory" "writing-memory" meera.id
        "Meera traces a letter in the air. ‘I used to make my lopsided e like that,’ she says. ‘I wrote the line for Kiran, not to prove anything. We meant to show them the boat, and then the page went into my bag.’ She smiles at Lou. ‘I didn't know my own words would catch me out.’ Lou gives her a small bow."
        "Meera explained why she wrote the old line."
        :after #("read-writing")
        :pattern "ask ?thing about the pencil line")

      (Beat "drawing-wish" "drawing-wish" kiran.id
        "Kiran turns their pencil to show you its blunt end. ‘I like drawing hands when they're doing something,’ they say. ‘A hand wearing a glove and a hand making a fold would look different.’ They hold their own hand over the paper, then curl a finger. ‘I don't need everyone to remember the same thing. I just want to know which bit I'm drawing.’"
        "Kiran described what they find interesting about the drawing."
        :after #("kiran-request")
        :pattern "ask ?thing about drawing hands")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {meera.id street.id kiran.id street.id lou.id street.id}
    :props {gloves.id meera.id page street.id board street.id envelope board}
    :local {page (Entity "feature" "the old page" #("page")
                   "An old piece of paper with a crease, a little chalk and pencil writing.")
            board (Entity "feature" "the small board" #("board")
                    "A small board set beside the curb.")
            envelope (Entity "feature" "the open envelope" #("envelope")
                       "An envelope with an open mouth.")}
    :fixtures [gloves.id page board envelope]
    :open-holders {board "on" envelope "in"}
    :aliases {meera.id #("meera")
              kiran.id #("kiran")
              lou.id #("lou")
              gloves.id #("gloves")}
    :answers {"where is the page" page-place
              "where are the gloves" gloves-place
              "what does the page say" page-words
              "what does lou remember" lou-memory
              "what does meera remember" meera-memory
              "what does kiran know" kiran-news}
    :village v))

(setv common
  #("ask meera about the loose page"
    "where is the page"
    "catch the page with meera"
    "where is the page"
    "suggest meera wore them to lou"
    "hear the warm hands from meera"
    "hear the other memory from lou"
    "what does the page say"
    "unfold page on the board"
    "what does the page say"
    "read the writing with meera"
    "what does the page say"
    "ask kiran what they want to draw"))

(setv walkthroughs
  {"loan-end"
   (+ common
      #("choose the glove story for kiran"
        "what does kiran know"
        "tell the glove account to kiran"
        "what does kiran know"
        "where are the gloves"
        "ask meera to show the gloves"
        "where are the gloves"
        "help kiran draw the cuffs"
        "finish the glove drawing with lou"))
   "fold-end"
   (+ common
      #("choose the fold story for kiran"
        "what does kiran know"
        "tell the fold account to kiran"
        "what does kiran know"
        "where is the page"
        "shelter page in the envelope"
        "where is the page"
        "help kiran draw the point"
        "finish the fold drawing with meera"))})

(setv optional-walkthroughs
  {"loan-end"
   (+ common
      #("ask lou about the cuffs"
        "ask meera about the pencil line"
        "ask kiran about drawing hands"
        "choose the glove story for kiran"
        "tell the glove account to kiran"
        "where are the gloves"
        "ask meera to show the gloves"
        "where are the gloves"
        "help kiran draw the cuffs"
        "finish the glove drawing with lou"))
   "fold-end"
   (+ common
      #("ask lou about the cuffs"
        "ask meera about the pencil line"
        "ask kiran about drawing hands"
        "choose the fold story for kiran"
        "tell the fold account to kiran"
        "where is the page"
        "shelter page in the envelope"
        "where is the page"
        "help kiran draw the point"
        "finish the fold drawing with meera"))})

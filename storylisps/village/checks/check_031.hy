"The Evening Round, a Coppermead story about how to read a story together."

(import sys)
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance])
(import storylisps.village.checks.replay [replay-route run-story-check])

(setv village (Village)
      ames-home (village.fact "coppermead-25-pond-walk")
      zaki (village.fact "zaki-ames")
      safa (village.fact "safa-ames")
      north-home (village.fact "coppermead-27-nettle-end")
      mika (village.fact "mika-north")
      jay (village.fact "jay-north")
      ren-home (village.fact "coppermead-29-copper-way")
      ren (village.fact "ren-tan")
      ula-home (village.fact "coppermead-31-bell-green")
      ula (village.fact "ula-dunn")
      pond (village.one ames-home.id "street")
      nettle (village.one north-home.id "street")
      copper (village.one ren-home.id "street")
      bell (village.one ula-home.id "street")
      context "autumn-dusk"
      tray "story-tray"
      cards "opening-cards"
      sleeve "paper-sleeve"
      page "last-page"
      marker "starting-card")

(for [[person home] [[zaki ames-home] [safa ames-home] [mika north-home] [jay north-home]
                     [ren ren-home] [ula ula-home]]]
  (assert (= home.id (person.one "home")))
  (assert (in person.id (home.targets "residents")))
  (assert (= (get home.fields "access") "family")))
(assert (= (safa.one "parent") zaki.id))
(assert (= (jay.one "parent") mika.id))
(assert (in mika.id (zaki.targets "neighbor")))
(assert (in ren.id (mika.targets "neighbor")))
(assert (in ula.id (ren.targets "neighbor")))
(assert (= (get zaki.fields "role") "cook"))
(assert (= (get ula.fields "role") "baker"))
(assert (= (get ren.fields "role") "courier"))
(for [[from to] [[pond nettle] [nettle copper] [copper bell] [bell pond]]]
  (assert (in to.id (from.targets "joins"))))

(defn plan-answer [world]
  (cond
    (in "opened-at-ames" world.story)
      (+ zaki.name " is hosting a reading at the doorstep of " ames-home.name
         ". Safa will read the first card and Jay will open Ula's last page.")
    (in "sent-around" world.story)
      (+ ren.name " is taking the story around the four houses. " ula.name
         " has the starting card and reads from her doorway first.")
    True "There is a story to read, but the neighbors have not agreed how to start it."))

(defn card-answer [world]
  (cond
    (in "opened-at-ames" world.story) (+ "Safa will read first. " (at-item world marker))
    (in "sent-around" world.story) (+ "Ula will read first. " (at-item world marker))
    True "Nobody has the first turn yet."))

(setv EveningRound
  (connected-story
    "The Evening Round" ames-home.id
    (+ "At " ames-home.name " there is a tray on the little table just inside the open door. "
       "Zaki kept his old shopping lists for Safa and Jay to write on, and they have each put part of a story on the backs. "
       "Safa has made the opening about a bear trying to get a chair out through a window. Yesterday she wanted to be the bear and read the story herself. "
       "Today she has asked whether anyone would mind if she just did the first line. "
       "The last page is still with Ula. When you call at the Ames house, Safa is holding the top card against her sleeve so no one can read it early.")
    "Find a way for the four households to share the story that gives Safa a start and leaves Ula free to watch her bread."
    {"opened-at-ames" #("reading-at-ames"
       "Safa takes the first card. The bear has found a chair, but nobody is quite sure how broad his shoulders are. At the edge of the doorstep, Ren finally sits down.")
     "sent-around" #("reading-in-the-round"
       "Ula reads the opening through the gap in her door. Before she has quite finished saying bear, Ren has sat down on the step to listen. Nobody at the other end of the street has to hear a word before their turn.")}
    #((Beat "zaki-offered" "ask-story" zaki.id
        (+ "Zaki slips a folded dish towel under the tray so it stops knocking. “I'm happy to have everyone here if they want,” he says. "
           "“I can turn the chairs toward the path and make enough room for the people who'd rather stand. I've put things in a row all day, though. "
           "When it starts, could someone else tell us who goes next?”")
        "Zaki offered his doorstep and asked someone else to handle the order of readers."
        :pattern "ask ?thing about reading tonight")
      (Beat "safa-offered" "ask-first-line" safa.id
        "“Can I do just the first one?” Safa asks. “I know how to say what the bear says. I don't know how to ask everybody to be quiet.” She gives you the smallest card, the one she made to show whose turn it is. “If Ula starts where she is, I can be second. I only need somebody to know when I'm next.”"
        "Safa gave you the starting card and said she was happy to read first or second."
        :after #("zaki-offered") :reveal #(#(marker "pack"))
        :pattern "ask ?thing about the first line")
      (Beat "mika-offered" "ask-house" mika.id
        (+ "At " north-home.name ", Mika holds up a finger before you can finish asking. “A plan we can actually tell people,” they say. "
           "“That's all I want. If it's here, somebody sits on my washing basket. If it's Zaki's, I can tell the late ones where to go. "
           "If it's a round, I'll keep the next card by the door so no one has to knock while Jay is reading.”")
        "Mika offered to direct late listeners or keep the North household's next card ready."
        :after #("safa-offered")
        :pattern "ask ?thing about the places")
      (Beat "jay-offered" "ask-last-line" jay.id
        "Jay edges round Mika with an empty paper sleeve. “I want to hear the end in the right order. Last time I guessed it and everybody went home talking about my guess.” They turn the sleeve so you can see it has a flap. “If Ula will put her page in here, I can carry it without looking. Or give it to Ren if he's doing the round.”"
        "Jay gave you a sleeve so Ula's page could travel unread."
        :after #("mika-offered") :reveal #(#(sleeve "pack"))
        :pattern "ask ?thing about the last page")
      (Beat "ren-offered" "ask-carrying" ren.id
        "Ren opens the door still in his walking shoes. “I only just sat down,” he says, which is how you can tell he wanted to sit down. “If there's a chair at Zaki's, tell him I mean to use it. But I can do a round with the cards if that keeps Ula near her kitchen. Four doors is the kind of distance I can do without making an appointment.”"
        "Ren offered to attend at Zaki's or carry the cards around the four doors."
        :after #("jay-offered")
        :pattern "ask ?thing about carrying the cards")
      (Beat "ula-offered" "ask-bread" ula.id
        (+ "There is flour on the sleeve of Ula's " (ula.attribute "coat" context) " coat. Behind her the bread timer gives a small tick. "
           "“I'll stay within hearing,” she says. “I can read here with you, or trust Jay with the very last line. What I don't want is to go to the Ames house and spend the whole story thinking about those two loaves.” "
           "She takes the sleeve, folds her final page into it and hands it back. “It says what I wanted. I won't add anything at the door.”")
        "Ula agreed to stay near her oven and put her last page in Jay's sleeve."
        :after #("ren-offered") :carry #(sleeve)
        :reveal #(#(page sleeve))
        :pattern "ask ?thing about the bread timer")
      (Beat "opened-at-ames" "set-reading" zaki.id
        (+ "You set the starting card on the tray. Zaki pulls the table close enough to the door that Safa can reach it. "
           "Mika and Jay come from " north-home.name " with an empty chair for Ren; Ren is two steps behind them. "
           "You give the sleeve to Jay. They take the page out just far enough to see the fold, then slide it shut. "
           "“I won't tell them what it says,” Jay tells Safa. “You can tell me when I'm next.”")
        "Zaki is hosting at the Ames doorstep, Safa starts, and Jay keeps Ula's page closed until the end."
        :after #("ula-offered") :carry #(marker sleeve) :group "reading-plan"
        :reveal #(#(marker tray) #(sleeve jay.id) #(mika.id ames-home.id)
                  #(jay.id ames-home.id) #(ren.id ames-home.id))
        :pattern "set up the reading with ?thing")
      (Beat "sent-around" "start-round" ula.id
        (+ "You give Ula the starting card and tell her the round will stop for her timer if it rings. "
           "Ren comes round from " ren-home.name " and holds his hands out for the sleeve. "
           "“I can use one hand if you put the first few cards underneath,” he tells Safa, who has brought them over from " ames-home.name
           ". Safa squares the corners on his palm. “Bring them to me when Ula's done,” she says. "
           "She follows Zaki home to practise saying bear at exactly the volume she wants.")
        "Ula starts at her own door, Ren carries the sleeve and opening cards, and Safa waits for her turn at home."
        :after #("ula-offered") :carry #(marker sleeve) :group "reading-plan"
        :reveal #(#(marker ula.id) #(sleeve ren.id) #(cards ren.id) #(ren.id ula-home.id))
        :pattern "start the round with ?thing"))
    :rooms [ames-home.id pond.id nettle.id north-home.id copper.id ren-home.id bell.id ula-home.id]
    :cast {zaki.id ames-home.id safa.id ames-home.id mika.id north-home.id jay.id north-home.id
           ren.id ren-home.id ula.id ula-home.id}
    :props {tray ames-home.id cards safa.id sleeve jay.id page ula.id marker safa.id}
    :local {tray (Entity "feature" "the story tray" #("tray") "A dish towel keeps the tray quiet on the table.")
            cards (Entity "item" "the opening cards" #("cards") "The story of the bear and the chair is written on old shopping lists.")
            sleeve (Entity "item" "the paper sleeve" #("sleeve") "One folded flap keeps the last page from slipping out.")
            page (Entity "item" "the last page" #("page") "There is one final folded page from Ula.")
            marker (Entity "item" "the starting card" #("starting card") "The small card marks who reads first.")}
    :details {ames-home.id "There is just room for a tray and three chairs by the open door. You can talk from the front path."
              pond.id "The reflections from the lower windows run nearly to the edge of the pavement."
              nettle.id "At this end of the street a dog barks once, then seems to forget the reason."
              north-home.id "Mika has stopped in the doorway with a washing basket under one arm."
              copper.id "A porch light has come on above a door number. A bicycle clicks past."
              ren-home.id "Ren keeps his shoes close to the doorstep, still pointing out toward the street."
              bell.id "From the path you can see which windows still have a light on in the kitchen."
              ula-home.id "Ula has pulled her door to the first notch. You can talk without stepping inside."
              safa.id "Safa is waiting to say a line she has been practising."
              jay.id "Jay is smoothing a folded piece of paper against a knee."}
    :aliases {zaki.id #("zaki") safa.id #("safa") mika.id #("mika") jay.id #("jay")
              ren.id #("ren") ula.id #("ula")}
    :fixtures [tray cards page]
    :open-holders {tray "on" sleeve "in"}
    :answers {"how are we sharing the story" plan-answer
              "who reads first" card-answer
              "where is the last page" (fn [world] (at-item world page))
              "who has the sleeve" (fn [world] (at-item world sleeve))
              "who has the opening cards" (fn [world] (at-item world cards))}
    :village village))

(setv ending-questions
  {"opened-at-ames" [["How are we sharing the story?" "hosting a reading at the doorstep of 25 Pond Walk"]
                     ["Who reads first?" "Safa will read first"]
                     ["Where is the last page?" "in the paper sleeve"]
                     ["Who has the sleeve?" "Jay North has the paper sleeve"]
                     ["Who has the opening cards?" "Safa Ames has the opening cards"]]
   "sent-around" [["How are we sharing the story?" "Ren Tan is taking the story around the four houses"]
                  ["Who reads first?" "Ula will read first"]
                  ["Where is the last page?" "in the paper sleeve"]
                  ["Who has the sleeve?" "Ren Tan has the paper sleeve"]
                  ["Who has the opening cards?" "Ren Tan has the opening cards"]]})

(defn verify-state []
  (for [[goal placement] [["opened-at-ames" {marker tray sleeve jay.id page sleeve
                                              cards safa.id jay.id ames-home.id mika.id ames-home.id
                                              ren.id ames-home.id ula.id ula-home.id}]
                          ["sent-around" {marker ula.id sleeve ren.id page sleeve
                                           cards ren.id jay.id north-home.id mika.id north-home.id
                                           ren.id ula-home.id ula.id ula-home.id}]]]
    (setv [world _] (replay-route EveningRound goal (get ending-questions goal)))
    (for [[item place] (.items placement)]
      (assert (= place (get world.positions item)) #(goal item place (get world.positions item)))))
  (setv session (AdventureSession (instance EveningRound))
        before session.world)
  (assert (in "something to discover" (session.turn "Set up the reading with Zaki.")))
  (assert (is session.world before))
  (assert (in "Nobody" (session.turn "Who reads first?"))))

(when (= __name__ "__main__")
  (when (!= (cut sys.argv 1 None) ["--play"]) (verify-state))
  (run-story-check EveningRound ending-questions))

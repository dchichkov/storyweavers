"A neighborhood library with a choice about a child's sketch."

(import .runtime [Adventure Beat Entity Gateway rule-instructions])
(import .network [ItemView])

(defclass Library [Adventure]
  (setv title "Library"
        place-name "the library"
        world-aliases #("library" "public library")
        classic-goal "Find a safe place for the sketch left in the library."
        classic-finish "You found a safe place for the sketch."
        classic-resolution "shelved-sketch"
        help "Try WHAT CAN I DO? Ask the librarian what happened, then decide where the sketch should go. The workshop has paper for folding and the foyer has a community board."
        offstage {"with-librarian" "The librarian has the sketch."
                  "in-tray" "The sketch is in the returns tray."
                  "on-returns-shelf" "The librarian checked in Mrs Reed's book and put it on the returns shelf."
                  "on-community-board" "The mending reminder is on the community board in the library foyer."}
        import-views {#("street" "reed-book") (ItemView "reed-book"
                       (Entity "item" "Mrs Reed's book" #("borrowed book" "return book") "Mrs Reed's borrowed book about mending clothes."))}
        linked-epilogues #{"folded-boat" "returned-reed-book" "posted-mending-reminder"}
        entities {"foyer" (Entity "room" "the foyer" #("entrance") "A low window lights the library foyer.")
                  "reading-room" (Entity "room" "the reading room" #("reading room") "A librarian works beside a returns tray in the quiet reading room.")
                  "workshop" (Entity "room" "the workshop" #("art room") "Paper shapes hang above a table in the workshop.")
                  "librarian" (Entity "person" "the librarian" #("librarian") "The librarian wears a badge shaped like an open book.")
                  "tray" (Entity "feature" "the returns tray" #("tray" "returns tray") "The returns tray is marked for things awaiting collection.")
                  "community-board" (Entity "feature" "the community board" #("noticeboard" "board") "A strip of cork holds notices about things happening nearby.")
                  "table" (Entity "feature" "the workshop table" #("table" "workshop table") "Colored paper and blunt pencils are arranged on the table.")
                  "workshop-boat" (Entity "item" "the workshop boat" #("paper boat") "A small boat with a colored paper sail.")
                  "reed-receipt" (Entity "item" "Mrs Reed's receipt" #("return receipt" "receipt") "The library stamped Mrs Reed's return receipt.")
                  "sketch" (Entity "item" "the sketch" #("sketch" "drawing") "A child's pencil sketch shows a small boat beneath a cloud.")}
        exits {"foyer" #("reading-room")
               "reading-room" #("foyer" "workshop")
               "workshop" #("reading-room")}
        gateways {"street" (Gateway "foyer" "street" "crossing" "the street" #("road"))}
        beats #(
          (Beat "asked-librarian" "ask-librarian" "librarian"
            "The librarian explains that someone left a sketch in the foyer. You can hand it to her or put it in the returns tray for its owner."
            "The librarian explained how to keep the lost sketch safe."
            :pattern "ask ?thing what happened")
          (Beat "handed-sketch" "hand-sketch" "librarian"
            "You hand the sketch to the librarian, who keeps it for its owner."
            "You entrusted the lost sketch to the librarian."
            :after #("asked-librarian") :carry #("sketch")
            :reveal #(#("sketch" "with-librarian")) :group "sketch-choice"
            :pattern "give the sketch to ?thing")
          (Beat "shelved-sketch" "shelve-sketch" "tray"
            "You put the sketch in the returns tray, ready for its owner to collect."
            "You placed the lost sketch in the returns tray."
            :after #("asked-librarian") :carry #("sketch")
            :reveal #(#("sketch" "in-tray")) :group "sketch-choice"
            :pattern "put the sketch in ?thing")
          (Beat "folded-boat" "fold-boat" "table"
            "You fold a scrap of paper into a little boat. It waits beside you in the workshop."
            "You made a paper boat at the workshop table."
            :reveal #(#("workshop-boat" "here"))
            :pattern "fold a boat at ?thing")
          (Beat "returned-reed-book" "return-book" "librarian"
            "The librarian checks the book in and puts it on the returns shelf. She stamps a slip and hands it to you. “Here's the receipt for Mrs Reed.”"
            "The book Mrs Reed handed you on the street was checked in at the library."
            :carry #("reed-book") :reveal #(#("reed-book" "on-returns-shelf") #("reed-receipt" "pack"))
            :pattern "return the borrowed book to ?thing")
          (Beat "posted-mending-reminder" "post-reminder" "community-board"
            "You pin Ida's reminder to the cork, beside the notices people can read from the door. Her pencilled time is still clear."
            "The time copied from Ida's notice at Alderbank Hall is now on the library's community board."
            :carry #("alderbank-mending-reminder")
            :reveal #(#("alderbank-mending-reminder" "on-community-board"))
            :pattern "post the mending reminder on ?thing"))
        actions {} predicates {} seed-rules #()
        instructions (+ rule-instructions "\n\nLily is in a small public library. The foyer connects to the reading room, which connects to the workshop. The librarian and returns tray are in the reading room. A sketch was left in the foyer. (ask-librarian ?person) asks the librarian what happened. After that, while carrying the sketch, (hand-sketch ?person) gives it to the librarian and (shelve-sketch ?tray) puts it in the returns tray. These are alternative resolutions; preserve their prerequisites. (fold-boat ?table) folds a paper boat at the workshop table. The street exit is reached from the foyer."))

  (defn __init__ [self]
    (.__init__ (super) "foyer" {"sketch" "foyer" "librarian" "reading-room" "tray" "reading-room" "table" "workshop"
                                 "community-board" "foyer"}))

  (defn play-beat [self beat]
    (.play-beat (super) beat)
    (when (in beat.id #("handed-sketch" "shelved-sketch"))
      (setv self.ending beat.id
            self.resolution beat.id)))

  (defn description [self item]
    (setv detail (.description (super) item))
    (if (and (= item "community-board")
             (= (.get self.positions "alderbank-mending-reminder") "on-community-board"))
      (+ detail " " (self.description "alderbank-mending-reminder"))
      detail))

  (defn scene-detail [self]
    (setv detail (.scene-detail (super)))
    (if (and (= self.location "foyer")
             (= (.get self.positions "alderbank-mending-reminder") "on-community-board"))
      (+ detail " You can read Ida's mending reminder on the community board.")
      detail))

  (defn finish-command [self]
    (when (not self.ending)
      (self.toward-beat "shelved-sketch")))

  (defn sketch-custody [self]
    (setv place (.get self.positions "sketch"))
    (cond
      (= place "pack") "You're carrying the sketch."
      (= place "with-librarian") "The librarian has the sketch."
      (= place "in-tray") "The sketch is in the returns tray."
      (in place self.exits) (+ "The sketch is at " (self.name place) ".")
      True "The sketch's location is unknown."))

  (defn query [self command]
    (when (in command #("where is the sketch" "who has the sketch"))
      (self.sketch-custody)))

  (defn questions [self]
    (+ (.questions (super)) ["Where is the sketch?" "Who has the sketch?"])))

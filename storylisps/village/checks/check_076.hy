"The Picture Without Words, a Fernwick episode about leaving space for a second reading."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      paper-marker (village.fact "fernwick-school-annex-paper-table-place-marker")
      register (village.fact "fernwick-school-annex-kit-register")
      library (village.fact "cress-steps-library")
      returns (village.fact "cress-steps-library-return-slot")
      return-marker (village.fact "cress-steps-library-return-slot-location-marker")
      alcove (village.fact "cress-steps-library-picture-alcove")
      picture-marker (village.fact "cress-steps-library-picture-alcove-location-marker")
      drawer (village.fact "cress-steps-library-label-drawer")
      tab (village.fact "cress-steps-library-label-drawer-index-tab")
      ramp (village.fact "cress-steps-library-curb-ramp")
      paper-table (village.one paper-marker.id "kept-at")
      annex (village.one register.id "kept-at")
      hal (village.one annex.id "stewards")
      sam (village.one library.id "stewards")
      lena (village.fact "lena-amin")
      lake (village.fact "lake-flint")
      fern (village.one annex.id "street")
      cress (village.one library.id "street")
      picture "person-in-doorway-picture"
      first-card "lena-interpretation"
      second-card "lake-interpretation"
      plain-card "new-interpretation"
      display "picture-pocket-display"
      envelope "story-session-envelope")

(assert (= hal.id (lena.one "parent")))
(assert (= sam.id (lake.one "parent")))
(assert (in cress.id (fern.targets "joins")))
(assert (and (annex.allowed? "manage" hal.id) (library.allowed? "manage" sam.id)))
(assert (in hal.id (library.targets "workers")))
(assert (= "staff" (get annex.fields "access") (get paper-table.fields "access")))
(for [room [returns alcove drawer ramp]]
  (assert (= library.id (room.one "building")))
  (assert (= "public" (get room.fields "access"))))
(for [[object owner room slot keeper] [[paper-marker annex paper-table "shelf" hal] [register annex annex "hook" hal]
                                     [return-marker library returns "shelf" sam] [picture-marker library alcove "shelf" sam]
                                     [tab library drawer "shelf" sam]]]
  (assert (= owner.id (object.one "owner")))
  (assert (= (village.initial-placement object.id) #(room.id slot)))
  (assert (object.allowed? "shift" keeper.id)))
(assert (= 3 (get register.fields "count")))

(defn reading-answer [world]
  (cond
    (= (.get world.positions second-card) display)
      "Both readings can be lifted beside the picture. There is still a blank flap for another visitor."
    (= (.get world.positions envelope) sam.id)
      "Sam has both readings in the session envelope and will start by showing the wordless picture."
    True "The wordless picture has two readings so far."))

(setv PictureWithoutWords
  (connected-story
    "The Picture Without Words" fern.id
    "You are Lena Amin. You told Hal you could write one short caption for the picture that came over from the school annex to the library. You saw it with the pictures on the floor yesterday. Someone in a long coat is standing at a door with one wet boot across the line. You think they're coming in. You have one sentence all ready."
    "Find out what someone else saw. Make something that lets both readings of the picture survive."
    {"make-flaps" #("two-flaps-and-a-blank" "The third flap is empty when you go. You can still see the doorway on the picture even from the edge of the alcove.")
     "prepare-session" #("look-before-reading" "Lake starts their story with a wet dog just off the side of the page. Sam waits before opening the envelope.")}
    #((Beat "got-three-cards" "ask-card-stock" hal.id
         "Hal turns the place marker toward the Paper Table so he can tell the day's work from the rough scraps. He checks out three blank cards in the annex register. He brings the cards to you on the pavement. “Before you use all three on one sentence, see what somebody else thinks is on that page.” He hangs the register up inside."
         "Hal issued all three cards from the Paper Table. The marker and register stayed inside the annex."
         :reveal #(#(first-card "pack") #(second-card "pack") #(plain-card "pack"))
         :pattern "ask ?thing for caption cards")
      (Beat "checked-return-slot" "ask-return-space" sam.id
         "Sam uses the Return Slot marker to point the next reader past you. Someone drops a thick book and the flap bangs. “It's a good place to notice the story as you come in,” they say. “People need this bit of floor to bring their books back. Give them the picture where they can stop for it.”"
         "The marked Return Slot needs clear passage. Sam suggested keeping the picture activity elsewhere."
         :after #("got-three-cards") :pattern "ask ?thing about standing by the returns")
      (Beat "heard-lake" "ask-picture-reading" lake.id
         "Lake puts one finger over the glint on the front boot. “That's opening,” they say. “They're going out for the dog.” You tell them you had the person just coming in. They move their finger to the handle. You can see a hand on it and no way to tell which side it's pulling."
         "Lena saw someone coming in from rain. Lake saw someone stepping out for a dog."
         :after #("checked-return-slot") :pattern "ask ?thing what the picture shows")
      (Beat "marked-picture-space" "check-picture-space" picture-marker.id
         "From beside the Picture Alcove marker you can look straight at the door in the picture. You write your sentence along the bottom edge of one card and Lake's words on the next. If you fold them, the writing can stay hidden until a reader chooses to lift it. Someone will still need room to see what is under the coat."
         "Lena wrote both readings on separate cards without covering the picture."
         :after #("heard-lake") :carry #(first-card second-card)
         :pattern "check the view by ?thing")
      (Beat "looked-up-index" "check-index" tab.id
         "Sam meets you at the Label Drawer and points to its index tab. “This gets a person to the right group of things. It's useful when it says where to look, like 'Pictures', before it says what a thing means. You can leave your third card empty, or we'll use it to catch the next story somebody tells.” They slide the tab back to its place."
         "Sam used the index tab to show how a label can help someone find a picture without interpreting it."
         :after #("marked-picture-space") :reveal #(#(sam.id library.id))
         :pattern "look up pictures by ?thing")
      (Beat "paced-ramp" "try-clear-passage" ramp.id
         "You carry all three loose cards up past the Curb Ramp. There's enough room to pass, but if Lake stopped here to lift three flaps, you'd both have to make way each time somebody came in. You put the cards edge against edge in your palm. A display along the side of the alcove would let people read slowly. Or Sam could open an envelope at the seated story time."
         "The Curb Ramp stayed clear. Both ways of sharing the picture could take place in the alcove."
         :after #("looked-up-index") :carry #(first-card second-card plain-card) :pattern "try passing with the cards at ?thing")
      (Beat "make-flaps" "fit-flaps" display
         "You fit each sentence under a paper flap in the alcove pockets. You fit the third card without writing on it. Lake lifts your line and looks back at the front boot. “I can make it do that,” they say, and shut the flap for whoever comes next."
         "The two readings and the blank are in three pockets beside the picture for independent readers."
         :after #("paced-ramp") :group "which-format" :carry #(first-card second-card plain-card)
         :reveal #(#(first-card display) #(second-card display) #(plain-card display))
         :pattern "fit the three flaps into ?thing")
      (Beat "prepare-session" "offer-envelope" sam.id
         "You slide the two sentences and the blank into an envelope and hand it to Sam. You ask them to wait for one new story before they let anyone see yours. They carry the envelope into the alcove and ask Lake to show where the front boot is. Both of your sentences are still inside."
         "Sam holds the three cards together for a seated session that begins with the uncaptioned picture."
         :after #("paced-ramp") :group "which-format" :carry #(first-card second-card plain-card)
         :reveal #(#(envelope sam.id) #(first-card envelope) #(second-card envelope) #(plain-card envelope) #(sam.id alcove.id))
         :pattern "give the three cards to ?thing for story time"))
    :rooms [fern.id cress.id annex.id paper-table.id library.id returns.id alcove.id drawer.id ramp.id]
    :cast {hal.id fern.id sam.id returns.id lake.id alcove.id}
    :props {paper-marker.id None register.id None return-marker.id None picture-marker.id None tab.id None
            picture alcove.id first-card None second-card None plain-card None display alcove.id envelope None}
    :local {picture (Entity "feature" "the doorway picture" #("picture") "A long coat, a wet boot, and a hand on a door handle.")
            first-card (Entity "item" "Lena's card" #("first card") "One reading of the picture.")
            second-card (Entity "item" "Lake's card" #("second card") "Another reading of the same picture.")
            plain-card (Entity "item" "the blank card" #("blank") "Space for the next reading.")
            display (Entity "feature" "the picture pockets" #("pockets") "Three pockets to the side of the picture.")
            envelope (Entity "item" "the story session envelope" #("envelope") "A fold large enough for all three cards.")}
    :aliases {hal.id #("hal") sam.id #("sam") lake.id #("lake") picture-marker.id #("alcove marker") tab.id #("index tab")}
    :fixtures [paper-marker.id register.id return-marker.id picture-marker.id tab.id]
    :closed [annex.id paper-table.id]
    :open-holders {display "in" envelope "in"}
    :answers {"where can i read the captions" reading-answer
              "what do the captions say" (fn [world]
                (if (in "marked-picture-space" world.story)
                  "Lena saw someone coming in from rain. Lake saw someone stepping out for a dog."
                  "Lena hasn't written both captions yet."))
              "where is the blank card" (fn [world] (at-item world plain-card))
              "where is the picture" (fn [world] (at-item world picture))
              "where is the index tab" (fn [world] (at-item world tab.id))
              "where is the register" (fn [world] (at-item world register.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PictureWithoutWords
    {"make-flaps" [["Where can I read the captions?" "Both readings can be lifted"]
                   ["What do the captions say?" "stepping out for a dog"]
                   ["Where is the blank card?" "in the picture pockets"]
                   ["Where is the picture?" "at Picture Alcove"]
                   ["Where is the index tab?" "at Label Drawer"]
                   ["Where is the register?" "at Fernwick School Annex"]]
     "prepare-session" [["Where can I read the captions?" "Sam has both readings"]
                         ["What do the captions say?" "coming in from rain"]
                         ["Where is the blank card?" "in the story session envelope"]
                         ["Where is the picture?" "at Picture Alcove"]
                         ["Where is the index tab?" "at Label Drawer"]
                         ["Where is the register?" "at Fernwick School Annex"]]}))

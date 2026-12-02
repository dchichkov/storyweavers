"Three Front Steps, a Dovecote story about getting the neighbors together."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      daws (village.fact "dovecote-23-church-spinney")
      yus (village.fact "dovecote-25-pear-tree-row")
      deans (village.fact "dovecote-27-stone-arch")
      em (village.fact "em-daw")
      ivo (village.fact "ivo-daw")
      alda (village.fact "alda-daw")
      anna (village.fact "anna-yu")
      cora (village.fact "cora-yu")
      billy (village.fact "billy-dean")
      tim (village.fact "tim-dean")
      spinney (village.one daws.id "street")
      row (village.one yus.id "street")
      arch (village.one deans.id "street")
      folder "ending-folder"
      note "meeting-note"
      tie "anna-paper-tie"
      clip "daw-porch-clip"
      stool "dean-front-stool"
      basket "basket-for-replies")

(for [[home residents] [[daws [em ivo alda]] [yus [anna cora]] [deans [billy tim]]]]
  (assert (= (set (home.targets "residents")) (set (gfor person residents person.id))))
  (for [person residents] (assert (= (person.one "home") home.id))))
(for [[parent child] [[em ivo] [em alda] [anna cora] [billy tim]]]
  (assert (in parent.id (child.targets "parent")))
  (assert (in child.id (parent.targets "child"))))
(assert (= (get alda.fields "age") 1))
(assert (in ivo.id (alda.targets "sibling")))
(assert (= (get ivo.fields "age") 9))
(assert (= (get cora.fields "age") 8))
(assert (= (get tim.fields "age") 12))
(assert (in row.id (spinney.targets "joins")))
(assert (in arch.id (row.targets "joins")))

(defn gathering-answer [world]
  (cond
    (= (.get world.positions folder) stool)
      "The group is reading together at 27 Stone Arch. Tim is holding the meeting note."
    (= (.get world.positions folder) tim.id)
      "Tim will pass the folder between the three front steps. Replies can wait in the basket at the Daw porch."
    True "The three households haven't chosen how to share their endings yet."))

(defn alda-answer [world]
  (if (= (.get world.positions alda.id) deans.id)
    "Em and Alda are together at the Dean front step at 27 Stone Arch."
    "Em and Alda are together at 23 Church Spinney."))

(setv ThreeFrontSteps
  (connected-story
    "Three Front Steps" daws.id
    (+ "Ivo Daw is " (str (get ivo.fields "age")) " and has written the first page of a story about a bird "
       "that comes to every house looking for the same window. Cora and Tim want to give it endings. "
       "They said they would bring their pages round after lunch. At the Daw step, Em rocks one-year-old Alda against "
       "their shoulder and tells you the baby is at that awkward point where they can't tell if she's asleep or just listening.")
    "Help the neighbors share their endings. Find out whether they can meet now or need a quieter way to pass the pages round."
    {"leave-the-round" #("reading-by-turns" "Tim tucks the folder flat under one arm, ready to set off. At the Daw door, the clean basket waits for a reply nobody has to hurry.")
     "read-together" #("all-at-stone-arch" "Cora likes the beginning better the second time she hears it, because by then she knows how many places it could end.")}
    #((Beat "heard-em" "ask-about-afternoon" em.id
        "“Don't promise a time on my account,” Em says. “I haven't promised Alda one and that's going all right so far. Ask the others if they mind listening at just one doorstep. Then we can walk over if she wakes before you're ready.” Em gives you a blank slip for any agreement you make."
        "Em asked for a plan that could wait for Alda and supplied a note."
        :reveal #(#(note "pack")) :pattern "ask ?thing about the afternoon")
      (Beat "got-first-page" "ask-for-first-page" ivo.id
        "Ivo turns a folder round in his hands. “I wrote 'the right window' twice. I think the second one could be wrong. Will you keep my page at the front? It makes all the endings start in the same place.” He hands you the folder."
        "Ivo entrusted the common first page to you in a folder."
        :after #("heard-em") :reveal #(#(folder "pack")) :pattern "ask ?thing for the first page")
      (Beat "heard-cora" "ask-about-ending" cora.id
        (+ "Cora kneels on the front step at " yus.name " with a page on her knees. "
           "“I want to read mine myself,” she tells you. “But if Alda's asleep I'll put it in the folder. "
           "Could you put mine behind Ivo's and leave it there until the person who gets it is ready?”")
        "Cora agreed to either read with the group or send her page in the folder."
        :after #("got-first-page") :carry #(folder) :pattern "ask ?thing about her ending")
      (Beat "bound-folder" "make-paper-tie" anna.id
        "Anna pinches a short length of soft tape between her fingers. “It came off a bundle at the loom. Cross it round the two sides. That leaves the edges of the paper free.” She waits while you slip Cora's page behind Ivo's, then puts down the tape so you can try the knot."
        "Anna supplied a tie so the opening and the new page could move together."
        :after #("heard-cora") :carry #(folder) :reveal #(#(tie folder)) :pattern "ask ?thing for a folder tie")
      (Beat "checked-dean-step" "ask-about-step" billy.id
        "At Stone Arch, you ask Billy where you could stand without person after person stepping into the road to get past. He slides a short stool against the wall. “Here. A pushchair can come up beside it, and there's still room for the door to open. Ask first, though. If Alda's asleep, let her be.”"
        "Billy offered a clear space and a stool at the Dean front step."
        :after #("bound-folder") :pattern "ask ?thing about the front step")
      (Beat "heard-tim" "ask-about-round" tim.id
        "Tim has written a long ending and is trying to decide where to stop for breath. “If we meet, I'll keep the note and show anyone who's late where we've gone. If we don't, I could carry the folder. I'll go to Cora first, since she already has something ready to read. I don't mind going round twice.”"
        "Tim offered to hold the meeting note or carry the folder in turn."
        :after #("checked-dean-step") :carry #(note folder) :pattern "ask ?thing about a reading round")
      (Beat "leave-the-round" "send-round-folder" em.id
        "When you get back to Church Spinney, Alda blinks at the white edge of the folder and buries her face against Em's shoulder. “Let's let her take her time,” Em says. You clip the note to the porch rail. When Tim reaches the foot of the step, you hand him the folder without calling his name. Ivo sets a basket out for pages that come back."
        "Tim took the folder to circulate. The meeting note and replies basket stayed at the Daw porch, with Em and Alda at home."
        :after #("heard-tim") :carry #(folder note) :group "reading-plan"
        :reveal #(#(folder tim.id) #(note clip) #(basket daws.id) #(tim.id daws.id))
        :pattern "start the doorstep round with ?thing")
      (Beat "arranged-one-stop" "agree-to-meet" em.id
        "Back at Church Spinney, Alda blinks at the white edge of the folder and buries her face against Em's shoulder. You tell Em about the space Billy cleared. “One short walk, then we'll sit down,” Em says. They set off with Ivo to ask Cora and Anna on their way."
        "Em agreed on one meeting and went ahead with Alda and Ivo. Cora and Anna joined them at Stone Arch."
        :after #("heard-tim") :carry #(folder note) :group "reading-plan"
        :reveal #(#(em.id deans.id) #(alda.id deans.id) #(ivo.id deans.id) #(cora.id deans.id) #(anna.id deans.id))
        :pattern "agree on one meeting with ?thing")
      (Beat "read-together" "set-down-story" stool
        "You set the folder where everyone's hands can reach. That leaves the edge of the step open, just as Billy said. Tim takes the note beside the path and Ivo takes a breath to begin."
        "The three households met at the Dean front step. Tim held the note and Billy's stool held the folder."
        :after #("arranged-one-stop") :carry #(folder note)
        :reveal #(#(folder stool) #(note tim.id)) :pattern "start reading at ?thing"))
    :rooms [daws.id spinney.id yus.id row.id arch.id deans.id]
    :cast {em.id daws.id ivo.id daws.id alda.id daws.id
           anna.id yus.id cora.id yus.id billy.id deans.id tim.id deans.id}
    :props {folder None note None tie None clip daws.id stool deans.id basket None}
    :local {folder (Entity "item" "Ivo's story folder" #("folder") "The opening page is inside, with room for the others.")
            note (Entity "item" "the reading note" #("note") "A space for the place and what the first reader will do.")
            tie (Entity "feature" "Anna's folder tie" #("tie") "A soft strip to keep loose pages under the folder flap.")
            clip (Entity "feature" "the Daw porch clip" #("clip") "You can read a note here without knocking.")
            stool (Entity "feature" "Billy's front stool" #("stool") "A seat or a place for a folder, against the wall at the Dean step.")
            basket (Entity "feature" "the replies basket" #("basket") "A clean basket for pages brought back after a reading.")}
    :details {daws.id "Em is at the sheltered front step where somebody can meet the family from the path."
              yus.id "You stand below the Yu front step. There's a patch of sun where you can lean a page against your knees."
              deans.id "The wide space beside the Dean front step leaves room for the door and a pushchair."}
    :open-holders {folder "in" clip "on" stool "on" basket "in"}
    :answers {"how will the neighbors read the endings" gathering-answer
              "where are em and alda" alda-answer
              "where is the reading note" (fn [world] (at-item world note))
              "where is the folder" (fn [world] (at-item world folder))
              "where is the replies basket" (fn [world] (at-item world basket))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check ThreeFrontSteps
    {"leave-the-round" [["How will the neighbors read the endings?" "between the three front steps"]
                        ["Where are Em and Alda?" "together at 23 Church Spinney"]
                        ["Where is the reading note?" "on the Daw porch clip"]
                        ["Where is the folder?" "Tim Dean has"]
                        ["Where is the replies basket?" "at 23 Church Spinney"]]
     "read-together" [["How will the neighbors read the endings?" "reading together at 27 Stone Arch"]
                      ["Where are Em and Alda?" "27 Stone Arch"]
                      ["Where is the reading note?" "Tim Dean has"]
                      ["Where is the folder?" "on Billy's front stool"]
                      ["Where is the replies basket?" "haven't found"]]}))

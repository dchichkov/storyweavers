"Eva's satchel and the folded note."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "eva-piper-satchel")
      eva (v.fact "eva-piper")
      ott (v.fact "ott-piper")
      osman (v.fact "osman-yildiz")
      home (v.fact "gorsewell-27-whitepath")
      street (v.fact "whitepath")
      lane (v.fact "haw-lane")
      ground "piper-note-paving"
      tray "piper-note-tray"
      paper "piper-note-paper"
      wedge "piper-note-wedge")

(assert (and (= (satchel.one "owner") eva.id)
             (satchel.allowed? "shift" eva.id)))
(assert (and (= (satchel.attribute "base") "cloth")
             (= (satchel.one "kept-at") home.id)))
(assert (and (= (get eva.fields "pronouns") "she")
             (= (get ott.fields "pronouns") "he")
             (= (get osman.fields "pronouns") "he")))
(assert (and (in eva.id (ott.targets "parent"))
             (= (get home.fields "access") "family")))
(assert (and (= (street.attribute "access") "open")
             (in lane.id (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("eva-piper-satchel" "eva-piper" "ott-piper"
                     "osman-yildiz" "gorsewell-27-whitepath"
                     "whitepath" "haw-lane"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn paper-place [w]
  (at-item w paper))

(defn paper-words [w]
  (cond
    (in "read-quietly" w.story)
      "Eva read the note: Ott wrote, ‘Please help me read aloud.’"
    (in "tell-visitor" w.story)
      "Ott told you the note asks Eva for help with reading. Its exact words have not been read here."
    True
      "You have not been told what Ott wrote."))

(defn paper-choice [w]
  (cond
    (in "fold-end" w.story)
      "The folded note went into Eva's satchel. Eva picked up the satchel."
    (in "lift-satchel" w.story)
      "The folded note is in Eva's satchel, and Eva has picked up the satchel."
    (in "slip-note" w.story)
      "You slipped the folded note into the satchel on the tray."
    (in "choose-fold" w.story)
      "Ott chose to keep the note folded and return it to Eva's satchel. It has not been moved for that choice yet."
    (in "give-ott" w.story)
      "Eva gave the note back to Ott after reading it."
    (in "read-quietly" w.story)
      "Eva read the note quietly. She has not yet given it back to Ott."
    (in "offer-note" w.story)
      "You offered the note to Eva. She has it, but has not yet read it."
    (in "choose-read" w.story)
      "Ott chose to show Eva the note. It has not been moved for that choice yet."
    (in "weigh-ways" w.story)
      "Ott has heard two ways to deal with the note and has not chosen one."
    True
      "Ott has not yet chosen what to do with the note."))

(defn call-state [w]
  (cond
    (in "stop-call" w.story)
      "Osman stopped before calling out. He has not announced Ott's note."
    True
      "Osman is about to call out; he has not announced the note."))

(defn wind-state [w]
  (if (in "foot-slip" w.story)
    "Ott tried to pin the paper with his boot. The wind carried it onto the tray instead."
    "Ott has not yet tried to pin the paper with his boot."))

(defn tray-state [w]
  (if (in "brace-tray" w.story)
    "You set a small wedge against the tray. The wedge is still there."
    "The tray has no wedge against it yet."))

(setv story-type
  (connected-story
    "The Note in Eva's Blue Satchel"
    street.id
    "A folded paper skips out of Eva's blue satchel and lands on the paving. Ott reaches for it, but a little wind lifts one corner. Nearby, Osman draws breath to call out about the paper. Eva puts up a hand. The satchel is hers; she holds it against her side while Ott watches the paper by the curb."
    "Help Ott decide who should hear about his note, and what should happen to the paper."
    {"fold-end" #("note-folded" "Eva carries her satchel with the folded note inside.")
     "read-end" #("note-read" "Ott holds the note after Eva has read it quietly.")}
    #(
      (Beat "stop-call" "stop-call" osman.id
        "You raise a hand to Osman before he can call. He closes his mouth, then lets out a small breath. ‘I thought someone might be looking for it,’ he says. ‘I can wait.’ His voice is quiet now. Eva nods, and Ott keeps his eyes on the paper. The wind has not yet carried it away from the curb."
        "Osman stopped before making a public call."
        :pattern "stop the call with ?thing")

      (Beat "suggest-call" "suggest-call" eva.id
        "You suggest quietly that Osman could call out that Ott has lost a note. Eva shakes her head. ‘Please don't use his name. People will want to know what he wrote.’ Ott folds his arms and looks down. Eva does not ask Osman to move; she wants to hear what Ott wants before anyone says more about the paper."
        "Eva did not agree with naming Ott in a public call."
        :after #("stop-call") :pattern "suggest a call to ?thing")

      (Beat "foot-slip" "foot-slip" ott.id
        "Ott tries to hold the paper still with the edge of his boot. His foot comes down a little too far to one side. The paper slips free, lifts in the wind, and lands on Osman's low tray. ‘Oh!’ Ott says. He had meant to keep it by the curb, not send it across the paving. The paper remains folded."
        "Ott's attempt sent the folded paper onto the tray."
        :after #("suggest-call") :reveal #(#(paper tray))
        :pattern "watch the paper with ?thing")

      (Beat "tell-visitor" "tell-visitor" ott.id
        "Ott comes close enough to speak without raising his voice. ‘It's for Eva. I wrote that I want help reading.’ He rubs a finger along his sleeve. Eva says he told her yesterday that reading aloud was hard, but she has not read this note. Ott looks at you. ‘I don't want everybody asking me about it,’ he says."
        "Ott told the visitor what kind of help the note asks for."
        :after #("foot-slip") :pattern "listen close to ?thing")

      (Beat "set-satchel" "set-satchel" eva.id
        "Eva opens the satchel and sets it on the tray beside the folded paper. Its blue cloth has gray trim and a plain face. ‘It's mine,’ she says. ‘I'll let you help with the note, but ask Ott what he wants first.’ She keeps one hand near the tray as a breeze moves the paper's corner again."
        "Eva placed her satchel on the tray."
        :after #("tell-visitor") :reveal #(#(satchel.id tray))
        :pattern "ask ?thing to set the satchel")

      (Beat "weigh-ways" "weigh-ways" ott.id
        "You point out two ways to Ott. The note could stay folded and go back into Eva's satchel for her to find later. Or he could show it to her now, without reading it aloud for the street. Ott looks from the paper to Eva. ‘Can I choose?’ he asks. ‘Yes,’ Eva says. Neither of them moves the paper."
        "Ott can choose between returning the folded note and showing Eva now."
        :after #("set-satchel") :pattern "weigh the ways with ?thing")

      (Beat "heard-before" "heard-before" osman.id
        "Osman rubs his chin. ‘I saw a paper fall and thought a call might help. I didn't hear what was on it.’ He gives Ott a little space by the tray. ‘I can keep the call to myself,’ he adds, with a quick smile. His wish to help has not gone away; he is trying a quieter way."
        "Osman described what he saw before the note was handled."
        :after #("stop-call") :pattern "ask ?thing what he saw")

      (Beat "satchel-story" "satchel-story" eva.id
        "Eva touches the gray trim. ‘I keep the satchel on a hook at home when I'm not carrying it. Today I brought it out with me.’ She smiles at the plain blue cloth. ‘It doesn't look like much, but it fits my hand.’ She does not offer the satchel to anyone; the help she asked for concerns the note."
        "Eva described her own satchel."
        :after #("set-satchel") :pattern "ask ?thing about the blue cloth")

      (Beat "reading-story" "reading-story" ott.id
        "Ott speaks softly. ‘Sometimes I know a word until everyone is waiting for me to say it. Then I can't see it at all.’ He points to a mark on the paving with his boot. ‘I told Eva yesterday. I wrote the note because I wanted to ask again in my own words.’ He does not read the note aloud."
        "Ott explained why he wrote to Eva."
        :after #("tell-visitor") :pattern "ask ?thing about reading")

      (Beat "brace-tray" "brace-tray" osman.id
        "Osman points out a small wooden wedge beside his tray. You slide it against the tray's edge, and the tray stops rocking on the uneven paving. ‘That's better,’ he says. He taps the other edge lightly; it stays level. The wedge has not touched the paper or the satchel. Ott watches the little test and gives you a quick smile."
        "The visitor braced the tray with a wedge."
        :after #("foot-slip") :reveal #(#(wedge tray))
        :pattern "brace the tray with ?thing")

      (Beat "quiet-plan" "quiet-plan" osman.id
        "‘I drive past here often,’ Osman says. ‘A call can bring people over quickly. That isn't always what they want.’ He looks at Ott rather than at the paper. ‘I can stay here and keep my voice down.’ A few steps sound on the paving farther along Whitepath. Osman waits until they pass before saying anything else."
        "Osman offered to help without calling out."
        :after #("stop-call") :pattern "ask ?thing for a quiet plan")

      (Beat "name-question" "name-question" eva.id
        "Eva explains why your first idea bothered her. ‘If people hear Ott's name with the word note, they may ask him about it. He should get to decide whether to answer.’ She glances at Ott, who nods once. ‘I know you wanted to help us find it,’ she adds. ‘We can help without making it a story for the street.’"
        "Eva explained why she did not agree with naming Ott."
        :after #("suggest-call") :pattern "ask ?thing about the name")

      (Beat "choose-fold" "choose-fold" ott.id
        "Ott points to the open satchel. ‘Folded, please. Eva can find it when she gets home.’ Eva says she will leave the paper alone until then. Ott presses his lips together, thinking, and then nods. You wait for him to finish choosing. The paper is still on the tray, and the satchel is still beside it."
        "Ott chose to return the note folded."
        :after #("weigh-ways") :group "note-choice"
        :pattern "choose the folded way with ?thing")

      (Beat "slip-note" "slip-note" eva.id
        "With Ott's agreement and Eva's help, you lift the folded paper from the tray. Eva holds the satchel open while you slip the paper inside. You do not open the fold. ‘There,’ Ott says, and lets his shoulders fall. Eva keeps the satchel on the tray for a moment, with the paper inside and its words still unread."
        "The visitor placed the folded note in Eva's satchel."
        :after #("choose-fold") :reveal #(#(paper satchel.id))
        :pattern "slip the note inside with ?thing")

      (Beat "lift-satchel" "lift-satchel" eva.id
        "Eva closes her hand around the satchel's grip and lifts it from the tray. The folded note goes with it, out of sight. ‘I'll find a quiet time,’ she tells Ott. He walks a step beside her, then stops to look back at you. The tray is clear of both the paper and the satchel, though the wedge stays if you set it there."
        "Eva picked up her satchel with the folded note inside."
        :after #("slip-note") :reveal #(#(satchel.id eva.id))
        :pattern "ask ?thing to lift her satchel")

      (Beat "fold-end" "fold-end" ott.id
        "Ott gives the tray one last look. ‘I nearly sent it farther with my foot,’ he says. ‘Next time I'll use my hand.’ Eva waits beside him with her satchel. Osman raises two fingers in a small wave instead of calling after them. Ott waves back, then asks Eva whether they can walk together for a little while."
        "Ott leaves the folded note with Eva for later."
        :after #("lift-satchel") :pattern "finish the folded way with ?thing")

      (Beat "choose-read" "choose-read" ott.id
        "Ott looks at Eva, then at the fold. ‘I want her to see it now,’ he says. ‘But not read it out loud.’ Eva agrees and holds out her hand without reaching across the tray. Ott has made his choice; the paper remains where the wind left it until someone actually picks it up."
        "Ott chose to show Eva the note privately."
        :after #("weigh-ways") :group "note-choice"
        :pattern "choose the quiet reading with ?thing")

      (Beat "offer-note" "offer-note" eva.id
        "Ott asks you to pass the paper. You lift it from the tray and give it to Eva. She takes it by the folded edge, keeping the writing turned toward herself. Osman looks away down Whitepath. Eva waits for Ott to come beside her before opening the paper; she has not read the words yet."
        "The visitor gave the folded note to Eva."
        :after #("choose-read") :reveal #(#(paper eva.id))
        :pattern "offer the folded note to ?thing")

      (Beat "read-quietly" "read-quietly" eva.id
        "Eva opens the paper and reads without speaking the words. ‘Please help me read aloud,’ Ott has written. She bends close to him. ‘Yes. We can try together,’ she says. Ott's face grows bright. He asks her to give him the note back, and she folds it along the same line before holding it ready for him."
        "Eva read Ott's request and agreed to help."
        :after #("offer-note") :pattern "invite ?thing to read quietly")

      (Beat "give-ott" "give-ott" ott.id
        "Eva gives the folded paper back to Ott, who takes it carefully in both hands. ‘I want to keep it,’ he says. Eva leaves her satchel on the tray for the moment and asks if he would like to start with a short word later. ‘A funny one,’ he says. ‘Not a long one.’ Eva laughs softly."
        "Eva returned the note to Ott."
        :after #("read-quietly") :reveal #(#(paper ott.id))
        :pattern "return the note to ?thing")

      (Beat "read-end" "read-end" osman.id
        "Osman turns back when Ott says he can. He does not ask to see the paper. ‘Did you get what you needed?’ he asks. Ott nods and holds the fold close. Eva reaches toward her satchel on the tray but leaves it there while they talk. ‘Then I'm glad I waited,’ Osman says, and his quiet smile returns."
        "Ott keeps his note after Eva read it."
        :after #("give-ott") :pattern "close the quiet visit with ?thing")
    )
    :rooms [street.id lane.id home.id]
    :closed [home.id]
    :cast {eva.id street.id ott.id street.id osman.id street.id}
    :props {satchel.id eva.id ground street.id tray street.id
            paper ground wedge None}
    :local {
      ground (Entity "feature" "the paving by the curb" #("paving" "curb")
               "A clear part of the paving beside the curb.")
      tray (Entity "feature" "the low tray" #("tray")
             "Osman's low tray rests on the paving.")
      paper (Entity "feature" "the folded note" #("note" "paper")
              "A sheet of paper with a fold across it.")
      wedge (Entity "feature" "the small wedge" #("wedge")
              "A small wooden wedge.")
    }
    :fixtures [satchel.id ground tray paper wedge]
    :open-holders {ground "on" tray "on" satchel.id "in"}
    :aliases {eva.id #("eva") ott.id #("ott") osman.id #("osman")
              satchel.id #("satchel")}
    :answers {
      "where is evas satchel" satchel-place
      "where is the note" paper-place
      "what is on the note" paper-words
      "what did ott choose" paper-choice
      "did osman call out" call-state
      "what happened to the paper" wind-state
      "is the tray braced" tray-state
    }
    :village v))

(setv common #("stop the call with osman"
               "suggest a call to eva"
               "watch the paper with ott"
               "listen close to ott"
               "ask eva to set the satchel"
               "weigh the ways with ott"))

(setv walkthroughs {
  "fold-end"
    (+ common #("choose the folded way with ott"
                "slip the note inside with eva"
                "ask eva to lift her satchel"
                "finish the folded way with ott"))
  "read-end"
    (+ common #("choose the quiet reading with ott"
                "offer the folded note to eva"
                "invite eva to read quietly"
                "return the note to ott"
                "close the quiet visit with osman"))
})

(setv optional-walkthroughs {
  "fold-end"
    (+ common #("ask osman what he saw"
                "ask eva about the blue cloth"
                "ask ott about reading"
                "brace the tray with osman"
                "ask osman for a quiet plan"
                "ask eva about the name"
                "go to haw lane"
                "go to whitepath"
                "choose the folded way with ott"
                "slip the note inside with eva"
                "ask eva to lift her satchel"
                "finish the folded way with ott"))
})

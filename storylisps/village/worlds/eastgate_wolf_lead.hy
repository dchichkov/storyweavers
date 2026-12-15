"An uncertain word travels farther than a narrow strip of paper."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      lead (v.fact "eastgate-wolf-lead")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      reem (v.fact "reem-moss")
      wolf (v.fact "eastgate-wolf")
      home (v.fact "eastgate-23-market-walk")
      road (v.fact "market-walk")
      tray "wolf-rumor-tray"
      slip "wolf-rumor-slip"
      strip "wolf-rumor-strip"
      board "wolf-rumor-board"
      box "wolf-rumor-box"
      lid "wolf-rumor-lid")

(assert (and (= (lead.attribute "base") "nylon")
             (= (lead.attribute "state") "ready")))
(assert (and (= (lead.one "owner") enzo.id)
             (= (lead.one "used-with") wolf.id)
             (lead.allowed? "shift" enzo.id)))
(assert (= #((get enzo.fields "pronouns")
             (get ciro.fields "pronouns")
             (get reem.fields "pronouns")
             (get wolf.fields "pronouns"))
           #("he" "he" "she" "it")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("eastgate-wolf-lead" "enzo-lane" "ciro-lane"
                     "reem-moss" "eastgate-wolf"
                     "eastgate-23-market-walk" "market-walk"))

(defn lead-place [w]
  (at-item w lead.id))

(defn slip-place [w]
  (if (= (.get w.positions slip) box)
    "The slip with the claim is in the small box, under its lid."
    (at-item w slip)))

(defn strip-place [w]
  (at-item w strip))

(defn slip-words [w]
  (cond
    (in "write-correction" w.story)
      "The slip says that someone claimed Wolf's lead broke. Reem has added that nobody here saw it break."
    (in "fold-slip" w.story)
      "The folded slip still says Wolf's lead broke. Reem has not added a correction."
    True
      "The slip says Wolf's lead broke. Reem wrote those words before checking the story."))

(defn reem-source [w]
  (if (in "trace-voice" w.story)
    "Reem heard the claim from a passerby at the bend. She did not see the lead break and cannot name the passerby."
    (if (in "hear-rumor" w.story)
      "Reem repeated a claim that Wolf's lead broke. She has not yet told you where she heard it."
      "Reem has not yet told you what she heard.")))

(defn ciro-memory [w]
  (cond
    (in "compare-edges" w.story)
      "Ciro saw a gray strip fall and thought it might be the lead. The torn edges fit; he now thinks he saw his paper strip, not a broken lead."
    (in "show-strip" w.story)
      "Ciro saw something gray fall. He has shown you a strip from his pocket, but has not yet compared its edge with the slip."
    (in "first-idea" w.story)
      "Ciro says he saw something gray, but he does not want that turned into a claim that the lead broke."
    True
      "Ciro has not yet described what he saw."))

(defn paper-plan [w]
  (cond
    (in "box-end" w.story)
      "The slip with the claim is under the box lid. The gray strip remains on the tray."
    (in "close-box" w.story)
      "The slip is under the box lid; the strip is on the tray."
    (in "board-end" w.story)
      "The corrected slip is on the board, with the gray strip on it."
    (in "mount-slip" w.story)
      "The corrected slip is on the board, with the gray strip on it."
    (in "fold-slip" w.story)
      "The slip is folded, but it has not yet been placed in the box."
    (in "write-correction" w.story)
      "Reem has corrected the slip, but it has not yet been placed on the board."
    (in "choose-box" w.story)
      "The box has been chosen, but the slip has not moved."
    (in "choose-board" w.story)
      "The board has been chosen, but the slip has not moved."
    True
      "No one has chosen what to do with the slip."))

(setv story-type
  (connected-story
    "Ciro's Gray Strip"
    road.id
    "A small sheet on a tray catches the breeze. On it Reem has written: ‘Wolf's lead broke.’ Enzo is on Market Walk with Wolf beside him and the gray lead in his hand. Ciro looks at the sheet, then at a narrow gray edge in his pocket. ‘That's not quite what I saw,’ he says."
    "Find out what each person knows, then decide what should happen to Reem's slip."
    {"board-end" #("corrected-on-board"
                   "The corrected slip and the gray strip remain visible on the board.")
     "box-end" #("rumor-in-box"
                 "The folded slip stays under the box lid, while the gray strip remains on the tray.")}
    #((Beat "hear-rumor" "hear-rumor" reem.id
       "Reem catches the tray before the breeze can tip it. ‘I said it too,’ she tells you. ‘Wolf's lead broke. I even wrote it down, because I thought Enzo ought to hear.’ Her voice is soft, but the words are clear. Enzo looks at the sheet and then at the lead in his hand. Ciro opens his mouth, then waits."
       "Reem repeated the claim and showed you her written words."
       :pattern "hear the rumor from ?thing")

      (Beat "first-idea" "first-idea" ciro.id
       "You suggest putting the slip on the board at once, so anyone passing can read it. ‘No,’ Ciro says quietly. ‘I saw something gray fall, but I didn't see the lead break.’ He touches his pocket. ‘If we put those words up, people will think I saw more than I did.’ Reem keeps her hand on the tray. The slip stays where it is."
       "Ciro didn't agree with posting the untested claim."
       :after #("hear-rumor")
       :pattern "suggest the board to ?thing")

      (Beat "trace-voice" "trace-voice" reem.id
       "Reem thinks back to the bend. ‘A passerby said it. I didn't know their name. I saw a gray thing down by the curb, and I thought the words explained it.’ She presses her lips together. ‘I didn't see anything break.’ She wants Enzo to know what was said, but she no longer wants her own writing to make it sound certain."
       "Reem identified the source and the limit of what she saw."
       :after #("first-idea")
       :pattern "trace the words with ?thing")

      (Beat "show-strip" "show-strip" ciro.id
       "Ciro pulls a narrow strip of paper from his pocket and lays it on the tray beside the slip. Its back is gray. ‘I picked this up by the curb,’ he says. ‘I thought the gray thing I'd seen fall might be the lead. Then I found this, but I didn't know whether it was the same thing.’ The strip curls in the air."
       "Ciro placed the strip he found on the tray."
       :after #("trace-voice")
       :reveal #(#(strip tray))
       :pattern "ask ?thing to show the strip")

      (Beat "fit-strip" "fit-strip" ciro.id
       "You set the strip along the torn edge of the slip. Ciro holds one corner of the tray while you turn the strip over: its gray back is the same color as the back of the slip. The edges look close, though a curl keeps them apart. ‘Wait,’ he says. ‘I know where that paper came from. Let me think.’"
       "You placed the strip on the slip to compare their edges."
       :after #("show-strip")
       :reveal #(#(strip slip))
       :pattern "fit the edges with ?thing")

      (Beat "ask-enzo" "ask-enzo" enzo.id
       "Enzo lifts his hand a little, keeping hold of the lead. ‘It's mine. I brought it out for Wolf's walk, and I haven't seen it break.’ Wolf turns its head toward him. ‘I saw Ciro tear a piece off some paper earlier, though I wasn't watching when anything fell.’ Enzo wants to get on with the walk, but he stays for Ciro's answer."
       "Enzo described his lead and what he remembered seeing."
       :after #("fit-strip")
       :pattern "ask ?thing what he saw")

      (Beat "compare-edges" "compare-edges" ciro.id
       "Ciro smooths the curl with a fingertip. The torn points fit the edge of the slip. ‘I pulled that strip off the paper I gave Reem. I must have dropped it.’ He looks from the paper to Wolf. ‘I thought I saw the lead fall. I saw gray paper instead.’ Enzo nods. Reem lets out a breath and asks what to do with her words."
       "Ciro recognized the matching paper and revised his account."
       :after #("ask-enzo")
       :pattern "compare the torn edges with ?thing")

      (Beat "choose-board" "choose-board" reem.id
       "You suggest keeping the slip where people can read it, but adding what you found. Reem studies the board. ‘All right. I want the correction next to my words, not a clean sheet that hides what I said.’ Ciro agrees that the strip can stay with it. Nobody has moved the slip or written on it yet."
       "Reem chose to correct and display the slip."
       :after #("compare-edges")
       :group "slip-plan"
       :pattern "choose the board with ?thing")

      (Beat "write-correction" "write-correction" reem.id
       "Reem bends over the tray and adds a line beneath the claim: ‘Nobody here saw it break.’ She leaves the first words readable. ‘I can say who heard what if anyone asks,’ she says. Ciro points out the little gap between the two lines; Reem draws an arrow so they will be read together. The slip and strip remain on the tray."
       "Reem added a correction while leaving her first words readable."
       :after #("choose-board")
       :pattern "write the correction with ?thing")

      (Beat "mount-slip" "mount-slip" reem.id
       "You lift the slip by its corners, keeping the strip on it, and fasten it to the small board. The gray edge rests across the paper beside Reem's new line. Reem steps back to read both lines. ‘Good. The first one doesn't stand alone now.’ The tray is clear, and the paper can be seen from the street."
       "You placed the corrected slip and its strip on the board."
       :after #("write-correction")
       :reveal #(#(slip board))
       :pattern "fasten the slip with ?thing")

      (Beat "read-board" "read-board" enzo.id
       "Enzo reads the board without letting go of the lead. ‘That says what we know,’ he says. His bright voice drops as he looks at Ciro. ‘And you can change your mind when you see the edge fit.’ Ciro smiles at the strip. Wolf sniffs near Enzo's boot, then looks up. Reem straightens the corner of the slip."
       "Enzo read the correction and acknowledged Ciro's change of mind."
       :after #("mount-slip")
       :pattern "read the board with ?thing")

      (Beat "board-end" "board-end" ciro.id
       "Ciro stands beside the board for a moment. ‘I nearly said it was the lead,’ he tells you. ‘I'm glad I kept the strip.’ He gives the paper one last look and moves back beside Enzo. Reem leaves the corrected words where a passerby can see them. The strip stays on the slip, its gray back turned outward."
       "Ciro left the strip with the corrected slip on the board."
       :after #("read-board")
       :pattern "finish at the board with ?thing")

      (Beat "choose-box" "choose-box" reem.id
       "You suggest putting the slip away rather than giving the first words a place on the board. Reem looks at the small paper box. ‘Yes. I'll tell anyone I spoke to that I didn't see it happen.’ Ciro wants to keep the strip visible for now, so he can show how the edges fit. The paper has not moved yet."
       "Reem chose to put away the slip and speak to people herself."
       :after #("compare-edges")
       :group "slip-plan"
       :pattern "choose the box with ?thing")

      (Beat "fold-slip" "fold-slip" reem.id
       "Reem folds the slip without covering the strip with her fingers. ‘I don't want those words blowing down the street,’ she says. She leaves the writing as it is; her plan is to speak to the people she told, not to display the claim. Ciro holds the tray steady. The folded slip and the strip are still there."
       "Reem folded the slip without changing its words."
       :after #("choose-box")
       :pattern "fold the slip with ?thing")

      (Beat "close-box" "close-box" ciro.id
       "You lift the gray strip off the folded slip and leave it on the tray. Ciro opens the small box for you, and you place the slip inside. He brings a lid from his pocket and settles it over the box. The writing is out of sight; the strip remains in the open. ‘I can still show this,’ he says."
       "You placed the slip under the lid and left the strip on the tray."
       :after #("fold-slip")
       :reveal #(#(strip tray) #(slip box) #(lid box))
       :pattern "close the paper box with ?thing")

      (Beat "speak-plan" "speak-plan" reem.id
       "Reem counts on her fingers. ‘I told two people. I know where to find them, and I can tell them I didn't see the lead break.’ She glances at the closed box. ‘I won't carry that sentence about as if it were an answer.’ Enzo thanks her. He gives Wolf a little room beside his boot while she makes her plan."
       "Reem decided to speak to the two people she told."
       :after #("close-box")
       :pattern "plan the next words with ?thing")

      (Beat "box-end" "box-end" enzo.id
       "Enzo looks at the strip on the tray. ‘A bit of paper caused a lot of talk,’ he says, then smiles at Ciro. ‘Ready to walk?’ Ciro nods, though he asks Reem to leave the strip there a little longer. She agrees. The box stays closed, and Enzo keeps the lead in his own hand as Wolf turns toward him."
       "Enzo prepared to walk while the slip stayed in the box."
       :after #("speak-plan")
       :pattern "finish by the box with ?thing")

      (Beat "voice-detail" "voice-detail" reem.id
       "‘The voice was behind me at the bend,’ Reem says. ‘By the time I turned, there were several people there. I couldn't tell you who spoke.’ She remembers the words clearly, but not a face to put with them. ‘I should have said I heard it from someone, not that I knew it.’ Her fingers rest on the edge of the tray."
       "Reem explained why she could not identify the passerby."
       :after #("trace-voice")
       :pattern "ask ?thing about the voice")

      (Beat "edge-detail" "edge-detail" ciro.id
       "Ciro shows you with two fingers how the points in the torn edge fit. ‘The gray back made me think of the lead, but the edge told me this was my paper.’ He pauses. ‘That doesn't tell us what the passerby saw. It tells me what I dropped.’ He sounds more certain about the paper than about anything the stranger meant."
       "Ciro distinguished the paper evidence from the account of the passerby."
       :after #("compare-edges")
       :pattern "ask ?thing about the edge")

      (Beat "lead-detail" "lead-detail" enzo.id
       "Enzo turns the lead slightly in his hand. The gray nylon has a plain, dull face. ‘It's mine, and I brought it from its hook at home,’ he says. ‘I can shift it myself.’ Wolf watches his hand. Enzo keeps the lead rather than passing it over, and he does not claim to know what the passerby thought they saw."
       "Enzo described his own lead and kept it in his hand."
       :after #("ask-enzo")
       :pattern "ask ?thing about his lead")

      (Beat "words-detail" "words-detail" reem.id
       "Reem remembers how quickly she wrote the first sentence. ‘I wanted to tell Enzo before he walked away. I didn't stop to put “someone said” at the front.’ She gives a small laugh, not a happy one. ‘Those two words would have made a difference.’ She is talking about the words she first wrote, not claiming that they remain the only words on the slip."
       "Reem recalled leaving the source out of her first sentence."
       :after #("trace-voice")
       :pattern "ask ?thing about her first words"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {enzo.id road.id ciro.id road.id reem.id road.id wolf.id road.id}
    :props {lead.id enzo.id
            tray road.id slip tray strip None board road.id box road.id lid None}
    :local {tray (Entity "feature" "the paper tray" #("tray")
                   "A shallow tray with room for a few pieces of paper.")
            slip (Entity "item" "the rumor slip" #("slip")
                   "A small sheet with a gray back and a torn edge.")
            strip (Entity "item" "the gray strip" #("strip")
                    "A narrow strip of paper with a gray back and a torn edge.")
            board (Entity "feature" "the small board" #("board")
                    "A small board facing the public street.")
            box (Entity "feature" "the paper box" #("box")
                  "A small box for paper.")
            lid (Entity "feature" "the box lid" #("lid")
                  "A lid that fits the paper box.")}
    :fixtures [lead.id tray slip strip board box lid]
    :open-holders {tray "on" slip "on" board "on" box "in"}
    :holder-covers {box lid}
    :aliases {enzo.id #("enzo") ciro.id #("ciro") reem.id #("reem")
              wolf.id #("wolf") lead.id #("lead")}
    :answers {"where is wolfs lead" lead-place
              "where is the rumor slip" slip-place
              "where is the gray strip" strip-place
              "what does the slip say" slip-words
              "where did reem hear the rumor" reem-source
              "what did ciro see" ciro-memory
              "what is the paper plan" paper-plan}
    :village v))

(setv common
  #("hear the rumor from reem"
    "suggest the board to ciro"
    "trace the words with reem"
    "where is the gray strip"
    "ask ciro to show the strip"
    "where is the gray strip"
    "where is the rumor slip"
    "where is the gray strip"
    "fit the edges with ciro"
    "where is the rumor slip"
    "where is the gray strip"
    "ask enzo what he saw"
    "compare the torn edges with ciro"))

(setv board-route
  #("choose the board with reem"
    "what does the slip say"
    "write the correction with reem"
    "what does the slip say"
    "where is the rumor slip"
    "where is the gray strip"
    "fasten the slip with reem"
    "where is the rumor slip"
    "where is the gray strip"
    "read the board with enzo"
    "finish at the board with ciro"))

(setv box-route
  #("choose the box with reem"
    "what is the paper plan"
    "fold the slip with reem"
    "what is the paper plan"
    "where is the rumor slip"
    "where is the gray strip"
    "close the paper box with ciro"
    "where is the rumor slip"
    "where is the gray strip"
    "plan the next words with reem"
    "finish by the box with enzo"))

(setv walkthroughs
  {"board-end" (+ common board-route)
   "box-end" (+ common box-route)})

(setv optional-walkthroughs
  {"board-end"
   (+ common
      #("ask reem about the voice"
        "ask ciro about the edge"
        "ask enzo about his lead"
        "ask reem about her first words")
      board-route)
   "box-end"
   (+ common
      #("ask reem about the voice"
        "ask enzo about his lead"
        "ask reem about her first words"
        "ask ciro about the edge")
      box-route)})

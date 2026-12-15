"A pencil rolls away, but Panko has another idea."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "niall-price-pencil")
      niall (v.fact "niall-price")
      zora (v.fact "zora-fay")
      road (v.fact "kingfisher-way")
      leat (v.fact "leat-road")
      home (v.fact "kingfisher-29-kingfisher-way")
      pet "pencil-try-panko"
      paper "pencil-try-paper"
      mat "pencil-try-mat"
      table "pencil-try-table"
      weight "pencil-try-weight"
      mark "pencil-try-mark"
      grit "pencil-try-grit"
      tray "pencil-try-tray")

(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (pencil.one "owner") niall.id)
             (pencil.allowed? "shift" niall.id)))
(assert (and (= (get niall.fields "pronouns") "he")
             (= (get zora.fields "pronouns") "she")))
(assert (in "kingfisher-panko" (niall.targets "pets")))
(assert (and (= (road.attribute "access") "open")
             (in leat.id (road.targets "joins"))
             (= (get home.fields "access") "family")))

(setv entry-room road.id
      anchor-facts #("niall-price-pencil" "niall-price" "zora-fay"
                     "kingfisher-way" "leat-road"
                     "kingfisher-29-kingfisher-way"))

(defn pencil-place [w] (at-item w pencil.id))
(defn paper-place [w] (at-item w paper))
(defn pet-place [w] (at-item w pet))
(defn grit-place [w] (at-item w grit))

(defn paper-history [w]
  (cond
    (in "gust" w.story)
      "The paper creased during Zora's tug. Later the wind carried it onto the street and the first mark smudged."
    (in "tug" w.story)
      "The paper creased when Zora tried to slide it out. It has not been blown onto the street."
    True
      "The paper is not creased yet. Panko is sitting on it."))

(defn first-mark [w]
  (cond
    (in "gust" w.story)
      "Niall made a first mark on the high table. It smudged when the paper fell."
    (in "low-end" w.story)
      "Niall made a first mark on the paper on the low mat."
    True
      "Niall has not made the first mark yet."))

(defn next-plan [w]
  (cond
    (in "high-end" w.story)
      "The paper is weighted on the high table. Niall has less clean space for his next try."
    (in "gust" w.story)
      "The high table was chosen, but the paper blew onto the street. The next try is not ready."
    (in "choose-high" w.story)
      "Zora and Niall chose the high table. They still need to prepare the next try."
    (in "low-end" w.story)
      "The paper is weighted on the low mat, with the first mark visible. Panko is beside Niall."
    (in "choose-low" w.story)
      "Zora and Niall chose the low mat. They still need to prepare the next try."
    (in "compare" w.story)
      "They have compared the low mat and the high table, but have not chosen either."
    True
      "They have not yet compared a place for the next try."))

(setv story-type
  (connected-story
    "Panko and the Rolling Red Pencil"
    road.id
    "Niall's red pencil rolls across Kingfisher Way. Panko does not follow it. Instead, Niall's pet settles on a sheet of paper on a low mat. Niall has brought the pencil from his desk for a small writing try outside; Zora brought the paper. The pencil stops near your shoe, and a breeze lifts one corner of the sheet."
    "Help Niall and Zora prepare another writing try after Panko makes an unexpected choice."
    {"high-end" #("high-table"
                  "The weighted paper stays on the high table. Its first mark is smudged, and there is less clean space for another try.")
     "low-end" #("low-mat"
                 "The weighted paper stays on the low mat. The first mark is clear, and Panko is beside Niall.")}
    #(
      (Beat "catch" "catch-pencil" niall.id
        "You stop the rolling pencil with your shoe. Niall bends, picks it up and smiles. ‘Thank you. I thought Panko might follow that.’ He holds the red pencil in his left hand. Panko stays on the paper instead. Zora looks from the pencil to the sheet and laughs softly. ‘That wasn't the choice I was expecting either.’"
        "Niall recovered his pencil from the street."
        :reveal #(#(pencil.id niall.id))
        :pattern "catch the pencil with ?thing")

      (Beat "wish" "hear-wish" zora.id
        "Zora points to the paper. ‘I wanted a clear mark we could both see. Niall was going to write one, then I'd try to make another beside it.’ Niall turns the pencil between his fingers. ‘And I wanted Panko to have room to choose where to be,’ he says. The lifted corner of the paper settles again."
        "Zora wants a shared writing try; Niall wants Panko to have a choice."
        :after #("catch")
        :pattern "hear the wish from ?thing")

      (Beat "tug" "watch-tug" zora.id
        "Zora tries to slide the paper out, thinking Panko will follow the moving corner. Panko stays for a moment, and the sheet catches and creases. Then Panko steps onto the mat beside it. ‘Oh. I pulled too soon,’ Zora says. Niall looks at the bent paper. ‘There's still room to write, but let's not do that again.’"
        "Zora's tug creased the paper; Panko moved onto the mat."
        :after #("wish")
        :reveal #(#(pet mat))
        :pattern "watch the tug with ?thing")

      (Beat "compare" "compare-places" zora.id
        "You point out the low mat and the small table nearby. Zora tests the table with a hand; it stands firm, though the breeze reaches its top. ‘Higher would keep the paper away from Panko,’ she says. Niall looks at the mat. ‘Or we could invite Panko over here and keep the paper low. Either way, let's use the weight.’"
        "They compared the low mat and the high table."
        :after #("tug")
        :pattern "compare the places with ?thing")

      (Beat "choose-high" "choose-high" zora.id
        "‘Let's try the table,’ you suggest. Zora likes being able to stand while she looks at the mark. Niall agrees to move the paper there himself, with the weight ready. Panko is still on the low mat, and the paper has not moved. Zora holds out a hand toward the table but waits for Niall to lift the sheet."
        "They chose the high table without moving the paper."
        :after #("compare") :group "place-choice"
        :pattern "choose the high table with ?thing")

      (Beat "raise" "raise-paper" niall.id
        "Niall lifts the sheet from the mat and lays it on the high table. The crease makes one corner stand up. Panko remains on the mat and watches from there. Zora puts a hand near the paper, not on it. ‘We can both see that corner now,’ she says. The weight is still on the street, beside the table."
        "Niall moved the paper to the high table."
        :after #("choose-high")
        :reveal #(#(paper table))
        :pattern "raise the paper with ?thing")

      (Beat "high-pencil" "set-high-pencil" niall.id
        "Niall sets his pencil on the table beside the sheet. Its red side shows against the pale top. ‘I'll make one short mark,’ he says. Zora points to a clear part of the paper, away from the crease. The weight is still beside the table. For a moment the breeze is quiet and the raised corner barely moves."
        "Niall placed his pencil on the high table."
        :after #("raise")
        :reveal #(#(pencil.id table))
        :pattern "set the pencil high with ?thing")

      (Beat "gust" "watch-gust" zora.id
        "Niall picks up the pencil and makes a short mark, then sets the pencil back on the table. Before either person reaches the weight, a gust lifts the paper. It lands on the street, and the mark rubs against the ground. ‘I thought the table would be enough,’ Zora says. The first mark is smudged; the pencil remains on the table."
        "The paper fell and the first mark smudged."
        :after #("high-pencil")
        :reveal #(#(mark paper) #(paper road.id))
        :pattern "watch the gust with ?thing")

      (Beat "high-end" "secure-high" zora.id
        "You lift the sheet back onto the table while Zora sets the weight on its corner. Niall looks closely at the gray smear. ‘We can use the clean space beside it, but there isn't as much as I wanted.’ Panko remains on the mat. Zora gives the weighted corner a gentle tap. This time it stays down."
        "The smudged sheet is weighted on the high table."
        :after #("gust")
        :reveal #(#(paper table) #(weight table))
        :pattern "secure the high sheet with ?thing")

      (Beat "choose-low" "choose-low" niall.id
        "‘Keep the mat,’ you suggest. Niall nods. He would rather invite Panko away than lift the paper with Panko so close. Zora is willing to crouch to see the mark, though she would find the table easier. The paper remains on the mat, and Panko is still beside it. Niall has not called Panko over yet."
        "They chose the low mat without moving the paper."
        :after #("compare") :group "place-choice"
        :pattern "choose the low mat with ?thing")

      (Beat "invite" "invite-panko" niall.id
        "Niall steps a little way from the mat and calls Panko by name. He waits. Panko looks at him, then comes over and settles beside him on the street. ‘That's Panko's choice,’ Niall says quietly. Zora crouches near the now clear sheet. Neither of them has moved the paper, and the weight is still beside the table."
        "Panko left the mat and settled beside Niall."
        :after #("choose-low")
        :reveal #(#(pet road.id))
        :pattern "invite panko with ?thing")

      (Beat "low-pencil" "set-low-pencil" niall.id
        "Niall places the red pencil on the mat beside the paper. Zora can see both from where she crouches. ‘There's room for the weight without covering the part we'll use,’ she says. Panko stays beside Niall rather than returning to the mat. The creased corner lifts a little, then falls back against the paper."
        "Niall placed his pencil on the low mat."
        :after #("invite")
        :reveal #(#(pencil.id mat))
        :pattern "set the pencil low with ?thing")

      (Beat "weight-low" "weight-low" zora.id
        "You bring the small weight from beside the table and set it on the paper's corner. Zora adjusts it so it does not cover the space where Niall plans to write. The raised edge settles. ‘There,’ she says. ‘I can see the clear part.’ Panko is still beside Niall, and the pencil lies on the mat."
        "The paper's corner is weighted on the low mat."
        :after #("low-pencil")
        :reveal #(#(weight mat))
        :pattern "weight the low corner with ?thing")

      (Beat "low-end" "mark-low" niall.id
        "Niall picks up his pencil and bends to make one short mark on the sheet. Zora leans closer. ‘I can see it. Leave me a little space beside it for mine.’ He keeps the pencil in his hand while she finds a comfortable place to crouch. The paper stays under the weight, and Panko remains beside him."
        "Niall made a clear first mark and holds his pencil."
        :after #("weight-low")
        :reveal #(#(pencil.id niall.id) #(mark paper))
        :pattern "mark the low paper with ?thing")

      (Beat "pencil-story" "ask-pencil" niall.id
        "‘It's my pencil,’ Niall says. ‘I brought it from my desk because I like the way it feels in my hand.’ He holds his fingers apart to show its oval shape. ‘It's for writing, not for asking Panko to follow it. When it rolled, I was glad you stopped it before it went any farther.’"
        "Niall explained why he brought his pencil."
        :after #("catch")
        :pattern "ask ?thing about his pencil")

      (Beat "paper-story" "ask-paper" zora.id
        "Zora points to the crease. ‘That was my mistake. I thought the moving paper would bring Panko with it, and I kept pulling when Panko stayed.’ She presses her fingers together to show how the edge caught. ‘I saw Panko move onto the mat afterward. I can't say what Panko wanted from the paper.’"
        "Zora described her mistaken tug and what she saw afterward."
        :after #("tug")
        :pattern "ask ?thing about the crease")

      (Beat "panko-story" "ask-panko" niall.id
        "‘Panko surprised me,’ Niall says. ‘I saw the pencil roll, and I saw Panko settle on the paper instead of following it. I don't know why.’ He smiles at the memory. ‘I'd rather give Panko time to choose than keep moving things and expect the same answer every time.’ Zora nods, still thinking."
        "Niall recalled Panko choosing the paper rather than the pencil."
        :after #("catch")
        :pattern "ask ?thing about panko")

      (Beat "writing-story" "ask-writing" niall.id
        "Niall holds up one finger. ‘Just a short mark to begin with. Zora wanted to make one beside mine, so we could see both without needing a whole page of writing.’ He looks at her. ‘You can make yours when you're ready.’ Zora smiles. ‘I want to see the first one before I try.’"
        "Niall explained the two marks they planned."
        :after #("wish")
        :pattern "ask ?thing about the writing")

      (Beat "wind-story" "ask-breeze" zora.id
        "Zora holds out her hand. The breeze is light against her sleeve, then blows harder for a moment. ‘It comes and goes,’ she says. ‘I noticed the paper's corner lift before we started talking about places.’ She points to the small weight. ‘That was meant for the corner. A firm table isn't the same thing as a weighted sheet.’"
        "Zora described the uneven breeze and the weight."
        :after #("compare")
        :pattern "ask ?thing about the breeze")

      (Beat "places-story" "ask-places" zora.id
        "‘The table is easier for me to see while I stand,’ Zora says. ‘The mat is lower, and I'd have to crouch. I can do that for a short try.’ She looks toward Niall. ‘I also saw Panko on the mat after I gave the paper a tug. I didn't know then whether Panko would stay there.’"
        "Zora explained what she saw and what each height would mean to her."
        :after #("compare")
        :pattern "ask ?thing about the heights")

      (Beat "clear-grit" "brush-grit" zora.id
        "You brush a little loose grit from the street into the shallow tray. It makes a dry sound against the tray's bottom. Zora steadies the tray while you work. ‘I'd rather not have that under the paper if it comes down here,’ she says. She leaves the tray by the table, where the grit remains visible."
        "The visitor brushed loose grit into the tray."
        :after #("catch")
        :reveal #(#(grit tray))
        :pattern "brush the grit with ?thing")
    )
    :rooms [road.id leat.id home.id]
    :closed [home.id]
    :cast {niall.id road.id zora.id road.id}
    :props {pencil.id road.id
            pet paper
            paper mat
            mat road.id
            table road.id
            weight road.id
            mark None
            grit road.id
            tray road.id}
    :local {pet (Entity "feature" "Panko" #("panko")
                  "Niall's pet, Panko, is here for the outdoor writing try.")
            paper (Entity "feature" "the sheet of paper" #("paper" "sheet")
                    "A sheet of paper with room for a short mark.")
            mat (Entity "feature" "the low mat" #("mat" "low mat")
                  "A low mat with room for the sheet and pencil.")
            table (Entity "feature" "the high table" #("table" "high table")
                    "A small table with a firm top.")
            weight (Entity "feature" "the small weight" #("weight")
                     "A small weight for holding a corner of paper.")
            mark (Entity "feature" "the first mark" #("mark" "first mark")
                   "A short pencil mark on the paper.")
            grit (Entity "feature" "the loose grit" #("grit")
                   "A little loose grit from the street.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray beside the table.")}
    :fixtures [pencil.id pet paper mat table weight mark grit tray]
    :open-holders {mat "on" table "on" paper "on" tray "in"}
    :aliases {niall.id #("niall")
              zora.id #("zora")
              pencil.id #("pencil" "red pencil")}
    :answers {"where is the pencil" pencil-place
              "where is the paper" paper-place
              "where is panko" pet-place
              "where is the grit" grit-place
              "what happened to the paper" paper-history
              "what happened to the first mark" first-mark
              "what is the next plan" next-plan}
    :village v))

(setv common
  #("catch the pencil with niall"
    "where is the pencil"
    "where is the paper"
    "where is panko"
    "hear the wish from zora"
    "watch the tug with zora"
    "where is panko"
    "what happened to the paper"
    "compare the places with zora"
    "what is the next plan"))

(setv high-route
  #("choose the high table with zora"
    "where is the paper"
    "raise the paper with niall"
    "where is the paper"
    "set the pencil high with niall"
    "where is the pencil"
    "watch the gust with zora"
    "where is the paper"
    "what happened to the first mark"
    "secure the high sheet with zora"))

(setv low-route
  #("choose the low mat with niall"
    "where is panko"
    "invite panko with niall"
    "where is panko"
    "set the pencil low with niall"
    "where is the pencil"
    "weight the low corner with zora"
    "where is the paper"
    "mark the low paper with niall"))

(setv walkthroughs
  {"high-end" (+ common high-route)
   "low-end" (+ common low-route)})

(setv optional-walkthroughs
  {"high-end"
    (+ #("catch the pencil with niall"
         "ask niall about his pencil"
         "ask niall about panko"
         "brush the grit with zora"
         "where is the grit"
         "go to leat road"
         "go to kingfisher way"
         "hear the wish from zora"
         "ask niall about the writing"
         "watch the tug with zora"
         "ask zora about the crease"
         "compare the places with zora"
         "ask zora about the heights"
         "ask zora about the breeze")
       high-route)
   "low-end"
    (+ #("catch the pencil with niall"
         "brush the grit with zora"
         "hear the wish from zora"
         "watch the tug with zora"
         "compare the places with zora"
         "ask zora about the breeze")
       low-route)})

"A gust, a basket, and two pictures on Pear Tree Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      basket (v.fact "dovecote-wink-hay-basket")
      anna (v.fact "anna-yu")
      em (v.fact "em-daw")
      cora (v.fact "cora-yu")
      wink (v.fact "dovecote-wink")
      home (v.fact "dovecote-25-pear-tree-row")
      row (v.fact "pear-tree-row")
      road (v.fact "stone-arch")
      mat "wink-memory-mat"
      ledge "wink-memory-ledge"
      hay "wink-memory-hay"
      sheet "wink-memory-sheet")

(assert (and (= (basket.one "owner") anna.id)
             (basket.allowed? "shift" anna.id)))
(assert (and (= (basket.attribute "base") "reed")
             (= (get basket.fields "use") "feed")))
(assert (and (= (basket.one "used-with") wink.id)
             (= (wink.one "owner") anna.id)))
(assert (and (= (get home.fields "access") "family")
             (= (row.attribute "access") "open")
             (in road.id (row.targets "joins"))))
(assert (and (= (get anna.fields "pronouns") "she")
             (= (get em.fields "pronouns") "they")
             (= (get cora.fields "pronouns") "she")
             (in em.id (anna.targets "neighbor"))))

(setv entry-room row.id
      anchor-facts #("dovecote-wink-hay-basket" "anna-yu" "em-daw"
                     "cora-yu" "dovecote-wink" "dovecote-25-pear-tree-row"
                     "pear-tree-row" "stone-arch"))

(defn basket-place [w]
  (at-item w basket.id))

(defn hay-place [w]
  (at-item w hay))

(defn sheet-place [w]
  (at-item w sheet))

(defn em-memory [w]
  (cond
    (in "compare-pictures" w.story)
      "Em remembered the basket on its side. They now accept Cora's pictures as a reason to think it stood upright later; the pictures don't show who lifted it."
    (in "hear-em" w.story)
      "Em remembers the basket on its side and thought it stayed there until it went inside."
    True
      "Em hasn't yet explained what they remember."))

(defn anna-memory [w]
  (if (in "hear-anna" w.story)
    "Anna remembers the basket upright after the gust. She didn't say that it had never tipped."
    "Anna hasn't yet explained what she remembers."))

(defn chosen-plan [w]
  (cond
    (in "choose-basket" w.story)
      "Cora chose to use the basket and its woven edge to help tell the story."
    (in "choose-pictures" w.story)
      "Cora chose to use her two pictures to help tell the story."
    (in "offer-plans" w.story)
      "Cora has heard both ideas, but hasn't chosen one."
    True
      "Cora hasn't chosen a way to tell the story."))

(defn cora-story [w]
  (cond
    (in "basket-telling" w.story)
      "Cora can tell the class that Em saw the basket on its side and Anna saw it upright later. Feeling its edge suggests how it could tip, but doesn't show who lifted it."
    (in "picture-telling" w.story)
      "Cora can tell the class that her first picture shows the basket on its side and her later picture shows it upright. Her pictures don't show who lifted it."
    (in "compare-pictures" w.story)
      "Cora has found a possible order in her pictures, but hasn't yet settled on how to tell the class."
    True
      "Cora hasn't yet settled on what to tell the class."))

(setv story-type
  (connected-story
    "The Basket and the Falling Leaf"
    row.id
    "A strand of hay lifts from Wink's basket and catches on Anna's sleeve. The basket is on a small mat on Pear Tree Row, where Anna has brought it out for a moment. Cora wants a story for her class. Em says the basket stayed on its side one windy afternoon; Anna remembers it standing upright. Cora has a folded drawing in her pocket, and the hay is beginning to fly."
    "Help Cora find a way to tell the class what the basket and the pictures can show."
    {"basket-end" #("woven-edge" "Cora keeps the feel of the round edge in mind for her story.")
     "picture-end" #("two-pictures" "Cora has her pictures in order for her story.")}
    #(
      (Beat "notice-hay" "notice-hay" anna.id
        "Anna holds still, with the hay caught against her sleeve. ‘It's going before I can get it,’ she says, with a smile at the thin strand. ‘Could you catch it on the mat?’ Cora reaches too late and laughs. Em keeps a hand near the basket but doesn't move it. The strand is still caught at the edge of the basket."
        "Anna asked the visitor to catch the loose hay."
        :pattern "ask ?thing about the flying hay")

      (Beat "catch-hay" "catch-hay" anna.id
        "You catch the strand against Anna's sleeve and lay it on the mat beside the basket. It makes a dry little sound on the cloth. ‘That one nearly went all the way to Stone Arch,’ Em says. Anna checks the rest of the hay with a fingertip. Cora crouches beside the mat, waiting for the grownups to finish their argument."
        "The visitor caught the strand and laid it on the mat."
        :after #("notice-hay")
        :reveal #(#(hay mat))
        :pattern "catch the loose hay with ?thing")

      (Beat "hear-em" "hear-em" em.id
        "‘It was on its side,’ Em says. They bend an arm to show the angle. ‘I heard the basket go over, and I saw hay at the edge. I'm sure it stayed like that until Anna took it inside.’ Cora looks at the basket, then at Em. ‘All afternoon?’ she asks. ‘That's how I remember it,’ they say."
        "Em remembered the basket on its side and thought it stayed there."
        :after #("catch-hay")
        :pattern "hear the windy afternoon from ?thing")

      (Beat "hear-anna" "hear-anna" anna.id
        "Anna shakes her head, her woven hair slipping over her shoulder. ‘I remember it standing up after the gust. I could see the gray trim from the path.’ She rubs her thumb along the basket's round edge. ‘I didn't see every moment, though. I was looking for the hay that had blown away.’ Em opens their mouth, then waits."
        "Anna remembered seeing the basket upright after the gust."
        :after #("hear-em")
        :pattern "hear the other memory from ?thing")

      (Beat "unfold-sheet" "unfold-sheet" cora.id
        "Cora pulls a folded sheet from her pocket. ‘I drew it twice that day. I thought the pictures were the same, so I didn't show you.’ She opens the paper on the mat beside the loose hay. There are two small baskets, a pear leaf in each picture, and a few words in Cora's careful hand. Em kneels to see."
        "Cora unfolded her own sheet on the mat."
        :after #("hear-anna")
        :reveal #(#(sheet mat))
        :pattern "invite ?thing to unfold her drawing")

      (Beat "compare-pictures" "compare-pictures" cora.id
        "You help Cora compare her pictures. In the one marked ‘wind’, the basket is on its side and a leaf is in the air. In the one marked ‘still’, it stands upright and the leaf is on the ground. Cora remembers drawing them in that order. Em blinks. ‘I was wrong about it staying down. I must have missed it standing up.’"
        "Cora's two drawings support a side-then-upright order."
        :after #("unfold-sheet")
        :pattern "compare the two pictures with ?thing")

      (Beat "offer-plans" "offer-plans" cora.id
        "Cora wants the class to understand both memories without making up the missing part. Anna offers to shift the basket so Cora can feel its round woven edge and show how it might tip. Em points to the pictures: Cora could set them where the class can see their order. ‘I like both,’ Cora says. ‘Please help me pick one.’"
        "Cora has two different ways to prepare her story."
        :after #("compare-pictures")
        :pattern "weigh the story ideas with ?thing")

      (Beat "choose-basket" "choose-basket" cora.id
        "‘Let's use the basket,’ Cora says. She wants to show the class something they can feel, not just tell them about the wind. Anna is willing to move her basket to the low ledge for the demonstration. For now it remains on the mat, beside the drawing and the single strand of hay. Em makes room without touching it."
        "Cora chose the basket demonstration; the basket has not moved."
        :after #("offer-plans")
        :group "telling-choice"
        :pattern "choose the woven edge with ?thing")

      (Beat "shift-basket" "shift-basket" anna.id
        "At your invitation, Anna lifts her basket from the mat and sets it on the low ledge. The gray trim catches the light, and the loose strand stays behind on the mat. ‘There,’ she says. ‘The edge is easy to reach from here.’ Cora comes close enough to see; Em holds the paper flat against a small breeze."
        "Anna moved her basket from the mat to the ledge."
        :after #("choose-basket")
        :reveal #(#(basket.id ledge))
        :pattern "shift the basket with ?thing")

      (Beat "trace-edge" "trace-edge" basket.id
        "You trace the round edge with one finger. The reed feels firm, with a small seam where the weaving joins. Anna lets Cora try, then gently rocks the basket and settles it upright again on the ledge. ‘It can go over,’ Cora says. ‘But this doesn't tell us who picked it up.’ Anna grins. ‘That's just right.’"
        "The visitor and Cora felt the woven edge and saw the basket wobble."
        :after #("shift-basket")
        :pattern "trace the seam of ?thing")

      (Beat "basket-telling" "basket-telling" cora.id
        "Cora rests a hand beside the basket. ‘I'll let them feel the edge,’ she says, ‘and tell them Em saw it on its side. Anna saw it standing up after the wind.’ You ask about the part in between. Cora thinks, then shakes her head. ‘We don't know who lifted it. I won't give that bit to anyone.’"
        "Cora prepared a telling with the basket and left the lift unexplained."
        :after #("trace-edge")
        :pattern "practise the basket story with ?thing")

      (Beat "basket-end" "basket-end" em.id
        "Em listens to Cora's short telling and taps the ledge beside the basket. ‘I can remember the sound of it going over without knowing everything that happened next,’ they say. Cora asks Anna if the class may feel the edge when she tells it. ‘With me holding the basket,’ Anna says. Cora smiles and tries her first sentence again."
        "Cora finished preparing the basket demonstration."
        :after #("basket-telling")
        :pattern "finish the edge story with ?thing")

      (Beat "choose-pictures" "choose-pictures" cora.id
        "‘The pictures,’ Cora says. ‘I want them to see the leaf as well as the basket.’ She points toward the low ledge, where the sheet could lie open. Em offers to help read the small words if the class needs it. The sheet is still on the mat, and Anna's basket has not moved from beside it."
        "Cora chose the pictures; the sheet has not moved."
        :after #("offer-plans")
        :group "telling-choice"
        :pattern "choose the leaf pictures with ?thing")

      (Beat "slide-sheet" "slide-sheet" sheet
        "You lift the sheet by its corners and slide it onto the low ledge. Cora smooths the fold with her palm. The two little baskets now sit side by side where she can point to them; Anna's real basket remains on the mat. A breeze lifts one corner, and Em holds it until Cora has finished smoothing the paper."
        "The visitor moved Cora's sheet from the mat to the ledge."
        :after #("choose-pictures")
        :reveal #(#(sheet ledge))
        :pattern "slide the pictures on ?thing")

      (Beat "read-leaf" "read-leaf" sheet
        "You point first to the leaf in the air, then to the leaf on the ground. Cora reads her own words aloud: ‘Wind. Still.’ She follows the pictures with a finger, from the basket on its side to the basket standing up. ‘I drew this one first,’ she says. Em nods, looking at the small marks rather than the basket."
        "The visitor helped Cora read the order of the pictures."
        :after #("slide-sheet")
        :pattern "read the leaf marks on ?thing")

      (Beat "picture-telling" "picture-telling" cora.id
        "Cora practices pointing as she speaks. ‘Em saw it like this. Anna saw it like this later.’ Her finger moves between the two pictures. You ask how the basket got upright. ‘The pictures don't say,’ she answers. She tries again, adding that she drew the first while the leaf was in the air and the second when it was still."
        "Cora prepared a telling with the pictures and left the lift unexplained."
        :after #("read-leaf")
        :pattern "practise the picture story with ?thing")

      (Beat "picture-end" "picture-end" anna.id
        "Anna watches Cora point to the leaf in each picture. ‘I didn't notice your leaf before,’ she says. Cora gives a big smile and reads the two little words again, with Em joining in on ‘still’. The sheet remains open on the ledge. Anna reaches for the loose strand of hay, then stops to listen to Cora's first sentence one more time."
        "Cora finished preparing the picture telling."
        :after #("picture-telling")
        :pattern "finish the leaf story with ?thing")

      (Beat "em-sound" "em-sound" em.id
        "Em taps a boot lightly on the paving. ‘It was a soft clack, not a loud clatter. I looked round because I knew Anna had the basket outside.’ They spread their hands. ‘I saw it on its side. I didn't keep watching every moment after that.’ Cora makes the little clack sound herself, and Em laughs at her very straight face."
        "Em described the sound and the limit of their attention."
        :after #("hear-em")
        :pattern "ask ?thing about the clack")

      (Beat "anna-weaving" "anna-weaving" anna.id
        "‘Reed has a little give,’ Anna says, curling a finger as if weaving. ‘The round edge can wobble, and the seam joins the weaving. That's not a mark of the afternoon; it was there before.’ She likes showing Cora how a basket is made. Em says they had noticed the gray trim but never looked closely at the join."
        "Anna described the reed edge and the basket's seam."
        :after #("hear-anna")
        :pattern "ask ?thing about the weaving")

      (Beat "cora-drawing" "cora-drawing" cora.id
        "Cora remembers pressing hard with her pencil when she drew the leaf. ‘I thought the leaf was the best bit. It turned in the air and then landed by my boot.’ She had put the two pictures on one sheet because she wanted to keep them together. ‘I nearly used the back for a big rabbit,’ she adds."
        "Cora explained why the leaf appears in both drawings."
        :after #("unfold-sheet")
        :pattern "ask ?thing about drawing the leaf")

      (Beat "em-gap" "em-gap" em.id
        "Em looks from Cora to Anna. ‘Your pictures show what you drew, not the bit between the pictures,’ they say. ‘Did you see anyone lift it?’ Cora says she was busy drawing the leaf and doesn't remember. Em accepts that answer. ‘Then I won't say I saw a lift either. I remember the basket falling, not that.’"
        "Em and Cora left the unseen lift uncertain."
        :after #("compare-pictures")
        :pattern "ask ?thing about the missing moment")
      )
    :rooms [row.id road.id home.id]
    :closed [home.id]
    :cast {anna.id row.id em.id row.id cora.id row.id}
    :props {basket.id mat mat row.id ledge row.id hay basket.id sheet cora.id}
    :local {mat (Entity "feature" "the small mat" #("mat")
                        "A small cloth mat on the paving.")
            ledge (Entity "feature" "the low ledge" #("ledge")
                          "A low, flat ledge beside the public path.")
            hay (Entity "feature" "the loose hay" #("hay" "strand")
                        "A single dry strand of hay.")
            sheet (Entity "feature" "the picture sheet" #("sheet" "pictures" "drawing")
                          "Cora's sheet has two small pictures and words in her own hand.")}
    :details {basket.id "A green reed basket, neither large nor small, with gray trim, a round edge and a firm grip."
              anna.id "Anna has an auburn braid and a warm voice."
              em.id "Em has a bright voice and a quick smile."
              cora.id "Cora has a soft voice and short brown hair."
              row.id "Paving runs along Pear Tree Row. A little breeze moves a pear leaf by the curb."
              road.id "Stone Arch joins Pear Tree Row."
              home.id "The home at 25 Pear Tree Row is closed to visitors."}
    :aliases {basket.id #("basket" "hay basket")
              anna.id #("anna") em.id #("em") cora.id #("cora")}
    :fixtures [basket.id mat ledge hay sheet]
    :open-holders {mat "on" ledge "on" basket.id "in"}
    :answers {"where is winks hay basket" basket-place
              "where is the loose hay" hay-place
              "where is the picture sheet" sheet-place
              "what did em remember" em-memory
              "what did anna remember" anna-memory
              "which plan did cora choose" chosen-plan
              "what will cora tell the class" cora-story}
    :village v))

(setv common
  #("ask anna about the flying hay"
    "where is the loose hay"
    "catch the loose hay with anna"
    "where is the loose hay"
    "hear the windy afternoon from em"
    "hear the other memory from anna"
    "where is the picture sheet"
    "invite cora to unfold her drawing"
    "where is the picture sheet"
    "compare the two pictures with cora"
    "weigh the story ideas with cora"
    "which plan did cora choose"))

(setv basket-route
  #("choose the woven edge with cora"
    "which plan did cora choose"
    "where is winks hay basket"
    "shift the basket with anna"
    "where is winks hay basket"
    "trace the seam of basket"
    "what will cora tell the class"
    "practise the basket story with cora"
    "what will cora tell the class"
    "finish the edge story with em"))

(setv picture-route
  #("choose the leaf pictures with cora"
    "which plan did cora choose"
    "where is the picture sheet"
    "slide the pictures on sheet"
    "where is the picture sheet"
    "read the leaf marks on sheet"
    "what will cora tell the class"
    "practise the picture story with cora"
    "what will cora tell the class"
    "finish the leaf story with anna"))

(setv walkthroughs
  {"basket-end" (+ common basket-route)
   "picture-end" (+ common picture-route)})

(setv optional-walkthroughs
  {"basket-end"
   (+ common
      #("ask em about the clack"
        "ask anna about the weaving"
        "ask cora about drawing the leaf"
        "ask em about the missing moment"
        "what did em remember"
        "what did anna remember"
        "go to stone arch"
        "go to pear tree row")
      basket-route)})

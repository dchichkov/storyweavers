"The Number on the Rail, a washhouse and workshop handoff."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.checks.replay [run-story-check])
(import storylisps.village.connected [at-item connected-story])

(setv village (Village)
      period "spring-afternoon"
      workshop (village.fact "copper-key-box")
      [rack desk tray] (village.linked workshop.id "places")
      peg (village.one rack.id "objects")
      marker (village.one desk.id "objects")
      scoop (village.one tray.id "objects")
      key (village.fact "copper-key-box-kit-bench-key")
      washhouse (village.fact "nettle-washhouse")
      rail (village.fact "nettle-washhouse-clothes-rail")
      pond (village.one workshop.id "street")
      nettle (village.one washhouse.id "street")
      zaki (village.one workshop.id "stewards")
      mika (village.one washhouse.id "stewards")
      jay (village.fact "jay-north")
      apron "clean-apron"
      bundle "apron-bundle"
      old-slip "shop-counterfoil"
      agreement "handoff-sheet"
      cord "label-cord"
      bar "drying-bar"
      counter "reading-counter"
      fixtures [peg marker scoop key])

(assert (= (jay.one "parent") mika.id))
(assert (and (workshop.allowed? "manage" zaki.id) (washhouse.allowed? "manage" mika.id)))
(assert (= (rail.one "building") washhouse.id))
(assert (= (get rail.fields "access") "public"))
(assert (in pond.id (nettle.targets "joins")))
(assert (in nettle.id (pond.targets "joins")))
(for [[room item purpose slot] [[rack peg "hang" "shelf"] [desk marker "mark" "shelf"]
                                [tray scoop "sort" "shelf"] [workshop key "adjust" "hook"]]]
  (assert (= (get room.fields "access") "staff"))
  (assert (= (item.one "owner") workshop.id))
  (assert (= (village.initial-placement item.id) #(room.id slot)))
  (assert (= (get item.fields "use") purpose))
  (assert (item.allowed? "shift" zaki.id)))
(for [room [rack desk tray]]
  (assert (= (room.one "building") workshop.id)))

(defn convention [world]
  (setv location (.get world.positions agreement))
  (cond
    (= location cord) "The public sheet says a number with a square is a workshop job. A number by a loop is a drying place."
    (= location zaki.id) "Zaki has the signed receipt. Mika is holding unlabelled garments for a named handoff at the counter."
    True "Mika and Zaki have yet to agree on how to tell the two sixes apart."))

(defn shop-fixtures [world]
  (if (all (gfor item fixtures
             (= (.get world.positions item.id) (get (village.initial-placement item.id) 0))))
    "The rack peg, Cutting Desk marker, sorting scoop and bench key are all in their usual workshop places."
    "A workshop fixture is out of place."))

(setv NumberOnTheRail
  (connected-story
    "The Number on the Rail" rail.id
    (+ "You are Jay North. At " (get washhouse.fields "address")
       ", things look finished before they are. Drops no longer fall from the apron on the rail, but each time the door opens the hem gives up a smell of soap. "
       "A customer just picked up Zaki Ames's apron and set it down again. He thought the figure six pinned to it meant he should take it when he collected job six from the Key Box. "
       "Mika has saved it from the wrong basket. They are waiting for you to look at what is actually written.")
    "Help Mika and Zaki agree how a workshop number and a washhouse number can share a rail."
    {"posted" #("two-kinds-of-number"
                  "Mika traces the loop drawn on the sheet. The next person asks about a drying place, follows the loop with a thumb and finds their own towel. Mika has both hands free to rinse the next cloth.")
     "handed-over" #("a-name-at-the-counter"
                     "Zaki puts the signed paper in one pocket and keeps the other for the apron string. ‘When I come round again, I can say whose it is,’ he says. ‘I can manage that much without counting.’")}

    #((Beat "heard-mika" "ask-about-six" mika.id
        (+ "‘Does six belong to that apron?’ you ask. Mika touches the bare bar next to the cloth. ‘Six is here. I number the places so I can find things while the steam's up. A garment doesn't get to own a number.’ "
           "They pour off a little cold water from the counter tray before they speak again. ‘I promised Zaki I'd keep his work apron clean for tomorrow. His customer was so sure that my six meant a key job. "
           "Will you see what a six looks like on Zaki's side?’")
        "Mika explained that six names a position on the Clothes Rail and asked to compare the workshop's paperwork."
        :pattern "ask ?thing about number six")
      (Beat "compared-shop-slip" "study-workshop-slip" zaki.id
        (+ "Zaki waits at the threshold of " workshop.name " and stoops to hear you over the hum inside. ‘My six is the sixth job on the rack. See the "
           (peg.attribute "hue" period) " peg on the high shelf at the Blank Rack? That's where the slips go.’ "
           "He points past it. ‘The " (marker.attribute "hue" period)
           " Cutting Desk marker tells us which surface is clear. At the Number Tray I sort the little tags with the "
           (scoop.attribute "base" period) " scoop. The " (key.attribute "base" period)
           " bench key stays on its hook for adjusting the bench. We never make it part of a collection.’ "
           "He gives you the paper counterfoil. It has a six inside a square, small enough to miss beside the fold. "
           "‘Take that to Mika. We can keep the square even if your rail uses something else.’")
        "Zaki showed that the workshop six denotes a job and gave Jay its paper counterfoil. The workshop fixtures stayed put."
        :after #("heard-mika") :reveal #(#(old-slip "pack"))
        :pattern "ask ?thing to show the workshop number")
      (Beat "read-both" "compare-two-sixes" mika.id
        (+ "You lay the counterfoil flat. The line round the shop six is barely thicker than a hair. Mika finds the pinhole where they fastened the plain six beside the apron. "
           "‘If I draw a loop on mine, it can mean the place where something hangs. A square is a job. We could write that up for anyone to read.’ "
           "They smooth the corner with a knuckle. ‘Or I can leave the rail as it is and watch the counter myself. You would need to take Zaki his apron now. "
           "Some days I have enough room for a conversation. On some days I barely have room for two buckets.’")
        "Jay and Mika compared the shop's square with the washhouse's pinhole and found two ways to keep collections straight."
        :after #("compared-shop-slip") :carry #(old-slip)
        :reveal #(#(old-slip counter)) :pattern "compare the two numbers with ?thing")

      (Beat "chose-public-sheet" "offer-public-sheet" mika.id
        (+ "‘Could we leave the explanation where someone can read it before they touch an apron?’ you ask. Mika looks at the cloth, then at the empty length of cord above it. "
           "‘Yes. A loop should look like something you hang a towel from. We can leave people's names off altogether.’ "
           "They rule two broad columns, draw both marks and hand you the page. ‘Hang that while I keep the rail clear. Zaki can read it when he comes for his apron tomorrow.’")
        "Mika agreed to put up a public explanation and leave the apron on the rail for Zaki."
        :after #("read-both") :group "agreement" :reveal #(#(agreement "pack"))
        :pattern "offer to label the rail with ?thing")
      (Beat "posted" "post-number-sheet" cord
        (+ "You fold the sheet over the dry cord. From here you can still see it with an armful of wet clothes. "
           "Mika points to the six drawn inside the loop, then to the sixth place on the rail. "
           "‘Same place. Now there's a word for it at the door.’ They put the original counterfoil flat on the counter to show Zaki tomorrow. The apron stays where it is.")
        "Jay posted a public rule that distinguishes drying places from workshop jobs while leaving the apron at its drying place."
        :after #("chose-public-sheet") :carry #(agreement) :reveal #(#(agreement cord))
        :pattern "hang the explanation on ?thing")

      (Beat "chose-quiet-handoff" "agree-private-collection" mika.id
        (+ "‘Could I take it to him and tell him what you said?’ You say it quietly because someone has just walked in with an armful of towels. "
           "Mika lifts the apron from its place and wipes the little brass pin. ‘If you can wait for Zaki to take it, yes. I'll stop people at the counter and ask whose washing they've come for. "
           "That leaves the rail free of names and signs, but I'll have to be here.’ They turn over the counterfoil to check the job numbers, initial a fresh receipt and wrap the clean apron in a square of cloth. "
           "‘Put the paper in your pocket first. Get Zaki to open the bundle himself.’")
        "Mika agreed to handle collections by name at the counter and entrusted the wrapped apron and signed receipt to Jay."
        :after #("read-both") :group "agreement"
        :reveal #(#(bundle "pack") #(apron bundle) #(agreement "pack") #(old-slip mika.id))
        :pattern "offer a handoff by name to ?thing")
      (Beat "handed-over" "deliver-clean-apron" zaki.id
        (+ "You keep the cloth folded until Zaki steps clear of the threshold. He opens the bundle over his forearm. "
           "‘My apron. I thought I'd leave it till tomorrow and make do with the short one.’ You show him the initials and explain where Mika will stand. "
           "He presses the receipt flat with the side of his thumb. ‘I'll tell the person with job six to look for a square on his own slip and to ask Mika for washing by name. "
           "I won't send anybody over to take it down themselves.’")
        "Zaki took custody of his clean apron and receipt. Mika agreed to match people's washing by name."
        :after #("chose-quiet-handoff") :carry #(bundle agreement)
        :reveal #(#(bundle zaki.id) #(apron zaki.id) #(agreement zaki.id))
        :pattern "hand the folded apron to ?thing"))

    :rooms [rail.id washhouse.id nettle.id pond.id workshop.id rack.id desk.id tray.id]
    :closed [workshop.id rack.id desk.id tray.id]
    :cast {mika.id rail.id zaki.id pond.id}
    :props {peg.id None marker.id None scoop.id None key.id None bar rail.id cord rail.id counter rail.id
            apron bar bundle None old-slip None agreement None}
    :local {bar (Entity "feature" "the numbered drying bar" #("bar" "numbered bar")
                       "The plain six belongs to a spot just clear of the neighbouring clothes.")
            cord (Entity "feature" "the label cord" #("cord")
                        "The cord is clear of the dripping cloth and low enough to read from the doorway.")
            counter (Entity "feature" "the reading counter" #("counter")
                           "The counter is where Mika compares the paper people bring in.")
            apron (Entity "item" "the clean apron" #("apron")
                         "The heavy cotton is almost dry. It smells of soap when you turn the hem.")
            bundle (Entity "item" "the apron bundle" #("bundle")
                          "Mika has wrapped the apron in a square of cloth to keep the hem clean.")
            old-slip (Entity "item" "the shop counterfoil" #("counterfoil" "shop slip")
                            "There is a fine square drawn around the six. The fold hides the bottom of the square.")
            agreement (Entity "item" "the handoff sheet" #("sheet" "explanation" "receipt")
                             "Mika uses wide marks and leaves a clear place to hold the sheet.") }
    :fixtures [bar cord counter apron peg.id marker.id scoop.id key.id]
    :open-holders {bar "on" cord "on" counter "on" bundle "in"}
    :details {rail.id "Steam has beaded on the inside pane. The counter is dry and the clothes rail stands close enough for Mika to find each place without leaving the door."
              washhouse.id (+ "The entrance to " washhouse.name " is at " (get washhouse.fields "address")
                              ". A foot mat separates the wet street from two broad dry paving slabs.")
              nettle.id (+ "From " nettle.name " you can see the bend toward " pond.name ". The road rises just enough to make a full wash basket awkward.")
              pond.id (+ "On " pond.name " the " (pond.attribute "sign" period)
                         " street sign stands beyond the workshop at " (get workshop.fields "address")
                         ". Zaki keeps the shop doorway clear. There is room to talk from the street.")
              mika.id "Mika keeps one clean thumb for turning the pages people bring."
              zaki.id "Zaki looks up from the threshold. He minds the Key Box and cooks at the café."}
    :aliases {mika.id #("mika") zaki.id #("zaki")}
    :answers {"what do the numbers mean now" convention
              "where is the apron" (fn [world] (at-item world apron))
              "where is the counterfoil" (fn [world] (at-item world old-slip))
              "where is the agreement" (fn [world] (at-item world agreement))
              "did the shop fixtures move" shop-fixtures}
    :village village))

(setv questions
  {"posted" [["What do the numbers mean now?" "a number with a square is a workshop job"]
             ["Where is the apron?" "on the numbered drying bar"]
             ["Where is the agreement?" "on the label cord"]
             ["Where is the counterfoil?" "on the reading counter"]
             ["Did the shop fixtures move?" "usual workshop places"]]
   "handed-over" [["What do the numbers mean now?" "Mika is holding unlabelled garments"]
                  ["Where is the apron?" "Zaki Ames has the clean apron"]
                  ["Where is the agreement?" "Zaki Ames has the handoff sheet"]
                  ["Where is the counterfoil?" "Mika North has the shop counterfoil"]
                  ["Did the shop fixtures move?" "usual workshop places"]]})

(defn verify-sampler []
  (setv endings (Counter (gfor seed (range 64)
                           (get (sample-one NumberOnTheRail (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"two-kinds-of-number" "a-name-at-the-counter"}) endings)
  (print endings))

(when (= __name__ "__main__")
  (if (= (cut sys.argv 1 None) ["--check-sampler"])
    (verify-sampler)
    (run-story-check NumberOnTheRail questions)))

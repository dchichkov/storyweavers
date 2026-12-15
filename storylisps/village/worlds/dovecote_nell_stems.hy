"Nell and Jo decide whether to cut a stem."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) nell (village.fact "nell-reed") gauge (village.fact "nell-reed-stem-gauge") jo (village.fact "jo-reed") em (village.fact "em-daw") shop (village.fact "stone-arch-florist") street (village.one shop.id "street") stem "nell-tall-stem" short "nell-short-stem" offcut "nell-stem-offcut" card "nell-flower-choice-card")
(assert (= (get nell.fields "role") "florist"))
(assert (= (gauge.one "owner") nell.id))
(assert (gauge.allowed? "lend" nell.id))
(assert (not (gauge.allowed? "take" jo.id)))
(assert (in jo.id (nell.targets "child")))
(assert (in nell.id (shop.targets "workers")))
(assert (in em.id (shop.targets "stewards")))
(assert (= (get shop.fields "access") "public"))
(setv entry-room street.id anchor-facts #("nell-reed-stem-gauge" "nell-reed" "jo-reed" "em-daw" "stone-arch-florist" "pear-tree-row"))
(defn outcome [w] (cond (in "cut-end" w.story) "Nell cut the tall stem to the checked length; the two flowers sit at the same height and the offcut remains separate." (in "tall-end" w.story) "Nell kept the tall stem whole. The flowers sit at different heights, and no stem was cut." True "Nell and Jo have not chosen the flower arrangement."))
(defn measurement [w] (if (in "compared" w.story) "With their lower ends level, the tall stem reaches beyond the end of Nell's gauge; the short stem reaches that end." "Nell and Jo have not yet compared the stems against the gauge."))
(setv story-type
 (connected-story "One Stem Above" street.id
  "Nell works at the public Stone Arch Florist. Jo is helping choose two flowers for a low arrangement. One stem is longer than the other. Nell owns a wooden stem gauge and can use it to compare them. She can cut the longer stem to the checked length, which cannot be undone, or keep it whole and accept two different heights. Em asks them to check before Nell cuts."
  "Compare the stems, agree whether to cut, and make the arrangement."
  {"cut-end" #("matched-stems" "Nell cut the longer stem to match.") "tall-end" #("uneven-stems" "Nell kept the longer stem whole.")}
  #((Beat "heard" "ask-flowers" nell.id
      "Nell invites you into the public shop. ‘Jo wants these two flowers in a low arrangement. One stem reaches higher. I can cut it if we agree, but I cannot put the cut piece back on.’ Em, who manages the shop, asks Nell to compare the stems before making a change. Jo wants to see the difference first."
      "Nell offered a comparison before an irreversible cut." :reveal #(#(nell.id shop.id) #(jo.id shop.id) #(em.id shop.id)) :pattern "ask ?thing about the flowers")
    (Beat "heard-jo" "ask-height" jo.id
      "Jo places the two stems beside each other on a clean tray, with the lower ends level. One reaches beyond the other. ‘I wanted them the same height,’ Jo says, ‘but I did not know we would need to cut one.’ Nell says a whole longer stem is another choice: the flowers can stand at different heights."
      "Jo wants a low arrangement but can see the choice." :after #("heard") :reveal #(#(stem shop.id) #(short shop.id)) :pattern "ask ?thing about the height")
    (Beat "compared" "compare-stems" nell.id
      "Nell lays her own wooden gauge alongside the stems, with the lower ends level. The shorter stem reaches the end of the gauge; the longer stem reaches past it. Jo points to the extra part. Nell says the gauge is a reference for this comparison, not a claim about every flower. She keeps her tool in hand."
      "The long stem reaches beyond the gauge and the short one reaches its end." :after #("heard-jo") :reveal #(#(gauge.id nell.id)) :pattern "compare the stems with ?thing")
    (Beat "ask-cost" "ask-cost" em.id
      "Em asks what each choice gives up. Jo says cutting makes the stems match the reference but leaves a separate offcut; keeping the stem whole keeps its length but makes one flower higher. Nell says she will cut only if Jo chooses it. Em asks them to name the result before touching the tool."
      "Jo can choose matching height or keep the length." :after #("compared") :pattern "ask ?thing about the choice")
    (Beat "detail-gauge" "detail-gauge" nell.id
      "Nell says the wooden stem gauge is hers and she brought it to the shop. She may lend it, but Jo should ask before taking it. For this test Nell holds it beside the stems. She will take it back to its place when the work is done; it is a tool, not part of the flowers."
      "Nell and Jo discussed gauge." :after #("ask-cost") :pattern "ask ?thing about the gauge")
    (Beat "detail-ends" "detail-ends" jo.id
      "Jo places the lower ends level on the tray. Nell asks why that matters. Jo says a stem held higher at the bottom could seem taller even if both were the same length. Em asks them to keep those ends level whenever they compare the upper ends again."
      "Nell and Jo discussed ends." :after #("ask-cost") :pattern "ask ?thing about the lower ends")
    (Beat "detail-reference" "detail-reference" nell.id
      "Nell shows that the shorter stem reaches the end of her gauge when the lower ends are level. The longer stem goes past that end. This makes the gauge a useful reference for these two pieces; it does not give a number or claim that every stem should be cut to that length."
      "Nell and Jo discussed reference." :after #("ask-cost") :pattern "ask ?thing about the reference")
    (Beat "detail-cut" "detail-cut" jo.id
      "Jo asks whether the cut part could be put back if they change their mind. Nell says no: once cut, it is a separate piece. Jo can choose to keep the length for another arrangement. Em asks Jo to be certain about the trade before Nell brings the cutting tool to the stem."
      "Nell and Jo discussed cut." :after #("ask-cost") :pattern "ask ?thing about cutting")
    (Beat "detail-whole" "detail-whole" nell.id
      "Nell says the longer flower can stand higher than the shorter one. Keeping it whole preserves the option of cutting it later, though the display will not have the even line Jo first imagined. Jo asks if the taller flower can be supported; Em offers to steady the container while they check."
      "Nell and Jo discussed whole." :after #("ask-cost") :pattern "ask ?thing about keeping the stem")
    (Beat "detail-shape" "detail-shape" jo.id
      "Jo imagined the two flowers at the same height for a low display. Seeing the longer stem changes the choice: the flowers can match after a cut, or make a higher and lower pair while both remain whole. Nell asks Jo to look at both ends rather than judge the flower heads alone."
      "Nell and Jo discussed shape." :after #("ask-cost") :pattern "ask ?thing about the arrangement")
    (Beat "detail-support" "detail-support" em.id
      "Em steadies the container and points to the space holding the stems. The taller flower needs support if Jo keeps it. Nell says they can place it carefully and check that it stays upright before finishing. The group will not claim that every tall flower fits every container."
      "Nell and Jo discussed support." :after #("ask-cost") :pattern "ask ?thing about the container")
    (Beat "detail-offcut" "detail-offcut" nell.id
      "Nell says the extra piece would go on the tray after a cut. It would no longer be part of the stem. Jo asks whether a note should say it was cut rather than merely moved. Nell agrees: the separate piece is physical evidence of what happened."
      "Nell and Jo discussed offcut." :after #("ask-cost") :pattern "ask ?thing about the offcut")
    (Beat "detail-choice" "detail-choice" em.id
      "Em names the trade in plain terms. Matching heights means losing the extra length from the longer stem; keeping that length means accepting different heights. Jo says neither plan is wrong, but only the second keeps the option to cut later. Nell waits for Jo to choose."
      "Nell and Jo discussed choice." :after #("ask-cost") :pattern "ask ?thing what each choice costs")
    (Beat "detail-permission" "detail-permission" nell.id
      "Nell works at the florist and will make the cut herself if Jo chooses it. Jo can point to the checked gauge end and ask questions, but does not need to take Nell’s tool. Em manages the shop and agrees to the practice arrangement; the group keeps the other flowers out of the test."
      "Nell and Jo discussed permission." :after #("ask-cost") :pattern "ask ?thing who cuts the stem")
    (Beat "detail-measure" "detail-measure" jo.id
      "Jo asks Nell to compare the lower and upper ends again before any cut. Nell agrees and keeps the stems level on the tray. Em says the comparison applies to these pieces and this gauge, not to all flowers in the shop. Jo points to the part that would become the offcut."
      "Nell and Jo discussed measure." :after #("ask-cost") :pattern "ask ?thing about measuring twice")
    (Beat "detail-note" "detail-note" em.id
      "Em offers Jo a separate note after the arrangement. It can say whether the long stem was cut or kept whole. The note should describe the action that actually happened, not a choice still under discussion. Nell keeps her own gauge regardless of the note."
      "Nell and Jo discussed note." :after #("ask-cost") :pattern "ask ?thing about the choice note")
    (Beat "detail-shop" "detail-shop" em.id
      "Em manages Stone Arch Florist and welcomes the group into the public shop. Nell works here and is responsible for the two flowers used in this arrangement. Em asks them to keep the tray clear of other work. The visitor can watch and help with the decision without taking the gauge."
      "Nell and Jo discussed shop." :after #("ask-cost") :pattern "ask ?thing about the shop")
    (Beat "detail-later" "detail-later" jo.id
      "Jo sees that a whole stem can be cut later, while a cut stem cannot be made whole again by returning the loose piece. Nell says keeping it now leaves open a future cut, but the present arrangement will have different heights. Jo wants the note to preserve that distinction."
      "Nell and Jo discussed later." :after #("ask-cost") :pattern "ask ?thing about changing it later")
    (Beat "cut-choice" "choose-cut" jo.id
      "Jo chooses matching heights. Nell checks the lower ends once more, then cuts the extra part of the longer stem at the gauge end. She places the offcut separately on the tray. The cut cannot be undone; Jo can now see that the remaining stem and the short stem reach the same point."
      "Nell cut off the part beyond the gauge." :after #("ask-cost") :group "arrangement" :reveal #(#(offcut shop.id)) :pattern "choose to cut with ?thing")
    (Beat "cut-check" "check-cut" em.id
      "Em brings the lower ends level again. Jo points to the two upper ends: they reach the same point. Nell puts the separate offcut beside the tray, not back on the stem, and keeps her gauge. The group can say the two checked stems match here; they have not measured every stem in the shop."
      "The two checked stems now reach the same point." :after #("cut-choice") :pattern "check the cut stems with ?thing")
    (Beat "cut-end" "finish-cut" nell.id
      "Nell places the two flowers together at the matched height. Jo likes the even line, and knows that the extra length is gone. Em keeps the offcut separate. Nell takes her gauge back to its place after the work. Their note says one stem was cut, not merely moved."
      "The arrangement has matching stems and a separate offcut." :after #("cut-check") :reveal #(#(card jo.id)) :pattern "finish the matched stems with ?thing")
    (Beat "tall-choice" "choose-tall" jo.id
      "Jo chooses to keep the taller stem whole. Nell places the short one beside it without cutting either. The two flowers stand at different heights; Jo can still change the arrangement later, but the extra length has not been lost. Em asks them to check that the taller flower is supported."
      "Jo kept the longer stem whole and accepted different heights." :after #("ask-cost") :group "arrangement" :pattern "choose the whole stem with ?thing")
    (Beat "tall-check" "check-tall" em.id
      "Em steadies the container while Jo looks at the two flowers. The taller one is supported and still reaches above the other. Jo decides the difference looks right for this arrangement. Nell checks that no cut was made and puts her gauge away. There is no offcut."
      "The whole tall stem is supported and remains uncut." :after #("tall-choice") :pattern "check the tall stem with ?thing")
    (Beat "tall-end" "finish-tall" nell.id
      "Nell leaves the flowers at different heights, with both stems whole. Jo keeps a note saying the taller stem was not cut. The arrangement is less even, but the length remains available for a future choice. Em thanks Jo for deciding before Nell used the cutting tool."
      "The flowers remain at different heights without a cut." :after #("tall-check") :reveal #(#(card jo.id)) :pattern "finish the whole stems with ?thing"))
  :rooms [street.id shop.id] :cast {nell.id street.id jo.id street.id em.id street.id}
  :props {gauge.id nell.id stem None short None offcut None card None}
  :local {stem (Entity "item" "the longer flower stem" #("longer stem" "stem") "A whole flower stem longer than the other.") short (Entity "item" "the shorter flower stem" #("shorter stem") "A shorter stem that reaches the end of Nell's gauge.") offcut (Entity "item" "the stem offcut" #("offcut") "The extra part cut from the longer stem.") card (Entity "item" "the flower choice note" #("choice note" "note") "A note about whether the longer stem was cut.")}
  :fixtures [gauge.id stem short offcut card] :aliases {nell.id #("nell") jo.id #("jo") em.id #("em")}
  :answers {"what happened to the stems" outcome "what did the gauge show" measurement "where is the stem offcut" (fn [w] (at-item w offcut)) "where is nell's gauge" (fn [w] (at-item w gauge.id)) "where is the flower choice note" (fn [w] (at-item w card))} :village village))
(defclass StemChoice [story-type]
 (defn description [self item]
  (if (= item stem)
   (cond (in "cut-choice" self.story) "The longer flower stem was cut to the gauge end; its offcut lies separately." (in "tall-choice" self.story) "The longer flower stem remains whole and rises above the shorter stem." True (.description (super) item))
   (.description (super) item))))
(setv story-type StemChoice)
(setv walkthroughs {"cut-end" #("ask nell about the flowers" "go to stone arch florist" "ask jo about the height" "compare the stems with nell" "ask em about the choice" "choose to cut with jo" "check the cut stems with em" "finish the matched stems with nell") "tall-end" #("ask nell about the flowers" "go to stone arch florist" "ask jo about the height" "compare the stems with nell" "ask em about the choice" "choose the whole stem with jo" "check the tall stem with em" "finish the whole stems with nell")})
(setv optional-walkthroughs {"cut-end" #("ask nell about the flowers" "go to stone arch florist" "ask jo about the height" "compare the stems with nell" "ask em about the choice" "ask nell about the gauge" "ask jo about the lower ends" "ask nell about the reference" "ask jo about cutting" "ask nell about keeping the stem" "ask jo about the arrangement" "ask em about the container" "ask nell about the offcut" "ask em what each choice costs" "ask nell who cuts the stem" "ask jo about measuring twice" "ask em about the choice note" "ask em about the shop" "ask jo about changing it later" "choose to cut with jo" "check the cut stems with em" "finish the matched stems with nell")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))

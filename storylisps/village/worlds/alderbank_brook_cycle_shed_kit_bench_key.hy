"An awkward gift on Brook Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      key (v.fact "brook-cycle-shed-kit-bench-key")
      shed (v.fact "brook-cycle-shed")
      street (v.fact "brook-turn")
      home (v.fact "alderbank-23-brook-turn")
      jules (v.fact "jules-penn")
      rafi (v.fact "rafi-penn")
      ada (v.fact "ada-firth"))

(assert (= (key.attribute "base") "steel"))
(assert (and (= (key.one "owner") shed.id)
             (key.allowed? "shift" jules.id)
             (key.allowed? "lend" jules.id)))
(assert (and (= (street.attribute "access") "open")
             (= (shed.one "street") street.id)
             (= (home.one "street") street.id)))
(assert (and (= (get jules.fields "pronouns") "he")
             (= (get rafi.fields "pronouns") "he")
             (= (get ada.fields "pronouns") "she")))
(assert (and (in jules.id (rafi.targets "parent"))
             (in ada.id (jules.targets "neighbor"))
             (= (get shed.fields "access") "staff")
             (= (get home.fields "access") "family")))

(setv entry-room street.id
      anchor-facts #("brook-cycle-shed-kit-bench-key"
                     "brook-cycle-shed" "brook-turn"
                     "alderbank-23-brook-turn"
                     "jules-penn" "rafi-penn" "ada-firth")
      near-shed "gift-turn-shed-side"
      near-home "gift-turn-home-side"
      patch "gift-turn-patch"
      trolley "gift-turn-trolley"
      socket "gift-turn-raised-socket"
      brace "gift-turn-brace"
      planter "gift-turn-planter"
      soil "gift-turn-soil"
      ribbon "gift-turn-ribbon"
      seedling "gift-turn-seedling")

(defn key-place [w] (at-item w key.id))
(defn planter-place [w] (at-item w planter))
(defn rafi-place [w] (at-item w rafi.id))
(defn seedling-place [w] (at-item w seedling))
(defn ribbon-place [w] (at-item w ribbon))

(defn trolley-state [w]
  (cond
    (in "roll-home" w.story)
      "The trolley is at the home side of Brook Turn, with the planter lengthwise on it."
    (in "load-lengthwise" w.story)
      "The planter is lengthwise on the adjusted trolley at the shed side."
    (in "adjust-brace" w.story)
      "The trolley is at the shed side. Jules raised its brace after the first load slipped."
    (in "test-crosswise" w.story)
      "The crosswise load slipped. The trolley is still at the shed side, without the planter."
    (in "load-crosswise" w.story)
      "The planter is crosswise on the trolley, but nobody has tried rolling it yet."
    True
      "The empty trolley is at the shed side. Its brace is low."))

(defn plan-state [w]
  (cond
    (in "home-end" w.story)
      "The planter came to Rafi at the home side. He has put the seedling in it."
    (in "visit-end" w.story)
      "Rafi came to the planter at the shed side. He has put the seedling in it."
    (in "plant-at-shed" w.story)
      "Rafi came to the shed side and put the seedling in the planter."
    (in "call-to-shed" w.story)
      "Rafi came to the shed side. The planter did not travel to him."
    (in "invite-at-home" w.story)
      "Rafi came outside at the home side, where the planter is waiting for him."
    (in "roll-home" w.story)
      "The planter has reached the home side. Rafi has not come outside yet."
    (in "choose-home" w.story)
      "Ada chose to bring the planter to Rafi. It has not traveled to the home side yet."
    (in "choose-visit" w.story)
      "Ada chose to invite Rafi to the planter. He has not come outside yet."
    (in "compare-ways" w.story)
      "Ada can invite Rafi to the planter or help bring the planter to him."
    True
      "Ada wants to give Rafi a planter, but the way to bring them together is not settled."))

(setv story-type
  (connected-story
    "Rafi's Long Green Gift" street.id
    "A long wooden planter gives a sudden clatter on the paving outside Brook Cycle Shed. Ada catches one end and Jules catches the other. A green ribbon trails from it. ‘It's for Rafi,’ Ada says with a smile. ‘I thought I could carry it to him. I can't even see around it.’ Jules's trolley stands nearby. Rafi is at home farther along Brook Turn."
    "Help Ada bring Rafi and his gift together, either at the shed side or at the home side of Brook Turn."
    {"visit-end" #("gift-at-shed" "Rafi stays by his planted gift at the shed side for a while.")
     "home-end" #("gift-at-home" "Rafi has his planted gift at the home side of Brook Turn.")}
    #(
      (Beat "notice-gift" "notice-gift" ada.id
        "Ada lets her end of the planter settle on a clear patch beside the shed. Jules lowers the other end. The wood smells fresh, and the green ribbon has slipped down one corner. ‘I made it for Rafi to grow things in,’ she says. ‘I wanted him to see it before I put anything inside.’ Jules points out the little trolley, then looks at the long ends of the planter."
        "Ada showed you the gift and set it on the patch."
        :reveal #(#(planter patch))
        :pattern "notice the gift with ?thing")

      (Beat "suggest-carry" "suggest-carry" ada.id
        "You suggest carrying the planter to Rafi together. Ada puts her hands under one end, then shakes her head. ‘I can't hold my end and see my feet. I'd rather not try the whole way like that.’ Jules turns toward the trolley. ‘Let's see if this will take the weight,’ he says. Ada agrees to a short try beside the patch."
        "Ada did not agree with carrying the long planter the whole way."
        :after #("notice-gift") :pattern "suggest carrying it to ?thing")

      (Beat "load-crosswise" "load-crosswise" jules.id
        "You lift one end with Ada while Jules steadies the trolley. He suggests setting the planter across it: the wide middle looks as if it will balance there. The wood lands with a low knock. Both ends stick out a long way, but the planter stays still when Jules lets go. ‘Perhaps that's enough,’ he says, and reaches for the handle."
        "The planter is crosswise on the trolley for a first try."
        :after #("suggest-carry") :reveal #(#(planter trolley))
        :pattern "load the planter across with ?thing")

      (Beat "test-crosswise" "test-crosswise" jules.id
        "Jules pulls the trolley a short way. One long end dips, the other rises, and the planter slides toward the paving. ‘Oh!’ He catches it with you and Ada before it falls. Together you set it back on the patch. Jules looks at the empty trolley. ‘I thought the middle would hold it. I was wrong; that load turns too easily.’"
        "The crosswise load slipped and was returned to the patch."
        :after #("load-crosswise") :reveal #(#(planter patch))
        :pattern "test the crosswise load with ?thing")

      (Beat "fetch-key" "fetch-key" jules.id
        "Jules crouches beside the trolley and touches its low brace. ‘I can raise this fitting. I'll need the bench key from the shed.’ He goes inside and returns with the small, plain steel key in his hand. ‘It belongs at the shed, so I'll take it back when I'm done.’ Ada holds the trolley still while he finds the fitting."
        "Jules brought the shed's bench key outside."
        :after #("test-crosswise") :reveal #(#(key.id jules.id))
        :pattern "ask ?thing for the bench key")

      (Beat "adjust-brace" "adjust-brace" jules.id
        "You hold the trolley handle while Jules uses the key on the fitting. There is a small metal click. He raises the brace and settles it into the higher socket, leaving a longer support for the planter. Ada presses the brace with her palm; it stays where Jules set it. The planter remains on the patch while they make room for another try."
        "Jules used the key and raised the trolley brace."
        :after #("fetch-key") :reveal #(#(brace socket))
        :pattern "steady the trolley for ?thing")

      (Beat "return-key" "return-key" jules.id
        "Jules wipes the key on his sleeve and goes back through the shed door. A moment later he returns with empty hands. ‘Back on its hook,’ he says. Ada runs a finger along the raised brace. ‘That's better for the long side. But Rafi could come here instead, if he wants to see it without our moving it again.’"
        "Jules returned the bench key to the shed."
        :after #("adjust-brace") :reveal #(#(key.id shed.id))
        :pattern "ask ?thing to return the key")

      (Beat "compare-ways" "compare-ways" ada.id
        "Ada looks along the street toward Rafi's home. ‘We could ask him to come here and leave the planter on this patch. Or we could turn it lengthwise on the trolley and bring it to him.’ Jules says the higher brace gives that second way a better chance. Ada wants you to help her choose. Neither the planter nor Rafi moves yet."
        "Ada considered inviting Rafi or taking the planter to him."
        :after #("return-key") :pattern "weigh the two ways with ?thing")

      (Beat "choose-visit" "choose-visit" ada.id
        "You point to the clear patch. ‘What if Rafi comes to his gift?’ Ada nods. ‘Then we can leave it right where it is. I'd like him to see the ribbon before we undo it.’ Jules offers to call to his boy from the home side of the street. Ada keeps her hand on the planter; she hasn't moved it."
        "Ada chose to invite Rafi to the planter."
        :after #("compare-ways") :group "gift-route"
        :pattern "choose the shed side with ?thing")

      (Beat "call-to-shed" "call-to-shed" jules.id
        "Jules walks along Brook Turn and calls to Rafi at home. Soon they come back together, Rafi's boots making quick sounds on the paving. Ada turns the green ribbon toward him. ‘For me?’ Rafi asks, stopping beside the patch. Jules smiles. ‘Ada made it for you.’ The planter is where Rafi can reach it without anyone lifting it again."
        "Jules brought Rafi to the planter at the shed side."
        :after #("choose-visit") :reveal #(#(rafi.id near-shed))
        :pattern "bring rafi to the gift with ?thing")

      (Beat "untie-at-shed" "untie-at-shed" rafi.id
        "Rafi finds the end of the ribbon and gives it a careful pull. The knot opens, and he lays the ribbon on the patch beside the planter. ‘It's longer than my arm,’ he says, stretching both arms over the wood. Ada laughs. ‘That's why we needed a trolley just to try moving it.’ Rafi runs his hand along the smooth edge."
        "Rafi untied the ribbon and laid it beside the planter."
        :after #("call-to-shed") :reveal #(#(ribbon patch))
        :pattern "untie the green ribbon with ?thing")

      (Beat "plant-at-shed" "plant-at-shed" ada.id
        "Ada brings out a little seedling she has been holding. Its leaves shake in the mild air. Rafi cups the small root in both hands, and she helps him settle it into the soil in the planter. He pats the soil once, then again with a single finger. ‘It has a very big home,’ he says. Ada grins. ‘Room to grow.’"
        "Rafi and Ada put the seedling in the planter at the shed side."
        :after #("untie-at-shed") :reveal #(#(seedling soil))
        :pattern "plant the seedling with ?thing")

      (Beat "visit-end" "visit-end" rafi.id
        "Rafi sits beside the planter and studies the two small leaves. ‘I came to it,’ he says, pleased with the idea. Jules sits down too, leaving the trolley empty nearby. Ada picks up the loose end of ribbon but lets Rafi keep the rest on the patch. For now the gift stays beside the shed, with its new owner there to enjoy it."
        "Rafi stayed with the planted gift at the shed side."
        :after #("plant-at-shed") :pattern "sit beside the gift with ?thing")

      (Beat "choose-home" "choose-home" ada.id
        "You suggest turning the planter lengthwise and bringing it to Rafi. Ada looks from the raised brace to the long side of the gift. ‘Yes. I want him to have it near home, and this time the support will run along it.’ Jules takes the trolley handle. The planter is still on the patch; first you will have to load it again."
        "Ada chose to bring the planter to Rafi."
        :after #("compare-ways") :group "gift-route"
        :pattern "choose the home side with ?thing")

      (Beat "load-lengthwise" "load-lengthwise" jules.id
        "You and Ada lift the planter together while Jules steadies the trolley. This time you turn the long side along the raised brace. The wood rests from end to end instead of balancing across the middle. Jules keeps a hand on it as Ada lets go. The ribbon hangs over the side, and there is room for all three of you to see your feet."
        "The planter is lengthwise on the adjusted trolley."
        :after #("choose-home") :reveal #(#(planter trolley))
        :pattern "load the planter lengthwise with ?thing")

      (Beat "roll-home" "roll-home" jules.id
        "You walk beside the planter while Jules rolls the trolley along Brook Turn and Ada watches the far end. The wheels hum over the paving. The long brace holds the planter in line, and the ribbon flutters against the wood. At the home side, Jules stops. Rafi hasn't come outside yet. The gift is still on the trolley, but it has made the journey."
        "The trolley carried the planter to the home side."
        :after #("load-lengthwise")
        :reveal #(#(trolley near-home) #(jules.id near-home) #(ada.id near-home))
        :pattern "roll the trolley with ?thing")

      (Beat "invite-at-home" "invite-at-home" jules.id
        "Jules calls to Rafi at home. Rafi comes outside and stops at the sight of the long wooden box on the trolley. ‘Did that come all the way here?’ he asks. ‘It did, with some help,’ Jules says. Ada shows him the green ribbon and tells him the planter is his. Rafi touches the wood, then looks up at her."
        "Jules invited Rafi outside to the gift at the home side."
        :after #("roll-home") :reveal #(#(rafi.id near-home))
        :pattern "invite rafi outside with ?thing")

      (Beat "home-end" "home-end" rafi.id
        "Rafi pulls the green ribbon free and lays it beside the trolley. Ada offers him the little seedling she has been holding. Together they settle it into the soil, and Rafi pats the soil around its root. ‘It came to me,’ he says. Jules laughs softly. The planter remains lengthwise on the trolley at the home side, with its first green leaves inside."
        "Rafi planted the seedling in his gift at the home side."
        :after #("invite-at-home")
        :reveal #(#(ribbon near-home) #(seedling soil))
        :pattern "open the gift with ?thing")

      (Beat "wood-talk" "wood-talk" ada.id
        "Ada points to the smooth edge of the planter. ‘I wanted Rafi to have room for more than one plant. Then I saw how long I'd made it.’ She holds her hands apart and laughs at herself. ‘A small pot would have been easier to carry, but this is the gift I wanted to make. The long edge took a lot of smoothing, too.’"
        "Ada explained why she made the planter long."
        :after #("notice-gift") :pattern "ask ?thing about the wood")

      (Beat "rafi-talk" "rafi-talk" jules.id
        "Jules smiles at the green ribbon. ‘Rafi likes to look closely at things. Give him a leaf and he'll find a line on it that I missed.’ He holds his finger up as if tracing one. ‘He likes the feel of wood too. Ada has made the edge smooth, which is just as well for a curious hand.’"
        "Jules described the way Rafi looks at things."
        :after #("notice-gift") :pattern "ask ?thing about rafis gift")

      (Beat "key-talk" "key-talk" jules.id
        "Jules describes the key with a small turn of his hand. ‘It's plain steel, and it belongs to the shed. I can use it to adjust a fitting and then return it to the hook.’ He glances at the trolley, thinking. ‘A key is a little thing. It doesn't carry the planter, but it can help me change its support.’"
        "Jules explained the shed key's part in the adjustment."
        :after #("fetch-key") :pattern "ask ?thing about the steel key")

      (Beat "slip-talk" "slip-talk" ada.id
        "Ada shows the first movement with her hands: one palm tips down, the other tips up. ‘I saw the far end rise when Jules pulled. For a moment I thought the planter was going to land on the paving.’ She draws her hands apart. ‘We caught it together. That was the crosswise try; it doesn't tell us where the planter is now.’"
        "Ada described the earlier slip without guessing the present position of the planter."
        :after #("test-crosswise") :pattern "ask ?thing about the slip")
    )
    :rooms [street.id shed.id home.id]
    :closed [shed.id home.id]
    :cast {jules.id near-shed ada.id near-shed rafi.id home.id}
    :props {key.id shed.id
            near-shed street.id near-home street.id
            patch near-shed trolley near-shed
            socket trolley brace trolley
            planter ada.id soil planter ribbon planter seedling ada.id}
    :local {
      near-shed (Entity "feature" "the shed side" #("shed side")
        "A clear place on Brook Turn beside the cycle shed.")
      near-home (Entity "feature" "the home side" #("home side")
        "A place on Brook Turn outside Rafi's home.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch of paving beside the shed.")
      trolley (Entity "feature" "the little trolley" #("trolley")
        "A small trolley with wheels and a brace for a long load.")
      socket (Entity "feature" "the higher socket" #("higher socket" "socket")
        "The higher place for the trolley brace.")
      brace (Entity "feature" "the trolley brace" #("brace")
        "A metal brace that can support a long load.")
      planter (Entity "feature" "the wooden planter" #("planter" "gift")
        "A long wooden planter with soil ready for a plant.")
      soil (Entity "feature" "the planter soil" #("soil")
        "Dark soil in the wooden planter.")
      ribbon (Entity "feature" "the green ribbon" #("ribbon")
        "A length of green ribbon for the gift.")
      seedling (Entity "feature" "the little seedling" #("seedling")
        "A little seedling with two green leaves.")}
    :fixtures [key.id near-shed near-home patch trolley socket brace planter soil ribbon seedling]
    :open-holders {near-shed "on" near-home "on" patch "on"
                   trolley "on" socket "in" planter "on" soil "in"}
    :details {key.id "A plain steel bench key belonging to Brook Cycle Shed."
              shed.id "The brick cycle shed stands beside Brook Turn."
              home.id "Rafi's home stands farther along Brook Turn."
              street.id "The paved street curves past the cycle shed and the houses."}
    :aliases {jules.id #("jules") rafi.id #("rafi") ada.id #("ada")
              key.id #("bench key" "steel key")}
    :answers {"where is the key" key-place
              "where is the planter" planter-place
              "where is rafi" rafi-place
              "where is the seedling" seedling-place
              "where is the ribbon" ribbon-place
              "what is happening with the trolley" trolley-state
              "what is the plan" plan-state}
    :village v))

(setv common
  #("notice the gift with ada"
    "where is the planter"
    "suggest carrying it to ada"
    "where is the planter"
    "load the planter across with jules"
    "where is the planter"
    "test the crosswise load with jules"
    "where is the planter"
    "where is the key"
    "ask jules for the bench key"
    "where is the key"
    "what is happening with the trolley"
    "steady the trolley for jules"
    "what is happening with the trolley"
    "where is the key"
    "ask jules to return the key"
    "where is the key"
    "weigh the two ways with ada"))

(setv shed-route
  #("what is the plan"
    "choose the shed side with ada"
    "what is the plan"
    "where is rafi"
    "bring rafi to the gift with jules"
    "where is rafi"
    "where is the ribbon"
    "untie the green ribbon with rafi"
    "where is the ribbon"
    "where is the seedling"
    "plant the seedling with ada"
    "where is the seedling"
    "sit beside the gift with rafi"))

(setv home-route
  #("what is the plan"
    "choose the home side with ada"
    "what is the plan"
    "where is the planter"
    "load the planter lengthwise with jules"
    "where is the planter"
    "what is happening with the trolley"
    "roll the trolley with jules"
    "what is happening with the trolley"
    "where is rafi"
    "invite rafi outside with jules"
    "where is rafi"
    "where is the ribbon"
    "where is the seedling"
    "open the gift with rafi"))

(setv walkthroughs
  {"visit-end" (+ common shed-route)
   "home-end" (+ common home-route)})

(setv optional-common
  (+ common #("ask ada about the wood"
              "ask jules about rafis gift"
              "ask jules about the steel key"
              "ask ada about the slip")))

(setv optional-walkthroughs
  {"visit-end" (+ optional-common shed-route)
   "home-end" (+ optional-common home-route)})

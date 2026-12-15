"Kit's paper crossing needs a wider way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ruler (v.fact "ida-vale-pocket-ruler")
      ida (v.fact "ida-vale")
      kit (v.fact "kit-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      road (v.fact "rose-bend")
      east "kit-crossing-east-card"
      west "kit-crossing-west-card"
      water "kit-crossing-water-patch"
      boat "kit-crossing-paper-boat"
      strip "kit-crossing-paper-strip"
      sign "kit-crossing-shop-sign")

(assert (and (= (ruler.one "owner") ida.id)
             (ruler.allowed? "shift" ida.id)
             (ruler.allowed? "lend" ida.id)))
(assert (= (ruler.attribute "base") "wood"))
(assert (and (= (get ida.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (lane.attribute "access") "open")))
(assert (in road.id (lane.targets "joins")))

(setv entry-room lane.id
      anchor-facts #("ida-vale-pocket-ruler" "ida-vale" "kit-vale"
                     "four-wren-lane" "wren-lane" "rose-bend"))

(defn boat-place [w] (at-item w boat))
(defn ruler-place [w] (at-item w ruler.id))
(defn strip-place [w] (at-item w strip))

(defn kit-plan [w]
  (cond
    (in "choose-crossing" w.story)
    "Kit chose a crossing. He wants the boat to reach the other card."
    (in "choose-shop" w.story)
    "Kit chose a shop. He wants the boat to be the shop counter."
    (in "reconsider" w.story)
    "Kit no longer wants to send the boat over the narrow strip as it is. He is ready to hear another plan."
    True
    "Kit wants his paper boat to make a journey between the cards."))

(defn kit-discovery [w]
  (cond
    (in "reconsider" w.story)
    "Kit saw that the boat is wider than the strip. He changed his mind about sending it across unchanged."
    (in "test-width" w.story)
    "The boat reached over both edges of the strip at the test. Kit has not decided what to do about it yet."
    (in "boat-falls" w.story)
    "Kit saw the boat slide off the card into the patch he calls water."
    True
    "Kit has not tested his crossing yet."))

(defn ida-measure [w]
  (if (in "bring-ruler" w.story)
    "Ida compared the gap with her pocket ruler. The ruler reached from one card to the other, but the strip still needs its width checked."
    "Ida has not yet brought her pocket ruler out for the game."))

(defn sign-place [w] (at-item w sign))

(setv story-type
  (connected-story
    "Kit and the Paper Crossing"
    lane.id
    "A paper boat tips at the edge of a card on Wren Lane. ‘Don't let it sail yet!’ Kit calls, but his hand is already close to the stern. A second card lies across a patch of paving. Ida watches from beside him, her smile quick and her hands empty. Kit wants a journey; the boat looks ready for a shorter one than he planned."
    "Help Kit discover what his paper boat needs, then make either a crossing or a shop."
    {"crossing-end" #("boat-across" "The boat waits on the far card, and Kit has a crossing to play with.")
     "shop-end" #("boat-shop" "The boat stands on its paper shop mat, with Kit's sign beside it.")}
    #(
      (Beat "invite-journey" "invite-journey" kit.id
        "You crouch beside Kit's cards. ‘This is the first bank,’ he says, touching the card under the boat. ‘That one is the far bank. The stones between are water, and the boat has a very important place to get to.’ Ida asks what it carries. Kit thinks for a moment. ‘A customer. No, a captain. You can be the one who sends it off.’"
        "Kit invited you to send the boat on its journey."
        :pattern "invite ?thing to tell the journey")

      (Beat "boat-falls" "boat-falls" kit.id
        "At Kit's nod, you gently push the paper boat toward the edge. Its nose goes first, then the whole boat slides off the card and lands on the paving between the banks. It makes a small dry rustle, not a splash. ‘Oh,’ Kit says. ‘I thought the paper underneath went farther.’ Ida holds back a laugh, and Kit picks a bit of grit from the boat's side."
        "The boat slid off the first card into the imagined water."
        :after #("invite-journey")
        :reveal #(#(boat water))
        :pattern "nudge the boat with ?thing")

      (Beat "hear-distance" "hear-distance" kit.id
        "Kit points across the patch. ‘A long bridge,’ he says. ‘Then it can go all the way without getting wet.’ Ida looks at the boat and then at the strip of paper on the first card. ‘How long is long?’ she asks. Kit holds his hands apart, changes the distance, and grins. ‘Long enough. I haven't worked out how to tell yet.’"
        "Kit proposed a bridge but had not compared it with the gap."
        :after #("boat-falls")
        :pattern "hear the distance from ?thing")

      (Beat "bring-ruler" "bring-ruler" ida.id
        "Ida goes home and returns with her small wooden pocket ruler. She keeps it in her hand and sets it beside the gap for a moment, without giving it to anyone. It reaches between the cards. ‘The strip looks long enough too,’ she says quietly. ‘Length is one question. Your boat may have another.’ Kit leans close to see what she means."
        "Ida brought her ruler and compared its length with the gap."
        :after #("hear-distance")
        :reveal #(#(ruler.id ida.id))
        :pattern "ask ?thing to bring her ruler")

      (Beat "test-width" "test-width" kit.id
        "You lift the boat from the paving and set it across the paper strip for a test. Its sides reach over both edges. Kit peers underneath; there is paper below the middle, but much of the boat has nothing beneath it. You return the boat to the patch. ‘It looked wide from here,’ he says. Ida keeps the ruler in her hand while he looks again."
        "The boat hung over the strip in the width test."
        :after #("bring-ruler")
        :reveal #(#(boat water))
        :pattern "test the strip with ?thing")

      (Beat "reconsider" "reconsider" kit.id
        "You show Kit the space beneath the boat with your fingers. He makes the boat shape with his hands, then holds them over the narrow strip. ‘I only looked from the end,’ he says. ‘It looked like a road that way.’ He shakes his head. ‘I don't want to send it over that paper as it is. It would tip before the captain got anywhere.’"
        "Kit changed his mind after seeing the strip was too narrow."
        :after #("test-width")
        :pattern "show the gap to ?thing")

      (Beat "offer-plans" "offer-plans" kit.id
        "You suggest opening the folded strip wider for a crossing, or using it as a mat for a little boat shop. Kit considers both. ‘A crossing gets my captain to the far bank,’ he says. ‘A shop lets the customers come to the boat.’ Ida gives him time to think. Kit asks you to choose which game to make; neither piece of paper moves yet."
        "Kit asked you to choose between a crossing and a shop."
        :after #("reconsider")
        :pattern "offer two plans to ?thing")

      (Beat "choose-crossing" "choose-crossing" kit.id
        "‘Let's make the crossing,’ you say. Kit's face lights up. ‘Then I'm the captain and you're in charge of the road.’ He points from the first card to the far one, not touching either. Ida says the fold in the strip can be opened to make a wider surface. Kit waits for you to do it; the strip is still on the first card."
        "You chose the crossing; the strip has not moved."
        :after #("offer-plans") :group "paper-plan"
        :pattern "choose the crossing with ?thing")

      (Beat "spread-crossing" "spread-crossing" kit.id
        "You lift the strip from the first card, open its fold, and spread it across the imagined water. Each end reaches a card. The middle is wider now, with a crease down it where the paper was folded. Kit lowers his head to look along the new road. ‘The captain can see the far bank,’ he says. The boat is still on the paving beside it."
        "You opened the strip and laid it across the gap."
        :after #("choose-crossing")
        :reveal #(#(strip "here"))
        :pattern "spread the crossing with ?thing")

      (Beat "board-crossing" "board-crossing" kit.id
        "You lift the boat from the patch and set it on the near end of the open strip. This time its bottom has paper beneath it from side to side. Kit holds one hand beside it, ready but not touching. ‘All aboard,’ he says in a deep voice. Ida gives a little cough that sounds like a boat horn. The boat stays where you placed it."
        "You placed the boat on the widened crossing."
        :after #("spread-crossing")
        :reveal #(#(boat strip))
        :pattern "board the crossing with ?thing")

      (Beat "send-across" "send-across" kit.id
        "You ease the boat along the strip while Kit watches the far end. The crease catches its bottom for an instant; he suggests turning the nose a little, and it slides free. At the other end you lift it onto the far card. Kit gives a quiet shout. The open paper remains across the patch, and the first card is clear."
        "You moved the boat across to the far card."
        :after #("board-crossing")
        :reveal #(#(boat west))
        :pattern "send the captain across with ?thing")

      (Beat "crossing-end" "finish-crossing" kit.id
        "Kit gives a bow to the boat. ‘The captain has arrived. Now the captain needs somewhere to sleep.’ He begins to fold his hands into a roof, then stops and asks Ida if a paper roof can have a window. ‘It can have two,’ she says. The boat stays on the far card while the two of them plan the next part of the journey."
        "Kit began to imagine a place for the captain on the far bank."
        :after #("send-across")
        :pattern "welcome the captain with ?thing")

      (Beat "choose-shop" "choose-shop" kit.id
        "‘Let's make the shop,’ you say. Kit considers his boat, then nods. ‘A boat shop can sell trips. The customer tells me where to go, and I tell them a story.’ Ida asks what the sign will say. Kit has a small sign ready in his hand, but the paper strip is still on the first card and the boat is still on the paving."
        "You chose the shop; the papers have not moved."
        :after #("offer-plans") :group "paper-plan"
        :pattern "choose the shop with ?thing")

      (Beat "spread-shop" "spread-shop" kit.id
        "You take the folded strip from the first card and open it on the patch of paving. Its broad side makes a mat, with the old crease running through the middle. ‘That's the shop floor,’ Kit says. He walks two fingers toward it as if they were a customer. The boat remains beside the mat, and the sign is still in his hand."
        "You opened the strip on the patch as a shop mat."
        :after #("choose-shop")
        :reveal #(#(strip water))
        :pattern "spread the shop mat with ?thing")

      (Beat "stock-shop" "stock-shop" kit.id
        "You lift the paper boat onto the open mat. Kit brings his face close to the little counter and speaks in a customer's voice. ‘I'd like a journey to the far bank, please.’ Then he answers himself as the shopkeeper: ‘Of course. Would you like a window?’ Ida laughs. The boat sits in the middle of the mat instead of traveling across the gap."
        "You placed the boat on the shop mat."
        :after #("spread-shop")
        :reveal #(#(boat strip))
        :pattern "stock the boat shop with ?thing")

      (Beat "set-sign" "set-sign" kit.id
        "Kit gives you his small paper sign. You set it on the mat beside the boat, where both the customer and shopkeeper can see it. ‘It says trips,’ he explains, although the letters are not all easy to read. Ida sounds them out with him, and he points to the one he likes best. His finger leaves the sign where you placed it."
        "You placed Kit's sign beside the boat."
        :after #("stock-shop")
        :reveal #(#(sign strip))
        :pattern "set the shop sign with ?thing")

      (Beat "shop-end" "finish-shop" kit.id
        "Kit takes his place as shopkeeper, with his hands on either side of the mat. ‘One journey,’ Ida says, offering an imaginary coin. ‘A long one, please, with a window.’ Kit accepts the coin and begins to tell her about the far bank. The boat and sign stay on the mat while his customer listens to the first part."
        "Kit opened his journey shop for Ida."
        :after #("set-sign")
        :pattern "open the journey shop with ?thing")

      (Beat "wood-detail" "ask-about-wood" ida.id
        "Ida turns the little ruler in her hand. Its wood is brown, with gray at the edge, and its surface gives a soft rather than a bright shine. ‘It fits in my pocket,’ she says. ‘I brought it to compare the gap, not to become part of the game.’ She smiles at Kit. ‘Paper can do the rest of that work.’"
        "Ida described her wooden pocket ruler."
        :after #("bring-ruler")
        :pattern "ask ?thing about the wood")

      (Beat "captain-detail" "hear-about-captain" kit.id
        "‘The captain doesn't have a name yet,’ Kit says. He tries two names under his breath and laughs at the second. ‘Maybe the customer can choose one. Or maybe the captain will tell us after a while.’ Ida asks if the captain likes apples. ‘Very much,’ Kit says at once. ‘But only the imaginary kind, because paper doesn't eat real ones.’"
        "Kit imagined a captain who likes imaginary apples."
        :after #("reconsider")
        :pattern "hear about the captain from ?thing")

      (Beat "fold-detail" "trace-the-fold" kit.id
        "Kit makes a narrow line with the edges of his hands, then opens them to make a wider one. ‘That was my mistake,’ he says. ‘I looked along the strip and thought about getting to the other end. I didn't look across it.’ He makes a boat shape with his fingers. ‘Now I can see why the sides need room too.’"
        "Kit showed the difference between length and width with his hands."
        :after #("reconsider")
        :pattern "trace the fold with ?thing")

      (Beat "gap-detail" "remember-the-gap" ida.id
        "Ida holds the ruler against her palm. ‘When I compared the gap, this reached both cards,’ she says. ‘That told us something about length, but not whether Kit's boat would fit across the paper.’ She tilts her head toward him. ‘Your test told us that.’ Kit gives her a quick smile. ‘And the boat didn't have to stay in the water.’"
        "Ida distinguished her length comparison from the boat's width test."
        :after #("reconsider")
        :pattern "remember the gap with ?thing")
    )
    :rooms [lane.id road.id home.id]
    :closed [home.id]
    :cast {ida.id lane.id kit.id lane.id}
    :props {ruler.id home.id
            east lane.id west lane.id water lane.id
            boat east strip east sign kit.id}
    :local {east (Entity "feature" "the first card" #("first card" "near bank")
                   "A card on the paving, used as the first bank in Kit's game.")
            west (Entity "feature" "the far card" #("far card" "far bank")
                   "A card on the paving, used as the far bank in Kit's game.")
            water (Entity "feature" "the water patch" #("water patch" "water")
                    "A patch of dry paving that Kit calls water.")
            boat (Entity "feature" "the paper boat" #("boat" "paper boat")
                   "A small folded paper boat with a pointed nose.")
            strip (Entity "feature" "the paper strip" #("strip" "paper strip")
                    "A piece of paper with a lengthwise fold.")
            sign (Entity "feature" "the shop sign" #("sign" "shop sign")
                   "A small paper sign with letters on it.")}
    :fixtures [ruler.id east west water boat strip sign]
    :open-holders {east "on" west "on" water "on" strip "on"}
    :aliases {ida.id #("ida") kit.id #("kit") ruler.id #("ruler" "pocket ruler")}
    :answers {"where is the boat" boat-place
              "where is idas ruler" ruler-place
              "where is the strip" strip-place
              "where is the sign" sign-place
              "what does kit want" kit-plan
              "what did kit discover" kit-discovery
              "what did ida measure" ida-measure}
    :village v))

(setv common
  #("invite kit to tell the journey"
    "nudge the boat with kit"
    "hear the distance from kit"
    "ask ida to bring her ruler"
    "test the strip with kit"
    "show the gap to kit"
    "offer two plans to kit"))

(setv walkthroughs
  {"crossing-end"
   (+ common #("choose the crossing with kit"
               "spread the crossing with kit"
               "board the crossing with kit"
               "send the captain across with kit"
               "welcome the captain with kit"))
   "shop-end"
   (+ common #("choose the shop with kit"
               "spread the shop mat with kit"
               "stock the boat shop with kit"
               "set the shop sign with kit"
               "open the journey shop with kit"))})

(setv optional-walkthroughs
  {"crossing-end"
   (+ common #("ask ida about the wood"
               "hear about the captain from kit"
               "trace the fold with kit"
               "remember the gap with ida"
               "go to rose bend"
               "go to wren lane"
               "choose the crossing with kit"
               "spread the crossing with kit"
               "board the crossing with kit"
               "send the captain across with kit"
               "welcome the captain with kit"))
   "shop-end"
   (+ common #("choose the shop with kit"
               "spread the shop mat with kit"
               "stock the boat shop with kit"
               "ask ida about the wood"
               "hear about the captain from kit"
               "trace the fold with kit"
               "remember the gap with ida"
               "set the shop sign with kit"
               "open the journey shop with kit"))})

"An oval tin and a paper of seeds on Nettle End."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "mika-north-pocket-tin")
      mika (v.fact "mika-north")
      jay (v.fact "jay-north")
      zaki (v.fact "zaki-ames")
      home (v.fact "coppermead-27-nettle-end")
      street (v.fact "nettle-end")
      paper "tin-seed-paper"
      tray "tin-seed-tray"
      patch "tin-seed-patch")

(assert (and (= (tin.one "owner") mika.id)
             (= (tin.one "kept-at") home.id)))
(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")
             (tin.allowed? "lend" mika.id)
             (tin.allowed? "shift" mika.id)))
(assert (and (= (get mika.fields "pronouns") "they")
             (= (get jay.fields "pronouns") "they")
             (= (get zaki.fields "pronouns") "he")))
(assert (and (in zaki.id (mika.targets "neighbor"))
             (in jay.id (mika.targets "child"))
             (= (get home.fields "access") "family")))
(assert (and (= (street.attribute "access") "open")
             (in "pond-walk" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("mika-north-pocket-tin" "mika-north" "jay-north"
                     "zaki-ames" "coppermead-27-nettle-end" "nettle-end"))

(defn paper-place [w]
  (at-item w paper))

(defn tin-place [w]
  (at-item w tin.id))

(defn tin-contents [w]
  (if (= (.get w.positions paper) tin.id)
    "The seed paper is in Mika's tin."
    "The seed paper is not in Mika's tin."))

(defn promise-state [w]
  (cond
    (in "release-promise" w.story)
      "Jay has seen inside. Mika's promise no longer holds up a loan."
    (in "remember-promise" w.story)
      "Mika promised Jay a look inside before offering the tin to anyone."
    True
      "Mika has not yet told you about a promise about the tin."))

(defn seed-plan [w]
  (cond
    (in "pack-paper" w.story)
      "Zaki has the seed paper in the borrowed tin."
    (in "lend-tin" w.story)
      "Zaki has the tin; the paper has not yet been packed in it."
    (in "weight-paper" w.story)
      "Mika's tin holds the paper on the tray while Zaki goes for another container."
    (in "choose-weight" w.story)
      "Zaki plans to leave the paper under the tin; Mika has not weighted it yet."
    (in "choose-loan" w.story)
      "Zaki plans to borrow the tin; Mika has not handed it to him yet."
    (in "compare" w.story)
      "Zaki can leave the paper weighted here or borrow the tin to carry it."
    True
      "Zaki wants to keep his seeds together until he can carry them."))

(defn wind-memory [w]
  (if (in "slip" w.story)
    "Zaki set the paper down; a puff of air turned it onto the paving."
    "The paper has not yet been set down."))

(setv story-type
  (connected-story
    "Mika's Tin and the Runaway Seeds"
    street.id
    "A paper jumps in Zaki's hand as he comes along Nettle End. A few small seeds press against its fold. ‘Oh, don't start now,’ he says, catching the edge with his thumb. Mika and Jay are beside him, and a shallow tray rests on the paving. Zaki needs a way to keep the seeds together; Mika has their pocket tin with them."
    "Help Zaki settle his seeds, with Mika and Jay's agreement about the tin."
    {"weight-end" #("seeds-waiting" "The seed paper waits under Mika's tin on the tray.")
     "loan-end" #("seeds-carried" "Zaki holds the borrowed tin with his seed paper inside.")}
    #((Beat "hear-zaki" "hear-zaki" zaki.id
       "Zaki keeps his thumb on the fold. ‘These are for a patch at home. I wrote the name on the paper, but I can't carry it open and keep the seeds in it.’ He points to the shallow tray at his feet. Jay bends for a better look; Mika watches the loose corner lift and settle."
       "Zaki explained why the seed paper needs support."
       :pattern "hear ?thing out")
      (Beat "slip" "slip" zaki.id
       "‘The tray will hold it,’ Zaki says. He sets the paper down before anyone can catch the other edge. A little puff of air turns it over the rim and onto the clear paving. The fold stays shut, but the tiny rattle inside makes him stop. ‘I thought the sides were high enough,’ he says. ‘They aren't.’"
       "Zaki's first try sent the seed paper onto the paving."
       :after #("hear-zaki")
       :reveal #(#(paper patch))
       :pattern "watch ?thing set the paper")
      (Beat "recover-paper" "recover-paper" jay.id
       "You lift the folded paper by its two ends while Jay holds the tray still. Together you set it in the middle, away from the rim. Jay catches a glimpse of the name written on the outside. The paper no longer rattles, but one corner rises again. Zaki keeps a hand close without pressing down on the seeds."
       "You and Jay moved the seed paper onto the tray."
       :after #("slip")
       :reveal #(#(paper tray))
       :pattern "lift the paper with ?thing")
      (Beat "remember-promise" "remember-promise" jay.id
       "Jay looks at Mika's deep pocket. ‘Your tin might fit it. But you promised I'd see inside before you offered it to anyone.’ Mika nods. ‘I did. I nearly forgot.’ Zaki draws his hand back from the tray and waits. Jay isn't asking to own the tin; they want Mika to keep that small promise first."
       "Jay helped Mika remember their promise to show the tin before offering it."
       :after #("recover-paper")
       :pattern "listen to ?thing remember")
      (Beat "show-tin" "show-tin" mika.id
       "Mika takes their cream tin from their pocket and sets it on the tray beside the paper. Its round edge makes a soft sound against the tray. They open it for Jay: there is nothing inside. ‘I brought it out from the shelf this morning,’ Mika says. ‘I thought I might need somewhere for a small thing.’"
       "Mika set their empty tin on the tray and opened it."
       :after #("remember-promise")
       :reveal #(#(tin.id tray))
       :pattern "invite ?thing to show the tin")
      (Beat "release-promise" "release-promise" jay.id
       "Jay peers into the plain tin, then smiles at Mika. ‘That's all I wanted to see. You can offer it now.’ They touch the tray beside it, not the tin. Mika closes the tin for the moment and keeps their hand near it. Zaki looks less worried, though he still hasn't decided how he wants to use it."
       "Jay saw inside and released Mika from the promise."
       :after #("show-tin")
       :pattern "ask ?thing about the promise now")
      (Beat "compare" "compare" zaki.id
       "Zaki points first to the folded paper, then to the tin. ‘It could hold the paper down while I fetch something to carry it in. Or, if Mika agrees to lend it, I could put the paper inside and carry it now.’ Jay likes being able to see the writing. Mika says either way they want their tin back afterward."
       "Zaki considered a weight and a loan."
       :after #("release-promise")
       :pattern "weigh the choices with ?thing")

      (Beat "choose-weight" "choose-weight" zaki.id
       "‘I'll fetch another container,’ Zaki decides. ‘The paper can wait here if Mika puts the tin on it.’ Jay offers to stay beside the tray and keep an eye on the writing. Mika agrees to use the tin as a weight, not to give it away. Nobody moves the paper or the tin while they settle on the plan."
       "Zaki chose to leave the paper under Mika's tin."
       :after #("compare") :group "seed-choice"
       :pattern "choose the waiting plan with ?thing")
      (Beat "weight-paper" "weight-paper" mika.id
       "Mika places the closed tin across the folded edge of the paper. Its flat side holds the fold against the tray without crushing the seeds in the middle. A corner still lifts, but the paper stays where it is. Zaki gives a short laugh. ‘A weight! I was only thinking of putting things inside it.’"
       "Mika weighted the seed paper with their tin."
       :after #("choose-weight")
       :reveal #(#(tin.id paper))
       :pattern "ask ?thing to weight the paper")
      (Beat "read-weight" "read-weight" jay.id
       "Jay points to the bit of writing left clear beside the tin. ‘I can still read the name from here.’ Zaki checks the letters with them and is glad he won't have to guess which seeds he saved. Mika leaves the tin where they placed it. The tray has room for Jay to watch without touching the paper."
       "Jay and Zaki read the name beside the tin."
       :after #("weight-paper")
       :pattern "read the clear edge with ?thing")
      (Beat "weight-end" "weight-end" zaki.id
       "Zaki starts off to find another container, then turns back. ‘Jay, will you stay until I return?’ Jay says yes and settles beside the tray. Mika stays too, their tin still across the fold. Zaki has a little time to fetch what he needs, and the paper is visible to the two people watching it."
       "Jay and Mika will watch the weighted paper for Zaki."
       :after #("read-weight")
       :pattern "send ?thing for a container")

      (Beat "choose-loan" "choose-loan" zaki.id
       "‘I'd rather carry the seeds now,’ Zaki says. He asks whether Mika will lend him the tin for the short trip home. Mika agrees, and Jay asks him to keep the folded paper with its name. Zaki says he will. The tin and paper are still beside each other on the tray; the loan has not yet changed hands."
       "Zaki chose to borrow the tin for the seed paper."
       :after #("compare") :group "seed-choice"
       :pattern "choose the carrying plan with ?thing")
      (Beat "lend-tin" "lend-tin" mika.id
       "Mika lifts their tin from the tray and hands it to Zaki. ‘Please bring it back when the seeds are out,’ they say. He agrees and opens the lid in his hand. Jay can see that the seed paper is still on the tray; Zaki hasn't put it inside yet. Mika lets him hold the tin himself."
       "Mika lent the tin to Zaki."
       :after #("choose-loan")
       :reveal #(#(tin.id zaki.id))
       :pattern "ask ?thing to lend the tin")
      (Beat "pack-paper" "pack-paper" zaki.id
       "Zaki lifts the folded paper carefully and lowers it into the oval tin. It fits without another fold. He closes the lid, keeping the paper and its name together inside. ‘That'll do,’ he says, holding the tin level. Jay looks at the clear tray and asks him to remember the name when he opens it again."
       "Zaki packed the seed paper in Mika's tin."
       :after #("lend-tin")
       :reveal #(#(paper tin.id))
       :pattern "ask ?thing to pack the seeds")
      (Beat "loan-end" "loan-end" zaki.id
       "Zaki holds the closed tin ready for his walk home. ‘I'll bring it back to you, Mika, once I've taken the paper out.’ Mika nods, and Jay waves at the little cream box in his hand. The tray is clear. Zaki can carry the seeds without holding the paper shut between his fingers."
       "Zaki will carry the paper home and return Mika's tin."
       :after #("pack-paper")
       :pattern "wish ?thing a good walk")

      (Beat "seed-detail" "seed-detail" zaki.id
       "‘I kept the name with the seeds because I know what I'm like,’ Zaki says. ‘Give me two papers and I'll be sure I remember which is which. Then I'll be wrong.’ He grins at Jay. He wants the folded paper to stay with its contents until he can deal with them at home."
       "Zaki explained why the written name matters."
       :after #("hear-zaki")
       :pattern "ask ?thing about the seed name")
      (Beat "promise-detail" "promise-detail" jay.id
       "Jay says, ‘I asked to see inside before Mika offered the tin to someone. I didn't ask them to save it for me.’ They remember wondering whether something small had been left in it. ‘Mika said yes, and I remembered. That's all.’ Their voice is warm, but they look pleased that Mika listened."
       "Jay explained the promise they remembered."
       :after #("remember-promise")
       :pattern "ask ?thing how the promise began")
      (Beat "writing-detail" "writing-detail" jay.id
       "Jay remembers seeing the writing when you lifted the paper onto the tray. ‘It was along the outside fold, not on a separate bit of paper,’ they say. ‘Zaki made the letters quite big.’ Zaki admits that he did that so he could read them without turning the paper over and putting the seeds at risk."
       "Jay described the writing they saw while things were being recovered."
       :after #("recover-paper")
       :pattern "ask ?thing what they saw written")
      (Beat "tin-detail" "tin-detail" mika.id
       "‘It's my pocket tin,’ Mika says. ‘It's light, and the edge is round, so it sits quite well in my hand.’ They remember keeping it on the shelf at home. ‘I usually keep small things in it. I hadn't thought of using it as a weight until Zaki needed one.’ Jay smiles at that."
       "Mika described their tin and its usual use."
       :after #("show-tin")
       :pattern "ask ?thing about the oval tin")
      (Beat "wind-detail" "wind-detail" zaki.id
       "Zaki rubs his thumb and laughs at himself. ‘I saw the rim and thought that would be enough. I didn't notice how the paper could turn over it.’ He remembers the little rattle when it landed. ‘I'm glad the fold stayed shut. Next time I'll watch the corner, not just the side of the tray.’"
       "Zaki described his mistake with the tray."
       :after #("slip")
       :pattern "ask ?thing about his mistake")
      (Beat "tray-detail" "tray-detail" jay.id
       "Jay points out the shallow rim of the tray. ‘It gives us a place to work, but it isn't a lid,’ they say. They put a finger beside the rim to show how little higher it is than the flat middle. Zaki agrees that he had paid more attention to having a tray than to its shape."
       "Jay pointed out the tray's shallow rim."
       :after #("slip")
       :pattern "ask ?thing about the tray"))

    :rooms [street.id]
    :cast {mika.id street.id jay.id street.id zaki.id street.id}
    :props {tin.id mika.id paper zaki.id tray street.id patch street.id}
    :local {paper (Entity "feature" "the seed paper" #("seed paper" "paper")
                    "A folded paper with a seed name written along its outside edge.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a low rim.")
            patch (Entity "feature" "the clear paving" #("paving" "clear patch")
                    "A clear patch of paving beside the tray.")}
    :fixtures [tin.id paper tray patch]
    :open-holders {tray "on" patch "on" paper "on" tin.id "in"}
    :aliases {mika.id #("mika") jay.id #("jay") zaki.id #("zaki")
              tin.id #("tin" "pocket tin")}
    :answers {"where is the seed paper" paper-place
              "where is mikas tin" tin-place
              "what is in mikas tin" tin-contents
              "what was the promise" promise-state
              "what is the seed plan" seed-plan
              "what did the wind do" wind-memory}
    :village v))

(setv common
  #("hear zaki out"
    "where is the seed paper"
    "watch zaki set the paper"
    "where is the seed paper"
    "lift the paper with jay"
    "where is the seed paper"
    "listen to jay remember"
    "where is mikas tin"
    "invite mika to show the tin"
    "where is mikas tin"
    "ask jay about the promise now"
    "weigh the choices with zaki"))

(setv weight-route
  #("choose the waiting plan with zaki"
    "where is mikas tin"
    "ask mika to weight the paper"
    "where is mikas tin"
    "read the clear edge with jay"
    "send zaki for a container"))

(setv loan-route
  #("choose the carrying plan with zaki"
    "where is mikas tin"
    "ask mika to lend the tin"
    "where is mikas tin"
    "where is the seed paper"
    "ask zaki to pack the seeds"
    "where is the seed paper"
    "what is in mikas tin"
    "wish zaki a good walk"))

(setv walkthroughs
  {"weight-end" (+ common weight-route)
   "loan-end" (+ common loan-route)})

(setv optional-walkthroughs
  {"weight-end"
   (+ common
      #("ask zaki about the seed name"
        "ask jay how the promise began"
        "ask jay what they saw written"
        "ask mika about the oval tin"
        "ask zaki about his mistake"
        "ask jay about the tray"
        "what was the promise"
        "what did the wind do")
      weight-route)
   "loan-end"
   (+ common
      #("ask zaki about the seed name"
        "ask jay how the promise began"
        "ask jay what they saw written"
        "ask mika about the oval tin"
        "ask zaki about his mistake"
        "ask jay about the tray"
        "what is the seed plan")
      loan-route)})

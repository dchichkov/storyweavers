"The Room by the Door, a Birchfield story about making enough space."

(import random sys)
(import collections [Counter])
(import storylisps.adventures.runtime [AdventureSession Beat Entity])
(import storylisps.adventures.sampling [sample-one])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story instance play-connected])

(setv village (Village)
      period "spring-afternoon"
      wiggle (village.fact "birchfield-wiggle")
      bowl (village.fact "birchfield-wiggle-hay-bowl")
      brush (village.fact "birchfield-william-brush")
      william (village.one brush.id "used-with")
      mat (village.fact "birchfield-23-kite-rise-doormat")
      ruler (village.fact "mae-cole-pocket-ruler")
      tin (village.fact "mae-cole-pocket-tin")
      gloves (village.fact "mae-cole-gloves")
      notebook (village.fact "mae-cole-notebook")
      boat (village.fact "erin-cole-toy-boat")
      hat (village.fact "erin-cole-rain-hat")
      mae (village.one ruler.id "owner")
      erin (village.one boat.id "owner")
      edna (village.fact "edna-marsh")
      home (village.one erin.id "home")
      rise (village.one home.id "street")
      edna-home (village.one edna.id "home")
      bench "doorway-bench"
      rug "william-rug"
      pen "wiggle-pen"
      trough "eddy-trough"
      ties "invitation-ties")

(assert (in mae.id (erin.targets "parent")))
(assert (= rise.id (.one edna-home "street")))
(assert (= "low" (home.attribute "step" period)))
(assert (= "high" (edna-home.attribute "step" period)))
(for [[pet equipment species]
      [[william brush "cat"] [wiggle bowl "guinea"]]]
  (assert (= home.id (pet.one "home")))
  (assert (= mae.id (pet.one "owner")))
  (assert (= species (get pet.fields "species")))
  (assert (= pet.id (equipment.one "used-with")))
  (assert (in equipment.id (pet.targets "equipment"))))
(assert (= #(home.id "floor") (village.initial-placement mat.id)))
(assert (not (mat.allowed? "shift" mae.id)))
(for [[object owner purpose]
      [[brush mae "groom"] [bowl mae "feed"] [ruler mae "measure"] [tin mae "keep"]
       [gloves mae "warm"] [notebook mae "record"] [boat erin "float"] [hat erin "wear"]]]
  (setv slot (cond (= purpose "feed") "feeding-mat"
                   (= purpose "record") "desk"
                   (in purpose #("keep" "float")) "shelf"
                   True "hook"))
  (assert (= #(home.id slot) (village.initial-placement object.id)))
  (assert (= owner.id (object.one "owner")))
  (assert (= purpose (get object.fields "use")))
  (assert (object.allowed? "shift" owner.id)))

(defn working-alone [world]
  (cond
    (= (get world.positions boat.id) trough)
      (+ "Yes. " edna.name " is writing at the bench at " home.name " while Erin plays by the step at " edna-home.name ".")
    (= (get world.positions boat.id) bench)
      "No. Edna and Erin are sharing the bench. Erin is reading back the names."
    True "Edna is waiting for a plan. She hasn't started on the invitations."))

(defn ferry-answer [world]
  (setv place (get world.positions boat.id))
  (cond
    (= place bench) (+ "Erin's ferry is on the doorway bench at " home.name ".")
    (= place trough) (+ "Erin's ferry is afloat in the rain trough at " edna-home.name ".")
    True (at-item world boat.id)))

(defn note-answer [world]
  (cond
    (= (get world.positions ties) notebook.id)
      "The ties are in Mae's notebook. Edna set them there while she writes on her own."
    (= (get world.positions ties) tin.id)
      "The ties are in Mae's tin beside the dry harbor. Erin can pass them across one at a time."
    True "The loose ties are still by the doorway. Edna hasn't sorted them yet."))

(setv TheRoomByTheDoor
  (connected-story
    "The Room by the Door" home.id
    (+ "By the time you reach " home.name ", the rain has been stopping and starting long enough to make dark spots "
       "all over the paving. Edna has brought a handful of paper invitations for next month's reading circle. "
       "She promised to write the names herself. At the same bench Erin has made a sign saying BIRCH FERRY, "
       "which so far has been seen by precisely one cat. Mae opens the door as far as her elbow. "
       "“Help us think this through,” she says. “The things they need are on the same bench.”")
    "Help Edna finish the invitations and give Erin somewhere to try the Birch Ferry."
    {"finished-together" #("shared-dry-harbor"
        (+ "The first pencil mark on the little harbor says EAST BANK. Erin spells it out for Edna, "
           "then calls you over to see the boat's name. There is room for both names on the table now."))
     "sailed-next-door" #("quiet-room-and-ferry"
        (+ "At " home.name ", Edna is writing the last name. Up at " edna-home.name
           ", Erin tips the little boat back from the edge of the trough. “I think that counts as coming home,” she says."))}
    #((Beat "heard-edna" "ask-about-invitations" edna.id
        (+ "“Could I have the bit of bench nearest the light?” Edna lays the invitations flat with both hands. "
           "“It's the names I need to get right. I say them to myself first. I don't mind company if we do it together. "
           "Or if you're sending the boat out, you could use the trough in front of my step. I'll stay and do these here.”")
        "Edna asked for space to sound out names and offered her front step as a place to sail the ferry."
        :pattern "ask ?thing about the invitations")
      (Beat "heard-erin" "ask-about-ferry" erin.id
        (+ "“Yesterday there was a puddle right across the mat,” Erin says. “I thought it could be the river. "
           "Mum says people still need to walk through.” She puts the " (boat.attribute "hue" period)
           " bow where you can see the new lettering. “I haven't shown it to anyone who's able to say its name back yet.”")
        "Erin wanted to launch or show her newly named wooden ferry without blocking the doorway."
        :pattern "ask ?thing about the ferry")
      (Beat "cleared-doorway" "make-space" mae.id
        (+ "“Come on, William.” Mae gets his brush off the hook and draws it once down his back. He follows it "
           "to his rug, where she sets the brush down. The hay bowl rattles as Wiggle turns in his pen. "
           "Mae slides it from the front to the inner corner so it's still in reach. Wiggle backs into the tunnel. “All right,” she says. "
           "“Leave the mat flat, please. The point of this is being able to get through.”")
        "Mae shifted William and his brush to the rug and moved Wiggle's hay bowl inside the pen without moving the doormat."
        :after #("heard-edna" "heard-erin") :reveal #(#(william.id rug) #(brush.id rug) #(wiggle.id pen) #(bowl.id pen))
        :pattern "ask ?thing to clear the doorway")
      (Beat "measured-space" "measure-space" mae.id
        (+ "Mae unfolds her " (if (= (ruler.attribute "base" period) "wood") "wooden" (ruler.attribute "base" period))
           " pocket ruler along the bench. “The notebook goes this end, with four fingers to spare on either side. "
           "If you turn the boat sideways along the ruler, I can open the tin for Edna's ties without knocking either of them off. "
           "A basin of water is another thing entirely.”")
        "Mae checked the bench with her pocket ruler and found room for dry play and the notebook."
        :after #("cleared-doorway") :pattern "ask ?thing to measure the bench")
      (Beat "chose-shared" "plan-shared" erin.id
        (+ "“If our harbor is dry, would you show Edna the boat here?” you ask. Erin makes a small noise through "
           "her nose. Then Edna says, “I could read the name of every person who books a passage.” "
           "Erin pulls up the low stool. “You have to say the name of the boat first.” "
           "Edna takes Mae's notebook to rest the invitations on. Mae opens the pocket tin for the loose ties.")
        "Erin and Edna agreed to share the bench and read the names as if the invitations were ferry tickets."
        :after #("measured-space") :reveal #(#(tin.id bench) #(notebook.id edna.id) #(ties tin.id))
        :group "room-plan" :pattern "ask ?thing to make a dry harbor")
      (Beat "finished-together" "share-bench" erin.id
        (+ "Erin turns the boat sideways over the line Mae made with the ruler. There is a little space for the tin. "
           "She passes Edna a tie, then reads the name Edna has just written, very carefully. "
           "Edna runs a finger over the letters on the boat. “Birch Ferry. You can spell that better than I can.”")
        "Erin set the boat on the shared bench and read the invitation names back to Edna."
        :after #("chose-shared") :reveal #(#(boat.id bench))
        :pattern "read the invitations with ?thing")
      (Beat "chose-quiet" "plan-quiet" edna.id
        (+ "“What if you wrote here while we took the ferry up to your step?” you ask Edna. "
           "She looks out at the changing light. “That would be lovely. Tell Erin the trough is on the ground, "
           "below the tall step. It was catching rain all morning.” She opens Mae's notebook to a clean page "
           "and slides the ties under its cover so they won't drift away.")
        "Edna agreed to finish at the bench while Erin and Mae took the boat to Edna's front step."
        :after #("measured-space") :reveal #(#(notebook.id edna.id) #(ties notebook.id))
        :group "room-plan" :pattern "ask ?thing about the quiet plan")
      (Beat "headed-out" "take-ferry-out" erin.id
        (+ "Erin puts on her " (hat.attribute "hue" period)
           " rain hat, taking both hands to get the back over her hair. She lifts the boat by the bow. "
           "Mae pulls on her gloves for the cold wet trough and waits for Erin at the mat. "
           "“We'll be just up the rise,” she tells Edna. She and Erin head for the front step at " edna-home.name ".")
        "Erin and Mae brought the boat and their rain gear to Edna's front step."
        :after #("chose-quiet") :reveal #(#(hat.id erin.id) #(boat.id erin.id) #(gloves.id mae.id)
                                       #(erin.id edna-home.id) #(mae.id edna-home.id))
        :pattern "ask ?thing to take the ferry out")
      (Beat "sailed-next-door" "sail-ferry" erin.id
        (+ "Mae braces the trough with one gloved hand so it doesn't scrape across the stone. "
           "Erin turns the wooden boat round. “Birch Ferry,” she says in the loud voice she uses outside. "
           "You say the name back to her. Then she lowers the boat until it lifts itself out of her hand, "
           "and you follow the red bow to the far end.")
        "Erin launched the ferry in the rain trough at Edna's front step while Edna kept the bench to herself."
        :after #("headed-out") :reveal #(#(boat.id trough))
        :pattern "sail the ferry with ?thing"))
    :rooms [home.id rise.id edna-home.id]
    :cast {mae.id home.id erin.id home.id edna.id home.id}
    :props {wiggle.id home.id william.id home.id bowl.id None brush.id None mat.id None
            ruler.id None tin.id None gloves.id None notebook.id None boat.id None hat.id None
            bench home.id rug home.id pen home.id trough edna-home.id ties home.id}
    :local {bench (Entity "feature" "the doorway bench" #("bench")
                    "A wide bench with a little table beside it. The low front step still catches the light.")
            rug (Entity "feature" "William's rug" #("rug") "A square of worn felt away from the doorway.")
            pen (Entity "feature" "Wiggle's pen" #("pen") "Wiggle can reach the inner corner easily from the tunnel.")
            trough (Entity "feature" "the rain trough" #("trough") "A shallow trough at paving level under the tall step.")
            ties (Entity "feature" "the invitation ties" #("ties") "Six lengths of thread, ready to go round folded invitations.")}
    :details {home.id (+ "At " home.name " the door opens over a flat "
                        (mat.attribute "base" period)
                        " mat. The bench catches the light from the door. From the guinea pig pen comes a small squeak.")
              rise.id "Rain stipples the rise. Carefully wiped shoes don't stay clean for long here."
              edna-home.id (+ "At " edna-home.name
                              " the step is high and the trough sits safely down at paving level. Drops ring against it.")
              mae.id "Mae keeps looking at the narrowest bit of the doorway. Her hands are still damp from wiping the bench."
              erin.id "Erin has a paint mark on one thumb and has started to rub at it with the other."
              edna.id "Edna is holding her pencil somewhere between ready and unsure."
              mat.id "The door catches the very edge of the mat. There's a gap to walk through without moving it."
              wiggle.id "Wiggle is a guinea pig that pauses at the opening of its tunnel to listen."
              bowl.id "The hay bowl stands near the front of Wiggle's pen."
              brush.id "Mae's brush for William hangs by the door. There is still a little fur between the bristles."
              ruler.id "Mae's little wooden rule opens along a hinge in the middle."
              notebook.id "Mae uses the pocket notebook to make lists. It is stiff enough to support an invitation."
              tin.id "The shallow pocket tin is large enough to stop the loose ties rolling off the bench."
              gloves.id "Mae's wool gloves are just right for holding the cold side of the trough steady."
              boat.id (+ "Erin painted the bow " (boat.attribute "hue" period) ". The ferry's new name is just about dry.")
              hat.id (+ "The " (hat.attribute "hue" period) " rain hat has a short brim that always folds up at the back.")}
    :aliases {mae.id #("mae") erin.id #("erin") edna.id #("edna")
              bowl.id #("hay bowl") brush.id #("brush") boat.id #("boat" "toy boat" "ferry")
              notebook.id #("notebook") hat.id #("rain hat")}
    :fixtures [mat.id brush.id bowl.id ruler.id tin.id gloves.id notebook.id boat.id hat.id]
    :answers {"where is the ferry" ferry-answer
              "where is the rain hat" (fn [world] (at-item world hat.id))
              "where is the hay bowl" (fn [world]
                (if (= (get world.positions bowl.id) pen) "The hay bowl is in the inner corner of Wiggle's pen."
                  (at-item world bowl.id)))
              "who has the notebook" (fn [world] (at-item world notebook.id))
              "is edna working alone" working-alone
              "where are the invitation ties" note-answer}
    :village village))

(defn verify-route [ending]
  (setv session (AdventureSession (instance TheRoomByTheDoor)))
  (defn turn [command expected]
    (setv reply (session.turn command))
    (assert (in expected reply) #(command expected reply))
    (print (+ "> " command "\n" reply "\n")))
  (print (+ "## " (if (= ending "shared-dry-harbor") "A harbor on the bench" "A quiet bench and a real launch")
            "\n\n" (session.look) "\n"))
  (turn "Where is the ferry?" home.name)
  (turn "Is Edna working alone?" "waiting for a plan")
  (turn "Take the toy boat." "belongs where it is")
  (turn "Examine Wiggle." "guinea pig")
  (turn "Ask Edna about the invitations." "say them to myself")
  (turn "Ask Erin about the ferry." "able to say its name back")
  (turn "Ask Mae to measure the bench." "something to discover")
  (turn "Ask Mae to clear the doorway." "Leave the mat flat")
  (turn "Where is the hay bowl?" "Wiggle's pen")
  (assert (= (get session.world.positions brush.id) rug))
  (assert (= (get session.world.positions wiggle.id) pen))
  (assert (= (get session.world.positions mat.id) home.id))
  (turn "Ask Mae to measure the bench." "four fingers to spare")
  (if (= ending "shared-dry-harbor")
    (do
      (turn "Ask Erin to make a dry harbor." "name of the boat first")
      (turn "Ask Edna about the quiet plan." "already made your choice")
      (turn "Where are the invitation ties?" "tin beside the dry harbor")
      (turn "Read the invitations with Erin." "very carefully")
      (turn "Where is the ferry?" "doorway bench")
      (turn "Is Edna working alone?" "sharing the bench")
      (turn "Who has the notebook?" edna.name)
      (assert (= (get session.world.positions erin.id) home.id))
      (assert (= (get session.world.positions boat.id) bench))
      (assert (= (get session.world.positions hat.id) home.id))
      (assert (= (get session.world.positions ties) tin.id)))
    (do
      (turn "Ask Edna about the quiet plan." "below the tall step")
      (turn "Where are the invitation ties?" "in Mae's notebook")
      (turn "Ask Erin to take the ferry out." edna-home.name)
      (turn "Where is the rain hat?" erin.name)
      (turn "Go to Kite Rise." "Rain stipples")
      (turn (+ "Go to " edna-home.name ".") "step is high")
      (turn "Sail the ferry with Erin." "lifts itself out of her hand")
      (turn "Where is the ferry?" "rain trough")
      (turn "Is Edna working alone?" "Yes.")
      (assert (= (get session.world.positions mae.id) edna-home.id))
      (assert (= (get session.world.positions edna.id) home.id))
      (assert (= (get session.world.positions boat.id) trough))
      (assert (= (get session.world.positions hat.id) erin.id))
      (assert (= (get session.world.positions ties) notebook.id))))
  (assert (= session.world.ending ending)))

(defn verify-sampler []
  (setv endings (Counter (gfor seed (range 48)
                          (get (sample-one TheRoomByTheDoor (random.Random seed) None "story") "ending"))))
  (assert (= (set endings) #{"shared-dry-harbor" "quiet-room-and-ferry"}))
  (assert (= (sum (.values endings)) 48))
  (print (dict endings)))

(when (= __name__ "__main__")
  (match (cut sys.argv 1 None)
    ["--play"] (play-connected TheRoomByTheDoor)
    ["--check-sampler"] (verify-sampler)
    _ (do (verify-route "shared-dry-harbor") (verify-route "quiet-room-and-ferry"))))

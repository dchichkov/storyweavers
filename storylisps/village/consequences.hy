"Explicit actions at a source or meeting, and decisions conditional on committed actions."
(import hy re)
(import hy.models [Expression Symbol])
(import collections [namedtuple])
(import functools [cache])
(import pathlib [Path])
(import .worlds.index [entries])
(import .memory-rules [strings])
(import storylisps.adventures.runtime [Event normalize-adventure])

(setv directory (/ (. (Path __file__) parent) "consequences")
      Rule (namedtuple "Rule" "kind source target actor via receiver place cases")
      Case (namedtuple "Case" "goal choice action pending payoff result")
      commands {"promise" "Accept the promise." "place" "Leave the mark." "report" "Pass on the news."}
      withdrawals {"promise" "Release the promise." "place" "Clear the mark." "report" "Withdraw the report."}
      questions {"promise" "What did I promise here?" "place" "What was marked here?"
                 "report" "Who told the story here?"})

(defn read-rule [text]
  (when (> (len text) 16000) (raise (ValueError "Oversized consequence.")))
  (setv [form] (list (hy.read-many text)))
  (when (not (and (isinstance form Expression) (>= (len form) 6)
                  (isinstance (get form 0) Symbol) (in (str (get form 0)) commands)))
    (raise (ValueError "Expected a promise, place or report.")))
  (setv kind (str (get form 0)) split (if (= kind "report") 6 4)
        [source target anchor #* rest] (strings (cut form 1 split))
        via (when rest (get rest 0)) receiver (when rest (get rest 1))
        actor (when (!= kind "place") anchor) place (when (= kind "place") anchor)
        cases {})
  (when (or (= source target) (not-in source entries) (not-in target entries)
            (and via (or (not-in via entries) (in via [source target]) (= actor receiver)))
            (and place (not (= place (. (get entries source) room) (. (get entries target) room)))))
    (raise (ValueError "Invalid endpoints or public entrance.")))
  (for [branch (cut form split None)]
    (when (not (and (isinstance branch Expression) (= (len branch) 8) (= (get branch 0) 'after)))
      (raise (ValueError "Expected (after source-key target-key choice action pending payoff result).")))
    (setv [key #* values] (strings (cut branch 1 None)))
    (when (in key cases) (raise (ValueError "Duplicate earlier outcome.")))
    (setv (get cases key) (Case #* values)))
  (when (< (len (set (gfor case (.values cases) case.goal))) 2)
    (raise (ValueError "Choose at least two distinct later outcomes.")))
  (Rule kind source target actor via receiver place cases))

(defn [cache] published []
  (setv rules {} sites #{})
  (for [f (sorted (.glob directory "*.hy"))]
    (setv r (read-rule (.read-text f)) key #(r.kind (or r.via r.source)))
    (when (or (in r.target rules) (in key sites) (!= f.stem (.replace r.target "-" "_")))
      (raise (ValueError (+ "Duplicate or mismatched consequence " f.name))))
    (.add sites key)
    (setv (get rules r.target) r))
  rules)

(defn [cache] sites []
  (setv result {})
  (for [r (.values (published))]
    (.append (.setdefault result (or r.via r.source) []) r))
  result)

(defn local [game]
  (gfor rule (.get (sites) game.active [])
        :if (or (is game.selection None) (and (in rule.target game.selection)
                    (in rule.source game.selection))) rule))

(defn ticket [game rule] (.get (get game.state "consequences") rule.target))

(defn evidence [game rule]
  "Check the actual finished room. An earlier observation does not itself create an obligation."
  (setv w (game.world) old (ticket game rule))
  (when (or (not w.ending) (!= game.active (or rule.via rule.source))
            (and rule.place (!= w.location rule.place))
            (and rule.actor (not (w.here? rule.actor)))
            (and rule.receiver (not (w.here? rule.receiver))))
    (return None))
  (if rule.via
    (do
      (setv prior (.get (get game.state "visits") rule.source))
      (when (or (not prior) (not-in rule.actor (get prior "present"))) (return None))
      (setv key (get prior "resolution") n (get prior "chapter")))
    (setv key w.resolution n game.chapter))
  (when (and (in key rule.cases) (or (not old) (> n (get old "origin")))
             (not (and (= rule.kind "promise") old (= (get old "status") "open"))))
    #(key n)))

(defn event [game session rule action text data]
  (setv trial (session.world.fork) tag (+ rule.kind "-" action))
  (trial.note tag text)
  (+= trial.history #((Event tag None None trial.location text)))
  (session.commit trial None [])
  (setv (get game.state "consequences" rule.target) data)
  (.append game.changes tag)
  text)

(defn act [game session rule]
  (when (not (setx proof (evidence game rule))) (return "That opportunity is not open here."))
  (setv [key n] proof case (get rule.cases key))
  (event game session rule "open" case.action
    {"origin" n "key" key "opened" game.chapter "status" "open"}))

(defn withdraw [game session rule]
  (setv old (ticket game rule) w session.world)
  (when (or (not old) (!= (get old "status") "open")
            (and rule.place (!= w.location rule.place))
            (and rule.actor (not (w.here? rule.actor)))
            (and rule.receiver (not (w.here? rule.receiver))))
    (return "There is nothing to take back here."))
  (event game session rule "withdrawn"
    (get {"place" "You clear the mark." "promise" "You both agree to let the promise go."
          "report" "The two agree to set the report aside."} rule.kind)
    (| old {"status" "withdrawn"})))

(defn [cache] allowed-commands []
  (| #{"decline the promise" "defer the promise"}
    (set (gfor table [questions commands withdrawals] action (.values table) (normalize-adventure action)))))

(defn question-for [rule]
  "Disambiguate a story that receives one promise and offers another."
  (.replace (get questions rule.kind) " here?" (+ " for " (. (get entries rule.target) title) "?")))

(defn result-answer [rule case]
  "A consequence alone may not say who passed the news on."
  (if (and rule.via (not (all (gfor person [rule.actor rule.receiver]
             (in (get (.split person "-") 0) (re.findall "[a-z]+" (.lower case.result)))))))
    (+ case.pending " " case.result)
    case.result))

(defn answer [game session command]
  (when (and (not-in command (allowed-commands))
             (not (.startswith command #("what did i promise for " "what was marked for " "who told the story for "))))
    (return None))
  (setv target (.get (published) game.active))
  (for [r (+ (if target [target] []) (list (local game)))]
    (when (in command #((normalize-adventure (get questions r.kind)) (normalize-adventure (question-for r))))
      (setv old (ticket game r))
      (when (not old) (return "Nothing has been arranged yet."))
      (setv case (get r.cases (get old "key")))
      (return (get {"open" case.pending "settled" (result-answer r case) "withdrawn" "That was called off."}
                   (get old "status")))))
  (for [r (local game)]
    (when (and (= r.kind "promise") (in command ["decline the promise" "defer the promise"]))
      (when (not (setx proof (evidence game r))) (return "There is no new promise to consider."))
      (when (= command "defer the promise") (return "You leave the question open."))
      (return (event game session r "declined" "You decide against making the promise."
        {"origin" (get proof 1) "key" (get proof 0) "status" "withdrawn"})))
    (when (= command (normalize-adventure (get commands r.kind))) (return (act game session r)))
    (when (= command (normalize-adventure (get withdrawals r.kind))) (return (withdraw game session r))))
  None)

(defn candidate [game]
  (when (setx r (.get (published) game.active))
    (when (and (setx old (ticket game r)) (= (get old "status") "open")
               (or (not r.place) (= (. (game.world) location) r.place)))
      #(r (get r.cases (get old "key"))))))

(defn prepare [game]
  (when (setx match (candidate game))
    (setv [r case] match w (game.world) actor (or r.receiver r.actor))
    (when (not (and (in case.goal w.episode.outcomes)
                    (any (gfor b w.beats (and (= case.choice b.id) b.group)))))
      (raise (ValueError (+ "Missing consequence choice in " game.active))))
    (when actor (setv w.recollection #(actor case.choice)))
    (setv w.consequence #(r.target case.choice)
          w.beats (tuple (gfor b w.beats (if (= b.id case.choice)
                    (b._replace :reply (+ case.payoff " " b.reply)) b))))
    case.goal))

(defn committed [game previous trial]
  (when (setx pair (getattr previous "consequence" None))
    (setv [target choice] pair)
    (when (and (not-in choice previous.story) (in choice trial.story))
      (setv r (get (published) target) old (ticket game r))
      (when (!= (get old "status") "open") (raise (ValueError "Consequence already used.")))
      (setv (get old "status") "settled" (get old "settled") game.chapter)
      (.append game.changes (+ r.kind "-settled")))))

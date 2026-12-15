"Read a narrow subset of Hy for unattended publication, without evaluating drafts."

(import hy json re sys)
(import hy.models [Expression Integer Keyword Sequence String Symbol])
(import pathlib [Path])

(setv imports #{"'(import storylisps.adventures.runtime [Beat Entity])"
                "'(import storylisps.adventures.runtime [Entity Beat])"
                "'(import storylisps.village.catalog [Village])"
                "'(import storylisps.village.connected [connected-story at-item])"
                "'(import storylisps.village.connected [at-item connected-story])"
                "'(import storylisps.village.connected [connected-story])"}
      calls (set (.split "Village connected-story Beat Entity at-item = != is is-not < > <= >= + - * | & and not or in not-in get .get cut len str tuple sum gfor lfor set list bool any all cond if when do fn return assert"))
      attributes (set (.split "get join fact id slots fields name kind district one targets attribute attributes allowed? story positions location carried? here? accessible? initial-placement"))
      ident (re.compile "[a-zA-Z][a-zA-Z0-9-]*[?]?"))

(defn require-name [name]
  (when (not (and (isinstance name Symbol) (ident.fullmatch (str name))))
    (raise (ValueError (+ "Unexpected binding " (str name))))))

(defn guard [tree helpers]
  (when (isinstance tree Expression)
    (setv head (get tree 0))
    (cond
      (= head '.)
        (do
          (when (!= (len tree) 3) (raise (ValueError "Unexpected dotted form")))
          (require-name (get tree 1))
          (when (not-in (str (get tree 2)) attributes)
            (raise (ValueError (+ "Unreviewed attribute " (str (get tree 2))))))
          (return))
      (= head 'setv)
        (do (for [name (cut tree 1 None 2)] (require-name name))
            (for [item (cut tree 2 None 2)] (guard item helpers))
            (return))
      (= head 'fn) (for [arg (get tree 1)] (require-name arg))
      (isinstance head Expression)
        (when (!= (get head 0) '.) (raise (ValueError "Unexpected call target")))
      (not (and (isinstance head Symbol) (or (in (str head) calls) (in (str head) helpers))))
        (raise (ValueError (+ "Unreviewed call " (str head))))))
  (cond
    (isinstance tree Sequence) (for [item tree] (guard item helpers))
    (isinstance tree Symbol)
      (when (or (in "_" (str tree)) (in "/" (str tree)) (in "#" (str tree)))
        (raise (ValueError (+ "Unexpected symbol " (str tree)))))
    (not (isinstance tree #(String Keyword Integer)))
      (raise (ValueError (+ "Unreviewed form " (str (type tree)))))))

(defn inspect [path]
  (setv helpers (set))
  (for [form (hy.read-many (.read-text (Path path)))]
    (cond
      (isinstance form String) None
      (not (isinstance form Expression)) (raise (ValueError "Unexpected top-level data"))
      (= (get form 0) 'import)
        (when (not-in (hy.repr form) imports) (raise (ValueError (hy.repr form))))
      (= (get form 0) 'defn)
        (do (require-name (get form 1))
            (.add helpers (str (get form 1)))
            (for [arg (get form 2)] (require-name arg))
            (for [body (cut form 3 None)] (guard body helpers)))
      (in (get form 0) #('assert 'setv)) (guard form helpers)
      True (raise (ValueError (+ "Unexpected top-level call " (str (get form 0)))))))
  True)

(when (= __name__ "__main__")
  (import .worlds.index [entries])
  (import storylisps.adventures.runtime [normalize-adventure noun])
  (setv errors {} titles (dfor [slug entry] (.items entries)
                           (noun (normalize-adventure entry.title)) slug))
  (for [path (cut sys.argv 1 None)]
    (try
      (inspect path)
      ;; Another batch can open a story between individual and joint replay.
      (setv source (Path path) report (/ source.parent "check.json"))
      (when (.is-file report)
        (setv slug source.parent.parent.name
              title (get (json.loads (.read-text report)) "audit" "worlds" slug "title")
              key (noun (normalize-adventure title)))
        (when (in key titles) (raise (ValueError (+ "Title also used by " (get titles key)))))
        (setv (get titles key) slug))
      (except [e Exception] (setv (get errors path) (str e)))))
  (print (json.dumps errors)))

"Two complete walks in one process. Reuse the same read-only village facts across stories."
(import functools [cache])
(import gzip json sys)
(import pathlib [Path])
(import storylisps.village.catalog :as catalog)
(import storylisps.village.edition [entries chapters])
(import storylisps.village.continuity :as c)
(setv catalog.read-fact (cache catalog.read-fact)
      data (Path "storylisps/.samples/village/continuity"))
(.mkdir data :parents True :exist-ok True)
(for [mode (or (cut sys.argv 1 None) ["persistent" "fresh"])]
  (assert (in mode ["fresh" "persistent"]))
  (setv stream (if (= mode "fresh") (chapters (list entries) 27 3456)
                   (c.walk chapters (list entries) 27 3456 None)))
  (with [out (gzip.open (/ data (+ mode "-final.gz")) "wt" :compresslevel 1)]
    (for [row stream]
      (print (json.dumps row :ensure-ascii False) :file out)
      (when (= 0 (% (get row "sample") 432)) (print mode (get row "sample") :flush True)))))

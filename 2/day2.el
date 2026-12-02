

(defun color-at (pos) "Returns the color for pos" 
       (string-to-char
	(car (cdr (assoc (mod pos 6)  '((0 "r")
					(1 "o")
					(2 "y")
					(3 "g")
					(4 "b")
					(5 "v")))))))


(defun robot (progr) "Run the program"
       (let ((pos 0)
	     (ppos 0))
	 (while (< ppos (length progr))
	   (let ((inst (elt progr ppos)))
	     (cl-incf pos)
	     (while (not (= (color-at pos) inst))
	       (cl-incf pos))
	     (cl-incf ppos)))
	 (message (concat "result " (number-to-string pos)))))

(robot "obbvb")
(robot "roygbv")
(robot "vbgyor")
(robot "vvvvvv")

(defun farthest (c) "Return the next furthest thing" (car (cdr (assoc c '(("r" "v")
									  ("o" "r")
									  ("y" "o")
									  ("g" "y")
									  ("b" "g")
									  ("v" "b"))))))

(defun stringmul (c n)
  (let ((ret ""))
    (while (< 0 n)
      (setq ret (concat ret c))
      (cl-decf n))
    ret))


(defun robot2 (progr) "Run and rearranage"
       (let ((first "r")
	     (current "r")
	     (newprogr ""))
	 (while (or (string-equal "" newprogr)
		    (not (string-equal current first)))
	     (let ((numreps (cl-count (string-to-char current) progr)))
		   (setq newprogr (concat newprogr (stringmul current numreps)))
		   (setq current (farthest current))))
	 (message newprogr)))

(robot2 "rybryb")

(robot2 "vrvbvg")
(robot (robot2 "roygbvroygbvroygbv"))

(robot (robot2 "gogggvgoygogooooygggvyvrovogrovgyooyyrgggovogvogroryvorrgorrovvogvgogvroygoygvvovvgvroygoyrgvovvgoovyyrrroyvovvogrgvoorgggoovoyvvoogggrvroogyryygyyrogroorgogrgvyrvooyvvoggvgoygroogrovrgygggoygovgvvyrvvvovovorgggooorgvvgrrgyvgyoyogvgoyyovgoyrvvogvyvovoovoogrvggoggoooyoorgorrgrrvyrvyyggorggoogyrgyoovrgrgogorgyoovvrrovooorrovvorrryrvvorryrvgggvogrorrvoroggovvggoovovgoygvgrvgooorvvooooyyoogvroyrgorggrggogyygogggggyrogygrvgrooovoooorvoyrovvgygororvvvvrovroygyogryoogyyogogvygyororrgvgrggorgggvvvogrygrroyvoorovrovvgorgvygrvvovoyvovggyovoygggovrooygggovggogvrgvgrooogooooyoovrrgggggoogvyorvorvgggggyroryogrrgryoyvrgvgorgogoogovyvvyggvgrgroyrvgggogovvvovgrvvgooogggyvrggyrovvggrvvgggrrrvgvgoorvgogvryrvorvrvgoyoogoovgvgyygggyvgvyggoogrvoogovoyryvvvvgvrogovyovorrorgggyvvvvvgyvgvrgyvggvyggrogogrogoyrogoogoyoyovygoggvrgogovoggyyrgogggrggvoorvyooogyorooggrvyyogryggogrovvgvyvgyooovggrgyrrgovvgyroovyovggvyygggrgvrrggvvyggvvoovvvrovyvvgvovogrgvgvogoyrvovvogovgyvroorvgyovoyvgoooorgogrooyg"))


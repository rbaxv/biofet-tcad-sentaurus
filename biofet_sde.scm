
;; Defined Parameters:

;; Contact Sets:
(sdegeo:define-contact-set "source" 4 (color:rgb 1 0 0 )"##" )
(sdegeo:define-contact-set "drain" 4 (color:rgb 0 0 1 )"##" )
(sdegeo:define-contact-set "substrate" 4 (color:rgb 1 1 0 )"##" )
(sdegeo:define-contact-set "reference" 4 (color:rgb 0 1 0 )"##" )

;; Work Planes:
(sde:workplanes-init-scm-binding)

;; Defined ACIS Refinements:
(sde:refinement-init-scm-binding)

;; Reference/Evaluation Windows:
(sdedr:define-refeval-window "mesh_int" "Rectangle" (position 0.2 0.003 0) (position 0.6 0.02 0))
(sdedr:define-refeval-window "mesh_elec" "Rectangle" (position 0.2 0.005 0) (position 0.6 0.065 0))

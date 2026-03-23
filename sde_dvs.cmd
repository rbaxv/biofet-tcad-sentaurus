(sde:clear)
(sdegeo:set-default-boolean "ABA")

; SCALED TO NANOSCALE ISFET DIMENSIONS
; All geometry scaled proportionally for proper gate coupling and pH sensitivity
(define Lsrc   0.2)   ; Source length: 4.0 µm → 0.2 µm (scaled 20×)
(define Lch    0.4)   ; Channel length: 10.0 µm → 0.4 µm (scaled 25×)
(define Ldrn   0.2)   ; Drain length: 4.0 µm → 0.2 µm (scaled 20×)
(define Ltot (+ Lsrc Lch Ldrn))

(define tox    0.005) ; Oxide thickness: 100 nm → 5 nm (scaled 20×)
(define telec  0.1)   ; Electrolyte height: 1.5 µm → 0.1 µm (scaled 15×)
(define tsub   0.1)   ; Substrate thickness: 3.0 µm → 0.1 µm (scaled 30×)

(define blk_L  0.02)  ; Receptor block length: 500 nm → 20 nm (scaled 25×)
(define blk_H  0.005) ; Receptor block height: 500 nm → 5 nm (scaled 100×)
(define blk_offy 0.002) ; Block offset: 20 nm → 2 nm (scaled 10×)
(define nblocks 10)

(define x0 0)
(define x1 Lsrc)
(define x2 (+ Lsrc Lch))
(define x3 Ltot)

(define ySiBot (- 0 tsub))
(define ySiTop 0)
(define yOxTop tox)
(define yElecTop (+ tox telec))

(sdegeo:create-rectangle
 (position x0 ySiBot 0)
 (position x3 ySiTop 0)
 "Silicon" "Si_Substrate")

(sdegeo:create-rectangle
 (position x0 ySiBot 0)
 (position x1 ySiTop 0)
 "Silicon" "Si_Source")

(sdegeo:create-rectangle
 (position x2 ySiBot 0)
 (position x3 ySiTop 0)
 "Silicon" "Si_Drain")

(sdegeo:create-rectangle
 (position x1 ySiTop 0)
 (position x2 yOxTop 0)
 "Oxide" "Gate_Oxide")

; CRITICAL CHANGE: Use OxideAsSemiconductor material for electrolyte
; This is a built-in Sentaurus material that allows proper parameter isolation
(sdegeo:create-rectangle
 (position x1 yOxTop 0)
 (position x2 yElecTop 0)
 "OxideAsSemiconductor" "Electrolyte")

(define elec_width (- x2 x1))
(define usable_width (- elec_width blk_L))
(define blk_pitch (/ usable_width nblocks))

(define blk_x_start x1)
(define y_blk_bottom (+ yOxTop blk_offy))
(define y_blk_top    (+ y_blk_bottom blk_H))

(define i 0)
(while (< i nblocks)
  (define xl (+ blk_x_start (* i blk_pitch)))
  (define xr (+ xl blk_L))
  (define blkname (format #f "Receptor_~a" i))

  (sdegeo:create-rectangle
   (position xl y_blk_bottom 0)
   (position xr y_blk_top 0)
   "Oxide" blkname)

  (set! i (+ i 1))
)

(sdedr:define-constant-profile "Const.Substrate" "BoronActiveConcentration" 1e15)
(sdedr:define-constant-profile-region "PlaceCD.Substrate" "Const.Substrate" "Si_Substrate")

(sdedr:define-constant-profile "Const.Source" "ArsenicActiveConcentration" 1e20)
(sdedr:define-constant-profile-region "PlaceCD.Source" "Const.Source" "Si_Source")

(sdedr:define-constant-profile "Const.Drain" "ArsenicActiveConcentration" 1e20)
(sdedr:define-constant-profile-region "PlaceCD.Drain" "Const.Drain" "Si_Drain")

; Electrolyte doping for pH=7 ionic concentration
(sdedr:define-constant-profile "Const.Electrolyte" "BoronActiveConcentration" 6.022e13)
(sdedr:define-constant-profile-region "PlaceCD.Electrolyte" "Const.Electrolyte" "Electrolyte")

(sdegeo:define-contact-set "source" 4 (color:rgb 1 0 0) "##")
(sdegeo:define-contact-set "drain" 4 (color:rgb 0 0 1) "##")
(sdegeo:define-contact-set "substrate" 4 (color:rgb 1 1 0) "##")
(sdegeo:define-contact-set "reference" 4 (color:rgb 0 1 0) "##")

(sdegeo:set-current-contact-set "source")
(sdegeo:set-contact
 (list (car (find-edge-id (position (/ (+ x0 x1) 2) ySiTop 0))))
 "source")

(sdegeo:set-current-contact-set "drain")
(sdegeo:set-contact
 (list (car (find-edge-id (position x3 (/ ySiTop 2) 0))))
 "drain")

(sdegeo:set-current-contact-set "substrate")
(sdegeo:set-contact
 (list (car (find-edge-id (position (/ x3 2) ySiBot 0))))
 "substrate")

(sdegeo:set-current-contact-set "reference")
(sdegeo:set-contact
 (list (car (find-edge-id (position (/ (+ x1 x2) 2) yElecTop 0))))
 "reference")

; Refinement window for interface region (scaled proportionally)
; Interface region: ~2 nm below oxide to ~15 nm above oxide
(sdedr:define-refinement-window "mesh_int" "Rectangle"
 (position x1 (- yOxTop 0.002) 0)
 (position x2 (+ yOxTop 0.015) 0))

(sdedr:define-refinement-size "size_int"
 0.001 0.001 0.001
 0.0002 0.0002 0.0002)

(sdedr:define-refinement-placement "place_int"
 "size_int" "mesh_int")

; Additional refinement for electrolyte region (scaled proportionally)
; Electrolyte region: oxide surface to ~60 nm into electrolyte
(sdedr:define-refinement-window "mesh_elec" "Rectangle"
 (position x1 yOxTop 0)
 (position x2 (+ yOxTop 0.06) 0))

(sdedr:define-refinement-size "size_elec"
 0.002 0.002 0.002
 0.0005 0.0005 0.0005)

(sdedr:define-refinement-placement "place_elec"
 "size_elec" "mesh_elec")

(sde:build-mesh "snmesh" "-a -c boxmethod" "biofet")
(sde:save-model "biofet_sde")

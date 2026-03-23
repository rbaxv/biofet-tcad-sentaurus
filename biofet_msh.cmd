Title "Untitled"

Controls {
}

IOControls {
	EnableSections
}

Definitions {
	Constant "Const.Substrate" {
		Species = "BoronActiveConcentration"
		Value = 1e+15
	}
	Constant "Const.Source" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+20
	}
	Constant "Const.Drain" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+20
	}
	Constant "Const.Electrolyte" {
		Species = "BoronActiveConcentration"
		Value = 6.022e+13
	}
	Refinement "size_int" {
		MaxElementSize = ( 0.001 0.001 0.001 )
		MinElementSize = ( 0.0002 0.0002 0.0002 )
	}
	Refinement "size_elec" {
		MaxElementSize = ( 0.002 0.002 0.002 )
		MinElementSize = ( 0.0005 0.0005 0.0005 )
	}
}

Placements {
	Constant "PlaceCD.Substrate" {
		Reference = "Const.Substrate"
		EvaluateWindow {
			Element = region ["Si_Substrate"]
		}
	}
	Constant "PlaceCD.Source" {
		Reference = "Const.Source"
		EvaluateWindow {
			Element = region ["Si_Source"]
		}
	}
	Constant "PlaceCD.Drain" {
		Reference = "Const.Drain"
		EvaluateWindow {
			Element = region ["Si_Drain"]
		}
	}
	Constant "PlaceCD.Electrolyte" {
		Reference = "Const.Electrolyte"
		EvaluateWindow {
			Element = region ["Electrolyte"]
		}
	}
	Refinement "place_int" {
		Reference = "size_int"
		RefineWindow = Rectangle [(0.2 0.003) (0.6 0.02)]
	}
	Refinement "place_elec" {
		Reference = "size_elec"
		RefineWindow = Rectangle [(0.2 0.005) (0.6 0.065)]
	}
}


extends AdvancedAbility

@export var heal_range_low: int = 0
@export var heal_range_high: int = 1 

func get_tiles():
	return [Vector2i(0, 0)]

##TODO: CHANGE THIS TO NOT BE MAGIC WORKS FO NOW
func get_shape():
	return [Vector2i(0, 0)]
	#var r = aoe_size
	#var out = []
	#for x in range(r * -1, r + 1):
		#for y in range(r * -1, r + 1):
			#var axy = abs(x) + abs(y)
			#
			#if axy <= r:
				#out.append(Vector2i(x,y))
	#
	#return out


func effect(target_unit: UnitBase, caster: UnitBase):
	#print("IM HERRREEEE")
	var to_heal = randi_range(heal_range_low, heal_range_high)
	caster.heal(to_heal)

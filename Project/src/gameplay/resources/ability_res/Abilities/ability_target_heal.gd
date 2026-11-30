extends AdvancedAbility

@export var aoe_size: int = 1
@export var to_heal: int = 0

func get_tiles():
	var r = abi_range
	var out = []
	for x in range(r * -1, r + 1):
		for y in range(r * -1, r + 1):
			var axy = abs(x) + abs(y)
			
			if axy <= r and axy != 0:
				out.append(Vector2i(x,y))
	
	return out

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
	target_unit.heal(to_heal)

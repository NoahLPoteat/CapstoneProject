extends AdvancedAbility

@export var aoe_size: int = 1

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
	var r = aoe_size
	var out = []
	for x in range(r * -1, r + 1):
		for y in range(r * -1, r + 1):
			var axy = abs(x) + abs(y)
			
			if axy <= r:
				out.append(Vector2i(x,y))
	
	return out
	

func effect(target_unit: UnitBase, caster: UnitBase):
	#print("IM HERRREEEE")
	var is_ally: bool = target_unit.is_ally == caster.is_ally
	if is_ally:
		target_unit.heal(val)
	else:
		target_unit.take_damage(val)

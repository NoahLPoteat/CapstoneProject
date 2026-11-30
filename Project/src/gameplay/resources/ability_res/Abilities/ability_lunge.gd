extends AdvancedAbility

func get_tiles():
	var r = abi_range
	var out = []
	for x in range(r * -1, r + 1):
		var ax = abs(x)
		for y in range(r * -1, r + 1):
			var ay = abs(y)
			var axy = ax + ay 
			
			if axy <= r and (ax == 0 or ay == 0):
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
	target_unit.take_damage(val)

extends Node

var fama = 0
var tier = 0

signal new_quests()
signal quest_progressed()

# La fama se define por: 
# 1. Tier minimo de la quest (rareza)
# 2. Cantidad de puntos requeridos (Rango 1-5). Valor estatico para true/false

# Puntos son aumentados por cuantos tiers encima estas de su minimo requerido
const tier_list = {
	# Tier: [min, max]
	0: [0, 199],
	1: [200, 499],
	2: [500, 999]
}

const quest_types = {
	# "nombre": [desc, min, max, req tier, RNG req]
	# Quests que son true/false tienen min y max = 1
	"Fiesta de Cangrejos": ["Caputura muchos cangrejos",
	3, 9, 0, 80],
	"Viajero Intermedio": ["Recorre espacios por el mar medio, más lejos de casa.",
	8, 16, 0, 60],
	"Viajero Costero": ["Recorre espacios por el mar bajo, cerca a la costa",
	5, 11, 0, 40],
	"Nuevo Mullu": ["Descubre un nuevo tipo de spondylus.",
	1, 1, 0, 20],
	"Nuevo Pez": ["Descubre un nuevo tipo de criatura marina.",
	1, 1, 0, 0],
	"Cuota": ["Obten esta cantidad de puntos (pescados) para alimentar al pueblo.",
	100, 300, 0, -1] # Esta es elegida aproposito, no por chance
	
}

var cur_quests = {
	# "nombre": [puntos, puntos total, fama] 
}

func progress_quest(name, val, mode):
	# Name of the quest, value obtained, mode is add or update
	for q_name in cur_quests:
		if name == q_name:
			if mode == "update":
				cur_quests[name][0] = min(val, cur_quests[name][1])
			if mode == "add":
				cur_quests[name][0] += val
				cur_quests[name][0] = min(cur_quests[name][0], cur_quests[name][1])
		break
	quest_progressed.emit()

func randomize_quests():
	cur_quests.clear()
	var fama_quest = 0
	var pts_quest = 0
	var picked_quests = []
	
	while cur_quests.size() < 4:
		var rand_q
		if cur_quests.size() == 0:
			rand_q = -1 # Elige la mision de cuota
		else:
			rand_q = randf_range(0, 100+(50*tier)) # picks a quest. +50 max num for each tier
			
		for q_name in quest_types:
			var quest = quest_types[q_name]
			if rand_q >= quest[4] and not(q_name in picked_quests): 
				var rand_f
				if quest[2] == 1: # True/False mission, max is 1
					rand_f = 3
				else: 
					rand_f = randi_range(0, 2) # calculates fame & points in range
				pts_quest = int(lerp(quest[1], quest[2], rand_f*0.5))
				fama_quest = quest[3] * 50 + (rand_f+1) * 10
				picked_quests.append(q_name)
				cur_quests[q_name] = [0, pts_quest, fama_quest]
				break
	new_quests.emit()

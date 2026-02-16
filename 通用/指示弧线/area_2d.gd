extends Area2D

var current_gashapon : Gashapon

##数组
#var current_gashapon :Array[Gashapon]:
	#set(v):
		#if current_gashapon.size() > 3:
			#current_gashapon.pop_front()
			#

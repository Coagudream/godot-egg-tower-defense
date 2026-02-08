@abstract
class_name GashaponState
extends Node

enum states {IDLE,SELECTED,DRAG,RELSESE}

@export var state: states
var target:Gashapon

signal transition_requested(from: GashaponState, to: states)

@abstract
func enter() -> void

@abstract
func on_gui_inpot(_event:InputEvent) -> void

@abstract
func exit() -> void

@abstract
func on_inpot(_event:InputEvent) -> void

@abstract
func mouse_enter() -> void

@abstract
func mouse_exit() -> void

@abstract
func post_enter() -> void

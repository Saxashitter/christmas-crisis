## A state for the StateMachine class.
class_name State extends Node


## The node this variable is running for.
var target: Node = null

## The StateMachine this is attached to.
var machine: StateMachine = null


func enter(): pass
func exit(): pass
func process(_delta: float): pass
func physics_process(_delta: float): pass

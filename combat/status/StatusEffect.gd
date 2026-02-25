extends RefCounted
class_name StatusEffect

enum StackPolicy {
	REPLACE,
	REFRESH,
	ADDITIVE,
	INDEPENDENT,
}

var status_id: StringName
var source_id: int
var duration: float
var remaining: float
var stacks: int = 1
var stack_policy: StackPolicy = StackPolicy.REFRESH

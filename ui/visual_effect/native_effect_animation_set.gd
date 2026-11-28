@tool
class_name NativeEffectAnimationSet
extends NativeAnimationSet
## 特效的表现定义创建可消费轨迹和发射生命周期的演员。
func create_actor() -> NativeAnimationActor:
	var actor := super.create_actor()
	actor.set_script(preload("res://addons/gdbase/ui/visual_effect/native_animation_effect.gd"))
	actor.composition_definition = composition
	actor.set(&"animation_set", self)
	return actor

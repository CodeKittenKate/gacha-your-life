class_name PlayerSkill
extends Resource

var skill: Skill
var level: int = 1
var experience: int = 0

func get_experience_to_next_level() -> int:
    return int(100 * pow(1.5, level - 1))

func level_up() -> void:
    level += 1

func add_experience(amount: int) -> void:
    experience += amount
    while experience >= get_experience_to_next_level():
        experience -= get_experience_to_next_level()
        level_up()
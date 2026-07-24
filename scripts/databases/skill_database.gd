class_name SkillDatabase
extends RewardDatabase

func parse_from_json(json_data: Dictionary) -> void:
    for skill_id in json_data:
        var skill_data = json_data[skill_id]

        var skill = Skill.new()

        skill.id = skill_id
        skill.display_name = skill_data.get("display_name", "")
        skill.description = skill_data.get("description", "")

        var rarity_name = skill_data.get("rarity", "R")

        if Enums.Rarity.has(rarity_name):
            skill.rarity = Enums.Rarity[rarity_name]
        else:
            push_error(
                "Invalid rarity '%s' for skill '%s'. Defaulting to R."
                % [rarity_name, skill_id]
            )
            skill.rarity = Enums.Rarity.R

        reward_list[skill.id] = skill

func _init():
    reward_type = Enums.RewardType.SKILL
    parse_from_json(load_data_from_json("res://data/skills/skill_database.json"))
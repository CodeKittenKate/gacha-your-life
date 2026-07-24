class_name SkillDatabase
extends Resource

var skills: Dictionary = {}

func load_skills_from_json(json_path: String) -> void:
    if not FileAccess.file_exists(json_path):
        push_error("Skill database file not found: " + json_path)
        return

    var file = FileAccess.open(json_path, FileAccess.READ)
    if file == null:
        push_error("Could not open skill database file: " + json_path)
        return

    var json = JSON.new()
    var parse_error = json.parse(file.get_as_text())
    file.close()

    if parse_error != OK:
        push_error(
            "Failed to parse skill database JSON. Error at line %s: %s"
            % [json.get_error_line(), json.get_error_message()]
        )
        return

    var json_data = json.data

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

        skills[skill.id] = skill
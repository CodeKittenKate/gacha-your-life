class_name RewardDatabase
extends Resource

var reward_type: Enums.RewardType
var reward_list: Dictionary = {}

func load_data_from_json(json_path: String) -> Dictionary:
    if not FileAccess.file_exists(json_path):
        push_error("Reward database file not found: " + json_path)
        return {}

    var file = FileAccess.open(json_path, FileAccess.READ)
    if file == null:
        push_error("Could not open reward database file: " + json_path)
        return {}

    var json = JSON.new()
    var parse_error = json.parse(file.get_as_text())
    file.close()

    if parse_error != OK:
        push_error(
            "Failed to parse reward database JSON. Error at line %s: %s"
            % [json.get_error_line(), json.get_error_message()]
        )
        return {}
    var json_data = json.data
    return json_data


func get_rewards_by_rarity(rarity: Enums.Rarity) -> Array:
    var filtered_rewards: Array = []
    
    for reward in reward_list.values():
        if reward.rarity == rarity:
            filtered_rewards.append(reward)

    return filtered_rewards
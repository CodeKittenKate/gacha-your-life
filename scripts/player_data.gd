class_name PlayerData
extends Resource

var wallet = Wallet.new()

var stats = {
    "health_physical": 100,
    "health_mental": 100,
    "social_satisfaction": 100,
    "satiety": 100
}

var skills = {}

func add_skill(skill: Skill) -> void:
    if skills.has(skill.id):
        # Player already owns this skill
        skills.get(skill.id).add_experience(10) # example amount for duplicate pulls
    else:
        # First time obtaining this skill
        var player_skill = PlayerSkill.new()
        player_skill.skill = skill
        skills[skill.id] = player_skill

func get_skill(id: String) -> PlayerSkill:
    return skills.get(id)
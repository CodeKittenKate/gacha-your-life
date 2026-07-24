# AUTOLOAD SINGLETON
# Registered as GameData
# Available globally after startup

extends Node

var content_db: ContentDatabase
var player: PlayerData

func _ready():
    content_db = ContentDatabase.new()
    var skill_db = SkillDatabase.new()
    skill_db.load_skills_from_json("res://data/skills/skills.json")
    # Register other databases here as needed
    content_db.register_database(skill_db)
    player = PlayerData.new()

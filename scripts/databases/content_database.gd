class_name ContentDatabase
extends Resource

var databases: Dictionary = {}

func register_database(database):
    databases[database.reward_type] = database

func get_database(reward_type: Enums.RewardType):
    var database = databases.get(reward_type)

    assert(database != null, "No database registered for reward type: %s" % str(reward_type))

    return database
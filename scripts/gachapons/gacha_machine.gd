class_name GachaMachine
extends Node

var rarity_weights = {}

func _ready():
    # @TODO: Initialize the gacha machine, load available rewards, etc.
    reset_weights() # Reset weights to default values

func boost_weight(rarity: Enums.Rarity, boost_amount: float) -> void:
    if rarity in rarity_weights:
        rarity_weights[rarity] += boost_amount
    else:
        push_error("Invalid rarity type: %s" % str(rarity))

func reset_weights() -> void:
    rarity_weights = {
        Enums.Rarity.C: 65,
        Enums.Rarity.R: 30,
        Enums.Rarity.SR: 4.5,
        Enums.Rarity.SSR: 0.5
    }

func pull_gacha(type: Enums.RewardType, guaranteed_high_tier: bool) -> Reward:
    var pulled_rarity = pull_rarity(guaranteed_high_tier)
    var reward_database = get_database_by_type(type)
    var available_rewards = reward_database.get_rewards_by_rarity(pulled_rarity)
    var reward = Reward.new()
    reward.type = type
    reward.rarity = pulled_rarity
    reward.payload = pull_reward(available_rewards)

    return reward

func pull_rarity(guaranteed_high_tier: bool) -> Enums.Rarity:
    var total_weight = 0
    var current_rarity_weights = rarity_weights.duplicate()
    if guaranteed_high_tier:
        current_rarity_weights[Enums.Rarity.C] = 0 # Remove C rarity from the pool
        current_rarity_weights[Enums.Rarity.R] = 0 # Remove R rarity from the pool

    # Calculate the total weight for the currently applied rarity weights
    for weight in current_rarity_weights.values():
        total_weight += weight

    var roll = randf() * total_weight

    var current_weight = 0

    # Iterate through the rarities and their weights to determine which rarity is pulled
    for rarity in current_rarity_weights:
        current_weight += current_rarity_weights[rarity]

        if roll < current_weight:
            return rarity

    if guaranteed_high_tier:
        push_error("Failed to pull a high-tier rarity despite guaranteed_high_tier being true.")

    return Enums.Rarity.C

func pull_reward(available_rewards: Array) -> Dictionary:
    if available_rewards.is_empty():
        push_error("No available rewards for the pulled rarity.")
        return {}

    var random_index = randi() % available_rewards.size()
    var selected_reward = available_rewards[random_index]

    return selected_reward.payload

func get_database_by_type(type: Enums.RewardType):
    return GameData.content_db.get_database(type)
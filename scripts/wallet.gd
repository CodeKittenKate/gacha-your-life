class_name Wallet
extends Resource

var currencies = {
    "money": 0,
    "gacha_tokens_social": 0,
    "gacha_tokens_skills": 0,
    "gacha_tokens_food": 0,
    "gacha_tokens_work": 0,
    "gacha_tokens_education": 0,
    "gacha_tokens_home": 0
}

func add_currency(currency_name: String, amount: int) -> void:
    if currencies.has(currency_name):
        currencies[currency_name] += amount
    else:
        push_error("Currency not found: %s" % currency_name)

func spend_currency(currency_name: String, amount: int) -> void:
    if currencies.has(currency_name):
        currencies[currency_name] -= amount
    else:
        push_error("Currency not found: %s" % currency_name)

func get_currency(currency_name: String) -> int:
    if currencies.has(currency_name):
        return currencies[currency_name]
    else:
        push_error("Currency not found: %s" % currency_name)
        return 0

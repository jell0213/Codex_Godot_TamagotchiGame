class_name PetDialogue
extends RefCounted

const MOOD_QUESTION := "你還好嗎？"
const HAPPINESS_QUESTION := "快樂度有多少？"
const CARE_QUESTION := "怎麼陪你？"
const CARE_REPLY := "靠近我，按住撫摸或空白鍵。摸摸留下的餘溫會讓我慢慢變開心。"

static func answer(question: String, state: PetState, stroking: bool) -> String:
    var text := question.strip_edges().replace(" ", "").replace("　", "")
    if _contains_any(text, ["叫什麼", "名字", "你是誰"]):
        return "我叫毛毛，住在這間晴日小屋。"
    if _contains_any(text, ["怎麼陪", "怎麼摸", "怎麼讓你", "如何撫摸", "如何增加", "怎麼增加"]):
        return CARE_REPLY
    if _contains_any(text, ["快樂罐", "罐子", "液面"]):
        return "罐子的液面會跟著我的快樂度升降，滿格時我會跳舞！"
    if _contains_any(text, ["撫摸度", "摸摸度"]):
        return "我的撫摸度是 %d / 100。%s" % [
            roundi(state.affection), reaction(state, stroking, true)
        ]
    if _contains_any(text, ["快樂度", "快樂值", "開心嗎", "快樂嗎"]):
        return "我的快樂度是 %d / 100。%s" % [
            roundi(state.happiness), reaction(state, stroking, true)
        ]
    if _contains_any(text, ["還好", "心情", "怎麼樣", "好不好"]):
        return reaction(state, stroking, true)
    if _contains_any(text, ["你好", "哈囉", "嗨"]):
        return "啾！很高興見到你。"
    return "啾？我還聽不懂這句。可以問我的心情、快樂度，或怎麼陪我。"

static func reaction(state: PetState, stroking: bool, nearby: bool) -> String:
    if state.celebrating:
        return "我開心到跳起來了！"
    if stroking:
        return "摸摸好舒服呀。"
    if state.happiness >= 75.0:
        return "我好開心，快要跳舞了！"
    if state.affection > 60.0:
        return "好喜歡你，再陪我一下。"
    if nearby:
        return "我在這裡，想和你待一會兒。"
    return "我在等你靠近。"

static func _contains_any(text: String, phrases: Array[String]) -> bool:
    for phrase in phrases:
        if text.contains(phrase):
            return true
    return false

extends Node

const _SHORTCUTS := [["EasySparkle", "easysparkle", KEY_2, "Easy Sparkle"]]

var sparkle_tool_scene := "res://src/Extensions/EZSparkle/SparkleTool.tscn"


func _enter_tree() -> void:
	_install_tool_shortcuts()

	ExtensionsApi.tools.add_tool(
		"EasySparkle", "Easy Sparkle", sparkle_tool_scene, [], "", "easysparkle"
	)


func _exit_tree() -> void:
	ExtensionsApi.tools.remove_tool("EasySparkle")
	_uninstall_tool_shortcuts()


func _install_tool_shortcuts() -> void:
	var actions: Array[String] = []
	for entry in _SHORTCUTS:
		var action := "left_%s_tool" % entry[1]
		_bind_key(action, entry[2])
		actions.append(action)
	_install_shortcut_profile(actions)


func _uninstall_tool_shortcuts() -> void:
	for entry in _SHORTCUTS:
		var action := "left_%s_tool" % entry[1]
		if InputMap.has_action(action):
			InputMap.erase_action(action)


func _bind_key(action: String, keycode: Key) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	for existing in InputMap.action_get_events(action):
		if existing is InputEventKey and existing.keycode == keycode:
			return
	var event := InputEventKey.new()
	event.keycode = keycode
	InputMap.action_add_event(action, event)


func _install_shortcut_profile(our_actions: Array[String]) -> void:
	var keychain := get_node_or_null("/root/Keychain")
	if keychain == null or not ClassDB.class_exists("ShortcutProfile"):
		return
	const PROFILE_NAME := "EZSparkle"
	const PROFILE_FILE := "ezsparkle.tres"
	for existing in keychain.profiles:
		if existing.name == PROFILE_NAME:
			_write_profile_bindings(existing, our_actions)
			return
	var profile = ClassDB.instantiate("ShortcutProfile")
	profile.name = PROFILE_NAME
	profile.customizable = true
	profile.resource_path = str(keychain.PROFILES_PATH).path_join(PROFILE_FILE)
	if keychain.selected_profile != null:
		profile.bindings = keychain.selected_profile.bindings.duplicate(true)
	profile.fill_bindings(false)
	_write_profile_bindings(profile, our_actions)
	keychain.profiles.append(profile)


func _write_profile_bindings(profile, our_actions: Array[String]) -> void:
	for action in our_actions:
		profile.bindings[StringName(action)] = InputMap.action_get_events(action)
	if profile.customizable:
		profile.save()

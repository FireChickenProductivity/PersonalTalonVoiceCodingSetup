code.language: python
and tag: user.fire_chicken_talon_python_programming
-
(keypress|keystroke) <user.keys>$: user.talon_python_programming_insert_keypress(keys)
(keypress|keystroke) <user.keys> over: user.talon_python_programming_insert_keypress(keys)

talon import: 'from talon import '

state user: 'user.'

<user.talon_programming_module_name> <user.talon_programming_standard>: 
    user.talon_python_programming_define_module(talon_programming_module_name)
<user.talon_programming_context_name> <user.talon_programming_standard>:
    user.talon_python_programming_define_context(talon_programming_context_name)
<user.talon_programming_module_name> capture: 
    user.talon_python_programming_module_capture(talon_programming_module_name)
<user.talon_programming_module_name> <user.talon_programming_standard> action class:
    user.talon_python_programming_define_module_action_class(talon_programming_module_name, 'Actions')
<user.talon_programming_module_name> <user.talon_programming_standard> and class:
    user.talon_python_programming_define_module(talon_programming_module_name)
    key(enter)
    user.talon_python_programming_define_module_action_class(talon_programming_module_name, 'Actions')
<user.talon_programming_module_name> setting:
    user.talon_python_programming_start_setting_definition(talon_programming_module_name)
<user.talon_programming_module_name> tag:
    user.talon_python_programming_start_tag_definition(talon_programming_module_name)

settings get: 
    user.fire_chicken_call_function_inside_with_name_formatted('settings.get', 'snake')

act <user.talon_programming_standard_actions>:
    insert('actions.')
    insert(talon_programming_standard_actions)
    insert('()')
    edit.left()
action user: insert('actions.user.')

action edit: insert('actions.edit.')
control <user.talon_programming_control_function>:
    insert('ctrl.')
    insert(talon_programming_control_function)
    insert('()')
    edit.left()

action file: user.fire_chicken_talent_programming_start_action_file()
acting: user.fire_chicken_talon_programming_define_action()

gooey: 'egui.'
label: user.fire_chicken_insert_around_cursor("ui.label(", ")")
button: user.fire_chicken_insert_around_cursor("if ui.button(", ").clicked():")
horizontal: 
    insert("async with ui.horizontal():\n")
horizontal wrapped: 'async with ui.horizontal_wrapped():\n'
separator: 'ui.separator()'
with layout: user.fire_chicken_insert_around_cursor("async with ui.with_layout(egui.Layout.", "):")
alignment: 'egui.Align.'
add space: 'ui.add_space('
coloring: 'egui.Color32.'
text line: user.fire_chicken_insert_around_cursor("ui.add(egui.TextEdit.singleline(", "))")
text multi [line]: user.fire_chicken_insert_around_cursor("ui.add(egui.TextEdit.multiline(", "))")
selectable label: user.fire_chicken_insert_around_cursor("if ui.selectable_label(", ").clicked():")
vertical: insert("async with ui.vertical():\n")
with group: 'async with ui.group():\n'
combo box: insert('combo_box = egui.ComboBox("", "").selected_text(selected_text)\nasync with (combo_box.show()) as combo_box:\nif combo_box.shown:\ncombo_ui = combo_box.ui')
collapsing|collapse: user.insert_snippet("async with ui.collapsing($1) as ${{2:collapsing_ui}}:\n\t$0")
ui method: user.fire_chicken_insert_around_cursor("async def ", "(self, ui: egui.ui) -> None:")
wrapper: 'ui_wrapper'
concatenate formats:
    user.insert_snippet("ui_wrapper.concatenate_formatted_text(\n\t($0)\n)")
wrapper title: user.fire_chicken_insert_around_cursor("ui_wrapper.title(", ")")

windows context: 'windows_context = Context()\nwindows_context.matches = "os: windows"'
mac context: 'mac_context = Context()\nmac_context.matches = "os: mac"'
windows user context class: 'windows_context = Context()\nwindows_context.matches = "os: windows"\n@windows_context.action_class("user")\nclass WindowsActions:\n\t'
mac user context class: 'mac_context = Context()\nmac_context.matches = "os: mac"\n@mac_context.action_class("user")\nclass MacActions:\n\t'

italics: user.fire_chicken_insert_around_cursor("create_italic_text(", ")")

gater|get adder: user.fire_chicken_insert_around_cursor("getattr(", ")")
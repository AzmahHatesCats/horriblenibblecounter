extends Control
@onready var output_text = $MarginContainer/VBoxContainer/ScrollContainer/nibblesinthefile
@onready var file_select: FileDialog = $FileDialog
@onready var thefilename: Label = $MarginContainer/MarginContainer/thefilename
@onready var filenamestyle: PanelContainer = $MarginContainer/MarginContainer/filenamestyle

var file
var NOT_NIBBLES
var nibbles


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	filenamestyle.visible = false
	output_text.text = "Your nibbles count will be here, i reckon"

func _on_selectfile_pressed() -> void:
	file_select.popup_centered()


func _on_file_dialog_file_selected(path: String) -> void:
	file = FileAccess.open(path,FileAccess.READ)
	thefilename.text = path.get_file()


func _on_file_dialog_canceled() -> void:
	output_text.text = "You didn't select a file, so no nibbles will be read for you"


func _on_nibble_pressed() -> void:
	if file ==null:
		output_text.text = "What file do I have to count?"
		return
	else:
		NOT_NIBBLES = file.get_length()
		nibbles = NOT_NIBBLES*2	
		output_text.text = str(nibbles)
		filenamestyle.visible = true
		file.close()

extends Control

@onready var score: float = 0.0
@onready var value: float = 10.0
@onready var story_label: Label = %Story_Label

@onready var top_button: Button = $GridContainer/Top_Button
@onready var bottom_button: Button = $GridContainer/Bottom_button
@onready var sprite_2d: Sprite2D = $Sprite2D


func _ready() -> void:
	story_label.text = start_string
	top_button.text = TB_SS
	bottom_button.text = BB_SS
	score = 0.0
	value = 10.0

func _on_top_button_button_up() -> void:
	if score == 0.0:						##ring the doorbell
		story_label.text = LS_scoreN10
		top_button.text = TB_scoreN10
		bottom_button.text = BB_scoreN10
		score -= value   				## score = -10
		value = 5.0
	elif score == -10:
		story_label.text = LS_scoreN15
		top_button.text = TB_scoreN15
		bottom_button.text = BB_scoreN15
		score -= value 					## score = -5
		value = 2.5 
	elif score == -5:
		story_label.text = LS_scoreN7c5
		top_button.text = TB_scoreN7c5
		bottom_button.text = BB_scoreN7c5
		score -= 2.5 						## -2.5
	elif score == -2.5:
		story_label.text = LS_scoreN7c5
		top_button.text = TB_scoreN7c5
		bottom_button.text = BB_scoreN7c5
		score -= value 							## score = -3.75
		value = 10 
	elif score == -15:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == 10:
		story_label.text = LS_score5
		top_button.text = TB_score5
		bottom_button.text = BB_score5
		score -= value 						##score = 12.5
		value = 2.5
	elif score == 5:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == -4.25:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == -1.25:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == 15:
		story_label.text = LS_score12c5
		top_button.text = TB_score12c5
		bottom_button.text = BB_score12c5
		score -= value 						##score = 12.5
		value = 1.25
	elif score ==12.5:
		story_label.text = LS_score5
		top_button.text = TB_score5
		bottom_button.text = BB_score5
		score -= value 						##score = 12.5
		value = 2.5
	elif score == 17.5:
		story_label.text = LS_score16c25
		top_button.text = TB_scoreN15
		bottom_button.text = BB_scoreN15
		score = -4.25
	elif score == 13.75:
		story_label.text = LS_finalLose
		top_button.text = TB_scoreN15
		bottom_button.text = BB_scoreN15
		score = -4.25
	elif score == 100:
		get_tree().quit()

func _on_bottom_button_pressed() -> void:
	if score == 0.0:						## enter silently 
		story_label.text = LS_score10
		top_button.text = TB_score10
		bottom_button.text = BB_score10
		score += value 						## score = 10 
		value =	5
	elif score == -4.25:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == -10:
		story_label.text = LS_scoreN5
		top_button.text = TB_scoreN5
		bottom_button.text = BB_scoreN5
		score += value 						## score = 15 
		value = 2.5
	elif score == -15:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == -5:
		story_label.text = LS_scoreN2c5
		top_button.text = TB_scoreN2c5
		bottom_button.text = BB_scoreN2c5
		score += value 						## score = -2.5
		value = 1.25
	elif score == 10:
		story_label.text = LS_score15
		top_button.text = TB_score15
		bottom_button.text = BB_score15
		score += value							##score = 15
		value = 2.5
	elif score == 5:
		story_label.text =start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS
		score = 0.0
		value = 10.0
	elif score == 15:
		story_label.text = LS_score17c5
		top_button.text = TB_score17c5
		bottom_button.text = BB_score17c5
		score = 17.5
		value = 1.25
	elif score == 17.5:
		story_label.text = LS_score13c5
		top_button.text = TB_scoreN15
		bottom_button.text = BB_scoreN15
		score = -4.25
	elif score == 12.5:
		story_label.text = LS_score13c75
		top_button.text = TB_score13c75
		bottom_button.text = BB_score13c75
		score =  13.75
		value = 0.635
	elif score == 13.75:
		story_label.text = LS_win
		top_button.text = TB_win
		bottom_button.text = BB_win
		score = 100
		value = 10
	elif score == 100:
		story_label.text = start_string
		top_button.text = TB_SS
		bottom_button.text = BB_SS



## -------------------------------------------------------------
## strings

##start 0
var start_string: String = "You seem to have mindlessly wondered to what looks to be an occupied house. \nNone of the lights are on but while observing the house you see the occasional shadow in the window. \nThey dont seem to be human? "
var TB_SS: String = "Do you ring the doorbell?"
var BB_SS: String = "Or do you enter silently?"

##rung the doorbell -10 if score = 0
var LS_scoreN10: String = "The doorbell seems normal? But it is in surprisingly good condition compared to the rest of the house, like it barely gets used. \n  A second goes by before you here three distinctly differnt barks folowed by three dogs running to the door. \n In the left window you see an average sized lab, with his water bowl in his mouth? \n In the right window Is a giant bull mastiff staring at you in confusion with a tiny french bull dog climbing on him. \n The small dog has murderus intent written in his eyes."
var TB_scoreN10: String = "do you open the door?"
var BB_scoreN10: String = "or do you wait?"

## open the door after ringing the bell -15
var LS_scoreN15: String = "You go inside while being filled with excitement over being able to meet 3 new dogs! \n This feeling quickly turns into terror as the smallest of the three dogs tears you to shreds like the vicious beast that he is. \n 
		GAME OVER \n but you did enjoy the company of the other two dogs."
var TB_scoreN15: String = "Do you try again?"
var BB_scoreN15: String = "Or do you try again but different button?"

## chose ot wait if score = -5
var LS_scoreN5: String = "The two bigger dogs lost interest and seem to have left, but the smallest one remains. \n Youre think that the small one can't possibley put up that much of a fight."
var TB_scoreN5: String = "do you open the door?"
var BB_scoreN5: String = "or do you wait even longer?"

## chose to wait again -2.5 
var LS_scoreN2c5: String = "The last dog seems to have left, now theres no sign of any dogs having been agressive towards you."
var TB_scoreN2c5: String = "Do you open the door?"
var BB_scoreN2c5: String = "Or do you choose to wait it out some more?"

## finally open the door -1.75
var LS_scoreN7c5: String = "You finally enter the house, but the excitment does not last long. \n The smallest of the three dogs has taken his newest victem. \n
		GAME OVER."
var TB_scoreN7c5: String = "do you try again?"
var BB_scoreN7c5: String = "or do you try again but different button?"





## entered silently 
var LS_score10: String = "You choose to go in quitely, smart move you think to yourself. \n Infront of you is a path to the kitchen and stairs leading to the second floor."
var TB_score10: String = "Do you go into the kitchen?"
var BB_score10: String = "Or do you go upstairs?"

## go up the stairs		if score == 10
var LS_score15: String = "When you get to the top of the stairs you see a chocolate lab laying down at the end of the hallway. \n He seems to be waiting at a door, but why? \n theres also a room to your left."
var TB_score15: String = "do you attempt to give the dog belly rubs?"
var BB_score15: String = "Or do you go into the room to your left?"

## go to the kitchen 
var LS_score5: String = "When you enter the kitchen the bull mastiff and french bull dog quickly notice your presenense. \n 
	GAME OVER. \n Atleast you died whith the lovely sound of a dog barking. "
var TB_score5: String ="Do you want to play again?"
var BB_score5: String ="or do you want to play again"


## give the dog a belly rub 		if score == 15
##yes 
var LS_score12c5: String ="as you walk closer the dog starts to wag his tail and lay over on his back \n His belly is nice and soft. He seems very happy now that he's gotten a belly rub. \n but now you see stairs leading to the kitchen."
var TB_score12c5: String ="do you go down the stairs that lead to the kitchen?"
var BB_score12c5: String ="Or do you go back to the door on the left of the stairs?"
## no 
var LS_score17c5: String ="you go into the bathroom and find that you need to use the toilet."
var TB_score17c5: String = "do you flush?"
var BB_score17c5: String = "or do you just leave the bathroom?"

var LS_score16c25: String = "When you leave the bathroom theres three dogs standing infront of you. \n Before you can analyze what they look like the small one is already done with you. \n 
	GAME OVER. \n But atleat you fealt some relief before passing"

## don't flush, no pet dog 
var LS_score13c5: String = "you think not flushing is a smart move as to not dissturb what is inside this house. \nBut as you open the door you relize your effors were futile. \n 
	GAME OVER \n What Killed You? who knows, but you relieved yourself atleast."


## pet dog then go bathroom, if score == 12.5
var LS_score13c75: String = "You go into the room and notice that it's a bathroom.\nGOOD NEWS!"
var TB_score13c75: String = "do you flush?"
var BB_score13c75: String = "or do you just leave the bathroom?"

##final lose
var LS_finalLose: String = "you see only two dogs infront standing there when you leave the bathroom.\n 
	GAME OVER \n Why was the cholate lab not there in the end?"


## win
var LS_win: String = "After achieving the goal that you sent out to achieve your ready to leave. \nAnd it seems that you have a new choclate lab companian aswell.\n YOU WIN."
var TB_win: String = "Exit the game?"
var BB_win: String = "or play again. "

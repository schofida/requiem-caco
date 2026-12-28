scriptName REQ_CACO_SlowFall extends ActiveMagicEffect

;-- Properties --------------------------------------

;-- Variables ---------------------------------------
Float Jumpheight
;-- Functions ---------------------------------------

; Skipped compiler generated GotoState

function OnEffectStart(Actor akTarget, Actor akCaster)

	if akTarget == game.GetPlayer()
		Jumpheight = game.GetGameSettingFloat("fJumpHeightMin")
		game.SetGameSettingfloat("fJumpHeightMin", Jumpheight + 150 as Float)
	endIf
endFunction

function OnEffectFinish(Actor akTarget, Actor akCaster)

	if akTarget == game.GetPlayer()
		game.SetGameSettingfloat("fJumpHeightMin", Jumpheight)
	endIf
endFunction
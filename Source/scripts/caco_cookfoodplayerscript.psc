Scriptname CACO_CookFoodPlayerScript extends ReferenceAlias  

keyword property CraftingCookpot auto
keyword property BYOHCraftingOven auto
keyword property UsesCookingSkill auto
Actor Property PlayerRef Auto
ObjectReference furn
keyword property NoExperience auto
GlobalVariable Property PlayerCookingSkillLVL Auto
GlobalVariable Property PlayerCookingSkillRank Auto
GlobalVariable Property PlayerCookingXPMult Auto
GlobalVariable Property PlayerCookingXP Auto
GlobalVariable Property CookingXPEnabled Auto
GlobalVariable Property XPNotifications Auto

Int CurrentLvl
Float XPMult = 1.0 
Float PlayerXP
Message Property MasterMessage Auto
Message Property ExpertMessage Auto
Message Property AdeptMessage Auto
Message Property ApprenticeMessage Auto
bool XPEnabled
bool NotificationsEnabled
bool MasterMSG
bool ExpertMSG
bool AdeptMSG
bool ApprenticeMSG
Formlist Property CookFormlist1 Auto
Formlist Property CookFormlist2 Auto
Formlist Property CookFormlist3 Auto

bool AdditionalWater
GlobalVariable Property CACO_CookingInit Auto
GlobalVariable Property CACO_ModiNeedInst Auto
Formlist Property CACO_CraftingPortionList_Waterskin Auto
Formlist Property CACO_CraftingPortionList_Water Auto
Formlist Property CACO_CraftingPortionList_FlourWheat Auto
Formlist Property CACO_CraftingPortionList_FlourBarley Auto
Formlist Property CACO_CraftingPortionList_Salt Auto
Formlist Property CACO_CraftingPortionList_WineAltoBlanc Auto
Formlist Property CACO_CraftingPortionList_WineAltoNoir Auto
Formlist Property CACO_CraftingPortionList_WineVillageRed Auto
Formlist Property CACO_CraftingPortionList_WineVillageWhite Auto
Formlist Property CACO_CraftingPortionList_Oil Auto
Formlist Property CACO_CraftingPortionList_Vinegar Auto
MiscObject Property WaterToken Auto
MiscObject Property FlourWheatToken Auto
MiscObject Property FlourBarleyToken Auto
MiscObject Property SaltToken Auto
MiscObject Property AltoRedToken Auto
MiscObject Property AltoWhiteToken Auto
MiscObject Property VillageRedToken Auto
MiscObject Property VillageWhiteToken Auto
MiscObject Property OilToken Auto
MiscObject Property VinegarToken Auto
CACO_CookFoodQuestScript Property CACO_CookingQuest00 auto
CACO_CookFoodQuestScript01 Property CACO_CookingQuest01 auto
CACO_CookFoodQuestScript02 Property CACO_CookingQuest02 auto
CACO_CookFoodQuestScript03 Property CACO_CookingQuest03 auto
CACO_CookFoodQuestScript04 Property CACO_CookingQuest04 auto
CACO_CookFoodQuestScript05 Property CACO_CookingQuest05 auto
CACO_CookFoodQuestScript06 Property CACO_CookingQuest06 auto
CACO_CookFoodQuestScript06 Property CACO_CookingQuest07 auto
CACO_CookFoodQuestScript06 Property CACO_CookingQuest08 auto

Event OnInit()
	CookingXPEnabled = Game.GetFormFromFile(0x01CCA031, "Update.esm") as GlobalVariable
	NoExperience = Game.GetFormFromFile(0x01CCA001, "Update.esm") as Keyword
	PlayerCookingSkillLVL = Game.GetFormFromFile(0x01CCA030, "Update.esm") as GlobalVariable
	GoToState("")
EndEvent

Event OnPlayerLoadGame() 
	GoToState("")
EndEvent

Event OnSit(ObjectReference akFurniture)
	if akFurniture.HasKeyWord(CraftingCookpot) || akFurniture.HasKeyWord(BYOHCraftingOven) || akFurniture.HasKeyWord(UsesCookingSkill)
		CACO_CookingInit.SetValue(1)
		CurrentLvl = PlayerCookingSkillLVL.GetValue() as int
		XPMult = PlayerCookingXPMult.GetValue() as float
		if XPMult == 0
			XPMult = 1
		endif
		PlayerXP  = PlayerCookingXP.GetValue() as float
		if CookingXPEnabled.GetValue() > 0
			XPEnabled =  true
		else 
			XPEnabled = false
		endif
		If XPNotifications.GetValue() > 0
			NotificationsEnabled =  true
		else 
			NotificationsEnabled = false
		endif
		DivideIntoPortions(CACO_CraftingPortionList_Salt, SaltToken)
		if CACO_ModiNeedInst.GetValue() == 1 && (PlayerRef.GetItemCount(CACO_CraftingPortionList_Waterskin) >= 1)
			PortionWaterskin(CACO_CraftingPortionList_Waterskin, WaterToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_Water) >= 1)
			CACO_CookingQuest00.DivideIntoPortions(CACO_CraftingPortionList_Water, WaterToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_FlourWheat) >= 1)
			CACO_CookingQuest01.DivideIntoPortions(CACO_CraftingPortionList_FlourWheat, FlourWheatToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_FlourBarley) >= 1)
			CACO_CookingQuest02.DivideIntoPortions(CACO_CraftingPortionList_FlourBarley, FlourBarleyToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_WineAltoNoir) >= 1)
			CACO_CookingQuest03.DivideIntoPortions(CACO_CraftingPortionList_WineAltoNoir, AltoRedToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_WineAltoBlanc) >= 1)
			CACO_CookingQuest04.DivideIntoPortions(CACO_CraftingPortionList_WineAltoBlanc, AltoWhiteToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_WineVillageRed) >= 1)
			CACO_CookingQuest05.DivideIntoPortions(CACO_CraftingPortionList_WineVillageRed, VillageRedToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_WineVillageWhite) >= 1)
			CACO_CookingQuest06.DivideIntoPortions(CACO_CraftingPortionList_WineVillageWhite, VillageWhiteToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_Oil) >= 1)
			CACO_CookingQuest07.DivideIntoPortions(CACO_CraftingPortionList_Oil, OilToken)
		endif
		if (PlayerRef.GetItemCount(CACO_CraftingPortionList_Vinegar) >= 1)
			CACO_CookingQuest08.DivideIntoPortions(CACO_CraftingPortionList_Vinegar, VinegarToken)
		endif
		furn = akFurniture	
		GoToState("Cooking")
		;debug.notification("Cooking initialization finished")
		CACO_CookingInit.SetValue(0)
	else
		GoToState("")
		furn = none
	endIf
EndEvent

Event OnGetUp(ObjectReference akFurniture)
	if (akFurniture.HasKeyWord(CraftingCookpot) || akFurniture.HasKeyWord(BYOHCraftingOven) || akFurniture.HasKeyWord(UsesCookingSkill)) && furn != none
		furn = none
		GoToState("")
		if (PlayerRef.GetItemCount(FlourWheatToken) >= 1)		
			CACO_CookingQuest01.RecombinePortions(CACO_CraftingPortionList_FlourWheat, FlourWheatToken)
		endif
		if (PlayerRef.GetItemCount(FlourBarleyToken) >= 1)	
			CACO_CookingQuest02.RecombinePortions(CACO_CraftingPortionList_FlourBarley, FlourBarleyToken)		
		endif
		if (PlayerRef.GetItemCount(AltoRedToken) >= 1)	
		CACO_CookingQuest03.RecombinePortions(CACO_CraftingPortionList_WineAltoNoir, AltoRedToken)
		endIf
		if (PlayerRef.GetItemCount(AltoWhiteToken) >= 1)	
			CACO_CookingQuest04.RecombinePortions(CACO_CraftingPortionList_WineAltoBlanc, AltoWhiteToken)
		endif
		if (PlayerRef.GetItemCount(VillageRedToken) >= 1)	
			CACO_CookingQuest05.RecombinePortions(CACO_CraftingPortionList_WineVillageRed, VillageRedToken)
		endif
		if (PlayerRef.GetItemCount(VillageWhiteToken) >= 1)	
			CACO_CookingQuest06.RecombinePortions(CACO_CraftingPortionList_WineVillageWhite, VillageWhiteToken)
		endif
		if (PlayerRef.GetItemCount(OilToken) >= 1)	
			CACO_CookingQuest07.RecombinePortions(CACO_CraftingPortionList_Oil, OilToken)
		endif
		if (PlayerRef.GetItemCount(VinegarToken) >= 1)	
			CACO_CookingQuest08.RecombinePortions(CACO_CraftingPortionList_Vinegar, VinegarToken)
		endif
		if (PlayerRef.GetItemCount(SaltToken) >= 1)	
			RecombinePortions(CACO_CraftingPortionList_Salt, SaltToken)	
		endif
		If (PlayerRef.GetItemCount(WaterToken) >= 1)	
			if CACO_ModiNeedInst.GetValue() == 1
				RecombineWaterskin(CACO_CraftingPortionList_Waterskin, WaterToken)
			else
				CACO_CookingQuest00.RecombinePortions(CACO_CraftingPortionList_Water, WaterToken)
			endif
		Endif		
		PlayerCookingSkillLVL.SetValue(CurrentLvl)
		PlayerCookingXP.SetValue(PlayerXP)
		if CurrentLvl > 100
			PlayerCookingSkillRank.SetValue(4)
		elseif CurrentLvl > 75
			PlayerCookingSkillRank.SetValue(3)
		elseif CurrentLvl >50 
			PlayerCookingSkillRank.SetValue(2)	
		elseif CurrentLvl > 25
			PlayerCookingSkillRank.SetValue(1)		
		endif
	endif
endEvent

State Cooking
Event OnItemAdded(Form akBaseItem, Int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer)
	if furn == none
		GoToState("")
	elseif  XPEnabled &&  akItemReference == none && akSourceContainer == none && aiItemCount >= 1 && (akBaseItem.GetType() == 46)
	Potion NewPotion = akBaseItem as potion
		if  NewPotion.IsFood() && !NewPotion.HasKeyWord(NoExperience)	
			float NewXP = (akBaseItem.GetGoldValue()) * XPMult * 0.3			;added x0.3 multiplier in version 1.2
			if CookFormlist3.HasForm(akBaseItem)
				If NewXP < 1
					NewXP = 1
				endif
			elseif CookFormlist2.HasForm(akBaseItem)
				NewXP = (NewXP * 2.0) as float 
				CookFormlist3.AddForm(akBaseItem)
			elseif CookFormlist1.HasForm(akBaseItem)
				NewXP = (NewXP * 3.0) as float 
				CookFormlist2.AddForm(akBaseItem)
			else
				NewXP = (NewXP * 4.0) as float 
				CookFormlist1.AddForm(akBaseItem)
			endif
			if NotificationsEnabled
				Debug.Notification("Cooking experience increased by " + NewXP as int + " points.")
			endif	
			PlayerXP = (PlayerXP + NewXP) as float
			float NextLevel = ((math.pow(CurrentLvl, 1.95) as float) * 0.25 + 150) as float
			if PlayerXP >= NextLevel
				CurrentLvl = CurrentLvl + 1
			endif
			if CurrentLvl > 100 && !MasterMSG
				;MasterMessage.Show()
				PlayerCookingSkillLVL.SetValue(CurrentLvl)
				PlayerCookingSkillRank.SetValue(4)
				MasterMSG = true
			elseif CurrentLvl > 75 && !ExpertMSG
				;ExpertMessage.Show()
				PlayerCookingSkillLVL.SetValue(CurrentLvl)		
				PlayerCookingSkillRank.SetValue(3)
				ExpertMSG = true
			elseif CurrentLvl >50 && !AdeptMSG
				;AdeptMessage.Show()
				PlayerCookingSkillLVL.SetValue(CurrentLvl)
				PlayerCookingSkillRank.SetValue(2)	
				AdeptMSG = true
			elseif CurrentLvl > 25 && !ApprenticeMSG
				;ApprenticeMessage.Show()
				PlayerCookingSkillLVL.SetValue(CurrentLvl)
				PlayerCookingSkillRank.SetValue(1)		
				ApprenticeMSG = true
			endif
		endif	
	endif	
EndEvent
EndState

Function DivideIntoPortions(formlist PortionList, miscobject PortionToken)
	Int iIndex = PortionList.GetSize() as int
	While iIndex
		iIndex -= 1
		Form  MainItem = PortionList.GetAt(iIndex) as Form
		Int MainNum = PlayerRef.GetItemCount(MainItem)
		If MainNum >= 1
			PlayerRef.RemoveItem(MainItem, MainNum, true)
			PlayerRef.AddItem(PortionToken, (MainNum * iIndex) as int, true)
		endif
	endWhile
EndFunction

Function RecombinePortions(formlist PortionList, miscobject PortionToken)
	Int NumPortions = PlayerRef.GetItemCount(PortionToken)
	Int iIndex = PortionList.GetSize() as int
	While (NumPortions > 0)
		iIndex -= 1
		Int MainNum = (NumPortions / iIndex) as int
		If (MainNum >= 1)
			PlayerRef.RemoveItem(PortionToken, (MainNum * iIndex) as int, true)		
			Form MainItem = PortionList.GetAt(iIndex) as Form
			PlayerRef.AddItem(MainItem, MainNum, true)		
			NumPortions = PlayerRef.GetItemCount(PortionToken)
		endif	
	endWhile
EndFunction


Function PortionWaterskin(formlist PortionList, miscobject PortionToken)
	Int iIndex = PortionList.GetSize() as int
	Form EmptySkin = PortionList.GetAt(0) as Form
	While iIndex
		iIndex -= 1
		Form MainItem = PortionList.GetAt(iIndex) as Form
		Int MainNum = PlayerRef.GetItemCount(MainItem)
		If MainNum >= 1
			PlayerRef.RemoveItem(MainItem, MainNum, true)
			PlayerRef.AddItem(PortionToken, (MainNum * iIndex) as int, true)
			PlayerRef.AddItem(EmptySkin, MainNum, true)
		endif	
	endWhile
EndFunction

Function RecombineWaterskin(formlist PortionList, miscobject PortionToken)
	Int NumPortions = PlayerRef.GetItemCount(PortionToken)
	Int iIndex = PortionList.GetSize() as int
	Form EmptySkin = PortionList.GetAt(0) as Form
	Int EmptyNum = PlayerRef.GetItemCount(EmptySkin)
	Int MaxFill = EmptyNum * (iIndex - 1)							;added -1 in version 1.2
	if MaxFill < NumPortions
		NumPortions = MaxFill
		AdditionalWater = true
	else
		AdditionalWater = false
	endif
	While (NumPortions > 0) 
		iIndex -= 1
		Int MainNum = (NumPortions / iIndex) as int
		If (MainNum >= 1)
			PlayerRef.RemoveItem(PortionToken, (MainNum * iIndex) as int, true)		
			Form MainItem = PortionList.GetAt(iIndex) as Form
			PlayerRef.AddItem(MainItem, MainNum, true)		
			PlayerRef.RemoveItem(EmptySkin, MainNum, true)	
			NumPortions = NumPortions - ((MainNum * iIndex) as int)
		endif	
	endWhile
	if AdditionalWater
		CACO_CookingQuest00.RecombinePortions(CACO_CraftingPortionList_Water, WaterToken)
	endif
EndFunction

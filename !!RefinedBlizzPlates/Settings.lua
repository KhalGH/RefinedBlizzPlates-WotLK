
local AddonFile, RBP = ... -- namespace
local L = RBP.L

if C_NamePlate and C_NamePlate.GetNamePlateForUnit then
	RBP.hasModernEngine = true
	RBP.hasLegacyStacking = GetCVar("nameplateOriginPos") ~= nil
	RBP.hasModernStacking = GetCVar("nameplatePlacement") ~= nil
	RBP.hasClickboxModifier = GetCVar("nameplateHitboxAnchor") ~= nil
	RBP.hasNontargetCastBars = GetCVar("nameplateCastBars") ~= nil
end

------------- Database -------------
RBP.default = {}
RBP.default.profile = {}
RBP.dbp = RBP.default.profile

-------------------- Default Settings --------------------
RBP.dbp.globalScale = 1    -- Global scale for nameplates
RBP.dbp.globalOffsetX = 0  -- Global offset X for nameplates
RBP.dbp.globalOffsetY = 21 -- Global offset Y for nameplates
RBP.dbp.targetScale = 1    -- Target scale factor
RBP.dbp.friendlyScale = 1  -- Friendly scale factor
-- Non-target
RBP.dbp.nonTargetAlpha_enemy = 0.5
RBP.dbp.nonTargetAlpha_friendly = 0.5
RBP.dbp.nonTargetAlpha_barless = 0.5
RBP.dbp.nonTargetAlpha_totem = 0.5
-- Box Selection Space
RBP.dbp.clickboxWidthFactor = 1
RBP.dbp.clickboxHeightFactor = 1
RBP.dbp.friendlyClickthrough = false -- Disables clickbox on friendly nameplates
RBP.dbp.showClickbox = false
RBP.dbp.clickboxCombatResize = true
-- Misc Settings
RBP.dbp.levelFilter = 1    -- Minimum unit level to show its nameplate
RBP.dbp.LDWfix = false      -- Hide nameplates when controlled by LDW
-- Clamping
RBP.dbp.clampTarget = false
RBP.dbp.clampBoss = false
RBP.dbp.upperborder = 35
-- Enhanced Stacking
RBP.dbp.stackingEnabled = false
RBP.dbp.disableCollisions = false
RBP.dbp.xspace = 130
RBP.dbp.yspace = 15
RBP.dbp.yspeed = 210
RBP.dbp.originpos = 0
RBP.dbp.friendlyStackOffset = false
RBP.dbp.FreezeMouseover = false
RBP.dbp.stackingInInstance = false
-- Depth Perspective
RBP.dbp.depthScaling = false
RBP.dbp.depthPivot = 80
RBP.dbp.minScaleFactor = 0.25
RBP.dbp.depthFading = false
RBP.dbp.depthFadeStart = 90
RBP.dbp.depthFadeRange = 30
RBP.dbp.fadeNPCs = false
RBP.dbp.fadePlateBuffs = true
-- Name Text
RBP.dbp.nameText_hide = false
RBP.dbp.nameText_font = RBP.RefinedFontKey
RBP.dbp.nameText_size = 7.5
RBP.dbp.nameText_outline = ""
RBP.dbp.nameText_anchor = "CENTER"
RBP.dbp.nameText_offsetX = 0
RBP.dbp.nameText_offsetY = 0
RBP.dbp.nameText_width = 85 -- max text width before truncation (...)
RBP.dbp.nameText_color = {1, 1, 1} -- white
RBP.dbp.nameText_classColorFriends = false
RBP.dbp.nameText_classColorEnemies = false
RBP.dbp.nameText_reactionColorNPCs = false
-- Level Text
RBP.dbp.levelText_hide = true
RBP.dbp.levelText_font = RBP.RefinedFontKey
RBP.dbp.levelText_size = 11.5
RBP.dbp.levelText_outline = ""
RBP.dbp.levelText_anchor = "Right"
RBP.dbp.levelText_offsetX = 0
RBP.dbp.levelText_offsetY = 0
-- ArenaID Text
RBP.dbp.ArenaIDText_show = true
RBP.dbp.ArenaIDText_font = RBP.RefinedFontKey
RBP.dbp.ArenaIDText_size = 10.5
RBP.dbp.ArenaIDText_outline = "OUTLINE"
RBP.dbp.ArenaIDText_anchor = "Right"
RBP.dbp.ArenaIDText_offsetX = 0
RBP.dbp.ArenaIDText_offsetY = 0
RBP.dbp.ArenaIDText_color = {1, 1, 1} -- white
RBP.dbp.ArenaIDText_HideLevel = true
RBP.dbp.ArenaIDText_HideName = false
-- PartyID Text
RBP.dbp.PartyIDText_show = true
RBP.dbp.PartyIDText_color = {1, 1, 1} -- white
RBP.dbp.PartyIDText_HideLevel = true
RBP.dbp.PartyIDText_HideName = false
-- HealthBar
RBP.dbp.healthBar_border = "Refined"
RBP.dbp.healthBar_friendlyPlayerTex = "KhalBar"
RBP.dbp.healthBar_hostilePlayerTex = "KhalBar"
RBP.dbp.healthBar_friendlyNPCTex = "KhalBar"
RBP.dbp.healthBar_npcTex = "KhalBar"
RBP.dbp.healthBar_borderColor = {0.816, 0.675, 0, 1}
RBP.dbp.healthBar_progressiveTexCrop = false
RBP.dbp.healthBar_bgTex = "KhalBar"
RBP.dbp.healthBar_bgColor = {0, 0, 0}
RBP.dbp.healthBar_bgAlpha = 0.5
-- Glows
RBP.dbp.showTargetHighlight = false
RBP.dbp.showTargetGlowBorder = true
RBP.dbp.targetGlow_Gradient = true
RBP.dbp.targetGlow_Color = {1, 1, 0}
RBP.dbp.targetGlow_Alpha = 1
RBP.dbp.targetHighlight_Color = {1, 1, 1}
RBP.dbp.targetHighlight_Alpha = 0.2
RBP.dbp.showMouseoverGlowBorder = true
RBP.dbp.mouseoverGlow_Color = {1, 1, 1}
RBP.dbp.mouseoverGlow_Alpha = 1
-- Health Text
RBP.dbp.healthText_hide = false
RBP.dbp.healthText_font = RBP.RefinedFontKey
RBP.dbp.healthText_size = 7.5
RBP.dbp.healthText_outline = ""
RBP.dbp.healthText_anchor = "RIGHT"
RBP.dbp.healthText_offsetX = 0
RBP.dbp.healthText_offsetY = 0
RBP.dbp.healthText_color = {1, 1, 1} -- white
RBP.dbp.healthText_format = 1
RBP.dbp.healthText_hideMax = true
-- Colors
RBP.dbp.healthBar_hostileColor = {0.99999780301005, 0, 0}
RBP.dbp.healthBar_neutralColor = {0.99999780301005, 0.99999779462814, 0}
RBP.dbp.healthBar_friendlyNPCColor = {0, 0.99999779462814, 0}
RBP.dbp.healthBar_friendlyPlayerColor = {0, 0, 0.99999779462814}
RBP.dbp.healthBar_friendColor = {0, 0, 0.99999779462814}
RBP.dbp.healthBar_friendClassColor = false
RBP.dbp.healthBar_classColors = {
	DEATHKNIGHT	= {0.768625762313600, 0.117646798491480, 0.227450475096700},
	DRUID		= {0.999997803010050, 0.486273437738420, 0.039215601980686},
	HUNTER		= {0.666665202006700, 0.827449142932890, 0.447057843208310},
	MAGE		= {0.407842241227630, 0.799998223781590, 0.937252819538120},
	PALADIN		= {0.956860642880200, 0.549018383026120, 0.729410171508790},
	PRIEST		= {0.999997803010050, 0.999997794628140, 0.999997794628140},
	ROGUE		= {0.999997803010050, 0.956860661506650, 0.407842248678210},
	SHAMAN		= {0.000000000000000, 0.439214706420900, 0.866664767265320},
	WARLOCK		= {0.576469321735200, 0.509802818298340, 0.788233578205110},
	WARRIOR		= {0.776468882337210, 0.607841789722440, 0.427450031042100},
}
local classColorArgs = {}
for i, class in ipairs({"DEATHKNIGHT", "DRUID", "HUNTER", "MAGE", "PALADIN", "PRIEST", "ROGUE", "SHAMAN", "WARLOCK", "WARRIOR"}) do
	classColorArgs[class] = {order = i, type = "color", name = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class] or class, width = 0.97}
end
-- Low Health Coloring
RBP.dbp.lowHpColor_EnemyPlayers = false
RBP.dbp.lowHpColor_EnemyNPCs = false
RBP.dbp.lowHpColor_FriendlyPlayers = false
RBP.dbp.lowHpColor_FriendlyNPCs = false
RBP.dbp.lowHpColor_threshold = 0.25
RBP.dbp.lowHpColor_color = {1, 0, 1}
-- Threat Overlay
RBP.dbp.enableAggroColoring = false
RBP.dbp.disableAggroOpenworld = true
RBP.dbp.aggroColor = {0.24, 0.64, 0.50}
RBP.dbp.gainingAggroColor = {0.36, 1.00, 0.82}
RBP.dbp.losingAggroColor = {0.7, 0.2, 0.4}
-- CastBar
RBP.dbp.castBar_style = "Same"
RBP.dbp.castBar_layout = "Wide"
RBP.dbp.castBar_layoutClean = "Compact"
RBP.dbp.castBar_offsetX = 0
RBP.dbp.castBar_offsetY = 0
RBP.dbp.castBar_Tex = "KhalBar"
RBP.dbp.castBar_progressiveTexCrop = false
RBP.dbp.castBar_color = {1, 0.7, 0}
RBP.dbp.castBar_channelingTex = "KhalBar"
RBP.dbp.castBar_channelingColor = {1, 0.7, 0}
RBP.dbp.castBar_protectedTex = "KhalBar"
RBP.dbp.castBar_protectedColor = {1, 0.7, 0}
RBP.dbp.castBar_showSpark = true
RBP.dbp.castBar_borderColor = {0.816, 0.675, 0}
RBP.dbp.castBar_channelingBorderColor = {0.816, 0.675, 0}
RBP.dbp.castBar_protectedBorderColor = {0.69, 0.722, 0.753}
RBP.dbp.castBar_bgTex = "KhalBar"
RBP.dbp.castBar_bgColor = {0, 0, 0}
RBP.dbp.castBar_bgAlpha = 0.5
RBP.dbp.castBar_forcedFading = false
RBP.dbp.castBar_completionTol = 0.05
RBP.dbp.castBar_completedTex = "KhalBar"
RBP.dbp.castBar_completedColor = {0, 1, 0}
RBP.dbp.castBar_failedTex = "KhalBar"
RBP.dbp.castBar_failedColor = {1, 0, 0}
-- Cast Text
RBP.dbp.castText_hide = false
RBP.dbp.castText_font = RBP.RefinedFontKey
RBP.dbp.castText_size = 7.5
RBP.dbp.castText_outline = ""
RBP.dbp.castText_anchor = "CENTER"
RBP.dbp.castText_offsetX = 0
RBP.dbp.castText_offsetY = 0
RBP.dbp.castText_width = 90 -- max text width before truncation (...)
RBP.dbp.castText_color = {1, 1, 1} -- white
-- Cast Timer Text
RBP.dbp.castTimerText_hide = false
RBP.dbp.castTimerText_font = RBP.RefinedFontKey
RBP.dbp.castTimerText_size = 7.2
RBP.dbp.castTimerText_outline = ""
RBP.dbp.castTimerText_anchor = "RIGHT"
RBP.dbp.castTimerText_offsetX = 0
RBP.dbp.castTimerText_offsetY = 0
RBP.dbp.castTimerText_color = {1, 1, 1} -- white
-- Cast Glow
RBP.dbp.castGlow_enable = true -- needs non-target castbars
RBP.dbp.castGlow_hostileColor = {1, 0, 0}
RBP.dbp.castGlow_friendlyColor = {0.25, 0.75, 0.25}
-- Elite Icon
RBP.dbp.eliteIcon_style = "Classic"
RBP.dbp.eliteIcon_widthScale = 1
RBP.dbp.eliteIcon_heightScale = 1
RBP.dbp.eliteIcon_anchor = "Left"
RBP.dbp.eliteIcon_offsetX = 0
RBP.dbp.eliteIcon_offsetY = 0
RBP.dbp.eliteIcon_color = {0.973, 0.910, 0.188}
-- Boss Icon
RBP.dbp.bossIcon_anchor = "Right"
RBP.dbp.bossIcon_offsetX = 0
RBP.dbp.bossIcon_offsetY = 0
RBP.dbp.bossIcon_size = 13
-- Raid Target Icon
RBP.dbp.raidTargetIcon_anchor = "Right"
RBP.dbp.raidTargetIcon_offsetX = 0
RBP.dbp.raidTargetIcon_offsetY = 0
RBP.dbp.raidTargetIcon_size = 22
RBP.dbp.raidTargetIcon_hide = false
-- Class Icon
RBP.dbp.classIcon_anchor = "Left"
RBP.dbp.classIcon_offsetX = 0
RBP.dbp.classIcon_offsetY = 0
RBP.dbp.classIcon_size = 21
RBP.dbp.showClassOnFriends = true
RBP.dbp.showClassOnEnemies = true
-- Combo Points
RBP.dbp.comboPoints_enable = false
RBP.dbp.comboPoints_size = 13
RBP.dbp.comboPoints_offsetX = 0
RBP.dbp.comboPoints_offsetY = 0
-- Barless Plate: Enable Filters
RBP.dbp.barlessPlate_filterBG = 3
RBP.dbp.barlessPlate_filterArena = 0
RBP.dbp.barlessPlate_filterPvE = 3
RBP.dbp.barlessPlate_filterOpenWorld = 3
RBP.dbp.barlessPlate_clickboxWidth = 80
RBP.dbp.barlessPlate_clickboxHeight = 20
local BarlessPlateFilterValues = {
	[0] = L["Disabled"],
	[1] = L["NPCs"],
	[2] = L["Players"],
	[3] = L["Players and NPCs"],
}
local function IsBarlessPlateDisabled()
	return RBP.dbp.barlessPlate_filterPvE == 0 and RBP.dbp.barlessPlate_filterBG == 0 and RBP.dbp.barlessPlate_filterArena == 0 and RBP.dbp.barlessPlate_filterOpenWorld == 0
end
-- Barless Plate: Target Settings
RBP.dbp.barlessPlate_excludeTarget = false
RBP.dbp.barlessPlate_targetGlowAlpha = 1
RBP.dbp.barlessPlate_targetGlowColor = {1, 0.75, 0}
RBP.dbp.barlessPlate_mouseoverGlowColor = {1, 1, 1}
RBP.dbp.barlessPlate_mouseoverGlowAlpha = 1
-- Barless Plate: Player Name Text
RBP.dbp.barlessPlate_showText = true
RBP.dbp.barlessPlate_textFont = RBP.BlizzFontKey
RBP.dbp.barlessPlate_textSize = 14
RBP.dbp.barlessPlate_textOutline = "OUTLINE"
RBP.dbp.barlessPlate_offset = 0
RBP.dbp.barlessPlate_textColor = {0.1, 0, 1}
RBP.dbp.barlessPlate_nameColorByHP = false
RBP.dbp.barlessPlate_classColors = true
-- Barless Plate: NPC Name Text
RBP.dbp.barlessPlate_showNPCtext = true
RBP.dbp.barlessPlate_NPCtextFont = RBP.RefinedFontKey
RBP.dbp.barlessPlate_NPCtextSize = 13
RBP.dbp.barlessPlate_NPCtextOutline = "OUTLINE"
RBP.dbp.barlessPlate_NPCoffset = 0
RBP.dbp.barlessPlate_NPCtextColor = {0, 1, 0.1}
RBP.dbp.barlessPlate_NPCnameColorByHP = false
-- Barless Plate: Player Health Text
RBP.dbp.barlessPlate_showHealthText = true
RBP.dbp.barlessPlate_healthTextAnchor = "Bottom"
RBP.dbp.barlessPlate_healthTextOffsetX = 0
RBP.dbp.barlessPlate_healthTextOffsetY = 0
RBP.dbp.barlessPlate_healthTextFont = RBP.RefinedFontKey
RBP.dbp.barlessPlate_healthTextSize = 11
RBP.dbp.barlessPlate_healthTextOutline = "OUTLINE"
-- Barless Plate: NPC Health Text
RBP.dbp.barlessPlate_showNPCHealthText = false
RBP.dbp.barlessPlate_NPChealthTextAnchor = "Bottom"
RBP.dbp.barlessPlate_NPChealthTextOffsetX = 0
RBP.dbp.barlessPlate_NPChealthTextOffsetY = 0
RBP.dbp.barlessPlate_NPChealthTextFont = RBP.RefinedFontKey
RBP.dbp.barlessPlate_NPChealthTextSize = 11
RBP.dbp.barlessPlate_NPChealthTextOutline = "OUTLINE"
-- Barless Plate: Raid Target Icon
RBP.dbp.barlessPlate_showRaidTarget = false
RBP.dbp.barlessPlate_raidTargetIconSize = 30
RBP.dbp.barlessPlate_raidTargetIconAnchor = "Top"
RBP.dbp.barlessPlate_raidTargetIconOffsetX = 0
RBP.dbp.barlessPlate_raidTargetIconOffsetY = 0
-- Barless Plate: Class Icon
RBP.dbp.barlessPlate_showClassIcon = false
RBP.dbp.barlessPlate_classIconSize = 32
RBP.dbp.barlessPlate_classIconAnchor = "Top"
RBP.dbp.barlessPlate_classIconOffsetX = 0
RBP.dbp.barlessPlate_classIconOffsetY = 0
-- Barless Plate: BG Healer Icon
RBP.dbp.barlessPlate_BGHiconSize = 36
RBP.dbp.barlessPlate_BGHiconAnchor = "Top"
RBP.dbp.barlessPlate_BGHiconOffsetX = 0
RBP.dbp.barlessPlate_BGHiconOffsetY = 0
-- Totem Plate
RBP.dbp.totemSize = 27 -- Size of the totem (or NPC) icon replacing the nameplate
RBP.dbp.totemOffset = 0 -- Vertical offset for totem icon
RBP.dbp.showTotemBorder = true -- Colors the totem border green (friendly) or red (enemy)
RBP.dbp.hideFriendlyTotem = false
RBP.dbp.totem_clickboxWidthFactor = 1
RBP.dbp.totem_clickboxHeightFactor = 1
RBP.dbp.totem_targetGlowColor = {1, 1, 0}
RBP.dbp.totem_targetGlowAlpha = 1
RBP.dbp.totem_mouseoverGlowColor = {1, 1, 1}
RBP.dbp.totem_mouseoverGlowAlpha = 1
RBP.dbp.TotemsCheck = { -- 1 = Icon, 0 = Hiden, false = nameplate
	["Cleansing Totem"] = 1,
	["Earth Elemental Totem"] = 1,
	["Earthbind Totem"] = 1,
	["Fire Elemental Totem"] = 1,
	["Grounding Totem"] = 1,
	["Mana Tide Totem"] = 1,
	["Tremor Totem"] = 1,
	["Windfury Totem"] = 1,
	["Wrath of Air Totem"] = 1,
	["Sentry Totem"] = 1,
	["Fire Resistance Totem"] = 1,
	["Flametongue Totem"] = 1,
	["Frost Resistance Totem"] = 1,
	["Healing Stream Totem"] = 1,
	["Mana Spring Totem"] = 1,
	["Magma Totem"] = 1,
	["Nature Resistance Totem"] = 1,
	["Searing Totem"] = 1,
	["Stoneclaw Totem"] = 1,
	["Stoneskin Totem"] = 1,
	["Strength of Earth Totem"] = 1,
	["Totem of Wrath"] = 1,
}
-- Blacklist
RBP.dbp.Blacklist = CopyTable(RBP.Blacklist)
local tmpNewName = ""

-------------------- Options Table --------------------
RBP.MainOptionTable = {
	name = "RefinedBlizzPlates",
	type = "group",
	childGroups = "tab",
	get = function(info)
        return RBP.dbp[info[#info]]
    end,
	set = function(info, val)
        RBP.dbp[info[#info]] = val
    end,
	args = {
		General = {
			order = 1,
			name = L["General"],
			type = "group",
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				general_header = {
					order = 2,
					type = "header",
					name = L["General Settings"],
				},
				lineBreak2 = {order = 3, type = "description", name = ""},
				lineBreak3 = {order = 4, type = "description", name = ""},
				globalScale = {
					order = 5,
					type = "range",
					name = L["Global Scale"],
					desc = L["Scales both the visual size and the clickbox of nameplates."],
					min = 0.5,
					max = 2.5,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllVirtualsScale()
						RBP:UpdateClickboxAttributes()
					end,
				},
				globalOffsetX = {
					order = 6,
					type = "range",
					name = L["Global Offset X"],
					desc = L["Affects only the nameplate's visual regions. The clickbox can't be moved using this feature."],
					min = -50,
					max = 50,
					step = 0.1,
					set = function(info, val)
						RBP.dbp.globalOffsetX = val
						RBP:UpdateAllShownPlates()
					end,
				},
				globalOffsetY = {
					order = 7,
					type = "range",
					name = L["Global Offset Y"],
					desc = L["Affects only the nameplate's visual regions. The clickbox can't be moved using this feature."],
					min = -50,
					max = 50,
					step = 0.1,
					set = function(info, val)
						RBP.dbp.globalOffsetY = val
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak4 = {order = 8, type = "description", name = ""},
				lineBreak5 = {order = 9, type = "description", name = ""},
				friendlyScale = {
					order = 10,
					type = "range",
					name = L["Friendly Scale Factor"],
					desc = L["Adjusts friendly nameplate scale, applied multiplicatively with the global scale. Affects the visual size and the clickbox."],
					min = 0.5,
					max = 1,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllVirtualsScale()
						RBP:UpdateClickboxAttributes()
					end,
				},
				targetScale = {
					order = 11,
					type = "range",
					name = L["Target Scale Factor"],
					desc = L["Adjusts the target nameplate’s scale, applied multiplicatively with the global scale."],
					min = 1,
					max = 1.5,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllVirtualsScale()
					end,
				},
				lineBreak6 = {order = 12, type = "description", name = ""},
				lineBreak7 = {order = 13, type = "description", name = ""},
				clickbox_header = {
					order = 14,
					type = "header",
					name = L["Clickbox"],
				},
				lineBreak8 = {order = 15, type = "description", name = ""},
				showClickbox = {
					order = 16,
					type = "toggle",
					name = L["Show Clickbox"],
					desc = L["Displays clickboxes for easier configuration. Recommended to adjust clickbox settings while out of combat."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllClickboxTextures()
						RBP:UpdateClickboxesDriver()
					end,
				},
				lineBreak9 = {order = 17, type = "description", name = ""},
				lineBreak10 = {order = 18, type = "description", name = ""},
				clickboxWidthFactor = {
					order = 19,
					type = "range",
					name = L["Nameplate Width Factor"],
					desc = L["Scales the nameplate clickbox relative to its original size."],
					min = 0.25,
					max = 2.5,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
				},
				clickboxHeightFactor = {
					order = 20,
					type = "range",
					name = L["Nameplate Height Factor"],
					desc = L["Scales the nameplate clickbox relative to its original size."],
					min = 0.25,
					max = 2.5,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
				},
				lineBreak11 = {order = 21, type = "description", name = ""},
				totem_clickboxWidthFactor = {
					order = 22,
					type = "range",
					name = L["Totem Width Factor"],
					desc = L["Scales the totem clickbox relative to its icon size."],
					min = 0.5,
					max = 2,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
				},
				totem_clickboxHeightFactor = {
					order = 23,
					type = "range",
					name = L["Totem Height Factor"],
					desc = L["Scales the totem clickbox relative to its icon size."],
					min = 0.5,
					max = 2,
					step = 0.01,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
				},
				lineBreak12 = {order = 24, type = "description", name = ""},
				barlessPlate_clickboxWidth = {
					order = 25,
					type = "range",
					name = L["Barless Width"],
					desc = L["Sets the barless plate clickbox size."],
					min = 20,
					max = 140,
					step = 1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				barlessPlate_clickboxHeight = {
					order = 26,
					type = "range",
					name = L["Barless Height"],
					desc = L["Sets the barless plate clickbox size."],
					min = 5,
					max = 35,
					step = 1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak13 = {order = 27, type = "description", name = ""},
				clickboxCombatResize = {
					order = 28,
					type = "toggle",
					name = L["Force in Combat"],
					desc = L["Forces nameplates that appear during combat to use the modified clickbox. May increase CPU usage in fights with many nameplates continuously appearing on screen."],
				},
				friendlyClickthrough = {
					order = 29,
					type = "toggle",
					name = L["Click-through Friendly Nameplates"],
					desc = L["Disable friendly nameplates clickboxes inside PvE and PvP instances."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
				},
				lineBreak14 = {order = 30, type = "description", name = ""},
				lineBreak15 = {order = 31, type = "description", name = ""},
				nonTargetAlpha_header = {
					order = 32,
					type = "header",
					name = L["Non-target Opacity"],
				},
				lineBreak16 = {order = 33, type = "description", name = ""},
				nonTargetAlpha_enemy = {
					order = 34,
					type = "range",
					name = L["Enemy Plate"],
					min = 0,
					max = 0.99,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllNonTargetAlpha()
					end,
				},
				nonTargetAlpha_friendly = {
					order = 35,
					type = "range",
					name = L["Friendly Plate"],
					min = 0,
					max = 0.99,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllNonTargetAlpha()
					end,
				},
				nonTargetAlpha_barless = {
					order = 36,
					type = "range",
					name = L["Barless Plate"],
					min = 0,
					max = 0.99,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllNonTargetAlpha()
					end,
				},
				nonTargetAlpha_totem = {
					order = 37,
					type = "range",
					name = L["Totems"],
					min = 0,
					max = 0.99,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllNonTargetAlpha()
					end,
				},
				lineBreak17 = {order = 38, type = "description", name = ""},
				lineBreak18 = {order = 39, type = "description", name = ""},
				clamp_header = {
					order = 40,
					type = "header",
					name =  L["Screen Clamping"],
					hidden = function() return RBP.hasModernStacking end,
				},
				lineBreak19 = {order = 41, type = "description", name = "", hidden = function() return RBP.hasModernStacking end},
				clampTarget = {
					order = 42,
					type = "toggle",
					name = L["Clamp Target"],
					desc = function()
						if RBP.hasLegacyStacking then
							return L["Prevents targeted nameplate from going above the top of the screen."]
						end
						return L["Prevents targeted enemy nameplate from going above the top of the screen."]
					end,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateWorldFrameHeight()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.hasLegacyStacking and not RBP.dbp.stackingEnabled end,
					hidden = function() return RBP.hasModernStacking end,			
				},
				clampBoss = {
					order = 43,
					type = "toggle",
					name = L["Clamp Bosses"],
					desc = L["Prevents boss nameplates inside instances from going above the top of the screen."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateWorldFrameHeight()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.hasLegacyStacking and not RBP.dbp.stackingEnabled end,
					hidden = function() return RBP.hasModernStacking end,	
				},
				upperborder = {
					order = 44,
					type = "range",
					name = L["Clamping Top Inset"],
					desc = L["Adjusts the distance below the top of the screen where clamped nameplates will stop."],
					min = 0,
					max = 200,
					step = 1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return (RBP.hasLegacyStacking and not RBP.dbp.stackingEnabled) or (not RBP.dbp.clampTarget and not RBP.dbp.clampBoss) end,
					hidden = function() return RBP.hasModernStacking end,
				},
				lineBreak20 = {order = 45, type = "description", name = "", hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end},
				lineBreak21 = {order = 46, type = "description", name = "", hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end},
				stacking_header = {
					order = 47,
					type = "header",
					name = L["Retail-like Stacking"],
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				lineBreak22 = {order = 48, type = "description", name = "", hidden = function() return RBP.hasModernStacking  or RBP.hasLegacyStacking end},
				stackingEnabled = {
					order = 49,
					type = "toggle",
					name = L["Enable"],
					desc = function()
						if RBP.hasLegacyStacking then
							return L["Your client uses AwesomeWotLK's persistent stacking/clamping system. Enabling RBP's clamping will override the client's stacking."]
						end
						return L["Simulates Retail's stacking on enemy nameplates with a visible health bar. This feature has a high CPU cost, so use it with discretion."]
					end,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateCVars()
						RBP:UpdateAllShownPlates()
					end,
					hidden = function() return RBP.hasModernStacking end,
				},
				disableCollisions = {
					order = 50,
					type = "toggle",
					name = L["Disable Collisions"],
					desc = L["Disables nameplate overlap resolution while preserving Vertical Offset and Clamping. Reduces CPU usage."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.stackingEnabled end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				lineBreak23 = {order = 51, type = "description", name = "", hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end},
				lineBreak24 = {order = 52, type = "description", name = "", hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end},
				xspace = {
					order = 53,
					type = "range",
					name = L["Collider Width"],
					desc = L["Sets the width of the virtual collider centered on each nameplate used to detect overlaps."],
					min = 0,
					max = 200,
					step = 1,
					disabled = function() return not RBP.dbp.stackingEnabled or RBP.dbp.disableCollisions end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				yspace = {
					order = 54,
					type = "range",
					name = L["Collider Height"],
					desc = L["Sets the height of the virtual collider centered on each nameplate used to detect overlaps."],
					min = 0,
					max = 50,
					step = 1,
					disabled = function() return not RBP.dbp.stackingEnabled or RBP.dbp.disableCollisions end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				yspeed = {
					order = 55,
					type = "range",
					name = L["Stacking Speed"],
					desc = L["Speed at which nameplates move to resolve overlaps."],
					min = 100,
					max = 320,
					step = 1,
					disabled = function() return not RBP.dbp.stackingEnabled or RBP.dbp.disableCollisions end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				originpos = {
					order = 56,
					type = "range",
					name = L["Vertical Offset"],
					desc = L["Vertically offsets the entire nameplate, including its clickbox."],
					min = 0,
					max = 100,
					step = 1,
					disabled = function() return not RBP.dbp.stackingEnabled end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				friendlyStackOffset = {
					order = 57,
					type = "toggle",
					name = L["Offset Friendly Nameplates"],
					desc = L["Applies the Vertical Offset and Clamping to friendly nameplates as well. They do not take part in collision calculations, but may add some extra overhead."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.stackingEnabled end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				FreezeMouseover = {
					order = 58,
					type = "toggle",
					name = L["Freeze Mouseover"],
					desc = L["Stops the nameplate you're mousing over from moving for better selection."],
					disabled = function() return not RBP.dbp.stackingEnabled or RBP.dbp.disableCollisions end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				stackingInInstance = {
					order = 59,
					type = "toggle",
					name = L["Disable in Open World"],
					desc = L["Only process stacking inside PvE and PvP instances. This will reduce CPU usage in the open world."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.stackingEnabled end,
					hidden = function() return RBP.hasModernStacking or RBP.hasLegacyStacking end,
				},
				lineBreak25 = {order = 60, type = "description", name = "", hidden = function() return RBP.hasModernStacking end},
				lineBreak26 = {order = 61, type = "description", name = "", hidden = function() return RBP.hasModernStacking end},
				depth_header = {
					order = 62,
					type = "header",
					name = L["Depth Perception"],
				},
				lineBreak27 = {order = 63, type = "description", name = ""},
				depthScaling = {
					order = 64,
					type = "toggle",
					name = L["Distance Shrinking"],
					desc = function()
						if RBP.hasModernStacking then
							return L["Shrinks nameplates by camera distance. This feature has a high CPU cost, so use it with discretion."]
						end
						return L["Shrinks nameplates by camera distance. This feature has a high CPU cost, so use it with discretion. Not recommended to use together with Retail-like Stacking."]
					end,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						if not val then
							RBP:ResetDynamicScales()
							RBP:UpdateAllShownPlates()
						end
					end,
				},
				depthPivot = {
					order = 65,
					type = "range",
					name = L["Shrink Start Distance"],
					desc = L["Camera distance where shrinking begins. Closer plates keep their normal size."],
					min = 20,
					max = 140,
					step = 1,
					disabled = function() return not RBP.dbp.depthScaling end,
				},
				minScaleFactor = {
					order = 66,
					type = "range",
					name = L["Minimum Scale"],
					desc = L["The smallest scale a distant nameplate can reach."],
					min = 0.1,
					max = 1.0,
					step = 0.01,
					disabled = function() return not RBP.dbp.depthScaling end,
				},
				lineBreak28 = {order = 67, type = "description", name = ""},
				depthFading = {
					order = 68,
					type = "toggle",
					name = L["Distance Fading"],
					desc = function()
						if RBP.hasModernStacking then
							return L["Fades nameplates by camera distance. This feature has a high CPU cost, so use it with discretion."]
						end
						return L["Fades nameplates by camera distance. This feature has a high CPU cost, so use it with discretion. Not recommended to use together with Retail-like Stacking."]
					end,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						if not val then
							RBP:ResetAllRegionsAlpha()
							RBP:ResetPBFlags()
							RBP:UpdateAllShownPlates()
						end
					end,
				},
				depthFadeStart = {
					order = 69,
					type = "range",
					name = L["Fade Start Distance"],
					desc = L["Camera distance where fading begins. Closer plates stay fully visible."],
					min = 20,
					max = 160,
					step = 1,
					disabled = function() return not RBP.dbp.depthFading end,
				},
				depthFadeRange = {
					order = 70,
					type = "range",
					name = L["Fade Range"],
					desc = L["Distance between fading stages. Higher values make nameplates disappear farther away."],
					min = 1,
					max = 60,
					step = 1,
					disabled = function() return not RBP.dbp.depthFading end,
				},
				fadeNPCs = {
					order = 71,
					type = "toggle",
					name = L["Hide Distant NPCs"],
					desc = L["Hides NPC nameplates at very long distances."],
					disabled = function() return not RBP.dbp.depthFading end,					
				},
				fadePlateBuffs = {
					order = 72,
					type = "toggle",
					name = L["Hide Distant PlateBuffs"],
					desc = L["Fades out and hides PlateBuffs icons on distant nameplates. Icons are not updated while hidden, slightly reducing overhead."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						if not val then
							RBP:ResetPBFlags()
						end
					end,
					disabled = function() return not RBP.dbp.depthFading end,					
				},
				nameplateDistance = {
					order = 73,
					type = "range",
					name = L["Extended Draw Distance"],
					desc = L["Extends the distance at which nameplates are drawn."],
					min = 0,
					max = 1,
					isPercent = true,
					width = "full",
					step = 0.01,
					get = function()
						local val = tonumber(GetCVar("nameplateDistance")) or 41
						return math.log(val / 41) / math.log(500 / 41)
					end,
					set = function(_, val)
						SetCVar("nameplateDistance", 41 * (500 / 41)^val)
					end,
					hidden = function() return not RBP.hasModernEngine or RBP.hasLegacyStacking or RBP.hasModernStacking end,
				},
				cameraFov = {
					order = 74,
					type = "range",
					name = L["Field of View"],
					desc = L["Adjusts the camera field of view."],
					min = 60,
					max = 120,
					width = "full",
					step = 1,
					get = function()
						return tonumber(GetCVar("cameraFov"))
					end,
					set = function(_, val)
						SetCVar("cameraFov", val)
					end,
					hidden = function() return not RBP.hasModernEngine or RBP.hasLegacyStacking or RBP.hasModernStacking end,
				},
				lineBreak29 = {order = 75, type = "description", name = ""},
				lineBreak30 = {order = 76, type = "description", name = ""},
				misc_header = {
					order = 77,
					type = "header",
					name = L["Miscellaneous Settings"],
				},
				lineBreak31 = {order = 78, type = "description", name = ""},
				levelFilter = {
					order = 79,
					type = "range",
					name = L["Level Filter"],
					desc = L["Minimum unit level required for the nameplate to be shown."],
					min = 1,
					max = 80,
					step = 1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				LDWfix = {
					order = 80,
					type = "toggle",
					name = L["Hide on LDW MC"],
					desc = L["Hide nameplates when mind-controlled by Lady Deathwhisper."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateLDWfix()
					end,
				},
				lineBreak32 = {order = 81, type = "description", name = ""},
				lineBreak33 = {order = 82, type = "description", name = ""},
			},
		},
		Text = {
			order = 2,
			name = L["Text"],
			type = "group",
			set = function(info, val)
				RBP.dbp[info[#info]] = val
				RBP:UpdateAllTexts()
				RBP:UpdateAllShownPlates()
			end,
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				nameText_header = {
					order = 2,
					type = "header",
					name = L["Name Text"],
				},
				lineBreak2 = {order = 3, type = "description", name = ""},
				nameText_font = {
					order = 4,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_size = {
					order = 5,
					type = "range",
					name = L["Font Size"],
					min = 5,
					max = 18,
					step = 0.1,
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_outline = {
					order = 6,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_anchor = {
					order = 7,
					type = "select", 
					name = L["Anchor"],
					values = {
						["LEFT"] = L["Left"],
						["CENTER"] = L["Center"],
						["RIGHT"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.nameText_offsetX = 0
						RBP.dbp.nameText_offsetY = 0
						RBP:UpdateAllTexts()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_offsetX = {
					order = 8,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_offsetY = {
					order = 9,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_color = {
					order = 10,
					type = "color",
					name = L["Base Text Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllTexts()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_classColorFriends = {
					order = 11,
					type = "toggle",
					name = L["Class Colors on Friends"],
					desc = L["Use class colors for friendly player names (only works for party or raid members)."],
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_classColorEnemies = {
					order = 12,
					type = "toggle",
					name = L["Class Colors on Enemies"],
					desc = L["Use class colors for enemy player names. 'Class Colors in Nameplates' must be enabled."],
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_reactionColorNPCs = {
					order = 13,
					type = "toggle",
					name = L["Reaction Colors on NPCs"],
					desc = L["Use the health bar reaction colors for NPC names."],
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_width = {
					order = 14,
					type = "range",
					name = L["Width"],
					min = 50,
					max = 250,
					step = 1,
					disabled = function() return RBP.dbp.nameText_hide end,
				},
				nameText_hide = {
					order = 15,
					type = "toggle",
					name = L["Hide Name Text"],
				},
				lineBreak3 = {order = 16, type = "description", name = ""},
				lineBreak4 = {order = 17, type = "description", name = ""},
				levelText_header = {
					order = 18,
					type = "header",
					name = L["Level Text"],
				},
				lineBreak5 = {order = 19, type = "description", name = ""},
				levelText_font = {
					order = 20,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return RBP.dbp.levelText_hide end,
				},
				levelText_size = {
					order = 21,
					type = "range",
					name = L["Font Size"],
					min = 8,
					max = 20,
					step = 0.1,
					disabled = function() return RBP.dbp.levelText_hide end,
				},
				levelText_outline = {
					order = 22,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return RBP.dbp.levelText_hide end,
				},
				levelText_anchor = {
					order = 23,
					type = "select", 
					name = L["Anchor"],
					values = {
						["Left"] = L["Left"],
						["Center"] = L["Center"],
						["Right"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.levelText_offsetX = 0
						RBP.dbp.levelText_offsetY = 0
						RBP:UpdateAllTexts()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.levelText_hide end,
				},
				levelText_offsetX = {
					order = 24,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.levelText_hide end,
				},
				levelText_offsetY = {
					order = 25,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.levelText_hide end,
				},
				levelText_hide = {
					order = 26,
					type = "toggle",
					name = L["Hide Level Text"],
				},
				lineBreak6 = {order = 27, type = "description", name = ""},
				ArenaIDText_header = {
					order = 28,
					type = "header",
					name = L["Arena/Party ID Text"],
				},
				lineBreak7 = {order = 29, type = "description", name = ""},
				lineBreak8 = {order = 30, type = "description", name = ""},
				ArenaIDText_SharedConfig = {
					order = 31, 
					type = "description", 
					name = L["Shared Settings"],
					fontSize = "medium",
				},
				lineBreak9 = {order = 32, type = "description", name = ""},
				ArenaIDText_font = {
					order = 33,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return not RBP.dbp.ArenaIDText_show and not RBP.dbp.PartyIDText_show end,
				},
				ArenaIDText_size = {
					order = 34,
					type = "range",
					name = L["Font Size"],
					min = 8,
					max = 20,
					step = 0.1,
					disabled = function() return not RBP.dbp.ArenaIDText_show and not RBP.dbp.PartyIDText_show end,
				},
				ArenaIDText_outline = {
					order = 35,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return not RBP.dbp.ArenaIDText_show and not RBP.dbp.PartyIDText_show end,
				},
				ArenaIDText_anchor = {
					order = 36,
					type = "select", 
					name = L["Anchor"],
					values = {
						["Left"] = L["Left"],
						["Center"] = L["Center"],
						["Right"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.ArenaIDText_offsetX = 0
						RBP.dbp.ArenaIDText_offsetY = 0
						RBP:UpdateAllTexts()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.ArenaIDText_show and not RBP.dbp.PartyIDText_show end,
				},
				ArenaIDText_offsetX = {
					order = 37,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.ArenaIDText_show and not RBP.dbp.PartyIDText_show end,
				},
				ArenaIDText_offsetY = {
					order = 38,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.ArenaIDText_show and not RBP.dbp.PartyIDText_show end,
				},
				lineBreak10 = {order = 39, type = "description", name = ""},
				lineBreak11 = {order = 40, type = "description", name = ""},
				ArenaIDText_show = {
					order = 41,
					type = "toggle",
					name = L["Show ArenaID"],
					desc = L["Shows Arena ID numbers on nameplates in arena"],
					width = "full",
				},
				ArenaIDText_color = {
					order = 42,
					type = "color",
					name = L["ArenaID Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllTexts()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.ArenaIDText_show end,
				},
				ArenaIDText_HideName = {
					order = 43,
					type = "toggle",
					name = L["Hide Enemy Name"],
					desc = L["Hide name text on arena enemies"],
					disabled = function() return not RBP.dbp.ArenaIDText_show or RBP.dbp.nameText_hide end,
				},
				ArenaIDText_HideLevel = {
					order = 44,
					type = "toggle",
					name = L["Hide Enemy Level"],
					desc = L["Hide level text on arena enemies"],
					disabled = function() return not RBP.dbp.ArenaIDText_show or RBP.dbp.levelText_hide end,
				},
				lineBreak12 = {order = 45, type = "description", name = ""},
				lineBreak13 = {order = 46, type = "description", name = ""},
				lineBreak14 = {order = 47, type = "description", name = ""},
				PartyIDText_show = {
					order = 48,
					type = "toggle",
					name = L["Show PartyID"],
					desc = L["Shows Party ID numbers on nameplates in arena"],
					width = "full",
				},
				PartyIDText_color = {
					order = 49,
					type = "color",
					name = L["PartyID Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllTexts()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.PartyIDText_show end,
				},
				PartyIDText_HideName = {
					order = 50,
					type = "toggle",
					name = L["Hide Friend Name"],
					desc = L["Hide name text on party"],
					disabled = function() return not RBP.dbp.PartyIDText_show or RBP.dbp.nameText_hide end,
				},
				PartyIDText_HideLevel = {
					order = 51,
					type = "toggle",
					name = L["Hide Friend Level"],
					desc = L["Hide level text on party"],
					disabled = function() return not RBP.dbp.PartyIDText_show or RBP.dbp.levelText_hide end,
				},
				lineBreak15 = {order = 52, type = "description", name = ""},
				lineBreak16 = {order = 53, type = "description", name = ""},
			},
		},
		HealthBar = {
			order = 3,
			name = L["Health Bar"],
			type = "group",
			set = function(info, val)
				RBP.dbp[info[#info]] = val
				RBP:UpdateAllHealthBars()
			end,
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				healthBar_header = {
					order = 2,
					type = "header",
					name = L["Appearance"],
				},
				lineBreak2 = {order = 3, type = "description", name = ""},
				healthBar_border = {
					order = 4,
					type = "select",
					name = L["Style"],
					desc = L["Changes the health bar's border and glow art."],
					values = {
						["Refined"] = "Refined",
						["Blizzard"] = "Classic",
						["Clean"] = "Clean",
						["Modern"] = "Modern",
					},
					sorting = {"Blizzard", "Refined", "Modern", "Clean"},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:ApplyStyle()
					end,
				},
				lineBreak3 = {order = 5, type = "description", name = ""},
				healthBar_friendlyPlayerTex = {
					order = 6,
					type = "select",
					name = L["Friendly Player Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_hostilePlayerTex = {
					order = 7,
					type = "select",
					name = L["Hostile Player Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_friendlyNPCTex = {
					order = 8,
					type = "select",
					name = L["Friendly NPC Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_npcTex = {
					order = 9,
					type = "select",
					name = L["Hostile NPC Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak4 = {order = 10, type = "description", name = ""},
				healthBar_progressiveTexCrop = {
					order = 11,
					type = "toggle",
					name = L["Progressive Cropping"],
					desc = L["Reveals the health bar texture progressively as health changes, instead of stretching it."],
				},
				healthBar_borderColor = {
					order = 12,
					type = "color",
					hasAlpha = true,
					name = L["Border Color"],
					disabled = function() return RBP.dbp.healthBar_border == "Clean" end,
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3], c[4] or 1
					end,
					set = function(info, r, g, b, a)
						RBP.dbp[info[#info]] = {r, g, b, a}
						RBP:UpdateAllHealthBars()
					end,
				},
				lineBreak5 = {order = 13, type = "description", name = ""},
				lineBreak6 = {order = 14, type = "description", name = ""},
				healthBar_bgHeader = {
					order = 15,
					type = "header",
					name = L["Background"],
				},
				lineBreak7 = {order = 16, type = "description", name = ""},
				healthBar_bgTex = {
					order = 17,
					type = "select",
					name = L["Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_bgAlpha = {
					order = 18,
					type = "range",
					name = L["Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_bgColor = {
					order = 19,
					type = "color",
					name = L["Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllHealthBars()
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak8 = {order = 20, type = "description", name = ""},
				lineBreak9 = {order = 21, type = "description", name = ""},
				healthBarGlow_header = {
					order = 22,
					type = "header",
					name = L["Glows"],
				},
				lineBreak10 = {order = 23, type = "description", name = ""},
				showTargetHighlight = {
					order = 24,
					type = "toggle",
					name = L["Target Highlight"],
					desc = L["Highlights the inside of the target's health bar."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				targetHighlight_Color = {
					order = 25,
					type = "color",
					name = L["Highlight Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.showTargetHighlight end,
				},
				targetHighlight_Alpha = {
					order = 26,
					type = "range",
					name = L["Highlight Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.showTargetHighlight end,
				},
				lineBreak11 = {order = 27, type = "description", name = ""},
				showTargetGlowBorder = {
					order = 28,
					type = "toggle",
					name = L["Target Glowing Border"],
					desc = L["Adds a glowing border around the target's health bar."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				targetGlow_Color = {
					order = 29,
					type = "color",
					name = L["Glowing Border Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.showTargetGlowBorder end,
				},
				targetGlow_Alpha = {
					order = 30,
					type = "range",
					name = L["Glowing Border Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.showTargetGlowBorder end,
				},
				targetGlow_Gradient = {
					order = 31,
					type = "toggle",
					name = L["Glowing Border Gradient"],
					desc = L["Applies a gradient effect to the target's glowing border."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.showTargetGlowBorder end,
				},
				lineBreak12 = {order = 32, type = "description", name = ""},
				showMouseoverGlowBorder = {
					order = 33,
					type = "toggle",
					name = L["Mouseover Glowing Border"],
					desc = L["Adds a glowing border around the mouseover glow."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				mouseoverGlow_Color = {
					order = 34,
					type = "color",
					name = L["Mouseover Glow Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				mouseoverGlow_Alpha = {
					order = 35,
					type = "range",
					name = L["Mouseover Glow Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak13 = {order = 36, type = "description", name = ""},
				lineBreak14 = {order = 37, type = "description",	name = ""},
				healthText_header = {
					order = 38,
					type = "header",
					name = L["Health Text"],
				},
				lineBreak15 = {order = 39, type = "description", name = ""},
				healthText_format = {
					order = 40,
					type = "select", 
					name = L["Format"],
					values = {
						[1] = L["Percent 0 dec."],
						[2] = L["Percent 1 dec."],
						[3] = L["Current"],
						[4] = L["Current / Max"],
						[5] = L["Current (Perc.)"],
						[6] = L["Deficit"],
					},
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_hideMax = {
					order = 41,
					type = "toggle",
					name = L["Hide on max health"],
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_color = {
					order = 42,
					type = "color",
					name = L["Text Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllHealthBars()
					end,
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_font = {
					order = 43,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_size = {
					order = 44,
					type = "range",
					name = L["Font Size"],
					min = 5,
					max = 18,
					step = 0.1,
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_outline = {
					order = 45,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_anchor = {
					order = 46,
					type = "select", 
					name = L["Anchor"],
					values = {
						["LEFT"] = L["Left"],
						["CENTER"] = L["Center"],
						["RIGHT"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.healthText_offsetX = 0
						RBP.dbp.healthText_offsetY = 0
						RBP:UpdateAllHealthBars()
					end,
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_offsetX = {
					order = 47,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_offsetY = {
					order = 48,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.healthText_hide end,
				},
				healthText_hide = {
					order = 49,
					type = "toggle",
					name = L["Hide Health Text"],
				},
				lineBreak16 = {order = 50, type = "description", name = ""},
				lineBreak17 = {order = 51, type = "description", name = ""},
				healthBar_colorsHeader = {
					order = 52,
					type = "header",
					name = L["Colors"],
				},
				lineBreak18 = {order = 53, type = "description", name = ""},
				healthBar_hostileColor = {
					order = 54,
					type = "color",
					name = L["Hostile"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_neutralColor = {
					order = 55,
					type = "color",
					name = L["Neutral"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_friendlyNPCColor = {
					order = 56,
					type = "color",
					name = L["Friendly NPCs"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_friendlyPlayerColor = {
					order = 57,
					type = "color",
					name = L["Friendly Players"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_friendColor = {
					order = 58,
					type = "color",
					name = L["Grouped Players"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.healthBar_friendClassColor end,
				},
				healthBar_friendClassColor = {
					order = 59,
					type = "toggle",
					name = L["Class Colors for Grouped Players"],
					desc = L["Use class colors for party and raid member nameplates."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				healthBar_classColors = {
					order = 60,
					type = "group",
					inline = true,
					name = L["Class Colors"],
					get = function(info)
						local c = RBP.dbp.healthBar_classColors[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp.healthBar_classColors[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
					args = classColorArgs,
				},
				resetHealthBarColors = {
					order = 61,
					type = "execute",
					name = L["Reset Colors"],
					confirm = true,
					confirmText = L["Reset all color settings in this section to their defaults?"],
					func = function()
						local defaults = RBP.default.profile
						RBP.dbp.healthBar_hostileColor = CopyTable(defaults.healthBar_hostileColor)
						RBP.dbp.healthBar_neutralColor = CopyTable(defaults.healthBar_neutralColor)
						RBP.dbp.healthBar_friendlyNPCColor = CopyTable(defaults.healthBar_friendlyNPCColor)
						RBP.dbp.healthBar_friendlyPlayerColor = CopyTable(defaults.healthBar_friendlyPlayerColor)
						RBP.dbp.healthBar_friendColor = CopyTable(defaults.healthBar_friendColor)
						RBP.dbp.healthBar_classColors = CopyTable(defaults.healthBar_classColors)
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak19 = {order = 62, type = "description", name = ""},
				lineBreak20 = {order = 63, type = "description", name = ""},
				lowHpColoring_header = {
					order = 64,
					type = "header",
					name = L["Low Health Coloring"],
				},
				lineBreak21 = {order = 65, type = "description", name = ""},
				lowHpColor_EnemyPlayers = {
					order = 66,
					type = "toggle",
					name = L["Enemy Players"],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				lowHpColor_EnemyNPCs = {
					order = 67,
					type = "toggle",
					name = L["Enemy NPCs"],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				lowHpColor_FriendlyPlayers = {
					order = 68,
					type = "toggle",
					name = L["Friendly Players"],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				lowHpColor_FriendlyNPCs = {
					order = 69,
					type = "toggle",
					name = L["Friendly NPCs"],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},		
				lineBreak22 = {order = 70, type = "description", name = ""},
				lowHpColor_threshold = {
					order = 71,
					type = "range",
					name = L["Threshold"],
					desc = L["Overrides health bar colors when health is at or below the configured percentage threshold."],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not (RBP.dbp.lowHpColor_EnemyPlayers or RBP.dbp.lowHpColor_EnemyNPCs or RBP.dbp.lowHpColor_FriendlyPlayers or RBP.dbp.lowHpColor_FriendlyNPCs) end,
				},
				lowHpColor_color = {
					order = 72,
					type = "color",
					name = L["Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not (RBP.dbp.lowHpColor_EnemyPlayers or RBP.dbp.lowHpColor_EnemyNPCs or RBP.dbp.lowHpColor_FriendlyPlayers or RBP.dbp.lowHpColor_FriendlyNPCs) end,
				},
				lineBreak23 = {order = 73, type = "description", name = ""},
				lineBreak24 = {order = 74, type = "description", name = ""},						
				aggroOverlay_header = {
					order = 75,
					type = "header",
					name = L["Aggro Coloring"],
				},
				lineBreak25 = {order = 76, type = "description", name = ""},
				enableAggroColoring = {
					order = 77,
					type = "toggle",
					name = L["Enable"],
					desc = L["Changes NPC health bar color based on aggro status."],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateCVars()
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak26 = {order = 78, type = "description", name = ""},
				aggroColor = {
					order = 79,
					type = "color",
					name = L["Aggro"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
					end,
					disabled = function() return not RBP.dbp.enableAggroColoring end,
				},
				gainingAggroColor = {
					order = 80,
					type = "color",
					name = L["Gaining Aggro"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
					end,
					disabled = function() return not RBP.dbp.enableAggroColoring end,
				},
				losingAggroColor = {
					order = 81,
					type = "color",
					name = L["Losing Aggro"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
					end,
					disabled = function() return not RBP.dbp.enableAggroColoring end,
				},
				disableAggroOpenworld = {
					order = 82,
					type = "toggle",
					name = L["Disable in Open World"],
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateCVars()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.enableAggroColoring end,
				},
				lineBreak27 = {order = 83, type = "description", name = ""},
				lineBreak28 = {order = 84, type = "description", name = ""},
			},
		},
		CastBar = {
			order = 4,
			name = L["Cast Bar"],
			type = "group",
			set = function(info, val)
				RBP.dbp[info[#info]] = val
				RBP:UpdateAllCastBars()
			end,
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				castBar_header = {
					order = 2,
					type = "header",
					name = L["Appearance"],
				},
				lineBreak2 = {order = 3, type = "description", name = ""},
				castBar_style = {
					order = 4,
					type = "select",
					name = L["Style"],
					desc = L["Changes the cast bar's border and glow art."],
					values = {
						["Same"] = L["Same as Health Bar"],
						["Refined"] = "Refined",
						["Blizzard"] = "Classic",
						["Clean"] = "Clean",
						["Modern"] = "Modern",
					},
					sorting = {"Same", "Blizzard", "Refined", "Modern", "Clean"},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:ApplyStyle()
					end,
				},
				castBar_layout = {
					order = 5,
					type = "select",
					name = L["Layout"],
					desc = L["Changes the cast bar's width layout."],
					values = {
						["Compact"] = L["Compact"],
						["Wide"] = L["Wide"],
						["IconOutside"] = L["Icon Outside"],
					},
					sorting = {"Compact", "Wide", "IconOutside"},
					hidden = function() return RBP.castStyleKey == "Clean" or not RBP.castStyle.layouts end,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:ApplyStyle()
					end,
				},
				castBar_layoutClean = {
					order = 6,
					type = "select",
					name = L["Layout"],
					desc = L["Changes the cast bar's width layout."],
					values = {
						["Compact"] = L["Compact"],
						["IconLeft"] = L["Icon Left"],
						["IconRight"] = L["Icon Right"],
					},
					sorting = {"Compact", "IconLeft", "IconRight"},
					hidden = function() return RBP.castStyleKey ~= "Clean" end,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:ApplyStyle()
					end,
				},
				lineBreak3 = {order = 7, type = "description", name = ""},
				castBar_offsetX = {
					order = 8,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				castBar_offsetY = {
					order = 9,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak4 = {order = 10, type = "description", name = ""},
				castBar_Tex = {
					order = 11,
					type = "select",
					name = L["Casting Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
				},
				castBar_color = {
					order = 12,
					type = "color",
					name = L["Casting Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				castBar_borderColor = {
					order = 13,
					type = "color",
					name = L["Casting Border Color"],
					disabled = function() return RBP.castStyleKey == "Clean" end,
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				lineBreak5 = {order = 14, type = "description", name = ""},
				castBar_channelingTex = {
					order = 15,
					type = "select",
					name = L["Channeling Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
				},
				castBar_channelingColor = {
					order = 16,
					type = "color",
					name = L["Channeling Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				castBar_channelingBorderColor = {
					order = 17,
					type = "color",
					name = L["Channeling Border Color"],
					disabled = function() return RBP.castStyleKey == "Clean" end,
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				lineBreak6 = {order = 18, type = "description", name = ""},
				castBar_protectedTex = {
					order = 19,
					type = "select",
					name = L["Protected Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
				},
				castBar_protectedColor = {
					order = 20,
					type = "color",
					name = L["Protected Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				castBar_protectedBorderColor = {
					order = 21,
					type = "color",
					name = L["Protected Border Color"],
					disabled = function() return RBP.castStyleKey == "Clean" end,
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				lineBreak7 = {order = 22, type = "description", name = ""},
				castBar_progressiveTexCrop = {
					order = 23,
					type = "toggle",
					name = L["Progressive Cropping"],
					desc = L["Reveals the cast bar texture progressively as the cast advances, instead of stretching it."],
				},
				castBar_showSpark = {
					order = 24,
					type = "toggle",
					name = L["Show Spark"],
					desc = L["Shows a spark that follows the current cast progress."],
				},
				lineBreak8 = {order = 25, type = "description", name = ""},
				castBar_bgHeader = {
					order = 26,
					type = "header",
					name = L["Background"],
				},
				lineBreak9 = {order = 27, type = "description", name = ""},
				castBar_bgTex = {
					order = 28,
					type = "select",
					name = L["Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
				},
				castBar_bgAlpha = {
					order = 29,
					type = "range",
					name = L["Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
				},
				castBar_bgColor = {
					order = 30,
					type = "color",
					name = L["Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
				},
				lineBreak10 = {order = 31, type = "description", name = "", hidden = function() return RBP.hasModernEngine and not RBP.hasNontargetCastBars end},
				castGlow_header = {
					order = 32,
					type = "header",
					name = L["Glow"],
					hidden = function() return RBP.hasModernEngine and not RBP.hasNontargetCastBars end,
				},
				lineBreak11 = {order = 33, type = "description", name = "", hidden = function() return RBP.hasModernEngine and not RBP.hasNontargetCastBars end},
				castGlow_enable = {
					order = 34,
					type = "toggle",
					name = L["Enable"],
					desc = function()
						if RBP.hasModernEngine then
							return L["Adds a glowing border around the cast bar when a non-targeted unit starts casting while targeting you."]
						end
						return L["Adds a glowing border around the cast bar when a non-targeted unit starts casting while targeting you. Only works in arenas."]
					end,
					disabled = function() return RBP.hasNontargetCastBars and GetCVar("nameplateCastBars") == "0" end,
					hidden = function() return RBP.hasModernEngine and not RBP.hasNontargetCastBars end,
				},
				castGlow_hostileColor = {
					order = 35,
					type = "color",
					name = L["Hostile Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
					disabled = function() return not RBP.dbp.castGlow_enable or (RBP.hasNontargetCastBars and GetCVar("nameplateCastBars") == "0") end,
					hidden = function() return RBP.hasModernEngine and not RBP.hasNontargetCastBars end,
				},
				castGlow_friendlyColor = {
					order = 36,
					type = "color",
					name = L["Friendly Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
					disabled = function() return not RBP.dbp.castGlow_enable or (RBP.hasNontargetCastBars and GetCVar("nameplateCastBars") == "0") end,
					hidden = function() return RBP.hasModernEngine and not RBP.hasNontargetCastBars end,
				},
				lineBreak12 = {order = 37, type = "description", name = ""},
				castBar_fadingHeader = {
					order = 38,
					type = "header",
					name = L["Fading"],
				},
				lineBreak13 = {order = 39, type = "description", name = ""},
				castBar_forcedFading = {
					order = 40,
					type = "toggle",
					name = L["Enable"],
					desc = L["Forces ended casts to fade out smoothly instead of disappearing instantly."],
				},
				castBar_completionTol = {
					order = 41,
					type = "range",
					name = L["Completion Tolerance"],
					desc = L["Tolerance for detecting completed casts, which may vary with server latency. Increase it if completed casts are shown as Failed; decrease it if failed casts are shown as completed."],
					min = 0.01,
					max = 0.2,
					step = 0.01,
					disabled = function() return not RBP.dbp.castBar_forcedFading end,
				},
				lineBreak14 = {order = 42, type = "description", name = ""},
				castBar_completedTex = {
					order = 43,
					type = "select",
					name = L["Casting Completed Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					disabled = function() return not RBP.dbp.castBar_forcedFading end,
				},
				castBar_completedColor = {
					order = 44,
					type = "color",
					name = L["Casting Completed Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
					end,
					disabled = function() return not RBP.dbp.castBar_forcedFading end,
				},
				lineBreak15 = {order = 45, type = "description", name = ""},
				castBar_failedTex = {
					order = 46,
					type = "select",
					name = L["Casting Failed Texture"],
					dialogControl = "LSM30_Statusbar",
					values = AceGUIWidgetLSMlists.statusbar,
					disabled = function() return not RBP.dbp.castBar_forcedFading end,
				},
				castBar_failedColor = {
					order = 47,
					type = "color",
					name = L["Casting Failed Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
					end,
					disabled = function() return not RBP.dbp.castBar_forcedFading end,
				},
				lineBreak16 = {order = 48, type = "description", name = ""},
				castText_header = {
					order = 49,
					type = "header",
					name = L["Cast Text"],
				},
				lineBreak17 = {order = 50, type = "description", name = ""},
				castText_font = {
					order = 51,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_size = {
					order = 52,
					type = "range",
					name = L["Font Size"],
					min = 5,
					max = 18,
					step = 0.1,
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_outline = {
					order = 53,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_anchor = {
					order = 54,
					type = "select", 
					name = L["Anchor"],
					values = {
						["LEFT"] = L["Left"],
						["CENTER"] = L["Center"],
						["RIGHT"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.castText_offsetX = 0
						RBP.dbp.castText_offsetY = 0
						RBP:UpdateAllCastBars()
					end,
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_offsetX = {
					order = 55,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_offsetY = {
					order = 56,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_width = {
					order = 57,
					type = "range",
					name = L["Width"],
					min = 50,
					max = 250,
					step = 1,
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_color = {
					order = 58,
					type = "color",
					name = L["Text Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
					disabled = function() return RBP.dbp.castText_hide end,
				},
				castText_hide = {
					order = 59,
					type = "toggle",
					name = L["Hide Cast Text"],
				},
				lineBreak18 = {order = 60, type = "description", name = ""},
				lineBreak19 = {order = 61, type = "description",	name = ""},
				castTimerText_header = {
					order = 62,
					type = "header",
					name = L["Cast Timer Text"],
				},
				lineBreak20 = {order = 63, type = "description", name = ""},
				castTimerText_font = {
					order = 64,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_size = {
					order = 65,
					type = "range",
					name = L["Font Size"],
					min = 5,
					max = 18,
					step = 0.1,
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_outline = {
					order = 66,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_anchor = {
					order = 67,
					type = "select", 
					name = L["Anchor"],
					values = {
						["LEFT"] = L["Left"],
						["CENTER"] = L["Center"],
						["RIGHT"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.castTimerText_offsetX = 0
						RBP.dbp.castTimerText_offsetY = 0
						RBP:UpdateAllCastBars()
					end,
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_offsetX = {
					order = 68,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_offsetY = {
					order = 69,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_color = {
					order = 70,
					type = "color",
					name = L["Text Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllCastBars()
					end,
					disabled = function() return RBP.dbp.castTimerText_hide end,
				},
				castTimerText_hide = {
					order = 71,
					type = "toggle",
					name = L["Hide Cast Timer Text"],
				},
				lineBreak21 = {order = 72, type = "description", name = ""},
				lineBreak22 = {order = 73, type = "description", name = ""},
			},
		},
		Icons = {
			order = 5,
			name = L["Icons"],
			type = "group",
			set = function(info, val)
				RBP.dbp[info[#info]] = val
				RBP:UpdateAllIcons()
				RBP:UpdateAllShownPlates()
			end,
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				eliteIcon_header = {
					order = 2,
					type = "header",
					name = L["Elite Icon"],
				},
				lineBreak2 = {order = 3, type = "description", name = ""},
				eliteIcon_style = {
					order = 4,
					type = "select", 
					name = L["Style"],
					values = {
						["Classic"] = "Classic",
						["Modern"] = "Modern",
						["Midnight"] = "Midnight",
						["Midnight2"] = "Midnight 2",
						["Legion"] = "Legion",
						["Legion2"] = "Legion 2",
						["Star"] = "Star",
					},
					sorting = {"Classic", "Modern", "Star", "Legion", "Legion2", "Midnight", "Midnight2"},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
				},
				eliteIcon_widthScale = {
					order = 5,
					type = "range",
					name = L["Width Factor"],
					min = 0.5,
					max = 1.5,
					step = 0.01,
				},
				eliteIcon_heightScale = {
					order = 6,
					type = "range",
					name = L["Height Factor"],
					min = 0.5,
					max = 1.5,
					step = 0.01,
				},
				eliteIcon_anchor = {
					order = 7,
					type = "select", 
					name = L["Anchor"],
					values = {
						["Left"] = L["Left"],
						["Right"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.eliteIcon_offsetX = 0
						RBP.dbp.eliteIcon_offsetY = 0
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
				},
				eliteIcon_offsetX = {
					order = 8,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
				},
				eliteIcon_offsetY = {
					order = 9,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
				},
				eliteIcon_color = {
					order = 10,
					type = "color",
					name = L["Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
				},				
				lineBreak3 = {order = 11, type = "description", name = ""},
				lineBreak4 = {order = 12, type = "description", name = ""},
				bossIcon_header = {
					order = 13,
					type = "header",
					name = L["Boss Icon"],
				},
				lineBreak5 = {order = 14, type = "description", name = ""},
				bossIcon_anchor = {
					order = 15,
					type = "select", 
					name = L["Anchor"],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.bossIcon_offsetX = 0
						RBP.dbp.bossIcon_offsetY = 0
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
				},
				bossIcon_offsetX = {
					order = 16,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
				},
				bossIcon_offsetY = {
					order = 17,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
				},
				bossIcon_size = {
					order = 18,
					type = "range",
					name = L["Icon Size"],
					min = 10,
					max = 30,
					step = 0.1,
				},
				lineBreak6 = {order = 19, type = "description",	name = ""},
				lineBreak7 = {order = 20, type = "description", name = ""},
				raidTargetIcon_header = {
					order = 21,
					type = "header",
					name = L["Raid Target Icon"],
				},
				lineBreak8 = {order = 22, type = "description",	name = ""},
				raidTargetIcon_anchor = {
					order = 23,
					type = "select", 
					name = L["Anchor"],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.raidTargetIcon_offsetX = 0
						RBP.dbp.raidTargetIcon_offsetY = 0
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.raidTargetIcon_hide end,
				},
				raidTargetIcon_offsetX = {
					order = 24,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.raidTargetIcon_hide end,
				},
				raidTargetIcon_offsetY = {
					order = 25,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.raidTargetIcon_hide end,
				},
				raidTargetIcon_size = {
					order = 26,
					type = "range",
					name = L["Icon Size"],
					min = 15,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.raidTargetIcon_hide end,
				},
				raidTargetIcon_hide = {
					order = 27,
					type = "toggle",
					name = L["Hide Icon"],
				},
				lineBreak9 = {order = 28, type = "description", name = ""},
				lineBreak10 = {order = 29, type = "description", name = ""},
				classIcon_header = {
					order = 30,
					type = "header",
					name = L["Class Icon"],
				},
				lineBreak11 = {order = 31, type = "description", name = ""},
				classIcon_anchor = {
					order = 32,
					type = "select", 
					name = L["Anchor"],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.classIcon_offsetX = 0
						RBP.dbp.classIcon_offsetY = 0
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not (RBP.dbp.showClassOnFriends or RBP.dbp.showClassOnEnemies) end,
				},
				classIcon_offsetX = {
					order = 33,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not (RBP.dbp.showClassOnFriends or RBP.dbp.showClassOnEnemies) end,
				},
				classIcon_offsetY = {
					order = 34,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not (RBP.dbp.showClassOnFriends or RBP.dbp.showClassOnEnemies) end,
				},
				classIcon_size = {
					order = 35,
					type = "range",
					name = L["Icon Size"],
					min = 15,
					max = 50,
					step = 0.1,
					disabled = function() return not (RBP.dbp.showClassOnFriends or RBP.dbp.showClassOnEnemies) end,
				},
				showClassOnFriends = {
					order = 36,
					type = "toggle",
					name = L["Show on Friends"],
					desc = L["Class icons will only be shown for party and raid members."],
				},
				showClassOnEnemies = {
					order = 37,
					type = "toggle",
					name = L["Show on Enemies"],
				},
				lineBreak12 = {order = 38, type = "description", name = ""},
				lineBreak13 = {order = 39, type = "description", name = ""},
				comboPoints_header = {
					order = 40,
					type = "header",
					name = L["Combo Points"],
				},
				lineBreak14 = {order = 41, type = "description", name = ""},
				comboPoints_enable = {
					order = 42,
					type = "toggle",
					name = L["Enable"],
					desc = L["Shows your combo points on the nameplate of the unit that holds them."],
					disabled = function() return not RBP.hasComboPoints end,
				},
				comboPoints_offsetX = {
					order = 43,
					type = "range",
					name = L["Offset X"],
					min = -100,
					max = 100,
					step = 0.1,
					disabled = function() return not (RBP.hasComboPoints and RBP.dbp.comboPoints_enable) end,
				},
				comboPoints_offsetY = {
					order = 44,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not (RBP.hasComboPoints and RBP.dbp.comboPoints_enable) end,
				},
				comboPoints_size = {
					order = 45,
					type = "range",
					name = L["Icon Size"],
					min = 5,
					max = 25,
					step = 0.1,
					disabled = function() return not (RBP.hasComboPoints and RBP.dbp.comboPoints_enable) end,
				},
				lineBreak15 = {order = 46, type = "description", name = ""},
				lineBreak16 = {order = 47, type = "description", name = ""},
			},
		},
		BarlessPlate = {
			order = 6,
			name = L["Barless Plate"],
			type = "group",
			set = function(info, val)
				RBP.dbp[info[#info]] = val
				RBP:UpdateAllBarlessPlates()
				RBP:UpdateAllShownPlates()
			end,
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				barlessPlate_enableHeader = {
					order = 2,
					type = "header",
					name = L["Enable Filters"],
				},
				lineBreak2 = {order = 3, type = "description", name = ""},
				lineBreak3 = {order = 4, type = "description", name = ""},
				barlessPlate_filterOpenWorld = {
					order = 5,
					type = "select",
					name = L["Open World"],
					values = BarlessPlateFilterValues,
				},
				barlessPlate_filterPvE = {
					order = 6,
					type = "select",
					name = L["PvE Instances"],
					values = BarlessPlateFilterValues,
				},
				barlessPlate_filterBG = {
					order = 7,
					type = "select",
					name = L["Battlegrounds"],
					values = BarlessPlateFilterValues,
				},
				barlessPlate_filterArena = {
					order = 8,
					type = "select",
					name = L["Arenas"],
					values = BarlessPlateFilterValues,
				},
				lineBreak4 = {order = 9, type = "description", name = ""},
				lineBreak5 = {order = 10, type = "description", name = ""},
				barlessPlate_glowsHeader = {
					order = 11,
					type = "header",
					name = L["Glows"],
				},
				lineBreak6 = {order = 12, type = "description", name = ""},
				lineBreak7 = {order = 13, type = "description", name = ""},
				barlessPlate_targetGlowColor = {
					order = 14,
					type = "color",
					name = L["Target Glow Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.barlessPlate_excludeTarget or IsBarlessPlateDisabled() end,
				},
				barlessPlate_targetGlowAlpha = {
					order = 15,
					type = "range",
					name = L["Target Glow Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.barlessPlate_excludeTarget or IsBarlessPlateDisabled() end,
				},
				barlessPlate_excludeTarget = {
					order = 16,
					type = "toggle",
					name = L["Exclude Target"],
					desc = L["Shows the normal layout on your target's nameplate."],
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak8 = {order = 17, type = "description", name = ""},
				barlessPlate_mouseoverGlowColor = {
					order = 18,
					type = "color",
					name = L["Mouseover Glow Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				barlessPlate_mouseoverGlowAlpha = {
					order = 19,
					type = "range",
					name = L["Mouseover Glow Opacity"],
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak9 = {order = 20, type = "description", name = ""},
				lineBreak10 = {order = 21, type = "description", name = ""},
				barlessPlate_nameHeader = {
					order = 22,
					type = "header",
					name = L["Player Name Text"],
				},
				lineBreak11 = {order = 23, type = "description", name = ""},
				barlessPlate_showText = {
					order = 24,
					type = "toggle",
					name = L["Enable"],
					desc = L["The name text is used as the indicators' anchor reference, even when disabled."],
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak12 = {order = 25, type = "description", name = ""},			
				barlessPlate_textFont = {
					order = 26,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_textSize = {
					order = 27,
					type = "range",
					name = L["Font Size"],
					min = 8,
					max = 20,
					step = 0.1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_textOutline = {
					order = 28,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_offset = {
					order = 29,
					type = "range",
					name = L["Offset Y"],
					desc = L["Adjusts the visual vertical position (does not affect the clickbox)."],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_textColor = {
					order = 30,
					type = "color",
					name = L["Text Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_nameColorByHP = {
					order = 31,
					type = "toggle",
					name = L["Gray Out by Health %"],
					desc = L["Progressively grays the name from right to left based on remaining health."],
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_classColors = {
					order = 32,
					type = "toggle",
					name = L["Use class color"],
					desc = L["Use class colors for player names (only works for party or raid members, or when the nameplate provides a unit ID)."],
					disabled = function() return not RBP.dbp.barlessPlate_showText or IsBarlessPlateDisabled() end,
				},
				lineBreak13 = {order = 33, type = "description", name = ""},
				lineBreak14 = {order = 34, type = "description", name = ""},
				barlessPlate_NPCnameHeader = {
					order = 35,
					type = "header",
					name = L["NPC Name Text"],
				},
				lineBreak15 = {order = 36, type = "description", name = ""},
				barlessPlate_showNPCtext = {
					order = 37,
					type = "toggle",
					name = L["Enable"],
					desc = L["The name text is used as the indicators' anchor reference, even when disabled."],
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak16 = {order = 38, type = "description", name = ""},
				barlessPlate_NPCtextFont = {
					order = 39,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return not RBP.dbp.barlessPlate_showNPCtext or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPCtextSize = {
					order = 40,
					type = "range",
					name = L["Font Size"],
					min = 8,
					max = 20,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCtext or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPCtextOutline = {
					order = 41,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return not RBP.dbp.barlessPlate_showNPCtext or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPCoffset = {
					order = 42,
					type = "range",
					name = L["Offset Y"],
					desc = L["Adjusts the visual vertical position (does not affect the clickbox)."],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCtext or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPCtextColor = {
					order = 43,
					type = "color",
					name = L["Text Color"],
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCtext or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPCnameColorByHP = {
					order = 44,
					type = "toggle",
					name = L["Gray Out by Health %"],
					desc = L["Progressively grays the name from right to left based on remaining health."],
					disabled = function() return not RBP.dbp.barlessPlate_showNPCtext or IsBarlessPlateDisabled() end,
				},
				lineBreak17 = {order = 45, type = "description", name = ""},
				lineBreak18 = {order = 46, type = "description", name = ""},
				barlessPlate_healthHeader = {
					order = 47,
					type = "header",
					name = L["Player Health Text"],
				},				
				lineBreak19 = {order = 48, type = "description", name = ""},
				barlessPlate_showHealthText = {
					order = 49,
					type = "toggle",
					name = L["Enable"],
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak20 = {order = 50, type = "description", name = ""},
				barlessPlate_healthTextAnchor = {
					order = 51,
					type = "select", 
					name = L["Anchor"],
					desc = L["Sets the anchor point relative to the name text."],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
						["Bottom"] = L["Bottom"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.barlessPlate_healthTextOffsetX = 0
						RBP.dbp.barlessPlate_healthTextOffsetY = 0
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_healthTextOffsetX = {
					order = 52,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_healthTextOffsetY = {
					order = 53,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_healthTextFont = {
					order = 54,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return not RBP.dbp.barlessPlate_showHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_healthTextSize = {
					order = 55,
					type = "range",
					name = L["Font Size"],
					min = 8,
					max = 20,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_healthTextOutline = {
					order = 56,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return not RBP.dbp.barlessPlate_showHealthText or IsBarlessPlateDisabled() end,
				},
				lineBreak21 = {order = 57, type = "description", name = ""},
				lineBreak22 = {order = 58, type = "description", name = ""},
				barlessPlate_NPChealthHeader = {
					order = 59,
					type = "header",
					name = L["NPC Health Text"],
				},				
				lineBreak23 = {order = 60, type = "description", name = ""},
				barlessPlate_showNPCHealthText = {
					order = 61,
					type = "toggle",
					name = L["Enable"],
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak24 = {order = 62, type = "description", name = ""},
				barlessPlate_NPChealthTextAnchor = {
					order = 63,
					type = "select", 
					name = L["Anchor"],
					desc = L["Sets the anchor point relative to the name text."],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
						["Bottom"] = L["Bottom"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.barlessPlate_NPChealthTextOffsetX = 0
						RBP.dbp.barlessPlate_NPChealthTextOffsetY = 0
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPChealthTextOffsetX = {
					order = 64,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPChealthTextOffsetY = {
					order = 65,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPChealthTextFont = {
					order = 66,
					type = "select",
					name = L["Text Font"],
					values = RBP.LSM:HashTable("font"),
					dialogControl = "LSM30_Font",
					disabled = function() return not RBP.dbp.barlessPlate_showNPCHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPChealthTextSize = {
					order = 67,
					type = "range",
					name = L["Font Size"],
					min = 8,
					max = 20,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showNPCHealthText or IsBarlessPlateDisabled() end,
				},
				barlessPlate_NPChealthTextOutline = {
					order = 68,
					type = "select", 
					name = L["Outline"],
					values = {
						[""] = L["None"],
						["OUTLINE"] = L["Outline"],
						["THICKOUTLINE"] = L["Thick Outline"],
						["MONOCHROME"] = L["Monochrome"],
						["OUTLINE,MONOCHROME"] = L["Monochrome Outline"],
						["THICKOUTLINE,MONOCHROME"] = L["Monochrome Thick Outline"],
					},
					disabled = function() return not RBP.dbp.barlessPlate_showNPCHealthText or IsBarlessPlateDisabled() end,
				},
				lineBreak25 = {order = 69, type = "description", name = ""},
				lineBreak26 = {order = 70, type = "description", name = ""},
				barlessPlate_raidIconHeader = {
					order = 71,
					type = "header",
					name = L["Raid Target Icon"],
				},				
				lineBreak27 = {order = 72, type = "description", name = ""},
				barlessPlate_showRaidTarget = {
					order = 73,
					type = "toggle",
					name = L["Enable"],
					width = "full",
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak28 = {order = 74, type = "description", name = ""},
				barlessPlate_raidTargetIconAnchor = {
					order = 75,
					type = "select", 
					name = L["Anchor"],
					desc = L["Sets the anchor point relative to the name text."],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
						["Bottom"] = L["Bottom"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.barlessPlate_raidTargetIconOffsetX = 0
						RBP.dbp.barlessPlate_raidTargetIconOffsetY = 0
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showRaidTarget or IsBarlessPlateDisabled() end,
				},
				barlessPlate_raidTargetIconOffsetX = {
					order = 76,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showRaidTarget or IsBarlessPlateDisabled() end,
				},
				barlessPlate_raidTargetIconOffsetY = {
					order = 77,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showRaidTarget or IsBarlessPlateDisabled() end,
				},
				barlessPlate_raidTargetIconSize = {
					order = 78,
					type = "range",
					name = L["Icon Size"],
					min = 20,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showRaidTarget or IsBarlessPlateDisabled() end,
				},
				lineBreak29 = {order = 79, type = "description", name = ""},
				lineBreak30 = {order = 80, type = "description", name = ""},
				barlessPlate_classIconHeader = {
					order = 81,
					type = "header",
					name = L["Class Icon"],
				},
				lineBreak31 = {order = 82, type = "description", name = ""},
				barlessPlate_showClassIcon = {
					order = 83,
					type = "toggle",
					name = L["Enable"],
					desc = L["Class icons will only be shown for party and raid members."],
					disabled = function() return IsBarlessPlateDisabled() end,
				},
				lineBreak32 = {order = 84, type = "description", name = ""},
				barlessPlate_classIconAnchor = {
					order = 85,
					type = "select", 
					name = L["Anchor"],
					desc = L["Sets the anchor point relative to the name text."],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
						["Bottom"] = L["Bottom"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.barlessPlate_classIconOffsetX = 0
						RBP.dbp.barlessPlate_classIconOffsetY = 0
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return not RBP.dbp.barlessPlate_showClassIcon or IsBarlessPlateDisabled() end,
				},
				barlessPlate_classIconOffsetX = {
					order = 86,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showClassIcon or IsBarlessPlateDisabled() end,
				},
				barlessPlate_classIconOffsetY = {
					order = 87,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showClassIcon or IsBarlessPlateDisabled() end,
				},
				barlessPlate_classIconSize = {
					order = 88,
					type = "range",
					name = L["Icon Size"],
					min = 20,
					max = 50,
					step = 0.1,
					disabled = function() return not RBP.dbp.barlessPlate_showClassIcon or IsBarlessPlateDisabled() end,
				},
				lineBreak33 = {order = 89, type = "description", name = ""},
				lineBreak34 = {order = 90, type = "description", name = ""},
				barlessPlate_BGHiconHeader = {
					order = 91,
					type = "header",
					name = L["BG Healer Icon"],
				},
				lineBreak35 = {order = 92, type = "description", name = ""},
				lineBreak36 = {order = 93, type = "description", name = ""},
				barlessPlate_BGHiconDesc = {
					order = 94,
					type = "description",
					fontSize = "medium",
					name = function()
						if not IsAddOnLoaded("BattleGroundHealers") then
							return "|cff808080" .. L["This feature is available only when BattleGroundHealers is loaded."] .. "|r"
						elseif RBP.dbp.barlessPlate_filterBG <= 1 then
							return "|cff808080" .. L["These settings will replace some of BattleGroundHealers’ icon configuration for Barless Plates."] .. "|r"
						else
							return L["These settings will replace some of BattleGroundHealers’ icon configuration for Barless Plates."]
						end
					end,
				},
				lineBreak37 = {order = 95, type = "description", name = ""},
				lineBreak38 = {order = 96, type = "description", name = ""},
				barlessPlate_BGHiconAnchor = {
					order = 97,
					type = "select", 
					name = L["Anchor"],
					desc = L["Sets the anchor point relative to the name text."],
					values = {
						["Left"] = L["Left"],
						["Top"] = L["Top"],
						["Right"] = L["Right"],
						["Bottom"] = L["Bottom"],
					},
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP.dbp.barlessPlate_BGHiconOffsetX = 0
						RBP.dbp.barlessPlate_BGHiconOffsetY = 0
						RBP:UpdateAllBarlessPlates()
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.barlessPlate_filterBG <= 1 or not IsAddOnLoaded("BattleGroundHealers") end,
				},
				barlessPlate_BGHiconOffsetX = {
					order = 98,
					type = "range",
					name = L["Offset X"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.barlessPlate_filterBG <= 1 or not IsAddOnLoaded("BattleGroundHealers") end,
				},
				barlessPlate_BGHiconOffsetY = {
					order = 99,
					type = "range",
					name = L["Offset Y"],
					min = -50,
					max = 50,
					step = 0.1,
					disabled = function() return RBP.dbp.barlessPlate_filterBG <= 1 or not IsAddOnLoaded("BattleGroundHealers") end,
				},
				barlessPlate_BGHiconSize = {
					order = 100,
					type = "range",
					name = L["Icon Size"],
					min = 20,
					max = 60,
					step = 0.1,
					disabled = function() return RBP.dbp.barlessPlate_filterBG <= 1 or not IsAddOnLoaded("BattleGroundHealers") end,
				},
				lineBreak39 = {order = 101, type = "description", name = ""},
				lineBreak40 = {order = 102, type = "description", name = ""},
			},
		},
		Totems = {
			order = 7,
			name = L["Totems"],
			type = "group",
			args = {
				lineBreak1 = {order = 1, type = "description", name = ""},
				TotemList_header = {
					order = 2,
					type = "header",
					name = L["Totem List"],
				},
				totemList = {
					order = 3,
					type = "description",
					name = "",
					dialogControl = "RBP_TotemList",
					arg = true,
				},
				lineBreak2 = {order = 4, type = "description", name = ""},
				Totem_header = {
					order = 5,
					type = "header",
					name = L["Totem and Blacklist Icons"],
				},
				lineBreak3 = {order = 6, type = "description", name = ""},
				lineBreak4 = {order = 7, type = "description", name = ""},	
				totemSize = {
					order = 8,
					type = "range",
					name = L["Icon Size"],
					desc = L["Adjusts the icon size of all Totem and Blacklisted units."],
					width = 0.975,
					min = 15,
					max = 35,
					step = 0.1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
						RBP:UpdateClickboxAttributes()
					end,
				},
				totemOffset = {
					order = 9,
					type = "range",
					name = L["Offset Y"],
					desc = L["Adjusts the icon's vertical position for all Totem and Blacklisted units (does not affect plate clickbox)."],
					width = 0.975,
					min = -50,
					max = 50,
					step = 0.1,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllIcons()
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak5 = {order = 10, type = "description", name = ""},
				showTotemBorder = {
					order = 11,
					type = "toggle",
					name = L["Show Reaction Border"],
					desc = L["Displays a reaction-colored border around the icons of all Totem and Blacklisted units."],
					width = 0.975,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				hideFriendlyTotem = {
					order = 12,
					type = "toggle",
					name = L["Hide Friendly"],
					desc = L["Hides icons of friendly Totems and friendly Blacklisted units."],
					width = 0.975,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak6 = {order = 13, type = "description", name = ""},
				totem_targetGlowColor = {
					order = 14,
					type = "color",
					name = L["Target Glow Color"],
					width = 0.975,
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				totem_targetGlowAlpha = {
					order = 15,
					type = "range",
					name = L["Target Glow Opacity"],
					width = 0.975,
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				lineBreak7 = {order = 16, type = "description", name = ""},
				totem_mouseoverGlowColor = {
					order = 17,
					type = "color",
					name = L["Mouseover Glow Color"],
					width = 0.975,
					get = function(info)
						local c = RBP.dbp[info[#info]]
						return c[1], c[2], c[3]
					end,
					set = function(info, r, g, b)
						RBP.dbp[info[#info]] = {r, g, b}
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
				totem_mouseoverGlowAlpha = {
					order = 18,
					type = "range",
					name = L["Mouseover Glow Opacity"],
					width = 0.975,
					min = 0,
					max = 1,
					step = 0.01,
					isPercent = true,
					set = function(info, val)
						RBP.dbp[info[#info]] = val
						RBP:UpdateAllGlows()
						RBP:UpdateAllShownPlates()
					end,
				},
			}
		},
		BlackList = {
			order = 8,
			name = L["Blacklist"],
			type = "group",
			args = {
				inputName = {
					order = 1,
					type = "input",
					name = L["Unit name"],
					desc = L["Add the exact name of a unit whose nameplate you want to hide or replace with an icon."],
					width = 0.975,
					get = function() return tmpNewName end,
					set = function(_, val) tmpNewName = val end,
				},
				targetName = {
					order = 2,
					type = "execute",
					name = L["Set target name"],
					width = 0.975,
					func = function()
						local target = UnitName("target")
						if target then 
							tmpNewName = target
						else
							tmpNewName = ""
						end
					end,
				},
				addName = {
					order = 3,
					type = "execute",
					name = L["Add to blacklist"],
					width = 0.975,
					func = function()
						if tmpNewName == "" then return end
						if not RBP.dbp.Blacklist[tmpNewName] then
							RBP.dbp.Blacklist[tmpNewName] = ""
							RBP:BuildBlacklistUI()
							RBP:UpdateAllShownPlates()
							LibStub("AceConfigDialog-3.0"):SelectGroup("RefinedBlizzPlates", "BlackList", tmpNewName)
							tmpNewName = ""
						else
							tmpNewName = ""
						end
					end,
				},
				resetList = {
					order = 4,
					type = "execute",
					name = L["Reset Blacklist"],
					desc = L["Restore the default blacklist"],
					width = 0.975,
					confirm = true,
					confirmText = L["Are you sure you want to restore the default blacklist?"],
					func = function()
						RBP.dbp.Blacklist = CopyTable(RBP.Blacklist)
						RBP:BuildBlacklistUI()
						RBP:UpdateAllShownPlates()
					end,
				},
			},
		},
	},
}

RBP.TotemOptionTable = {
	name = L["Totems"],
	type = "group",
	args = {},
}

LibStub("AceConfig-3.0"):RegisterOptionsTable("RefinedBlizzPlates_Totems", RBP.TotemOptionTable)

LibStub("AceGUI-3.0"):RegisterWidgetType("RBP_TotemList", function()
	local frame = CreateFrame("Frame", nil, UIParent)
	local content = CreateFrame("Frame", nil, frame)
	content:SetAllPoints(frame)
	return LibStub("AceGUI-3.0"):RegisterAsContainer({
		type = "RBP_TotemList",
		frame = frame,
		content = content,
		OnAcquire = function(self) self:SetHeight(202) end,
		OnWidthSet = function(_, width) content.width = width end,
		OnHeightSet = function(_, height) content.height = height end,
		SetText = function() end,
		SetFontObject = function() end,
		SetCustomData = function(self)
			LibStub("AceConfigDialog-3.0"):Open("RefinedBlizzPlates_Totems", self)
		end,
	})
end, 1)

local TotemOrder = { "earth", "fire", "water", "air" }

local TotemTextColor = {
	["earth"] = "|cFFCCAA00",
	["fire"]  = "|cFFFF5555",
	["water"] = "|cFF3366FF",
	["air"]   = "|cFF77DDFF",
}

local TotemGroups = {
	["earth"] = {
		"Earth Elemental Totem",
		"Earthbind Totem",
		"Stoneclaw Totem",
		"Stoneskin Totem",
		"Strength of Earth Totem",
		"Tremor Totem",
	},
	["fire"] = {
		"Fire Elemental Totem",
		"Flametongue Totem",
		"Frost Resistance Totem",
		"Magma Totem",
		"Searing Totem",
		"Totem of Wrath",
	},
	["water"] = {
		"Cleansing Totem",
		"Fire Resistance Totem",
		"Healing Stream Totem",
		"Mana Spring Totem",
		"Mana Tide Totem",
	},
	["air"] = {
		"Grounding Totem",
		"Nature Resistance Totem",
		"Sentry Totem",
		"Windfury Totem",
		"Wrath of Air Totem",
	},
}

local TotemIDs = {
    ["Earth Elemental Totem"] = 2062,
    ["Earthbind Totem"] = 2484,
    ["Stoneclaw Totem"] = 58582,
    ["Stoneskin Totem"] = 58753,
    ["Strength of Earth Totem"] = 58643,
    ["Tremor Totem"] = 8143,
    ["Fire Elemental Totem"] = 2894,
    ["Flametongue Totem"] = 58656,
    ["Frost Resistance Totem"] = 58745,
    ["Magma Totem"] = 58734,
    ["Searing Totem"] = 58704,
    ["Totem of Wrath"] = 57722,
    ["Cleansing Totem"] = 8170,
    ["Fire Resistance Totem"] = 58739,
    ["Healing Stream Totem"] = 58757,
    ["Mana Spring Totem"] = 58774,
    ["Mana Tide Totem"] = 16190,
    ["Grounding Totem"] = 8177,
    ["Nature Resistance Totem"] = 58749,
    ["Sentry Totem"] = 6495,
    ["Windfury Totem"] = 8512,
    ["Wrath of Air Totem"] = 3738,
}

local tooltip = CreateFrame("GameTooltip", "RefinedBlizzPlatesTooltip", UIParent, "GameTooltipTemplate")
tooltip:Show()
tooltip:SetOwner(UIParent, "ANCHOR_NONE")

function RBP:UpdateTotemDesc()
	for name, group in pairs(RBP.TotemOptionTable.args) do
		local spellID = TotemIDs[name]
		if spellID then
			tooltip:SetHyperlink("spell:" .. spellID)
			local lines = tooltip:NumLines()
			if lines > 0 then
				group.args.desc.name = _G["RefinedBlizzPlatesTooltipTextLeft" .. lines]:GetText() or ""
			end
		end
	end
end

for i, element in ipairs(TotemOrder) do 
 	for j, name in ipairs(TotemGroups[element]) do
        local spellID = TotemIDs[name]
		local totemName, _, icon = GetSpellInfo(spellID)
        local iconString = "\124T" .. icon .. ":26\124t"
		RBP.TotemOptionTable.args[name] = {
			type = "group",
			name = iconString .. TotemTextColor[element] .. totemName .. "|r",
			order = 10*i + j + 1,
			args = {
				header = {
					type = "header",
					name = totemName,
					order = 1,
				},
				lineBreak1 = {order = 2, type = "description", name = ""},
				lineBreak2 = {order = 3, type = "description", name = ""},
				desc = {
					order = 4,
					type = "description",
					name = "",
					image = icon,
					imageWidth = 32,
					imageHeight = 32,
				},
				lineBreak3 = {order = 5, type = "description", name = ""},
				lineBreak4 = {order = 6, type = "description", name = ""},
				lineBreak5 = {order = 7, type = "description", name = ""},
				enable = {
					type = "toggle",
					name = L["Enable TotemPlate"],
					desc = L["Replaces the nameplate with a totem icon."],
					order = 8,
					get = function()
						return RBP.dbp.TotemsCheck[name] ~= false
					end,
					set = function(_, val)
						RBP.dbp.TotemsCheck[name] = val and (RBP.dbp.TotemsCheck[name] or 1) or false
						RBP:UpdateAllShownPlates()
					end,
				},
				hide = {
					type = "toggle",
					name = L["Hide Totem"],
					desc = L["Completely hides the nameplate and the totemplate for this totem."],
					order = 9,
					get = function()
						return RBP.dbp.TotemsCheck[name] == 0
					end,
					set = function(_, val)
						RBP.dbp.TotemsCheck[name] = val and 0 or 1
						RBP:UpdateAllShownPlates()
					end,
					disabled = function() return RBP.dbp.TotemsCheck[name] == false end,
				},
			},
		}
	end
end

function RBP:BuildBlacklistUI()
    local args = RBP.MainOptionTable.args.BlackList.args
	for k, v in pairs(args) do
		if v.order > 4 then
			args[k] = nil
		end
	end
    local namesList = {}
    for name, value in pairs(RBP.dbp.Blacklist) do
		if value then
			table.insert(namesList, name)
		end
	end
    table.sort(namesList, function(a, b) return a < b end)
    for i, name in ipairs(namesList) do
        local iconPath = RBP.dbp.Blacklist[name]
        args[name] = {
            order = i + 4,
            type = "group",
            name = name,
            args = {
                header = {
					order = 1,
					type = "header", 
					name = name, 
				},
                iconPath = {
                    order = 2,
                    type = "input",
                    name = L["Icon Path"],
					desc = L["Enter the path to an icon texture to replace the nameplate, or leave it empty to hide it completely."],
                    width = "full",
                    get = function() return RBP.dbp.Blacklist[name] end,
                    set = function(_, val)
                        RBP.dbp.Blacklist[name] = val
                        RBP:BuildBlacklistUI()
						RBP:UpdateAllShownPlates()
                    end,
                },
				lineBreak1 = {order = 3, type = "description", name = ""},
				lineBreak2 = {order = 4, type = "description", name = ""},
                iconPreview = {
                    order = 5,
                    type = "description",
                    name = "",
                    image = iconPath ~= "" and iconPath or nil,
                    imageWidth = 42,
                    imageHeight = 42,
                },
				lineBreak3 = {order = 6, type = "description", name = ""},
				lineBreak4 = {order = 7, type = "description", name = ""},
				lineBreak5 = {order = 8, type = "description", name = ""},
				lineBreak6 = {order = 9, type = "description", name = ""},
                remove = {
                    order = 10,
                    type = "execute",
                    name = L["Remove"],
					desc = L["Remove this unit from the blacklist"],
					confirm = true,
					confirmText = L["Are you sure you want to remove this unit from the blacklist?"],
                    func = function()
                		RBP.dbp.Blacklist[name] = false
						RBP:BuildBlacklistUI()
						RBP:UpdateAllShownPlates()
                    end,
                },
            },
        }
    end
end

RBP.AboutTable = {
	name = "About",
	type = "group",
	childGroups = "tab",
	args = (function()
		local args = {}
		local fields = {
			"Title",
			"Notes",
			"Version",
			"Author",
			"X-Date",
			"X-Repository",
		}
		for i, field in ipairs(fields) do
			local val = GetAddOnMetadata(AddonFile, field)
			if val then
				if field == "X-Repository" then
					args[field] = {
						type = "input",
						name = field:gsub("^X%-", ""),
						width = "double",
						order = i,
						get = function(info)
							return GetAddOnMetadata(AddonFile, info[#info])
						end,
					}
				else
					args[field] = {
						type = "description",
						name = "|cffffd100" .. field:gsub("^X%-", "") .. ": |r" .. val,
						width = "full",
						order = i,
					}
				end
			end
		end
		return args
	end)()
}
if MODEL_GAMESERVER ~= 1 then
	return
end

IncludeLib("NPCINFO")
Include("\\script\\msgnpc\\msgnpcinfo.lua")
function OnMagicAttrib(nCallState, nTargetNpcIndex, nLauncherNpcIndex)
	if nCallState < 0 then
		return
	end
	local nPlayerIndex = NpcIdx2PIdx(nLauncherNpcIndex)
	if nPlayerIndex <= 0 then
		return
	end
	PlayerIndex = nPlayerIndex
	local nNpcLife = NPCINFO_GetNpcCurrentLife(nTargetNpcIndex)
	local series = NPCINFO_GetSeries(nTargetNpcIndex)
	local nNpcMaxlife = NPCINFO_GetNpcCurrentMaxLife(nTargetNpcIndex) 
	local level = NPCINFO_GetLevel(nTargetNpcIndex)
	local name = NpcName2Replace(GetNpcName(nTargetNpcIndex))  	
	local percent = floor(nNpcLife / nNpcMaxlife * 100)
	local str = GetLifePicByPercent(percent)
	local str2 = percent .. "%"
	local nNpcPower = GetNpcPowerType(nTargetNpcIndex)  
	local nNpcPowerBoss = GetNpcPowerType(nTargetNpcIndex)	
	if nNpcPowerBoss >= 3 then 
	local percent = floor(nNpcLife / nNpcMaxlife * 100)
	local str = GetLifePicByPercentBoss(percent)
	local str2 = percent .. "%"
	local tbSeriesPicboss = {
		[0] = "<pic=559>",  -- Kim
		[1] = "<pic=560>",  -- Méc
 		[2] = "<pic=561>",  -- Thuû
		[3] = "<pic=562>",  -- Ho¶
		[4] = "<pic=563>",  -- Thæ
	}
	local tbSeriesHeboss = {
		[0] = "<color=yellow>HÖ Kim<color>",  -- Kim
		[1] = "<color=green>HÖ Méc<color>",  -- Méc
 		[2] = "<color=blue>HÖ Thuû<color>",  -- Thuû
		[3] = "<color=red>HÖ Ho¶<color>",  -- Ho¶
		[4] = "<color=brown>HÖ Thæ<color>",  -- Thæ
	}
	local tbColorNameBoss = {
		[3] = "<color=gold>",
	}
	
	local seriesPicBoss = tbSeriesPicboss[series] or ""
	local seriesHeBoss = tbSeriesHeboss[series] or ""
	local colorCodeBoss = tbColorNameBoss[nNpcPowerBoss] or "<color=white>"
	local lv = "CÊp "..level
	local fullInfo = format("%s%s %s - %s - %s\n        %s<color=green>M¸u: <color><color=CornflowerBlue>"..nNpcLife.."/"..nNpcMaxlife.."<color><color=green>(%s)<color> ", colorCodeBoss,seriesPicBoss,name,lv,seriesHeBoss,str,str2)
	add_msg_npcinfo(PlayerIndex, fullInfo)
	else
	
	local tbSeriesPic = {
		[0] = "<pic=458>",  -- Kim
		[1] = "<pic=459>",  -- Méc
 		[2] = "<pic=460>",  -- Thuû
		[3] = "<pic=461>",  -- Ho¶
		[4] = "<pic=462>",  -- Thæ
	}

	local tbColorName = {
		[0] = "<color=cyan>", 
		[1] = "<color=white>", 
		[2] = "<color=blue>",  
	}

	local seriesPic = tbSeriesPic[series] or ""
	local colorCode = tbColorName[nNpcPower] or "<color=white>"
	local lv = "CÊp "..level
	local fullInfo = format("%s%s       %s - %s\n        %s            %s", colorCode, seriesPic,name,lv,str,str2)
	add_msg_npcinfo(PlayerIndex, fullInfo)

end
end

function GetLifePicByPercent(percent)
	local level = 19 - floor(percent / 5)
	if level < 0 then level = 0 end 
	if level > 19 then level = 19 end
	return "<pic=" .. (463 + level) .. ">" 
end
function GetLifePicByPercentBoss(percent)
	local level = 100 - floor(percent / 1)
	if level < 0 then level = 0 end 
	if level > 100 then level = 100 end
	return "<pic=" .. (564 + level) .. ">" 
end

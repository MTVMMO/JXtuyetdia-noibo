
Include("\\script\\activitysys\\playerfunlib.lua")
function main()
	if PlayerFunLib:CheckLevel(1,"default",">=") ~= 1 then
		return 1
	end
	PlayerFunLib:AddSkillState(966,1,3,46656000,1)
	PlayerFunLib:AddSkillState(979,1,3,46656000,1)
	--PlayerFunLib:AddSkillState(461,1,3,46656000,1)	-- ngoi sao x2 EXP
	PlayerFunLib:AddSkillState(313,3,3,46656000,1)	-- Tang KTC
	--PlayerFunLib:AddSkillState(314,12,3,46656000,1)	-- Vong sang hoi slnl
	WriteLog(date("%Y%m%d %H%M%S").."\t".."Sö dông NhÊt Kû Cµn Kh«n Phï".."\t".. GetAccount().."\t"..GetName())
end
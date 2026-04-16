Include("\\script\\lib\\objbuffer_head.lua") -- to open protocol in client
Include("\\script\\script_protocol\\protocol_def_gs.lua") -- to call ScriptProtocol:SendData
Include("\\script\\lib\\player.lua")
Include("\\script\\global\\playerlist.lua")
IncludeLib("TIMER")
tbPlayerNpc = {}
TimeDelMsg = 27
TASK_EXP = 5

-------------------------------
function AddPlayer_Npcinfo(nIndex)
	if not tbPlayerNpc[nIndex] then
		tbPlayerNpc[nIndex] = {
			nTimer = 0,
			szMsg = {},
		}
	end
end

function DelPlayer_Npcinfo(nIndex)
	if tbPlayerNpc[nIndex] then
		DelTimer(tbPlayerNpc[nIndex].nTimer)
		tbPlayerNpc[nIndex] = nil
	end
end
 ------------------------------

 
 function add_msg_npcinfo(nIndex, text)
	local num = getn(tbPlayerNpc[nIndex].szMsg)
	local szMsg = tbPlayerNpc[nIndex].szMsg 
	if num == 0 then
		tinsert(szMsg, 0 , text)
	else
		tinsert(szMsg, num , text)
		tremove(szMsg , 0)
	end

	local nTimer = tbPlayerNpc[nIndex].nTimer
	if nTimer ~= 0 then
		DelTimer(tbPlayerNpc[nIndex].nTimer)	
	end
	Msg2Player(szMsg)
	tbPlayerNpc[nIndex].nTimer = AddTimer(TimeDelMsg, "Auto_Del_MsgNpcInfo", nIndex)
	Send_MsgNpcInfo(nIndex)
 end


function Get_MsgNpcInfo(nIndex)
	local szMsg = ""
	local nMsg =  getn(tbPlayerNpc[nIndex].szMsg)
	if nMsg ~= nil then
		for i = 1 , nMsg do
			szMsg = ""..szMsg.." "..tbPlayerNpc[nIndex].szMsg[i - 1].."\n"
		end
	end
	return szMsg
end
function Auto_Del_MsgNpcInfo(nIndex)
	local nTimer = tbPlayerNpc[nIndex].nTimer
	local nMsg = getn(tbPlayerNpc[nIndex].szMsg)
	if nMsg ~= 0 then
		tremove(tbPlayerNpc[nIndex].szMsg, 0)
		Send_MsgNpcInfo(nIndex)
		return TimeDelMsg, nIndex
	else
		DelTimer(tbPlayerNpc[nIndex].nTimer)
		tbPlayerNpc[nIndex].nTimer = 0
		return 0, nIndex
	end
end
function Send_MsgNpcInfo(nIndex)
	a = PlayerIndex
	PlayerIndex = nIndex
	local player_name = GetName()
	if player_name ~= nil then
		local nMsg = getn(tbPlayerNpc[nIndex].szMsg)
		local szMsg = Get_MsgNpcInfo(PlayerIndex)
		local nHandle = OB_Create()
		if nMsg ~= 0 then
			ObjBuffer:PushByType(nHandle, OBJTYPE_STRING, szMsg)
			ScriptProtocol:SendData("emSCRIPT_PROTOCOL_OPEN_MSGNPC", nHandle) 
			OB_Release(nHandle)
		else
			ObjBuffer:PushByType(nHandle, OBJTYPE_STRING, szMsg)
			ScriptProtocol:SendData("emSCRIPT_PROTOCOL_OPEN_MSGNPC", nHandle)
			OB_Release(nHandle)
		end
	end
	PlayerIndex = a
end
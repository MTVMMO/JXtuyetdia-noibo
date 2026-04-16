--== Dong mo TinhNang/Event Server | 08/03/2023 ==--
-- 1 Bat	0 Tat
-- /script/global/nobitaxd/config/cfg_server.lua
-- Include("\\script\\global\\nobitaxd\\config\\cfg_server.lua")
-- Update Ver 2.0 31/01/2024

-- Thêi Gian Open Server
ThoiGianHetHanDiemTP = 202204161000 -- format tonumber(date("%Y%m%d%H%M"))
ThoiGianOpenStr = "10H H«m Nay 16-04-2022"

--== Settings May Chu ==--
CFG_HoTroTanThu	=	1
Level_KhoiTao	= 60	-- cap do ho tro tan thu khi tao nhan vat moi
Level_DaTau	= 90	-- cap do co the nhan nhiem vu
SLNV_DaTau	= 8000	-- So luong nhiem vu gioi han moi ngay
nLevelThienTu	= 10	-- cap do nang cap do thien tu (max = 10)

CFG_GiaTriVanLuongNhanNVBossST	=	1	-- Phi tien van nhan nhiem vu Boss sat thu
CFG_KILLER_MAXCOUNT	=	100	-- So luong Boss sat thu trong 1 ngay

CFG_SkillNhapMon	=	1	-- 0 mÆc ®Þnh	1 nhËn ®Õn kü n¨ng 6x	2 nhËn ®Õn kü n¨ng 6x full hÖ	3 nhËn ®Õn kü n¨ng 6x all ph¸i 
CGF_Battles_1Player	=	0	-- so nguoi toi thieu tong kim dc cong diem
CGF_SL_CamNangHK	=	100	-- so luong cam nang 1 ngay co the su dung
CGF_VuotAi_nPlayer	=	1	-- so nguoi toi thieu tham gia tinh nang vuot ai

--== Shop Item Phi Duy Tri May Chu ==--
CFG_ShopItemThuPhi	= 0
nKNB_NhatKy	= 2
nTD_THP	= 30
nTD_TDP	= 30
nTD_TTTAP	= 30
nTD_DTLB	= 1
nTD_LBTT	= 1
ID_Skill_Donate	= 966

--== Th­ëng Xu c¸c ho¹t ®éng m¸y chñ ==--
CFG_Xu_Boss_TieuHK	= 0
CFG_Xu_Boss_DaiHK	= 1
CFG_Xu_Boss_ThuyTacDauLinh	= 0
CFG_Xu_Boss_ST9x	= 0


--== Tinh nang Test Game ==--
CFG_ChayThuNghiem		= 0
	nlevel_test	= 79
	nKimNguyenBao	= 1
	nTienDong	= 100
	nNganLuong	= 10000000

--== Tinh nang ho tro==--
CFG_OnlineNhanThuong	= 0
CFG_OnlineNhanThuong_ActiveGetHuyenTinh	= 0
CFG_BaoRuongThanBiBacDauLaoNhan	= 0
CFG_NhiemVuGiaiHuynhDeBacDauLaoNhan	= 0
CFG_ThuongToanServerBossDocCoThienPhong	= 0
CFG_jxanniversary3	= 0
CFG_newbielvlup	= 0
CFG_playerlvlup	= 0
CFG_jx_web	= 0
CFG_tagnewplayer	= 0

--== Tinh nang may chu==--
CFG_ThienTu			= 0
CFG_ThatThanhDaiChien	= 0
CFG_BossSatThu		= 1
CFG_NhiemVuLongNgu		= 1
CFG_LienDau			= 0
CFG_AnBangHoanMy 		= 1
CFG_TrangBiBachKim 		= 0
CFG_TrungLuyenTrangBiBachKim 		= 0
CFG_TrangBiHoangKim 		= 1
CFG_DoiHuyetDon 		= 1
CFG_DoPhoHoangKim 		= 1
CFG_TrangBiHuyenTinh 	= 1
CFG_KhamNamDoXanh 		= 0
CFG_CuaHangTinhLuc 		= 0
CFG_PhongVanBaoDien		= 0
CFG_GreatNight		= 0
CFG_TrungSinh			= 0
CFG_LuyenDanTruyenCong	= 0
CFG_ThuanMaThuat		= 0
CFG_KyNangTrungSinh4		= 0
CFG_ViemDe			= 0
CFG_TopTuanTongKim		= 0	-- wushuangmengjiang
CFG_DoiTrangBiXanhDiemTK	= 0
CFG_TinSu			= 0

--== Event ==--		1/0	Note			S		E		Startus	decs
CFG_vm_birthplan		= 0	-- SN VLTK 1 Tuoi	11/06/2006	18/06/2006	Done
CFG_Act2Years2007		= 0	-- SN VLTK 2 Tuoi	11/06/2007	11/07/2027	Done
CFG_birthday_jieri_2009	= 0	-- SN VLTK		19/06/2009	19/07/2009	Done		Phien ban moi Hung Ba Thien Ha
CFG_menglan_2006		= 0	-- Vu Lan		08/08/2006	15/08/2006	Done
CFG_2006vm_NationalDay	= 0	-- Quoc Khanh		09/2006			Done
CFG_GUOQING2007		= 0	-- Quoc Khanh		25/08/2007	09/09/2007	Done
CFG_nationalday_2006		= 0	--			01/10/2006	03/10/2006	Done
CFG_mid_autumn05		= 0	-- Trung Thu		07/2005			Done
CFG_mid_autumn06		= 0	-- Trung Thu		07/2006			Done
CFG_zhongqiu2007		= 0	-- Trung Thu		07/2007			Done
CFG_xmas2006			= 0	-- Giang sinh		12/2006			Done
CFG_xmas2007			= 0	-- Giang sinh		12/2007			Done
CFG_yn_chunjie		= 0	-- Tet nguyen dang	01/2005			Done		mam ngu qua day nhe cac ban	
CFG_ma_chunjie		= 0	-- Tet nguyen dang	01/2006			Done	
CFG_newyear_2007		= 0	-- Tet nguyen dang	01/2007			Pending	
CFG_newyear_2008		= 0	-- Tet nguyen dang	01/2008			Done	
CFG_newyear_2009		= 0	-- Tet nguyen dang	01/2009			Done
CFG_qingren_jieri_2009	= 0	-- Le tinh nhan	01/2009			Done
CFG_jiefang_jieri2008	= 0	-- Giai phong		04/2008			Done
CFG_jiefang_jieri2009	= 1	-- Giai phong		04/2009			Done
CFG_jiefang_jieri2010	= 0	-- Giai phong		04/2010			Pending
CFG_cookies2007		= 0	-- 10/3		03/2007			Done
CFG_pingzi			= 0	-- SN VLTK 3 Tuoi	06/2008			Done
CFG_zhongqiu_jieri_2008	= 0	-- Trung Thu		07/2008			Done
CFG_zhongqiu_jieri_2009	= 0
CFG_feiyunrenwu		= 0	-- nhan thuong cap 60 90 100			Done
CFG_springfestival07		= 0
CFG_mengjiang2007		= 0	--			2007				Done

-- CFG	=	1 or 0	name	time	Loading
CFG_ChangeDestiny	= 0
CFG_shengdan_jieri2008	= 0
CFG_takeboxaward	= 0
CFG_fenghuo_hero	= 0
CFG_funv_jieri_2008	= 0
CFG_funv_jieri_2009	= 0
CFG_guoqing_jieri_2008	= 0
CFG_guoqing_jieri_2009	= 0
CFG_nanfangjiefangri	= 0
CFG_jiaoshi0810	= 0
CFG_jiaoshi0910	= 0
CFG_poster	= 0
CFG_spring_2006	= 0
CFG_storm	= 0
CFG_superplayeract2007	= 0
CFG_teacher_day_200711	= 0
CFG_teachersday06	= 0
CFG_revival	= 0

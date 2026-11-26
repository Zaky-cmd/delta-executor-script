-- ==================================================  
-- CEK DAFTAR PENGGUNA BLOKIR  
-- ==================================================  
local Players = game:GetService("Players")  
local player = Players.LocalPlayer  

local PENGGUNA_DIBLOKIR = {
	["NobodyRN"] = true,
	-- Tambahkan username lain di sini jika diperlukan
}

if PENGGUNA_DIBLOKIR[player.Name] or PENGGUNA_DIBLOKIR[player.DisplayName] then
	player:Kick("❌ Akses Ditolak: Kamu masuk daftar hitam dari menggunakan CEDOY MOUNT V5!")
	
	pcall(function()
		script:Destroy()
	end)
	return
end

-- ==================================================  
-- EKSEKUSI SKRIP UTAMA  
-- ==================================================  

--// CEDOY SPAMMER V5 - EDISI MOUNT MONOLITH V2 (PERBAIKAN CHAT UNIVERSAL)  
--// LocalScript -> StarterPlayerScripts  
  
local TweenService = game:GetService("TweenService")  
local TextChatService = game:GetService("TextChatService")  
local UserInputService = game:GetService("UserInputService")  
local Lighting = game:GetService("Lighting")  
local ReplicatedStorage = require(game:GetService("ReplicatedStorage"))
  
local playerGui = player:WaitForChild("PlayerGui")  
  
local LEBAR = 600  
local TINGGI = 300  

local LOGO_LINGKARAN_ID = "rbxassetid://74025040813053"
local LOGO_LOADING_ID = "rbxassetid://119982687437838"

-- ==================================================  
-- NAMA + BIO ROLEPLAY RGB (Dukungan Brookhaven / RE Opsional)  
-- ==================================================  
task.spawn(function()
	local RE = ReplicatedStorage:FindFirstChild("RE")
	if not RE then return end

	local NameRemote = RE:FindFirstChild("1RPNam1eTex1t")
	local ColorRemote = RE:FindFirstChild("1RPNam1eColo1r")

	if NameRemote then
		for i = 1, 2 do
			pcall(function()
				NameRemote:FireServer("RolePlayName", "👑! CEDOY MOUNT V5👑")
				NameRemote:FireServer("RolePlayBio", "MOUNT MONOLITH V2 • " .. player.Name .. " ⛰️")
			end)
			task.wait(0.1)
		end
	end

	-- Loop Warna RGB untuk Nama + Bio
	if ColorRemote then
		while true do
			local c = Color3.fromHSV((tick() % 5) / 5, 1, 1)
			pcall(function()
				ColorRemote:FireServer("PickingRPNameColor", c)
				ColorRemote:FireServer("PickingRPBioColor", c)
			end)
			task.wait(0.05)
		end
	end
end)
  
--==================================================  
-- GUI  
--==================================================  
  
local gui = Instance.new("ScreenGui")  
gui.Name = "CEDOY_MOUNT_MONOLITH_V5"  
gui.ResetOnSpawn = false  
gui.IgnoreGuiInset = true  
gui.Parent = playerGui  
  
--==================================================  
-- LOADING BLUR CEPAT + LOGO LOADING  
--==================================================  
  
local blur = Instance.new("BlurEffect")  
blur.Name = "CEDOY_LOADING_BLUR"  
blur.Size = 20  
blur.Parent = Lighting  
  
local overlay = Instance.new("Frame")  
overlay.Size = UDim2.fromScale(1,1)  
overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)  
overlay.BackgroundTransparency = 0.55  
overlay.BorderSizePixel = 0  
overlay.Parent = gui  
  
local loading = Instance.new("Frame")  
loading.AnchorPoint = Vector2.new(.5,.5)  
loading.Position = UDim2.fromScale(.5,.5)  
loading.Size = UDim2.fromOffset(350,155)  
loading.BackgroundColor3 = Color3.fromRGB(15,18,28)  
loading.BackgroundTransparency = .05  
loading.Parent = overlay  
  
Instance.new("UICorner",loading).CornerRadius = UDim.new(0,18)  

local loadLogo = Instance.new("ImageLabel")
loadLogo.Size = UDim2.fromOffset(42,42)
loadLogo.Position = UDim2.fromOffset(15,10)
loadLogo.BackgroundTransparency = 1
loadLogo.Image = LOGO_LOADING_ID
loadLogo.ScaleType = Enum.ScaleType.Fit
loadLogo.Parent = loading
  
local loadTitle = Instance.new("TextLabel")  
loadTitle.Size = UDim2.new(1,-72,0,35)  
loadTitle.Position = UDim2.fromOffset(64,14)  
loadTitle.BackgroundTransparency = 1  
loadTitle.Text = "CEDOY MOUNT V5"  
loadTitle.TextXAlignment = Enum.TextXAlignment.Left
loadTitle.TextColor3 = Color3.new(1,1,1)  
loadTitle.Font = Enum.Font.GothamBold  
loadTitle.TextSize = 19  
loadTitle.Parent = loading  
  
local loadPercent = Instance.new("TextLabel")  
loadPercent.Size = UDim2.new(1,-30,0,25)  
loadPercent.Position = UDim2.fromOffset(15,64)  
loadPercent.BackgroundTransparency = 1  
loadPercent.TextColor3 = Color3.fromRGB(210,210,220)  
loadPercent.Font = Enum.Font.Gotham  
loadPercent.TextSize = 14  
loadPercent.Text = "Memuat... 0%"  
loadPercent.Parent = loading  
  
local barBack = Instance.new("Frame")  
barBack.Size = UDim2.new(1,-40,0,9)  
barBack.Position = UDim2.fromOffset(20,108)  
barBack.BackgroundColor3 = Color3.fromRGB(48,52,62)  
barBack.Parent = loading  
  
Instance.new("UICorner",barBack).CornerRadius = UDim.new(1,0)  
  
local bar = Instance.new("Frame")  
bar.Size = UDim2.new(0,0,1,0)  
bar.BackgroundColor3 = Color3.fromRGB(180,185,195)  
bar.Parent = barBack  
  
Instance.new("UICorner",bar).CornerRadius = UDim.new(1,0)  
  
for i = 1, 100, 10 do  
	loadPercent.Text = "Memuat... "..i.."%"  
	bar.Size = UDim2.new(i/100, 0, 1, 0)
	task.wait(0.01)  
end  

loadPercent.Text = "Memuat... 100%"
bar.Size = UDim2.new(1, 0, 1, 0)
task.wait(0.05)  
  
overlay:Destroy()  
blur:Destroy()  

--==================================================  
-- FUNGSI CHAT UNIVERSAL  
--==================================================  
local function kirimPesanChat(msg)
	pcall(function()
		local channels = TextChatService:FindFirstChild("TextChannels")
		if channels and channels:FindFirstChild("RBXGeneral") then
			channels.RBXGeneral:SendAsync(msg)
		else
			local events = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
			if events and events:FindFirstChild("SayMessageRequest") then
				events.SayMessageRequest:FireServer(msg, "All")
			end
		end
	end)
end
  
--==================================================  
-- PESAN PEMBUKA SAAT DIJALANKAN  
--==================================================  
  
task.defer(function()  
	kirimPesanChat("_________________________________________ _____________________________________________________________________________________________! CEDOY MOUNT MONOLITH V2 Aktif, Awas Kepeleset!⛰️")
end)  
  
--==================================================  
-- GUI UTAMA  
--==================================================  
  
local main = Instance.new("Frame")  
main.Name = "Main"  
main.Size = UDim2.fromOffset(LEBAR,TINGGI)  
main.Position = UDim2.new(.5,-LEBAR/2,.5,-TINGGI/2)  
main.BackgroundColor3 = Color3.fromRGB(14,17,27)  
main.BorderSizePixel = 0  
main.Parent = gui  
  
Instance.new("UICorner",main).CornerRadius = UDim.new(0,18)  
  
local stroke = Instance.new("UIStroke")  
stroke.Color = Color3.fromRGB(80,85,105)  
stroke.Thickness = 1.5  
stroke.Transparency = .25  
stroke.Parent = main  
  
--==================================================  
-- BILAH ATAS  
--==================================================  
  
local top = Instance.new("Frame")  
top.Size = UDim2.new(1,0,0,48)  
top.BackgroundColor3 = Color3.fromRGB(22,25,35)  
top.BorderSizePixel = 0  
top.Parent = main  

local topLogo = Instance.new("ImageLabel")
topLogo.Size = UDim2.fromOffset(30,30)
topLogo.Position = UDim2.fromOffset(14,9)
topLogo.BackgroundTransparency = 1
topLogo.Image = LOGO_LINGKARAN_ID
topLogo.ScaleType = Enum.ScaleType.Fit
topLogo.Parent = top
  
local title = Instance.new("TextLabel")  
title.Size = UDim2.new(1,-100,1,0)  
title.Position = UDim2.fromOffset(50,0)  
title.BackgroundTransparency = 1  
title.Text = "CEDOY MOUNT V5 • MONOLITH"  
title.TextXAlignment = Enum.TextXAlignment.Left  
title.TextColor3 = Color3.new(1,1,1)  
title.Font = Enum.Font.GothamBold  
title.TextSize = 17  
title.Parent = top  
  
local close = Instance.new("TextButton")  
close.Size = UDim2.fromOffset(36,32)  
close.Position = UDim2.new(1,-45,0,8)  
close.BackgroundColor3 = Color3.fromRGB(105,35,48)  
close.Text = "⛰"  
close.TextColor3 = Color3.new(1,1,1)  
close.Font = Enum.Font.GothamBold  
close.TextSize = 18  
close.Parent = top  
  
Instance.new("UICorner",close).CornerRadius = UDim.new(0,9)  
  
--==================================================  
-- DRAG / GESER  
--==================================================  
  
local function buatBisaDigeser(frame,handle)  
	local dragging = false  
	local dragStart  
	local startPos  
  
	handle.InputBegan:Connect(function(input)  
		if input.UserInputType == Enum.UserInputType.MouseButton1  
			or input.UserInputType == Enum.UserInputType.Touch then  
  
			dragging = true  
			dragStart = input.Position  
			startPos = frame.Position  
  
			input.Changed:Connect(function()  
				if input.UserInputState == Enum.UserInputState.End then  
					dragging = false  
				end  
			end)  
		end  
	end)  
  
	UserInputService.InputChanged:Connect(function(input)  
		if dragging and (  
			input.UserInputType == Enum.UserInputType.MouseMovement  
			or input.UserInputType == Enum.UserInputType.Touch  
		) then  
			local delta = input.Position - dragStart  
			frame.Position = UDim2.new(  
				startPos.X.Scale,  
				startPos.X.Offset + delta.X,  
				startPos.Y.Scale,  
				startPos.Y.Offset + delta.Y  
			)  
		end  
	end)  
end  
  
buatBisaDigeser(main,top)  
  
--==================================================  
-- KOLOM INPUT  
--==================================================  
  
local function buatLabel(txt,x,y)  
	local l = Instance.new("TextLabel")  
	l.Size = UDim2.fromOffset(82,28)  
	l.Position = UDim2.fromOffset(x,y)  
	l.BackgroundTransparency = 1  
	l.Text = txt  
	l.TextXAlignment = Enum.TextXAlignment.Left  
	l.TextColor3 = Color3.fromRGB(195,198,208)  
	l.Font = Enum.Font.GothamMedium  
	l.TextSize = 13  
	l.Parent = main  
	return l  
end  
  
local function buatKotakInput(x,y,w,placeholder)  
	local b = Instance.new("TextBox")  
	b.Size = UDim2.fromOffset(w,30)  
	b.Position = UDim2.fromOffset(x,y)  
	b.BackgroundColor3 = Color3.fromRGB(28,31,42)  
	b.BorderSizePixel = 0  
	b.PlaceholderText = placeholder  
	b.PlaceholderColor3 = Color3.fromRGB(115,118,128)  
	b.TextColor3 = Color3.new(1,1,1)  
	b.Font = Enum.Font.Gotham  
	b.TextSize = 13  
	b.ClearTextOnFocus = false  
	b.Parent = main  
	Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)  
	return b  
end  
  
buatLabel("Target",18,62)  
local targetBox = buatKotakInput(100,61,180,"Nama target")  
  
buatLabel("Simbol",18,99)  
local symbolBox = buatKotakInput(100,98,180,"★")  
  
buatLabel("Jumlah",18,136)  
local countBox = buatKotakInput(100,135,180,"1 - 100")  
  
buatLabel("Emoji",305,62)  
local emojiBox = buatKotakInput(390,61,180,"😂")  
  
buatLabel("Jeda",305,99)  
local delayBox = buatKotakInput(390,98,180,"Detik (misal: 1)")  
  
buatLabel("Status",305,136)  
  
local status = Instance.new("TextLabel")  
status.Size = UDim2.fromOffset(180,30)  
status.Position = UDim2.fromOffset(390,135)  
status.BackgroundColor3 = Color3.fromRGB(28,31,42)  
status.Text = "● BERHENTI"  
status.TextColor3 = Color3.fromRGB(255,130,130)  
status.Font = Enum.Font.GothamBold  
status.TextSize = 12  
status.Parent = main  
  
Instance.new("UICorner",status).CornerRadius = UDim.new(0,8)  
  
--==================================================  
-- DAFTAR SIMBOL  
--==================================================  
  
local symbols = {  
	"★","☆","✦","✧","✪",  
	"⚡","☠","☢","☣","☯",  
	"♛","♕","♚","♔","♤",  
	"♠","♥","♦","♣","♪",  
	"♫","✿","❀","❁","❖",  
	"◆","◇","●","○","◉",  
	"◎","☀","☁","☂","☄",  
	"☾","☽","☼","☘","❄",  
	"🔥","💀","👑","😈","🤡",  
	"😂","😭","🥀","⚔","🗡",  
	"🛡","➤","➜","➳","➵",  
	"➸","➹","➷","➽","➺",  
	"➻","✓","✔","✕","✖",  
	"✰","✮","✯","✵","✶",  
	"∞","≠","≈","±","÷",  
	"×","∆","Ω","λ","♨",  
	"♻","☮","☸","✝","⚜",  
	"⚙","❗","❓","‼","⁉",  
	"⭕","🔱","💫","✨","💥"  
}  
  
local picker = Instance.new("Frame")  
picker.Size = UDim2.fromOffset(360,76)  
picker.Position = UDim2.fromOffset(18,174)  
picker.BackgroundColor3 = Color3.fromRGB(20,23,33)  
picker.BorderSizePixel = 0  
picker.Parent = main  
  
Instance.new("UICorner",picker).CornerRadius = UDim.new(0,10)  
  
local scroll = Instance.new("ScrollingFrame")  
scroll.Size = UDim2.new(1,-8,1,-8)  
scroll.Position = UDim2.fromOffset(4,4)  
scroll.BackgroundTransparency = 1  
scroll.BorderSizePixel = 0  
scroll.ScrollBarThickness = 3  
scroll.Parent = picker  
  
local grid = Instance.new("UIGridLayout")  
grid.CellSize = UDim2.fromOffset(62,28)  
grid.CellPadding = UDim2.fromOffset(5,4)  
grid.FillDirection = Enum.FillDirection.Horizontal  
grid.FillDirectionMaxCells = 5  
grid.SortOrder = Enum.SortOrder.LayoutOrder  
grid.Parent = scroll  
  
for i,symbol in ipairs(symbols) do  
	local button = Instance.new("TextButton")  
	button.LayoutOrder = i  
	button.BackgroundColor3 = Color3.fromRGB(31,34,45)  
	button.Text = symbol  
	button.TextColor3 = Color3.new(1,1,1)  
	button.Font = Enum.Font.Gotham  
	button.TextSize = 17  
	button.Parent = scroll  
  
	Instance.new("UICorner",button).CornerRadius = UDim.new(0,6)  
  
	button.MouseButton1Click:Connect(function()  
		symbolBox.Text = symbol  
	end)  
end  
  
grid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()  
	scroll.CanvasSize = UDim2.fromOffset(0, grid.AbsoluteContentSize.Y + 5)  
end)  
  
--==================================================  
-- KALIMAT TROLL MOUNT MONOLITH V2  
--==================================================  
  
local roasts = {  
	"JALUR MONOLITH LICIN BANGET, HATI-HATI BALIK KE BASECAMP",  
	"SUDAH SAMPAI PUNCAK ATAU MASIH NYANGKUT DI CHECKPOINT AWAL?",  
	"ANGIN DI ATAS KENCANG, JANGAN SAMPAI KEPELESET LAGI",  
	"NANJAKNYA SEMANGAT SEKALI, TAPI TURUNNYA LEBIH CEPAT",  
	"CHECKPOINT MASIH JAUH, JANGAN CEPAT CAPEK DI JALAN",  
	"BATU DI DEPAN LAGI NGE-PRANK, PEGANGAN YANG KUAT",  
	"SUMMIT UDAH KELIHATAN DARI JAUH, TAPI KAKINYA MINTA REHAT",  
	"GAYA NANJAKNYA SUDAH PRO, TAPI PIJAKANNYA SUKA MELESET",  
	"PELAN-PELAN BRO, SAYANG CAPEK-CAPEK MANJAT MOUNT MONOLITH",  
	"LIHAT JALAN DI DEPAN, BUKAN MALAH JATUH KE JURANG",  
	"BARU NAIK SEDIKIT UDAH MINTA DIJEMPUT KE BASECAMP",  
	"JADWAL SAMPAI SUMMIT MASIH DELAY LAMA",  
	"LANGKAHNYA MANTAP, TAPI GRAVITASINYA TERLALU AKRAB",  
	"JALUR INI BUTUH FOKUS, BUKAN SEKADAR MODAL NEKAT",  
	"SUDAH LEWAT POS AWAL TAPI MASIH BINGUNG ARAH PUNCAK",  
	"KABUT MONOLITH TURUN, JANGAN SAMPAI SALAH PIJAKAN",  
	"TARGET SUMMIT MASIH MENUNGGU, JANGAN MALAH DUDUK DI TENGAH JALAN",  
	"LONCATANNYA BERANI, MENDARATNYA BIKIN KAGET SENDIRI",  
	"SEMANGAT PENDAKI, TAPI JANGAN SAMPAI KEPELESET DUA KALI",  
	"POSISI DI GUNUNG MASIH TANDA TANYA BESAR",  
	"JALAN MENANJAK, TAPI KEKUATAN LOMPAT LAGI HEMAT ENERGI",  
	"PUNCAK MONOLITH MASIH KOKOH, PENDAKINYA LAGI UJI NYALI",  
	"AWAS SLIP DI TIKUNGAN, POIN SUMMIT BISA TERTUNDA",  
	"SUDAH DI COBA BERKALI-KALI, JALURNYA TETAP MENANTANG",  
	"SANTAI SAJA DI JALUR, YANG PENTING GAK NYUNGSEP",  
	"RUTE MONOLITH V2 MEMANG SUKA MENGUJI KESABARAN",  
	"JANGAN TERBURU-BURU KE SUMMIT, NANTI SALAH LONCAT",  
	"PEMANDANGAN BAGUS, TAPI FOKUS JANGAN SAMPAI HILANG",  
	"CHECKPOINT BERIKUTNYA MENUNGGU, AYO JANGAN NYERAH DULU",  
	"CERITA PENDAKIAN MONOLITH SELALU PENUH KEJUTAN"  
}  
  
--==================================================  
-- JUMLAH / SIMBOL  
--==================================================  
  
local function getCount()  
	local n = tonumber(countBox.Text) or 1  
	return math.clamp(math.floor(n),1,100)  
end  
  
local function getSymbols()  
	local s = symbolBox.Text  
	if s == "" then s = "★" end  
	local count = math.min(getCount(),20)  
	return string.rep(s,count)  
end  
  
local function getTargetName()  
	local name = targetBox.Text:gsub("^%s*(.-)%s*$","%1")  
	if name == "" then name = "Target" end  
	return name  
end  
  
--==================================================  
-- PRATINJAU PESAN  
--==================================================  
  
local preview = Instance.new("TextLabel")  
preview.Size = UDim2.fromOffset(552,35)  
preview.Position = UDim2.fromOffset(30,256)  
preview.BackgroundColor3 = Color3.fromRGB(24,27,38)  
preview.TextColor3 = Color3.fromRGB(80,255,100)  
preview.TextWrapped = true  
preview.Font = Enum.Font.GothamBold  
preview.TextSize = 10  
preview.Text = "Pratinjau..."  
preview.Parent = main  
  
Instance.new("UICorner",preview).CornerRadius = UDim.new(0,8)  
  
local function updatePreview()  
	local symbolsText = getSymbols()  
	local targetName = getTargetName()  
	preview.Text =  
		"@" .. targetName  
		.." "  
		..symbolsText  
		.." | "  
		..roasts[1]  
		.." | "  
		..(emojiBox.Text ~= "" and emojiBox.Text or "😂")  
		.." | "  
		..symbolsText  
end  
  
targetBox:GetPropertyChangedSignal("Text"):Connect(updatePreview)  
symbolBox:GetPropertyChangedSignal("Text"):Connect(updatePreview)  
countBox:GetPropertyChangedSignal("Text"):Connect(updatePreview)  
emojiBox:GetPropertyChangedSignal("Text"):Connect(updatePreview)  
  
updatePreview()  
  
--==================================================  
-- MULAI / BERHENTI  
--==================================================  
  
local start = Instance.new("TextButton")  
start.Size = UDim2.fromOffset(100,30)  
start.Position = UDim2.fromOffset(400,174)  
start.BackgroundColor3 = Color3.fromRGB(35,105,70)  
start.Text = "▶ MULAI"  
start.TextColor3 = Color3.new(1,1,1)  
start.Font = Enum.Font.GothamBold  
start.TextSize = 12  
start.Parent = main  
  
Instance.new("UICorner",start).CornerRadius = UDim.new(0,8)  
  
local stop = Instance.new("TextButton")  
stop.Size = UDim2.fromOffset(100,30)  
stop.Position = UDim2.fromOffset(485,208)  
stop.BackgroundColor3 = Color3.fromRGB(110,38,50)  
stop.Text = "■ STOP"  
stop.TextColor3 = Color3.new(1,1,1)  
stop.Font = Enum.Font.GothamBold  
stop.TextSize = 12  
stop.Parent = main  
  
Instance.new("UICorner",stop).CornerRadius = UDim.new(0,8)  
  
--==================================================  
-- LOOP PENGIRIMAN PESAN  
--==================================================  
  
local running = false  
local roastIndex = 1  
  
local function sendTestMessage()  
	local symbolsText = getSymbols()  
	local targetName = getTargetName()  
	local message =  
		"@" .. targetName  
		.." "  
		..symbolsText  
		.." | "  
		..roasts[roastIndex]  
		.." | "  
		..(emojiBox.Text ~= "" and emojiBox.Text or "😂")  
		.." | "  
		..symbolsText  
  
	roastIndex += 1  
	if roastIndex > #roasts then roastIndex = 1 end  
  
	kirimPesanChat(message)  
end  
  
start.MouseButton1Click:Connect(function()  
	if running then return end  
	running = true  
	start.Text = "● JALAN"  
	status.Text = "● JALAN"  
	status.TextColor3 = Color3.fromRGB(100,240,145)  
  
	task.spawn(function()  
		while running do  
			sendTestMessage()  
			local delayValue = tonumber(delayBox.Text) or 1  
			delayValue = math.max(0.1, delayValue)  
			task.wait(delayValue)  
		end  
	end)  
end)  
  
stop.MouseButton1Click:Connect(function()  
	running = false  
	start.Text = "▶ MULAI"  
	status.Text = "● BERHENTI"  
	status.TextColor3 = Color3.fromRGB(255,130,130)  
end)  
  
--==================================================  
-- TOMBOL LOGO LINGKARAN MENGAMBANG  
--==================================================  
  
local crownBtn = Instance.new("ImageButton")  
crownBtn.Size = UDim2.fromOffset(55,55)  
crownBtn.Position = UDim2.new(1,-75,1,-80)  
crownBtn.BackgroundColor3 = Color3.fromRGB(20,23,33)  
crownBtn.Image = LOGO_LINGKARAN_ID
crownBtn.ScaleType = Enum.ScaleType.Fit
crownBtn.Visible = true  
crownBtn.Parent = gui  
  
Instance.new("UICorner",crownBtn).CornerRadius = UDim.new(1,0)  
  
local crownStroke = Instance.new("UIStroke")  
crownStroke.Color = Color3.fromRGB(255,215,0)  
crownStroke.Thickness = 2  
crownStroke.Parent = crownBtn  
  
buatBisaDigeser(crownBtn, crownBtn)  
  
local isOpen = true  
crownBtn.MouseButton1Click:Connect(function()  
	if isOpen then  
		isOpen = false  
		local tween = TweenService:Create(  
			main,  
			TweenInfo.new(.2,Enum.EasingStyle.Back,Enum.EasingDirection.In),  
			{ Size = UDim2.fromOffset(0,0), Rotation = 12 }  
		)  
		tween:Play()  
		tween.Completed:Wait()  
		main.Visible = false  
		main.Rotation = 0  
		main.Size = UDim2.fromOffset(LEBAR,TINGGI)  
	else  
		isOpen = true  
		main.Visible = true  
		main.Size = UDim2.fromOffset(0,0)  
		TweenService:Create(  
			main,  
			TweenInfo.new(.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),  
			{ Size = UDim2.fromOffset(LEBAR,TINGGI) }  
		):Play()  
	end  
end)

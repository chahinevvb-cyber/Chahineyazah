--[[
    EMERALD HUB  |  LocalScript واحد فقط
    مكانه: StarterPlayer > StarterPlayerScripts

    تبويب Main فيه الأزرار الثلاثة:
      1) AUTO CLICKER  -> يضغط على الشاشة الفاضية فقط (ما يضغط على أي زر/واجهة)
      2) ESP PLAYERS   -> إضاءة خضراء + اسم على كل اللاعبين
      3) AUTO DUELS    -> يتبع أقرب لاعب ويمشي وينط معه
]]

---------------------------------------------------------------------
-- الإعدادات
---------------------------------------------------------------------
local CONFIG = {
	Title = "CHAHINE HUB",

	-- رقم صورة اللوقو (ارفعها على Roblox وحط الرقم هنا). لو فاضي يطلع الاسم نص عادي
	-- اللوقو في هيدر الواجهة (false = ما يطلع، يطلع بس صغير فوق اسمك في روبلوكس)
	HeaderLogo = false,
	-- اللوقو الصغير فوق اسمك: الارتفاع فوق الراس (ستود) وعرض الصورة
	OverheadHeight = 3.8,
	OverheadWidth = 110,
	LogoImageId = "72587478226027",
	-- أرقام احتياطية: لو الأول ما اشتغل يجرّب هذول بالترتيب
	LogoFallbackIds = { "132488300229642" },

	-- رسالة تنكتب لحالها في الشات أول ما تدخل الواجهة (خليها فاضية "" لإلغائها)
	AutoChatMessage = "",

	-- اسم اللي يرسل الكودات (مثل "JumpScare: CODE"). الزر ياخذ بس اللي يجي بعد هالاسم
	CodeSender = "JumpScare",
	CodeJoinWindow = 6, -- القطع اللي تنرسل خلال هالثواني تنجمع في كود واحد
	CodeUppercase = true, -- يجرّب الكود بحروف كبيرة أول (ILOVETHEKITCHEN)
	Subtitle = "Spectral Control",

	Keys = { "EMERALD-2026-VIP", "ADMIN-KEY-123" },
	-- رابط ياخذ منه الناس المفتاح (يتنسخ لما يضغطون الزر)
	KeyLink = "https://www.tiktok.com/@wld.khalil7",

	MaxAttempts = 5,
	LockSeconds = 30,
	Transparency = 0.12,
	ToggleKey = Enum.KeyCode.RightShift,

	-- رقم الصورة (نص)
	BackgroundImageId = "126956111934651",
	BackgroundImageTransparency = 0.4, -- كبّره لو تبي الصورة أخف، صغّره لو تبيها أوضح

	FollowDistance = 2.5, -- كم يقرب من اللاعب (أقل = ألصق)
	StickRange = 60, -- لو الدفع بعّدك أقل من هالمسافة ينقلك له فوراً

	-- HITBOX: كم ستود تزيد على كل جهة من حجم الأداة (كبّره/صغّره)
	HitboxExtra = 5,

	-- أسماء الحسابات (Username): تدخل مباشرة بدون مفتاح ويطلع لها [OWNER]
	OwnerNames = { "iriirigjfkjf", "TN7VC_TN" },

	-- الأغنية (رقم الصوت كنص)
	MusicId = "86503267790406",
	MusicName = "My Song",

	-- رقم السكن اللي يتحط على شخصيتك لما تطلع الواجهة (فاضي = ما يغيّر السكن)
	SkinId = "93659320949673",

	-- رقم أنيميشن المشية (Animation ID) تتحط تلقائياً أول ما تطلع الواجهة. فاضي = ما يغيّر المشية
	WalkAnimationId = "",
	-- أو رقم مودل من المتجر (Creator Store) فيه أنيميشن مشية. السكربت يطلع الأنيميشن منه لحاله
	WalkModelId = "",

	-- قفل اللعبة: السكربت يشتغل بس في اللعبة اللي أرقامها هنا (فاضي = يشتغل بأي لعبة)
	-- PlaceId = رقم المكان، GameId = رقم اللعبة (الاثنين يطلعون في الـ Output أول ما تشغّل السكربت)
	AllowedPlaceIds = { 119794319382738 },
	AllowedGameIds = { 10048187365 },
}

print("[CHAHINE HUB] PlaceId:", game.PlaceId, "| GameId:", game.GameId)
do
	local function inList(list, id)
		for _, v in ipairs(list) do
			if v == id then
				return true
			end
		end
		return false
	end
	-- واجهة التحذير: تطلع بدل السكربت لو انشغّل في لعبة ثانية
	local function showLockScreen()
		local TweenService = game:GetService("TweenService")
		local TIKTOK = "https://www.tiktok.com/@wld.khalil7"
		local parent
		local okHui, hui = pcall(function()
			return gethui and gethui()
		end)
		if okHui and hui then
			parent = hui
		else
			parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
		end
		local old = parent:FindFirstChild("ChahineLockScreen")
		if old then
			old:Destroy()
		end

		local function make(class, props, par)
			local o = Instance.new(class)
			for k, v in pairs(props or {}) do
				o[k] = v
			end
			o.Parent = par
			return o
		end

		local sg = make("ScreenGui", {
			Name = "ChahineLockScreen",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 1000,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		}, parent)

		local dim = make("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, sg)
		TweenService:Create(dim, TweenInfo.new(0.5), { BackgroundTransparency = 0.35 }):Play()

		local card = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(390, 270),
			BackgroundColor3 = Color3.fromRGB(14, 8, 10),
			BorderSizePixel = 0,
			ClipsDescendants = true,
		}, dim)
		make("UICorner", { CornerRadius = UDim.new(0, 26) }, card)
		local scale = make("UIScale", { Scale = 0.6 }, card)
		TweenService:Create(
			scale,
			TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
			{ Scale = 1 }
		):Play()

		-- خلفية متدرجة حمراء داكنة
		local bgGrad = make("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 10, 14)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 6, 8)),
			}),
		}, card)

		-- إطار نيون يدور
		local stroke = make("UIStroke", { Thickness = 3, Color = Color3.new(1, 1, 1) }, card)
		local strokeGrad = make("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 60, 60)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 170, 40)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 60, 60)),
			}),
		}, stroke)
		TweenService:Create(
			strokeGrad,
			TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
			{ Rotation = 360 }
		):Play()

		-- نبض توهج خلف الأيقونة
		local glow = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0, 52),
			Size = UDim2.fromOffset(90, 90),
			BackgroundColor3 = Color3.fromRGB(255, 70, 50),
			BackgroundTransparency = 0.8,
			BorderSizePixel = 0,
		}, card)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, glow)
		TweenService:Create(
			glow,
			TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{ Size = UDim2.fromOffset(130, 130), BackgroundTransparency = 0.93 }
		):Play()

		make("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0, 52),
			Size = UDim2.fromOffset(70, 70),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack,
			Text = "⚠",
			TextSize = 54,
			TextColor3 = Color3.fromRGB(255, 190, 50),
		}, card)

		local title = make("TextLabel", {
			Position = UDim2.fromOffset(0, 94),
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack,
			Text = "WARNING",
			TextSize = 30,
			TextColor3 = Color3.new(1, 1, 1),
		}, card)
		make("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 70)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 190, 60)),
			}),
		}, title)

		make("TextLabel", {
			Position = UDim2.fromOffset(24, 132),
			Size = UDim2.new(1, -48, 0, 56),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "Don't use the script for other game or u get hacking in ur pet",
			TextSize = 17,
			TextWrapped = true,
			TextColor3 = Color3.fromRGB(255, 232, 232),
		}, card)

		-- زر نسخ رابط التيك توك
		local btn = make("TextButton", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 200),
			Size = UDim2.fromOffset(300, 48),
			BackgroundColor3 = Color3.fromRGB(16, 16, 18),
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			ClipsDescendants = true,
		}, card)
		make("UICorner", { CornerRadius = UDim.new(0, 24) }, btn)
		local bst = make("UIStroke", { Thickness = 2.2, Color = Color3.new(1, 1, 1) }, btn)
		local bstGrad = make("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(37, 244, 238)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(254, 44, 85)),
			}),
		}, bst)
		TweenService:Create(
			bstGrad,
			TweenInfo.new(2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
			{ Rotation = 360 }
		):Play()

		-- أيقونة تيك توك مرسومة (علامة ♪ بظل سماوي وأحمر)
		local icon = make("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 14, 0.5, 0),
			Size = UDim2.fromOffset(32, 32),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
		}, btn)
		make("UICorner", { CornerRadius = UDim.new(0, 9) }, icon)
		local function note(color, dx, dy, z)
			make("TextLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, dx, 0.5, dy),
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBlack,
				Text = "♪",
				TextSize = 24,
				TextColor3 = color,
				ZIndex = z,
			}, icon)
		end
		note(Color3.fromRGB(37, 244, 238), -1.6, -1.2, 1)
		note(Color3.fromRGB(254, 44, 85), 1.6, 1.2, 2)
		note(Color3.new(1, 1, 1), 0, 0, 3)

		local btnLabel = make("TextLabel", {
			Position = UDim2.fromOffset(54, 0),
			Size = UDim2.new(1, -62, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "Copy TikTok link",
			TextSize = 18,
			TextColor3 = Color3.new(1, 1, 1),
			TextXAlignment = Enum.TextXAlignment.Left,
		}, btn)

		-- لمعة تمر على الزر
		local shine = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(-0.3, 0, 0.5, 0),
			Size = UDim2.new(0.12, 0, 2, 0),
			Rotation = 20,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.82,
			BorderSizePixel = 0,
		}, btn)
		task.spawn(function()
			while sg.Parent do
				shine.Position = UDim2.new(-0.3, 0, 0.5, 0)
				TweenService:Create(shine, TweenInfo.new(1.2, Enum.EasingStyle.Sine), { Position = UDim2.new(1.3, 0, 0.5, 0) }):Play()
				task.wait(3)
			end
		end)

		-- لو الـ executor ما يدعم النسخ: نعرض الرابط عشان تنسخه بيدك
		local canCopy = type(setclipboard) == "function" or type(toclipboard) == "function"
		if not canCopy then
			make("TextBox", {
				AnchorPoint = Vector2.new(0.5, 0),
				Position = UDim2.new(0.5, 0, 0, 250),
				Size = UDim2.new(1, -40, 0, 16),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				Text = TIKTOK,
				TextSize = 12,
				TextColor3 = Color3.fromRGB(190, 190, 190),
				ClearTextOnFocus = false,
				TextEditable = false,
			}, card)
		end

		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(30, 30, 34) }):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(16, 16, 18) }):Play()
		end)
		local busy = false
		btn.MouseButton1Click:Connect(function()
			pcall(function()
				if setclipboard then
					setclipboard(TIKTOK)
				elseif toclipboard then
					toclipboard(TIKTOK)
				end
			end)
			if busy then
				return
			end
			busy = true
			btnLabel.Text = canCopy and "Copied!" or "Copy the link below"
			task.wait(1.6)
			btnLabel.Text = "Copy TikTok link"
			busy = false
		end)

		-- زر إغلاق
		local close = make("TextButton", {
			Position = UDim2.new(1, -40, 0, 10),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = Color3.fromRGB(40, 20, 22),
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			Text = "✕",
			TextSize = 14,
			TextColor3 = Color3.fromRGB(255, 200, 200),
		}, card)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, close)
		close.MouseButton1Click:Connect(function()
			TweenService:Create(scale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Scale = 0 }):Play()
			TweenService:Create(dim, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
			task.wait(0.3)
			sg:Destroy()
		end)
	end

	local locked = #CONFIG.AllowedPlaceIds > 0 or #CONFIG.AllowedGameIds > 0
	if locked and not (inList(CONFIG.AllowedPlaceIds, game.PlaceId) or inList(CONFIG.AllowedGameIds, game.GameId)) then
		warn("[CHAHINE HUB] This script only works in its original game.")
		task.spawn(showLockScreen)
		return
	end
end

---------------------------------------------------------------------
-- Services
---------------------------------------------------------------------
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

---------------------------------------------------------------------
-- الألوان
---------------------------------------------------------------------
local C = {
	Dark = Color3.fromRGB(6, 30, 20),
	Deep = Color3.fromRGB(10, 48, 32),
	Mid = Color3.fromRGB(20, 100, 62),
	Accent = Color3.fromRGB(46, 204, 113),
	Light = Color3.fromRGB(144, 238, 176),
	Text = Color3.fromRGB(232, 255, 240),
	Muted = Color3.fromRGB(150, 200, 170),
	Error = Color3.fromRGB(255, 99, 99),
	Card = Color3.fromRGB(7, 26, 18),
	Teal = Color3.fromRGB(40, 230, 200),
	Lime = Color3.fromRGB(170, 255, 120),
}

---------------------------------------------------------------------
-- أدوات مساعدة
---------------------------------------------------------------------
local alive = true
local connections = {}

-- ===== حفظ الإعدادات (Save Config) =====
local HttpService = game:GetService("HttpService")
local Config = {
	file = "EmeraldHub_config.json",
	data = {},
	getters = {},
	pending = {},
	loading = false,
}
function Config.load()
	pcall(function()
		if isfile and readfile and isfile(Config.file) then
			local decoded = HttpService:JSONDecode(readfile(Config.file))
			if type(decoded) == "table" then
				Config.data = decoded
			end
		end
	end)
end
function Config.save()
	if not writefile then
		return false
	end
	local out = {}
	for key, get in pairs(Config.getters) do
		local ok, v = pcall(get)
		if ok then
			out[key] = v
		end
	end
	local ok = pcall(function()
		writefile(Config.file, HttpService:JSONEncode(out))
	end)
	return ok
end
function Config.applyPending()
	Config.loading = true
	for _, fn in ipairs(Config.pending) do
		pcall(fn)
	end
	Config.pending = {}
	task.delay(0.5, function()
		Config.loading = false
	end)
end
Config.load()

-- ===== الثيم (ألوان الواجهة + الأنيميشنات) =====
local Theme = {
	file = "EmeraldHub_theme.json",
	baseHue = Color3.fromRGB(46, 204, 113):ToHSV(),
	anim = { flames = true, embers = true, sparks = true, blobs = true, logo = true, shine = true, spin = true },
	fx = { flames = {}, blobs = {}, shines = {}, tweens = {}, halo = nil, logoScale = nil },
	gui = nil,
	savedHue = nil,
	size = 1,
	extra = {},
}
Theme.hue = Theme.baseHue

local function hueDist(a, b)
	local d = math.abs(a - b) % 1
	return math.min(d, 1 - d)
end

function Theme.shiftColor(c, delta)
	local h, sat, v = c:ToHSV()
	if sat < 0.2 or v < 0.02 or hueDist(h, Theme.hue) > 0.17 then
		return c
	end
	return Color3.fromHSV((h + delta) % 1, sat, v)
end

function Theme.save()
	if not writefile then
		return
	end
	pcall(function()
		writefile(Theme.file, HttpService:JSONEncode({ hue = Theme.hue, anim = Theme.anim, size = Theme.size }))
	end)
end

function Theme.load()
	pcall(function()
		if isfile and readfile and isfile(Theme.file) then
			local d = HttpService:JSONDecode(readfile(Theme.file))
			if type(d) == "table" then
				if type(d.hue) == "number" then
					Theme.savedHue = d.hue % 1
				end
				if type(d.size) == "number" then
					Theme.size = math.clamp(d.size, 0.6, 1.5)
				end
				if type(d.anim) == "table" then
					for k, v in pairs(d.anim) do
						if Theme.anim[k] ~= nil and type(v) == "boolean" then
							Theme.anim[k] = v
						end
					end
				end
			end
		end
	end)
end

local themeColorProps = { "BackgroundColor3", "TextColor3", "ImageColor3", "BorderColor3", "ScrollBarImageColor3", "TextStrokeColor3" }

function Theme.apply(newHue, save)
	newHue = newHue % 1
	local delta = newHue - Theme.hue
	if math.abs(delta) > 1e-4 then
		for k, v in pairs(C) do
			if k ~= "Error" then
				C[k] = Theme.shiftColor(v, delta)
			end
		end
		if Theme.gui then
			local targets = Theme.gui:GetDescendants()
			for i = #Theme.extra, 1, -1 do
				if Theme.extra[i].Parent then
					table.insert(targets, Theme.extra[i])
				else
					table.remove(Theme.extra, i)
				end
			end
			for _, inst in ipairs(targets) do
				if not inst:GetAttribute("NoTheme") then
					for _, prop in ipairs(themeColorProps) do
						pcall(function()
							local v = inst[prop]
							if typeof(v) == "Color3" then
								local n = Theme.shiftColor(v, delta)
								if n ~= v then
									inst[prop] = n
								end
							end
						end)
					end
					if inst:IsA("UIStroke") then
						inst.Color = Theme.shiftColor(inst.Color, delta)
					elseif inst:IsA("UIGradient") then
						local kps = {}
						for i, kp in ipairs(inst.Color.Keypoints) do
							kps[i] = ColorSequenceKeypoint.new(kp.Time, Theme.shiftColor(kp.Value, delta))
						end
						inst.Color = ColorSequence.new(kps)
					end
				end
			end
		end
	end
	Theme.hue = newHue
	if Theme.onApply then
		pcall(Theme.onApply)
	end
	if save then
		Theme.save()
	end
end

function Theme.applyAnim()
	for _, f in ipairs(Theme.fx.flames) do
		if f.Parent then
			f.Visible = Theme.anim.flames
		end
	end
	for _, f in ipairs(Theme.fx.blobs) do
		if f.Parent then
			f.Visible = Theme.anim.blobs
		end
	end
	for _, f in ipairs(Theme.fx.shines) do
		if f.Parent then
			f.Visible = Theme.anim.shine
		end
	end
	for _, tw in ipairs(Theme.fx.tweens) do
		if Theme.anim.logo then
			tw:Play()
		else
			tw:Pause()
		end
	end
	if Theme.fx.halo then
		Theme.fx.halo.Visible = Theme.anim.logo
	end
	if Theme.fx.logoScale and not Theme.anim.logo then
		Theme.fx.logoScale.Scale = 1
	end
end

Theme.load()
local spinners = {}
local slowSpinners = {}

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	if parent then
		o.Parent = parent
	end
	return o
end

local function tween(o, t, props, style, dir)
	local tw = TweenService:Create(
		o,
		TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

-- كل الحواف تتسجل هنا، ولو لعبة مسحتها أو غيّرتها تنرجع لحالها
local cornerRegistry = {}

local function corner(parent, r)
	local radius = UDim.new(0, r or 16)
	local c = new("UICorner", { CornerRadius = radius }, parent)
	table.insert(cornerRegistry, { parent = parent, radius = radius, inst = c })
	return c
end

local function pill(parent)
	local radius = UDim.new(0.5, 0)
	local c = new("UICorner", { CornerRadius = radius }, parent)
	table.insert(cornerRegistry, { parent = parent, radius = radius, inst = c })
	return c
end

task.spawn(function()
	while alive do
		task.wait(0.4)
		for i = #cornerRegistry, 1, -1 do
			local e = cornerRegistry[i]
			if not e.parent or not e.parent.Parent then
				table.remove(cornerRegistry, i)
			else
				local c = e.inst
				if not c or c.Parent ~= e.parent then
					e.inst = new("UICorner", { CornerRadius = e.radius }, e.parent)
				elseif c.CornerRadius ~= e.radius then
					c.CornerRadius = e.radius
				end
			end
		end
	end
end)

local function bgGradient(parent, rot)
	return new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Dark),
			ColorSequenceKeypoint.new(0.6, C.Deep),
			ColorSequenceKeypoint.new(1, C.Mid),
		}),
		Rotation = rot or 60,
	}, parent)
end

local function accentGradient(parent, rot)
	return new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Mid),
			ColorSequenceKeypoint.new(1, C.Accent),
		}),
		Rotation = rot or 0,
	}, parent)
end

local function glowStroke(parent, thickness)
	local stroke = new("UIStroke", {
		Thickness = thickness or 1.6,
		Color = Color3.new(1, 1, 1),
		Transparency = 0.15,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
	local g = new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Light),
			ColorSequenceKeypoint.new(0.5, C.Mid),
			ColorSequenceKeypoint.new(1, C.Light),
		}),
	}, stroke)
	table.insert(spinners, g)
	return stroke
end

local function makeDraggable(handle, target)
	local dragging, dragInput, dragStart, startPos

	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	handle.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	table.insert(connections, UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local d = input.Position - dragStart
			target.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y
			)
		end
	end))
end

local function baseScale()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	return math.clamp(math.min(vp.X / 640, vp.Y / 410), 0.5, 1) * Theme.size
end

---------------------------------------------------------------------
-- ScreenGui + Blur
---------------------------------------------------------------------
local gui = new("ScreenGui", {
	Name = "EmeraldHub_" .. math.random(1000, 9999),
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 100,
})
-- نحطها في مكان ما تقدر ألعاب تعدّل فيه (gethui)، وإلا PlayerGui
do
	local okHui, hui = pcall(function()
		return gethui and gethui()
	end)
	gui.Parent = (okHui and hui) or playerGui
end
Theme.gui = gui

local blur = new("BlurEffect", { Size = 0, Name = "EmeraldBlur" }, Lighting)
tween(blur, 0.8, { Size = 14 })

table.insert(connections, RunService.Heartbeat:Connect(function(dt)
	if not Theme.anim.spin then
		return
	end
	for _, g in ipairs(spinners) do
		if g.Parent then
			g.Rotation = (g.Rotation + dt * 60) % 360
		end
	end
	for _, g in ipairs(slowSpinners) do
		if g.Parent then
			g.Rotation = (g.Rotation + dt * 7) % 360
		end
	end
end))

---------------------------------------------------------------------
-- الإشعارات
---------------------------------------------------------------------
local notifHolder = new("Frame", {
	Name = "Notifications",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -14, 1, -14),
	Size = UDim2.fromOffset(250, 300),
	BackgroundTransparency = 1,
}, gui)
new("UIListLayout", {
	Padding = UDim.new(0, 8),
	VerticalAlignment = Enum.VerticalAlignment.Bottom,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
	SortOrder = Enum.SortOrder.LayoutOrder,
}, notifHolder)

local function notify(title, text, color)
	if Config.loading then
		return
	end
	color = color or C.Accent
	local wrap = new("Frame", {
		Size = UDim2.fromOffset(240, 56),
		BackgroundTransparency = 1,
	}, notifHolder)
	local card = new("Frame", {
		Position = UDim2.fromOffset(260, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = C.Dark,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
	}, wrap)
	corner(card, 16)
	bgGradient(card, 20)
	new("UIStroke", { Color = color, Thickness = 1.2, Transparency = 0.2 }, card)
	local bar = new("Frame", {
		Size = UDim2.new(0, 4, 1, -22),
		Position = UDim2.fromOffset(12, 11),
		BackgroundColor3 = color,
		BorderSizePixel = 0,
	}, card)
	pill(bar)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(26, 6),
		Size = UDim2.new(1, -34, 0, 20),
		Font = Enum.Font.GothamBold,
		Text = title,
		TextSize = 14,
		TextColor3 = C.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, card)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(26, 26),
		Size = UDim2.new(1, -34, 0, 22),
		Font = Enum.Font.Gotham,
		Text = text,
		TextSize = 12,
		TextColor3 = C.Muted,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, card)

	tween(card, 0.5, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Back)
	task.delay(3, function()
		if card.Parent then
			tween(card, 0.4, { Position = UDim2.fromOffset(260, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			task.wait(0.45)
			wrap:Destroy()
		end
	end)
end

---------------------------------------------------------------------
-- الميزات
---------------------------------------------------------------------
local Features = {}

-- ========== 1) AUTO CLICKER ==========
local clicking = false
local cps = 10

local function isFreeSpot(x, y)
	local inset = GuiService:GetGuiInset()
	return #playerGui:GetGuiObjectsAtPosition(x, y) == 0
		and #playerGui:GetGuiObjectsAtPosition(x, y - inset.Y) == 0
end

local function findFreeSpot()
	local cam = workspace.CurrentCamera
	if not cam then
		return nil
	end
	local vp = cam.ViewportSize
	for _ = 1, 15 do
		local x = math.random(math.floor(vp.X * 0.25), math.floor(vp.X * 0.75))
		local y = math.random(math.floor(vp.Y * 0.25), math.floor(vp.Y * 0.75))
		if isFreeSpot(x, y) then
			return Vector2.new(x, y)
		end
	end
	return nil
end

task.spawn(function()
	while alive do
		if clicking then
			local pos = findFreeSpot()
			if pos then
				pcall(function()
					VirtualUser:CaptureController()
					VirtualUser:ClickButton1(pos)
				end)
			end
			local ch = player.Character
			local tool = ch and ch:FindFirstChildOfClass("Tool")
			if tool then
				pcall(function()
					tool:Activate()
				end)
			end
		end
		task.wait(1 / math.max(cps, 1))
	end
end)

function Features.SetClicker(on)
	clicking = on
end
function Features.SetCPS(v)
	cps = v
end

-- ========== 2) ESP PLAYERS (هيكل عظمي + اسم + مسافة + دم) ==========
local espOn = false
local espObjs = {} -- [plr] = { folder, bones, label }

local R15Bones = {
	{ "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
}
local R6Bones = {
	{ "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
	{ "Torso", "Left Leg" }, { "Torso", "Right Leg" },
}

local function clearEsp(plr)
	local ch = plr.Character
	if ch then
		for _, n in ipairs({ "EmeraldESP", "EmeraldTag", "EmeraldSkeleton" }) do
			local o = ch:FindFirstChild(n)
			if o then
				o:Destroy()
			end
		end
	end
	espObjs[plr] = nil
end

local function applyEsp(plr)
	if plr == player then
		return
	end
	local ch = plr.Character
	if not ch then
		return
	end
	clearEsp(plr)

	-- إطار خفيف حول الجسم
	new("Highlight", {
		Name = "EmeraldESP",
		Adornee = ch,
		FillColor = C.Accent,
		OutlineColor = C.Light,
		FillTransparency = 0.85,
		OutlineTransparency = 0.2,
		DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
	}, ch)

	-- الهيكل العظمي
	local hum = ch:FindFirstChildOfClass("Humanoid")
	local isR15 = (hum and hum.RigType == Enum.HumanoidRigType.R15) or ch:FindFirstChild("UpperTorso") ~= nil
	local list = isR15 and R15Bones or R6Bones
	local folder = new("Folder", { Name = "EmeraldSkeleton" }, ch)
	local bones = {}
	for _, pair in ipairs(list) do
		local ad = new("BoxHandleAdornment", {
			Size = Vector3.new(0.14, 0.14, 0.5),
			Color3 = C.Light,
			Transparency = 0.05,
			AlwaysOnTop = true,
			ZIndex = 5,
		}, folder)
		table.insert(bones, { ad = ad, a = pair[1], b = pair[2] })
	end
	local headAd
	local head = ch:FindFirstChild("Head")
	if head then
		headAd = new("SphereHandleAdornment", {
			Adornee = head,
			Radius = 0.75,
			Color3 = C.Light,
			Transparency = 0.55,
			AlwaysOnTop = true,
			ZIndex = 4,
		}, folder)
	end

	-- الاسم + المسافة + الدم
	local label
	if head then
		local bb = new("BillboardGui", {
			Name = "EmeraldTag",
			Adornee = head,
			AlwaysOnTop = true,
			Size = UDim2.fromOffset(190, 22),
			StudsOffset = Vector3.new(0, 2.4, 0),
		}, ch)
		label = new("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = plr.DisplayName,
			TextSize = 14,
			TextColor3 = C.Light,
			TextStrokeTransparency = 0.3,
			TextStrokeColor3 = C.Dark,
		}, bb)
	end
	espObjs[plr] = { folder = folder, bones = bones, label = label, headAd = headAd }
end

-- تحديث الهيكل كل فريم
task.spawn(function()
	while alive do
		task.wait()
		if espOn then
			local myHrp = select(2, (function()
				local ch = player.Character
				return nil, ch and ch:FindFirstChild("HumanoidRootPart")
			end)())
			for plr, d in pairs(espObjs) do
				local ch = plr.Character
				if ch and d.folder.Parent == ch then
					for _, bn in ipairs(d.bones) do
						local pa, pb = ch:FindFirstChild(bn.a), ch:FindFirstChild(bn.b)
						if pa and pb and pa:IsA("BasePart") and pb:IsA("BasePart") then
							local rel = pa.CFrame:PointToObjectSpace(pb.Position)
							local len = rel.Magnitude
							if len > 0.05 then
								bn.ad.Adornee = pa
								bn.ad.Size = Vector3.new(0.14, 0.14, len)
								bn.ad.CFrame = CFrame.lookAt(rel / 2, rel)
								bn.ad.Visible = true
							else
								bn.ad.Visible = false
							end
						else
							bn.ad.Visible = false
						end
					end
					if d.label then
						local hum = ch:FindFirstChildOfClass("Humanoid")
						local hrp = ch:FindFirstChild("HumanoidRootPart")
						local txt = plr.DisplayName
						if myHrp and hrp then
							txt ..= "  [" .. math.floor((hrp.Position - myHrp.Position).Magnitude) .. "m]"
						end
						if hum then
							txt ..= "  " .. math.floor(hum.Health) .. "hp"
						end
						d.label.Text = txt
					end
				end
			end
		end
	end
end)

local function hookPlayer(plr)
	if plr == player then
		return
	end
	table.insert(connections, plr.CharacterAdded:Connect(function()
		task.wait(0.6)
		if espOn then
			applyEsp(plr)
		end
	end))
end
for _, p in ipairs(Players:GetPlayers()) do
	hookPlayer(p)
end
table.insert(connections, Players.PlayerAdded:Connect(hookPlayer))

function Features.SetESP(on)
	espOn = on
	for _, p in ipairs(Players:GetPlayers()) do
		if on then
			applyEsp(p)
		else
			clearEsp(p)
		end
	end
end

-- ========== 3) AUTO DUELS (يتبع أقرب لاعب) ==========
local following = false
local holdUntil = 0 -- وقت توقف المتابعة بعد الإرجاع
local safePos = nil -- آخر مكان آمن

local function myParts()
	local ch = player.Character
	if not ch then
		return
	end
	return ch:FindFirstChildOfClass("Humanoid"), ch:FindFirstChild("HumanoidRootPart")
end

local function nearestPlayer(myHrp)
	local best, bestDist
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			local hrp = p.Character:FindFirstChild("HumanoidRootPart")
			local hum = p.Character:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				local d = (hrp.Position - myHrp.Position).Magnitude
				if not bestDist or d < bestDist then
					best, bestDist = p, d
				end
			end
		end
	end
	return best, bestDist
end

task.spawn(function()
	local lastTarget
	while alive do
		if following then
			local myHum, myHrp = myParts()
			if myHum and myHrp and myHum.Health > 0 and os.clock() >= holdUntil then
				local target, dist = nearestPlayer(myHrp)
				if target then
					if target ~= lastTarget then
						lastTarget = target
						notify("Auto Duels", "Following " .. target.DisplayName)
					end
					local tCh = target.Character
					local tHrp = tCh and tCh:FindFirstChild("HumanoidRootPart")
					local tHum = tCh and tCh:FindFirstChildOfClass("Humanoid")
					if tHrp and tHum then
						if dist > CONFIG.FollowDistance then
							myHum:MoveTo(tHrp.Position)
						else
							myHum:MoveTo(myHrp.Position)
						end

						-- ينط لما هو ينط
						local targetJumping = tHum.FloorMaterial == Enum.Material.Air
							and tHrp.AssemblyLinearVelocity.Y > 8
						if targetJumping then
							myHum.Jump = true
						end

						-- لو عالق في عائق وهو بعيد، انط
						local flat = Vector3.new(myHrp.AssemblyLinearVelocity.X, 0, myHrp.AssemblyLinearVelocity.Z)
						if dist > CONFIG.FollowDistance + 3 and flat.Magnitude < 1 then
							myHum.Jump = true
						end
					end
				else
					lastTarget = nil
				end
			end
		else
			lastTarget = nil
		end
		task.wait(0.1)
	end
end)

-- يلصّقك باللاعب: لو ضربك وطيّرك يرجعك له فوراً ويلغي الدفع
table.insert(connections, RunService.Heartbeat:Connect(function()
	if not following or os.clock() < holdUntil then
		return
	end
	local myHum, myHrp = myParts()
	if not (myHum and myHrp) or myHum.Health <= 0 then
		return
	end
	local target = nearestPlayer(myHrp)
	local tHrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
	if not tHrp then
		return
	end
	local delta = tHrp.Position - myHrp.Position
	local flat = Vector3.new(delta.X, 0, delta.Z)
	local dist = flat.Magnitude
	if dist > CONFIG.StickRange then
		return -- بعيد: يمشي عادي من اللوب الثاني
	end
	-- 1) يلغي أي دفع (knockback) فوراً
	local vel = myHrp.AssemblyLinearVelocity
	local horiz = Vector3.new(vel.X, 0, vel.Z)
	if horiz.Magnitude > math.max(myHum.WalkSpeed * 1.4, 24) then
		myHrp.AssemblyLinearVelocity = Vector3.new(0, vel.Y, 0)
	end
	-- 2) لو ابتعدت عن اللاعب يتنقل (تيليبورت) لقدامه ويلصق فيه
	if dist > CONFIG.FollowDistance + 0.4 then
		local dir = dist > 0.05 and flat.Unit or Vector3.new(0, 0, -1)
		local stickPos = tHrp.Position - dir * CONFIG.FollowDistance
		local y = math.abs(delta.Y) < 6 and tHrp.Position.Y or myHrp.Position.Y
		local pos = Vector3.new(stickPos.X, y, stickPos.Z)
		myHrp.CFrame = CFrame.lookAt(pos, Vector3.new(tHrp.Position.X, y, tHrp.Position.Z))
		myHrp.AssemblyLinearVelocity = Vector3.new(0, myHrp.AssemblyLinearVelocity.Y, 0)
	end
end))

-- ========== لوقو داخل السكربت نفسه (طبقتين: طبقة تتلوّن بلون الواجهة + كلمة HUB بيضاء) ==========
local LOGO_A_B64 = [=[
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
]=]
local LOGO_B_B64 = [=[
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
]=]

local function b64decode(data)
	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local map = {}
	for i = 1, 64 do
		map[alphabet:byte(i)] = i - 1
	end
	data = data:gsub("%s+", "")
	local out, n = {}, 0
	for i = 1, #data, 4 do
		local a, b = map[data:byte(i)], map[data:byte(i + 1)]
		local c, d = map[data:byte(i + 2)], map[data:byte(i + 3)]
		local v = a * 262144 + b * 4096 + (c or 0) * 64 + (d or 0)
		n += 1
		out[n] = string.char(v // 65536)
		if c then
			n += 1
			out[n] = string.char((v // 256) % 256)
			if d then
				n += 1
				out[n] = string.char(v % 256)
			end
		end
	end
	return table.concat(out)
end

-- يكتب الصورة كملف ويرجّع رابطها (يحتاج writefile + getcustomasset من الـ executor)
local function getEmbeddedFile(name, b64)
	local gca = getcustomasset or getsynasset
	if not (writefile and gca) then
		return nil
	end
	local ok, url = pcall(function()
		if not (isfile and isfile(name)) then
			writefile(name, b64decode(b64))
		end
		return gca(name)
	end)
	if ok and type(url) == "string" and url ~= "" then
		return url
	end
	return nil
end

local function getEmbeddedLogo()
	return getEmbeddedFile("EmeraldHub_logo_tint_v1.png", LOGO_A_B64)
end

-- ===== لوقو صغير فوق اسمك في روبلوكس (يتلوّن بلون الواجهة) =====
local Overhead = {}
local overheadBase = Color3.fromRGB(110, 255, 60)

function Overhead.build(char)
	task.spawn(function()
		local head = char:WaitForChild("Head", 8)
		if not head then
			return
		end
		local old = head:FindFirstChild("ChahineOverhead")
		if old then
			old:Destroy()
		end
		local urlA = getEmbeddedFile("EmeraldHub_logo_tint_v1.png", LOGO_A_B64)
		local urlB = getEmbeddedFile("EmeraldHub_logo_hub_v1.png", LOGO_B_B64)
		if not urlA then
			return
		end
		local width = CONFIG.OverheadWidth or 110
		local bb = Instance.new("BillboardGui")
		bb.Name = "ChahineOverhead"
		bb.Adornee = head
		bb.Size = UDim2.fromOffset(width, width * 0.4)
		bb.StudsOffsetWorldSpace = Vector3.new(0, CONFIG.OverheadHeight or 3.8, 0)
		bb.AlwaysOnTop = false
		bb.LightInfluence = 0
		bb.MaxDistance = 160
		bb.Parent = head

		-- نفس لون الواجهة الحالي
		local h, s, v = overheadBase:ToHSV()
		local tint = Color3.fromHSV((h + Theme.hue - Theme.baseHue) % 1, s, v)
		local a = Instance.new("ImageLabel")
		a.BackgroundTransparency = 1
		a.Size = UDim2.fromScale(1, 1)
		a.Image = urlA
		a.ImageColor3 = tint
		a.ScaleType = Enum.ScaleType.Fit
		a.ZIndex = 1
		a.Parent = bb
		table.insert(Theme.extra, a)
		if urlB then
			local b = Instance.new("ImageLabel")
			b.BackgroundTransparency = 1
			b.Size = UDim2.fromScale(1, 1)
			b.Image = urlB
			b.ScaleType = Enum.ScaleType.Fit
			b.ZIndex = 2
			b.Parent = bb
		end
		-- حركة طفو خفيفة
		TweenService:Create(
			bb,
			TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{ StudsOffsetWorldSpace = Vector3.new(0, (CONFIG.OverheadHeight or 3.8) + 0.18, 0) }
		):Play()
	end)
end

function Overhead.start()
	if player.Character then
		Overhead.build(player.Character)
	end
	table.insert(connections, player.CharacterAdded:Connect(Overhead.build))
end

-- ========== السكن (يتحط على شخصيتك لما تطلع الواجهة + يتلوّن بلون الواجهة) ==========
local Skin = { orig = setmetatable({}, { __mode = "k" }), tintOn = true }

local bodyColorProps = { "HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3", "LeftLegColor3", "RightLegColor3" }

function Skin.tint(char)
	char = char or player.Character
	if not char then
		return
	end
	local follow = Skin.tintOn and math.abs(Theme.hue - Theme.baseHue) > 0.002
	local color = C.Accent
	local function paint(inst, prop, value)
		pcall(function()
			local saved = Skin.orig[inst]
			if follow then
				if not saved then
					saved = {}
					Skin.orig[inst] = saved
				end
				if saved[prop] == nil then
					saved[prop] = inst[prop]
				end
				inst[prop] = value
			elseif saved and saved[prop] ~= nil then
				inst[prop] = saved[prop]
				saved[prop] = nil
			end
		end)
	end
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then
			if d.Name ~= "HumanoidRootPart" then
				paint(d, "Color", color)
			end
		elseif d:IsA("BodyColors") then
			for _, prop in ipairs(bodyColorProps) do
				paint(d, prop, color)
			end
		elseif d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
			paint(d, "Color3", color)
		elseif d:IsA("SpecialMesh") then
			paint(d, "VertexColor", Vector3.new(color.R, color.G, color.B))
		end
	end
end

function Skin.load(char)
	local id = CONFIG.SkinId
	if id == "" then
		return
	end
	task.spawn(function()
		local hum = char:WaitForChild("Humanoid", 8)
		if not hum then
			return
		end
		task.wait(0.8) -- نستنى لين يخلص شكل الشخصية الأصلي
		local applied = false

		local function useItem(obj)
			if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") then
				local old = char:FindFirstChildOfClass(obj.ClassName)
				if old then
					old:Destroy()
				end
				obj.Parent = char
				applied = true
			elseif obj:IsA("Accessory") then
				hum:AddAccessory(obj)
				applied = true
			elseif obj:IsA("CharacterMesh") then
				obj.Parent = char
				applied = true
			elseif obj:IsA("HumanoidDescription") then
				if pcall(function()
					hum:ApplyDescription(obj)
				end) then
					applied = true
				end
			elseif obj:IsA("Model") or obj:IsA("Folder") then
				-- موديل شخصية: ننسخ أجزاء الجسم (لو R15) ونكمل على الملابس والإكسسوارات
				for _, mp in ipairs(obj:GetDescendants()) do
					if mp:IsA("MeshPart") then
						local mine = char:FindFirstChild(mp.Name)
						if mine and mine:IsA("MeshPart") then
							pcall(function()
								mine.MeshId = mp.MeshId
								mine.TextureID = mp.TextureID
							end)
							applied = true
						end
					end
				end
				for _, c in ipairs(obj:GetChildren()) do
					useItem(c)
				end
			end
		end

		-- 1) نحمّل السكن كأصل (ملابس / إكسسوار / موديل)
		pcall(function()
			for _, o in ipairs(game:GetObjects("rbxassetid://" .. id)) do
				useItem(o)
			end
		end)
		-- 2) لو ما نفع: نجرّبه كـ Outfit
		if not applied then
			pcall(function()
				local desc = Players:GetHumanoidDescriptionFromOutfitId(tonumber(id))
				hum:ApplyDescription(desc)
				applied = true
			end)
		end
		if applied then
			Skin.tint(char)
		else
			notify("Skin", "Couldn't load skin " .. id, C.Error)
		end
	end)
end

function Skin.start()
	if CONFIG.SkinId == "" then
		return
	end
	if player.Character then
		Skin.load(player.Character)
	end
	table.insert(connections, player.CharacterAdded:Connect(Skin.load))
end

Theme.onApply = function()
	Skin.tint()
end

-- ========== AUTO CODE (يقرأ الكودات اللي بعد اسم JumpScare بس ويكتبها في واجهة الـ Redeem) ==========
local AutoCode = { on = false, join = true, group = nil, conns = {}, box = nil, btn = nil, recent = {}, lastWarn = 0, labels = {} }

local function lowerName(inst)
	return string.lower(inst.Name or "")
end

local function stripText(t)
	local r = tostring(t or ""):gsub("<[^>]+>", "")
	r = r:gsub("^%s+", ""):gsub("%s+$", "")
	return r
end

local function hasSender(text)
	local name = string.lower(CONFIG.CodeSender or "")
	return name ~= "" and string.lower(text):find(name, 1, true)
end

local ignoreWords = { code = true, codes = true }

-- يفصّل النص لكودات (ممكن كذا كود مع بعض). الكود ممكن يكون كلمة أو اسم أو أرقام
local function codesFrom(rest)
	local out, seen = {}, {}
	for tok in tostring(rest):gmatch("[^%s,;|/]+") do
		tok = tok:gsub("^[%p]+", ""):gsub("[%p]+$", "")
		local key = string.lower(tok)
		if #tok >= 2 and #tok <= 40 and not ignoreWords[key] and not seen[key] then
			seen[key] = true
			table.insert(out, tok)
			if #out >= 8 then
				break
			end
		end
	end
	return out
end

-- الكود لازم يجي بعد اسم المرسل (JumpScare). غير كذا يتجاهله
local function codesAfterSender(text)
	local name = string.lower(CONFIG.CodeSender or "")
	local low = string.lower(text)
	local idx, e = low:find(name, 1, true)
	if not idx then
		return nil
	end
	local rest = text:sub(e + 1):gsub("^[%s:%-%]%)>»|]+", "")
	return rest
end

local function insideChat(inst)
	local p = inst
	while p and p ~= playerGui do
		local n = lowerName(p)
		if n:find("chat") or p == gui then
			return true
		end
		p = p.Parent
	end
	return false
end

-- يدور على أول خانة كتابة تابعة لواجهة Code / Redeem
local function findRedeemBox()
	local best, bestScore
	for _, d in ipairs(playerGui:GetDescendants()) do
		if d:IsA("TextBox") and not insideChat(d) then
			local score = 0
			local own = lowerName(d)
			local ph = string.lower(d.PlaceholderText or "")
			if own:find("redeem") or own:find("code") then
				score += 2
			end
			if ph:find("code") or ph:find("redeem") then
				score += 2
			end
			local p, depth = d.Parent, 0
			while p and p ~= playerGui and depth < 6 do
				local n = lowerName(p)
				if n:gsub("[%s_%-]", ""):find("coderedeemer") then
					score += 4
				elseif n:find("redeem") then
					score += 3
				elseif n:find("code") then
					score += 2
				end
				p = p.Parent
				depth += 1
			end
			if score > 0 and (not bestScore or score > bestScore) then
				best, bestScore = d, score
			end
		end
	end
	return best
end

-- يدور على زر الإرسال (Redeem / Enter / Submit...) جنب الخانة
local function findRedeemButton(box)
	local container = box.Parent
	for _ = 1, 4 do
		if not container or container == playerGui then
			break
		end
		local best, bestScore
		for _, d in ipairs(container:GetDescendants()) do
			if d:IsA("TextButton") or d:IsA("ImageButton") then
				local label = lowerName(d)
				if d:IsA("TextButton") then
					label = label .. " " .. string.lower(d.Text or "")
				end
				local sc = 0
				if label:find("redeem") then
					sc = 3
				elseif label:find("submit") or label:find("enter") or label:find("claim") or label:find("confirm") or label:find("apply") then
					sc = 2
				elseif label:find("ok") or label:find("go") then
					sc = 1
				end
				if sc > 0 and (not bestScore or sc > bestScore) then
					best, bestScore = d, sc
				end
			end
		end
		if best then
			return best
		end
		container = container.Parent
	end
	return nil
end

local function fire(signal, ...)
	if firesignal then
		local ok = pcall(firesignal, signal, ...)
		if ok then
			return true
		end
	end
	if getconnections then
		local args = { ... }
		local ok = pcall(function()
			for _, c in ipairs(getconnections(signal)) do
				c:Fire(table.unpack(args))
			end
		end)
		return ok
	end
	return false
end

local function redeem(code)
	if not (AutoCode.box and AutoCode.box.Parent) then
		AutoCode.box = findRedeemBox()
		AutoCode.btn = nil
	end
	local box = AutoCode.box
	if not box then
		if os.clock() - AutoCode.lastWarn > 6 then
			AutoCode.lastWarn = os.clock()
			notify("Auto Code", "Code redeemer GUI not found (code: " .. code .. ")", C.Error)
		end
		return
	end
	if not (AutoCode.btn and AutoCode.btn.Parent) then
		AutoCode.btn = findRedeemButton(box)
	end
	box.Text = code
	local btn = AutoCode.btn
	if btn then
		fire(btn.MouseButton1Down)
		fire(btn.MouseButton1Up)
		fire(btn.MouseButton1Click)
		fire(btn.Activated)
	end
	fire(box.FocusLost, true)
	notify("Auto Code", "Redeemed: " .. code, C.Accent)
end

local function onCode(code)
	if not AutoCode.on then
		return
	end
	local now = os.clock()
	if AutoCode.recent[code] and now - AutoCode.recent[code] < 4 then
		return
	end
	AutoCode.recent[code] = now
	redeem(code)
end

local function onCodes(list)
	if #list == 0 then
		return
	end
	task.spawn(function()
		for i, code in ipairs(list) do
			onCode(code)
			if i < #list then
				task.wait(0.2)
			end
		end
	end)
end

-- يستقبل الكلام اللي بعد اسم JumpScare. يجمّع القطع المتفرقة (I / Love / The / Kitchen) في كود واحد
local function handleRest(rest)
	if not rest or rest == "" then
		return
	end
	if not AutoCode.join then
		onCodes(codesFrom(rest))
		return
	end
	local piece = rest:gsub("%s+", "")
	piece = piece:gsub("^[%p]+", ""):gsub("[%p]+$", "")
	if piece == "" then
		return
	end
	local now = os.clock()
	local g = AutoCode.group
	if not g or now - g.last > (CONFIG.CodeJoinWindow or 6) then
		g = { parts = {}, last = now }
		AutoCode.group = g
	end
	if g.parts[#g.parts] == piece and now - g.last < 1.5 then
		return -- نفس القطعة انعادت
	end
	table.insert(g.parts, piece)
	g.last = now
	local cand
	if #g.parts == 1 then
		if #piece >= 3 then
			cand = piece
		end
	else
		cand = table.concat(g.parts)
	end
	if not cand then
		return
	end
	task.spawn(function()
		if CONFIG.CodeUppercase then
			local up = string.upper(cand)
			onCode(up)
			if up ~= cand then
				task.wait(0.05)
				onCode(cand)
			end
		else
			onCode(cand)
		end
	end)
end

-- رسائل الشات: لازم المرسل يكون JumpScare
local function senderMatches(pl)
	return pl and hasSender(pl.Name .. " " .. pl.DisplayName)
end

-- ===== مراقبة الرسائل اللي تطلع على الشاشة (ScreenGui) =====
local function inExcludedFrame(l)
	local p = l
	while p and p ~= playerGui do
		local n = lowerName(p)
		if p == gui or n:find("chat") or n:find("redeem") then
			return true
		end
		p = p.Parent
	end
	return false
end

local function isShown(l)
	if l.TextTransparency > 0.9 or l.Text == "" then
		return false
	end
	local o = l
	while o and o ~= playerGui do
		if o:IsA("GuiObject") and not o.Visible then
			return false
		end
		if o:IsA("LayerCollector") and not o.Enabled then
			return false
		end
		o = o.Parent
	end
	return o == playerGui
end

-- يطلع الكلام اللي بعد اسم المرسل من لابل (بنفس النص أو بلابل جنبه)
local function labelRest(l)
	local text = stripText(l.Text)
	if hasSender(text) then
		local rest = codesAfterSender(text)
		if rest == nil then
			return nil
		end
		if rest == "" then
			-- الاسم لحاله، الكود في لابل جنبه
			local parts = {}
			if l.Parent then
				for _, sib in ipairs(l.Parent:GetChildren()) do
					if sib ~= l and sib:IsA("TextLabel") and isShown(sib) then
						local t = stripText(sib.Text)
						if t ~= "" and not hasSender(t) then
							table.insert(parts, t)
						end
					end
				end
			end
			rest = table.concat(parts, " ")
		end
		return rest
	end
	-- هذا اللابل هو الكود وجنبه لابل فيه اسم المرسل
	if l.Parent then
		for _, sib in ipairs(l.Parent:GetChildren()) do
			if sib ~= l and sib:IsA("TextLabel") and isShown(sib) and hasSender(stripText(sib.Text)) then
				return text
			end
		end
	end
	return nil
end

local function scanLabels(initial)
	for l, st in pairs(AutoCode.labels) do
		if not l.Parent then
			AutoCode.labels[l] = nil
		else
			local shown = isShown(l)
			local text = l.Text
			if shown and (not st.shown or text ~= st.text) then
				st.shown, st.text = true, text
				if not initial and not inExcludedFrame(l) then
					handleRest(labelRest(l))
				end
			elseif not shown then
				st.shown, st.text = false, text
			end
		end
	end
end

local function trackLabel(l)
	if l:IsA("TextLabel") and not AutoCode.labels[l] then
		AutoCode.labels[l] = { shown = false, text = "" }
	end
end

function AutoCode.set(on)
	AutoCode.on = on
	for _, c in ipairs(AutoCode.conns) do
		c:Disconnect()
	end
	AutoCode.conns = {}
	AutoCode.box, AutoCode.btn = nil, nil
	AutoCode.labels = {}
	AutoCode.group = nil
	if not on then
		return
	end
	-- 1) رسائل الشاشة
	for _, d in ipairs(playerGui:GetDescendants()) do
		trackLabel(d)
	end
	scanLabels(true) -- يسجل الوضع الحالي بدون ما يرسل شي
	table.insert(AutoCode.conns, playerGui.DescendantAdded:Connect(trackLabel))
	task.spawn(function()
		while AutoCode.on and alive do
			task.wait(0.1)
			scanLabels(false)
		end
	end)
	-- 2) الشات (فقط لو المرسل JumpScare)
	local TextChatService = game:GetService("TextChatService")
	if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
		table.insert(AutoCode.conns, TextChatService.MessageReceived:Connect(function(m)
			local src = m.TextSource and Players:GetPlayerByUserId(m.TextSource.UserId)
			if senderMatches(src) then
				handleRest(stripText(m.Text))
			end
		end))
	else
		local function hook(pl)
			if senderMatches(pl) then
				table.insert(AutoCode.conns, pl.Chatted:Connect(function(msg)
					handleRest(stripText(msg))
				end))
			end
		end
		for _, pl in ipairs(Players:GetPlayers()) do
			hook(pl)
		end
		table.insert(AutoCode.conns, Players.PlayerAdded:Connect(hook))
	end
end

-- ========== حماية السقوط (تشتغل مع AUTO DUELS أو زر ANTI FALL) ==========
-- ترجعك لآخر مكان آمن: عند الحافة، وقت الضربة اللي تطيّرك، أو لو ما تحتك أرض
local antiFall = false

task.spawn(function()
	local lastNotify = 0
	while alive do
		task.wait()
		if following or antiFall then
			local myHum, myHrp = myParts()
			if myHum and myHrp and myHum.Health > 0 then
				local params = RaycastParams.new()
				params.FilterType = Enum.RaycastFilterType.Exclude
				params.FilterDescendantsInstances = { player.Character }

				local function groundAt(pos, depth)
					return workspace:Raycast(pos, Vector3.new(0, -(depth or 14), 0), params)
				end

				local function rescue()
					if not safePos then
						return
					end
					myHrp.AssemblyLinearVelocity = Vector3.zero
					myHrp.AssemblyAngularVelocity = Vector3.zero
					myHrp.CFrame = CFrame.new(safePos + Vector3.new(0, 3, 0))
					myHum:MoveTo(safePos)
					holdUntil = os.clock() + 0.6
					if os.clock() - lastNotify > 2 then
						lastNotify = os.clock()
						notify("Anti Fall", "Moved you back to safety")
					end
				end

				local vel = myHrp.AssemblyLinearVelocity
				local flatVel = Vector3.new(vel.X, 0, vel.Z)
				local onGround = myHum.FloorMaterial ~= Enum.Material.Air

				if onGround then
					-- الاتجاه: حركتك أو اتجاه الدفع
					local dir = myHum.MoveDirection
					if flatVel.Magnitude > 12 then
						dir = flatVel.Unit
					end
					local look = 4 + flatVel.Magnitude * 0.15
					local aheadPos = myHrp.Position
					if dir.Magnitude > 0.1 then
						aheadPos = myHrp.Position + dir.Unit * look
					end
					local here = groundAt(myHrp.Position)
					local ahead = groundAt(aheadPos)
					if here and ahead then
						safePos = myHrp.Position
					elseif here and not ahead and safePos then
						rescue()
					end
				elseif safePos then
					-- بالهوا (ضربة / سقوط): لو ما تحتك أرض أو نزلت عن المكان الآمن، ارجع فورا
					local fallingDown = vel.Y < -8
					local pushedOut = flatVel.Magnitude > 25
					local below = groundAt(myHrp.Position, 70)
					if (not below) and (fallingDown or pushedOut) then
						rescue()
					elseif myHrp.Position.Y < safePos.Y - 5 and vel.Y < -10 then
						rescue()
					end
				end
			end
		else
			safePos = nil
		end
	end
end)

-- ========== ANTI HIT: لما أحد يضربك ويطيّرك، ترجع لمكانك قبل الضربة ==========
local antiHit = false
local hitHistory = {}

task.spawn(function()
	local lockUntil = 0
	local preHit
	local lastNotify = 0
	while alive do
		task.wait()
		if following or antiHit then
			local hum, hrp = myParts()
			if hum and hrp and hum.Health > 0 then
				local now = os.clock()
				local vel = hrp.AssemblyLinearVelocity
				local flat = Vector3.new(vel.X, 0, vel.Z).Magnitude
				local limit = math.max(hum.WalkSpeed * 1.5, hum.WalkSpeed + 22)
				local upLimit = math.max(90, hum.JumpPower * 1.6 + 20)
				local hit = flat > limit or vel.Y > upLimit

				-- أول لحظة دفع: خذ مكانك من قبل الضربة بحوالي 0.3 ثانية
				if hit and now >= lockUntil then
					local target
					for i = #hitHistory, 1, -1 do
						if now - hitHistory[i].t >= 0.3 then
							target = hitHistory[i].pos
							break
						end
					end
					target = target or (hitHistory[1] and hitHistory[1].pos)
					if target then
						preHit = target
						lockUntil = now + 0.4
					end
				end

				if now < lockUntil and preHit then
					if hit or (hrp.Position - preHit).Magnitude > 9 then
						local rot = hrp.CFrame - hrp.CFrame.Position
						hrp.CFrame = CFrame.new(preHit) * rot
						hrp.AssemblyLinearVelocity = Vector3.zero
						hrp.AssemblyAngularVelocity = Vector3.zero
						for _, o in ipairs(hrp:GetChildren()) do
							if o:IsA("BodyMover") or o:IsA("LinearVelocity") or o:IsA("VectorForce") then
								o:Destroy()
							end
						end
						hum.PlatformStand = false
						hum.Sit = false
						if now - lastNotify > 2 then
							lastNotify = now
							notify("Anti Hit", "Returned to your spot")
						end
					end
				else
					table.insert(hitHistory, { t = now, pos = hrp.Position })
					while #hitHistory > 0 and now - hitHistory[1].t > 1.2 do
						table.remove(hitHistory, 1)
					end
				end
			end
		else
			table.clear(hitHistory)
		end
	end
end)

function Features.SetAntiHit(on)
	antiHit = on
	table.clear(hitHistory)
end

function Features.SetAntiFall(on)
	antiFall = on
	if not on and not following then
		safePos = nil
	end
end

function Features.SetFollow(on)
	following = on
	safePos = nil
	if not on then
		local myHum, myHrp = myParts()
		if myHum and myHrp then
			myHum:MoveTo(myHrp.Position)
		end
	end
end

---------------------------------------------------------------------
-- تنظيف كامل
---------------------------------------------------------------------
-- ========== HITBOX (مربع أخضر حول الأداة + مدى أكبر شوي) ==========
local hitboxOn = false
local hbOriginal = {} -- [Handle] = {Size, CanCollide, Massless, Mesh, MeshScale}

local function restoreHandle(h)
	local o = hbOriginal[h]
	if not o then
		return
	end
	hbOriginal[h] = nil
	if h.Parent then
		h.Size = o.Size
		h.CanCollide = o.CanCollide
		h.Massless = o.Massless
		if o.Mesh and o.Mesh.Parent then
			o.Mesh.Scale = o.MeshScale
		end
		local box = h:FindFirstChild("EmeraldHitbox")
		if box then
			box:Destroy()
		end
	end
end

local function applyHandle(h)
	if hbOriginal[h] then
		return
	end
	local mesh = h:FindFirstChildOfClass("SpecialMesh")
	hbOriginal[h] = {
		Size = h.Size,
		CanCollide = h.CanCollide,
		Massless = h.Massless,
		Mesh = mesh,
		MeshScale = mesh and mesh.Scale or nil,
	}
	local extra = Vector3.new(CONFIG.HitboxExtra, CONFIG.HitboxExtra, CONFIG.HitboxExtra)
	local newSize = h.Size + extra
	h.Massless = true
	h.CanCollide = false
	-- حافظ على شكل الأداة (SpecialMesh) بدون تمدد
	if mesh then
		local r = h.Size / newSize
		mesh.Scale = Vector3.new(mesh.Scale.X * r.X, mesh.Scale.Y * r.Y, mesh.Scale.Z * r.Z)
	end
	h.Size = newSize
	local box = Instance.new("BoxHandleAdornment")
	box.Name = "EmeraldHitbox"
	box.Adornee = h
	box.Size = newSize
	box.Color3 = Color3.fromRGB(46, 230, 120)
	box.Transparency = 0.6
	box.AlwaysOnTop = true
	box.ZIndex = 1
	box.Parent = h
end

task.spawn(function()
	while alive do
		local ch = player.Character
		local tool = ch and ch:FindFirstChildOfClass("Tool")
		local handle = tool and tool:FindFirstChild("Handle")
		if hitboxOn and handle and handle:IsA("BasePart") then
			applyHandle(handle)
		end
		-- أي Handle قديم ما عاد ماسكه (نزلت الأداة أو أطفيت الزر): رجّعه
		for h in pairs(hbOriginal) do
			if not hitboxOn or h ~= handle or not h.Parent then
				restoreHandle(h)
			end
		end
		task.wait(0.15)
	end
	for h in pairs(hbOriginal) do
		restoreHandle(h)
	end
end)

function Features.SetHitbox(on)
	hitboxOn = on
end

-- ========== NO ANIMATION (تجميد حركة الشخصية) ==========
local noAnim = false
local noAnimConns = {}

local function freezeCharacter(ch)
	if not ch then
		return
	end
	local animate = ch:FindFirstChild("Animate")
	if animate then
		animate.Disabled = true
	end
	local hum = ch:FindFirstChildOfClass("Humanoid")
	local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 5))
	if animator and noAnim then
		for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
			t:Stop(0)
		end
		table.insert(noAnimConns, animator.AnimationPlayed:Connect(function(track)
			track:Stop(0)
		end))
	end
end

function Features.SetNoAnim(on)
	noAnim = on
	for _, c in ipairs(noAnimConns) do
		c:Disconnect()
	end
	table.clear(noAnimConns)
	local ch = player.Character
	if on then
		task.spawn(freezeCharacter, ch)
	elseif ch then
		local animate = ch:FindFirstChild("Animate")
		if animate then
			animate.Disabled = false
		end
	end
end

table.insert(connections, player.CharacterAdded:Connect(function(ch)
	if noAnim then
		task.wait(0.5)
		freezeCharacter(ch)
	end
end))

-- ========== 250 FPS (تخفيف الجرافيك للجوال الضعيف) ==========
local boostOn = false
local boostConn
local boostSaved = { effects = {} }

local function lightenInstance(o)
	if o:IsA("Terrain") then
		return
	end
	if o:IsA("BasePart") then
		o.Material = Enum.Material.SmoothPlastic
		o.Reflectance = 0
		o.CastShadow = false
	elseif o:IsA("Decal") or o:IsA("Texture") then
		if o.Name ~= "face" then
			o.Transparency = 1
		end
	elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Smoke")
		or o:IsA("Fire") or o:IsA("Sparkles") or o:IsA("Beam") then
		o.Enabled = false
	end
end

local function dimEffect(o)
	if o:IsA("PostEffect") and o.Name ~= "EmeraldBlur" then
		boostSaved.effects[o] = o.Enabled
		o.Enabled = false
	elseif o:IsA("Atmosphere") then
		boostSaved.effects[o] = o.Density
		o.Density = 0
	end
end

function Features.SetBoost(on)
	if on == boostOn then
		return
	end
	boostOn = on
	if on then
		pcall(function()
			boostSaved.quality = settings().Rendering.QualityLevel
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		boostSaved.shadows = Lighting.GlobalShadows
		Lighting.GlobalShadows = false
		pcall(function()
			local t = workspace.Terrain
			t.WaterWaveSize = 0
			t.WaterWaveSpeed = 0
			t.WaterReflectance = 0
		end)
		for _, o in ipairs(Lighting:GetChildren()) do
			pcall(dimEffect, o)
		end
		if workspace.CurrentCamera then
			for _, o in ipairs(workspace.CurrentCamera:GetChildren()) do
				pcall(dimEffect, o)
			end
		end
		boostConn = workspace.DescendantAdded:Connect(function(o)
			if boostOn then
				pcall(lightenInstance, o)
			end
		end)
		task.spawn(function()
			local list = workspace:GetDescendants()
			for i, o in ipairs(list) do
				if not boostOn then
					return
				end
				pcall(lightenInstance, o)
				if i % 300 == 0 then
					task.wait() -- دفعات صغيرة عشان ما يعلق الجوال
				end
			end
		end)
	else
		if boostConn then
			boostConn:Disconnect()
			boostConn = nil
		end
		pcall(function()
			if boostSaved.quality then
				settings().Rendering.QualityLevel = boostSaved.quality
			end
		end)
		if boostSaved.shadows ~= nil then
			Lighting.GlobalShadows = boostSaved.shadows
		end
		for o, v in pairs(boostSaved.effects) do
			if o.Parent then
				pcall(function()
					if o:IsA("Atmosphere") then
						o.Density = v
					else
						o.Enabled = v
					end
				end)
			end
		end
		boostSaved.effects = {}
	end
end

-- ========== GRAPHICS (جرافيك: توهج + ألوان + أشعة) ==========
local gfxObjs = {}
function Features.SetGraphics(on)
	for _, o in ipairs(gfxObjs) do
		if o.Parent then
			o:Destroy()
		end
	end
	table.clear(gfxObjs)
	if not on then
		return
	end
	local function add(class, props)
		local o = Instance.new(class)
		o.Name = "EmeraldGfx"
		for k, v in pairs(props) do
			o[k] = v
		end
		o.Parent = Lighting
		table.insert(gfxObjs, o)
	end
	add("BloomEffect", { Intensity = 0.7, Size = 30, Threshold = 0.85 })
	add("ColorCorrectionEffect", {
		Saturation = 0.3,
		Contrast = 0.15,
		Brightness = 0.02,
		TintColor = Color3.fromRGB(235, 255, 245),
	})
	add("SunRaysEffect", { Intensity = 0.2, Spread = 0.85 })
	add("DepthOfFieldEffect", { FarIntensity = 0.12, FocusDistance = 80, InFocusRadius = 60, NearIntensity = 0 })
end

-- ========== MUSIC ==========
local music = new("Sound", {
	Name = "EmeraldMusic",
	SoundId = "rbxassetid://" .. CONFIG.MusicId,
	Volume = 0.5,
	Looped = true,
}, gui)

-- ========== OWNER TAG (يظهر لك أنت بس فوق اسمك) ==========
local isOwner = false
for _, n in ipairs(CONFIG.OwnerNames) do
	if player.Name:lower() == n:lower() then
		isOwner = true
		break
	end
end

local function removeOwnerTag()
	local ch = player.Character
	local old = ch and ch:FindFirstChild("EmeraldOwnerTag")
	if old then
		old:Destroy()
	end
end

local function applyOwnerTag(ch)
	local head = ch:WaitForChild("Head", 10)
	if not head or not alive then
		return
	end
	local old = ch:FindFirstChild("EmeraldOwnerTag")
	if old then
		old:Destroy()
	end
	local bb = new("BillboardGui", {
		Name = "EmeraldOwnerTag",
		Adornee = head,
		AlwaysOnTop = true,
		Size = UDim2.fromOffset(120, 26),
		StudsOffset = Vector3.new(0, 3.6, 0),
	}, ch)
	new("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBlack,
		Text = "[OWNER]",
		TextSize = 18,
		TextColor3 = C.Accent,
		TextStrokeTransparency = 0.35,
		TextStrokeColor3 = C.Dark,
	}, bb)
end

if isOwner then
	if player.Character then
		task.spawn(applyOwnerTag, player.Character)
	end
	table.insert(connections, player.CharacterAdded:Connect(function(ch)
		applyOwnerTag(ch)
	end))
end

local function restoreSky()
	local mine = Lighting:FindFirstChild("EmeraldSky")
	if mine then
		mine:Destroy()
	end
	local saved = gui:FindFirstChild("SavedSkies")
	if saved then
		for _, sk in ipairs(saved:GetChildren()) do
			sk.Parent = Lighting
		end
		saved:Destroy()
	end
	local cc = Lighting:FindFirstChild("EmeraldSkyFade")
	if cc then
		cc:Destroy()
	end
end

local function destroyAll()
	alive = false
	removeOwnerTag()
	music:Stop()
	Features.SetBoost(false)
	local sk = workspace:FindFirstChild("EmeraldSky")
	if sk then
		sk:Destroy()
	end
	restoreSky()
	Features.SetNoAnim(false)
	Features.SetGraphics(false)
	Features.SetESP(false)
	Features.SetFollow(false)
	clicking = false
	for _, c in ipairs(connections) do
		c:Disconnect()
	end
	table.clear(connections)
	tween(blur, 0.4, { Size = 0 })
	task.delay(0.5, function()
		blur:Destroy()
		gui:Destroy()
	end)
end

---------------------------------------------------------------------
-- نافذة المفتاح
---------------------------------------------------------------------
local buildHub
local buildHubReal

-- ========== الصورة على السماء كلها + عنوان ضخم + مؤثرات ==========
local function showSky()
	restoreSky()
	local old = workspace:FindFirstChild("EmeraldSky")
	if old then
		old:Destroy()
	end

	-- 1) السماء كلها = صورتك (محليا عندك بس، وترجع بعد شوي)
	local sky
	if CONFIG.BackgroundImageId ~= "" then
		local saved = Instance.new("Folder")
		saved.Name = "SavedSkies"
		saved.Parent = gui
		for _, ch in ipairs(Lighting:GetChildren()) do
			if ch:IsA("Sky") then
				ch.Parent = saved
			end
		end
		local id = "rbxassetid://" .. CONFIG.BackgroundImageId
		sky = Instance.new("Sky")
		sky.Name = "EmeraldSky"
		sky.SkyboxBk, sky.SkyboxDn, sky.SkyboxFt = id, id, id
		sky.SkyboxLf, sky.SkyboxRt, sky.SkyboxUp = id, id, id
		sky.CelestialBodiesShown = false
		sky.StarCount = 0
		sky.Parent = Lighting
		-- السماء تدور ببطء + تمنع أي سماء ثانية من اللعبة تغطي صورتك
		task.spawn(function()
			local t0 = os.clock()
			local lastCheck = 0
			while sky.Parent and alive do
				sky.SkyboxOrientation = Vector3.new(0, ((os.clock() - t0) * 10) % 360, 0)
				if os.clock() - lastCheck > 2 then
					lastCheck = os.clock()
					for _, ch in ipairs(Lighting:GetChildren()) do
						if ch:IsA("Sky") and ch ~= sky then
							ch.Parent = saved
						end
					end
				end
				task.wait()
			end
		end)
	end

	-- تعتيم ناعم عند الدخول والخروج
	local cc = Instance.new("ColorCorrectionEffect")
	cc.Name = "EmeraldSkyFade"
	cc.Brightness = -1
	cc.Parent = Lighting
	tween(cc, 0.8, { Brightness = 0 })

	-- 2) العنوان الضخم + مؤثرات في السماء قدامك
	local cam = workspace.CurrentCamera
	local part
	if cam then
		local cf = cam.CFrame
		local look = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
		look = look.Magnitude > 0.1 and look.Unit or Vector3.new(0, 0, -1)
		local center = cf.Position + look * 700 + Vector3.new(0, 260, 0)

		part = Instance.new("Part")
		part.Name = "EmeraldSky"
		part.Anchored = true
		part.CanCollide = false
		part.CanTouch = false
		part.CanQuery = false
		part.Transparency = 1
		part.Size = Vector3.new(700, 300, 40)
		part.CFrame = CFrame.lookAt(center, cf.Position)
		part.Parent = workspace

		local green = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Light),
			ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
			ColorSequenceKeypoint.new(1, C.Accent),
		})
		local function emitter(props)
			local e = Instance.new("ParticleEmitter")
			e.Shape = Enum.ParticleEmitterShape.Box
			e.SpreadAngle = Vector2.new(180, 180)
			e.LightEmission = 1
			e.Color = green
			for k, v in pairs(props) do
				e[k] = v
			end
			e.Parent = part
			return e
		end
		emitter({
			Rate = 50,
			Lifetime = NumberRange.new(3, 6),
			Speed = NumberRange.new(30, 90),
			RotSpeed = NumberRange.new(-120, 120),
			Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.2, 26),
				NumberSequenceKeypoint.new(1, 0),
			}),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.2, 0),
				NumberSequenceKeypoint.new(1, 1),
			}),
		})
	end

	-- الصورة تبقى دايم (ترجع السماء الأصلية بس لما تسكّر الواجهة)
	task.delay(1.2, function()
		if cc.Parent then
			cc:Destroy()
		end
	end)
end

buildHub = function()
	task.spawn(showSky)
	buildHubReal()
end

buildHubReal = function()
	local BG0 = Color3.fromRGB(2, 10, 8)

	local function neonStroke(parent, thickness, transparency, speed)
		local st = new("UIStroke", {
			Thickness = thickness or 1.5,
			Color = Color3.new(1, 1, 1),
			Transparency = transparency or 0,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, parent)
		local g = new("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, C.Accent),
				ColorSequenceKeypoint.new(0.35, C.Teal),
				ColorSequenceKeypoint.new(0.7, C.Lime),
				ColorSequenceKeypoint.new(1, C.Accent),
			}),
		}, st)
		table.insert(speed == "fast" and spinners or slowSpinners, g)
		return st
	end

	-- جوهرة صغيرة (شعار)
	local function makeGem(parent, size, pos)
		local holder = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = pos,
			Size = UDim2.fromOffset(size, size),
			BackgroundTransparency = 1,
		}, parent)
		local d = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(size * 0.7, size * 0.7),
			Rotation = 45,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
		}, holder)
		corner(d, math.max(3, size * 0.16))
		new("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, C.Lime),
				ColorSequenceKeypoint.new(0.5, C.Accent),
				ColorSequenceKeypoint.new(1, C.Teal),
			}),
			Rotation = 90,
		}, d)
		new("UIStroke", { Thickness = 1.2, Color = Color3.new(1, 1, 1), Transparency = 0.35 }, d)
		local inner = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(0.42, 0.42),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
		}, d)
		corner(inner, 2)
		task.spawn(function()
			while alive and holder.Parent do
				tween(inner, 1.2, { BackgroundTransparency = 0.5 }, Enum.EasingStyle.Sine)
				task.wait(1.3)
				tween(inner, 1.2, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine)
				task.wait(1.3)
			end
		end)
		return holder
	end

	-- ===== النافذة =====
	local main = new("Frame", {
		Name = "Main",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(600, 372),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = CONFIG.Transparency,
		BorderSizePixel = 0,
		Active = true,
		ClipsDescendants = true,
	}, gui)
	corner(main, 28)
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(2, 10, 8)),
			ColorSequenceKeypoint.new(0.6, Color3.fromRGB(4, 22, 15)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 42, 28)),
		}),
		Rotation = 60,
	}, main)
	neonStroke(main, 2, 0.05, "slow")
	local scale = new("UIScale", { Scale = 0 }, main)
	tween(scale, 0.7, { Scale = baseScale() }, Enum.EasingStyle.Back)
	tween(blur, 0.8, { Size = 0 })

	-- صورة خفيفة بالخلفية
	if CONFIG.BackgroundImageId ~= "" then
		local img = new("ImageLabel", {
			Name = "BackgroundArt",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://" .. CONFIG.BackgroundImageId,
			ImageTransparency = 0.86,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 0,
		}, main)
		corner(img, 28)
	end

	-- ===== نار خضراء تطلع (مثل اللوقو) =====
	local function fireBar(parent, count, maxH, zi, baseY, spread)
		for i = 1, count do
			task.spawn(function()
				task.wait(math.random() * 2)
				local w = math.random(14, 30)
				local x = (i - 0.5) / count
				local flame = new("Frame", {
					AnchorPoint = Vector2.new(0.5, 1),
					Position = UDim2.new(x, 0, baseY, 0),
					Size = UDim2.fromOffset(w, maxH * 0.5),
					BackgroundColor3 = C.Accent,
					BackgroundTransparency = 0.45,
					BorderSizePixel = 0,
					ZIndex = zi,
				}, parent)
				corner(flame, 99)
				table.insert(Theme.fx.flames, flame)
				flame.Visible = Theme.anim.flames
				new("UIGradient", {
					Rotation = 90,
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 255, 120)),
						ColorSequenceKeypoint.new(0.5, C.Accent),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 120, 50)),
					}),
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.45, 0.6),
						NumberSequenceKeypoint.new(1, 0.15),
					}),
				}, flame)
				while alive and flame.Parent do
					if Theme.anim.flames then
						local h = maxH * (0.45 + math.random() * 0.55)
						local t = 0.35 + math.random() * 0.5
						tween(flame, t, {
							Size = UDim2.fromOffset(w * (0.6 + math.random() * 0.5), h),
							Position = UDim2.new(x + (math.random() - 0.5) * spread, 0, baseY, 0),
						}, Enum.EasingStyle.Sine)
						task.wait(t)
					else
						task.wait(0.5)
					end
				end
			end)
		end
	end

	-- جمرات كبيرة تطلع من تحت للأعلى
	local function embers(parent, count, zi)
		for _ = 1, count do
			task.spawn(function()
				task.wait(math.random() * 5)
				while alive and parent.Parent do
					if not Theme.anim.embers then
						task.wait(0.6)
						continue
					end
					local sz = math.random(3, 7)
					local x = math.random()
					local e = new("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(x, 0, 1.02, 0),
						Size = UDim2.fromOffset(sz, sz),
						BackgroundColor3 = math.random() > 0.5 and C.Lime or C.Accent,
						BackgroundTransparency = 0.2,
						BorderSizePixel = 0,
						ZIndex = zi,
					}, parent)
					corner(e, 99)
					local t = 2.2 + math.random() * 2.5
					tween(e, t, {
						Position = UDim2.new(x + (math.random() - 0.5) * 0.12, 0, 0.1 + math.random() * 0.4, 0),
						BackgroundTransparency = 1,
						Size = UDim2.fromOffset(1, 1),
					}, Enum.EasingStyle.Quad)
					task.wait(t)
					e:Destroy()
				end
			end)
		end
	end

	fireBar(main, 16, 70, 0, 1.01, 0.05)
	embers(main, 18, 3)

	-- بقع ضوء تتحرك بالخلفية
	for i, p in ipairs({ { 0.85, 0.1 }, { 0.15, 0.95 } }) do
		local blob = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(p[1], p[2]),
			Size = UDim2.fromOffset(280, 280),
			BackgroundColor3 = i == 1 and C.Teal or C.Accent,
			BackgroundTransparency = 0.92,
			BorderSizePixel = 0,
			ZIndex = 0,
		}, main)
		pill(blob)
		table.insert(Theme.fx.blobs, blob)
		task.spawn(function()
			while alive and blob.Parent do
				tween(blob, 5, { Position = UDim2.fromScale(p[1] - 0.06, p[2] + 0.05) }, Enum.EasingStyle.Sine)
				task.wait(5)
				tween(blob, 5, { Position = UDim2.fromScale(p[1] + 0.04, p[2] - 0.05) }, Enum.EasingStyle.Sine)
				task.wait(5)
			end
		end)
	end

	-- شرارات صغيرة تطلع
	for _ = 1, 12 do
		task.spawn(function()
			task.wait(math.random() * 4)
			while alive and main.Parent do
				if not Theme.anim.sparks then
					task.wait(0.6)
					continue
				end
				local sz = math.random(2, 4)
				local d = new("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(math.random(), 1.03),
					Size = UDim2.fromOffset(sz, sz),
					BackgroundColor3 = math.random() > 0.5 and C.Light or C.Teal,
					BackgroundTransparency = 0.35,
					BorderSizePixel = 0,
					ZIndex = 0,
				}, main)
				pill(d)
				local t = 5 + math.random() * 5
				tween(d, t, { Position = UDim2.fromScale(math.random(), -0.03), BackgroundTransparency = 1 }, Enum.EasingStyle.Linear)
				task.wait(t)
				d:Destroy()
			end
		end)
	end

	-- ===== العنوان الكبير فوق (يسحب النافذة) =====
	local titleBlock = new("Frame", {
		Position = UDim2.fromOffset(170, 6),
		Size = UDim2.fromOffset(420, 52),
		BackgroundTransparency = 1,
	}, main)
	makeDraggable(titleBlock, main)
	local titleGem = makeGem(titleBlock, 38, UDim2.fromOffset(88, 24))
	local titleLbl = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(116, 0),
		Size = UDim2.fromOffset(280, 32),
		Font = Enum.Font.GothamBlack,
		Text = CONFIG.Title,
		TextSize = 27,
		TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left,
	}, titleBlock)
	local tg = new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
			ColorSequenceKeypoint.new(0.5, C.Light),
			ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
		}),
		Offset = Vector2.new(-1, 0),
	}, titleLbl)
	TweenService:Create(
		tg,
		TweenInfo.new(2.6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
		{ Offset = Vector2.new(1, 0) }
	):Play()
	local subLbl = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(118, 32),
		Size = UDim2.fromOffset(280, 14),
		Font = Enum.Font.GothamBold,
		Text = "S P E C T R A L    C O N T R O L",
		TextSize = 10,
		TextColor3 = C.Accent,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, titleBlock)

	-- لوقو الاسم (صورة) بدل النص
	local embeddedLogo = CONFIG.HeaderLogo and getEmbeddedLogo() or nil
	if CONFIG.HeaderLogo and (embeddedLogo or CONFIG.LogoImageId ~= "") then
		titleLbl.Visible = false
		subLbl.Visible = false
		if titleGem then
			titleGem.Visible = false
		end
		-- هالة خضراء ناعمة خلف اللوقو
		local halo = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.fromOffset(230, 40),
			BackgroundColor3 = C.Accent,
			BackgroundTransparency = 0.82,
			BorderSizePixel = 0,
			ZIndex = 0,
		}, titleBlock)
		pill(halo)
		Theme.fx.halo = halo
		local haloTween = TweenService:Create(
			halo,
			TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{ BackgroundTransparency = 0.93, Size = UDim2.fromOffset(270, 46) }
		)
		haloTween:Play()
		table.insert(Theme.fx.tweens, haloTween)
		fireBar(titleBlock, 9, 34, 1, 0.95, 0.04)
		local logo = new("ImageLabel", {
			Name = "NameLogo",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, -1),
			Size = UDim2.fromOffset(152, 61),
			BackgroundTransparency = 1,
			Image = embeddedLogo or ("rbxassetid://" .. CONFIG.LogoImageId),
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = 2,
		}, titleBlock)
		-- حركة تنفّس خفيفة
		local breathe = new("UIScale", { Scale = 1 }, logo)
		Theme.fx.logoScale = breathe
		local breatheTween = TweenService:Create(
			breathe,
			TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{ Scale = 1.07 }
		)
		breatheTween:Play()
		table.insert(Theme.fx.tweens, breatheTween)

		-- يجرّب أرقام اللوقو واحد ورا الثاني لين تطلع وحدة (ولو الرقم Decal يحوّله لرقم الصورة)
		task.spawn(function()
			local candidates = {}
			if embeddedLogo then
				table.insert(candidates, { url = embeddedLogo })
			end
			if CONFIG.LogoImageId ~= "" then
				table.insert(candidates, { id = CONFIG.LogoImageId })
			end
			for _, id in ipairs(CONFIG.LogoFallbackIds or {}) do
				table.insert(candidates, { id = id })
			end
			local loaded = false
			for _, cand in ipairs(candidates) do
				local url = cand.url or ("rbxassetid://" .. cand.id)
				if cand.id then
					pcall(function()
					local objs = game:GetObjects(url)
					local o = objs and objs[1]
					if o then
						local img
						if o:IsA("Decal") or o:IsA("Texture") then
							img = o.Texture
						elseif o:IsA("ImageLabel") or o:IsA("ImageButton") then
							img = o.Image
						else
							local d = o:FindFirstChildWhichIsA("Decal", true)
							img = d and d.Texture
						end
						if img and img ~= "" then
							url = img
						end
					end
				end)
				end
				if not logo.Parent then
					return
				end
				logo.Image = url
				local waited = 0
				while waited < 3 and logo.Parent and not logo.IsLoaded do
					task.wait(0.2)
					waited += 0.2
				end
				if logo.Parent and logo.IsLoaded then
					loaded = true
					break
				end
			end
			if logo.Parent and not loaded then
				if embeddedLogo then
					logo.Image = embeddedLogo -- نخليه ظاهر حتى لو IsLoaded ما رجع true
				else
					logo.Visible = false
					titleLbl.Visible = true
					subLbl.Visible = true
					if titleGem then
						titleGem.Visible = true
					end
					notify("Logo", "None of the logo IDs loaded", C.Error)
				end
			end
		end)
	end

	-- ===== الشريط الجانبي =====
	local sidebar = new("Frame", {
		Position = UDim2.fromOffset(10, 10),
		Size = UDim2.new(0, 150, 1, -20),
		BackgroundColor3 = C.Card,
		BackgroundTransparency = 0.12,
		BorderSizePixel = 0,
	}, main)
	corner(sidebar, 20)
	neonStroke(sidebar, 1.4, 0.4, "slow")
	makeGem(sidebar, 28, UDim2.fromOffset(26, 26))
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(46, 11),
		Size = UDim2.fromOffset(100, 16),
		Font = Enum.Font.GothamBlack,
		Text = CONFIG.Title,
		TextSize = 12,
		TextColor3 = C.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, sidebar)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(46, 27),
		Size = UDim2.fromOffset(100, 12),
		Font = Enum.Font.GothamBold,
		Text = string.upper(CONFIG.Subtitle),
		TextSize = 8,
		TextColor3 = C.Accent,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, sidebar)

	local side = new("ScrollingFrame", {
		Position = UDim2.fromOffset(8, 54),
		Size = UDim2.new(1, -16, 1, -112),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, sidebar)
	new("UIListLayout", { Padding = UDim.new(0, 4) }, side)

	-- بطاقة الحساب تحت
	local prof = new("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 8, 1, -8),
		Size = UDim2.new(1, -16, 0, 44),
		BackgroundColor3 = C.Card,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
	}, sidebar)
	corner(prof, 16)
	new("UIStroke", { Color = C.Mid, Thickness = 1, Transparency = 0.4 }, prof)
	local avatar = new("ImageLabel", {
		Position = UDim2.fromOffset(7, 7),
		Size = UDim2.fromOffset(30, 30),
		BackgroundColor3 = C.Dark,
		BorderSizePixel = 0,
		Image = "",
	}, prof)
	pill(avatar)
	neonStroke(avatar, 1.5, 0, "fast")
	task.spawn(function()
		local ok, img = pcall(function()
			return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok and avatar.Parent then
			avatar.Image = img
		end
	end)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(44, 8),
		Size = UDim2.new(1, -66, 0, 14),
		Font = Enum.Font.GothamBold,
		Text = string.upper(player.DisplayName),
		TextSize = 11,
		TextColor3 = C.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, prof)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(44, 23),
		Size = UDim2.new(1, -66, 0, 12),
		Font = Enum.Font.Gotham,
		Text = (isOwner and "Owner" or "Premium") .. "  •  Lifetime",
		TextSize = 9,
		TextColor3 = C.Muted,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, prof)
	local dot = new("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -9, 0.5, 0),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = C.Accent,
		BorderSizePixel = 0,
	}, prof)
	pill(dot)
	local dotGlow = new("UIStroke", { Color = C.Accent, Thickness = 3, Transparency = 0.5 }, dot)
	task.spawn(function()
		while alive and dot.Parent do
			tween(dotGlow, 0.9, { Transparency = 0.95 }, Enum.EasingStyle.Sine)
			task.wait(1)
			tween(dotGlow, 0.9, { Transparency = 0.3 }, Enum.EasingStyle.Sine)
			task.wait(1)
		end
	end)

	-- ===== شريط الموديول الحالي =====
	local header = new("Frame", {
		Position = UDim2.fromOffset(170, 62),
		Size = UDim2.fromOffset(420, 46),
		BackgroundColor3 = C.Card,
		BackgroundTransparency = 0.12,
		BorderSizePixel = 0,
	}, main)
	corner(header, 20)
	new("UIStroke", { Color = C.Mid, Thickness = 1, Transparency = 0.35 }, header)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 5),
		Size = UDim2.fromOffset(120, 11),
		Font = Enum.Font.Gotham,
		Text = "ACTIVE MODULE",
		TextSize = 8,
		TextColor3 = C.Muted,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, header)
	local moduleLbl = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(14, 15),
		Size = UDim2.fromOffset(150, 20),
		Font = Enum.Font.GothamBold,
		Text = "Main",
		TextSize = 16,
		TextColor3 = C.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, header)
	-- خط تحت العنوان يتحرك
	local track = new("Frame", {
		Position = UDim2.fromOffset(14, 40),
		Size = UDim2.new(1, -28, 0, 2),
		BackgroundColor3 = C.Mid,
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, header)
	local sweep = new("Frame", {
		Size = UDim2.fromScale(0.35, 1),
		Position = UDim2.fromScale(-0.4, 0),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	}, track)
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Accent),
			ColorSequenceKeypoint.new(0.5, C.Teal),
			ColorSequenceKeypoint.new(1, C.Lime),
		}),
	}, sweep)
	task.spawn(function()
		while alive and sweep.Parent do
			sweep.Position = UDim2.fromScale(-0.4, 0)
			tween(sweep, 1.8, { Position = UDim2.fromScale(1.05, 0) }, Enum.EasingStyle.Sine)
			task.wait(2.4)
		end
	end)

	local function topButton(text, xOff, color)
		local b = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, xOff, 0.5, -2),
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = color,
			BackgroundTransparency = 0.55,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			Text = text,
			TextSize = 13,
			TextColor3 = C.Text,
		}, header)
		corner(b, 18)
		new("UIStroke", { Color = C.Light, Thickness = 1, Transparency = 0.6 }, b)
		b.MouseEnter:Connect(function()
			tween(b, 0.15, { BackgroundTransparency = 0.1 })
		end)
		b.MouseLeave:Connect(function()
			tween(b, 0.15, { BackgroundTransparency = 0.55 })
		end)
		return b
	end
	local closeBtn = topButton("✕", -10, C.Error)
	local minBtn = topButton("—", -44, C.Mid)

	local saveBtn = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -80, 0.5, -2),
		Size = UDim2.fromOffset(96, 28),
		BackgroundColor3 = C.Card,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBold,
		Text = "Save Config",
		TextSize = 11,
		TextColor3 = C.Text,
	}, header)
	corner(saveBtn, 18)
	neonStroke(saveBtn, 1.4, 0.2, "fast")
	saveBtn.Activated:Connect(function()
		if Config.save() then
			notify("Config", "Saved! It will load automatically next time")
		else
			notify("Config", "Your executor doesn't support writefile", C.Error)
		end
	end)

	-- ===== منطقة الصفحات =====
	local content = new("Frame", {
		Position = UDim2.fromOffset(170, 114),
		Size = UDim2.fromOffset(420, 216),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
	}, main)

	-- ===== شريط الحالة تحت =====
	local statusBar = new("Frame", {
		Position = UDim2.fromOffset(170, 334),
		Size = UDim2.fromOffset(420, 28),
		BackgroundTransparency = 1,
	}, main)
	new("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = C.Mid,
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
	}, statusBar)
	local function statLabel(x, w)
		return new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(x, 4),
			Size = UDim2.fromOffset(w, 22),
			Font = Enum.Font.GothamBold,
			RichText = true,
			Text = "",
			TextSize = 10,
			TextColor3 = C.Muted,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, statusBar)
	end
	local stStatus, stPlayers, stTime, stFps = statLabel(6, 100), statLabel(110, 100), statLabel(214, 110), statLabel(330, 80)
	local function hl(label, value)
		return label .. ': <font color="rgb(46,204,113)">' .. value .. "</font>"
	end
	local startClock, frameCount, lastFps, fpsNow = os.clock(), 0, os.clock(), 60
	table.insert(connections, RunService.RenderStepped:Connect(function()
		frameCount += 1
		if os.clock() - lastFps >= 1 then
			fpsNow = frameCount
			frameCount, lastFps = 0, os.clock()
		end
	end))
	task.spawn(function()
		while alive and statusBar.Parent do
			local t = math.floor(os.clock() - startClock)
			stStatus.Text = hl("STATUS", "ACTIVE")
			stPlayers.Text = hl("PLAYERS", tostring(#Players:GetPlayers()))
			stTime.Text = hl("TIME", string.format("%02d:%02d:%02d", t // 3600, (t // 60) % 60, t % 60))
			stFps.Text = hl("FPS", tostring(fpsNow))
			task.wait(0.5)
		end
	end)

	local pages, tabButtons, tabIcons = {}, {}, {}

	local function addPage(name)
		local p = new("ScrollingFrame", {
			Name = name,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = C.Accent,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Visible = false,
		}, content)
		new("UIListLayout", { Padding = UDim.new(0, 7) }, p)
		new("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 8) }, p)
		pages[name] = p
		return p
	end

	-- أيقونات خطية مرسومة
	local function tintIcon(holder, color)
		for _, d in ipairs(holder:GetDescendants()) do
			if d:IsA("UIStroke") then
				d.Color = color
			elseif d:IsA("Frame") and d.BackgroundTransparency == 0 then
				d.BackgroundColor3 = color
			end
		end
	end

	local function drawIcon(parent, kind, color, pos)
		local h = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = pos,
			Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1,
		}, parent)
		local function shape(w, hh, x, y, fill, round, rot)
			local f = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, x, 0.5, y),
				Size = UDim2.fromOffset(w, hh),
				Rotation = rot or 0,
				BorderSizePixel = 0,
				BackgroundColor3 = color,
				BackgroundTransparency = fill and 0 or 1,
			}, h)
			new("UICorner", { CornerRadius = round and UDim.new(0.5, 0) or UDim.new(0, 2) }, f)
			if not fill then
				new("UIStroke", { Thickness = 1.6, Color = color }, f)
			end
			return f
		end
		if kind == "grid" then
			for _, p in ipairs({ { -5, -5 }, { 5, -5 }, { -5, 5 }, { 5, 5 } }) do
				shape(7, 7, p[1], p[2], true, false)
			end
		elseif kind == "house" then
			shape(12, 9, 0, 4, false, false)
			shape(9, 9, 0, -3, false, false, 45)
		elseif kind == "user" then
			shape(8, 8, 0, -5, false, true)
			shape(15, 7, 0, 5, false, false)
		elseif kind == "eye" then
			shape(17, 10, 0, 0, false, true)
			shape(4, 4, 0, 0, true, true)
		elseif kind == "music" then
			shape(3, 8, -5, 3, true, true)
			shape(3, 14, 0, 0, true, true)
			shape(3, 10, 5, 2, true, true)
		else -- gear
			shape(12, 12, 0, 0, false, true)
			shape(3, 3, 8, 0, true, false)
			shape(3, 3, -8, 0, true, false)
			shape(3, 3, 0, 8, true, false)
			shape(3, 3, 0, -8, true, false)
			shape(3, 3, 0, 0, true, true)
		end
		return h
	end

	local function selectTab(name)
		for n, p in pairs(pages) do
			if n == name then
				if not p.Visible then
					p.Position = UDim2.fromOffset(0, 16)
					p.Visible = true
					tween(p, 0.45, { Position = UDim2.fromOffset(0, 0) })
				end
			else
				p.Visible = false
			end
		end
		moduleLbl.Text = name
		moduleLbl.TextTransparency = 1
		tween(moduleLbl, 0.4, { TextTransparency = 0 })
		for n, b in pairs(tabButtons) do
			local active = n == name
			tween(b, 0.3, {
				BackgroundTransparency = active and 0.2 or 1,
				TextColor3 = active and C.Text or C.Muted,
			})
			local st = b:FindFirstChildOfClass("UIStroke")
			if st then
				tween(st, 0.3, { Transparency = active and 0.1 or 1 })
			end
			if tabIcons[n] then
				tintIcon(tabIcons[n], active and C.Light or C.Muted)
			end
		end
	end

	local function sideLabel(text)
		new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = text,
			TextSize = 9,
			TextColor3 = C.Muted,
			TextTransparency = 0.2,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, side)
		-- مسافة صغيرة بداخل التسمية
		new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, side:GetChildren()[#side:GetChildren()])
	end

	local function addTab(name, icon)
		local b = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 29),
			BackgroundColor3 = C.Mid,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBold,
			Text = name,
			TextSize = 12,
			TextColor3 = C.Muted,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, side)
		corner(b, 18)
		new("UIPadding", { PaddingLeft = UDim.new(0, 34) }, b)
		neonStroke(b, 1.4, 1, "fast")
		tabIcons[name] = drawIcon(b, icon, C.Muted, UDim2.new(0, -18, 0.5, 0))
		tabButtons[name] = b
		b.MouseEnter:Connect(function()
			if b.BackgroundTransparency > 0.5 then
				tween(b, 0.15, { BackgroundTransparency = 0.7 })
			end
		end)
		b.MouseLeave:Connect(function()
			if b.BackgroundTransparency > 0.5 and b.BackgroundTransparency < 1 then
				tween(b, 0.15, { BackgroundTransparency = 1 })
			end
		end)
		b.Activated:Connect(function()
			selectTab(name)
		end)
	end

	-----------------------------------------------------------------
	-- مكوّنات (بطاقات مثل التصميم)
	-----------------------------------------------------------------
	local function row(page, height)
		local r = new("TextButton", {
			Size = UDim2.new(1, 0, 0, height or 40),
			BackgroundColor3 = C.Card,
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
		}, page)
		corner(r, 18)
		local rs = new("UIStroke", { Color = C.Mid, Transparency = 0.6, Thickness = 1 }, r)
		local function base()
			return r:GetAttribute("on") and 0.25 or 0.6
		end
		r.MouseEnter:Connect(function()
			tween(rs, 0.2, { Transparency = 0.15, Color = C.Accent })
		end)
		r.MouseLeave:Connect(function()
			tween(rs, 0.2, { Transparency = base(), Color = r:GetAttribute("on") and C.Accent or C.Mid })
		end)
		return r
	end

	local function section(page, text)
		local f = new("Frame", {
			Size = UDim2.new(1, 0, 0, 20),
			BackgroundTransparency = 1,
		}, page)
		local d = new("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.fromOffset(6, 6),
			BackgroundColor3 = C.Teal,
			BorderSizePixel = 0,
		}, f)
		pill(d)
		new("UIStroke", { Color = C.Teal, Thickness = 3, Transparency = 0.6 }, d)
		new("TextLabel", {
			Position = UDim2.fromOffset(18, 0),
			Size = UDim2.new(1, -18, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = string.upper(text),
			TextSize = 12,
			TextColor3 = C.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, f)
	end

	local function button(page, text, callback)
		local r = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundColor3 = Color3.fromRGB(4, 24, 17),
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
			ClipsDescendants = true,
		}, page)
		corner(r, 18)
		local st = neonStroke(r, 1.8, 0, "fast")
		makeGem(r, 16, UDim2.new(0.5, -(#text * 3.4 + 18), 0.5, 0))
		new("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = string.upper(text),
			TextSize = 12,
			TextColor3 = C.Text,
		}, r)
		local shine = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(-0.3, 0, 0.5, 0),
			Size = UDim2.new(0.14, 0, 2, 0),
			Rotation = 20,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.82,
			BorderSizePixel = 0,
		}, r)
		table.insert(Theme.fx.shines, shine)
		task.spawn(function()
			while alive and shine.Parent do
				shine.Position = UDim2.new(-0.3, 0, 0.5, 0)
				tween(shine, 1.2, { Position = UDim2.new(1.3, 0, 0.5, 0) }, Enum.EasingStyle.Sine)
				task.wait(3.2)
			end
		end)
		r.MouseEnter:Connect(function()
			tween(st, 0.2, { Thickness = 2.6 })
			tween(r, 0.2, { BackgroundTransparency = 0 })
		end)
		r.MouseLeave:Connect(function()
			tween(st, 0.2, { Thickness = 1.8 })
			tween(r, 0.2, { BackgroundTransparency = 0.1 })
		end)
		r.Activated:Connect(function()
			tween(r, 0.08, { Size = UDim2.new(1, -8, 0, 34) })
			task.wait(0.09)
			tween(r, 0.2, { Size = UDim2.new(1, 0, 0, 36) }, Enum.EasingStyle.Back)
			if callback then
				callback()
			end
		end)
	end

	-- sub اختياري: سطر صغير تحت الاسم
	local function toggle(page, text, default, callback, sub)
		local r = row(page, sub and 48 or 38)
		new("TextLabel", {
			Position = UDim2.fromOffset(14, sub and 7 or 0),
			Size = UDim2.new(1, -78, 0, sub and 18 or 38),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = text,
			TextSize = 13,
			TextColor3 = C.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, r)
		if sub then
			new("TextLabel", {
				Position = UDim2.fromOffset(14, 26),
				Size = UDim2.new(1, -78, 0, 15),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				Text = sub,
				TextSize = 10,
				TextColor3 = C.Muted,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, r)
		end
		local sw = new("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -12, 0.5, 0),
			Size = UDim2.fromOffset(40, 21),
			BackgroundColor3 = Color3.fromRGB(28, 48, 40),
			BorderSizePixel = 0,
		}, r)
		pill(sw)
		local swGlow = new("UIStroke", { Color = C.Accent, Thickness = 2, Transparency = 1 }, sw)
		local knob = new("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 4, 0.5, 0),
			Size = UDim2.fromOffset(13, 13),
			BackgroundColor3 = Color3.fromRGB(140, 165, 150),
			BorderSizePixel = 0,
		}, sw)
		pill(knob)
		local rs = r:FindFirstChildOfClass("UIStroke")

		local state = default and true or false
		local cfgKey = "t:" .. text
		local savedVal = Config.data[cfgKey]
		if type(savedVal) == "boolean" and savedVal ~= state then
			state = savedVal
			if callback then
				table.insert(Config.pending, function()
					callback(state)
				end)
			end
		end
		Config.getters[cfgKey] = function()
			return state
		end
		local function render(animate)
			local t = animate and 0.28 or 0
			r:SetAttribute("on", state)
			tween(sw, t, { BackgroundColor3 = state and C.Accent or Color3.fromRGB(28, 48, 40) })
			tween(swGlow, t, { Transparency = state and 0.45 or 1 })
			tween(knob, t, {
				Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 4, 0.5, 0),
				BackgroundColor3 = state and Color3.new(1, 1, 1) or Color3.fromRGB(140, 165, 150),
			}, Enum.EasingStyle.Back)
			if rs then
				tween(rs, t, { Transparency = state and 0.25 or 0.6, Color = state and C.Accent or C.Mid })
			end
		end
		render(false)
		r.Activated:Connect(function()
			state = not state
			render(true)
			if callback then
				callback(state)
			end
		end)
	end

	local function slider(page, text, min, max, default, callback)
		local r = row(page, 52)
		new("TextLabel", {
			Position = UDim2.fromOffset(14, 5),
			Size = UDim2.new(1, -90, 0, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = text,
			TextSize = 13,
			TextColor3 = C.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, r)
		local valLbl = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -14, 0, 5),
			Size = UDim2.fromOffset(60, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = tostring(default),
			TextSize = 13,
			TextColor3 = C.Teal,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, r)
		local bar = new("TextButton", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 34),
			Size = UDim2.new(1, -30, 0, 6),
			BackgroundColor3 = Color3.fromRGB(22, 44, 36),
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Text = "",
		}, r)
		pill(bar)
		local fill = new("Frame", {
			Size = UDim2.fromScale(0, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
		}, bar)
		pill(fill)
		new("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, C.Accent),
				ColorSequenceKeypoint.new(1, C.Teal),
			}),
		}, fill)
		local knob = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.fromOffset(15, 15),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
		}, bar)
		pill(knob)
		new("UIStroke", { Color = C.Teal, Thickness = 2, Transparency = 0.3 }, knob)

		local function visual(rel)
			fill.Size = UDim2.fromScale(rel, 1)
			knob.Position = UDim2.fromScale(rel, 0.5)
		end
		visual((default - min) / (max - min))
		local current = default
		local cfgKey = "s:" .. text
		local savedVal = Config.data[cfgKey]
		if type(savedVal) == "number" then
			savedVal = math.clamp(math.floor(savedVal + 0.5), min, max)
			if savedVal ~= default then
				current = savedVal
				visual((current - min) / (max - min))
				valLbl.Text = tostring(current)
				if callback then
					table.insert(Config.pending, function()
						callback(current)
					end)
				end
			end
		end
		Config.getters[cfgKey] = function()
			return current
		end

		local dragging = false
		local function setFromX(x)
			local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
			local val = math.floor(min + (max - min) * rel + 0.5)
			visual(rel)
			current = val
			valLbl.Text = tostring(val)
			if callback then
				callback(val)
			end
		end
		bar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				setFromX(input.Position.X)
			end
		end)
		table.insert(connections, UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
				or input.UserInputType == Enum.UserInputType.Touch) then
				setFromX(input.Position.X)
			end
		end))
		table.insert(connections, UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end))
	end

	local function getHum()
		local ch = player.Character
		return ch and ch:FindFirstChildOfClass("Humanoid")
	end

	-----------------------------------------------------------------
	-- الصفحات
	-----------------------------------------------------------------

	-- Main: الأزرار الجديدة
	local mainPage = addPage("Main")
	do
		local gold = Color3.fromRGB(255, 215, 120)
		local access = row(mainPage, 40)
		access.BackgroundTransparency = 0.4
		new("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack,
			Text = isOwner and "👑  OWNER ACCESS" or "✔  PREMIUM ACCESS",
			TextSize = 14,
			TextColor3 = isOwner and gold or C.Light,
		}, access)

		section(mainPage, "Main features")
		toggle(mainPage, "AUTO CLICKER", false, function(on)
			Features.SetClicker(on)
			notify("Auto Clicker", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "Clicks empty screen only, never buttons")
		toggle(mainPage, "ESP PLAYERS", false, function(on)
			Features.SetESP(on)
			notify("ESP Players", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "Skeleton + name + distance + health on every player")
		toggle(mainPage, "AUTO DUELS", false, function(on)
			Features.SetFollow(on)
			notify("Auto Duels", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "Follows nearest player, jumps with him, and keeps you from falling off edges")
		toggle(mainPage, "AUTO CODE", false, function(on)
			AutoCode.set(on)
			notify("Auto Code", on and "Waiting for JumpScare codes" or "Disabled", on and C.Accent or C.Muted)
		end, "Redeems codes that come right after the JumpScare name, and joins them if they are sent in pieces")
		toggle(mainPage, "JOIN SPLIT CODES", true, function(on)
			AutoCode.join = on
			AutoCode.group = nil
		end, "Joins codes sent in pieces (I / Love / The / Kitchen = ILOVETHEKITCHEN). Off = every word is its own code")
		toggle(mainPage, "ANTI FALL", false, function(on)
			Features.SetAntiFall(on)
			notify("Anti Fall", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "Brings you back if you get hit off the edge or fall")
		toggle(mainPage, "ANTI HIT", false, function(on)
			Features.SetAntiHit(on)
			notify("Anti Hit", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "When someone hits you, you snap back to where you were")
		toggle(mainPage, "HITBOX", false, function(on)
			Features.SetHitbox(on)
			notify("Hitbox", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "Green box around your tool, reaches a bit farther")
		toggle(mainPage, "NO ANIMATION", false, function(on)
			Features.SetNoAnim(on)
			notify("No Animation", on and "Enabled" or "Disabled", on and C.Accent or C.Muted)
		end, "Your character moves but looks frozen")
		toggle(mainPage, "GRAPHICS", false, function(on)
			Features.SetGraphics(on)
			notify("Graphics", on and "Glow + colors + sun rays enabled" or "Graphics restored", on and C.Accent or C.Muted)
		end, "Bloom glow, richer colors and sun rays")
		toggle(mainPage, "250 FPS", false, function(on)
			Features.SetBoost(on)
			notify("250 FPS", on and "Light graphics enabled" or "Graphics restored", on and C.Accent or C.Muted)
		end, "Lag reducer: lighter graphics for weak phones")
	end

	-- Home
	local home = addPage("Home")
	do
		local card = row(home, 84)
		card.BackgroundTransparency = 0.4
		local avatar = new("ImageLabel", {
			Position = UDim2.fromOffset(14, 14),
			Size = UDim2.fromOffset(56, 56),
			BackgroundColor3 = C.Dark,
			BorderSizePixel = 0,
			Image = "",
		}, card)
		pill(avatar)
		new("UIStroke", { Color = C.Accent, Thickness = 2 }, avatar)
		task.spawn(function()
			local ok, img = pcall(function()
				return Players:GetUserThumbnailAsync(
					player.UserId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size100x100
				)
			end)
			if ok and avatar.Parent then
				avatar.Image = img
			end
		end)
		new("TextLabel", {
			Position = UDim2.fromOffset(84, 14),
			Size = UDim2.new(1, -96, 0, 24),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack,
			Text = "Welcome, " .. player.DisplayName,
			TextSize = 18,
			TextColor3 = C.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, card)
		new("TextLabel", {
			Position = UDim2.fromOffset(84, 40),
			Size = UDim2.new(1, -96, 0, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = "✔ Key verified  •  Premium access",
			TextSize = 12,
			TextColor3 = C.Accent,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, card)

		section(home, "Live stats")
		local stats = row(home, 42)
		local fpsLbl = new("TextLabel", {
			Position = UDim2.fromOffset(16, 0),
			Size = UDim2.new(0.5, 0, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "-- FPS",
			TextSize = 14,
			TextColor3 = C.Light,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, stats)
		new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -16, 0, 0),
			Size = UDim2.new(0.5, 0, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			Text = "Players: " .. #Players:GetPlayers(),
			TextSize = 14,
			TextColor3 = C.Light,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, stats)
		local frames, last = 0, os.clock()
		table.insert(connections, RunService.RenderStepped:Connect(function()
			frames += 1
			if os.clock() - last >= 1 then
				fpsLbl.Text = frames .. " FPS"
				frames, last = 0, os.clock()
			end
		end))

		button(home, "Test Notification", function()
			notify("Emerald Hub", "Everything is working perfectly")
		end)
	end

	-- Player
	local pl = addPage("Player")
	do
		section(pl, "Movement")
		slider(pl, "Walk Speed", 16, 150, 16, function(v)
			local h = getHum()
			if h then
				h.WalkSpeed = v
			end
		end)
		slider(pl, "Jump Power", 50, 250, 50, function(v)
			local h = getHum()
			if h then
				h.UseJumpPower = true
				h.JumpPower = v
			end
		end)
		local infJump = false
		table.insert(connections, UserInputService.JumpRequest:Connect(function()
			if infJump then
				local h = getHum()
				if h then
					h:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end))
		toggle(pl, "Infinite Jump", false, function(on)
			infJump = on
			notify("Infinite Jump", on and "Enabled" or "Disabled")
		end)
		section(pl, "Your features")
		toggle(pl, "Feature 1 (placeholder)", false, function(on) end)
		toggle(pl, "Feature 2 (placeholder)", false, function(on) end)
		button(pl, "Action Button (placeholder)", function() end)
	end

	-- Visual
	local vis = addPage("Visual")
	do
		section(vis, "Camera & Lighting")
		slider(vis, "Field Of View", 40, 120, 70, function(v)
			if workspace.CurrentCamera then
				workspace.CurrentCamera.FieldOfView = v
			end
		end)
		local orig = {
			Brightness = Lighting.Brightness,
			ClockTime = Lighting.ClockTime,
			FogEnd = Lighting.FogEnd,
			Ambient = Lighting.Ambient,
		}
		toggle(vis, "Full Bright", false, function(on)
			if on then
				Lighting.Brightness = 2
				Lighting.ClockTime = 14
				Lighting.FogEnd = 100000
				Lighting.Ambient = Color3.fromRGB(178, 178, 178)
			else
				for k, v in pairs(orig) do
					Lighting[k] = v
				end
			end
		end)
	end

	-- Settings
	local st = addPage("Settings")
	do
		section(st, "Auto Clicker")
		slider(st, "Clicks per second", 1, 30, cps, function(v)
			Features.SetCPS(v)
		end)
		section(st, "Interface")
		slider(st, "Window Transparency", 0, 60, math.floor(CONFIG.Transparency * 100), function(v)
			main.BackgroundTransparency = v / 100
		end)
		local info = row(st, 42)
		new("TextLabel", {
			Position = UDim2.fromOffset(16, 0),
			Size = UDim2.new(1, -32, 1, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = "Toggle UI: " .. CONFIG.ToggleKey.Name .. "  •  Drag from the title",
			TextSize = 12,
			TextColor3 = C.Muted,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, info)
		button(st, "Destroy UI", function()
			destroyAll()
		end)
	end

	-- Music
	-----------------------------------------------------------------
	-- صفحة الثيم: ألوان الواجهة + الأنيميشنات
	-----------------------------------------------------------------
	local th = addPage("Theme")
	section(th, "Interface Color")
	local presets = {
		{ "Emerald", 0.404 }, { "Lime", 0.27 }, { "Aqua", 0.5 }, { "Ocean", 0.58 }, { "Royal", 0.65 },
		{ "Purple", 0.76 }, { "Pink", 0.9 }, { "Crimson", 0.0 }, { "Orange", 0.07 }, { "Gold", 0.13 },
	}
	local swatchHolder = new("Frame", {
		Size = UDim2.new(1, 0, 0, 96),
		BackgroundTransparency = 1,
	}, th)
	new("UIGridLayout", {
		CellSize = UDim2.fromOffset(46, 42),
		CellPadding = UDim2.fromOffset(10, 10),
	}, swatchHolder)
	local swatches = {}
	local function refreshSwatches()
		local bestI, bestD = 1, 9
		for i, pr in ipairs(presets) do
			local d = hueDist(pr[2], Theme.hue)
			if d < bestD then
				bestI, bestD = i, d
			end
		end
		for i, sw in ipairs(swatches) do
			local st = sw:FindFirstChildOfClass("UIStroke")
			if st then
				st.Transparency = (i == bestI) and 0 or 0.8
				st.Thickness = (i == bestI) and 3 or 1.5
			end
		end
	end
	for _, pr in ipairs(presets) do
		local sw = new("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BackgroundColor3 = Color3.fromHSV(pr[2], 0.78, 0.9),
			BorderSizePixel = 0,
		}, swatchHolder)
		sw:SetAttribute("NoTheme", true)
		corner(sw, 14)
		local st = new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5, Transparency = 0.8 }, sw)
		st:SetAttribute("NoTheme", true)
		table.insert(swatches, sw)
		sw.MouseButton1Click:Connect(function()
			Theme.apply(pr[2], true)
			refreshSwatches()
			notify("Theme", pr[1] .. " applied", C.Accent)
		end)
	end
	refreshSwatches()

	section(th, "Animations")
	local animDefs = {
		{ "Fire Flames", "flames" },
		{ "Rising Embers", "embers" },
		{ "Floating Sparks", "sparks" },
		{ "Glow Blobs", "blobs" },
		{ "Logo Breathing", "logo" },
		{ "Button Shine", "shine" },
		{ "Neon Border Spin", "spin" },
	}
	for _, def in ipairs(animDefs) do
		toggle(th, def[1], Theme.anim[def[2]], function(on)
			Theme.anim[def[2]] = on
			Theme.applyAnim()
			Theme.save()
		end)
	end
	toggle(th, "Skin Follows UI Color", true, function(on)
		Skin.tintOn = on
		Skin.tint()
	end, "Your skin takes the color of the interface when you change it")
	button(th, "Reset Theme", function()
		Theme.apply(Theme.baseHue, true)
		refreshSwatches()
		notify("Theme", "Back to Emerald", C.Accent)
	end)

	local mp = addPage("Music")
	do
		section(mp, "Now playing")
		local card = row(mp, 70)
		new("TextLabel", {
			Position = UDim2.fromOffset(16, 10),
			Size = UDim2.new(1, -32, 0, 24),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack,
			Text = "🎵  " .. CONFIG.MusicName,
			TextSize = 16,
			TextColor3 = C.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, card)
		local statusLbl = new("TextLabel", {
			Position = UDim2.fromOffset(16, 38),
			Size = UDim2.new(1, -32, 0, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = "Stopped",
			TextSize = 12,
			TextColor3 = C.Muted,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, card)

		toggle(mp, "Play / Pause", false, function(on)
			if on then
				music:Play()
				statusLbl.Text = "Loading..."
				statusLbl.TextColor3 = C.Muted
				task.spawn(function()
					local waited = 0
					while not music.IsLoaded and waited < 8 and alive do
						task.wait(0.25)
						waited += 0.25
					end
					if not alive then
						return
					end
					if music.IsLoaded then
						statusLbl.Text = "Playing"
						statusLbl.TextColor3 = C.Accent
					else
						statusLbl.Text = "Failed to load"
						statusLbl.TextColor3 = C.Error
						notify("Music", "Failed to load. Check the audio ID and permissions", C.Error)
					end
				end)
			else
				music:Pause()
				statusLbl.Text = "Paused"
				statusLbl.TextColor3 = C.Muted
			end
		end)
		slider(mp, "Volume", 0, 100, 50, function(v)
			music.Volume = v / 100
		end)
		toggle(mp, "Loop", true, function(on)
			music.Looped = on
		end)
	end

	sideLabel("MAIN")
	addTab("Main", "grid")
	addTab("Home", "house")
	addTab("Player", "user")
	sideLabel("UTILITY")
	addTab("Visual", "eye")
	addTab("Music", "music")
	sideLabel("OTHER")
	addTab("Theme", "eye")
	addTab("Settings", "gear")
	selectTab("Main")

	-----------------------------------------------------------------
	-- تصغير / إغلاق / أيقونة عائمة
	-----------------------------------------------------------------
	local orb = new("TextButton", {
		Name = "Orb",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 46, 0.5, 0),
		Size = UDim2.fromOffset(56, 56),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBlack,
		Text = CONFIG.BackgroundImageId ~= "" and "" or "💎",
		TextSize = 24,
		Visible = false,
	}, gui)
	pill(orb)
	accentGradient(orb, 45)
	if CONFIG.BackgroundImageId ~= "" then
		local orbImg = new("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://" .. CONFIG.BackgroundImageId,
			ScaleType = Enum.ScaleType.Crop,
		}, orb)
		pill(orbImg)
	end
	glowStroke(orb, 2)
	local orbScale = new("UIScale", { Scale = 0 }, orb)
	makeDraggable(orb, orb)

	local minimized = false
	local function setMinimized(state)
		minimized = state
		local sp = gui:FindFirstChild("SizePill")
		if sp then
			sp.Visible = not state
		end
		if state then
			tween(scale, 0.35, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.delay(0.35, function()
				if minimized then
					main.Visible = false
				end
			end)
			orb.Visible = true
			tween(orbScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
		else
			main.Visible = true
			tween(scale, 0.5, { Scale = baseScale() }, Enum.EasingStyle.Back)
			tween(orbScale, 0.25, { Scale = 0 })
			task.delay(0.25, function()
				if not minimized then
					orb.Visible = false
				end
			end)
		end
	end

	minBtn.Activated:Connect(function()
		setMinimized(true)
	end)
	orb.Activated:Connect(function()
		setMinimized(false)
	end)
	closeBtn.Activated:Connect(function()
		tween(scale, 0.4, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.wait(0.4)
		destroyAll()
	end)
	table.insert(connections, UserInputService.InputBegan:Connect(function(input, gpe)
		if not gpe and input.KeyCode == CONFIG.ToggleKey then
			setMinimized(not minimized)
		end
	end))

	-----------------------------------------------------------------
	-- زر تكبير / تصغير الواجهة (قابل للسحب)
	-----------------------------------------------------------------
	local sizePill = new("Frame", {
		Name = "SizePill",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -18),
		Size = UDim2.fromOffset(184, 46),
		BackgroundColor3 = C.Card,
		BackgroundTransparency = 0.06,
		BorderSizePixel = 0,
		Active = true,
		ZIndex = 5,
	}, gui)
	corner(sizePill, 23)
	neonStroke(sizePill, 2, 0.05, "slow")
	local pillScale = new("UIScale", { Scale = 0 }, sizePill)
	task.delay(0.9, function()
		tween(pillScale, 0.6, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
	makeDraggable(sizePill, sizePill)

	-- هالة تنبض خلف الزر
	local halo = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.new(1, 18, 1, 14),
		BackgroundColor3 = C.Accent,
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		ZIndex = 4,
	}, sizePill)
	pill(halo)
	task.spawn(function()
		while alive and halo.Parent do
			tween(halo, 1.4, { BackgroundTransparency = 0.93, Size = UDim2.new(1, 30, 1, 22) }, Enum.EasingStyle.Sine)
			task.wait(1.4)
			tween(halo, 1.4, { BackgroundTransparency = 0.84, Size = UDim2.new(1, 18, 1, 14) }, Enum.EasingStyle.Sine)
			task.wait(1.4)
		end
	end)

	local sizeLabel = new("TextButton", {
		Position = UDim2.fromOffset(46, 0),
		Size = UDim2.new(1, -92, 1, 0),
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBlack,
		Text = "100%",
		TextSize = 17,
		TextColor3 = C.Text,
		ZIndex = 6,
	}, sizePill)
	new("TextLabel", {
		Position = UDim2.fromOffset(46, 4),
		Size = UDim2.new(1, -92, 0, 10),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = "S I Z E",
		TextSize = 8,
		TextColor3 = C.Accent,
		ZIndex = 6,
	}, sizePill)

	local function applySize(mul)
		Theme.size = math.clamp(math.floor(mul * 10 + 0.5) / 10, 0.6, 1.5)
		sizeLabel.Text = tostring(math.floor(Theme.size * 100 + 0.5)) .. "%"
		if not minimized then
			tween(scale, 0.3, { Scale = baseScale() }, Enum.EasingStyle.Back)
		end
		Theme.save()
	end

	local function sizeButton(text, xPos, delta)
		local b = new("TextButton", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = xPos,
			Size = UDim2.fromOffset(34, 34),
			BackgroundColor3 = C.Accent,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Font = Enum.Font.GothamBlack,
			Text = text,
			TextSize = 22,
			TextColor3 = Color3.fromRGB(4, 24, 17),
			ZIndex = 6,
		}, sizePill)
		pill(b)
		accentGradient(b, 45)
		local us = new("UIScale", { Scale = 1 }, b)
		b.MouseEnter:Connect(function()
			tween(us, 0.15, { Scale = 1.12 }, Enum.EasingStyle.Back)
		end)
		b.MouseLeave:Connect(function()
			tween(us, 0.15, { Scale = 1 })
		end)
		b.Activated:Connect(function()
			us.Scale = 0.8
			tween(us, 0.3, { Scale = 1.1 }, Enum.EasingStyle.Back)
			applySize(Theme.size + delta)
		end)
		return b
	end
	sizeButton("−", UDim2.fromOffset(6, 23), -0.1)
	sizeButton("+", UDim2.new(1, -40, 0, 23), 0.1)
	sizeLabel.Activated:Connect(function()
		applySize(1) -- الضغط على النسبة يرجّع الحجم الطبيعي
	end)
	sizeLabel.Text = tostring(math.floor(Theme.size * 100 + 0.5)) .. "%"

	task.delay(0.8, function()
		notify("Access granted", "Welcome to " .. CONFIG.Title)
	end)
	if Theme.savedHue then
		Theme.apply(Theme.savedHue, false)
		refreshSwatches()
	end
	Theme.applyAnim()
	task.delay(1.2, Config.applyPending)

	-- اللوقو الصغير فوق اسمك + السكن: يتحطون لما تطلع الواجهة
	Overhead.start()
	Skin.start()

	-- مشية مخصصة: تنحط لما تطلع الواجهة ويعيدها كل ما ترجع للحياة
	if CONFIG.WalkAnimationId ~= "" or CONFIG.WalkModelId ~= "" then
		local walkAsset, runAsset
		if CONFIG.WalkAnimationId ~= "" then
			walkAsset = "rbxassetid://" .. CONFIG.WalkAnimationId
			runAsset = walkAsset
		else
			-- نجيب الأنيميشن من داخل المودل (رقم المودل من المتجر)
			pcall(function()
				local objs = game:GetObjects("rbxassetid://" .. CONFIG.WalkModelId)
				local anims = {}
				for _, obj in ipairs(objs) do
					if obj:IsA("Animation") then
						table.insert(anims, obj)
					end
					for _, d in ipairs(obj:GetDescendants()) do
						if d:IsA("Animation") then
							table.insert(anims, d)
						end
					end
				end
				for _, an in ipairs(anims) do
					local n = string.lower(an.Name .. " " .. (an.Parent and an.Parent.Name or ""))
					if not walkAsset and n:find("walk") then
						walkAsset = an.AnimationId
					elseif not runAsset and n:find("run") then
						runAsset = an.AnimationId
					end
				end
				if not walkAsset and anims[1] then
					walkAsset = anims[1].AnimationId
				end
			end)
			runAsset = runAsset or walkAsset
			if not walkAsset then
				notify("Walk", "Couldn't read an animation from that model", C.Error)
			end
		end
		local function applyWalk(char)
			if not walkAsset then
				return
			end
			task.spawn(function()
				local animate = char:WaitForChild("Animate", 8)
				if not animate then
					return
				end
				local map = { walk = walkAsset, run = runAsset or walkAsset }
				for folderName, assetId in pairs(map) do
					local folder = animate:FindFirstChild(folderName)
					local anim = folder and folder:FindFirstChildOfClass("Animation")
					if anim then
						anim.AnimationId = assetId
					end
				end
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
						track:Stop()
					end
				end
				animate.Disabled = true
				task.wait()
				animate.Disabled = false
			end)
		end
		if player.Character then
			applyWalk(player.Character)
		end
		table.insert(connections, player.CharacterAdded:Connect(applyWalk))
	end

	-- لو القفل مو مفعّل: يعرض أرقام اللعبة على الشاشة وينسخها (عشان تعطيها لمن يفعّل القفل)
	if #CONFIG.AllowedPlaceIds == 0 and #CONFIG.AllowedGameIds == 0 then
		task.delay(3, function()
			local info = "PlaceId: " .. game.PlaceId .. " | GameId: " .. game.GameId
			pcall(function()
				if setclipboard then
					setclipboard(info)
				end
			end)
			notify("Game IDs", info, C.Accent)
		end)
	end

	-- يكتب الاسم لحاله في الشات (مرة وحدة عند دخول الواجهة)
	if CONFIG.AutoChatMessage ~= "" then
		task.delay(2, function()
			pcall(function()
				local TextChatService = game:GetService("TextChatService")
				if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
					local channels = TextChatService:FindFirstChild("TextChannels")
					local general = channels and channels:FindFirstChild("RBXGeneral")
					if general then
						general:SendAsync(CONFIG.AutoChatMessage)
					end
				else
					local events = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
					local say = events and events:FindFirstChild("SayMessageRequest")
					if say then
						say:FireServer(CONFIG.AutoChatMessage, "All")
					end
				end
			end)
		end)
	end
end

---------------------------------------------------------------------
-- نافذة المفتاح (تطلع لأي حساب غير المالك)
---------------------------------------------------------------------
local KEY_FILE = "EmeraldHub_key.txt"

local function isValidKey(k)
	local t = tostring(k or "")
	t = t:gsub("^%s+", ""):gsub("%s+$", "")
	if t == "" then
		return false
	end
	for _, v in ipairs(CONFIG.Keys) do
		if t:upper() == v:upper() then
			return true
		end
	end
	return false
end

local function buildKeyWindow()
	-- لو المفتاح الصحيح محفوظ من قبل يدخل مباشرة
	local saved
	pcall(function()
		if isfile and readfile and isfile(KEY_FILE) then
			saved = readfile(KEY_FILE)
		end
	end)
	if saved and isValidKey(saved) then
		buildHub()
		return
	end

	local card = new("Frame", {
		Name = "KeyWindow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(380, 316),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Active = true,
		ClipsDescendants = true,
	}, gui)
	corner(card, 24)
	bgGradient(card, 60)
	glowStroke(card, 2)
	local ks = new("UIScale", { Scale = 0 }, card)
	tween(ks, 0.6, { Scale = math.min(1, baseScale()) }, Enum.EasingStyle.Back)
	makeDraggable(card, card)

	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 18),
		Size = UDim2.new(1, 0, 0, 40),
		Font = Enum.Font.GothamBlack,
		Text = "🔑",
		TextSize = 32,
	}, card)
	local title = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 58),
		Size = UDim2.new(1, 0, 0, 34),
		Font = Enum.Font.GothamBlack,
		Text = CONFIG.Title,
		TextSize = 26,
		TextColor3 = Color3.new(1, 1, 1),
	}, card)
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Accent),
			ColorSequenceKeypoint.new(1, C.Lime),
		}),
	}, title)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 92),
		Size = UDim2.new(1, 0, 0, 16),
		Font = Enum.Font.GothamBold,
		Text = "E N T E R   Y O U R   K E Y",
		TextSize = 10,
		TextColor3 = C.Muted,
	}, card)

	local box = new("TextBox", {
		Position = UDim2.fromOffset(24, 124),
		Size = UDim2.new(1, -48, 0, 44),
		BackgroundColor3 = C.Dark,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		PlaceholderText = "Enter key...",
		PlaceholderColor3 = C.Muted,
		Text = "",
		TextSize = 15,
		TextColor3 = C.Text,
		ClearTextOnFocus = false,
	}, card)
	corner(box, 16)
	new("UIStroke", { Color = C.Accent, Thickness = 1.4, Transparency = 0.4 }, box)

	local status = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(24, 174),
		Size = UDim2.new(1, -48, 0, 18),
		Font = Enum.Font.GothamBold,
		Text = "",
		TextSize = 12,
		TextColor3 = C.Muted,
	}, card)
	local function setStatus(text, color)
		status.Text = text
		status.TextColor3 = color or C.Muted
	end

	local verify = new("TextButton", {
		Position = UDim2.fromOffset(24, 200),
		Size = UDim2.new(1, -48, 0, 46),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBlack,
		Text = "VERIFY",
		TextSize = 16,
		TextColor3 = Color3.fromRGB(4, 24, 17),
	}, card)
	corner(verify, 18)
	accentGradient(verify, 20)

	local getKey = new("TextButton", {
		Position = UDim2.fromOffset(24, 256),
		Size = UDim2.new(1, -48, 0, 40),
		BackgroundColor3 = C.Card,
		BackgroundTransparency = 0.1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Font = Enum.Font.GothamBold,
		Text = "Get a key (copy TikTok link)",
		TextSize = 13,
		TextColor3 = C.Text,
	}, card)
	corner(getKey, 16)
	new("UIStroke", { Color = C.Light, Thickness = 1.2, Transparency = 0.5 }, getKey)

	local attempts, locked = 0, false
	local basePos = card.Position
	local function shake()
		for _, dx in ipairs({ 10, -10, 7, -7, 0 }) do
			tween(card, 0.05, { Position = basePos + UDim2.fromOffset(dx, 0) }, Enum.EasingStyle.Linear)
			task.wait(0.05)
		end
	end

	local function tryKey()
		if locked then
			return
		end
		local k = box.Text
		if isValidKey(k) then
			setStatus("Access granted ✔", C.Accent)
			pcall(function()
				if writefile then
					writefile(KEY_FILE, (k:gsub("^%s+", ""):gsub("%s+$", "")))
				end
			end)
			task.wait(0.5)
			tween(ks, 0.35, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.wait(0.4)
			card:Destroy()
			buildHub()
			return
		end
		attempts += 1
		task.spawn(shake)
		local left = (CONFIG.MaxAttempts or 5) - attempts
		if left <= 0 then
			locked, attempts = true, 0
			for s = (CONFIG.LockSeconds or 30), 1, -1 do
				if not card.Parent then
					return
				end
				setStatus("Too many attempts. Wait " .. s .. "s", C.Error)
				task.wait(1)
			end
			locked = false
			setStatus("")
		else
			setStatus("Wrong key. " .. left .. " attempts left", C.Error)
		end
	end

	verify.Activated:Connect(tryKey)
	box.FocusLost:Connect(function(enterPressed)
		if enterPressed then
			tryKey()
		end
	end)
	getKey.Activated:Connect(function()
		local ok = pcall(function()
			if setclipboard then
				setclipboard(CONFIG.KeyLink)
			elseif toclipboard then
				toclipboard(CONFIG.KeyLink)
			else
				error("no clipboard")
			end
		end)
		setStatus(ok and "Link copied. Get your key there" or CONFIG.KeyLink, ok and C.Accent or C.Muted)
	end)
end

---------------------------------------------------------------------
-- تشغيل
---------------------------------------------------------------------
if isOwner then
	buildHub() -- المالك يدخل مباشرة بدون مفتاح
else
	buildKeyWindow()
end

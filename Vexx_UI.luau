local genv = (getgenv and getgenv()) or _G
if genv.VexxUI and genv.VexxUI.Unload then pcall(function() genv.VexxUI:Unload() end) end

local cloneref = cloneref or function(x) return x end
local function Service(n) return cloneref(game:GetService(n)) end
local Players, TweenService, UserInputService, RunService, HttpService, CoreGui, Lighting, Stats =
	Service("Players"), Service("TweenService"), Service("UserInputService"), Service("RunService"),
	Service("HttpService"), Service("CoreGui"), Service("Lighting"), Service("Stats")

local Vexx = {
	Version = "4.1.0", Flags = {}, Options = {}, Commands = {}, Connections = {},
	Theme = {}, ThemeName = "Original", Window = nil, Binding = false,
	BlurEnabled = false, ScaleValue = 1, Transparency = 0, FPS = 0, Ping = 0,
	ConfigFolder = "VexxUI",
}
genv.VexxUI = Vexx

--// ================================ TEMAS ================================
local Common = {Success = Color3.fromRGB(80, 200, 130), Warning = Color3.fromRGB(230, 180, 60), Danger = Color3.fromRGB(235, 100, 100)}
local ThemeOrder = {"Original", "Paper", "Ink", "Graphite", "Obsidian", "Midnight", "Nord", "Ocean", "Forest", "Mocha", "Dracula", "Amethyst", "Crimson", "Sakura", "Arctic", "Light"}
local Themes = {
	Original = {Background = {17, 17, 21}, Surface = {25, 25, 30}, Elevated = {38, 38, 45}, Hover = {33, 33, 40}, Stroke = {50, 50, 60}, Text = {242, 242, 246}, SubText = {170, 170, 182}, Accent = {108, 120, 245}, OnAccent = {255, 255, 255}},
	Paper = {Background = {231,227,219}, Surface = {240,238,232}, Elevated = {220,216,207}, Hover = {232,229,221}, Stroke = {86,82,76}, Text = {22,20,17}, SubText = {96,91,83}, Accent = {61,57,50}, OnAccent = {244,242,236}},
	Ink = {Background = {24,23,21}, Surface = {33,32,29}, Elevated = {48,46,42}, Hover = {42,40,37}, Stroke = {120,114,103}, Text = {240,236,226}, SubText = {170,163,150}, Accent = {232,226,212}, OnAccent = {28,26,22}},
	Nord = {Background = {36,41,51}, Surface = {46,52,64}, Elevated = {59,66,82}, Hover = {54,61,75}, Stroke = {76,86,106}, Text = {236,239,244}, SubText = {160,170,188}, Accent = {136,192,208}, OnAccent = {20,30,40}},
	Ocean = {Background = {8,22,30}, Surface = {12,32,43}, Elevated = {19,46,60}, Hover = {16,40,53}, Stroke = {34,72,90}, Text = {222,242,246}, SubText = {122,165,178}, Accent = {45,190,200}, OnAccent = {4,28,32}},
	Dracula = {Background = {33,34,44}, Surface = {40,42,54}, Elevated = {56,58,74}, Hover = {50,52,67}, Stroke = {78,81,104}, Text = {248,248,242}, SubText = {158,166,200}, Accent = {189,147,249}, OnAccent = {28,20,44}},
	Amethyst = {Background = {19,15,27}, Surface = {27,21,38}, Elevated = {39,31,55}, Hover = {34,27,48}, Stroke = {62,50,86}, Text = {238,232,250}, SubText = {158,145,184}, Accent = {160,116,240}, OnAccent = {255,255,255}},
	Crimson = {Background = {21,13,15}, Surface = {30,19,22}, Elevated = {44,28,32}, Hover = {38,24,28}, Stroke = {72,45,51}, Text = {246,232,234}, SubText = {172,140,145}, Accent = {224,72,92}, OnAccent = {255,255,255}},
	Sakura = {Background = {250,238,241}, Surface = {255,248,250}, Elevated = {244,224,230}, Hover = {250,236,240}, Stroke = {214,164,180}, Text = {60,30,40}, SubText = {140,96,108}, Accent = {204,82,122}, OnAccent = {255,255,255}},
	Arctic = {Background = {232,240,247}, Surface = {248,251,254}, Elevated = {220,232,242}, Hover = {238,245,251}, Stroke = {158,184,208}, Text = {16,34,52}, SubText = {86,110,134}, Accent = {24,118,190}, OnAccent = {255,255,255}},
	Graphite = {Background = {19, 20, 23}, Surface = {25, 26, 30}, Elevated = {33, 35, 40}, Hover = {31, 33, 38}, Stroke = {43, 45, 52}, Text = {232, 233, 237}, SubText = {142, 146, 157}, Accent = {91, 124, 214}, OnAccent = {255, 255, 255}},
	Obsidian = {Background = {0, 0, 0}, Surface = {10, 10, 10}, Elevated = {22, 22, 22}, Hover = {29, 29, 29}, Stroke = {38, 38, 38}, Text = {235, 235, 235}, SubText = {128, 128, 128}, Accent = {225, 225, 230}, OnAccent = {10, 10, 10}},
	Midnight = {Background = {13, 17, 23}, Surface = {18, 24, 33}, Elevated = {26, 34, 46}, Hover = {31, 41, 55}, Stroke = {38, 49, 66}, Text = {230, 237, 245}, SubText = {128, 142, 160}, Accent = {88, 166, 255}, OnAccent = {8, 16, 28}},
	Forest = {Background = {14, 18, 16}, Surface = {20, 26, 23}, Elevated = {29, 37, 33}, Hover = {35, 45, 40}, Stroke = {44, 57, 50}, Text = {232, 240, 235}, SubText = {133, 150, 140}, Accent = {94, 190, 140}, OnAccent = {8, 24, 16}},
	Mocha = {Background = {20, 17, 16}, Surface = {28, 24, 22}, Elevated = {38, 33, 30}, Hover = {45, 39, 36}, Stroke = {56, 49, 45}, Text = {240, 233, 226}, SubText = {154, 143, 133}, Accent = {214, 160, 110}, OnAccent = {30, 18, 8}},
	Light = {Background = {244, 245, 247}, Surface = {255, 255, 255}, Elevated = {238, 240, 243}, Hover = {246, 247, 249}, Stroke = {222, 225, 230}, Text = {24, 27, 33}, SubText = {105, 112, 125}, Accent = {59, 100, 230}, OnAccent = {255, 255, 255}},
}
for _, preset in pairs(Themes) do
	for k, v in pairs(preset) do preset[k] = Color3.fromRGB(v[1], v[2], v[3]) end
	for k, v in pairs(Common) do preset[k] = v end
end

-- Piel de cada tema: {barra, estado, ejecutor, servidor, discord, perfil, borde}
local Skins = {
	Original = {"21,21,26", "128,98,28", "150,32,44", "30,82,54", "72,84,220", "52,52,66", 1},
	Paper = {"224,219,208", "240,238,232", "240,238,232", "240,238,232", "240,238,232", "240,238,232", 2},
	Ink = {"18,17,15", "33,32,29", "33,32,29", "33,32,29", "33,32,29", "33,32,29", 2},
	Graphite = {"22,23,27", "44,56,88", "52,58,74", "34,40,56", "64,86,148", "40,44,56", 1},
	Obsidian = {"0,0,0", "34,34,34", "52,52,52", "22,22,22", "66,66,70", "30,30,30", 1},
	Midnight = {"10,13,19", "22,72,120", "62,48,128", "18,56,92", "40,92,190", "26,44,70", 1},
	Nord = {"30,34,43", "94,129,172", "191,97,106", "76,110,100", "129,110,170", "76,86,106", 1},
	Ocean = {"5,17,23", "8,108,120", "18,78,128", "10,82,84", "20,130,160", "16,66,82", 1},
	Forest = {"11,15,13", "58,108,66", "120,98,44", "30,86,62", "44,126,96", "44,62,50", 1},
	Mocha = {"16,13,12", "132,90,50", "128,62,48", "96,78,52", "150,104,70", "70,56,46", 1},
	Dracula = {"27,28,36", "189,147,249", "255,85,120", "80,180,120", "139,110,220", "98,114,164", 1},
	Amethyst = {"15,11,22", "112,66,190", "160,54,150", "70,54,150", "128,82,220", "66,46,104", 1},
	Crimson = {"16,9,11", "150,42,56", "188,30,48", "108,30,42", "168,44,70", "82,34,42", 1},
	Sakura = {"246,226,232", "248,190,206", "244,170,184", "252,214,224", "236,160,196", "250,204,218", 1},
	Arctic = {"221,233,243", "170,212,244", "186,200,246", "196,228,240", "152,196,246", "200,220,240", 1},
	Light = {"236,238,242", "206,220,252", "250,208,208", "208,238,220", "196,202,250", "226,230,238", 1},
}
for name, k in pairs(Skins) do
	local preset = Themes[name]
	for i, key in ipairs({"Rail", "TintStatus", "TintExec", "TintServer", "TintDiscord", "TintProfile"}) do
		local r, g, b = string.match(k[i], "(%d+),(%d+),(%d+)")
		preset[key] = Color3.fromRGB(tonumber(r), tonumber(g), tonumber(b))
	end
	preset.Outline = k[7]
end

-- Tabla fuerte: con claves débiles el GC borraba enlaces y esas zonas no cambiaban de tema
local function Lum(c)
	local function f(v) return v <= .03928 and v / 12.92 or ((v + .055) / 1.055) ^ 2.4 end
	return .2126 * f(c.R) + .7152 * f(c.G) + .0722 * f(c.B)
end
local function Contrast(a, b)
	local x, y = Lum(a), Lum(b)
	return (math.max(x, y) + .05) / (math.min(x, y) + .05)
end
local function Ensure(c, against, toward, min)
	for _ = 1, 20 do
		if Contrast(c, against) >= min then break end
		c = c:Lerp(toward, .1)
	end
	return c
end
for _, t in pairs(Themes) do
	for _, k in ipairs({"TintStatus", "TintExec", "TintServer", "TintDiscord", "TintProfile"}) do
		t[k] = Ensure(t[k], t.Text, t.Surface, 6.5)
	end
	for _, k in ipairs({"Surface", "Elevated", "Rail", "TintStatus", "TintExec", "TintServer", "TintDiscord", "TintProfile"}) do
		t.SubText = Ensure(t.SubText, t[k], t.Text, 4.5)
	end
	t.Stroke = Ensure(t.Stroke, t.Surface, t.Text, 1.7)
end

local Bound = {}
local ThemeFns, StatFns, ClockFns = {}, {}, {}

function Vexx:Bind(inst, map)
	if not Bound[inst] then inst.Destroying:Connect(function() Bound[inst] = nil end) end
	Bound[inst] = map
	for prop, key in pairs(map) do inst[prop] = self.Theme[key] end
	return inst
end
function Vexx:OnTheme(fn) table.insert(ThemeFns, fn); pcall(fn); return fn end
function Vexx:_refresh()
	for inst, map in pairs(Bound) do
		for prop, key in pairs(map) do pcall(function() inst[prop] = self.Theme[key] end) end
	end
	for _, fn in ipairs(ThemeFns) do pcall(fn) end
end
function Vexx:SetTheme(name)
	local preset = Themes[name]
	if not preset then return false end
	self.ThemeName = name
	for k, v in pairs(preset) do self.Theme[k] = v end
	self:_refresh()
	return true
end
function Vexx:SetAccent(c)
	self.Theme.Accent = c
	local lum = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
	self.Theme.OnAccent = lum > 0.6 and Color3.fromRGB(12, 12, 16) or Color3.new(1, 1, 1)
	self:_refresh()
end
Vexx:SetTheme("Original")

function Vexx:Connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(self.Connections, c)
	return c
end

--// ================================ HELPERS ================================
local function New(class, props, children)
	local inst = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then parent = v else inst[k] = v end
	end
	for _, c in ipairs(children or {}) do c.Parent = inst end
	if parent then inst.Parent = parent end
	return inst
end
local function Frame(props, children)
	props.BorderSizePixel = 0
	if props.BackgroundTransparency == nil then props.BackgroundTransparency = 1 end
	return New("Frame", props, children)
end
local function Box(key, props, children)
	if props.BackgroundTransparency == nil then props.BackgroundTransparency = 0 end
	local f = Frame(props, children)
	Vexx:Bind(f, {BackgroundColor3 = key})
	return f
end
local Font, FontMed, FontBold = Enum.Font.BuilderSans, Enum.Font.BuilderSansMedium, Enum.Font.BuilderSansBold
local function Label(props, key)
	props.BackgroundTransparency = 1
	props.BorderSizePixel = 0
	props.Font = props.Font or Font
	props.TextSize = props.TextSize or 14
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	local l = New("TextLabel", props)
	Vexx:Bind(l, {TextColor3 = key or "Text"})
	return l
end
local function Corner(p, r) return New("UICorner", {Parent = p, CornerRadius = UDim.new(0, r or 6)}) end
local function Stroke(p, key)
	local s = New("UIStroke", {Parent = p, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
	Vexx:Bind(s, {Color = key or "Stroke"})
	return s
end
local function Pad(p, l, t, r, b)
	return New("UIPadding", {Parent = p, PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t or l), PaddingRight = UDim.new(0, r or l), PaddingBottom = UDim.new(0, b or t or l)})
end
local function Tween(inst, t, props, style, dir)
	local tw = TweenService:Create(inst, TweenInfo.new(t or .15, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end
local function MousePos()
	local m = UserInputService:GetMouseLocation()
	return Vexx.Gui and (m + Vexx.Gui.AbsolutePosition) or m
end
local function Draggable(handle, fn)
	local dragging = false
	local a = handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; fn(MousePos()) end
	end)
	local b = Vexx:Connect(UserInputService.InputChanged, function(i)
		if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then fn(MousePos()) end
	end)
	local c = Vexx:Connect(UserInputService.InputEnded, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
	end)
	return function() a:Disconnect(); b:Disconnect(); c:Disconnect() end
end
local function FadeOut(root, t)
	local list = root:GetDescendants()
	table.insert(list, root)
	for _, d in ipairs(list) do
		local props = {}
		if d:IsA("GuiObject") and d.BackgroundTransparency < 1 then props.BackgroundTransparency = 1 end
		if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then props.TextTransparency = 1 end
		if d:IsA("ImageLabel") or d:IsA("ImageButton") then props.ImageTransparency = 1 end
		if d:IsA("UIStroke") then props.Transparency = 1 end
		if next(props) then Tween(d, t, props) end
	end
end
local function Args(a, b) if type(a) == "table" then return nil, a end return a, b or {} end
local LO = Enum.SortOrder.LayoutOrder
local function Hex(c) return string.format("#%02x%02x%02x", math.floor(c.R * 255 + .5), math.floor(c.G * 255 + .5), math.floor(c.B * 255 + .5)) end

local function IsAsset(x)
	return type(x) == "string" and (x:find("^rbxassetid://") or x:find("^rbxthumb://") or x:find("^rbxasset://") or x:find("^https?://")) and true or false
end

--// ---- Iconos vectoriales integrados (dibujados con Frames, se tiñen con el tema) ----
local IconReg, IconDefs = {}, {}
-- Lucide 48px (latte-soft/lucide-roblox): {hoja, x, y}. Imagen = bordes suavizados
local Lucide = {
	["chart"] = {16898612629, 918, 759},
	["game"] = {16898613353, 710, 967},
	["home"] = {16898613509, 820, 147},
	["dot"] = {16898613044, 771, 355},
	["user"] = {16898613869, 661, 869},
	["users"] = {16898613869, 967, 98},
	["sliders"] = {16898613777, 820, 355},
	["palette"] = {16898613613, 453, 918},
	["eye"] = {16898613353, 771, 563},
	["target"] = {16898613869, 514, 771},
	["shield"] = {16898613777, 869, 0},
	["bolt"] = {16898613869, 918, 906},
	["star"] = {16898613777, 967, 147},
	["bell"] = {16898612819, 820, 257},
	["info"] = {16898613509, 612, 869},
	["alert"] = {16898612819, 918, 808},
	["checkcircle"] = {16898612819, 869, 955},
	["xcircle"] = {16898613044, 820, 306},
	["check"] = {16898612819, 710, 869},
	["close"] = {16898613869, 869, 906},
	["plus"] = {16898613699, 257, 918},
	["minus"] = {16898613613, 771, 196},
	["lock"] = {16898613509, 918, 857},
	["unlock"] = {16898613869, 771, 710},
	["search"] = {16898613699, 918, 857},
	["clock"] = {16898613044, 771, 661},
	["activity"] = {16898612629, 514, 771},
	["wifi"] = {16898613777, 918, 0},
	["chip"] = {16898613044, 196, 869},
	["globe"] = {16898613509, 771, 563},
	["keyboard"] = {16898613509, 453, 820},
	["cursor"] = {16898613613, 820, 661},
	["folder"] = {16898613353, 404, 967},
	["save"] = {16898613699, 918, 453},
	["download"] = {16898613044, 820, 906},
	["upload"] = {16898613869, 612, 869},
	["trash"] = {16898613869, 257, 918},
	["copy"] = {16898613044, 918, 612},
	["terminal"] = {16898613869, 820, 257},
	["code"] = {16898613044, 355, 869},
	["power"] = {16898613699, 820, 147},
	["flag"] = {16898613353, 98, 918},
	["move"] = {16898613613, 453, 820},
	["key"] = {16898613509, 869, 404},
	["link"] = {16898613509, 918, 453},
	["list"] = {16898613509, 869, 808},
	["camera"] = {16898612819, 967, 563},
	["chat"] = {16898613613, 355, 820},
	["play"] = {16898613699, 918, 257},
	["refresh"] = {16898613699, 404, 869},
	["layout"] = {16898613509, 453, 869},
	["chevron"] = {16898612819, 869, 808},
	["sword"] = {16898613777, 710, 967},
}
local IconAlias = {settings = "sliders", brush = "palette", sparkle = "star", heart = "star", fire = "bolt", success = "checkcircle", warn = "alert", error = "xcircle", fps = "activity", ping = "wifi", signal = "wifi", memory = "chip", cpu = "chip", map = "globe", music = "bell", wrench = "sliders", mouse = "cursor", crosshair = "target", ui = "layout"}
local function def(name, fn) IconDefs[name] = fn end
function Vexx:AddIcon(name, fn) IconDefs[name] = fn; Lucide[name] = nil end

def("dot", function(b) b.circle(.5, .5, .5) end)
def("home", function(b) b.line(.12, .5, .5, .14); b.line(.5, .14, .88, .5); b.rect(.22, .46, .56, .4, .06); b.fill(.43, .62, .14, .24, .03) end)
def("user", function(b) b.circle(.5, .32, .3); b.rect(.2, .6, .6, .28, .14) end)
def("users", function(b) b.circle(.36, .3, .26); b.rect(.1, .6, .52, .26, .12); b.circle(.72, .36, .22); b.rect(.62, .64, .28, .22, .1) end)
def("sliders", function(b)
	b.line(.12, .25, .88, .25); b.line(.12, .5, .88, .5); b.line(.12, .75, .88, .75)
	b.dot(.34, .25, .26); b.dot(.66, .5, .26); b.dot(.42, .75, .26)
end)
def("palette", function(b)
	b.circle(.5, .5, .78); b.dot(.34, .42, .12); b.dot(.5, .3, .12); b.dot(.67, .42, .12); b.dot(.6, .64, .14)
end)
def("eye", function(b) b.rect(.08, .28, .84, .44, .22); b.dot(.5, .5, .24) end)
def("target", function(b)
	b.circle(.5, .5, .6); b.circle(.5, .5, .26); b.dot(.5, .5, .08)
	b.line(.5, .05, .5, .2); b.line(.5, .8, .5, .95); b.line(.05, .5, .2, .5); b.line(.8, .5, .95, .5)
end)
def("shield", function(b)
	b.line(.5, .08, .84, .2); b.line(.84, .2, .84, .5); b.line(.84, .5, .5, .92)
	b.line(.5, .92, .16, .5); b.line(.16, .5, .16, .2); b.line(.16, .2, .5, .08)
end)
def("bolt", function(b)
	b.line(.6, .08, .25, .55); b.line(.25, .55, .5, .55); b.line(.5, .55, .4, .92)
	b.line(.4, .92, .78, .42); b.line(.78, .42, .52, .42); b.line(.52, .42, .6, .08)
end)
def("star", function(b)
	b.line(.5, .06, .58, .42); b.line(.58, .42, .94, .5); b.line(.94, .5, .58, .58); b.line(.58, .58, .5, .94)
	b.line(.5, .94, .42, .58); b.line(.42, .58, .06, .5); b.line(.06, .5, .42, .42); b.line(.42, .42, .5, .06)
end)
def("bell", function(b) b.rect(.22, .14, .56, .56, .28); b.line(.12, .74, .88, .74); b.dot(.5, .9, .14) end)
def("info", function(b) b.circle(.5, .5, .8); b.dot(.5, .3, .1); b.line(.5, .47, .5, .72) end)
def("alert", function(b) b.circle(.5, .5, .8); b.line(.5, .28, .5, .55); b.dot(.5, .72, .1) end)
def("checkcircle", function(b) b.circle(.5, .5, .8); b.line(.32, .52, .45, .65); b.line(.45, .65, .7, .36) end)
def("xcircle", function(b) b.circle(.5, .5, .8); b.line(.36, .36, .64, .64); b.line(.64, .36, .36, .64) end)
def("check", function(b) b.line(.16, .54, .4, .76); b.line(.4, .76, .86, .26) end)
def("close", function(b) b.line(.22, .22, .78, .78); b.line(.78, .22, .22, .78) end)
def("plus", function(b) b.line(.5, .18, .5, .82); b.line(.18, .5, .82, .5) end)
def("minus", function(b) b.line(.2, .5, .8, .5) end)
def("lock", function(b) b.rect(.2, .44, .6, .42, .08); b.rect(.32, .12, .36, .34, .18); b.dot(.5, .65, .1) end)
def("unlock", function(b) b.rect(.2, .44, .6, .42, .08); b.rect(.14, .12, .36, .34, .18); b.dot(.5, .65, .1) end)
def("search", function(b) b.circle(.44, .44, .5); b.line(.68, .68, .88, .88) end)
def("clock", function(b) b.circle(.5, .5, .8); b.line(.5, .28, .5, .5); b.line(.5, .5, .66, .6) end)
def("activity", function(b)
	b.line(.08, .5, .28, .5); b.line(.28, .5, .4, .2); b.line(.4, .2, .58, .8); b.line(.58, .8, .7, .5); b.line(.7, .5, .92, .5)
end)
def("wifi", function(b) b.fill(.12, .66, .12, .22, .03); b.fill(.32, .5, .12, .38, .03); b.fill(.52, .34, .12, .54, .03); b.fill(.72, .16, .12, .72, .03) end)
def("chip", function(b)
	b.rect(.26, .26, .48, .48, .06)
	b.line(.4, .08, .4, .22); b.line(.6, .08, .6, .22); b.line(.4, .78, .4, .92); b.line(.6, .78, .6, .92)
	b.line(.08, .4, .22, .4); b.line(.08, .6, .22, .6); b.line(.78, .4, .92, .4); b.line(.78, .6, .92, .6)
end)
def("globe", function(b) b.circle(.5, .5, .8); b.rect(.32, .1, .36, .8, .18); b.line(.1, .5, .9, .5) end)
def("game", function(b)
	b.rect(.06, .3, .88, .44, .2); b.line(.28, .42, .28, .62); b.line(.18, .52, .38, .52); b.dot(.64, .46, .1); b.dot(.76, .58, .1)
end)
def("keyboard", function(b)
	b.rect(.06, .26, .88, .5, .1); b.dot(.24, .42, .08); b.dot(.41, .42, .08); b.dot(.58, .42, .08); b.dot(.76, .42, .08); b.line(.3, .62, .7, .62)
end)
def("cursor", function(b) b.rect(.28, .08, .44, .84, .22); b.line(.5, .08, .5, .4); b.line(.28, .4, .72, .4) end)
def("folder", function(b) b.fill(.1, .16, .32, .14, .04); b.rect(.1, .28, .8, .56, .08) end)
def("save", function(b) b.rect(.14, .14, .72, .72, .1); b.rect(.3, .14, .4, .24, .03); b.rect(.3, .56, .4, .3, .03) end)
def("download", function(b) b.line(.5, .12, .5, .62); b.line(.3, .44, .5, .64); b.line(.7, .44, .5, .64); b.line(.14, .86, .86, .86) end)
def("upload", function(b) b.line(.5, .64, .5, .14); b.line(.3, .32, .5, .12); b.line(.7, .32, .5, .12); b.line(.14, .86, .86, .86) end)
def("trash", function(b)
	b.line(.14, .26, .86, .26); b.rect(.4, .1, .2, .12, .03); b.rect(.24, .3, .52, .58, .06); b.line(.42, .44, .42, .74); b.line(.58, .44, .58, .74)
end)
def("copy", function(b) b.rect(.34, .34, .54, .54, .08); b.line(.12, .66, .12, .12); b.line(.12, .12, .66, .12); b.line(.66, .12, .66, .3) end)
def("terminal", function(b) b.rect(.08, .16, .84, .68, .1); b.line(.24, .38, .38, .5); b.line(.38, .5, .24, .62); b.line(.46, .64, .68, .64) end)
def("code", function(b) b.line(.34, .3, .14, .5); b.line(.14, .5, .34, .7); b.line(.66, .3, .86, .5); b.line(.86, .5, .66, .7); b.line(.56, .22, .44, .78) end)
def("power", function(b) b.circle(.5, .56, .64); b.line(.5, .08, .5, .46) end)
def("flag", function(b) b.line(.22, .1, .22, .92); b.fill(.26, .14, .52, .34, .04) end)
def("move", function(b)
	b.line(.5, .1, .5, .9); b.line(.1, .5, .9, .5)
	b.line(.5, .1, .38, .22); b.line(.5, .1, .62, .22); b.line(.5, .9, .38, .78); b.line(.5, .9, .62, .78)
	b.line(.1, .5, .22, .38); b.line(.1, .5, .22, .62); b.line(.9, .5, .78, .38); b.line(.9, .5, .78, .62)
end)
def("key", function(b) b.circle(.3, .5, .36); b.line(.46, .5, .9, .5); b.line(.74, .5, .74, .66); b.line(.86, .5, .86, .64) end)
def("link", function(b) b.rect(.06, .36, .5, .28, .14); b.rect(.44, .36, .5, .28, .14) end)
def("chart", function(b) b.fill(.16, .5, .16, .38, .03); b.fill(.42, .28, .16, .6, .03); b.fill(.68, .14, .16, .74, .03) end)
def("list", function(b)
	b.dot(.16, .26, .1); b.line(.34, .26, .88, .26); b.dot(.16, .5, .1); b.line(.34, .5, .88, .5); b.dot(.16, .74, .1); b.line(.34, .74, .88, .74)
end)
def("camera", function(b) b.rect(.08, .28, .84, .56, .1); b.circle(.5, .56, .3); b.fill(.34, .16, .2, .1, .03) end)
def("chat", function(b) b.rect(.08, .14, .84, .6, .14); b.line(.28, .72, .24, .9); b.line(.24, .9, .46, .74) end)
def("play", function(b) b.fill(.34, .24, .1, .52, .02); b.fill(.46, .32, .1, .36, .02); b.fill(.58, .4, .1, .2, .02); b.fill(.7, .46, .08, .08, .02) end)
def("refresh", function(b) b.circle(.5, .5, .64); b.line(.74, .18, .76, .38); b.line(.76, .38, .56, .38) end)
def("layout", function(b) b.rect(.1, .14, .8, .72, .08); b.line(.1, .36, .9, .36); b.line(.36, .36, .36, .86) end)
def("chevron", function(b) b.line(.2, .5, .5, .22); b.line(.5, .22, .8, .5); b.line(.2, .8, .5, .52); b.line(.5, .52, .8, .8) end)
def("sword", function(b) b.line(.18, .82, .84, .16); b.line(.3, .5, .5, .7); b.dot(.14, .86, .1) end)

local function ApplyIcon(rec)
	local c = typeof(rec.role) == "Color3" and rec.role or Vexx.Theme[rec.role] or Vexx.Theme.Text
	if rec.img then rec.img.ImageColor3 = c; return end
	for _, part in ipairs(rec.parts) do
		if part[2] == "stroke" then part[1].Color = c else part[1].BackgroundColor3 = c end
	end
end
Vexx:OnTheme(function()
	for inst, rec in pairs(IconReg) do
		if not inst.Parent then IconReg[inst] = nil else ApplyIcon(rec) end
	end
end)

local function HasIcon(icon)
	return icon ~= nil and (IsAsset(icon) or IconDefs[IconAlias[icon] or icon] ~= nil)
end
-- Devuelve un handle {Instance, SetRole(role)}; role = clave del tema ("Text", "SubText", "Accent"...) o Color3
local function MakeIcon(parent, icon, size, props, role)
	props = props or {}
	role = role or "SubText"
	local anchor = props.AnchorPoint or Vector2.new(.5, .5)
	local pos = props.Position or UDim2.fromScale(.5, .5)
	local z = props.ZIndex or 1
	if IsAsset(icon) then
		local img = New("ImageLabel", {Parent = parent, BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = anchor, Position = pos, Size = UDim2.fromOffset(size, size), Image = icon, ZIndex = z})
		local rec = {parts = {}, role = role, img = img}
		IconReg[img] = rec
		ApplyIcon(rec)
		return {Instance = img, SetRole = function(_, r) rec.role = r; ApplyIcon(rec) end}
	end
	local key = IconAlias[icon] or icon
	local sprite = Lucide[key]
	if sprite then
		local s = math.floor(size * 1.15 + .5)
		s += s % 2 -- tamaño par: centrado sin medios píxeles
		local img = New("ImageLabel", {Parent = parent, BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = anchor, Position = pos, Size = UDim2.fromOffset(s, s), Image = "rbxassetid://" .. sprite[1], ImageRectSize = Vector2.new(48, 48), ImageRectOffset = Vector2.new(sprite[2], sprite[3]), ZIndex = z})
		local rec = {parts = {}, role = role, img = img}
		IconReg[img] = rec
		ApplyIcon(rec)
		return {Instance = img, SetRole = function(_, r) rec.role = r; ApplyIcon(rec) end}
	end
	local build = IconDefs[key]
	if not build then return nil end
	local holder = Frame({Parent = parent, AnchorPoint = anchor, Position = pos, Size = UDim2.fromOffset(size, size), ZIndex = z})
	local rec = {parts = {}, role = role}
	local sw = math.max(1.5, size / 10)
	local B = {}
	local function add(inst, kind) table.insert(rec.parts, {inst, kind}) end
	function B.line(x1, y1, x2, y2)
		local dx, dy = (x2 - x1) * size, (y2 - y1) * size
		if x1 == x2 or y1 == y2 then
			local t = math.floor(sw + .5)
			local w, h = math.floor(math.abs(dx) + t + .5), math.floor(math.abs(dy) + t + .5)
			local r = Frame({Parent = holder, Position = UDim2.fromOffset(math.floor(math.min(x1, x2) * size - t / 2 + .5), math.floor(math.min(y1, y2) * size - t / 2 + .5)), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 0, ZIndex = z})
			New("UICorner", {Parent = r, CornerRadius = UDim.new(1, 0)})
			add(r, "fill")
			return
		end
		local f = Frame({Parent = holder, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset((x1 + x2) / 2 * size, (y1 + y2) / 2 * size), Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + sw * .6, sw), Rotation = math.deg(math.atan2(dy, dx)), BackgroundTransparency = 0, ZIndex = z})
		New("UICorner", {Parent = f, CornerRadius = UDim.new(1, 0)})
		add(f, "fill")
	end
	function B.fill(x, y, w, h, r)
		local f = Frame({Parent = holder, Position = UDim2.fromOffset(x * size, y * size), Size = UDim2.fromOffset(w * size, h * size), BackgroundTransparency = 0, ZIndex = z})
		New("UICorner", {Parent = f, CornerRadius = UDim.new(0, (r or .05) * size)})
		add(f, "fill")
	end
	function B.rect(x, y, w, h, r)
		local f = Frame({Parent = holder, Position = UDim2.fromOffset(x * size, y * size), Size = UDim2.fromOffset(w * size, h * size), ZIndex = z})
		New("UICorner", {Parent = f, CornerRadius = UDim.new(0, (r or .06) * size)})
		add(New("UIStroke", {Parent = f, Thickness = sw, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}), "stroke")
	end
	function B.circle(cx, cy, d) B.rect(cx - d / 2, cy - d / 2, d, d, d / 2) end
	function B.dot(cx, cy, d) B.fill(cx - d / 2, cy - d / 2, d, d, d / 2) end
	build(B)
	IconReg[holder] = rec
	ApplyIcon(rec)
	return {Instance = holder, SetRole = function(_, r) rec.role = r; ApplyIcon(rec) end}
end

local DayNames = {"Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado"}
local MonthNames = {"enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"}
local function DateText()
	local t = os.date("*t")
	return string.format("%s, %d de %s de %d", DayNames[t.wday], t.day, MonthNames[t.month], t.year)
end
local function Greeting()
	local h = tonumber(os.date("%H"))
	if h < 6 then return "Buenas noches" elseif h < 12 then return "Buenos días" elseif h < 20 then return "Buenas tardes" end
	return "Buenas noches"
end

--// ================================ GUI BASE ================================
local function GuiParent()
	local ok, ui = pcall(function() return gethui and gethui() end)
	if ok and ui then return ui end
	if pcall(function() return CoreGui.Name end) then return CoreGui end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local Gui = New("ScreenGui", {
	Name = (HttpService:GenerateGUID(false):gsub("-", "")), ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 10000, AutoLocalize = false,
})
pcall(function() if syn and syn.protect_gui then syn.protect_gui(Gui) end end)
Gui.Parent = GuiParent()
Vexx.Gui = Gui

local Overlay = Frame({Parent = Gui, Size = UDim2.fromScale(1, 1), ZIndex = 50, Visible = false})
local NotifHolder = Frame({Parent = Gui, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -20), Size = UDim2.new(0, 300, 1, -40), ZIndex = 100})
New("UIListLayout", {Parent = NotifHolder, Padding = UDim.new(0, 8), SortOrder = LO, VerticalAlignment = Enum.VerticalAlignment.Bottom})

-- Watermark
local WM = Box("Surface", {Parent = Gui, Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 5, Visible = false})
Corner(WM, 6); Stroke(WM, "Stroke"); Pad(WM, 10, 0, 10, 0)
local WMText = Label({Parent = WM, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "", TextSize = 12, Font = FontMed})
Vexx.WatermarkTitle = "Vexx"

-- Tooltip
local Tip = Box("Elevated", {Parent = Gui, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Visible = false, ZIndex = 200})
Corner(Tip, 5); Stroke(Tip, "Stroke"); Pad(Tip, 8, 5, 8, 5)
local TipText = Label({Parent = Tip, Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Text = "", TextSize = 12, ZIndex = 201})
local tipToken = 0
function Vexx:Tooltip(inst, text)
	if not text or text == "" then return end
	inst.MouseEnter:Connect(function()
		tipToken += 1
		local t = tipToken
		task.delay(.45, function()
			if t == tipToken then TipText.Text = text; Tip.Visible = true end
		end)
	end)
	inst.MouseLeave:Connect(function() tipToken += 1; Tip.Visible = false end)
end

local fpsAcc, fpsN, lastStat = 0, 0, os.clock()
Vexx:Connect(RunService.RenderStepped, function(dt)
	fpsAcc += dt; fpsN += 1
	if Tip.Visible then
		local m, s = UserInputService:GetMouseLocation(), Gui.AbsoluteSize
		Tip.Position = UDim2.fromOffset(math.min(m.X + 14, s.X - Tip.AbsoluteSize.X - 8), math.min(m.Y + 18, s.Y - Tip.AbsoluteSize.Y - 8))
	end
	if os.clock() - lastStat >= .5 then
		Vexx.FPS = math.floor(fpsN / fpsAcc + .5)
		fpsAcc, fpsN, lastStat = 0, 0, os.clock()
		pcall(function() Vexx.Ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
		WMText.Text = string.format("%s    %d fps    %d ms    %s", Vexx.WatermarkTitle, Vexx.FPS, Vexx.Ping, os.date("%H:%M"))
		for _, fn in ipairs(StatFns) do pcall(fn) end
	end
end)
function Vexx:SetWatermark(b, title) WM.Visible = b and true or false; if title then self.WatermarkTitle = title end end

local lastSec = 0
Vexx:Connect(RunService.RenderStepped, function()
	local t = os.time()
	if t ~= lastSec then
		lastSec = t
		for _, fn in ipairs(ClockFns) do pcall(fn) end
	end
end)

--// ================================ BLUR / TRANSPARENCIA / ESCALA ================================
local Blur
function Vexx:_updateBlur()
	local want = self.BlurEnabled and self.Window and self.Window.Root.Visible
	if want and not Blur then
		Blur = Instance.new("BlurEffect")
		Blur.Name = (HttpService:GenerateGUID(false):gsub("-", ""))
		Blur.Size = 0
		Blur.Parent = Lighting
	end
	if Blur then Tween(Blur, .25, {Size = want and 14 or 0}) end
end
function Vexx:SetBlur(b) self.BlurEnabled = b and true or false; self:_updateBlur() end
function Vexx:SetTransparency(v) self.Transparency = v; if self.Window then self.Window.Main.BackgroundTransparency = v end end
function Vexx:SetScale(v) self.ScaleValue = v; if self.Window then self.Window.Scale.Scale = v end end

--// ================================ POPUPS ================================
function Vexx:ClosePopup()
	local p = self._popup
	if not p then return end
	self._popup = nil
	Overlay.Visible = false
	p.Catcher:Destroy(); p.Frame:Destroy()
	if p.OnClose then pcall(p.OnClose) end
end
function Vexx:OpenPopup(anchor, width, height, onClose)
	self:ClosePopup()
	Overlay.Visible = true
	local catcher = New("TextButton", {Parent = Overlay, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 1})
	local screen = Gui.AbsoluteSize
	local ap, as = anchor.AbsolutePosition - Gui.AbsolutePosition, anchor.AbsoluteSize
	local x = math.clamp(ap.X + as.X - width, 8, math.max(screen.X - width - 8, 8))
	local y = ap.Y + as.Y + 4
	if y + height > screen.Y - 8 then y = ap.Y - height - 4 end
	y = math.max(y, 8)
	local frame = Box("Surface", {Parent = Overlay, Position = UDim2.fromOffset(x, y + 4), Size = UDim2.fromOffset(width, height), ZIndex = 2, ClipsDescendants = true})
	Corner(frame, 8); Stroke(frame, "Stroke")
	Tween(frame, .12, {Position = UDim2.fromOffset(x, y)})
	catcher.MouseButton1Click:Connect(function() self:ClosePopup() end)
	catcher.MouseButton2Click:Connect(function() self:ClosePopup() end)
	self._popup = {Catcher = catcher, Frame = frame, OnClose = onClose}
	return frame
end

--// ================================ NOTIFICACIONES ================================
local notifN = 0
function Vexx:Notify(cfg)
	if type(cfg) == "string" then cfg = {Content = cfg} end
	cfg = cfg or {}
	local color = ({info = self.Theme.Accent, success = self.Theme.Success, warn = self.Theme.Warning, error = self.Theme.Danger})[cfg.Type or "info"] or self.Theme.Accent
	local dur = cfg.Duration or 4
	notifN += 1
	local wrap = Frame({Parent = NotifHolder, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = notifN})
	local toast = New("TextButton", {Parent = wrap, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.fromOffset(320, 0), Text = "", AutoButtonColor = false, BorderSizePixel = 0, ClipsDescendants = true})
	Vexx:Bind(toast, {BackgroundColor3 = "Surface"})
	Corner(toast, 8); Stroke(toast, "Stroke")
	Frame({Parent = toast, Size = UDim2.new(0, 3, 1, 0), BackgroundTransparency = 0, BackgroundColor3 = color})
	local content = Frame({Parent = toast, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y})
	local nIcon = Frame({Parent = toast, Position = UDim2.fromOffset(16, 12), Size = UDim2.fromOffset(26, 26)})
	Corner(nIcon, 13)
	MakeIcon(nIcon, cfg.Icon or ({info = "info", success = "checkcircle", warn = "alert", error = "xcircle"})[cfg.Type or "info"] or "info", 14, nil, color)
	Pad(content, 52, 12, 14, 14)
	New("UIListLayout", {Parent = content, Padding = UDim.new(0, 3), SortOrder = LO})
	if cfg.Title then
		Label({Parent = content, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = cfg.Title, Font = FontBold, TextWrapped = true, LayoutOrder = 1})
	end
	if cfg.Content then
		Label({Parent = content, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = cfg.Content, TextSize = 12, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2}, "SubText")
	end
	local bar = Frame({Parent = toast, Position = UDim2.new(0, 0, 1, -2), Size = UDim2.new(1, 0, 0, 2), BackgroundTransparency = .5, BackgroundColor3 = color})
	Tween(toast, .3, {Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Quint)
	Tween(bar, dur, {Size = UDim2.new(0, 0, 0, 2)}, Enum.EasingStyle.Linear)
	local dead = false
	local function dismiss()
		if dead then return end
		dead = true
		Tween(toast, .22, {Position = UDim2.fromOffset(320, 0)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		task.delay(.25, function() wrap:Destroy() end)
	end
	toast.MouseButton1Click:Connect(dismiss)
	task.delay(dur, dismiss)
end

--// ================================ COMANDOS ================================
function Vexx:AddCommand(category, title, run, owner)
	local c = {Category = category or "General", Title = title, Run = run, Owner = owner}
	table.insert(self.Commands, c)
	return c
end
function Vexx:_removeCommands(owner)
	for i = #self.Commands, 1, -1 do if self.Commands[i].Owner == owner then table.remove(self.Commands, i) end end
end

--// ================================ ELEMENTOS ================================
local Element = {}
Element.__index = Element
function Element:OnChanged(fn) table.insert(self._cb, fn); return self end
function Element:_fire(...)
	if self.Config.Callback then task.spawn(self.Config.Callback, ...) end
	for _, fn in ipairs(self._cb) do task.spawn(fn, ...) end
end
function Element:SetTitle(t) if self.TitleLabel then self.TitleLabel.Text = t; self.TitleLabel.Visible = t ~= "" end end
function Element:SetDesc(t)
	if self.DescLabel then self.DescLabel.Text = t or ""; self.DescLabel.Visible = (t ~= nil and t ~= "") end
end
function Element:SetVisible(b) (self.Control or self.Row).Visible = b end
function Element:SetEnabled(b) self.Enabled = b; if self.Lock then self.Lock.Visible = not b end end
function Element:Track(conn) table.insert(self._conns, conn); return conn end
function Element:Destroy()
	Vexx:_removeCommands(self)
	if self.Id then Vexx.Options[self.Id] = nil; Vexx.Flags[self.Id] = nil end
	for _, c in ipairs(self._conns) do pcall(function() c:Disconnect() end) end
	if self._cleanup then pcall(self._cleanup) end
	(self.Control or self.Row):Destroy()
end

local function MakeElement(kind, id, cfg)
	local o = setmetatable({Kind = kind, Id = id, Config = cfg, _cb = {}, _conns = {}, Enabled = true, NoSave = cfg.NoSave}, Element)
	if id then Vexx.Options[id] = o end
	return o
end
local function SetFlag(o, v) o.Value = v; if o.Id then Vexx.Flags[o.Id] = v end end

local BuildKeybind, BuildColorPicker
local Container = {}
Container.__index = Container
function Container:_next() self._n = (self._n or 0) + 1; return self._n end

local function MakeRow(container, o, opts)
	opts = opts or {}
	local cfg = o.Config
	local props = {Parent = container.Frame, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = container:_next(), BackgroundTransparency = 0}
	if opts.Clickable then props.Text = ""; props.AutoButtonColor = false end
	local row = New(opts.Clickable and "TextButton" or "Frame", props)
	Vexx:Bind(row, {BackgroundColor3 = "Surface"})
	Corner(row, 6)
	local rowStroke = Stroke(row, "Stroke")
	rowStroke.Transparency = .35

	local stack = Frame({Parent = row, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y})
	New("UIListLayout", {Parent = stack, SortOrder = LO})
	local body = Frame({Parent = stack, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1})
	Pad(body, 14, 7, 14, opts.Tight and 2 or 7)
	New("UISizeConstraint", {Parent = body, MinSize = Vector2.new(0, opts.Tight and 32 or 40)})
	New("UIListLayout", {Parent = body, FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = LO, Padding = UDim.new(0, 10)})

	local w = opts.ControlWidth
	local iconW = 0
	if HasIcon(cfg.Icon) then
		iconW = 38
		local tile = Frame({Parent = body, Size = UDim2.fromOffset(28, 28), LayoutOrder = 0})
		Corner(tile, 7)
		o.IconHandle = MakeIcon(tile, cfg.Icon, 16, nil, "SubText")
	end
	local text = Frame({Parent = body, Size = UDim2.new(1, -((w and (w + 10) or 0) + iconW), 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1})
	o.TextFrame, o._extra = text, 0
	o._reserve = function(px)
		o._extra += px
		text.Size = UDim2.new(1, -((w and (w + 10) or 0) + iconW + o._extra), 0, 0)
	end
	New("UIListLayout", {Parent = text, Padding = UDim.new(0, 2), SortOrder = LO})
	o.TitleLabel = Label({Parent = text, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = cfg.Title or "", TextWrapped = true, Font = FontMed, TextSize = 13, LayoutOrder = 1})
	local desc = cfg.Description or cfg.Content
	o.DescLabel = Label({Parent = text, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = desc or "", Visible = desc ~= nil and desc ~= "", TextSize = 12, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2}, "SubText")
	if not cfg.Title or cfg.Title == "" then o.TitleLabel.Visible = false end

	o.Lock = Box("Background", {Parent = row, Size = UDim2.fromScale(1, 1), BackgroundTransparency = .4, Active = true, Visible = false, ZIndex = 5})
	Corner(o.Lock, 6)
	if opts.Clickable then
		row.MouseEnter:Connect(function() if o.Enabled then Tween(row, .1, {BackgroundColor3 = Vexx.Theme.Hover}) end end)
		row.MouseLeave:Connect(function() Tween(row, .1, {BackgroundColor3 = Vexx.Theme.Surface}) end)
	end
	Vexx:Tooltip(row, cfg.Tooltip)
	if container.Grouped then
		rowStroke.Enabled = false
		if container._n > 1 then
			Box("Stroke", {Parent = stack, Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = .35, LayoutOrder = 0})
		end
	end
	o.Row, o.Body, o.Stack, o.RowStroke = row, body, stack, rowStroke
	return row
end

-- Divider / Paragraph / Label
function Container:AddDivider()
	local d = Box("Stroke", {Parent = self.Frame, Size = UDim2.new(1, 0, 0, 1), LayoutOrder = self:_next()})
	return {Destroy = function() d:Destroy() end, SetVisible = function(_, b) d.Visible = b end}
end
function Container:AddParagraph(cfg)
	local o = MakeElement("Paragraph", nil, cfg or {})
	MakeRow(self, o)
	return o
end
function Container:AddLabel(text) return self:AddParagraph({Title = text}) end

-- Section colapsable
function Container:AddSection(title, opts)
	opts = opts or {}
	local sec = setmetatable({_n = 0, TabTitle = self.TabTitle}, Container)
	local holder = Frame({Parent = self.Frame, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = self:_next()})
	New("UIListLayout", {Parent = holder, Padding = UDim.new(0, 6), SortOrder = LO})
	local header = New("TextButton", {Parent = holder, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = 0, BorderSizePixel = 0})
	local lx = 2
	if HasIcon(opts.Icon) then MakeIcon(header, opts.Icon, 13, {Position = UDim2.fromOffset(9, 11)}, "SubText"); lx = 22 end
	Label({Parent = header, Size = UDim2.new(1, -(lx + 22), 1, 0), Position = UDim2.fromOffset(lx, 0), Text = title, Font = FontBold, TextSize = 12}, "SubText")
	local chev = Label({Parent = header, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -2, .5, 0), Size = UDim2.fromOffset(16, 16), Text = "›", TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, Rotation = 90}, "SubText")
	local content = Frame({Parent = holder, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1})
	New("UIListLayout", {Parent = content, Padding = UDim.new(0, 6), SortOrder = LO})
	sec.Frame, sec.Holder = content, holder
	sec.Grouped = true
	content:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 0)
	Corner(content, 6)
	Stroke(content, "Stroke")
	function sec:SetCollapsed(b)
		content.Visible = not b
		Tween(chev, .15, {Rotation = b and 0 or 90})
	end
	header.MouseButton1Click:Connect(function() sec:SetCollapsed(content.Visible) end)
	if opts.Collapsed then sec:SetCollapsed(true) end
	function sec:Destroy() holder:Destroy() end
	return sec
end

-- Button
function Container:AddButton(cfg)
	cfg = cfg or {}
	local o = MakeElement("Button", nil, cfg)
	local bw = cfg.ButtonWidth or 84
	MakeRow(self, o, {Clickable = true, ControlWidth = bw})
	local pill = Box("Elevated", {Parent = o.Body, Size = UDim2.fromOffset(bw, 26), LayoutOrder = 2})
	Corner(pill, 6)
	local ps = Stroke(pill, "Stroke")
	local pl = Label({Parent = pill, Size = UDim2.fromScale(1, 1), Text = cfg.ButtonText or "Ejecutar", TextXAlignment = Enum.TextXAlignment.Center, Font = FontMed, TextSize = 12})
	o.Row.MouseEnter:Connect(function() if o.Enabled then ps.Color = Vexx.Theme.Accent end end)
	o.Row.MouseLeave:Connect(function() Tween(pill, .1, {BackgroundColor3 = Vexx.Theme.Elevated}); Tween(pl, .1, {TextColor3 = Vexx.Theme.Text}); ps.Color = Vexx.Theme.Stroke end)
	function o:SetButtonText(t) pl.Text = t end
	function o:Fire()
		if not self.Enabled then return end
		Tween(pill, .06, {Size = UDim2.fromOffset(bw - 4, 24)})
		task.delay(.06, function() Tween(pill, .1, {Size = UDim2.fromOffset(bw, 26)}) end)
		self:_fire()
	end
	o.Row.MouseButton1Click:Connect(function() o:Fire() end)
	Vexx:AddCommand(self.TabTitle, cfg.Title or "Botón", function() o:Fire() end, o)
	return o
end

-- Toggle
function Container:AddToggle(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Toggle", id, cfg)
	SetFlag(o, cfg.Default == true)
	MakeRow(self, o, {Clickable = true, ControlWidth = 40})
	local track = Box("Elevated", {Parent = o.Body, Size = UDim2.fromOffset(36, 20), LayoutOrder = 20})
	Corner(track, 10)
	local tstroke = Stroke(track, "Stroke")
	local knob = Frame({Parent = track, Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(3, 3), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1)})
	New("UICorner", {Parent = knob, CornerRadius = UDim.new(1, 0)})
	local function render(anim)
		local on = o.Value
		local g1 = {BackgroundColor3 = on and Vexx.Theme.Accent or Vexx.Theme.Elevated}
		local g2 = {Position = UDim2.fromOffset(on and 19 or 3, 3), BackgroundColor3 = on and Vexx.Theme.OnAccent or Vexx.Theme.SubText}
		tstroke.Color = on and Vexx.Theme.Accent or Vexx.Theme.Stroke
		if o.IconHandle then o.IconHandle:SetRole(on and "Accent" or "SubText") end
		if anim then Tween(track, .15, g1); Tween(knob, .18, g2, Enum.EasingStyle.Quint)
		else for k, v in pairs(g1) do track[k] = v end for k, v in pairs(g2) do knob[k] = v end end
	end
	Vexx:OnTheme(function() render(false) end)
	function o:SetValue(v, silent)
		SetFlag(self, v and true or false)
		render(true)
		if not silent then self:_fire(self.Value) end
		if Vexx._toggleChanged then Vexx:_toggleChanged() end
	end
	o.Row.MouseButton1Click:Connect(function() if o.Enabled then o:SetValue(not o.Value) end end)
	o._save = function() return o.Value end
	o._load = function(d) if type(d) == "boolean" then o:SetValue(d) end end
	-- Addons dentro de la misma fila: toggle:AddKeybind / toggle:AddColorPicker
	local addonN = 0
	local function attach(kind, aid, acfg, w)
		addonN += 1
		local ao = MakeElement(kind, aid, acfg)
		ao.Addon, ao.Row = true, o.Row
		if kind == "Keybind" then ao.Target = o end
		o._reserve(w + 10)
		return ao, 2 + addonN
	end
	function o:AddKeybind(kid, kcfg)
		kid, kcfg = Args(kid, kcfg)
		local ao, ord = attach("Keybind", kid, kcfg, 52)
		return BuildKeybind(ao, kcfg, o.Body, 52, ord)
	end
	function o:AddColorPicker(cid, ccfg)
		cid, ccfg = Args(cid, ccfg)
		local ao, ord = attach("ColorPicker", cid, ccfg, 30)
		return BuildColorPicker(ao, ccfg, o.Body, ord, 30, 20)
	end
	Vexx:AddCommand(self.TabTitle, "Alternar: " .. (cfg.Title or id or "?"), function() o:SetValue(not o.Value) end, o)
	return o
end

-- Slider
function Container:AddSlider(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Slider", id, cfg)
	local min, max = cfg.Min or 0, cfg.Max or 100
	local step = cfg.Step or (cfg.Rounding and 10 ^ -cfg.Rounding) or 1
	local dec = #(string.format("%.10g", step):match("%.(%d+)") or "")
	local suffix = cfg.Suffix or ""
	local function snap(v)
		v = math.clamp(v, min, max)
		v = min + math.floor((v - min) / step + .5) * step
		return tonumber(string.format("%." .. dec .. "f", math.clamp(v, min, max)))
	end
	SetFlag(o, snap(cfg.Default or min))
	MakeRow(self, o, {ControlWidth = 64, Tight = true})
	local box = New("TextBox", {Parent = o.Body, Size = UDim2.fromOffset(64, 22), LayoutOrder = 2, Text = "", ClearTextOnFocus = false, Font = Font, TextSize = 12, BorderSizePixel = 0, BackgroundTransparency = 0})
	Vexx:Bind(box, {BackgroundColor3 = "Elevated", TextColor3 = "Text"})
	Corner(box, 5)
	local holder = Frame({Parent = o.Stack, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = 2})
	Pad(holder, 14, 0, 14, 0)
	local track = Box("Elevated", {Parent = holder, AnchorPoint = Vector2.new(0, .5), Position = UDim2.fromScale(0, .5), Size = UDim2.new(1, 0, 0, 4)})
	Corner(track, 2)
	local fill = Box("Accent", {Parent = track, Size = UDim2.fromScale(0, 1)}); Corner(fill, 2)
	local knob = Box("Text", {Parent = track, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(0, .5), Size = UDim2.fromOffset(10, 10), ZIndex = 2}); Corner(knob, 5)
	local function render()
		local a = (o.Value - min) / math.max(max - min, 1e-9)
		fill.Size = UDim2.fromScale(a, 1); knob.Position = UDim2.fromScale(a, .5)
		box.Text = tostring(o.Value) .. suffix
	end
	function o:SetValue(v, silent)
		v = snap(tonumber(v) or min)
		if v == self.Value then render(); return end
		SetFlag(self, v); render()
		if not silent then self:_fire(v) end
	end
	local stop = Draggable(holder, function(m)
		if not o.Enabled then return end
		local a = math.clamp((m.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		o:SetValue(min + (max - min) * a)
	end)
	holder.MouseEnter:Connect(function() Tween(knob, .1, {Size = UDim2.fromOffset(13, 13)}) end)
	holder.MouseLeave:Connect(function() Tween(knob, .1, {Size = UDim2.fromOffset(10, 10)}) end)
	box.FocusLost:Connect(function()
		local n = tonumber(box.Text:match("-?%d+%.?%d*"))
		if n then o:SetValue(n) end
		render()
	end)
	o._cleanup = stop
	o._save = function() return o.Value end
	o._load = function(d) if type(d) == "number" then o:SetValue(d) end end
	render()
	return o
end

-- Dropdown
function Container:AddDropdown(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Dropdown", id, cfg)
	o.Values, o.Multi = cfg.Values or {}, cfg.Multi == true
	local W = cfg.Width or 150
	local function normalize(v)
		if not o.Multi then return v end
		local m = {}
		if type(v) == "table" then for k, x in pairs(v) do if type(k) == "number" then m[x] = true elseif x then m[k] = true end end end
		return m
	end
	local def = cfg.Default
	if not o.Multi and type(def) == "number" then def = o.Values[def] end
	SetFlag(o, normalize(def))
	MakeRow(self, o, {ControlWidth = W})
	local btn = New("TextButton", {Parent = o.Body, Size = UDim2.fromOffset(W, 26), LayoutOrder = 2, Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = 0})
	Vexx:Bind(btn, {BackgroundColor3 = "Elevated"}); Corner(btn, 6); Stroke(btn, "Stroke")
	local vl = Label({Parent = btn, Size = UDim2.new(1, -28, 1, 0), Position = UDim2.fromOffset(10, 0), Text = "", TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd})
	Label({Parent = btn, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -6, .5, 0), Size = UDim2.fromOffset(16, 16), Text = "›", TextSize = 16, Rotation = 90, TextXAlignment = Enum.TextXAlignment.Center}, "SubText")
	local function display()
		if o.Multi then
			local names = {}
			for _, v in ipairs(o.Values) do if o.Value[v] then table.insert(names, tostring(v)) end end
			vl.Text = #names > 0 and table.concat(names, ", ") or "Ninguno"
		else vl.Text = o.Value ~= nil and tostring(o.Value) or "Ninguno" end
	end
	function o:SetValue(v, silent)
		if not self.Multi and type(v) == "number" then v = self.Values[v] end
		SetFlag(self, normalize(v)); display()
		if not silent then self:_fire(self.Value) end
	end
	function o:SetValues(list)
		self.Values = list
		if not self.Multi then
			if self.Value ~= nil and not table.find(list, self.Value) then SetFlag(self, nil) end
		else
			for k in pairs(self.Value) do if not table.find(list, k) then self.Value[k] = nil end end
		end
		display()
	end
	local function isSel(v) if o.Multi then return o.Value[v] == true end return o.Value == v end
	btn.MouseButton1Click:Connect(function()
		if not o.Enabled then return end
		local searchable = cfg.Searchable ~= false and #o.Values > 8
		local itemH = 28
		local listH = math.min(#o.Values * itemH + 8, 224)
		local top = searchable and 38 or 0
		local popup = Vexx:OpenPopup(btn, math.max(W, 170), listH + top + (#o.Values == 0 and 20 or 0))
		local scroll = New("ScrollingFrame", {Parent = popup, Position = UDim2.fromOffset(0, top), Size = UDim2.new(1, 0, 0, listH), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new()})
		Vexx:Bind(scroll, {ScrollBarImageColor3 = "Stroke"})
		Pad(scroll, 4)
		New("UIListLayout", {Parent = scroll, SortOrder = LO})
		local items = {}
		local function refresh()
			for v, it in pairs(items) do
				local s = isSel(v)
				it.Dot.Visible = s
				it.Button.BackgroundTransparency = s and 0 or 1
				it.Label.TextColor3 = s and Vexx.Theme.Text or Vexx.Theme.SubText
			end
		end
		local function build(filter)
			for _, it in pairs(items) do it.Button:Destroy() end
			items = {}
			local n = 0
			for _, v in ipairs(o.Values) do
				if not filter or filter == "" or string.find(string.lower(tostring(v)), filter, 1, true) then
					n += 1
					local b = New("TextButton", {Parent = scroll, Size = UDim2.new(1, 0, 0, itemH - 2), BackgroundColor3 = Vexx.Theme.Hover, BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = n})
					Corner(b, 5)
					local l = Label({Parent = b, Size = UDim2.new(1, -28, 1, 0), Position = UDim2.fromOffset(10, 0), Text = tostring(v), TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd})
					local dot = Box("Accent", {Parent = b, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -10, .5, 0), Size = UDim2.fromOffset(6, 6)})
					Corner(dot, 3)
					items[v] = {Button = b, Label = l, Dot = dot}
					b.MouseEnter:Connect(function() if not isSel(v) then Tween(b, .08, {BackgroundTransparency = .4}) end end)
					b.MouseLeave:Connect(function() if not isSel(v) then Tween(b, .08, {BackgroundTransparency = 1}) end end)
					b.MouseButton1Click:Connect(function()
						if o.Multi then
							local new = {}
							for k, x in pairs(o.Value) do new[k] = x end
							new[v] = (not new[v]) or nil
							o:SetValue(new)
							refresh()
						else
							if cfg.AllowNull and o.Value == v then o:SetValue(nil) else o:SetValue(v) end
							Vexx:ClosePopup()
						end
					end)
				end
			end
			refresh()
		end
		if searchable then
			local sb = New("TextBox", {Parent = popup, Position = UDim2.fromOffset(8, 6), Size = UDim2.new(1, -16, 0, 26), BorderSizePixel = 0, BackgroundTransparency = 0, Text = "", PlaceholderText = "Buscar…", ClearTextOnFocus = false, Font = Font, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left})
			Vexx:Bind(sb, {BackgroundColor3 = "Elevated", TextColor3 = "Text", PlaceholderColor3 = "SubText"})
			Corner(sb, 5); Pad(sb, 8, 0, 8, 0)
			sb:GetPropertyChangedSignal("Text"):Connect(function() build(string.lower(sb.Text)) end)
		end
		build()
	end)
	o._save = function()
		if o.Multi then local t = {} for _, v in ipairs(o.Values) do if o.Value[v] then table.insert(t, v) end end return t end
		return o.Value
	end
	o._load = function(d) o:SetValue(d) end
	display()
	return o
end

-- Input (una línea, numérico o multilínea)
function Container:AddInput(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Input", id, cfg)
	SetFlag(o, tostring(cfg.Default or ""))
	local multi = cfg.Multiline == true
	local W = cfg.Width or 150
	MakeRow(self, o, {ControlWidth = (not multi) and W or nil, Tight = multi})
	local box
	if multi then
		local holder = Frame({Parent = o.Stack, Size = UDim2.new(1, 0, 0, (cfg.Height or 80) + 12), LayoutOrder = 2})
		Pad(holder, 14, 0, 14, 12)
		box = New("TextBox", {Parent = holder, Size = UDim2.fromScale(1, 1), Text = o.Value, PlaceholderText = cfg.Placeholder or "", ClearTextOnFocus = false, MultiLine = true, TextWrapped = true, Font = Font, TextSize = 12, BorderSizePixel = 0, BackgroundTransparency = 0, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top})
		Pad(box, 8, 6, 8, 6)
	else
		box = New("TextBox", {Parent = o.Body, Size = UDim2.fromOffset(W, 26), LayoutOrder = 2, Text = o.Value, PlaceholderText = cfg.Placeholder or "", ClearTextOnFocus = false, Font = Font, TextSize = 12, BorderSizePixel = 0, BackgroundTransparency = 0, TextXAlignment = Enum.TextXAlignment.Left})
		Pad(box, 8, 0, 8, 0)
	end
	Vexx:Bind(box, {BackgroundColor3 = "Elevated", TextColor3 = "Text", PlaceholderColor3 = "SubText"})
	Corner(box, 6)
	local st = Stroke(box, "Stroke")
	local setting = false
	box.Focused:Connect(function() st.Color = Vexx.Theme.Accent end)
	box.FocusLost:Connect(function(enter)
		st.Color = Vexx.Theme.Stroke
		SetFlag(o, box.Text)
		if cfg.Finished ~= false then o:_fire(box.Text, enter) end
	end)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		if setting then return end
		local t = box.Text
		if cfg.Numeric then t = t:gsub("[^%d%.%-]", "") end
		if cfg.MaxLength then t = t:sub(1, cfg.MaxLength) end
		if t ~= box.Text then box.Text = t; return end
		if cfg.Finished == false then SetFlag(o, t); o:_fire(t) end
	end)
	function o:SetValue(v, silent)
		setting = true; box.Text = tostring(v or ""); setting = false
		SetFlag(self, box.Text)
		if not silent then self:_fire(self.Value) end
	end
	o._save = function() return o.Value end
	o._load = function(d) if type(d) == "string" then o:SetValue(d) end end
	return o
end

-- Keybind
function BuildKeybind(o, cfg, parent, width, order)
	SetFlag(o, cfg.Default or "None")
	o.Mode, o.State = cfg.Mode or "Toggle", false
	local compact = width < 90
	local btn = New("TextButton", {Parent = parent, Size = UDim2.fromOffset(width, compact and 20 or 26), LayoutOrder = order or 2, AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = 0, Font = FontMed, TextSize = 12, Text = ""})
	Vexx:Bind(btn, {BackgroundColor3 = "Elevated", TextColor3 = "Text"}); Corner(btn, 6); Stroke(btn, "Stroke")
	if o.Addon then o.Control = btn; Vexx:Tooltip(btn, "Clic: asignar tecla · Clic derecho: cambiar modo") end
	local function display()
		local k = o.Value:gsub("Control", "Ctrl"):gsub("Left", "L"):gsub("Right", "R")
		btn.Text = (o.Mode == "Press" or compact) and k or (o.Mode:sub(1, 1) .. " · " .. k)
	end
	local function setState(st)
		if o.Target then o.Target:SetValue(st) end
		if o.State == st then return end
		o.State = st; o:_fire(st)
	end
	function o:SetValue(v) SetFlag(self, v or "None"); display() end
	function o:SetMode(m)
		self.Mode = m
		if m == "Always" then setState(true) elseif self.State and m ~= "Hold" then setState(false) end
		display()
	end
	function o:GetState() return self.State end
	btn.MouseButton1Click:Connect(function()
		if not o.Enabled or Vexx.Binding then return end
		Vexx.Binding = true
		btn.Text = "..."
		local conn
		conn = UserInputService.InputBegan:Connect(function(i)
			if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
			conn:Disconnect()
			if i.KeyCode == Enum.KeyCode.Escape then
			elseif i.KeyCode == Enum.KeyCode.Backspace then o:SetValue("None")
			else o:SetValue(i.KeyCode.Name) end
			display()
			task.delay(.1, function() Vexx.Binding = false end)
		end)
	end)
	btn.MouseButton2Click:Connect(function()
		if cfg.LockMode or not o.Enabled then return end
		local modes = {"Toggle", "Hold", "Always"}
		local idx = table.find(modes, o.Mode) or 0
		o:SetMode(modes[idx % #modes + 1])
	end)
	o:Track(Vexx:Connect(UserInputService.InputBegan, function(i, gpe)
		if Vexx.Binding or gpe or o.Value == "None" or not o.Enabled then return end
		if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == o.Value then
			if o.Mode == "Toggle" then
				local cur = o.State
				if o.Target then cur = o.Target.Value end
				setState(not cur)
			elseif o.Mode == "Hold" then setState(true)
			elseif o.Mode == "Press" then o:_fire(true) end
		end
	end))
	o:Track(Vexx:Connect(UserInputService.InputEnded, function(i)
		if o.Mode == "Hold" and i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == o.Value then setState(false) end
	end))
	o._save = function() return {key = o.Value, mode = o.Mode} end
	o._load = function(d) if type(d) == "table" then o:SetValue(d.key); if d.mode then o:SetMode(d.mode) end end end
	if o.Mode == "Always" then o.State = true end
	display()
	return o
end
function Container:AddKeybind(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Keybind", id, cfg)
	MakeRow(self, o, {ControlWidth = 104})
	return BuildKeybind(o, cfg, o.Body, 104, 2)
end

-- ColorPicker
function BuildColorPicker(o, cfg, parent, order, sw, sh)
	SetFlag(o, cfg.Default or Color3.fromRGB(255, 255, 255))
	o.Transparency, o.Rainbow = cfg.Transparency, false
	local hasAlpha = cfg.Transparency ~= nil
	local h, s, v = o.Value:ToHSV()
	local swatch = New("TextButton", {Parent = parent, Size = UDim2.fromOffset(sw or 40, sh or 22), LayoutOrder = order or 2, Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = o.Value})
	if o.Addon then o.Control = swatch end
	Corner(swatch, 5); Stroke(swatch, "Stroke")
	local sync
	local function apply(silent)
		SetFlag(o, Color3.fromHSV(h, s, v))
		swatch.BackgroundColor3 = o.Value
		if sync then sync() end
		if not silent then o:_fire(o.Value, o.Transparency) end
	end
	function o:SetValue(c, silent)
		h, s, v = c:ToHSV()
		apply(silent)
	end
	function o:SetRainbow(b)
		self.Rainbow = b and true or false
		if b then if s < .5 then s = 1 end if v < .5 then v = 1 end end
		if sync then sync() end
	end
	o:Track(Vexx:Connect(RunService.RenderStepped, function()
		if not o.Rainbow then return end
		h = (os.clock() * (cfg.RainbowSpeed or .25)) % 1
		apply()
	end))
	swatch.MouseButton1Click:Connect(function()
		if not o.Enabled then return end
		local cleanups = {}
		local W = 224
		local H = 10 + 120 + 8 + 12 + 8 + (hasAlpha and 20 or 0) + 26 + 10
		local pop = Vexx:OpenPopup(swatch, W, H, function()
			sync = nil
			for _, f in ipairs(cleanups) do f() end
		end)
		local sv = Frame({Parent = pop, Position = UDim2.fromOffset(10, 10), Size = UDim2.new(1, -20, 0, 120), BackgroundTransparency = 0, BackgroundColor3 = Color3.fromHSV(h, 1, 1), ClipsDescendants = true})
		Corner(sv, 5)
		local white = Frame({Parent = sv, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1)})
		New("UIGradient", {Parent = white, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})})
		local black = Frame({Parent = sv, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(0, 0, 0)})
		New("UIGradient", {Parent = black, Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})})
		local cur = Frame({Parent = sv, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(10, 10)})
		Corner(cur, 5)
		New("UIStroke", {Parent = cur, Color = Color3.new(1, 1, 1), Thickness = 2})

		local hue = Frame({Parent = pop, Position = UDim2.fromOffset(10, 138), Size = UDim2.new(1, -20, 0, 12), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1)})
		Corner(hue, 6)
		local kps = {}
		for i = 0, 6 do table.insert(kps, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))) end
		New("UIGradient", {Parent = hue, Color = ColorSequence.new(kps)})
		local hueCur = Frame({Parent = hue, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(4, 16), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1)})
		Corner(hueCur, 2)
		New("UIStroke", {Parent = hueCur, Color = Color3.new(0, 0, 0), Thickness = 1})

		local alphaFill, alphaCur
		if hasAlpha then
			local ab = Box("Elevated", {Parent = pop, Position = UDim2.fromOffset(10, 158), Size = UDim2.new(1, -20, 0, 12)})
			Corner(ab, 6)
			alphaFill = Frame({Parent = ab, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = o.Value})
			Corner(alphaFill, 6)
			New("UIGradient", {Parent = alphaFill, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})})
			alphaCur = Frame({Parent = ab, AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(4, 16), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 2})
			Corner(alphaCur, 2)
			New("UIStroke", {Parent = alphaCur, Color = Color3.new(0, 0, 0), Thickness = 1})
			table.insert(cleanups, Draggable(ab, function(m)
				o.Transparency = 1 - math.clamp((m.X - ab.AbsolutePosition.X) / ab.AbsoluteSize.X, 0, 1)
				apply()
			end))
		end

		local by = hasAlpha and 178 or 158
		local hex = New("TextBox", {Parent = pop, Position = UDim2.fromOffset(10, by), Size = UDim2.fromOffset(96, 26), BorderSizePixel = 0, BackgroundTransparency = 0, Text = "", ClearTextOnFocus = false, Font = Font, TextSize = 12})
		Vexx:Bind(hex, {BackgroundColor3 = "Elevated", TextColor3 = "Text"}); Corner(hex, 5)
		local rb = New("TextButton", {Parent = pop, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, by), Size = UDim2.fromOffset(84, 26), BorderSizePixel = 0, BackgroundTransparency = 0, Text = "Arcoíris", AutoButtonColor = false, Font = FontMed, TextSize = 12})
		Corner(rb, 5)

		sync = function()
			sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
			cur.Position = UDim2.fromScale(s, 1 - v)
			hueCur.Position = UDim2.new(h, 0, .5, 0)
			if alphaFill then alphaFill.BackgroundColor3 = o.Value; alphaCur.Position = UDim2.new(1 - o.Transparency, 0, .5, 0) end
			if not hex:IsFocused() then hex.Text = Hex(o.Value) end
			rb.BackgroundColor3 = o.Rainbow and Vexx.Theme.Accent or Vexx.Theme.Elevated
			rb.TextColor3 = o.Rainbow and Vexx.Theme.OnAccent or Vexx.Theme.Text
		end
		table.insert(cleanups, Draggable(sv, function(m)
			s = math.clamp((m.X - sv.AbsolutePosition.X) / sv.AbsoluteSize.X, 0, 1)
			v = 1 - math.clamp((m.Y - sv.AbsolutePosition.Y) / sv.AbsoluteSize.Y, 0, 1)
			o.Rainbow = false
			apply()
		end))
		table.insert(cleanups, Draggable(hue, function(m)
			h = math.clamp((m.X - hue.AbsolutePosition.X) / hue.AbsoluteSize.X, 0, 1)
			o.Rainbow = false
			apply()
		end))
		hex.FocusLost:Connect(function()
			local txt = hex.Text:gsub("#", "")
			local ok, c = pcall(Color3.fromHex, txt)
			if ok and c then o:SetRainbow(false); o:SetValue(c) end
			if sync then sync() end
		end)
		rb.MouseButton1Click:Connect(function() o:SetRainbow(not o.Rainbow) end)
		sync()
	end)
	o._save = function()
		return {r = math.floor(o.Value.R * 255 + .5), g = math.floor(o.Value.G * 255 + .5), b = math.floor(o.Value.B * 255 + .5), t = o.Transparency, rb = o.Rainbow}
	end
	o._load = function(d)
		if type(d) ~= "table" then return end
		o.Transparency = d.t
		o:SetValue(Color3.fromRGB(d.r or 255, d.g or 255, d.b or 255))
		o:SetRainbow(d.rb)
	end
	return o
end
function Container:AddColorPicker(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("ColorPicker", id, cfg)
	MakeRow(self, o, {ControlWidth = 40})
	return BuildColorPicker(o, cfg, o.Body, 2)
end

-- Segmented (selector con resalte deslizante)
function Container:AddSegmented(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Segmented", id, cfg)
	local vals = cfg.Values or {}
	local n = math.max(#vals, 1)
	local W = cfg.Width or math.clamp(n * 72, 150, 330)
	SetFlag(o, cfg.Default or vals[1])
	MakeRow(self, o, {ControlWidth = W})
	local holder = Box("Elevated", {Parent = o.Body, Size = UDim2.fromOffset(W, 28), LayoutOrder = 2})
	Corner(holder, 6)
	local hl = Box("Surface", {Parent = holder, Size = UDim2.new(1 / n, -4, 1, -4), Position = UDim2.fromOffset(2, 2)})
	Corner(hl, 5); Stroke(hl, "Stroke")
	local btns = {}
	local function render(anim)
		local idx = table.find(vals, o.Value) or 1
		local pos = UDim2.new((idx - 1) / n, 2, 0, 2)
		if anim then Tween(hl, .2, {Position = pos}, Enum.EasingStyle.Quint) else hl.Position = pos end
		for i, b in ipairs(btns) do b.TextColor3 = i == idx and Vexx.Theme.Text or Vexx.Theme.SubText end
	end
	for i, val in ipairs(vals) do
		local b = New("TextButton", {Parent = holder, Size = UDim2.new(1 / n, 0, 1, 0), Position = UDim2.new((i - 1) / n, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Text = tostring(val), Font = FontMed, TextSize = 12, AutoButtonColor = false, ZIndex = 2})
		btns[i] = b
		b.MouseButton1Click:Connect(function() if o.Enabled then o:SetValue(val) end end)
	end
	function o:SetValue(val, silent)
		if not table.find(vals, val) then return end
		SetFlag(self, val); render(true)
		if not silent then self:_fire(val) end
	end
	Vexx:OnTheme(function() render(false) end)
	o._save = function() return o.Value end
	o._load = function(x) o:SetValue(x) end
	return o
end

-- Rejilla de estadísticas
function Container:AddStatGrid(tiles, cols)
	cols = cols or 4
	local rows = math.ceil(#tiles / cols)
	local holder = Frame({Parent = self.Frame, Size = UDim2.new(1, 0, 0, rows * 58 + (rows - 1) * 8), LayoutOrder = self:_next()})
	New("UIGridLayout", {Parent = holder, CellSize = UDim2.new(1 / cols, -(8 * (cols - 1)) / cols, 0, 58), CellPadding = UDim2.fromOffset(8, 8), SortOrder = LO})
	local o = {Tiles = {}, Frame = holder}
	for i, t in ipairs(tiles) do
		local tile = Box("Surface", {Parent = holder, LayoutOrder = i})
		Corner(tile, 8); Stroke(tile, "Stroke")
		local tx = 12
		if HasIcon(t.Icon) then
			local it = Frame({Parent = tile, AnchorPoint = Vector2.new(0, .5), Position = UDim2.new(0, 12, .5, 0), Size = UDim2.fromOffset(32, 32)})
			Corner(it, 8)
			MakeIcon(it, t.Icon, 16, nil, "SubText")
			tx = 54
		end
		local val = Label({Parent = tile, Position = UDim2.fromOffset(tx, 10), Size = UDim2.new(1, -(tx + 10), 0, 20), Text = tostring(t.Value or "--"), Font = FontBold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd})
		Label({Parent = tile, Position = UDim2.fromOffset(tx, 32), Size = UDim2.new(1, -(tx + 10), 0, 14), Text = t.Title, TextSize = 11}, "SubText")
		val.TextScaled = true
		New("UITextSizeConstraint", {Parent = val, MinTextSize = 10, MaxTextSize = 15})
		o.Tiles[t.Key or t.Title] = val
	end
	function o:Set(key, text) local x = self.Tiles[key]; if x then x.Text = tostring(text) end end
	function o:Destroy() holder:Destroy() end
	return o
end

-- Tarjeta de perfil: avatar, saludo, hora y fecha
function Container:AddHero()
	local lp = Players.LocalPlayer
	local t0 = os.clock()
	local card = Box("Surface", {Parent = self.Frame, Size = UDim2.new(1, 0, 0, 92), LayoutOrder = self:_next()})
	Corner(card, 8); Stroke(card, "Stroke")
	local av = New("ImageLabel", {Parent = card, Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(60, 60), BorderSizePixel = 0, BackgroundTransparency = 0, Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", lp.UserId)})
	Vexx:Bind(av, {BackgroundColor3 = "Elevated"})
	New("UICorner", {Parent = av, CornerRadius = UDim.new(1, 0)})
	Stroke(av, "Stroke")
	local greet = Label({Parent = card, Position = UDim2.fromOffset(92, 18), Size = UDim2.new(1, -340, 0, 14), Text = "", TextSize = 12}, "SubText")
	Label({Parent = card, Position = UDim2.fromOffset(92, 33), Size = UDim2.new(1, -340, 0, 24), Text = lp.DisplayName, Font = FontBold, TextSize = 18, TextTruncate = Enum.TextTruncate.AtEnd})
	Label({Parent = card, Position = UDim2.fromOffset(92, 58), Size = UDim2.new(1, -340, 0, 14), Text = string.format("@%s     ID %d", lp.Name, lp.UserId), TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd}, "SubText")
	local clock = Label({Parent = card, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 16), Size = UDim2.fromOffset(200, 30), Text = "", Font = FontBold, TextSize = 24, TextXAlignment = Enum.TextXAlignment.Right})
	local date = Label({Parent = card, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 48), Size = UDim2.fromOffset(240, 14), Text = "", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right}, "SubText")
	local sess = Label({Parent = card, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 64), Size = UDim2.fromOffset(240, 14), Text = "", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right}, "SubText")
	local function upd()
		clock.Text = os.date("%H:%M:%S")
		date.Text = DateText()
		greet.Text = Greeting() .. ","
		local e = math.floor(os.clock() - t0)
		sess.Text = string.format("Sesión %02d:%02d", e // 60, e % 60)
	end
	table.insert(ClockFns, upd)
	pcall(upd)
	return {Destroy = function() card:Destroy() end}
end

-- Preview / Target Part: avatar en vista dividida (Occluded | Visible) para ELEGIR la parte del cuerpo
-- que quieres targetear. Clic sobre el avatar o dropdown; resalta la parte elegida. Solo UI: el callback
-- entrega la selección y tú la conectas a tu lógica.
local function IsShown(inst)
	local p = inst
	while p and p ~= Gui do
		if p:IsA("GuiObject") and not p.Visible then return false end
		p = p.Parent
	end
	return p == Gui
end

local PreviewJunk = {"LuaSourceContainer", "Sound", "BillboardGui", "SurfaceGui", "Highlight", "ParticleEmitter", "Fire", "Smoke", "Sparkles", "ForceField", "Beam", "Trail", "ProximityPrompt", "Tool"}
local function PreviewRig()
	local lp = Players.LocalPlayer
	local model
	local ch = lp.Character
	if ch and ch:FindFirstChild("HumanoidRootPart") then
		local was = ch.Archivable
		ch.Archivable = true
		local ok, c = pcall(function() return ch:Clone() end)
		ch.Archivable = was
		if ok and c then model = c end
	end
	if not model then
		local ok, m = pcall(function()
			local d = Players:GetHumanoidDescriptionFromUserId(lp.UserId)
			return Players:CreateHumanoidModelFromDescription(d, Enum.HumanoidRigType.R15)
		end)
		if ok and typeof(m) == "Instance" then model = m end
	end
	if not model then -- maniquí de bloques como último recurso
		model = Instance.new("Model")
		local skin, cloth = Color3.fromRGB(226, 190, 150), Color3.fromRGB(70, 90, 140)
		local function part(name, size, pos, color)
			local x = Instance.new("Part")
			x.Name, x.Size, x.Position, x.Color = name, size, pos, color
			x.Parent = model
			return x
		end
		local hrp = part("HumanoidRootPart", Vector3.new(2, 2, 1), Vector3.new(0, 3, 0), cloth)
		hrp.Transparency = 1
		part("Head", Vector3.new(2, 1, 1), Vector3.new(0, 4.5, 0), skin)
		part("Torso", Vector3.new(2, 2, 1), Vector3.new(0, 3, 0), cloth)
		part("Left Arm", Vector3.new(1, 2, 1), Vector3.new(-1.5, 3, 0), skin)
		part("Right Arm", Vector3.new(1, 2, 1), Vector3.new(1.5, 3, 0), skin)
		part("Left Leg", Vector3.new(1, 2, 1), Vector3.new(-.5, 1, 0), cloth)
		part("Right Leg", Vector3.new(1, 2, 1), Vector3.new(.5, 1, 0), cloth)
		model.PrimaryPart = hrp
	end
	for _, d in ipairs(model:GetDescendants()) do
		for _, cls in ipairs(PreviewJunk) do
			if d:IsA(cls) then d:Destroy(); break end
		end
	end
	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum then hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
	model.PrimaryPart = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildWhichIsA("BasePart", true)
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") then d.Anchored = true; d.CanCollide = false end
	end
	if model.PrimaryPart then model:PivotTo(CFrame.new(0, 0, 0)) end
	return model
end

local EDGE, SIGN = .045, {-1, 1}
local function MakeBox(parent, color)
	local hb = {}
	local fill = Instance.new("Part")
	fill.Anchored, fill.CanCollide, fill.CanQuery, fill.CanTouch, fill.CastShadow = true, false, false, false, false
	fill.Material, fill.Color, fill.Transparency = Enum.Material.Neon, color, 1
	fill.Parent = parent
	local edges = {}
	for i = 1, 12 do
		local e = fill:Clone()
		e.Parent = parent
		edges[i] = e
	end
	function hb:Set(cf, size)
		fill.CFrame, fill.Size = cf, size
		local hx, hy, hz = size.X / 2, size.Y / 2, size.Z / 2
		local i = 0
		for _, sy in ipairs(SIGN) do for _, sz in ipairs(SIGN) do
			i += 1; edges[i].Size = Vector3.new(size.X, EDGE, EDGE); edges[i].CFrame = cf * CFrame.new(0, sy * hy, sz * hz)
		end end
		for _, sx in ipairs(SIGN) do for _, sz in ipairs(SIGN) do
			i += 1; edges[i].Size = Vector3.new(EDGE, size.Y, EDGE); edges[i].CFrame = cf * CFrame.new(sx * hx, 0, sz * hz)
		end end
		for _, sx in ipairs(SIGN) do for _, sy in ipairs(SIGN) do
			i += 1; edges[i].Size = Vector3.new(EDGE, EDGE, size.Z); edges[i].CFrame = cf * CFrame.new(sx * hx, sy * hy, 0)
		end end
	end
	function hb:Style(color, fillT, edgeT)
		fill.Color, fill.Transparency = color, fillT
		for _, e in ipairs(edges) do e.Color, e.Transparency = color, edgeT end
	end
	function hb:Destroy()
		fill:Destroy()
		for _, e in ipairs(edges) do e:Destroy() end
	end
	hb:Style(color, 1, 1)
	return hb
end

local DefaultParts = {"Head", "UpperTorso", "LowerTorso", "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"}
local Neutral = Color3.fromRGB(200, 205, 215)

function Container:AddPreview(id, cfg)
	id, cfg = Args(id, cfg)
	id = id or "Target"
	local height = cfg.Height or 240
	local state = {
		Part = cfg.DefaultPart or "Head",
		Size = cfg.Default or .5,
		Occluded = cfg.DefaultOccluded or Color3.fromRGB(150, 255, 60),
		Visible = cfg.DefaultVisible or Color3.fromRGB(0, 205, 255),
		Split = cfg.Split ~= false,
	}
	local split, destroyed, pressing, moved, ang, hover = .5, false, false, 0, 0, nil
	local conns = {}

	local card = Box("Surface", {Parent = self.Frame, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = self:_next()})
	Corner(card, 6)
	local cardStroke = Stroke(card, "Stroke")
	cardStroke.Enabled = not self.Grouped
	New("UIListLayout", {Parent = card, SortOrder = LO})

	local head = Frame({Parent = card, Size = UDim2.new(1, 0, 0, 40), LayoutOrder = 1})
	Label({Parent = head, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -28, 1, 0), Text = cfg.Title or "Parte objetivo", Font = FontBold, TextSize = 13})

	local holder = Frame({Parent = card, Size = UDim2.new(1, 0, 0, height + 4), LayoutOrder = 2})
	Pad(holder, 14, 0, 14, 4)
	local stage = Box("Background", {Parent = holder, Size = UDim2.fromScale(1, 1), ClipsDescendants = true})
	Corner(stage, 6); Stroke(stage, "Stroke")

	local function newVF(parent, right)
		return New("ViewportFrame", {
			Parent = parent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 1,
			AnchorPoint = Vector2.new(right and 1 or 0, 0), Position = UDim2.fromScale(right and 1 or 0, 0), Size = UDim2.fromScale(1, 1),
			Ambient = Color3.fromRGB(150, 150, 150), LightColor = Color3.fromRGB(255, 255, 255), LightDirection = Vector3.new(-1, -1, -.6),
		})
	end
	local rightClip = Frame({Parent = stage, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromScale(.5, 1), ClipsDescendants = true, ZIndex = 1})
	local leftClip = Frame({Parent = stage, Size = UDim2.fromScale(.5, 1), ClipsDescendants = true, ZIndex = 2})
	local vfR, vfL = newVF(rightClip, true), newVF(leftClip, false)

	local occLbl = Label({Parent = stage, Position = UDim2.fromOffset(10, 8), Size = UDim2.fromOffset(160, 14), Text = "Oculto", TextSize = 11, ZIndex = 5}, "SubText")
	local visLbl = Label({Parent = stage, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 8), Size = UDim2.fromOffset(160, 14), Text = "Visible", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 5}, "SubText")
	local loading = Label({Parent = stage, Size = UDim2.fromScale(1, 1), Text = "Cargando vista previa…", TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 4}, "SubText")

	local chip = Box("Elevated", {Parent = stage, AnchorPoint = Vector2.new(.5, 1), Position = UDim2.new(.5, 0, 1, -10), Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 7})
	Corner(chip, 11); Stroke(chip, "Stroke"); Pad(chip, 10, 0, 10, 0)
	local chipTxt = Label({Parent = chip, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "", TextSize = 11, Font = FontMed, ZIndex = 8})

	local div = Frame({Parent = stage, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, 0), Size = UDim2.new(0, 2, 1, 0), BackgroundTransparency = 0, ZIndex = 6})
	Vexx:Bind(div, {BackgroundColor3 = "Accent"})
	local knob = Box("Accent", {Parent = div, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(20, 20), ZIndex = 7})
	Corner(knob, 10)
	Label({Parent = knob, Size = UDim2.fromScale(1, 1), Text = "‹›", Font = FontBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8}, "OnAccent")
	local hit = New("TextButton", {Parent = div, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.fromScale(.5, 0), Size = UDim2.new(0, 22, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 9})

	local function applySplit()
		leftClip.Visible, div.Visible, occLbl.Visible = state.Split, state.Split, state.Split
		visLbl.Text = state.Split and "Visible" or "Normal"
		leftClip.Size = UDim2.fromScale(split, 1)
		vfL.Size = UDim2.fromScale(1 / math.max(split, .02), 1)
		rightClip.Size = state.Split and UDim2.fromScale(1 - split, 1) or UDim2.fromScale(1, 1)
		vfR.Size = state.Split and UDim2.fromScale(1 / math.max(1 - split, .02), 1) or UDim2.fromScale(1, 1)
		div.Position = UDim2.new(split, 0, 0, 0)
	end
	table.insert(conns, Draggable(hit, function(m)
		split = math.clamp((m.X - stage.AbsolutePosition.X) / math.max(stage.AbsoluteSize.X, 1), .05, .95)
		applySplit()
	end))

	-- Escena
	local boxes, hbL, hbR, folders, mL, mR, camL, camR = {}, {}, {}, {}, nil, nil, nil, nil
	local center, bbox, FOV, camCF, aspect = Vector3.new(0, 3, 0), Vector3.new(4, 6, 2), 35, nil, 2
	local function clearScene()
		for _, h in ipairs(hbL) do h:Destroy() end
		for _, h in ipairs(hbR) do h:Destroy() end
		for _, x in ipairs(folders) do x:Destroy() end
		for _, x in ipairs({mL, mR, camL, camR}) do if x then x:Destroy() end end
		boxes, hbL, hbR, folders, mL, mR, camL, camR, camCF, hover = {}, {}, {}, {}, nil, nil, nil, nil, nil, nil
	end
	local function applyBoxes()
		for i, b in ipairs(boxes) do
			local e = .05 + (b.name == state.Part and state.Size or 0)
			local size = b.size + Vector3.new(e, e, e)
			hbL[i]:Set(b.cf, size); hbR[i]:Set(b.cf, size)
		end
	end
	local function applyStyles()
		for i, b in ipairs(boxes) do
			local sel, hov = b.name == state.Part, i == hover
			if sel then
				hbL[i]:Style(state.Occluded, .5, .05)
				hbR[i]:Style(state.Visible, .82, .08)
			elseif hov then
				hbL[i]:Style(Neutral, .84, .35)
				hbR[i]:Style(Neutral, 1, .5)
			else
				hbL[i]:Style(Neutral, 1, 1)
				hbR[i]:Style(Neutral, 1, 1)
			end
		end
		chipTxt.Text = "Objetivo: " .. tostring(state.Part)
	end
	local function loadScene(model)
		clearScene()
		mL, mR = model:Clone(), model:Clone()
		for _, d in ipairs(mL:GetDescendants()) do
			if d:IsA("BasePart") then d.Transparency = math.max(d.Transparency, .45)
			elseif d:IsA("Decal") or d:IsA("Texture") then d.Transparency = math.max(d.Transparency, .45) end
		end
		mL.Parent, mR.Parent = vfL, vfR
		camL, camR = Instance.new("Camera"), Instance.new("Camera")
		camL.FieldOfView, camR.FieldOfView = FOV, FOV
		camL.Parent, camR.Parent = vfL, vfR
		vfL.CurrentCamera, vfR.CurrentCamera = camL, camR
		local cf, size = mR:GetBoundingBox()
		center, bbox = cf.Position, size
		local foldL, foldR = Instance.new("Folder", vfL), Instance.new("Folder", vfR)
		folders = {foldL, foldR}
		local names = {}
		for _, p in ipairs(mR:GetChildren()) do
			if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Transparency < 1 then
				table.insert(boxes, {name = p.Name, cf = p.CFrame, size = p.Size})
				table.insert(names, p.Name)
				table.insert(hbL, MakeBox(foldL, state.Occluded))
				table.insert(hbR, MakeBox(foldR, state.Visible))
			end
		end
		if #names > 0 and Vexx.Options[id .. "Part"] then
			local drop = Vexx.Options[id .. "Part"]
			drop:SetValues(names)
			if not table.find(names, state.Part) then
				drop:SetValue(table.find(names, "Head") and "Head" or names[1])
			else
				drop:SetValue(state.Part, true)
			end
		end
		applyBoxes(); applyStyles()
		loading.Visible = false
	end
	local function rebuild()
		task.spawn(function()
			local ok, model = pcall(PreviewRig)
			if destroyed then if ok and model then model:Destroy() end return end
			if ok and model then loadScene(model); model:Destroy()
			else loading.Text = "No se pudo crear la vista previa"; loading.Visible = true end
		end)
	end

	local function fire()
		if cfg.Callback then task.spawn(cfg.Callback, {Part = state.Part, Size = state.Size, Occluded = state.Occluded, Visible = state.Visible, Split = state.Split}) end
	end

	-- Controles dentro de la tarjeta
	local ctlFrame = Frame({Parent = card, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 3})
	New("UIListLayout", {Parent = ctlFrame, SortOrder = LO})
	Pad(ctlFrame, 0, 0, 0, 6)
	local ctl = setmetatable({Frame = ctlFrame, _n = 0, TabTitle = self.TabTitle}, Container)
	local function flat(o) o.Row.BackgroundTransparency = 1; o.RowStroke.Enabled = false; return o end

	local partO = flat(ctl:AddDropdown(id .. "Part", {Icon = "target", Title = "Parte", Description = "También puedes hacer clic sobre el avatar", Values = DefaultParts, Default = state.Part, NoSave = cfg.NoSave, Callback = function(v)
		if not v then return end
		state.Part = v; applyBoxes(); applyStyles(); fire()
	end}))
	local sizeO = flat(ctl:AddSlider(id .. "Size", {Title = "Tamaño (studs)", Min = cfg.Min or 0, Max = cfg.Max or 5, Step = cfg.Step or .25, Default = state.Size, NoSave = cfg.NoSave, Callback = function(v)
		state.Size = v; applyBoxes(); fire()
	end}))

	local colorRow = Frame({Parent = ctlFrame, Size = UDim2.new(1, 0, 0, 54), LayoutOrder = ctl:_next()})
	Pad(colorRow, 14, 2, 14, 8)
	New("UIListLayout", {Parent = colorRow, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 14), SortOrder = LO})
	local function colorHalf(order, key, title, default, apply)
		local half = Frame({Parent = colorRow, Size = UDim2.new(.5, -7, 1, 0), LayoutOrder = order})
		New("UIListLayout", {Parent = half, Padding = UDim.new(0, 6), SortOrder = LO})
		local lbl = Label({Parent = half, Size = UDim2.new(1, 0, 0, 14), Text = title, TextSize = 12, Font = FontMed, LayoutOrder = 1}, "SubText")
		local ccfg = {Title = title, Default = default, NoSave = cfg.NoSave, Callback = function(c) apply(c); applyStyles(); fire() end}
		local o = MakeElement("ColorPicker", id .. key, ccfg)
		o.Row, o.TitleLabel, o.Lock = half, lbl, Frame({Parent = half, Visible = false})
		BuildColorPicker(o, ccfg, half, 2, 100, 20)
		local sw = half:FindFirstChildWhichIsA("TextButton")
		if sw then sw.Size = UDim2.new(1, 0, 0, 20) end
		return o
	end
	local occO = colorHalf(1, "Occluded", "Color oculto", state.Occluded, function(c) state.Occluded = c end)
	local visO = colorHalf(2, "Visible", "Color visible", state.Visible, function(c) state.Visible = c end)

	local splitO = flat(ctl:AddToggle(id .. "Split", {Title = "Vista dividida", Description = "Oculto / visible", Default = state.Split, NoSave = cfg.NoSave, Callback = function(v)
		state.Split = v; applySplit(); fire()
	end}))

	-- Proyección propia para elegir parte con el ratón (el ViewportFrame no tiene raycast de GUI)
	local tv = math.tan(math.rad(FOV / 2))
	local function project(wp)
		local p = camCF:PointToObjectSpace(wp)
		if p.Z > -.1 then return nil end
		return .5 + (p.X / -p.Z) / (tv * aspect) * .5, .5 - (p.Y / -p.Z) / tv * .5
	end
	local function pick(m)
		if not camCF then return nil end
		m = m + Gui.AbsolutePosition
		local ap, as = stage.AbsolutePosition, stage.AbsoluteSize
		local mx, my = (m.X - ap.X) / math.max(as.X, 1), (m.Y - ap.Y) / math.max(as.Y, 1)
		if mx < 0 or mx > 1 or my < 0 or my > 1 then return nil end
		if state.Split and math.abs(mx - split) < .015 then return nil end
		local best, bestArea
		for i, b in ipairs(boxes) do
			local x0, y0, x1, y1 = math.huge, math.huge, -math.huge, -math.huge
			local okAll = true
			for _, sx in ipairs(SIGN) do for _, sy in ipairs(SIGN) do for _, sz in ipairs(SIGN) do
				local px, py = project(b.cf * Vector3.new(sx * b.size.X / 2, sy * b.size.Y / 2, sz * b.size.Z / 2))
				if not px then okAll = false else
					x0, y0, x1, y1 = math.min(x0, px), math.min(y0, py), math.max(x1, px), math.max(y1, py)
				end
			end end end
			if okAll and mx >= x0 and mx <= x1 and my >= y0 and my <= y1 then
				local area = (x1 - x0) * (y1 - y0)
				if not bestArea or area < bestArea then best, bestArea = i, area end
			end
		end
		return best
	end

	-- Entrada: arrastrar = rotar; clic sin mover = elegir parte
	stage.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then pressing, moved = true, 0 end
	end)
	table.insert(conns, Vexx:Connect(UserInputService.InputEnded, function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseButton1 or not pressing then return end
		pressing = false
		if moved < 5 and not destroyed then
			local idx = pick(UserInputService:GetMouseLocation())
			if idx and boxes[idx] then partO:SetValue(boxes[idx].name) end
		end
	end))
	table.insert(conns, Vexx:Connect(UserInputService.InputChanged, function(i)
		if pressing and not destroyed and i.UserInputType == Enum.UserInputType.MouseMovement then
			moved += math.abs(i.Delta.X) + math.abs(i.Delta.Y)
			if moved >= 5 then ang -= i.Delta.X * .012 end
		end
	end))
	table.insert(conns, Vexx:Connect(RunService.RenderStepped, function(dt)
		if destroyed or not camL or not IsShown(stage) then return end
		if not pressing and cfg.AutoRotate ~= false then ang += dt * .45 end
		aspect = math.max(stage.AbsoluteSize.X, 1) / math.max(stage.AbsoluteSize.Y, 1)
		local dH = (bbox.Y / 2 + 1.5) / tv
		local dW = (bbox.X / 2 + .8) / (tv * aspect)
		local dist = math.max(dH, dW) + bbox.Z / 2
		camCF = CFrame.lookAt(center + CFrame.Angles(0, ang, 0) * Vector3.new(0, 0, dist), center)
		camL.CFrame, camR.CFrame = camCF, camCF
		local h = (not pressing) and pick(UserInputService:GetMouseLocation()) or nil
		if h ~= hover then hover = h; applyStyles() end
	end))
	local lp = Players.LocalPlayer
	table.insert(conns, Vexx:Connect(lp.CharacterAdded, function() task.wait(1); if not destroyed then rebuild() end end))

	applySplit()
	rebuild()
	chipTxt.Text = "Objetivo: " .. tostring(state.Part)

	local o = {Frame = card, Part = partO, Size = sizeO, Occluded = occO, Visible = visO, SplitToggle = splitO}
	function o:Get() return {Part = state.Part, Size = state.Size, Occluded = state.Occluded, Visible = state.Visible, Split = state.Split} end
	function o:SetPart(name) partO:SetValue(name) end
	function o:Refresh() rebuild() end
	function o:SetVisible(b) card.Visible = b end
	function o:Destroy()
		destroyed = true
		for _, c in ipairs(conns) do if type(c) == "function" then pcall(c) else pcall(function() c:Disconnect() end) end end
		for _, e in ipairs({partO, sizeO, occO, visO, splitO}) do pcall(function() e:Destroy() end) end
		clearScene()
		card:Destroy()
	end
	return o
end
Container.AddTargetPreview = Container.AddPreview

-- Progress
function Container:AddProgress(id, cfg)
	id, cfg = Args(id, cfg)
	local o = MakeElement("Progress", id, cfg)
	local min, max = cfg.Min or 0, cfg.Max or 100
	SetFlag(o, cfg.Default or min)
	MakeRow(self, o, {ControlWidth = 48, Tight = true})
	local val = Label({Parent = o.Body, Size = UDim2.fromOffset(48, 20), LayoutOrder = 2, Text = "", TextXAlignment = Enum.TextXAlignment.Right, Font = FontMed, TextSize = 12}, "SubText")
	local holder = Frame({Parent = o.Stack, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = 2})
	Pad(holder, 14, 0, 14, 0)
	local track = Box("Elevated", {Parent = holder, AnchorPoint = Vector2.new(0, .5), Position = UDim2.fromScale(0, .5), Size = UDim2.new(1, 0, 0, 4)})
	Corner(track, 2)
	local fill = Box("Accent", {Parent = track, Size = UDim2.fromScale(0, 1)}); Corner(fill, 2)
	function o:SetValue(x)
		x = math.clamp(tonumber(x) or min, min, max)
		SetFlag(self, x)
		local a = (x - min) / math.max(max - min, 1e-9)
		Tween(fill, .2, {Size = UDim2.fromScale(a, 1)})
		val.Text = math.floor(a * 100 + .5) .. "%"
	end
	o:SetValue(o.Value)
	o.NoSave = true
	return o
end

-- Console
function Container:AddConsole(cfg)
	cfg = cfg or {}
	local o = MakeElement("Console", nil, cfg)
	MakeRow(self, o, {ControlWidth = 130})
	local ctl = Frame({Parent = o.Body, Size = UDim2.fromOffset(130, 24), LayoutOrder = 2})
	New("UIListLayout", {Parent = ctl, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = LO, HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center})
	local function mini(text, order, cb)
		local b = New("TextButton", {Parent = ctl, Size = UDim2.fromOffset(60, 24), LayoutOrder = order, Text = text, AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = 0, Font = FontMed, TextSize = 11})
		Vexx:Bind(b, {BackgroundColor3 = "Elevated", TextColor3 = "Text"}); Corner(b, 5); Stroke(b, "Stroke")
		b.MouseButton1Click:Connect(cb)
	end
	local lines = {}
	local wrapC = Frame({Parent = o.Stack, Size = UDim2.new(1, 0, 0, (cfg.Height or 140) + 12), LayoutOrder = 2})
	Pad(wrapC, 14, 0, 14, 12)
	local scroll = New("ScrollingFrame", {Parent = wrapC, Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundTransparency = 0, ScrollBarThickness = 3, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new()})
	Vexx:Bind(scroll, {BackgroundColor3 = "Background", ScrollBarImageColor3 = "Stroke"})
	Corner(scroll, 6); Stroke(scroll, "Stroke"); Pad(scroll, 8)
	New("UIListLayout", {Parent = scroll, SortOrder = LO})
	local order = 0
	function o:Log(text, level)
		local col = ({info = Vexx.Theme.Text, success = Vexx.Theme.Success, warn = Vexx.Theme.Warning, error = Vexx.Theme.Danger})[level or "info"] or Vexx.Theme.Text
		order += 1
		local safe = tostring(text):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
		local l = New("TextLabel", {Parent = scroll, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 12, TextWrapped = true, RichText = true, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = col, LayoutOrder = order,
			Text = string.format('<font color="%s">%s</font>  %s', Hex(Vexx.Theme.SubText), os.date("%H:%M:%S"), safe)})
		table.insert(lines, {Label = l, Raw = tostring(text)})
		if #lines > (cfg.MaxLines or 100) then local old = table.remove(lines, 1); old.Label:Destroy() end
		task.defer(function() scroll.CanvasPosition = Vector2.new(0, 1e6) end)
	end
	function o:Clear() for _, l in ipairs(lines) do l.Label:Destroy() end lines = {} end
	mini("Limpiar", 1, function() o:Clear() end)
	mini("Copiar", 2, function()
		if setclipboard then
			local t = {} for _, l in ipairs(lines) do table.insert(t, l.Raw) end
			setclipboard(table.concat(t, "\n"))
			Vexx:Notify({Title = "Consola", Content = "Copiado al portapapeles.", Type = "success", Duration = 2})
		end
	end)
	o.NoSave = true
	return o
end

--// ================================ CONFIGS ================================
local function fsOk() return writefile and readfile and isfolder and makefolder and listfiles and true or false end
local function ensureFolder()
	if not fsOk() then return false end
	pcall(function() if not isfolder(Vexx.ConfigFolder) then makefolder(Vexx.ConfigFolder) end end)
	return true
end
function Vexx:Export()
	local data = {}
	for id, o in pairs(self.Options) do
		if o._save and not o.NoSave then local ok, d = pcall(o._save); if ok then data[id] = d end end
	end
	return data
end
function Vexx:Apply(data)
	if type(data) ~= "table" then return end
	local order = {"VexxTheme"}
	for id in pairs(data) do if id ~= "VexxTheme" then table.insert(order, id) end end
	for _, id in ipairs(order) do
		local o = self.Options[id]
		if o and o._load and data[id] ~= nil then pcall(o._load, data[id]) end
	end
end
function Vexx:SaveConfig(name)
	if not ensureFolder() then return false, "El ejecutor no soporta archivos." end
	local ok, err = pcall(function() writefile(self.ConfigFolder .. "/" .. name .. ".json", HttpService:JSONEncode(self:Export())) end)
	return ok, err
end
function Vexx:LoadConfig(name)
	if not ensureFolder() then return false, "El ejecutor no soporta archivos." end
	local ok, res = pcall(function() return HttpService:JSONDecode(readfile(self.ConfigFolder .. "/" .. name .. ".json")) end)
	if not ok then return false, res end
	self:Apply(res)
	return true
end
function Vexx:DeleteConfig(name)
	if not (delfile and ensureFolder()) then return false end
	return pcall(delfile, self.ConfigFolder .. "/" .. name .. ".json")
end
function Vexx:ListConfigs()
	local out = {}
	if not ensureFolder() then return out end
	pcall(function()
		for _, f in ipairs(listfiles(self.ConfigFolder)) do
			local n = f:match("([^/\\]+)%.json$")
			if n then table.insert(out, n) end
		end
	end)
	table.sort(out)
	return out
end
function Vexx:SetAutoload(name)
	if not ensureFolder() then return end
	pcall(function()
		local p = self.ConfigFolder .. "/autoload.txt"
		if name then writefile(p, name) elseif delfile and isfile and isfile(p) then delfile(p) end
	end)
end
function Vexx:GetAutoload()
	local r
	pcall(function() local p = self.ConfigFolder .. "/autoload.txt"; if isfile and isfile(p) then r = readfile(p) end end)
	return r
end
function Vexx:LoadAutoload()
	local n = self:GetAutoload()
	if n and n ~= "" then
		local ok = self:LoadConfig(n)
		if ok then self:Notify({Title = "Config", Content = "Autocargada: " .. n, Type = "success", Duration = 3}) end
	end
end

--// ================================ EXTRAS: PINS / PÁNICO / ACTIVOS ================================
do
	local pins, pinFns, toggleFns = {}, {}, {}
	local unloadFns, snapshot, hud = {}, nil, nil

	local function pinFile() return Vexx.ConfigFolder .. "/pins_" .. tostring(game.PlaceId) .. ".json" end
	pcall(function()
		if isfile and readfile and isfile(pinFile()) then
			for _, id in ipairs(HttpService:JSONDecode(readfile(pinFile()))) do table.insert(pins, id) end
		end
	end)

	local function userToggles()
		local out = {}
		for id, o in pairs(Vexx.Options) do
			if o.Kind == "Toggle" and not tostring(id):find("^Vexx") then table.insert(out, o) end
		end
		table.sort(out, function(a, b) return (a.Config.Title or a.Id) < (b.Config.Title or b.Id) end)
		return out
	end

	function Vexx:GetPins() return pins end
	function Vexx:OnPins(fn) table.insert(pinFns, fn); pcall(fn) end
	function Vexx:TogglePin(id)
		local i = table.find(pins, id)
		if i then table.remove(pins, i) else table.insert(pins, id) end
		pcall(function()
			if not (writefile and makefolder and isfolder) then return end
			if not isfolder(self.ConfigFolder) then makefolder(self.ConfigFolder) end
			writefile(pinFile(), HttpService:JSONEncode(pins))
		end)
		for _, fn in ipairs(pinFns) do pcall(fn) end
		self:Notify({Title = i and "Desanclado" or "Anclado en Inicio", Content = self.Options[id] and self.Options[id].Config.Title or id, Duration = 2})
	end

	function Vexx:OnToggle(fn) table.insert(toggleFns, fn); pcall(fn) end
	function Vexx:_toggleChanged() for _, fn in ipairs(toggleFns) do pcall(fn) end end

	function Vexx:IsPanicked() return snapshot ~= nil end
	function Vexx:Panic()
		if snapshot then
			local list = snapshot
			snapshot = nil
			for _, o in ipairs(list) do if self.Options[o.Id] == o then o:SetValue(true) end end
			self:Notify({Title = "Restaurado", Content = #list .. " funciones reactivadas.", Type = "success", Duration = 3})
		else
			local list = {}
			for _, o in ipairs(userToggles()) do
				if o.Value and not o.Config.PanicSafe then table.insert(list, o); o:SetValue(false) end
			end
			if #list == 0 then return self:Notify({Title = "Pánico", Content = "No hay funciones activas.", Duration = 2}) end
			snapshot = list
			self:Notify({Title = "Pánico", Content = #list .. " funciones apagadas. Repite para restaurar.", Type = "warn", Duration = 4})
		end
		self:_toggleChanged()
	end

	function Vexx:OnUnload(fn) table.insert(unloadFns, fn) end
	-- Apaga las funciones (restaurando sus efectos) antes de destruir la UI
	function Vexx:_shutdown()
		for _, o in ipairs(userToggles()) do if o.Value then pcall(o.SetValue, o, false) end end
		for _, fn in ipairs(unloadFns) do pcall(fn) end
	end

	-- Lista de funciones activas en pantalla (arriba a la derecha)
	function Vexx:SetActiveList(state)
		if not hud then
			hud = Frame({Parent = Gui, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 56), Size = UDim2.fromOffset(220, 600), ZIndex = 6, Visible = false})
			New("UIListLayout", {Parent = hud, Padding = UDim.new(0, 4), SortOrder = LO, HorizontalAlignment = Enum.HorizontalAlignment.Right})
			local shown = {}
			self:OnToggle(function()
				for _, o in ipairs(userToggles()) do
					local chip = shown[o]
					if o.Value and not chip then
						chip = Box("Surface", {Parent = hud, Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X})
						Corner(chip, 5); Stroke(chip, "Stroke"); Pad(chip, 10, 0, 10, 0)
						Label({Parent = chip, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = o.Config.Title or o.Id, TextSize = 12, Font = FontMed})
						shown[o] = chip
					elseif not o.Value and chip then
						chip:Destroy(); shown[o] = nil
					end
				end
			end)
		end
		hud.Visible = state and true or false
	end
end

--// ================================ INICIO ================================
function Vexx._BuildHome(tab, hc)
	local lp = Players.LocalPlayer
	local Win = Vexx.Window
	local Center = Enum.TextXAlignment.Center
	local O, U = UDim2.fromOffset, UDim2.new

	for _, c in ipairs(tab.Page:GetChildren()) do
		if c:IsA("Frame") and c.LayoutOrder == 0 then c.Visible = false end
	end
	-- tamaño real (sin UIScale) para que el texto no se deforme
	local canvas = Frame({Parent = tab.Frame, Size = U(1, 0, 0, 500), LayoutOrder = tab:_next()})
	local right = Frame({Parent = canvas, Position = O(212, 0), Size = U(1, -212, 1, 0)})

	local function box(parent, pos, size, radius, click, tint)
		local c = New(click and "TextButton" or "Frame", {Parent = parent, Position = pos, Size = size, BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1)})
		if click then c.Text = ""; c.AutoButtonColor = false end
		Corner(c, radius or 14)
		local st = Stroke(c, "Stroke")
		local grad = New("UIGradient", {Parent = c, Rotation = 25})
		local hover = false
		local function paint()
			local th = Vexx.Theme
			local base = hover and th.Elevated or th.Surface
			local to = tint and th[tint] or base
			if hover and tint then to = to:Lerp(th.Text, .1) end
			grad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, base), ColorSequenceKeypoint.new(.3, base:Lerp(to, .2)), ColorSequenceKeypoint.new(1, to)})
			st.Thickness = th.Outline
		end
		Vexx:OnTheme(paint)
		if click then
			c.MouseEnter:Connect(function() hover = true; paint() end)
			c.MouseLeave:Connect(function() hover = false; paint() end)
			c.MouseButton1Click:Connect(function() task.spawn(click) end)
		end
		return c
	end
	local function text(parent, x, y, w, h, str, px, key, font, align)
		return Label({Parent = parent, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Text = str, TextSize = px, Font = font or FontMed, TextXAlignment = align, TextTruncate = Enum.TextTruncate.AtEnd}, key)
	end
	local function icon(parent, name, cx, cy, size, key)
		return MakeIcon(parent, name, size, {Position = UDim2.fromOffset(cx, cy)}, key or "SubText")
	end
	local function circle(parent, x, y, d, key)
		local f = Box(key, {Parent = parent, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(d, d)})
		Corner(f, d)
		return f
	end

	local prof = box(canvas, O(0, 0), O(200, 200), 12, nil, "TintProfile")
	local av = New("ImageLabel", {Parent = prof, Position = O(52, 24), Size = O(96, 96), BorderSizePixel = 0, Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", lp.UserId)})
	Vexx:Bind(av, {BackgroundColor3 = "Elevated"}); Corner(av, 96); Stroke(av, "Stroke").Thickness = 2
	text(prof, 8, 134, 184, 22, lp.DisplayName, 18, "Text", FontBold, Center)
	text(prof, 8, 160, 184, 18, "En línea • Conectado", 13, "SubText", Font, Center)

	local exName = "Ejecutor"
	pcall(function() exName = (identifyexecutor()) end)
	local list = box(canvas, O(0, 212), O(200, 288), 12)
	local lines = {}
	for i, it in ipairs({{"info", "INFO"}, {"chip", "SISTEMA"}, {"activity", "TELEMETRÍA"}, {"list", "SERVIDOR"}, {"layout", "FPS"}}) do
		local y = 9 + (i - 1) * 54
		icon(list, it[1], 22, y + 27, 20, "Text")
		text(list, 42, y + 8, 152, 18, it[2], 14, "Text", FontBold)
		lines[i] = text(list, 42, y + 28, 154, 17, "--", 12, "SubText", Font)
	end
	lines[1].Text = "Sesión: " .. exName .. " conectado"

	local status = box(right, O(0, 0), U(.6, -6, 0, 96), 12, nil, "TintStatus")
	local wave = Frame({Parent = status, AnchorPoint = Vector2.new(1, 0), Position = U(1, -6, 0, 4), Size = O(110, 88), ClipsDescendants = true})
	text(status, 16, 24, 170, 22, "ESTADO Y SESIÓN", 16, "Text", FontBold)
	text(status, 16, 54, 190, 18, "Activo • " .. exName .. " conectado", 13, "SubText", Font)
	local segs = {}
	for i = 1, 24 do segs[i] = Box("Accent", {Parent = wave, AnchorPoint = Vector2.new(.5, .5)}) end
	local function draw(t)
		local px, py
		for i = 0, 24 do
			local x = i * 110 / 24
			local y = 44 + math.sin(x * .09 + t * 1.4) * 24 * (i / 24)
			if px then
				local dx, dy, sg = x - px, y - py, segs[i]
				sg.Position = O((x + px) / 2, (y + py) / 2)
				sg.Size = O(math.sqrt(dx * dx + dy * dy) + 1, 2)
				sg.Rotation = math.deg(math.atan2(dy, dx))
				sg.BackgroundTransparency = .2 + .8 * (1 - i / 24)
			end
			px, py = x, y
		end
	end
	draw(0)
	local lastDraw = 0
	Vexx:Connect(RunService.RenderStepped, function()
		local t = os.clock()
		if t - lastDraw >= 1 / 30 and tab.Page.Visible and Win.Root.Visible then lastDraw = t; draw(t) end
	end)

	local caps = {{"loadstring", loadstring}, {"getgenv", getgenv}, {"gethui", gethui}, {"request", request or http_request},
		{"writefile", writefile}, {"setclipboard", setclipboard}, {"hookfunction", hookfunction},
		{"hookmetamethod", hookmetamethod}, {"getconnections", getconnections}, {"Drawing", Drawing}}
	local missing = {}
	for _, c in ipairs(caps) do if c[2] == nil then table.insert(missing, c[1]) end end
	local ex = box(right, U(.6, 6, 0, 0), U(.4, -6, 0, 96), 12, function()
		Vexx:Notify({Title = exName, Content = #missing == 0 and "Todas las funciones comprobadas existen." or ("Faltan: " .. table.concat(missing, ", ")), Duration = 7})
	end, "TintExec")
	text(ex, 14, 24, 0, 22, string.upper(exName) .. " / ESTADO", 14, "Text", FontBold).Size = U(1, -20, 0, 22)
	text(ex, 14, 54, 150, 18, string.format("%d/%d funciones", #caps - #missing, #caps), 13, "SubText", Font)

	local panel = box(right, O(0, 108), U(1, 0, 0, 268), 12, nil, "TintServer")
	local function tile(col, cols, row, ic, name, value, click)
		local b = box(panel, U((col - 1) / cols, 8, 0, 10 + (row - 1) * 128), U(1 / cols, -12, 0, 120), 10, click)
		icon(b, ic, 28, 30, 32)
		local n = text(b, 10, 60, 0, 18, name, 13, "SubText")
		local v = text(b, 10, 84, 0, 24, value, 18, "Text", FontBold)
		n.Size, v.Size = U(1, -14, 0, 18), U(1, -14, 0, 24)
		return v
	end
	local vPlayers = tile(1, 3, 1, "users", "Jugadores", "--")
	local vMax = tile(2, 3, 1, "users", "Máx. jugadores", "--")
	local vRegion = tile(3, 3, 1, "globe", "Región", "")
	vRegion.TextSize = 14
	local vTime = tile(1, 4, 2, "clock", "Servidor", "--")
	tile(2, 4, 2, "copy", "Unión", "Copiar", function()
		local script = string.format('game:GetService("TeleportService"):TeleportToPlaceInstance(%d, "%s", game.Players.LocalPlayer)', game.PlaceId, game.JobId)
		if setclipboard and pcall(setclipboard, script) then
			Vexx:Notify({Title = "Copiado", Content = "Script de unión", Type = "success", Duration = 2})
		else
			Vexx:Notify({Title = "Portapapeles", Content = "Tu ejecutor no soporta setclipboard.", Type = "error"})
		end
	end)
	local vMem = tile(3, 4, 2, "chip", "Memoria", "--")
	local vPing = tile(4, 4, 2, "wifi", "Ping", "--")

	local code = hc.Discord and tostring(hc.Discord):match("([%w%-_]+)/?$")
	local disc = box(right, O(0, 388), U(1, 0, 0, 112), 12, function()
		if not code then
			return Vexx:Notify({Title = "Discord", Content = 'Configura tu invitación en AddHomeTab({Discord = "codigo"}).', Type = "warn", Duration = 5})
		end
		if setclipboard then pcall(setclipboard, "https://discord.gg/" .. code) end
		Vexx:Notify({Title = "Discord", Content = "Invitación copiada.", Type = "success", Duration = 3})
		local req = request or http_request
		if req then
			pcall(req, {Url = "http://127.0.0.1:6463/rpc?v=1", Method = "POST",
				Headers = {["Content-Type"] = "application/json", Origin = "https://discord.com"},
				Body = HttpService:JSONEncode({cmd = "INVITE_BROWSER", nonce = HttpService:GenerateGUID(false), args = {code = code}})})
		end
	end, "TintDiscord")
	local head = Box("Text", {Parent = disc, Position = O(20, 33), Size = O(62, 45)})
	Corner(head, 18)
	circle(head, 13, 17, 12, "Surface"); circle(head, 37, 17, 12, "Surface")
	local chin = Box("Surface", {Parent = head, Position = O(19, 37), Size = O(24, 10)})
	Corner(chin, 5)
	text(disc, 100, 30, 0, 28, "DISCORD", 24, "Text", FontBold).Size = U(1, -110, 0, 28)
	text(disc, 100, 64, 0, 20, "Únete al servidor • Comunidad y soporte", 14, "SubText", Font).Size = U(1, -110, 0, 20)

	---------------- Actualización ----------------
	local region = "--"
	local function update()
		local count, max = #Players:GetPlayers(), Players.MaxPlayers
		vPlayers.Text = count .. " / " .. max
		vMax.Text = max .. " máx"
		vRegion.Text = region .. " • " .. Vexx.Ping .. " ms"
		local e = math.floor(workspace.DistributedGameTime)
		vTime.Text = string.format("%02d:%02d:%02d", e // 3600, (e % 3600) // 60, e % 60)
		local mem, recv = 0, 0
		pcall(function() mem = math.floor(Stats:GetTotalMemoryUsageMb()) end)
		pcall(function() recv = math.floor(Stats.DataReceiveKbps) end)
		vMem.Text = mem .. " MB"
		vPing.Text = Vexx.Ping .. " ms"
		lines[2].Text = string.format("Cuadro: %.1f ms • RAM: %d MB", 1000 / math.max(Vexx.FPS, 1), mem)
		lines[3].Text = string.format("Red: %d KB/s • %d ms", recv, Vexx.Ping)
		lines[4].Text = (Win.GameName or game.Name) .. " • " .. count .. "/" .. max
		lines[5].Text = Vexx.FPS .. " FPS"
	end
	table.insert(ClockFns, update)
	pcall(update)
	task.spawn(function()
		local ok, info = pcall(function() return Service("MarketplaceService"):GetProductInfo(game.PlaceId) end)
		Win.GameName = ok and info and info.Name or game.Name
	end)
	task.spawn(function()
		local ok, c = pcall(function() return Service("LocalizationService"):GetCountryRegionForPlayerAsync(lp) end)
		if ok then region = c end
	end)
end

--// ================================ VENTANA ================================
function Vexx:CreateWindow(cfg)
	cfg = cfg or {}
	local W, H = 1040, 620
	if typeof(cfg.Size) == "Vector2" then W, H = cfg.Size.X, cfg.Size.Y
	elseif typeof(cfg.Size) == "UDim2" then W, H = cfg.Size.X.Offset, cfg.Size.Y.Offset end
	local TabW = cfg.TabWidth or 172
	local compact = TabW <= 80
	local HB = 46 -- alto de la cabecera
	local intro = cfg.Intro ~= false
	local introTime = cfg.IntroTime or .35
	local MinW, MinH = 780, 420
	if cfg.Theme then Vexx:SetTheme(cfg.Theme) end
	Vexx.MenuKeyDefault = cfg.MenuKey and cfg.MenuKey.Name or "RightControl"
	if cfg.Title then Vexx.WatermarkTitle = cfg.Title end
	local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)

	local Win = {Tabs = {}}
	Vexx.Window = Win

	local Root = Frame({Parent = Gui, Position = UDim2.fromOffset(math.floor((vp.X - W) / 2), math.floor((vp.Y - H) / 2)), Size = UDim2.fromOffset(W, H), ZIndex = 2, Visible = not intro})
	local Scale = New("UIScale", {Parent = Root, Scale = 1})
	New("ImageLabel", {Parent = Root, BackgroundTransparency = 1, Position = UDim2.fromOffset(-20, -14), Size = UDim2.new(1, 40, 1, 40), Image = "rbxassetid://6014261993", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = .6, ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0})
	local Main = Box("Background", {Parent = Root, Size = UDim2.fromScale(1, 1), ClipsDescendants = true})
	Corner(Main, 10); Stroke(Main, "Stroke")
	Win.Root, Win.Main, Win.Scale = Root, Main, Scale

	-- Animación de entrada: escala + fundido (una cortina del color del fondo que se desvanece)
	local function playIn()
		local cover = Frame({Parent = Main, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, ZIndex = 95})
		Vexx:Bind(cover, {BackgroundColor3 = "Background"}); Corner(cover, 10)
		Tween(cover, .38, {BackgroundTransparency = 1})
		task.delay(.45, function() cover:Destroy() end)
		Scale.Scale = Vexx.ScaleValue * .95
		Tween(Scale, .45, {Scale = Vexx.ScaleValue}, Enum.EasingStyle.Quint)
	end

	-- Barra de título
	local TitleBar = Frame({Parent = Main, Size = UDim2.new(1, 0, 0, HB)})
	local AppIcon = Box("Accent", {Parent = TitleBar, Position = UDim2.fromOffset(14, 10), Size = UDim2.fromOffset(26, 26)})
	Corner(AppIcon, 7)
	MakeIcon(AppIcon, cfg.Icon or "bolt", 14, nil, "OnAccent")
	local group = Frame({Parent = TitleBar, Position = UDim2.fromOffset(50, 0), Size = UDim2.new(1, -300, 1, 0)})
	New("UIListLayout", {Parent = group, FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 8), SortOrder = LO})
	local TitleLbl = Label({Parent = group, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = cfg.Title or "Vexx", Font = FontBold, TextSize = 14, LayoutOrder = 1})
	local Pill = Box("Elevated", {Parent = group, Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2, Visible = (cfg.SubTitle or "") ~= ""})
	Corner(Pill, 9); Stroke(Pill, "Stroke"); Pad(Pill, 8, 0, 8, 0)
	local SubLbl = Label({Parent = Pill, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = cfg.SubTitle or "", TextSize = 10, Font = FontMed}, "SubText")
	local Crumb = Label({Parent = TitleBar, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -84, .5, 0), Size = UDim2.fromOffset(170, 16), Text = "", TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd}, "SubText")
	Box("Stroke", {Parent = Main, Position = UDim2.fromOffset(0, HB), Size = UDim2.new(1, 0, 0, 1)})
	local function WinButton(icon, off, hoverKey, fn)
		local b = New("TextButton", {Parent = TitleBar, AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -off, .5, 0), Size = UDim2.fromOffset(28, 26), BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false})
		Corner(b, 6)
		local ic = MakeIcon(b, icon, 12, nil, "SubText")
		b.MouseEnter:Connect(function()
			b.BackgroundColor3 = Vexx.Theme[hoverKey]
			Tween(b, .1, {BackgroundTransparency = hoverKey == "Danger" and .15 or 0})
			if ic then ic:SetRole(hoverKey == "Danger" and Color3.new(1, 1, 1) or "Text") end
		end)
		b.MouseLeave:Connect(function()
			Tween(b, .1, {BackgroundTransparency = 1})
			if ic then ic:SetRole("SubText") end
		end)
		b.MouseButton1Click:Connect(fn)
		return b
	end

	-- Sidebar
	Win.TitleBar, Win.TitleGroup, Win.TabWidth, Win.Name = TitleBar, group, TabW, cfg.Title or "Vexx"
	Box("Rail", {Parent = Main, Position = UDim2.fromOffset(0, HB + 1), Size = UDim2.new(0, TabW, 1, -(HB + 1))})
	local Sidebar = Frame({Parent = Main, Position = UDim2.fromOffset(0, HB + 1), Size = UDim2.new(0, TabW, 1, -(HB + 1))})
	Win.SideLine = Box("Stroke", {Parent = Main, Position = UDim2.fromOffset(TabW, HB + 1), Size = UDim2.new(0, 1, 1, -(HB + 1))})
	local PalBtn = New("TextButton", {Parent = Sidebar, Position = UDim2.fromOffset(10, 10), Size = UDim2.new(1, -20, 0, 30), Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = 0})
	Vexx:Bind(PalBtn, {BackgroundColor3 = "Surface"}); Corner(PalBtn, 6); Stroke(PalBtn, "Stroke")
	MakeIcon(PalBtn, "search", 13, {Position = UDim2.fromOffset(17, 15)}, "SubText")
	Label({Parent = PalBtn, Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -80, 1, 0), Text = "Buscar", TextSize = 12}, "SubText")
	Label({Parent = PalBtn, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 0), Size = UDim2.new(0, 40, 1, 0), Text = "Ctrl K", TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right}, "SubText")
	if compact then
		for _, d in ipairs(PalBtn:GetChildren()) do
			if d:IsA("TextLabel") then d.Visible = false elseif d:IsA("Frame") or d:IsA("ImageLabel") then d.Position = UDim2.fromScale(.5, .5) end
		end
		Vexx:Tooltip(PalBtn, "Buscar (Ctrl K)")
	end
	local TabList = New("ScrollingFrame", {Parent = Sidebar, Position = UDim2.fromOffset(0, 50), Size = UDim2.new(1, 0, 1, -112), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new()})
	Pad(TabList, 10, 0, 10, 0)
	New("UIListLayout", {Parent = TabList, Padding = UDim.new(0, 2), SortOrder = LO})
	local lp = Players.LocalPlayer
	local Profile = Frame({Parent = Sidebar, Position = UDim2.new(0, 0, 1, -56), Size = UDim2.new(1, 0, 0, 56)})
	Box("Stroke", {Parent = Profile, Size = UDim2.new(1, 0, 0, 1)})
	local avatar = New("ImageLabel", {Parent = Profile, Position = UDim2.fromOffset(12, 13), Size = UDim2.fromOffset(32, 32), BorderSizePixel = 0, BackgroundTransparency = 0, Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", lp.UserId)})
	Vexx:Bind(avatar, {BackgroundColor3 = "Elevated"})
	New("UICorner", {Parent = avatar, CornerRadius = UDim.new(1, 0)})
	local statusDot = Frame({Parent = Profile, Position = UDim2.fromOffset(35, 36), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 0, ZIndex = 4})
	Vexx:Bind(statusDot, {BackgroundColor3 = "Success"})
	New("UICorner", {Parent = statusDot, CornerRadius = UDim.new(1, 0)})
	local dotStroke = Stroke(statusDot, "Surface"); dotStroke.Thickness = 2
	Label({Parent = Profile, Position = UDim2.fromOffset(54, 12), Size = UDim2.new(1, -62, 0, 16), Text = lp.DisplayName, Font = FontMed, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd})
	local ptime = Label({Parent = Profile, Position = UDim2.fromOffset(54, 29), Size = UDim2.new(1, -62, 0, 14), Text = "", TextSize = 11}, "SubText")
	table.insert(ClockFns, function() ptime.Text = string.format("%s · %d fps · %d ms", os.date("%H:%M"), Vexx.FPS, Vexx.Ping) end)
	if compact then
		for _, d in ipairs(Profile:GetChildren()) do if d:IsA("TextLabel") then d.Visible = false end end
		avatar.Position = UDim2.new(.5, -16, 0, 12)
		statusDot.Position = UDim2.new(.5, 7, 0, 35)
	end
	local pbtn = New("TextButton", {Parent = Profile, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 3})
	pbtn.MouseButton1Click:Connect(function() if Win.HomeTab then Win:SelectTab(Win.HomeTab) end end)

	local Content = Frame({Parent = Main, Position = UDim2.fromOffset(TabW + 1, HB + 1), Size = UDim2.new(1, -(TabW + 1), 1, -(HB + 1)), ClipsDescendants = true})
	local tabOrder = 0
	Win.Sidebar, Win.Content = Sidebar, Content

	function Win:AddTabHeader(text)
		tabOrder += 1
		if compact then
			Box("Stroke", {Parent = TabList, Size = UDim2.new(1, 0, 0, 1), LayoutOrder = tabOrder})
			return
		end
		local l = Label({Parent = TabList, Size = UDim2.new(1, 0, 0, 26), Text = string.upper(text), Font = FontMed, TextSize = 11, LayoutOrder = tabOrder}, "SubText")
		Pad(l, 6, 4, 0, 0)
	end

	function Win:SelectTab(t)
		if type(t) == "number" then t = self.Tabs[t] end
		if not t then return end
		for _, x in ipairs(self.Tabs) do x.Page.Visible = false; x:_setActive(false) end
		t.Page.Visible = true; t:_setActive(true)
		t.Page.Position = UDim2.fromOffset(0, 8)
		Tween(t.Page, .2, {Position = UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Quint)
		self.Current = t
		Crumb.Text = t.TabTitle or ""
	end

	function Win:AddTab(c)
		if type(c) == "string" then c = {Title = c} end
		local tab = setmetatable({_n = 0, TabTitle = c.Title}, Container)
		tabOrder += 1
		local btn = New("TextButton", {Parent = TabList, Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = tabOrder, BorderSizePixel = 0})
		Vexx:Bind(btn, {BackgroundColor3 = "Elevated"}); Corner(btn, 6)
		local bar = Box("Accent", {Parent = btn, AnchorPoint = Vector2.new(0, .5), Position = UDim2.new(0, 0, .5, 0), Size = UDim2.fromOffset(2, 0)})
		Corner(bar, 1)
		local x = 12
		if compact or HasIcon(c.Icon) then
			tab.IconHandle = MakeIcon(btn, HasIcon(c.Icon) and c.Icon or "dot", compact and 18 or 15, {Position = compact and UDim2.fromScale(.5, .5) or UDim2.new(0, 22, .5, 0)}, "SubText")
			x = 40
		end
		local lbl = New("TextLabel", {Parent = btn, BackgroundTransparency = 1, Position = UDim2.fromOffset(x, 0), Size = UDim2.new(1, -x - 6, 1, 0), Text = c.Title, Font = FontMed, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd})
		if compact then lbl.Visible = false; btn.Size = UDim2.new(1, 0, 0, 38); Vexx:Tooltip(btn, c.Title) end
		local page = New("ScrollingFrame", {Parent = Content, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Visible = false})
		Vexx:Bind(page, {ScrollBarImageColor3 = "Stroke"})
		Pad(page, 18, 16, 20, 16)
		New("UIListLayout", {Parent = page, Padding = UDim.new(0, 12), SortOrder = LO})
		local head = Frame({Parent = page, Size = UDim2.new(1, 0, 0, 42), LayoutOrder = 0})
		local hx = 0
		Label({Parent = head, Position = UDim2.fromOffset(hx, 2), Size = UDim2.new(1, -hx, 0, 22), Text = c.Title, Font = FontBold, TextSize = 18})
		Label({Parent = head, Position = UDim2.fromOffset(hx, 25), Size = UDim2.new(1, -hx, 0, 16), Text = c.Description or "", TextSize = 12}, "SubText")
		tab.Frame, tab.Page, tab.Button = page, page, btn
		function tab:_setActive(a)
			self.Active = a
			Tween(btn, .12, {BackgroundTransparency = a and 0 or 1})
			Tween(bar, .15, {Size = UDim2.fromOffset(2, a and 16 or 0)})
			if self.IconHandle then self.IconHandle:SetRole(a and "Accent" or "SubText") end
			lbl.TextColor3 = a and Vexx.Theme.Text or Vexx.Theme.SubText
		end
		Vexx:OnTheme(function() lbl.TextColor3 = tab.Active and Vexx.Theme.Text or Vexx.Theme.SubText end)
		btn.MouseEnter:Connect(function() if not tab.Active then Tween(btn, .1, {BackgroundTransparency = .6}) end end)
		btn.MouseLeave:Connect(function() if not tab.Active then Tween(btn, .1, {BackgroundTransparency = 1}) end end)
		btn.MouseButton1Click:Connect(function() Win:SelectTab(tab) end)
		function tab:Select() Win:SelectTab(tab) end
		table.insert(Win.Tabs, tab)
		Vexx:AddCommand("Navegar", "Ir a " .. c.Title, function() Win:SelectTab(tab) end)
		if #Win.Tabs == 1 then Win:SelectTab(tab) end
		return tab
	end

	-- Dialog
	function Win:Dialog(d)
		local dim = New("TextButton", {Parent = Main, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 70})
		Tween(dim, .15, {BackgroundTransparency = .45})
		local box = Box("Surface", {Parent = dim, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(330, 0), AutomaticSize = Enum.AutomaticSize.Y, Active = true})
		Corner(box, 10); Stroke(box, "Stroke")
		local inner = Frame({Parent = box, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y})
		Pad(inner, 18)
		New("UIListLayout", {Parent = inner, Padding = UDim.new(0, 10), SortOrder = LO})
		Label({Parent = inner, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = d.Title or "", Font = FontBold, TextSize = 15, TextWrapped = true, LayoutOrder = 1})
		Label({Parent = inner, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = d.Content or "", TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, TextSize = 12, LayoutOrder = 2}, "SubText")
		local row = Frame({Parent = inner, Size = UDim2.new(1, 0, 0, 32), LayoutOrder = 3})
		New("UIListLayout", {Parent = row, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = LO})
		local btns = d.Buttons or {{Title = "Aceptar", Primary = true}}
		local n = #btns
		for i, b in ipairs(btns) do
			local bt = New("TextButton", {Parent = row, Size = UDim2.new(1 / n, -8 * (n - 1) / n, 1, 0), LayoutOrder = i, Text = b.Title, Font = FontMed, TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = 0})
			Corner(bt, 6)
			if b.Primary then Vexx:Bind(bt, {BackgroundColor3 = "Accent", TextColor3 = "OnAccent"}) else Vexx:Bind(bt, {BackgroundColor3 = "Elevated", TextColor3 = "Text"}); Stroke(bt, "Stroke") end
			bt.MouseButton1Click:Connect(function()
				dim:Destroy()
				if b.Callback then task.spawn(b.Callback) end
			end)
		end
	end
	function Win:Notify(c) Vexx:Notify(c) end
	function Win:SetTitle(t, s) TitleLbl.Text = t or TitleLbl.Text; if s then SubLbl.Text = s; Pill.Visible = s ~= "" end end

	-- Paleta de comandos
	local Pal = {IsOpen = false}
	do
		local dim = New("TextButton", {Parent = Main, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = .45, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 60, Visible = false})
		local box = Box("Surface", {Parent = dim, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, 56), Size = UDim2.fromOffset(420, 0), AutomaticSize = Enum.AutomaticSize.Y, Active = true})
		Corner(box, 10); Stroke(box, "Stroke")
		New("UIListLayout", {Parent = box, SortOrder = LO})
		local input = New("TextBox", {Parent = box, Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", PlaceholderText = "Escribe un comando…", ClearTextOnFocus = false, Font = Font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1})
		Vexx:Bind(input, {TextColor3 = "Text", PlaceholderColor3 = "SubText"}); Pad(input, 14, 0, 14, 0)
		Box("Stroke", {Parent = box, Size = UDim2.new(1, 0, 0, 1), LayoutOrder = 2})
		local list = New("ScrollingFrame", {Parent = box, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), LayoutOrder = 3})
		Vexx:Bind(list, {ScrollBarImageColor3 = "Stroke"}); Pad(list, 6)
		New("UIListLayout", {Parent = list, SortOrder = LO})
		local results, sel = {}, 1
		local function run(cmd) Pal.Close(); if cmd then task.spawn(cmd.Run) end end
		local function render()
			for _, c in ipairs(list:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
			local q = string.lower(input.Text)
			results = {}
			for _, cmd in ipairs(Vexx.Commands) do
				local hay = string.lower(cmd.Category .. " " .. cmd.Title)
				local ok = true
				for tok in q:gmatch("%S+") do if not hay:find(tok, 1, true) then ok = false; break end end
				if ok then table.insert(results, cmd) end
				if #results >= 40 then break end
			end
			sel = math.clamp(sel, 1, math.max(#results, 1))
			local shown = math.max(#results, 1)
			list.Size = UDim2.new(1, 0, 0, math.min(shown * 34 + 12, 280))
			if #results == 0 then
				Label({Parent = list, Size = UDim2.new(1, 0, 0, 34), Text = "Sin resultados", TextXAlignment = Enum.TextXAlignment.Center}, "SubText")
				return
			end
			for i, cmd in ipairs(results) do
				local b = New("TextButton", {Parent = list, Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = Vexx.Theme.Hover, BackgroundTransparency = i == sel and 0 or 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = i})
				Corner(b, 6)
				Label({Parent = b, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -110, 1, 0), Text = cmd.Title, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd})
				Label({Parent = b, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, 90, 1, 0), Text = cmd.Category, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd}, "SubText")
				b.MouseEnter:Connect(function() sel = i; for _, ob in ipairs(list:GetChildren()) do if ob:IsA("TextButton") then ob.BackgroundTransparency = ob.LayoutOrder == i and 0 or 1 end end end)
				b.MouseButton1Click:Connect(function() run(cmd) end)
			end
			list.CanvasPosition = Vector2.new(0, math.max(0, (sel - 1) * 34 - 100))
		end
		input:GetPropertyChangedSignal("Text"):Connect(function() sel = 1; render() end)
		input.FocusLost:Connect(function(enter) if enter and Pal.IsOpen then run(results[sel]) end end)
		dim.MouseButton1Click:Connect(function() Pal.Close() end)
		function Pal.Open()
			if Pal.IsOpen then return end
			Pal.IsOpen = true; dim.Visible = true
			input.Text = ""; sel = 1; render()
			task.delay(.03, function() input:CaptureFocus(); input.Text = "" end)
		end
		function Pal.Close() Pal.IsOpen = false; dim.Visible = false; pcall(function() input:ReleaseFocus() end) end
		function Pal.Move(d) sel = math.clamp(sel + d, 1, math.max(#results, 1)); render() end
	end
	Win.Palette = Pal
	PalBtn.MouseButton1Click:Connect(function() Pal.Open() end)
	Vexx:Connect(UserInputService.InputBegan, function(i, gpe)
		if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if Pal.IsOpen then
			if i.KeyCode == Enum.KeyCode.Escape then Pal.Close()
			elseif i.KeyCode == Enum.KeyCode.Down then Pal.Move(1)
			elseif i.KeyCode == Enum.KeyCode.Up then Pal.Move(-1) end
			return
		end
		if gpe or not Root.Visible or Vexx.Binding then return end
		if i.KeyCode == Enum.KeyCode.K and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then Pal.Open() end
	end)

	-- Barra flotante al minimizar (arrastrable; un clic restaura)
	local Mini = New("TextButton", {Parent = Gui, AnchorPoint = Vector2.new(.5, 0), Position = UDim2.new(.5, 0, 0, 12), Size = UDim2.fromOffset(190, 36), Text = "", AutoButtonColor = false, BorderSizePixel = 0, Visible = false, ZIndex = 30})
	Vexx:Bind(Mini, {BackgroundColor3 = "Surface"}); Corner(Mini, 8); Stroke(Mini, "Stroke")
	local miniTile = Box("Accent", {Parent = Mini, Position = UDim2.fromOffset(7, 7), Size = UDim2.fromOffset(22, 22)})
	Corner(miniTile, 6)
	MakeIcon(miniTile, cfg.Icon or "bolt", 12, nil, "OnAccent")
	Label({Parent = Mini, Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -70, 1, 0), Text = cfg.Title or "Vexx", Font = FontMed, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd})
	MakeIcon(Mini, "plus", 12, {Position = UDim2.new(1, -18, .5, 0)}, "SubText")
	Vexx:Tooltip(Mini, "Restaurar (arrastra para mover)")
	Mini.MouseEnter:Connect(function() Tween(Mini, .1, {BackgroundColor3 = Vexx.Theme.Elevated}) end)
	Mini.MouseLeave:Connect(function() Tween(Mini, .1, {BackgroundColor3 = Vexx.Theme.Surface}) end)

	local miniFrom, miniPos, miniMoved
	Mini.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			miniFrom, miniPos, miniMoved = UserInputService:GetMouseLocation(), Mini.Position, false
		end
	end)
	Vexx:Connect(UserInputService.InputChanged, function(i)
		if not miniFrom or i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local d = UserInputService:GetMouseLocation() - miniFrom
		if d.Magnitude > 4 then miniMoved = true end
		if not miniMoved then return end
		local screen, half = Gui.AbsoluteSize, Mini.Size.X.Offset / 2
		Mini.Position = UDim2.new(.5, math.clamp(miniPos.X.Offset + d.X, half - screen.X / 2, screen.X / 2 - half), 0, math.clamp(miniPos.Y.Offset + d.Y, 0, screen.Y - Mini.Size.Y.Offset))
	end)
	Vexx:Connect(UserInputService.InputEnded, function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseButton1 or not miniFrom then return end
		miniFrom = nil
		if not miniMoved then Win:Toggle(true) end
	end)

	-- Mostrar / ocultar
	function Win:Toggle(state)
		if Win.Booting then return end
		if state == nil then state = not Root.Visible end
		local was = Root.Visible
		Root.Visible = state
		Mini.Visible = not state and cfg.MinimizeButton ~= false
		if state then
			if not was then playIn() end
		else
			Vexx:ClosePopup(); Pal.Close(); Tip.Visible = false
		end
		Vexx:_updateBlur()
	end
	function Win:Destroy() Vexx:Unload() end

	Vexx:Tooltip(WinButton("minus", 38, "Hover", function() Win:Toggle(false) end), "Minimizar")
	WinButton("close", 8, "Danger", function()
		Win:Dialog({Title = "Cerrar interfaz", Content = "Se descargará la interfaz por completo. ¿Continuar?", Buttons = {
			{Title = "Cancelar"}, {Title = "Cerrar", Primary = true, Callback = function() Vexx:Unload() end},
		}})
	end)

	-- Arrastrar / redimensionar
	local dragStart, startPos, resizeStart, startSize
	TitleBar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragStart = UserInputService:GetMouseLocation(); startPos = Root.Position end
	end)
	local Grip = New("TextButton", {Parent = Main, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -2, 1, -2), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 20, BorderSizePixel = 0})
	for _, p in ipairs({{10, 10}, {6, 10}, {10, 6}, {2, 10}, {6, 6}, {10, 2}}) do
		local d = Frame({Parent = Grip, Position = UDim2.fromOffset(p[1], p[2]), Size = UDim2.fromOffset(2, 2), BackgroundTransparency = .4, ZIndex = 21})
		Vexx:Bind(d, {BackgroundColor3 = "SubText"})
	end
	Grip.MouseButton1Down:Connect(function() resizeStart = UserInputService:GetMouseLocation(); startSize = Root.Size end)
	Vexx:Connect(UserInputService.InputChanged, function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local m, sc = UserInputService:GetMouseLocation(), Scale.Scale
		if dragStart then
			local d = (m - dragStart) / sc
			local screen = Gui.AbsoluteSize
			Root.Position = UDim2.fromOffset(math.floor(math.clamp(startPos.X.Offset + d.X, -Root.Size.X.Offset + 80, screen.X / sc - 80)), math.floor(math.clamp(startPos.Y.Offset + d.Y, 0, screen.Y / sc - 40)))
		elseif resizeStart then
			local d = (m - resizeStart) / sc
			Root.Size = UDim2.fromOffset(2 * math.floor(math.clamp(startSize.X.Offset + d.X, MinW, 1100) / 2), 2 * math.floor(math.clamp(startSize.Y.Offset + d.Y, MinH, 800) / 2))
		end
	end)
	Vexx:Connect(UserInputService.InputEnded, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragStart, resizeStart = nil, nil end
	end)

	Vexx:SetTransparency(Vexx.Transparency)
	if intro then
		Win.Booting = true
		local splash = Frame({Parent = Gui, AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromOffset(300, 92), ZIndex = 40})
		local sScale = New("UIScale", {Parent = splash, Scale = .92})
		New("ImageLabel", {Parent = splash, BackgroundTransparency = 1, Position = UDim2.fromOffset(-20, -14), Size = UDim2.new(1, 40, 1, 40), Image = "rbxassetid://6014261993", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = .5, ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0})
		local sCard = Box("Background", {Parent = splash, Size = UDim2.fromScale(1, 1)})
		Corner(sCard, 10); Stroke(sCard, "Stroke")
		local sTile = Box("Accent", {Parent = sCard, Position = UDim2.fromOffset(18, 16), Size = UDim2.fromOffset(40, 40)})
		Corner(sTile, 10)
		MakeIcon(sTile, cfg.Icon or "bolt", 20, nil, "OnAccent")
		Label({Parent = sCard, Position = UDim2.fromOffset(70, 18), Size = UDim2.new(1, -88, 0, 20), Text = cfg.Title or "Vexx", Font = FontBold, TextSize = 15})
		Label({Parent = sCard, Position = UDim2.fromOffset(70, 40), Size = UDim2.new(1, -88, 0, 14), Text = "Cargando interfaz…", TextSize = 12}, "SubText")
		local sTrack = Box("Elevated", {Parent = sCard, Position = UDim2.fromOffset(18, 70), Size = UDim2.new(1, -36, 0, 4)})
		Corner(sTrack, 2)
		local sFill = Box("Accent", {Parent = sTrack, Size = UDim2.fromScale(0, 1)})
		Corner(sFill, 2)
		Tween(sScale, .35, {Scale = 1}, Enum.EasingStyle.Quint)
		Tween(sFill, introTime, {Size = UDim2.fromScale(1, 1)}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.delay(introTime + .15, function()
			if Vexx.Unloaded or Vexx.Window ~= Win then pcall(function() splash:Destroy() end); return end
			Win.Booting = false
			FadeOut(sCard, .22)
			Tween(sScale, .22, {Scale = 1.05}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			task.delay(.24, function() splash:Destroy() end)
			Root.Visible = true
			playIn()
			Vexx:_updateBlur()
		end)
	else
		playIn()
	end

	function Win:AddHomeTab(hc)
		hc = hc or {}
		local tab = self:AddTab({Title = hc.Title or "Inicio", Icon = "home"})
		self.HomeTab = tab
		Vexx._BuildHome(tab, hc)
		return tab
	end

	--// Pestaña de ajustes integrada
	function Win:AddSettingsTab()
		local tab = self:AddTab({Title = "Ajustes", Icon = "sliders", Description = "Apariencia, interfaz y configuraciones"})
		local ui = tab:AddSection("Apariencia", {Icon = "palette"})
		local accent
		ui:AddDropdown("VexxTheme", {Icon = "palette", Title = "Tema", Description = "Cambia toda la paleta en vivo", Values = ThemeOrder, Default = Vexx.ThemeName, Callback = function(v)
			if v then Vexx:SetTheme(v); if accent then accent:SetValue(Vexx.Theme.Accent, true) end end
		end})
		accent = ui:AddColorPicker("VexxAccent", {Icon = "star", Title = "Color de acento", Default = Vexx.Theme.Accent, Callback = function(c) Vexx:SetAccent(c) end})
		ui:AddSlider("VexxTransparency", {Icon = "eye", Title = "Transparencia", Min = 0, Max = 60, Default = 0, Suffix = "%", Callback = function(v) Vexx:SetTransparency(v / 100) end})
		ui:AddSlider("VexxScale", {Icon = "search", Title = "Escala de la interfaz", Min = 80, Max = 120, Default = 100, Suffix = "%", Callback = function(v) Vexx:SetScale(v / 100) end})
		ui:AddToggle("VexxBlur", {Icon = "layout", Title = "Fondo difuminado", Description = "Aplica blur a la pantalla mientras el menú está abierto", Default = false, Callback = function(v) Vexx:SetBlur(v) end})
		ui:AddToggle("VexxWatermark", {Icon = "activity", Title = "Watermark", Description = "FPS, ping y hora en pantalla", Default = false, Callback = function(v) Vexx:SetWatermark(v) end})
		for _, n in ipairs(ThemeOrder) do
			Vexx:AddCommand("Tema", "Cambiar a " .. n, function() local o = Vexx.Options.VexxTheme; if o then o:SetValue(n) end end)
		end

		ui:AddToggle("VexxActiveList", {Icon = "list", Title = "Lista de activos", Description = "Muestra en pantalla las funciones encendidas", Default = false, Callback = function(v) Vexx:SetActiveList(v) end})

		local it = tab:AddSection("Interfaz", {Icon = "layout"})
		it:AddKeybind("VexxPanicKey", {Icon = "shield", Title = "Tecla de pánico", Description = "Apaga todo; repite para restaurar", Default = "End", Mode = "Press", LockMode = true, Callback = function() Vexx:Panic() end})
		it:AddKeybind("VexxMenuKey", {Icon = "keyboard", Title = "Tecla del menú", Description = "Mostrar / ocultar", Default = Vexx.MenuKeyDefault, Mode = "Press", LockMode = true, Callback = function() Win:Toggle() end})

		local cs = tab:AddSection("Configuraciones", {Icon = "folder"})
		local nameInput = cs:AddInput("VexxCfgName", {Icon = "list", Title = "Nombre", Placeholder = "mi_config", NoSave = true})
		local list = cs:AddDropdown("VexxCfgList", {Icon = "folder", Title = "Guardadas", Values = Vexx:ListConfigs(), AllowNull = true, NoSave = true})
		local function refresh() list:SetValues(Vexx:ListConfigs()) end
		cs:AddButton({Icon = "save", Title = "Guardar", Description = "Usa el nombre escrito o la config seleccionada", ButtonText = "Guardar", Callback = function()
			local name = nameInput.Value ~= "" and nameInput.Value or list.Value
			if not name or name == "" then return Vexx:Notify({Title = "Config", Content = "Indica un nombre.", Type = "warn"}) end
			local ok, err = Vexx:SaveConfig(name)
			Vexx:Notify({Title = "Config", Content = ok and ("Guardada: " .. name) or tostring(err), Type = ok and "success" or "error"})
			refresh()
		end})
		cs:AddButton({Icon = "download", Title = "Cargar", ButtonText = "Cargar", Callback = function()
			local name = list.Value or (nameInput.Value ~= "" and nameInput.Value)
			if not name then return Vexx:Notify({Title = "Config", Content = "Selecciona una config.", Type = "warn"}) end
			local ok, err = Vexx:LoadConfig(name)
			Vexx:Notify({Title = "Config", Content = ok and ("Cargada: " .. name) or tostring(err), Type = ok and "success" or "error"})
		end})
		cs:AddButton({Icon = "trash", Title = "Eliminar", ButtonText = "Eliminar", Callback = function()
			local name = list.Value
			if not name then return end
			Win:Dialog({Title = "Eliminar config", Content = "¿Eliminar \"" .. name .. "\"?", Buttons = {{Title = "Cancelar"}, {Title = "Eliminar", Primary = true, Callback = function()
				Vexx:DeleteConfig(name); list:SetValue(nil, true); refresh()
			end}}})
		end})
		cs:AddToggle("VexxAutoload", {Icon = "bolt", Title = "Autocargar selección", Description = "Se carga con Vexx:LoadAutoload() al ejecutar", NoSave = true, Default = Vexx:GetAutoload() ~= nil, Callback = function(v)
			if v and list.Value then Vexx:SetAutoload(list.Value) elseif not v then Vexx:SetAutoload(nil) end
		end})
		cs:AddButton({Icon = "copy", Title = "Exportar al portapapeles", ButtonText = "Copiar", Callback = function()
			if setclipboard then setclipboard(HttpService:JSONEncode(Vexx:Export())); Vexx:Notify({Title = "Config", Content = "JSON copiado.", Type = "success", Duration = 2})
			else Vexx:Notify({Title = "Config", Content = "setclipboard no disponible.", Type = "error"}) end
		end})
		cs:AddInput("VexxImport", {Icon = "code", Title = "Importar JSON", Description = "Pega el JSON y presiona Enter", Placeholder = "{...}", NoSave = true, Callback = function(txt)
			if txt == "" then return end
			local ok, data = pcall(HttpService.JSONDecode, HttpService, txt)
			if ok then Vexx:Apply(data); Vexx:Notify({Title = "Config", Content = "Importada.", Type = "success", Duration = 2})
			else Vexx:Notify({Title = "Config", Content = "JSON inválido.", Type = "error"}) end
		end})

		local sy = tab:AddSection("Sistema", {Icon = "info"})
		sy:AddParagraph({Icon = "info", Title = "Vexx UI v" .. Vexx.Version, Description = "Ctrl izquierdo + K abre la paleta de comandos. Clic derecho en un Keybind cambia su modo."})
		sy:AddButton({Icon = "power", Title = "Descargar interfaz", ButtonText = "Cerrar", Callback = function()
			Win:Dialog({Title = "Descargar interfaz", Content = "Se eliminará la UI y se desconectarán todos los eventos.", Buttons = {{Title = "Cancelar"}, {Title = "Descargar", Primary = true, Callback = function() Vexx:Unload() end}}})
		end})
		return tab
	end

	return Win
end

function Vexx:Unload()
	if self.Unloaded then return end
	self.Unloaded = true
	pcall(function() self:_shutdown() end)
	for _, c in ipairs(self.Connections) do pcall(function() c:Disconnect() end) end
	self.Connections = {}
	pcall(function() self:ClosePopup() end)
	if Blur then pcall(function() Blur:Destroy() end) end
	pcall(function() Gui:Destroy() end)
	if genv.VexxUI == self then genv.VexxUI = nil end
end

--// ============================================================================
--//                              EJEMPLO DE USO
--//     (borra desde aquí hasta "return Vexx" si solo quieres la librería)
--// ============================================================================
local lp = Players.LocalPlayer
local console
local function log(t, l) if console then console:Log(t, l) end end
local function hum() local c = lp.Character; return c and c:FindFirstChildOfClass("Humanoid") end

local Window = Vexx:CreateWindow({
	Title = "Vexx", SubTitle = "v" .. Vexx.Version, Icon = "bolt", Size = Vector2.new(900, 600), TabWidth = 172,
	Theme = "Original", MenuKey = Enum.KeyCode.RightControl,
})

Window:AddHomeTab({Discord = nil}) -- pon tu código de invitación: {Discord = "abc123"}
Window:AddTabHeader("Funciones")

--// ---------------- JUGADOR ----------------
task.wait() -- reparte la carga
local Player = Window:AddTab({Title = "Jugador", Icon = "user", Description = "Movimiento y utilidades del personaje"})
local mv = Player:AddSection("Movimiento", {Icon = "move"})
local speedOn, speedVal, jumpOn, jumpVal, infJump, afk = false, 50, false, 100, false, true

local speedT = mv:AddToggle("SpeedOn", {Icon = "bolt", Title = "Velocidad", Description = "Sobrescribe WalkSpeed mientras esté activo", Tooltip = "Tiene un atajo de teclado a la derecha", Callback = function(v)
	speedOn = v
	if not v then local h = hum(); if h then h.WalkSpeed = 16 end end
	log("Velocidad " .. (v and "activada" or "desactivada"), v and "success" or "info")
end})
speedT:AddKeybind("SpeedKey", {Default = "X", Mode = "Toggle"})
mv:AddSlider("SpeedVal", {Icon = "activity", Title = "Valor de velocidad", Min = 16, Max = 200, Default = 50, Callback = function(v) speedVal = v end})

local jumpT = mv:AddToggle("JumpOn", {Icon = "upload", Title = "Salto", Description = "Sobrescribe JumpPower mientras esté activo", Callback = function(v)
	jumpOn = v
	if not v then local h = hum(); if h then h.UseJumpPower = true; h.JumpPower = 50 end end
	log("Salto " .. (v and "activado" or "desactivado"), v and "success" or "info")
end})
jumpT:AddKeybind("JumpKey", {Default = "None", Mode = "Toggle"})
mv:AddSlider("JumpVal", {Icon = "activity", Title = "Valor de salto", Min = 50, Max = 300, Default = 100, Callback = function(v) jumpVal = v end})
mv:AddToggle("InfJump", {Icon = "chevron", Title = "Salto infinito", Description = "Permite saltar en el aire", Callback = function(v) infJump = v; log("Salto infinito: " .. tostring(v)) end})

Vexx:Connect(RunService.Heartbeat, function()
	local h = hum()
	if not h then return end
	if speedOn then h.WalkSpeed = speedVal end
	if jumpOn then h.UseJumpPower = true; h.JumpPower = jumpVal end
end)
Vexx:Connect(UserInputService.JumpRequest, function()
	local h = hum()
	if infJump and h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

local ut = Player:AddSection("Utilidades", {Icon = "sliders"})
ut:AddToggle("AntiAFK", {Icon = "clock", Title = "Anti-AFK", PanicSafe = true, Description = "Evita la desconexión por inactividad", Default = true, Callback = function(v) afk = v end})
local VU = Service("VirtualUser")
Vexx:Connect(lp.Idled, function()
	if afk then pcall(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()) end) end
end)
ut:AddButton({Icon = "refresh", Title = "Reconectar", Description = "Vuelve a unirte a este mismo juego", ButtonText = "Reconectar", Callback = function()
	Window:Dialog({Title = "Reconectar", Content = "Se intentará unirte de nuevo al juego actual.", Buttons = {
		{Title = "Cancelar"},
		{Title = "Reconectar", Primary = true, Callback = function() pcall(function() Service("TeleportService"):Teleport(game.PlaceId, lp) end) end},
	}})
end})

--// ---------------- VISUAL ----------------
task.wait() -- reparte la carga
local Visual = Window:AddTab({Title = "Visual", Icon = "eye", Description = "Cámara e iluminación"})
local cam = Visual:AddSection("Cámara", {Icon = "camera"})
local fovOn, fovVal = false, 90
cam:AddToggle("FovOn", {Icon = "camera", Title = "Campo de visión", Description = "Fuerza el FOV de la cámara", Callback = function(v)
	fovOn = v
	if not v and workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView = 70 end
end})
cam:AddSlider("FovVal", {Icon = "eye", Title = "Valor de FOV", Min = 40, Max = 120, Default = 90, Suffix = "°", Callback = function(v) fovVal = v end})
Vexx:Connect(RunService.RenderStepped, function()
	local c = workspace.CurrentCamera
	if fovOn and c then c.FieldOfView = fovVal end
end)

local lit = Visual:AddSection("Iluminación", {Icon = "star"})
local fb = {on = false, color = Color3.fromRGB(200, 200, 200)}
local orig = {Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd, GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient}
local function applyFB()
	if fb.on then
		Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows = 2, 14, 1e5, false
		Lighting.Ambient, Lighting.OutdoorAmbient = fb.color, fb.color
	else
		for k, v in pairs(orig) do Lighting[k] = v end
	end
end
local fbT = lit:AddToggle("Fullbright", {Icon = "star", Title = "Fullbright", Description = "Ilumina todo el mapa. El selector de la derecha cambia el tono", Callback = function(v)
	fb.on = v; applyFB(); log("Fullbright " .. (v and "activado" or "desactivado"))
end})
fbT:AddColorPicker("FullbrightColor", {Default = fb.color, Callback = function(c) fb.color = c; if fb.on then applyFB() end end})

local tgSec = Visual:AddSection("Objetivo", {Icon = "target"})
-- Selector de parte a targetear (clic en el avatar o dropdown). El callback recibe {Part, Size, Occluded, Visible, Split}.
local targetPreview = tgSec:AddPreview("Target", {
	Title = "Parte objetivo", Height = 240, DefaultPart = "Head", Default = .5,
	DefaultOccluded = Color3.fromRGB(150, 255, 60), DefaultVisible = Color3.fromRGB(0, 205, 255),
	Callback = function(s) log("Target Part: " .. tostring(s.Part)) end,
})

--// ---------------- COMPONENTES ----------------
task.wait() -- reparte la carga
local Comp = Window:AddTab({Title = "Componentes", Icon = "layout", Description = "Todos los elementos disponibles"})
local c1 = Comp:AddSection("Botones y texto", {Icon = "list"})
c1:AddParagraph({Icon = "info", Title = "Párrafo", Content = "Texto descriptivo con varias líneas. Úsalo para explicar secciones o avisos."})
c1:AddButton({Icon = "bell", Title = "Notificación", Description = "Toast con icono y barra de progreso", ButtonText = "Probar", Callback = function()
	Vexx:Notify({Title = "Vexx", Content = "Todo funciona correctamente.", Type = "success", Duration = 4})
end})
c1:AddButton({Icon = "alert", Title = "Diálogo", Description = "Ventana de confirmación", ButtonText = "Abrir", Callback = function()
	Window:Dialog({Title = "Confirmación", Content = "¿Quieres continuar con la acción?", Buttons = {{Title = "Cancelar"}, {Title = "Continuar", Primary = true, Callback = function() log("Diálogo aceptado", "success") end}}})
end})

local c2 = Comp:AddSection("Selección", {Icon = "sliders"})
c2:AddToggle("DemoToggle", {Icon = "bolt", Title = "Toggle simple", Description = "Interruptor con callback", Callback = function(v) log("DemoToggle: " .. tostring(v)) end})
c2:AddDropdown("DemoDrop", {Icon = "shield", Title = "Dropdown", Values = {"Normal", "Agresivo", "Sigiloso"}, Default = "Normal", Callback = function(v) log("Modo: " .. tostring(v)) end})
c2:AddDropdown("DemoMulti", {Icon = "target", Title = "Selección múltiple", Values = {"Jugadores", "NPCs", "Items", "Vehículos"}, Multi = true, Default = {"Jugadores"}, Callback = function(v) log("Multi: " .. HttpService:JSONEncode(v)) end})
c2:AddSegmented("DemoSeg", {Icon = "flag", Title = "Prioridad", Values = {"Baja", "Media", "Alta"}, Default = "Media", Callback = function(v) log("Prioridad: " .. tostring(v)) end})
c2:AddSlider("DemoSlider", {Icon = "activity", Title = "Slider", Description = "Arrastra o escribe el valor", Min = 0, Max = 100, Default = 40, Suffix = "%", Callback = function(v) log("Slider: " .. v) end})

local c3 = Comp:AddSection("Entradas", {Icon = "keyboard"})
c3:AddInput("DemoInput", {Icon = "code", Title = "Texto", Placeholder = "Escribe y pulsa Enter", Callback = function(t) log("Input: " .. t) end})
c3:AddInput("DemoNum", {Icon = "chart", Title = "Número", Numeric = true, Default = "10", Callback = function(t) log("Número: " .. t) end})
c3:AddInput("DemoNotes", {Icon = "list", Title = "Notas", Multiline = true, Height = 70, Placeholder = "Texto multilínea…"})
c3:AddKeybind("DemoKey", {Icon = "keyboard", Title = "Atajo", Description = "Clic: asignar · Clic derecho: cambiar modo", Default = "F", Mode = "Toggle", Callback = function(st) log("Keybind: " .. tostring(st)) end})

local c4 = Comp:AddSection("Colores y estado", {Icon = "palette"})
c4:AddColorPicker("DemoColor", {Icon = "palette", Title = "Color", Default = Color3.fromRGB(96, 165, 250), Callback = function(c) log("Color: " .. Hex(c)) end})
c4:AddColorPicker("DemoColorA", {Icon = "brush", Title = "Color con alpha", Description = "Slider de transparencia y modo arcoíris", Default = Color3.fromRGB(255, 80, 120), Transparency = 0})
local prog = c4:AddProgress("DemoProgress", {Icon = "download", Title = "Progreso", Default = 0})
c4:AddButton({Icon = "play", Title = "Simular progreso", ButtonText = "Iniciar", Callback = function()
	task.spawn(function() for i = 0, 100, 5 do prog:SetValue(i); task.wait(.05) end end)
end})

Window:AddTabHeader("Sistema")
task.wait() -- reparte la carga
local Logs = Window:AddTab({Title = "Registro", Icon = "terminal", Description = "Consola interna"})
console = Logs:AddConsole({Icon = "terminal", Title = "Consola", Description = "Log interno con niveles", Height = 220})
console:Log("Vexx inicializado", "success")
Logs:AddButton({Icon = "plus", Title = "Añadir línea", ButtonText = "Log", Callback = function() console:Log("Evento a las " .. os.date("%H:%M:%S")) end})

Window:AddSettingsTab()
Window:SelectTab(1)

Vexx:LoadAutoload()
Vexx:Notify({Title = "Vexx UI", Content = "Cargada. Tecla del menú: RightControl · Paleta: LCtrl+K", Type = "info", Duration = 5})

return Vexx

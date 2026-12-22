local Vexx = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vixx77/VexxUI/main/Vexx_UI.luau"))()

local Window = Vexx:CreateWindow({
	Title = "Vexx Example",
	SubTitle = "v" .. Vexx.Version,
	Icon = "bolt",
	Theme = "Original",
	MenuKey = Enum.KeyCode.Insert,
	Size = Vector2.new(900, 600),
})

local function log(name)
	return function(...) print("[Vexx]", name, ...) end
end

Window:AddHomeTab({ Discord = nil }) -- código de invitación, ej. "abc123"
Window:AddTabHeader("General")

---------------- Controles ----------------
local Main = Window:AddTab({ Title = "Controles", Icon = "sliders", Description = "Elementos básicos" })

local Basic = Main:AddSection("Básicos", { Icon = "list" })
Basic:AddLabel("Esto es un Label")
Basic:AddParagraph({ Title = "Paragraph", Description = "Texto largo de explicación.", Icon = "info" })
Basic:AddDivider()
Basic:AddButton({
	Title = "Button",
	ButtonText = "Probar",
	Tooltip = "Muestra una notificación",
	Callback = function()
		Vexx:Notify({ Title = "OK", Content = "Botón pulsado", Type = "success" })
	end,
})

local Toggle = Basic:AddToggle("DemoToggle", { Title = "Toggle con extras", Callback = log("toggle") })
Toggle:AddKeybind("DemoToggleKey", { Default = "E", Mode = "Toggle" })
Toggle:AddColorPicker("DemoToggleColor", { Default = Color3.fromRGB(0, 205, 255), Callback = log("color") })

Basic:AddToggle("DemoSafe", { Title = "Toggle protegido", Description = "La tecla de pánico no lo apaga", PanicSafe = true, Callback = log("safe") })
Basic:AddSlider("DemoSlider", { Title = "Slider", Min = 0, Max = 100, Default = 50, Suffix = "%", Callback = log("slider") })
Basic:AddDropdown("DemoDropdown", { Title = "Dropdown", Values = { "Uno", "Dos", "Tres" }, Default = "Uno", Callback = log("dropdown") })
Basic:AddDropdown("DemoMulti", {
	Title = "Dropdown múltiple",
	Values = { "A", "B", "C" },
	Default = { "A" },
	Multi = true,
	Callback = function(selected)
		for name in pairs(selected) do print("[Vexx] multi", name) end
	end,
})
Basic:AddSegmented("DemoSegmented", { Title = "Segmented", Values = { "Legit", "Normal", "Rage" }, Default = "Legit", Callback = log("segmented") })

local Entry = Main:AddSection("Entrada", { Icon = "keyboard" })
Entry:AddInput("DemoInput", { Title = "Input", Placeholder = "Escribe algo", Callback = log("input") })
Entry:AddInput("DemoNumber", { Title = "Input numérico", Numeric = true, MaxLength = 6, Callback = log("number") })
Entry:AddInput("DemoNotes", { Title = "Input multilínea", Multiline = true, Height = 70 })
Entry:AddKeybind("DemoKeybind", { Title = "Keybind", Default = "F", Mode = "Hold", Callback = log("keybind") })
Entry:AddColorPicker("DemoPicker", { Title = "ColorPicker", Default = Color3.fromRGB(255, 80, 80), Transparency = 0 })

---------------- Visual ----------------
local Visual = Window:AddTab({ Title = "Visual", Icon = "eye", Description = "Estadísticas, consola y preview" })

local Grid = Visual:AddStatGrid({
	{ Key = "clicks", Title = "Clics", Value = 0, Icon = "cursor" },
	{ Key = "state", Title = "Estado", Value = "Listo", Icon = "checkcircle" },
}, 2)

local Progress = Visual:AddProgress("DemoProgress", { Title = "Progress" })
local Console = Visual:AddConsole({ Title = "Console", Height = 120 })
local clicks = 0

Visual:AddButton({
	Title = "Actualizar datos",
	Callback = function()
		clicks += 1
		Grid:Set("clicks", clicks)
		Progress:SetValue((clicks * 10) % 110)
		Console:Log("Clic número " .. clicks, "success")
	end,
})

Visual:AddPreview("DemoTarget", {
	Title = "Preview / Target Part",
	DefaultPart = "Head",
	Callback = function(data) print("[Vexx] target", data.Part, data.Size) end,
})

---------------- Extras ----------------
local Extra = Window:AddTab({ Title = "Extras", Icon = "star", Description = "Diálogos y notificaciones" })

Extra:AddHero()
Extra:AddButton({
	Title = "Diálogo",
	Callback = function()
		Window:Dialog({
			Title = "Confirmar",
			Content = "¿Quieres continuar?",
			Buttons = {
				{ Title = "Cancelar" },
				{ Title = "Aceptar", Primary = true, Callback = log("aceptado") },
			},
		})
	end,
})

for _, kind in ipairs({ "info", "success", "warn", "error" }) do
	Extra:AddButton({
		Title = "Notificación " .. kind,
		Callback = function()
			Vexx:Notify({ Title = kind, Content = "Ejemplo de notificación", Type = kind })
		end,
	})
end

Vexx:AddCommand("Extras", "Saludar", function() Vexx:Notify("Hola") end)
Vexx:SetWatermark(true, "Vexx Example")

---------------- Ajustes (siempre al final) ----------------
Window:AddSettingsTab() -- necesario para la tecla del menú
Window:SelectTab(1)
Vexx:LoadAutoload()

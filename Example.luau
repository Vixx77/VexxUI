local Vexx = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vixx77/VexxUI/main/Vexx_UI.luau"))()

local Window = Vexx:CreateWindow({
	Title = "Vexx Example",
	SubTitle = "v" .. Vexx.Version,
	Icon = "bolt",
	Theme = "Original", -- también "Dark", "Darker", "Aqua", "Rose"
	MinimizeKey = Enum.KeyCode.Insert, -- o MenuKey
	Size = Vector2.new(900, 600),
	Acrylic = false, -- true activa el difuminado (consume más GPU)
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
		Vexx:Notify({ Title = "OK", Content = "Botón pulsado", SubContent = "Texto secundario", Type = "success" })
	end,
})

local Toggle = Basic:AddToggle("DemoToggle", { Title = "Toggle con extras" })
Toggle:OnChanged(log("toggle")) -- se ejecuta también al registrarlo
Toggle:AddKeybind("DemoToggleKey", { Default = "MouseMiddle", Mode = "Toggle" })
Toggle:AddColorPicker("DemoToggleColor", { Default = Color3.fromRGB(0, 205, 255), Callback = log("color") })

Basic:AddToggle("DemoSafe", { Title = "Toggle protegido", Description = "La tecla de pánico no lo apaga", PanicSafe = true, Callback = log("safe") })
Basic:AddSlider("DemoSlider", { Title = "Slider", Min = 0, Max = 100, Default = 50, Rounding = 1, Suffix = "%", Callback = log("slider") })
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
Basic:AddSegmented("DemoSegmented", { Title = "Segmented", Values = { "Bajo", "Medio", "Alto" }, Default = "Bajo", Callback = log("segmented") })

local Entry = Main:AddSection("Entrada", { Icon = "keyboard" })
Entry:AddInput("DemoInput", { Title = "Input", Placeholder = "Escribe y pulsa Enter", Callback = log("input") })
Entry:AddInput("DemoNumber", { Title = "Input numérico", Numeric = true, MaxLength = 6, Finished = false, Callback = log("number") })
Entry:AddInput("DemoNotes", { Title = "Input multilínea", Multiline = true, Height = 70 })

local Keybind = Entry:AddKeybind("DemoKeybind", {
	Title = "Keybind (teclado o ratón)",
	Default = "MouseRight", -- "F", "MouseLeft", "MouseRight", "MouseMiddle"
	Mode = "Hold", -- "Toggle", "Hold", "Always"
	Callback = log("keybind"),
	ChangedCallback = log("nueva tecla"),
})
Keybind:OnClick(function() print("[Vexx] estado", Keybind:GetState()) end)

local Picker = Entry:AddColorpicker("DemoPicker", { Title = "ColorPicker", Default = Color3.fromRGB(255, 80, 80), Transparency = 0 })
Entry:AddButton({
	Title = "Cambiar color y tecla por código",
	Callback = function()
		Picker:SetValueRGB(Color3.fromRGB(80, 200, 130), 0.25)
		Keybind:SetValue("Q", "Toggle")
	end,
})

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

Extra:AddButton({
	Title = "Notificación persistente",
	Description = "Se cierra sola por código a los 8 s",
	Callback = function()
		local note = Vexx:Notify({ Title = "Fija", Content = "Clic para cerrar", Duration = false })
		task.delay(8, note.Close)
	end,
})
Extra:AddToggle("DemoTransparent", { Title = "Ventana translúcida", Callback = function(v) Vexx:ToggleTransparency(v) end })
Extra:AddButton({ Title = "Ocultar ventana", Callback = function() Window:Toggle(false) end })

Vexx:AddCommand("Extras", "Saludar", function() Vexx:Notify("Hola") end)
Vexx:OnUnload(function() print("[Vexx] interfaz descargada") end)
Vexx:SetWatermark(true, "Vexx Example")

---------------- Ajustes (siempre al final) ----------------
Window:AddSettingsTab() -- necesario para la tecla del menú
Window:SelectTab(1)
Vexx:LoadAutoload()

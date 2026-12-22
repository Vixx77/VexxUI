# Vexx UI

Librería de interfaz en Luau para ejecutores de PC. **Versión 4.1.0.**

## Carga

```lua
local Vexx = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vixx77/VexxUI/main/Vexx_UI.luau"))()
```

## Inicio rápido

```lua
local Window = Vexx:CreateWindow({
    Title = "Mi Hub",
    SubTitle = "v1.0",
    MenuKey = Enum.KeyCode.Insert,
})

local Tab = Window:AddTab({ Title = "Main", Icon = "home" })

Tab:AddButton({
    Title = "Hola",
    Callback = function()
        Vexx:Notify({ Title = "OK", Content = "Funciona", Type = "success" })
    end,
})

Window:AddSettingsTab() -- activa la tecla del menú
Vexx:LoadAutoload()     -- llamar al final, con todos los elementos creados
```

`MenuKey` solo funciona si llamas a `Window:AddSettingsTab()`.

## Ventana

```lua
local Window = Vexx:CreateWindow({
    Title = "Mi Hub",
    SubTitle = "v1.0",
    Icon = "bolt",
    Theme = "Original",
    MenuKey = Enum.KeyCode.Insert,
    Size = Vector2.new(900, 600),
    TabWidth = 172,        -- 80 o menos = barra solo con iconos
    Intro = true,
    IntroTime = 0.35,
    MinimizeButton = true, -- barra flotante al minimizar
})
```

Temas: `Original`, `Paper`, `Ink`, `Graphite`, `Obsidian`, `Midnight`, `Nord`, `Ocean`, `Forest`, `Mocha`, `Dracula`, `Amethyst`, `Crimson`, `Sakura`, `Arctic`, `Light`.

## Pestañas

```lua
Window:AddTabHeader("General")

local Tab = Window:AddTab({ Title = "Main", Icon = "home", Description = "Funciones principales" })
local Home = Window:AddHomeTab({ Title = "Inicio", Discord = "abc123" }) -- dashboard
local Settings = Window:AddSettingsTab() -- temas, configs y teclas

Window:SelectTab(Tab) -- también acepta un índice: Window:SelectTab(1)
Tab:Select()
```

## Control de la ventana

```lua
Window:Toggle()          -- alterna
Window:Toggle(false)     -- oculta (se ignora durante la intro)
Window:SetTitle("Nuevo título", "subtítulo")
Window:Notify({ Content = "Desde la ventana" })
Window.Palette.Open()    -- paleta de comandos (Ctrl izquierdo + K)
Window:Destroy()         -- descarga toda la librería
```

## Diálogo

```lua
Window:Dialog({
    Title = "Confirmar",
    Content = "¿Seguro que quieres continuar?",
    Buttons = {
        { Title = "Cancelar" },
        { Title = "Aceptar", Primary = true, Callback = function() print("ok") end },
    },
})
```

## Elementos

Se crean sobre una pestaña o una sección. La mayoría acepta `Title`, `Description`, `Icon` y `Tooltip`. El primer argumento (id) registra el valor en `Vexx.Flags` y `Vexx.Options`, y permite guardarlo en configs.

### Sección, texto y separador

```lua
local Section = Tab:AddSection("Combate", { Icon = "sword", Collapsed = false })
Section:AddLabel("Dentro de la sección")
Section:SetCollapsed(true)

Tab:AddParagraph({ Title = "Aviso", Description = "Texto largo de explicación.", Icon = "info" })
Tab:AddDivider()
```

### Button

```lua
local Button = Tab:AddButton({
    Title = "Acción",
    ButtonText = "Ejecutar",
    ButtonWidth = 84,
    Callback = function() print("clic") end,
})

Button:SetButtonText("Otra vez")
Button:Fire()
```

### Toggle

```lua
local Toggle = Tab:AddToggle("AutoFarm", {
    Title = "Auto Farm",
    Default = false,
    PanicSafe = false, -- true = la tecla de pánico no lo apaga
    Callback = function(state) print(state) end,
})

Toggle:SetValue(true)
Toggle:SetValue(false, true) -- true = sin disparar el callback

-- Extras en la misma fila
Toggle:AddKeybind("FarmKey", { Default = "E", Mode = "Toggle" })
Toggle:AddColorPicker("FarmColor", {
    Default = Color3.fromRGB(0, 205, 255),
    Callback = function(color) print(color) end,
})
```

### Slider

```lua
local Slider = Tab:AddSlider("Speed", {
    Title = "Velocidad",
    Min = 16,
    Max = 200,
    Default = 16,
    Step = 1, -- o Rounding = 2 para decimales
    Suffix = " st",
    Callback = function(value) print(value) end,
})

Slider:SetValue(50)
```

### Dropdown

```lua
local Dropdown = Tab:AddDropdown("Weapon", {
    Title = "Arma",
    Values = { "Espada", "Arco", "Hacha" },
    Default = "Espada",
    AllowNull = false,
    Searchable = true, -- el buscador aparece con más de 8 opciones
    Callback = function(value) print(value) end,
})

Dropdown:SetValue("Arco")
Dropdown:SetValues({ "Lanza", "Daga" })

Tab:AddDropdown("Targets", {
    Title = "Objetivos",
    Values = { "NPC", "Jugadores", "Bosses" },
    Default = { "NPC" },
    Multi = true,
    Callback = function(selected)
        for name in pairs(selected) do print(name) end
    end,
})
```

### Input

```lua
local Input = Tab:AddInput("Nick", {
    Title = "Nombre",
    Placeholder = "Escribe aquí",
    Default = "",
    Numeric = false,
    MaxLength = 20,
    Finished = true, -- false = callback en cada tecla
    Callback = function(text, enterPressed) print(text, enterPressed) end,
})

Input:SetValue("Victor")

Tab:AddInput("Notes", { Title = "Notas", Multiline = true, Height = 80 })
```

### Keybind

```lua
local Keybind = Tab:AddKeybind("Fly", {
    Title = "Volar",
    Default = "F",    -- nombre del KeyCode, o "None"
    Mode = "Toggle",  -- Toggle, Hold, Press, Always
    LockMode = false, -- true = el clic derecho no cambia el modo
    Callback = function(state) print(state) end,
})

Keybind:SetValue("G")
Keybind:SetMode("Hold")
print(Keybind:GetState())
```

### ColorPicker

```lua
local Picker = Tab:AddColorPicker("Fov", {
    Title = "Color FOV",
    Default = Color3.fromRGB(255, 80, 80),
    Transparency = 0, -- omitir para no mostrar la barra alfa
    RainbowSpeed = 0.25,
    Callback = function(color, transparency) print(color, transparency) end,
})

Picker:SetValue(Color3.new(0, 1, 0))
Picker:SetRainbow(true) -- el callback se dispara cada frame
```

### Segmented y Progress

```lua
local Mode = Tab:AddSegmented("Mode", {
    Title = "Modo",
    Values = { "Legit", "Normal", "Rage" },
    Default = "Legit",
    Callback = function(value) print(value) end,
})
Mode:SetValue("Rage")

local Progress = Tab:AddProgress("Load", { Title = "Progreso", Min = 0, Max = 100, Default = 0 })
Progress:SetValue(75)
```

### Console

```lua
local Console = Tab:AddConsole({ Title = "Registro", Height = 140, MaxLines = 100 })

Console:Log("Mensaje normal")
Console:Log("Correcto", "success")
Console:Log("Cuidado", "warn")
Console:Log("Falló", "error")
Console:Clear()
```

### StatGrid y Hero

```lua
local Grid = Tab:AddStatGrid({
    { Key = "kills", Title = "Kills", Value = 0, Icon = "target" },
    { Key = "coins", Title = "Monedas", Value = 0, Icon = "star" },
}, 2) -- columnas
Grid:Set("kills", 10)

Tab:AddHero() -- tarjeta de perfil
```

### Preview / Target Part

`AddTargetPreview` es un alias. Solo es la interfaz de selección: la lógica va en tu callback.

```lua
local Preview = Tab:AddPreview("Target", {
    Title = "Vista previa",
    Height = 240,
    DefaultPart = "Head",
    Default = 0.5, -- tamaño
    Min = 0,
    Max = 5,
    Step = 0.25,
    DefaultOccluded = Color3.fromRGB(150, 255, 60),
    DefaultVisible = Color3.fromRGB(0, 205, 255),
    Split = true,
    AutoRotate = true,
    Callback = function(data)
        print(data.Part, data.Size, data.Occluded, data.Visible, data.Split)
    end,
})

Preview:SetPart("Head")
Preview:Refresh()
print(Preview:Get().Part)
```

## Métodos comunes

Aplican a los elementos con id, además de Button, Paragraph y Console.

```lua
Toggle:OnChanged(function(value) print(value) end)
Toggle:SetTitle("Nuevo título")
Toggle:SetDesc("Nueva descripción")
Toggle:SetVisible(true)
Toggle:SetEnabled(false) -- bloquea el elemento
Toggle:Track(game:GetService("RunService").Heartbeat:Connect(function() end))
Toggle:Destroy()         -- desconecta también lo registrado con Track
```

## Leer valores

```lua
print(Vexx.Flags.Speed)
Vexx.Options.Speed:SetValue(100)
```

## Notificaciones

```lua
Vexx:Notify("Texto rápido")

Vexx:Notify({
    Title = "Título",
    Content = "Mensaje",
    Type = "success", -- info, success, warn, error
    Duration = 4,
    Icon = "bell",
})
```

## Apariencia

```lua
Vexx:SetTheme("Midnight")
Vexx:SetAccent(Color3.fromRGB(255, 120, 80))
Vexx:SetTransparency(0.2) -- 0 a 1
Vexx:SetScale(1.1)
Vexx:SetBlur(true)
Vexx:SetWatermark(true, "Mi Hub")
```

## Configs

Requiere funciones de archivos en el ejecutor (`writefile`, `readfile`, etc.).

```lua
Vexx:SaveConfig("legit")
Vexx:LoadConfig("legit")
Vexx:DeleteConfig("legit")
print(table.concat(Vexx:ListConfigs(), ", "))

Vexx:SetAutoload("legit")
print(Vexx:GetAutoload())
Vexx:LoadAutoload()
Vexx:SetAutoload(nil)

local data = Vexx:Export() -- tabla con los valores
Vexx:Apply(data)
```

Usa `NoSave = true` en un elemento para excluirlo, y `Vexx.ConfigFolder = "MiHub"` para cambiar la carpeta.

## Tecla de pánico

Con la pestaña de ajustes, `End` (configurable) apaga los toggles activos; al repetirla los restaura. Los que tengan `PanicSafe = true` no se tocan.

## Comandos e iconos

```lua
Vexx:AddCommand("Utilidad", "Saludar", function() print("hola") end)

-- Icono propio, con coordenadas de 0 a 1: line, fill, rect, circle, dot
Vexx:AddIcon("cruz", function(b)
    b.line(0.5, 0.1, 0.5, 0.9)
    b.line(0.1, 0.5, 0.9, 0.5)
end)
```

También puedes usar un asset como icono: `Icon = "rbxassetid://ID"`.

## Utilidades

```lua
-- Conexión que se desconecta al descargar la librería
Vexx:Connect(game:GetService("RunService").Heartbeat, function(dt) end)

-- Se ejecuta ahora y en cada cambio de tema
Vexx:OnTheme(function() print(Vexx.Theme.Accent) end)

-- Sobre tus propios objetos de UI
local frame = Instance.new("Frame")
frame.Parent = Vexx.Gui
Vexx:Bind(frame, { BackgroundColor3 = "Surface" })
Vexx:Tooltip(frame, "Texto de ayuda")

local popup = Vexx:OpenPopup(frame, 200, 100, function() print("cerrado") end)
Vexx:ClosePopup()
frame:Destroy()

print(Vexx.Version, Vexx.FPS, Vexx.Ping)
```

## Descargar

```lua
Vexx:Unload()
```

## Créditos

Iconos [Lucide](https://lucide.dev), mediante [latte-soft/lucide-roblox](https://github.com/latte-soft/lucide-roblox).

# Vexx UI

Librería de interfaz en Luau para scripts de cliente en PC. Un solo archivo, con dashboard, temas en vivo, configuraciones guardables y paleta de comandos.

**Versión:** 4.1.0

## Características

- Dashboard de inicio: perfil, estado del ejecutor, datos del servidor, FPS, ping, memoria y Discord
- 16 temas con contraste ajustado automáticamente y color de acento personalizable
- Paleta de comandos (`Ctrl izquierdo + K`)
- Configuraciones guardables, con autocarga
- Notificaciones, diálogos, tooltips y marca de agua
- Ventana arrastrable, redimensionable y minimizable
- Escala, transparencia y desenfoque ajustables
- Iconos Lucide

**Temas:** Original, Paper, Ink, Graphite, Obsidian, Midnight, Nord, Ocean, Forest, Mocha, Dracula, Amethyst, Crimson, Sakura, Arctic y Light.

## Componentes

| Método | Descripción |
|---|---|
| `AddSection` | Sección plegable |
| `AddParagraph`, `AddLabel`, `AddDivider` | Texto y separadores |
| `AddButton` | Botón |
| `AddToggle` | Interruptor, admite keybind y selector de color |
| `AddSlider` | Deslizador con entrada numérica |
| `AddDropdown` | Lista simple o múltiple |
| `AddSegmented` | Selector por segmentos |
| `AddInput` | Texto, número o multilínea |
| `AddKeybind` | Atajo de teclado con modos |
| `AddColorPicker` | Color, transparencia y arcoíris |
| `AddProgress` | Barra de progreso |
| `AddConsole` | Consola de registro |
| `AddStatGrid` | Rejilla de datos |
| `AddPreview` | Vista previa 3D del avatar para elegir una parte del cuerpo |

## Instalación

El archivo incluye al final un **ejemplo de uso**, así que ejecutarlo tal cual abre la demo:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/USUARIO/REPO/main/Vexx.luau"))()
```

Para usarlo como librería, borra desde el bloque `EJEMPLO DE USO` hasta antes de `return Vexx`.

## Uso básico (como librería)

```lua
local Vexx = loadstring(game:HttpGet("https://raw.githubusercontent.com/USUARIO/REPO/main/Vexx.luau"))()

local Window = Vexx:CreateWindow({
    Title = "Mi Hub",
    SubTitle = "v1.0",
    Icon = "bolt",
    Size = Vector2.new(900, 600),
    Theme = "Original",
    MenuKey = Enum.KeyCode.RightControl,
})

Window:AddHomeTab({ Discord = nil }) -- código de invitación, ej. "abc123"

local Main = Window:AddTab({ Title = "Principal", Icon = "user", Description = "Opciones" })
local Section = Main:AddSection("General", { Icon = "sliders" })

Section:AddToggle("MiToggle", {
    Title = "Activar",
    Default = false,
    Callback = function(v) print(v) end,
})

Section:AddSlider("MiSlider", {
    Title = "Valor",
    Min = 0, Max = 100, Default = 50,
    Callback = function(v) print(v) end,
})

Window:AddSettingsTab()
Window:SelectTab(1)
Vexx:LoadAutoload()
```

## API general

```lua
Vexx:Notify({ Title = "Hola", Content = "Mensaje", Type = "success", Duration = 4 })
Vexx:SetTheme("Ocean")
Vexx:SetAccent(Color3.fromRGB(255, 100, 100))
Vexx:SaveConfig("nombre")
Vexx:LoadConfig("nombre")
Vexx:SetAutoload("nombre")
Vexx:Unload()

Window:Dialog({ Title = "Confirmar", Content = "¿Continuar?", Buttons = {
    { Title = "Cancelar" },
    { Title = "Aceptar", Primary = true, Callback = function() end },
} })
```

## Controles

| Tecla | Acción |
|---|---|
| `RightControl` | Mostrar u ocultar (configurable) |
| `Ctrl izquierdo + K` | Paleta de comandos |
| Clic derecho en un keybind | Cambiar modo |

## Contenido de la demo

- **Jugador:** velocidad, salto, salto infinito, anti-AFK y reconectar
- **Visual:** FOV, fullbright y selector de parte del cuerpo
- **Componentes:** muestra de los controles
- **Registro:** consola interna
- **Ajustes:** apariencia, interfaz y configuraciones

## Requisitos

- Ejecutor de PC con `loadstring` y `game:HttpGet`
- Para guardar configuraciones: `writefile`, `readfile`, `isfolder`, `makefolder` y `listfiles` (carpeta `VexxUI`)
- Opcionales: `gethui`, `setclipboard`, `request`

Probado en Potassium. Otros ejecutores pueden variar.

## Créditos

- Iconos: [Lucide](https://lucide.dev), mediante [latte-soft/lucide-roblox](https://github.com/latte-soft/lucide-roblox)

## Aviso

Usar ejecutores incumple los Términos de Uso de Roblox y puede acarrear sanciones en tu cuenta. Úsalo bajo tu responsabilidad.

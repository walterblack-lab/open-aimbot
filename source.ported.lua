--[[⊹˚₊‧───────────────‧₊˚⊹·͙⁺˚*•̩̩͙✩•̩̩͙*˚⁺‧͙⁺˚*•̩̩͙✩•̩̩͙*˚⁺‧͙⁺˚*•̩̩͙✩•̩̩͙*˚⁺‧͙⊹˚₊‧───────────────‧₊˚⊹

  ______                                   ______  __              __                  __     
 /      \                                 /      \|  \            |  \                |  \    
|  ▓▓▓▓▓▓\ ______   ______  _______      |  ▓▓▓▓▓▓\\▓▓______ ____ | ▓▓____   ______  _| ▓▓_   
| ▓▓  | ▓▓/      \ /      \|       \     | ▓▓__| ▓▓  \      \    \| ▓▓    \ /      \|   ▓▓ \  
| ▓▓  | ▓▓  ▓▓▓▓▓▓\  ▓▓▓▓▓▓\ ▓▓▓▓▓▓▓\    | ▓▓    ▓▓ ▓▓ ▓▓▓▓▓▓\▓▓▓▓\ ▓▓▓▓▓▓▓\  ▓▓▓▓▓▓\\▓▓▓▓▓▓  
| ▓▓  | ▓▓ ▓▓  | ▓▓ ▓▓    ▓▓ ▓▓  | ▓▓    | ▓▓▓▓▓▓▓▓ ▓▓ ▓▓ | ▓▓ | ▓▓ ▓▓  | ▓▓ ▓▓  | ▓▓ | ▓▓ __ 
| ▓▓__/ ▓▓ ▓▓__/ ▓▓ ▓▓▓▓▓▓▓▓ ▓▓  | ▓▓    | ▓▓  | ▓▓ ▓▓ ▓▓ | ▓▓ | ▓▓ ▓▓__/ ▓▓ ▓▓__/ ▓▓ | ▓▓|  \
 \▓▓    ▓▓ ▓▓    ▓▓\▓▓     \ ▓▓  | ▓▓    | ▓▓  | ▓▓ ▓▓ ▓▓ | ▓▓ | ▓▓ ▓▓    ▓▓\▓▓    ▓▓  \▓▓  ▓▓
  \▓▓▓▓▓▓| ▓▓▓▓▓▓▓  \▓▓▓▓▓▓▓\▓▓   \▓▓     \▓▓   \▓▓\▓▓\▓▓  \▓▓  \▓▓\▓▓▓▓▓▓▓  \▓▓▓▓▓▓    \▓▓▓▓ 
         | ▓▓                                                                                 
         | ▓▓                                                                                 
          \▓▓                                                                                 

༺☆༻____________☾✧ ✩ ✧☽____________༺☆༻༺☆༻____________☾✧ ✩ ✧☽____________༺☆༻

    ✨Universal Aim Assist Framework✨
    Release 1.9.5

    twix.cyou/pix
    twix.cyou/OpenAimbotV3rm

    Author: ttwiz_z (ttwizz) <i@twix.cyou>
    License: MIT
    GitHub: https://github.com/ttwizz/Open-Aimbot

    Issues: https://github.com/ttwizz/Open-Aimbot/issues
    Pull requests: https://github.com/ttwizz/Open-Aimbot/pulls
    Discussions: https://github.com/ttwizz/Open-Aimbot/discussions

    Wiki: https://moderka.org/Open-Aimbot

    Trustpilot: https://www.trustpilot.com/review/moderka.org

•───────•°•❀•°•───────•୧‿̩͙ ˖︵ꕀ ⠀𓏶 ̣̣̥⠀ ꕀ︵˖ ̩͙‿୨•───────•°•❀•°•───────•]]


--! Debugger

local DEBUG = false

if DEBUG then
    getfenv().getfenv = function()
        return setmetatable({}, {
            __index = function()
                return function()
                    return true
                end
            end
        })
    end
end


--! Services

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")


--! Interface Manager

local UISettings = {
    TabWidth = 160,
    Size = { 580, 460 },
    Theme = "VSC Dark High Contrast",
    Acrylic = false,
    Transparency = true,
    MinimizeKey = "RightShift",
    ShowNotifications = true,
    ShowWarnings = true,
    RenderingMode = "RenderStepped",
    AutoImport = true
}

local InterfaceManager = {}

function InterfaceManager:ImportSettings()
    pcall(function()
        if not DEBUG and getfenv().isfile and getfenv().readfile and getfenv().isfile("UISettings.ttwizz") and getfenv().readfile("UISettings.ttwizz") then
            for Key, Value in next, HttpService:JSONDecode(getfenv().readfile("UISettings.ttwizz")) do
                UISettings[Key] = Value
            end
        end
    end)
end

function InterfaceManager:ExportSettings()
    pcall(function()
        if not DEBUG and getfenv().isfile and getfenv().readfile and getfenv().writefile then
            getfenv().writefile("UISettings.ttwizz", HttpService:JSONEncode(UISettings))
        end
    end)
end

InterfaceManager:ImportSettings()

UISettings.__LAST_RUN__ = os.date()
InterfaceManager:ExportSettings()


--! Colors Handler

local ColorsHandler = {}

function ColorsHandler:PackColour(Colour)
    return typeof(Colour) == "Color3" and { R = Colour.R * 255, G = Colour.G * 255, B = Colour.B * 255 } or typeof(Colour) == "table" and Colour or { R = 255, G = 255, B = 255 }
end

function ColorsHandler:UnpackColour(Colour)
    return typeof(Colour) == "table" and Color3.fromRGB(Colour.R, Colour.G, Colour.B) or typeof(Colour) == "Color3" and Colour or Color3.fromRGB(255, 255, 255)
end


--! Configuration Importer

local ImportedConfiguration = {}

pcall(function()
    if not DEBUG and getfenv().isfile and getfenv().readfile and getfenv().isfile(string.format("%s.ttwizz", game.GameId)) and getfenv().readfile(string.format("%s.ttwizz", game.GameId)) and UISettings.AutoImport then
        ImportedConfiguration = HttpService:JSONDecode(getfenv().readfile(string.format("%s.ttwizz", game.GameId)))
        for Key, Value in next, ImportedConfiguration do
            if Key == "FoVColour" or Key == "NameESPOutlineColour" or Key == "ESPColour" then
                ImportedConfiguration[Key] = ColorsHandler:UnpackColour(Value)
            end
        end
    end
end)


--! Configuration

-- Rebuilt from ui/schema.lua by dist/ui.bundle.lua, spliced in below.
-- The hand-written defaults that used to live here (and the ~1,390-line
-- UI block further down) are now one declarative table.


--! Constants

local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()
local IsComputer = UserInputService.KeyboardEnabled and UserInputService.MouseEnabled

local MonthlyLabels = { "🎅%s❄️", "☃️%s🏂", "🌷%s☘️", "🌺%s🎀", "🐝%s🌼", "🌈%s😎", "🌞%s🏖️", "☀️%s💐", "🌦%s🍁", "🎃%s💀", "🍂%s☕", "🎄%s🎁" }
local PremiumLabels = { "💫PREMIUM💫", "✨PREMIUM✨", "🌟PREMIUM🌟", "⭐PREMIUM⭐", "🤩PREMIUM🤩" }


--! Names Handler

local function GetPlayerName(String)
    if typeof(String) == "string" and #String > 0 then
        for _, _Player in next, Players:GetPlayers() do
            if string.sub(string.lower(_Player.Name), 1, #string.lower(String)) == string.lower(String) then
                return _Player.Name
            end
        end
    end
    return ""
end


--! Fields

local Status = ""

local Fluent = nil
local ShowWarning = false

local RobloxActive = true
local Clock = os.clock()

local Aiming = false
local Target = nil
local Tween = nil
local MouseSensitivity = UserInputService.MouseDeltaSensitivity

local Spinning = false
local Triggering = false
local ShowingFoV = false
local ShowingESP = false

--[[
    Open Aimbot UI bundle v2.0.0 -- GENERATED FILE, DO NOT EDIT.
    Source: ui/bridge.lua, ui/schema.lua, ui/build.lua
    Rebuild: node tools/bundle.js

    Splice this whole block into source.lua replacing:
        137-237    Configuration defaults
        278-301    the Fluent remote loader
        317-1708   the ~1,390-line UI construction block
]]

-- Hoisted so the rest of source.lua sees them after the splice.
local Configuration, Fluent, UI

local MODULES = {}

-- ===== ui/bridge.lua =============================================
MODULES["ui/bridge.lua"] = (function()
    --[[
        ui/bridge.lua -- library-agnostic UI adapter, Rayfield backend.

        Every signature here was verified against Rayfield's actual source
        (SiriusSoftwareLtd/Rayfield, main), not its documentation:

            Window:CreateTab(Name, Image, Ext)
            Tab:CreateSection(name)
            Tab:CreateToggle{ Name, CurrentValue, Flag, Callback }
            Tab:CreateSlider{ Name, Range={min,max}, Increment, Suffix, CurrentValue, Flag, Callback }
            Tab:CreateDropdown{ Name, Options, CurrentOption={...}, MultipleOptions, Flag, Callback }
            Tab:CreateKeybind{ Name, CurrentKeybind, CallOnChange, HoldToInteract, Flag, Callback }
            Tab:CreateInput{ Name, CurrentValue, PlaceholderText, Flag, Callback }
            Tab:CreateColorPicker{ Name, Color, Flag, Callback }
            Tab:CreateButton{ Name, Callback }
            Tab:CreateLabel(text, icon, color, ignoreTheme)
            Tab:CreateParagraph{ Title, Content }

        Three behaviours in that list are easy to get wrong and are handled here:

        1. A single-select dropdown's callback receives the option STRING.
           A multi-select dropdown's callback receives a TABLE. Normalised below.

        2. A keybind with CallOnChange=true fires only when the binding is
           CHANGED and hands over the key name as a string. With CallOnChange
           off, Rayfield instead polls input itself and fires Callback(true/false).
           We want the first form, because source.lua's own Input Handler owns
           key behaviour -- so there is no polling loop anywhere in this file.

        3. Rayfield's keybind listener only watches input.KeyCode, so it can
           never produce a mouse button. AimKey therefore is a dropdown, not a
           keybind. See schema.lua.

        Contract: each element returns { Set, Get, Value } via Bridge:Set/Get.
    ]]

    local Bridge = {}

    Bridge.Version  = "2.0.0"
    Bridge.Elements = {}   -- id -> Rayfield element
    Bridge.Values   = {}   -- id -> current value
    Bridge.Unloaded = false
    Bridge.Rayfield = nil

    local UserInputService = game:GetService("UserInputService")

    --! Capability detection ------------------------------------------------------
    -- One probe pass replaces the 17 scattered `if getfenv().Drawing` /
    -- `if mousemoverel` / `if hookmetamethod` sites in the original.

    local function has(name, kind)
        local ok, value = pcall(function() return getfenv()[name] end)
        return ok and typeof(value) == (kind or "function")
    end

    function Bridge.DetectCapabilities()
        local caps = {
            Drawing    = has("Drawing", "table"),
            Mouse      = has("mousemoverel"),
            MouseClick = has("mouse1click"),
            Hook       = has("hookmetamethod") and has("newcclosure")
                         and has("checkcaller") and has("getnamecallmethod"),
            Clipboard  = has("setclipboard"),
            FileSystem = has("writefile") and has("readfile") and has("isfile"),
        }
        caps.Computer = UserInputService.KeyboardEnabled and UserInputService.MouseEnabled
        return caps
    end

    --! Names ---------------------------------------------------------------------

    function Bridge.PrettyName(id)
        if typeof(id) ~= "string" or #id == 0 then return "" end
        local spaced = string.gsub(id, "(%l)(%u)", "%1 %2")
        spaced = string.gsub(spaced, "(%u)(%u%l)", "%1 %2")
        -- Parens so only the string comes back, not gsub's match count.
        return (string.gsub(spaced, "^%l", string.upper))
    end

    --! Key conversion ------------------------------------------------------------
    -- source.lua compares `Input.KeyCode == Configuration.AimKey or
    -- Input.UserInputType == Configuration.AimKey`, so the stored value must be
    -- an EnumItem. Note the shipped defaults ("RMB") are strings and never match:
    -- that is a latent bug in the original, fixed by this conversion.

    local MOUSE_KEYS = {
        LMB = "MouseButton1",
        RMB = "MouseButton2",
        MMB = "MouseButton3",
        MB1 = "MouseButton1",
        MB2 = "MouseButton2",
        MB3 = "MouseButton3",
    }

    local MOUSE_NAMES = {
        MouseButton1 = "LMB",
        MouseButton2 = "RMB",
        MouseButton3 = "MMB",
    }

    -- Roblox enum names are camelCase: RightShift, LeftControl, MouseButton2.
    -- Uppercasing before the lookup -- which an earlier version of this function
    -- did -- turns "RightShift" into "RIGHTSHIFT" and matches nothing, so the
    -- control silently fell back to "Q".
    local function enumFromName(enumType, name)
        if typeof(name) ~= "string" or #name == 0 or not enumType then return nil end

        local ok, item = pcall(function() return enumType[name] end)
        if ok and typeof(item) == "EnumItem" then return item end

        local okItems, items = pcall(function() return enumType:GetEnumItems() end)
        if okItems and typeof(items) == "table" then
            local want = string.upper(name)
            for _, candidate in ipairs(items) do
                if string.upper(candidate.Name) == want then return candidate end
            end
        end

        return nil
    end

    Bridge.EnumFromName = enumFromName

    -- "RMB" -> Enum.UserInputType.MouseButton2 ; "Q" -> Enum.KeyCode.Q
    function Bridge.KeyToInput(key)
        if typeof(key) == "EnumItem" then return key end
        if typeof(key) ~= "string" or #key == 0 then return nil end

        local mouse = MOUSE_KEYS[string.upper(key)]
        if mouse then
            local item = enumFromName(Enum.UserInputType, mouse)
            if item then return item end
        end

        return enumFromName(Enum.KeyCode, key)
            or enumFromName(Enum.UserInputType, key)
    end

    -- Enum.KeyCode.Q -> "Q" ; Enum.UserInputType.MouseButton2 -> "RMB"
    function Bridge.InputToKey(input)
        if typeof(input) ~= "EnumItem" then return nil end
        if input.EnumType == Enum.UserInputType then
            return MOUSE_NAMES[input.Name] or input.Name
        end
        return input.Name
    end

    --! Init ----------------------------------------------------------------------

    function Bridge:Init(rayfield, opts)
        self.Rayfield  = rayfield
        self.Opts      = opts or {}
        self.Elements  = {}
        self.Values    = {}
        self.Unloaded  = false
        self.Listeners = {}
        return self
    end

    --! Window / Tab / Section ----------------------------------------------------

    -- Verified CreateWindow keys. There is no Center/AutoShow: Rayfield always
    -- shows and centers its window.
    function Bridge:Window(opts)
        opts = opts or {}

        -- Rayfield's own string branch does `string.upper(name)` and then looks up
        -- `Enum.KeyCode[name]`, so camelCase keys ("RightShift", "LeftControl")
        -- cannot resolve and it raises "ToggleUIKeybind must be a valid KeyCode".
        -- Hand it an EnumItem instead: that branch reads .Name with no mangling.
        local toggle = Bridge.KeyToInput(opts.toggleKey)
        if typeof(toggle) ~= "EnumItem" or toggle.EnumType ~= Enum.KeyCode then
            toggle = Enum.KeyCode.K
        end

        self.Window = self.Rayfield:CreateWindow({
            Name                  = opts.title or "Window",
            Icon                  = opts.icon,
            Theme                 = opts.theme or "Default",
            LoadingTitle          = opts.title,
            LoadingSubtitle       = "Interface",
            ToggleUIKeybind       = toggle,
            KeySystem             = false,
            DisableBuildWarnings  = true,
            ConfigurationSaving   = {
                Enabled    = true,
                FileName   = opts.configName or "OpenAimbot",
                FolderName = opts.configFolder,
            },
        })
        return self.Window
    end

    function Bridge:Tab(name, icon)
        return self.Window:CreateTab(name, icon)
    end

    --! Themes --------------------------------------------------------------------
    -- Rayfield's ChangeTheme does `SelectedTheme = Library.Theme[name]` with no
    -- guard. An unknown name leaves SelectedTheme = nil, and since ModifyTheme
    -- pcalls the whole thing, the caller sees no error -- but every subsequent
    -- colour assignment in the library fails with "Color3 expected, got nil" and
    -- element creation dies. So a theme name must never reach it unvalidated.

    function Bridge:ThemeNames()
        local names = {}
        if typeof(self.Rayfield.Theme) == "table" then
            for name in next, self.Rayfield.Theme do
                if typeof(name) == "string" then table.insert(names, name) end
            end
        end
        table.sort(names)
        return names
    end

    function Bridge:IsValidTheme(name)
        if typeof(name) ~= "string" or #name == 0 then return false end
        local themes = self.Rayfield.Theme
        return typeof(themes) == "table"
           and typeof(themes[name]) == "table"
    end

    -- Returns the theme actually applied, so callers can persist the correction.
    function Bridge:SetTheme(window, name)
        window = window or self.Window
        local target = self:IsValidTheme(name) and name or "Default"

        local ok = pcall(function() window:ModifyTheme(target) end)
        if not ok and target ~= "Default" then
            pcall(function() window:ModifyTheme("Default") end)
            return "Default"
        end
        return target
    end

    function Bridge:Section(tab, name)
        tab:CreateSection(name)
        return tab
    end

    --! Notify helper -------------------------------------------------------------

    local function fire(bridge, id, value, spec)
        bridge.Values[id] = value
        if bridge.Unloaded then return end
        if spec and spec.onChange then
            local ok, err = pcall(spec.onChange, value)
            if not ok then warn("[ui] onChange failed for " .. tostring(id) .. ": " .. tostring(err)) end
        end
    end

    --! Elements ------------------------------------------------------------------

    function Bridge:Toggle(spec)
        local element = spec.parent:CreateToggle({
            Name         = spec.name or Bridge.PrettyName(spec.id),
            CurrentValue = spec.value == true,
            Flag         = spec.id,
            Callback     = function(Value) fire(self, spec.id, Value, spec) end,
        })
        self.Values[spec.id]   = spec.value == true
        self.Elements[spec.id] = element
        return element
    end

    function Bridge:Slider(spec)
        local element = spec.parent:CreateSlider({
            Name         = spec.name or Bridge.PrettyName(spec.id),
            Range        = { spec.min, spec.max },
            Increment    = spec.step or 1,
            Suffix       = spec.suffix,
            CurrentValue = spec.value,
            Flag         = spec.id,
            Callback     = function(Value) fire(self, spec.id, Value, spec) end,
        })
        self.Values[spec.id]   = spec.value
        self.Elements[spec.id] = element
        return element
    end

    -- Rayfield: multi-select -> Callback(table); single-select -> Callback(string).
    function Bridge:Dropdown(spec)
        local multi = spec.multi == true

        local current
        if multi then
            current = typeof(spec.value) == "table" and spec.value or {}
        else
            current = { spec.value }
        end

        local element = spec.parent:CreateDropdown({
            Name            = spec.name or Bridge.PrettyName(spec.id),
            Options         = spec.values or {},
            CurrentOption   = current,
            MultipleOptions = multi,
            Flag            = spec.id,
            Callback        = function(Options)
                local value
                if typeof(Options) == "table" then
                    if multi then
                        value = table.clone and table.clone(Options) or Options
                    else
                        value = Options[1]
                    end
                else
                    value = Options
                end
                fire(self, spec.id, value, spec)
            end,
        })

        self.Values[spec.id]   = spec.value
        self.Elements[spec.id] = element
        return element
    end

    -- CallOnChange=true so the callback fires only when the binding changes and
    -- receives the key name. Rayfield's own input polling stays out of the way,
    -- because source.lua's Input Handler is what acts on the key.
    function Bridge:Keybind(spec)
        local element = spec.parent:CreateKeybind({
            Name           = spec.name or Bridge.PrettyName(spec.id),
            CurrentKeybind = spec.value or "Q",
            CallOnChange   = true,
            HoldToInteract = false,
            Flag           = spec.id,
            Callback       = function(Value) fire(self, spec.id, tostring(Value), spec) end,
        })
        self.Values[spec.id]   = spec.value
        self.Elements[spec.id] = element
        return element
    end

    function Bridge:Input(spec)
        local element = spec.parent:CreateInput({
            Name           = spec.name or Bridge.PrettyName(spec.id),
            CurrentValue   = spec.value or "",
            PlaceholderText = spec.placeholder or "",
            Flag           = spec.id,
            Callback       = function(Text) fire(self, spec.id, Text, spec) end,
        })
        self.Values[spec.id]   = spec.value
        self.Elements[spec.id] = element
        return element
    end

    function Bridge:Colorpicker(spec)
        local element = spec.parent:CreateColorPicker({
            Name     = spec.name or Bridge.PrettyName(spec.id),
            Color    = spec.value or Color3.fromRGB(255, 255, 255),
            Flag     = spec.id,
            Callback = function(Value) fire(self, spec.id, Value, spec) end,
        })
        self.Values[spec.id]   = spec.value
        self.Elements[spec.id] = element
        return element
    end

    function Bridge:Button(spec)
        return spec.parent:CreateButton({
            Name     = spec.name or Bridge.PrettyName(spec.id),
            Callback = spec.onClick,
        })
    end

    function Bridge:Label(tab, text, color)
        return tab:CreateLabel(text or "", nil, color, color ~= nil)
    end

    function Bridge:Paragraph(tab, title, content)
        return tab:CreateParagraph({ Title = title or "", Content = content or "" })
    end

    --! Notifications -------------------------------------------------------------

    function Bridge:Notify(title, content, duration)
        pcall(function()
            self.Rayfield:Notify({
                Title    = title or "Notice",
                Content  = content or "",
                Duration = duration or 3,
            })
        end)
    end

    --! Set / Get -----------------------------------------------------------------

    function Bridge:Set(id, value)
        local element = self.Elements[id]
        if not element or typeof(element.Set) ~= "function" then return false end
        local ok = pcall(element.Set, element, value)
        if ok then self.Values[id] = value end
        return ok
    end

    function Bridge:Get(id)
        return self.Values[id]
    end

    --! Dynamic dropdown options --------------------------------------------------
    -- Verified: Dropdown:Refresh(optionsTable) exists in Rayfield.

    function Bridge:SetDropdownOptions(id, values)
        local element = self.Elements[id]
        if not element or typeof(element.Refresh) ~= "function" then return false end
        local ok = pcall(element.Refresh, element, values)
        return ok
    end

    --! Lifecycle -----------------------------------------------------------------

    function Bridge:OnUnload(fn)
        pcall(function() self.Rayfield:OnUnload(fn) end)
    end

    function Bridge:Unload()
        self.Unloaded = true
        pcall(function() self.Rayfield:Destroy() end)
    end

    return Bridge

end)()

-- ===== ui/schema.lua =============================================
MODULES["ui/schema.lua"] = (function()
    --[[
        ui/schema.lua -- the entire menu, declaratively.

        This replaces three hand-maintained places in the original source.lua:

            lines 137-237    Configuration defaults
            lines 317-1708   UI construction (~1,390 lines)
            lines 1455-1560  config export/import

        `id` is simultaneously the Configuration key, the Rayfield Flag (which is
        what gives config save/load for free) and the key in Bridge.Values.

        Field reference:
            id          required. Configuration (or UISettings) key
            kind        toggle | slider | dropdown | keybind | input
                        | colorpicker | button | label
            name        display name; defaults to a spaced-out id
            default     initial value
            min max step suffix      sliders
            values      dropdown option array, or function(caps) -> array
            valuesFrom  "themes"     pull options from Rayfield.Theme
            multi       multi-select dropdown
            list        name of the Configuration key holding this dropdown's
                        option array (the product keeps the options separately
                        from the selection, e.g. AimPartDropdownValues vs AimPart)
            needs       capability gate: "Computer" | "Drawing" | "Mouse" | "Hook"
                        (array for several)
            ui          true = write to UISettings instead of Configuration
            placeholder inputs
            caption     labels
            action      buttons (wired in build.lua)

        Verified against source.lua: all 17 slider ranges, 10 dropdown option
        lists, 6 keybind defaults and 3 colorpickers are reproduced exactly.
    ]]

    local WHITE = Color3.fromRGB(255, 255, 255)
    local BLACK = Color3.fromRGB(0, 0, 0)

    local SCHEMA = {

        --=====================================================================
        { tab = "Aimbot", icon = "crosshair", sections = {
        --=====================================================================

            { name = "Aimbot", controls = {
                { id = "Aimbot", kind = "toggle", default = false },

                { id = "OnePressAimingMode", kind = "toggle", default = false,
                  needs = "Computer" },

                -- A keybind element cannot produce a mouse button in Rayfield
                -- (it only listens to input.KeyCode), and the shipped default is
                -- right mouse. So this is a dropdown.
                { id = "AimKey", kind = "dropdown", default = "RMB",
                  name = "Aim Key", needs = "Computer",
                  values = { "RMB", "LMB", "MMB", "Q", "E", "R", "F", "C", "X", "Z",
                             "LeftShift", "LeftControl" } },

                { id = "AimMode", kind = "dropdown", default = "Camera",
                  name = "Aim Mode",
                  values = function(caps)
                      local values = { "Camera" }
                      if caps.Mouse then table.insert(values, "Mouse") end
                      if caps.Hook  then table.insert(values, "Silent") end
                      return values
                  end },

                { id = "SilentAimMethods", kind = "dropdown", multi = true,
                  default = { "Mouse.Hit / Mouse.Target", "GetMouseLocation" },
                  name = "Silent Aim Methods", needs = "Hook",
                  values = {
                      "Mouse.Hit / Mouse.Target",
                      "GetMouseLocation",
                      "Raycast",
                      "FindPartOnRay",
                      "FindPartOnRayWithIgnoreList",
                      "FindPartOnRayWithWhitelist",
                  } },

                { id = "SilentAimChance", kind = "slider", default = 100,
                  min = 1, max = 100, step = 1, suffix = "%",
                  needs = "Hook" },

                { id = "OffAimbotAfterKill", kind = "toggle", default = false },

                { id = "AimPart", kind = "dropdown", default = "HumanoidRootPart",
                  name = "Aim Part", list = "AimPartDropdownValues" },

                { id = "AddAimPart", kind = "input", default = "",
                  name = "Add Aim Part", placeholder = "Part name, then press Enter" },

                { id = "RemoveAimPart", kind = "input", default = "",
                  name = "Remove Aim Part", placeholder = "Part name, then press Enter" },

                { id = "RandomAimPart", kind = "toggle", default = false },
            }},

            { name = "Aim Offset", controls = {
                { id = "UseOffset", kind = "toggle", default = false },

                { id = "OffsetType", kind = "dropdown", default = "Static",
                  name = "Offset Type",
                  values = { "Static", "Dynamic", "Static & Dynamic" } },

                { id = "StaticOffsetIncrement", kind = "slider", default = 10,
                  min = 1, max = 50, step = 1 },

                { id = "DynamicOffsetIncrement", kind = "slider", default = 10,
                  min = 1, max = 50, step = 1 },

                { id = "AutoOffset", kind = "toggle", default = false },

                { id = "MaxAutoOffset", kind = "slider", default = 50,
                  min = 1, max = 50, step = 1 },
            }},

            { name = "Sensitivity & Noise", controls = {
                { id = "UseSensitivity", kind = "toggle", default = false },

                { id = "Sensitivity", kind = "slider", default = 50,
                  min = 1, max = 100, step = 1 },

                { id = "UseNoise", kind = "toggle", default = false },

                { id = "NoiseFrequency", kind = "slider", default = 50,
                  min = 1, max = 100, step = 1 },
            }},
        }},

        --=====================================================================
        { tab = "Bots", icon = "bot", sections = {
        --=====================================================================

            { name = "SpinBot", controls = {
                { id = "SpinBot", kind = "toggle", default = false },

                { id = "OnePressSpinningMode", kind = "toggle", default = false,
                  needs = "Computer" },

                { id = "SpinKey", kind = "keybind", default = "Q",
                  name = "Spin Key", needs = "Computer" },

                { id = "SpinBotVelocity", kind = "slider", default = 50,
                  min = 1, max = 50, step = 1 },

                { id = "SpinPart", kind = "dropdown", default = "HumanoidRootPart",
                  name = "Spin Part", list = "SpinPartDropdownValues" },

                { id = "AddSpinPart", kind = "input", default = "",
                  name = "Add Spin Part", placeholder = "Part name, then press Enter" },

                { id = "RemoveSpinPart", kind = "input", default = "",
                  name = "Remove Spin Part", placeholder = "Part name, then press Enter" },

                { id = "RandomSpinPart", kind = "toggle", default = false },
            }},

            { name = "TriggerBot", controls = {
                { id = "TriggerBot", kind = "toggle", default = false },

                { id = "OnePressTriggeringMode", kind = "toggle", default = false,
                  needs = "Computer" },

                { id = "SmartTriggerBot", kind = "toggle", default = false },

                { id = "TriggerKey", kind = "keybind", default = "E",
                  name = "Trigger Key", needs = "Computer" },

                { id = "TriggerBotChance", kind = "slider", default = 100,
                  min = 1, max = 100, step = 1, suffix = "%" },
            }},
        }},

        --=====================================================================
        { tab = "Checks", icon = "list-checks", sections = {
        --=====================================================================

            { name = "Simple Checks", controls = {
                { id = "AliveCheck",         kind = "toggle", default = false },
                { id = "GodCheck",           kind = "toggle", default = false },
                { id = "TeamCheck",          kind = "toggle", default = false },
                { id = "FriendCheck",        kind = "toggle", default = false },
                { id = "FollowCheck",        kind = "toggle", default = false },
                { id = "VerifiedBadgeCheck", kind = "toggle", default = false },
                { id = "WallCheck",          kind = "toggle", default = false },
                { id = "WaterCheck",         kind = "toggle", default = false },
            }},

            { name = "Advanced Checks", controls = {
                { id = "FoVCheck", kind = "toggle", default = false },

                { id = "FoVRadius", kind = "slider", default = 100,
                  min = 10, max = 1000, step = 1 },

                { id = "MagnitudeCheck", kind = "toggle", default = false },

                { id = "TriggerMagnitude", kind = "slider", default = 500,
                  min = 10, max = 1000, step = 1 },

                { id = "TransparencyCheck", kind = "toggle", default = false },

                -- Original used Rounding = 1 over a 0.1..1 range, which leaves
                -- only two usable stops. Step is 0.1 here so the slider is
                -- actually adjustable.
                { id = "IgnoredTransparency", kind = "slider", default = 0.5,
                  min = 0.1, max = 1, step = 0.1 },

                { id = "WhitelistedGroupCheck", kind = "toggle", default = false },

                { id = "WhitelistedGroup", kind = "input", default = "0",
                  name = "Whitelisted Group", placeholder = "Group ID" },

                { id = "BlacklistedGroupCheck", kind = "toggle", default = false },

                { id = "BlacklistedGroup", kind = "input", default = "0",
                  name = "Blacklisted Group", placeholder = "Group ID" },
            }},

            { name = "Expert Checks", controls = {
                { id = "IgnoredPlayersCheck", kind = "toggle", default = false },

                { id = "IgnoredPlayers", kind = "dropdown", multi = true, default = {},
                  name = "Ignored Players", list = "IgnoredPlayersDropdownValues" },

                { id = "AddIgnoredPlayer", kind = "input", default = "",
                  name = "Add Ignored Player", placeholder = "Player name" },

                { id = "RemoveIgnoredPlayer", kind = "input", default = "",
                  name = "Remove Ignored Player", placeholder = "Player name" },

                { id = "TargetPlayersCheck", kind = "toggle", default = false },

                { id = "TargetPlayers", kind = "dropdown", multi = true, default = {},
                  name = "Target Players", list = "TargetPlayersDropdownValues" },

                { id = "AddTargetPlayer", kind = "input", default = "",
                  name = "Add Target Player", placeholder = "Player name" },

                { id = "RemoveTargetPlayer", kind = "input", default = "",
                  name = "Remove Target Player", placeholder = "Player name" },
            }},

            { name = "Premium Checks", controls = {
                { id = "PremiumCheck", kind = "toggle", default = false },
                { id = "_premiumNote", kind = "label",
                  caption = "Uses the group ID set in build.lua (UI.PremiumGroupId)." },
            }},
        }},

        --=====================================================================
        { tab = "Visuals", icon = "box", sections = {
        --=====================================================================

            { name = "FoV", needs = "Drawing", controls = {
                { id = "FoV", kind = "toggle", default = false, needs = "Drawing" },

                { id = "FoVKey", kind = "keybind", default = "R",
                  name = "FoV Key", needs = "Computer" },

                { id = "FoVThickness", kind = "slider", default = 2,
                  min = 1, max = 10, step = 1 },

                { id = "FoVOpacity", kind = "slider", default = 0.8,
                  min = 0.1, max = 1, step = 0.1 },

                { id = "FoVFilled", kind = "toggle", default = false },

                { id = "FoVColour", kind = "colorpicker", default = WHITE },
            }},

            { name = "ESP", needs = "Drawing", controls = {
                { id = "SmartESP", kind = "toggle", default = false, needs = "Drawing" },

                { id = "ESPKey", kind = "keybind", default = "T",
                  name = "ESP Key", needs = "Computer" },

                { id = "ESPBox", kind = "toggle", default = false, needs = "Drawing" },

                { id = "ESPBoxFilled", kind = "toggle", default = false,
                  needs = "Drawing" },

                { id = "NameESP", kind = "toggle", default = false, needs = "Drawing" },

                { id = "NameESPFont", kind = "dropdown", default = "Monospace",
                  values = { "UI", "System", "Plex", "Monospace" } },

                { id = "NameESPSize", kind = "slider", default = 16,
                  min = 8, max = 28, step = 1 },

                { id = "NameESPOutlineColour", kind = "colorpicker", default = BLACK },

                { id = "HealthESP", kind = "toggle", default = false, needs = "Drawing" },

                { id = "MagnitudeESP", kind = "toggle", default = false,
                  needs = "Drawing" },

                { id = "TracerESP", kind = "toggle", default = false, needs = "Drawing" },

                { id = "ESPThickness", kind = "slider", default = 2,
                  min = 1, max = 10, step = 1 },

                { id = "ESPOpacity", kind = "slider", default = 0.8,
                  min = 0.1, max = 1, step = 0.1 },

                { id = "ESPColour", kind = "colorpicker", default = WHITE },

                { id = "ESPUseTeamColour", kind = "toggle", default = false },
            }},

            { name = "Visuals", controls = {
                { id = "RainbowVisuals", kind = "toggle", default = false },

                { id = "RainbowDelay", kind = "slider", default = 5,
                  min = 1, max = 10, step = 1 },
            }},
        }},

        --=====================================================================
        { tab = "Settings", icon = "settings", sections = {
        --=====================================================================

            { name = "Interface", controls = {
                { id = "Theme", kind = "dropdown", default = "Default",
                  valuesFrom = "themes", ui = true },

                { id = "MinimizeKey", kind = "keybind", default = "RightShift",
                  name = "Minimize Key", needs = "Computer", ui = true },

                -- Purely cosmetic in the old Fluent window, with no Rayfield
                -- equivalent. Kept so UISettings stays the shape the rest of
                -- source.lua expects; they persist but do nothing.
                { id = "Acrylic", kind = "toggle", default = false, ui = true },

                { id = "Transparency", kind = "toggle", default = true, ui = true },
            }},

            { name = "Notifications & Warnings", controls = {
                { id = "ShowNotifications", kind = "toggle", default = true, ui = true },
                { id = "ShowWarnings",      kind = "toggle", default = true, ui = true },
            }},

            { name = "Performance", controls = {
                { id = "RenderingMode", kind = "dropdown", default = "RenderStepped",
                  values = { "Heartbeat", "RenderStepped", "Stepped" }, ui = true },
            }},

            { name = "Configuration", controls = {
                { id = "AutoImport", kind = "toggle", default = true,
                  name = "Auto Import", ui = true },

                { id = "_btnSave", kind = "button", name = "Save Now",
                  action = "Save" },

                { id = "_btnReload", kind = "button", name = "Reload Saved Config",
                  action = "Reload" },

                { id = "_btnWhere", kind = "button", name = "Where Is My Config?",
                  action = "Where" },
            }},

            { name = "Links", controls = {
                { id = "_btnDiscord", kind = "button", name = "Copy Discord Invite",
                  action = "CopyDiscord" },
                { id = "_btnWiki", kind = "button", name = "Copy Wiki URL",
                  action = "CopyWiki" },
                { id = "_btnRepo", kind = "button", name = "Copy Repository URL",
                  action = "CopyRepo" },
            }},
        }},
    }

    return SCHEMA

end)()

-- ===== entry: ui/build.lua =====
do
    --[[
        ui/build.lua -- the driver.

        Builds Configuration + the whole menu from schema.lua, and presents a
        Fluent-shaped object so the remaining 800 lines of source.lua need no
        edits.

        This file is NOT loadstring'd separately: it is bundled (see tools/bundle.js)
        and spliced into source.lua, because it has to close over that chunk's
        locals -- UISettings, InterfaceManager, DEBUG, IsComputer, ColorsHandler.
    ]]

    --! Rayfield bootstrap --------------------------------------------------------
    -- Verified flag name in Rayfield's source (getgenv().DISABLE_RAYFIELD_REQUESTS
    -- at the top of its loader). Without it Rayfield ships the place ID, a keyed
    -- hash of the user ID, the executor name, and kick/ban events to a third-party
    -- collector. It must be set before the library is fetched.

    getgenv().DISABLE_RAYFIELD_REQUESTS = true

    local RAYFIELD_URL =
        "https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"

    local Rayfield = loadstring(game:HttpGet(RAYFIELD_URL, true))()

    local Bridge = MODULES["ui/bridge.lua"]
    local SCHEMA = MODULES["ui/schema.lua"]

    Bridge:Init(Rayfield)

    --! Settings that are not UI controls -----------------------------------------

    UI = {
        Version        = "2.0.0",
        Bridge         = Bridge,
        Caps           = Bridge.DetectCapabilities(),
        Elements       = Bridge.Elements,
        Lists          = {},
        PremiumGroupId = 0,   -- <- your group ID, or 0 to disable PremiumCheck
    }

    local LINKS = {
        Discord = "https://twix.cyou/pix",
        Wiki    = "https://moderka.org/Open-Aimbot",
        Repo    = "https://github.com/ttwizz/Open-Aimbot",
    }

    --! Helpers -------------------------------------------------------------------

    local function allows(needs, caps)
        if not needs then return true end
        if typeof(needs) == "table" then
            for _, Need in ipairs(needs) do
                if not caps[Need] then return false end
            end
            return true
        end
        return caps[needs] == true
    end

    -- Which input boxes add/remove entries from which list
    local DYNAMIC = {
        AimPartDropdownValues        = { dropdown = "AimPart",        add = "AddAimPart",       remove = "RemoveAimPart" },
        SpinPartDropdownValues       = { dropdown = "SpinPart",       add = "AddSpinPart",      remove = "RemoveSpinPart" },
        IgnoredPlayersDropdownValues = { dropdown = "IgnoredPlayers", add = "AddIgnoredPlayer", remove = "RemoveIgnoredPlayer" },
        TargetPlayersDropdownValues  = { dropdown = "TargetPlayers",  add = "AddTargetPlayer",  remove = "RemoveTargetPlayer" },
    }

    local function refreshList(listKey)
        local spec = DYNAMIC[listKey]
        if not spec then return end
        Bridge:SetDropdownOptions(spec.dropdown, Configuration[listKey] or {})
    end

    local function mutateList(listKey, raw, adding)
        if typeof(raw) ~= "string" then return end
        local value = string.match(raw, "^%s*(.-)%s*$")
        if #value == 0 then return end

        local list = Configuration[listKey]
        if typeof(list) ~= "table" then
            list = {}
            Configuration[listKey] = list
        end

        local at = table.find(list, value)
        if adding then
            if not at then table.insert(list, value) end
        elseif at then
            table.remove(list, at)
        end

        refreshList(listKey)
    end

    --! Configuration -------------------------------------------------------------
    -- One pass over the schema. Nothing else in the file may invent a setting.
    --
    -- NOTE: Configuration and Fluent are NOT declared `local` here. tools/bundle.js
    -- hoists `local Configuration, Fluent` above this block so the rest of
    -- source.lua can see them after the splice.

    Configuration = {}
    UI.Values = Configuration

    local function seed(control)
        local value = control.default
        if control.ui then
            -- Do NOT clobber an already-imported value. InterfaceManager:ImportSettings()
            -- runs BEFORE this block, so writing the schema default unconditionally
            -- would silently discard the user's saved Theme / MinimizeKey /
            -- RenderingMode on every launch.
            if value ~= nil and UISettings[control.id] == nil then
                UISettings[control.id] = value
            end
            return
        end
        Configuration[control.id] = value
    end

    --! Input sanitising ----------------------------------------------------------
    -- Two settings are read straight into APIs that reject the wrong type, and one
    -- decides whether the render loop can be created at all. A saved .ttwizz from
    -- the Fluent build can carry anything, so validate before use.

    local RENDER_MODES = { Heartbeat = true, RenderStepped = true, Stepped = true }

    local function sanitiseSettings()
        -- source.lua line 2430: RunService[UISettings.RenderingMode]:Connect(...)
        -- A name RunService does not have is nil, so that line throws AFTER the menu
        -- has already been drawn -- window visible, aimbot and every handler after
        -- it dead. This is the only setting that can take the whole script down.
        local mode = UISettings.RenderingMode
        if typeof(mode) ~= "string" or not RENDER_MODES[mode] then
            UISettings.RenderingMode = "RenderStepped"
        end

        -- IsInGroup() needs an integer; a text input yields a string. The product
        -- compares these directly (source.lua line 1913), so "0" would throw.
        for _, id in ipairs({ "WhitelistedGroup", "BlacklistedGroup" }) do
            local value = Configuration[id]
            if typeof(value) == "string" then
                Configuration[id] = tonumber(value) or 0
            elseif typeof(value) ~= "number" then
                Configuration[id] = 0
            end
        end
    end

    for _, TabSpec in ipairs(SCHEMA) do
        for _, SectionSpec in ipairs(TabSpec.sections) do
            for _, Control in ipairs(SectionSpec.controls) do
                if Control.kind ~= "label" and Control.kind ~= "button" then
                    seed(Control)
                end
            end
        end
    end

    -- Lists are Configuration keys in their own right, and they must exist before
    -- the dropdowns are built or the dropdowns open with no options.
    Configuration.AimPartDropdownValues        = Configuration.AimPartDropdownValues        or { "Head", "HumanoidRootPart" }
    Configuration.SpinPartDropdownValues       = Configuration.SpinPartDropdownValues       or { "Head", "HumanoidRootPart" }
    Configuration.IgnoredPlayersDropdownValues = Configuration.IgnoredPlayersDropdownValues or {}
    Configuration.TargetPlayersDropdownValues  = Configuration.TargetPlayersDropdownValues  or {}

    do
        for _, listKey in ipairs({ "IgnoredPlayersDropdownValues", "TargetPlayersDropdownValues" }) do
            -- `seen` must be per-list: sharing it across both lists meant every
            -- player added to Ignored was then skipped for Target.
            local seen = {}
            for _, playerName in ipairs(Configuration[listKey]) do
                seen[playerName] = true
            end
            for _, Player in ipairs(Players:GetPlayers()) do
                if Player ~= Players.LocalPlayer and not seen[Player.Name] then
                    table.insert(Configuration[listKey], Player.Name)
                    seen[Player.Name] = true
                end
            end
        end
    end

    sanitiseSettings()

    --! Button behaviour ----------------------------------------------------------
    -- Rayfield saves the config automatically on every element change (verified:
    -- SaveConfiguration() runs from each element's callback when
    -- ConfigurationSaving.Enabled), and reloads it 4s after window creation. So
    -- there is no "export" step to write -- these buttons just tell the truth.

    local ACTIONS = {}

    ACTIONS.Save = function()
        Bridge:Notify("Configuration",
            "Rayfield saves automatically after every change.", 4)
    end

    ACTIONS.Reload = function()
        local ok = pcall(function() Rayfield:LoadConfiguration() end)
        Bridge:Notify("Configuration",
            ok and "Reloaded the saved configuration."
               or "Could not reload the configuration.", 4)
    end

    ACTIONS.Where = function()
        local setclipboard = getfenv().setclipboard
        local text = ("Look for %s.json in your executor's workspace folder."):format(
            game.PlaceId ~= 0 and game.Name or "OpenAimbot")
        if typeof(setclipboard) == "function" then pcall(setclipboard, text) end
        Bridge:Notify("Configuration", text, 6)
    end

    local function copy(text)
        local setclipboard = getfenv().setclipboard
        if typeof(setclipboard) ~= "function" then
            Bridge:Notify("Clipboard", "No clipboard access in this executor.", 3)
            return
        end
        pcall(setclipboard, text)
        Bridge:Notify("Clipboard", text, 3)
    end

    ACTIONS.CopyDiscord = function() copy(LINKS.Discord) end
    ACTIONS.CopyWiki    = function() copy(LINKS.Wiki) end
    ACTIONS.CopyRepo    = function() copy(LINKS.Repo) end

    --! Build ---------------------------------------------------------------------

    local function build()
        -- Validate BEFORE the window exists. CreateWindow applies its Theme through
        -- a pcall with a fallback to 'Default', so it self-heals; ModifyTheme does
        -- not -- a bad name there leaves Rayfield's SelectedTheme nil and every
        -- later colour assignment fails ("Color3 expected, got nil"), which is
        -- exactly why the window opened with no buttons.
        --
        -- UISettings.Theme can be a Fluent name ("VSC Dark High Contrast") from an
        -- older UISettings.ttwizz, or even a non-string. IsValidTheme rejects both.
        local wantedTheme = Bridge:IsValidTheme(UISettings.Theme) and UISettings.Theme or "Default"
        UISettings.Theme = wantedTheme

        local Window = Bridge:Window({
            title      = "Open Aimbot " .. UI.Version,
            toggleKey  = UISettings.MinimizeKey or "K",
            theme      = wantedTheme,
            configName = "OpenAimbot",
        })

        UI.ThemeNames = Bridge:ThemeNames()

        for _, TabSpec in ipairs(SCHEMA) do
            local visible = 0
            for _, SectionSpec in ipairs(TabSpec.sections) do
                if not SectionSpec.needs or allows(SectionSpec.needs, UI.Caps) then
                    for _, Control in ipairs(SectionSpec.controls) do
                        if allows(Control.needs, UI.Caps) then visible = visible + 1 end
                    end
                end
            end

            if visible > 0 then
                -- Rayfield resolves tab icons by name; an unknown name must not
                -- take the whole build down.
                local ok, Tab = pcall(function() return Bridge:Tab(TabSpec.tab, TabSpec.icon) end)
                if not ok then Tab = Bridge:Tab(TabSpec.tab) end
                UI[TabSpec.tab] = Tab

                for _, SectionSpec in ipairs(TabSpec.sections) do
                    if not SectionSpec.needs or allows(SectionSpec.needs, UI.Caps) then
                        Bridge:Section(Tab, SectionSpec.name)

                        for _, Control in ipairs(SectionSpec.controls) do
                            if allows(Control.needs, UI.Caps) then
                                local id   = Control.id
                                local kind = Control.kind

                                -- Where does this control's value live?
                                local store = Control.ui and UISettings or Configuration

                                local function onChange(Value)
                                    store[id] = Value

                                    if Control.ui then
                                        if id == "Theme" then
                                            -- Validate: an unknown name nils out
                                            -- Rayfield's SelectedTheme for the rest
                                            -- of the session.
                                            UISettings.Theme = Bridge:SetTheme(Window, Value)
                                        end
                                        pcall(function() InterfaceManager:ExportSettings() end)
                                    end

                                    -- Keys that drive gameplay must become EnumItems
                                    -- (source.lua compares them with Input.KeyCode /
                                    -- Input.UserInputType). UI keys stay strings in
                                    -- UISettings, which is the shape the rest of the
                                    -- file expects.
                                    if not Control.ui and (id == "AimKey" or string.sub(id, -3) == "Key") then
                                        local input = Bridge.KeyToInput(Value)
                                        if input then Configuration[id] = input end
                                    end
                                end

                                if kind == "toggle" then
                                    Bridge:Toggle({ parent = Tab, id = id,
                                        name = Control.name, value = store[id],
                                        onChange = onChange })

                                elseif kind == "slider" then
                                    Bridge:Slider({ parent = Tab, id = id,
                                        name = Control.name, value = store[id],
                                        min = Control.min, max = Control.max,
                                        step = Control.step, suffix = Control.suffix,
                                        onChange = onChange })

                                elseif kind == "dropdown" then
                                    local values
                                    if Control.valuesFrom == "themes" then
                                        values = UI.ThemeNames
                                    elseif typeof(Control.values) == "function" then
                                        values = Control.values(UI.Caps)
                                    else
                                        values = Control.values
                                    end
                                    if Control.list then
                                        values = Configuration[Control.list] or {}
                                    end

                                    Bridge:Dropdown({ parent = Tab, id = id,
                                        name = Control.name, value = store[id],
                                        values = values or {}, multi = Control.multi,
                                        onChange = onChange })

                                elseif kind == "keybind" then
                                    Bridge:Keybind({ parent = Tab, id = id,
                                        name = Control.name, value = store[id],
                                        onChange = onChange })

                                elseif kind == "input" then
                                    local listKey, adding
                                    for candidate, spec in next, DYNAMIC do
                                        if spec.add == id then listKey, adding = candidate, true
                                        elseif spec.remove == id then listKey, adding = candidate, false
                                        end
                                    end

                                    Bridge:Input({ parent = Tab, id = id,
                                        name = Control.name, value = Control.default,
                                        placeholder = Control.placeholder,
                                        onChange = function(Text)
                                            if listKey and #Text > 0 then
                                                mutateList(listKey, Text, adding)
                                                Bridge:Set(id, "")
                                            elseif id == "WhitelistedGroup" or id == "BlacklistedGroup" then
                                                Configuration[id] = tonumber(Text) or 0
                                            end
                                        end })

                                elseif kind == "colorpicker" then
                                    Bridge:Colorpicker({ parent = Tab, id = id,
                                        name = Control.name, value = store[id],
                                        onChange = onChange })

                                elseif kind == "button" then
                                    Bridge:Button({ parent = Tab, id = id,
                                        name = Control.name,
                                        onClick = ACTIONS[Control.action] or function() end })

                                elseif kind == "label" then
                                    Bridge:Label(Tab, Control.caption or Control.name or "")
                                end
                            end
                        end
                    end
                end
            end
        end

        -- Push the populated lists into the dropdowns that were built empty.
        for listKey in next, DYNAMIC do refreshList(listKey) end

        -- Keys: source.lua compares against EnumItems, so store EnumItems.
        for _, id in ipairs({ "AimKey", "SpinKey", "TriggerKey", "FoVKey", "ESPKey" }) do
            local raw = Configuration[id]
            local input = Bridge.KeyToInput(typeof(raw) == "string" and raw or "")
            if input then
                Configuration[id] = input
            else
                Configuration[id] = Bridge.KeyToInput("Q")
            end
        end

        return Window
    end

    local Window = build()

    -- Components that are purely cosmetic in the old Fluent window and have no
    -- Rayfield equivalent. Kept so nothing that reads them breaks.
    UISettings.Acrylic      = UISettings.Acrylic or false
    UISettings.Transparency = UISettings.Transparency ~= nil and UISettings.Transparency or true

    --! Fluent compatibility shim -------------------------------------------------
    -- The rest of source.lua is written against Fluent's object model:
    --
    --   Fluent.Unloaded               render loop teardown (2431)
    --   Fluent.Address                premium group via tonumber(_, 8)
    --   Fluent.Theme / Fluent.Themes  theme dropdown
    --   Fluent.MinimizeKey            keybind default
    --   Fluent.Options[id]:SetValue() called live from the render loop (2026,
    --                                 2029, 2130-2132)
    --   Fluent.Options[id].Value      config export
    --   Fluent:Notify / :Dialog
    --
    -- Rayfield has no Options registry, so Options is rebuilt here as proxies over
    -- Bridge.Elements. Colour options keep Fluent's convention: SetValue accepts
    -- {H,S,V}, SetValueRGB accepts a Color3.

    Fluent = {
        Unloaded      = false,
        Address       = tostring(UI.PremiumGroupId),
        PremiumGroupId = UI.PremiumGroupId,
        Theme         = UISettings.Theme or "Default",
        Themes        = UI.ThemeNames,
        Options       = {},
        MinimizeKey   = UISettings.MinimizeKey or "K",
        Version       = UI.Version,
    }

    local function hsvToColor3(h, s, v)
        local c = Color3.fromHSV(h, s, v)
        return c
    end

    for id, element in next, Bridge.Elements do
        local proxy = {}

        function proxy:SetValue(value)
            if typeof(value) == "table" then
                if value.Hue then
                    self:SetValueRGB(hsvToColor3(value.Hue, value[2] or 1, value[3] or 1))
                elseif value[1] then
                    self:SetValueRGB(hsvToColor3(value[1], value[2] or 1, value[3] or 1))
                end
                return
            end
            Bridge:Set(id, value)
            Configuration[id] = value
        end

        function proxy:SetValueRGB(color)
            Bridge:Set(id, color)
            Configuration[id] = color
        end

        setmetatable(proxy, {
            __index = function(_, key)
                if key == "Value" then
                    return Configuration[id] ~= nil and Configuration[id] or Bridge.Values[id]
                end
                return nil
            end,
        })

        Fluent.Options[id] = proxy
    end

    function Fluent:Notify(data)
        if typeof(data) == "table" then
            Bridge:Notify(data.Title, data.Content, data.Duration)
        else
            Bridge:Notify("Notice", tostring(data), 3)
        end
    end

    function Fluent:SetTheme(name)
        local applied = Bridge:SetTheme(Window, name)
        Fluent.Theme     = applied
        UISettings.Theme = applied
        pcall(function() InterfaceManager:ExportSettings() end)
    end

    function Fluent:Dialog(data)
        if typeof(data) == "table" then
            Bridge:Notify(data.Title, data.Content, 6)
        end
    end

    Fluent.MinimizeKeybind = Fluent.Options.MinimizeKey

    --! Unload --------------------------------------------------------------------

    Bridge:OnUnload(function()
        Fluent.Unloaded = true
        Bridge.Unloaded = true
    end)

    --! Live inspection -----------------------------------------------------------
    -- Everything above is local to this chunk, so from another script (or the
    -- executor console) there was previously no way to see why the aimbot was not
    -- engaging. This publishes a handle to the same tables the script uses, so
    -- state can be read and corrected at runtime:
    --
    --     print(getgenv().OpenAimbot:Report())
    --     getgenv().OpenAimbot.Configuration.Aimbot = true

    do
        local Runtime = {
            Configuration = Configuration,
            UISettings    = UISettings,
            UI            = UI,
            Fluent        = Fluent,
            Bridge        = Bridge,
        }

        local AIM_GATES = {
            "Aimbot", "AimMode", "AimKey", "AimPart", "FoVCheck", "FoVRadius",
            "AliveCheck", "TeamCheck", "FriendCheck", "FollowCheck",
            "VerifiedBadgeCheck", "WallCheck", "WaterCheck", "MagnitudeCheck",
            "TransparencyCheck", "IgnoredPlayersCheck", "TargetPlayersCheck",
            "WhitelistedGroupCheck", "BlacklistedGroupCheck", "PremiumCheck",
            "OnePressAimingMode", "OffAimbotAfterKill", "SilentAimChance",
        }

        local function describe(value)
            if typeof(value) == "EnumItem" then
                return tostring(value.Name) .. " <" .. tostring(value.EnumType) .. ">"
            elseif typeof(value) == "Color3" then
                return "Color3"
            elseif typeof(value) == "table" then
                local parts = {}
                for i, v in ipairs(value) do parts[i] = tostring(v) end
                return "{" .. table.concat(parts, ", ") .. "}"
            end
            return tostring(value)
        end

        -- Every condition that can stop the aim loop from engaging, in the order
        -- source.lua checks them.
        function Runtime:Report()
            local lines = { "Open Aimbot " .. tostring(UI.Version), "" }

            for _, key in ipairs(AIM_GATES) do
                lines[#lines + 1] = string.format("  %-22s %s", key,
                    describe(Configuration[key]))
            end

            lines[#lines + 1] = ""
            lines[#lines + 1] = string.format("  %-22s %s", "RenderingMode",
                tostring(UISettings.RenderingMode))

            local mode = UISettings.RenderingMode
            lines[#lines + 1] = string.format("  %-22s %s", "RunService[mode]",
                typeof(RunService[mode]) == "RBXScriptSignal" and "valid" or "NIL -- render loop cannot start")

            lines[#lines + 1] = string.format("  %-22s %s", "Rayfield loaded",
                typeof(Fluent) == "table" and not Fluent.Unloaded and "yes" or "no")
            lines[#lines + 1] = string.format("  %-22s %s", "Drawing available",
                tostring(getfenv().Drawing ~= nil))
            lines[#lines + 1] = string.format("  %-22s %s", "mousemoverel",
                tostring(getfenv().mousemoverel ~= nil))
            lines[#lines + 1] = string.format("  %-22s %s", "Session time",
                string.format("%.1fs", os.clock()))

            return table.concat(lines, "\n")
        end

        getgenv().OpenAimbot = Runtime
    end

end


local SensitivityChanged; SensitivityChanged = UserInputService:GetPropertyChangedSignal("MouseDeltaSensitivity"):Connect(function()
    if not Fluent then
        SensitivityChanged:Disconnect()
    elseif not Aiming or not DEBUG and (getfenv().mousemoverel and IsComputer and Configuration.AimMode == "Mouse" or getfenv().hookmetamethod and getfenv().newcclosure and getfenv().checkcaller and getfenv().getnamecallmethod and Configuration.AimMode == "Silent") then
        MouseSensitivity = UserInputService.MouseDeltaSensitivity
    end
end)


--! UI

-- The UI is constructed by dist/ui.bundle.lua, spliced in above. See
-- ui/schema.lua for the control tree and ui/bridge.lua for the adapter.


--! Notifications Handler

local function Notify(Message)
    if Fluent and typeof(Message) == "string" then
        Fluent:Notify({
            Title = string.format("%s 🔥FREE🔥", string.format(MonthlyLabels[os.date("*t").month], "Open Aimbot")),
            Content = Message,
            SubContent = "By @ttwiz_z",
            Duration = 1.5
        })
    end
end

Notify("✨Upgrade to unlock all Options✨")


--! Fields Handler

local FieldsHandler = {}

function FieldsHandler:ResetAimbotFields(SaveAiming, SaveTarget)
    Aiming = SaveAiming and Aiming or false
    Target = SaveTarget and Target or nil
    if Tween then
        Tween:Cancel()
        Tween = nil
    end
    UserInputService.MouseDeltaSensitivity = MouseSensitivity
end

function FieldsHandler:ResetSecondaryFields()
    Spinning = false
    Triggering = false
    ShowingFoV = false
    ShowingESP = false
end


--! Input Handler

do
    if IsComputer then
        local InputBegan; InputBegan = UserInputService.InputBegan:Connect(function(Input)
            if not Fluent then
                InputBegan:Disconnect()
            elseif not UserInputService:GetFocusedTextBox() then
                if Configuration.Aimbot and (Input.KeyCode == Configuration.AimKey or Input.UserInputType == Configuration.AimKey) then
                    if Aiming then
                        FieldsHandler:ResetAimbotFields()
                        Notify("[Aiming Mode]: OFF")
                    else
                        Aiming = true
                        Notify("[Aiming Mode]: ON")
                    end
                elseif Configuration.SpinBot and (Input.KeyCode == Configuration.SpinKey or Input.UserInputType == Configuration.SpinKey) then
                    if Spinning then
                        Spinning = false
                        Notify("[Spinning Mode]: OFF")
                    else
                        Spinning = true
                        Notify("[Spinning Mode]: ON")
                    end
                elseif not DEBUG and getfenv().mouse1click and Configuration.TriggerBot and (Input.KeyCode == Configuration.TriggerKey or Input.UserInputType == Configuration.TriggerKey) then
                    if Triggering then
                        Triggering = false
                        Notify("[Triggering Mode]: OFF")
                    else
                        Triggering = true
                        Notify("[Triggering Mode]: ON")
                    end
                elseif not DEBUG and getfenv().Drawing and getfenv().Drawing.new and Configuration.FoV and (Input.KeyCode == Configuration.FoVKey or Input.UserInputType == Configuration.FoVKey) then
                    if ShowingFoV then
                        ShowingFoV = false
                        Notify("[FoV Show]: OFF")
                    else
                        ShowingFoV = true
                        Notify("[FoV Show]: ON")
                    end
                elseif not DEBUG and getfenv().Drawing and getfenv().Drawing.new and (Configuration.ESPBox or Configuration.NameESP or Configuration.HealthESP or Configuration.MagnitudeESP or Configuration.TracerESP) and (Input.KeyCode == Configuration.ESPKey or Input.UserInputType == Configuration.ESPKey) then
                    if ShowingESP then
                        ShowingESP = false
                        Notify("[ESP Show]: OFF")
                    else
                        ShowingESP = true
                        Notify("[ESP Show]: ON")
                    end
                end
            end
        end)

        local InputEnded; InputEnded = UserInputService.InputEnded:Connect(function(Input)
            if not Fluent then
                InputEnded:Disconnect()
            elseif not UserInputService:GetFocusedTextBox() then
                if Aiming and not Configuration.OnePressAimingMode and (Input.KeyCode == Configuration.AimKey or Input.UserInputType == Configuration.AimKey) then
                    FieldsHandler:ResetAimbotFields()
                    Notify("[Aiming Mode]: OFF")
                elseif Spinning and not Configuration.OnePressSpinningMode and (Input.KeyCode == Configuration.SpinKey or Input.UserInputType == Configuration.SpinKey) then
                    Spinning = false
                    Notify("[Spinning Mode]: OFF")
                elseif Triggering and not Configuration.OnePressTriggeringMode and (Input.KeyCode == Configuration.TriggerKey or Input.UserInputType == Configuration.TriggerKey) then
                    Triggering = false
                    Notify("[Triggering Mode]: OFF")
                end
            end
        end)

        local WindowFocused; WindowFocused = UserInputService.WindowFocused:Connect(function()
            if not Fluent then
                WindowFocused:Disconnect()
            else
                RobloxActive = true
            end
        end)

        local WindowFocusReleased; WindowFocusReleased = UserInputService.WindowFocusReleased:Connect(function()
            if not Fluent then
                WindowFocusReleased:Disconnect()
            else
                RobloxActive = false
            end
        end)
    end
end


--! Math Handler

local MathHandler = {}

function MathHandler:CalculateDirection(Origin, Position, Magnitude)
    return typeof(Origin) == "Vector3" and typeof(Position) == "Vector3" and typeof(Magnitude) == "number" and (Position - Origin).Unit * Magnitude or Vector3.zero
end

function MathHandler:CalculateChance(Percentage)
    return typeof(Percentage) == "number" and math.round(math.clamp(Percentage, 1, 100)) / 100 >= math.round(Random.new():NextNumber() * 100) / 100 or false
end

function MathHandler:Abbreviate(Number)
    if typeof(Number) == "number" then
        local Abbreviations = {
            D = 10 ^ 33,
            N = 10 ^ 30,
            O = 10 ^ 27,
            Sp = 10 ^ 24,
            Sx = 10 ^ 21,
            Qn = 10 ^ 18,
            Qd = 10 ^ 15,
            T = 10 ^ 12,
            B = 10 ^ 9,
            M = 10 ^ 6,
            K = 10 ^ 3
        }
        local Selected = 0
        local Result = tostring(math.round(Number))
        for Key, Value in next, Abbreviations do
            if math.abs(Number) < 10 ^ 36 then
                if math.abs(Number) >= Value and Value > Selected then
                    Selected = Value
                    Result = string.format("%s%s", tostring(math.round(Number / Value)), Key)
                end
            else
                Result = "inf"
                break
            end
        end
        return Result
    end
    return Number
end


--! Targets Handler

local function IsReady(Target)
    if Target and Target:FindFirstChildWhichIsA("Humanoid") and Configuration.AimPart and Target:FindFirstChild(Configuration.AimPart) and Target:FindFirstChild(Configuration.AimPart):IsA("BasePart") and Player.Character and Player.Character:FindFirstChildWhichIsA("Humanoid") and Player.Character:FindFirstChild(Configuration.AimPart) and Player.Character:FindFirstChild(Configuration.AimPart):IsA("BasePart") then
        local _Player = Players:GetPlayerFromCharacter(Target)
        if not _Player or _Player == Player then
            return false
        end
        local Humanoid = Target:FindFirstChildWhichIsA("Humanoid")
        local Head = Target:FindFirstChildWhichIsA("Head")
        local TargetPart = Target:FindFirstChild(Configuration.AimPart)
        local NativePart = Player.Character:FindFirstChild(Configuration.AimPart)
        if Configuration.AliveCheck and Humanoid.Health == 0 or Configuration.GodCheck and (Humanoid.Health >= 10 ^ 36 or Target:FindFirstChildWhichIsA("ForceField")) then
            return false
        elseif Configuration.TeamCheck and _Player.TeamColor == Player.TeamColor or Configuration.FriendCheck and _Player:IsFriendsWith(Player.UserId) then
            return false
        elseif Configuration.FollowCheck and _Player.FollowUserId == Player.UserId or Configuration.VerifiedBadgeCheck and _Player.HasVerifiedBadge then
            return false
        elseif Configuration.WallCheck then
            local RayDirection = MathHandler:CalculateDirection(NativePart.Position, TargetPart.Position, (TargetPart.Position - NativePart.Position).Magnitude)
            local RaycastParameters = RaycastParams.new()
            RaycastParameters.FilterType = Enum.RaycastFilterType.Exclude
            RaycastParameters.FilterDescendantsInstances = { Player.Character }
            RaycastParameters.IgnoreWater = not Configuration.WaterCheck
            local RaycastResult = workspace:Raycast(NativePart.Position, RayDirection, RaycastParameters)
            if not RaycastResult or not RaycastResult.Instance or not RaycastResult.Instance:FindFirstAncestor(_Player.Name) then
                return false
            end
        elseif Configuration.MagnitudeCheck and (TargetPart.Position - NativePart.Position).Magnitude > Configuration.TriggerMagnitude then
            return false
        elseif Configuration.TransparencyCheck and Head and Head:IsA("BasePart") and Head.Transparency >= Configuration.IgnoredTransparency then
            return false
        elseif Configuration.WhitelistedGroupCheck and _Player:IsInGroup(Configuration.WhitelistedGroup) or Configuration.BlacklistedGroupCheck and not _Player:IsInGroup(Configuration.BlacklistedGroup) or Configuration.PremiumCheck and _Player:IsInGroup(Fluent.PremiumGroupId) then
            return false
        elseif Configuration.IgnoredPlayersCheck and table.find(Configuration.IgnoredPlayers, _Player.Name) or Configuration.TargetPlayersCheck and not table.find(Configuration.TargetPlayers, _Player.Name) then
            return false
        end
        local OffsetIncrement = Configuration.UseOffset and (Configuration.AutoOffset and Vector3.new(0, TargetPart.Position.Y * Configuration.StaticOffsetIncrement * (TargetPart.Position - NativePart.Position).Magnitude / 1000 <= Configuration.MaxAutoOffset and TargetPart.Position.Y * Configuration.StaticOffsetIncrement * (TargetPart.Position - NativePart.Position).Magnitude / 1000 or Configuration.MaxAutoOffset, 0) + Humanoid.MoveDirection * Configuration.DynamicOffsetIncrement / 10 or Configuration.OffsetType == "Static" and Vector3.new(0, TargetPart.Position.Y * Configuration.StaticOffsetIncrement / 10, 0) or Configuration.OffsetType == "Dynamic" and Humanoid.MoveDirection * Configuration.DynamicOffsetIncrement / 10 or Vector3.new(0, TargetPart.Position.Y * Configuration.StaticOffsetIncrement / 10, 0) + Humanoid.MoveDirection * Configuration.DynamicOffsetIncrement / 10) or Vector3.zero
        local NoiseFrequency = Configuration.UseNoise and Vector3.new(Random.new():NextNumber(-Configuration.NoiseFrequency / 100, Configuration.NoiseFrequency / 100), Random.new():NextNumber(-Configuration.NoiseFrequency / 100, Configuration.NoiseFrequency / 100), Random.new():NextNumber(-Configuration.NoiseFrequency / 100, Configuration.NoiseFrequency / 100)) or Vector3.zero
        return true, Target, { workspace.CurrentCamera:WorldToViewportPoint(TargetPart.Position + OffsetIncrement + NoiseFrequency) }, TargetPart.Position + OffsetIncrement + NoiseFrequency, (TargetPart.Position + OffsetIncrement + NoiseFrequency - NativePart.Position).Magnitude, CFrame.new(TargetPart.Position + OffsetIncrement + NoiseFrequency) * CFrame.fromEulerAnglesYXZ(math.rad(TargetPart.Orientation.X), math.rad(TargetPart.Orientation.Y), math.rad(TargetPart.Orientation.Z)), TargetPart
    end
    return false
end


--! Arguments Handler

local ValidArguments = {
    Raycast = {
        Required = 3,
        Arguments = { "Instance", "Vector3", "Vector3", "RaycastParams" }
    },
    FindPartOnRay = {
        Required = 2,
        Arguments = { "Instance", "Ray", "Instance", "boolean", "boolean" }
    },
    FindPartOnRayWithIgnoreList = {
        Required = 3,
        Arguments = { "Instance", "Ray", "table", "boolean", "boolean" }
    },
    FindPartOnRayWithWhitelist = {
        Required = 3,
        Arguments = { "Instance", "Ray", "table", "boolean" }
    }
}

local function ValidateArguments(Arguments, Method)
    if typeof(Arguments) ~= "table" or typeof(Method) ~= "table" or #Arguments < Method.Required then
        return false
    end
    local Matches = 0
    for Index, Argument in next, Arguments do
        if typeof(Argument) == Method.Arguments[Index] then
            Matches = Matches + 1
        end
    end
    return Matches >= Method.Required
end


--! Silent Aim Handler

do
    if not DEBUG and getfenv().hookmetamethod and getfenv().newcclosure and getfenv().checkcaller and getfenv().getnamecallmethod then
        local OldIndex; OldIndex = getfenv().hookmetamethod(game, "__index", getfenv().newcclosure(function(self, Index)
            if Fluent and not getfenv().checkcaller() and Configuration.AimMode == "Silent" and table.find(Configuration.SilentAimMethods, "Mouse.Hit / Mouse.Target") and Aiming and IsReady(Target) and select(3, IsReady(Target))[2] and MathHandler:CalculateChance(Configuration.SilentAimChance) and self == Mouse then
                if Index == "Hit" or Index == "hit" then
                    return select(6, IsReady(Target))
                elseif Index == "Target" or Index == "target" then
                    return select(7, IsReady(Target))
                elseif Index == "X" or Index == "x" then
                    return select(3, IsReady(Target))[1].X
                elseif Index == "Y" or Index == "y" then
                    return select(3, IsReady(Target))[1].Y
                elseif Index == "UnitRay" or Index == "unitRay" then
                    return Ray.new(self.Origin, (select(6, IsReady(Target)) - self.Origin).Unit)
                end
            end
            return OldIndex(self, Index)
        end))

        local OldNameCall; OldNameCall = getfenv().hookmetamethod(game, "__namecall", getfenv().newcclosure(function(...)
            local Method = getfenv().getnamecallmethod()
            local Arguments = { ... }
            local self = Arguments[1]
            if Fluent and not getfenv().checkcaller() and Configuration.AimMode == "Silent" and Aiming and IsReady(Target) and select(3, IsReady(Target))[2] and MathHandler:CalculateChance(Configuration.SilentAimChance) then
                if table.find(Configuration.SilentAimMethods, "GetMouseLocation") and self == UserInputService and (Method == "GetMouseLocation" or Method == "getMouseLocation") then
                    return Vector2.new(select(3, IsReady(Target))[1].X, select(3, IsReady(Target))[1].Y)
                elseif table.find(Configuration.SilentAimMethods, "Raycast") and self == workspace and (Method == "Raycast" or Method == "raycast") and ValidateArguments(Arguments, ValidArguments.Raycast) then
                    Arguments[3] = MathHandler:CalculateDirection(Arguments[2], select(4, IsReady(Target)), select(5, IsReady(Target)))
                    return OldNameCall(table.unpack(Arguments))
                elseif table.find(Configuration.SilentAimMethods, "FindPartOnRay") and self == workspace and (Method == "FindPartOnRay" or Method == "findPartOnRay") and ValidateArguments(Arguments, ValidArguments.FindPartOnRay) then
                    Arguments[2] = Ray.new(Arguments[2].Origin, MathHandler:CalculateDirection(Arguments[2].Origin, select(4, IsReady(Target)), select(5, IsReady(Target))))
                    return OldNameCall(table.unpack(Arguments))
                elseif table.find(Configuration.SilentAimMethods, "FindPartOnRayWithIgnoreList") and self == workspace and (Method == "FindPartOnRayWithIgnoreList" or Method == "findPartOnRayWithIgnoreList") and ValidateArguments(Arguments, ValidArguments.FindPartOnRayWithIgnoreList) then
                    Arguments[2] = Ray.new(Arguments[2].Origin, MathHandler:CalculateDirection(Arguments[2].Origin, select(4, IsReady(Target)), select(5, IsReady(Target))))
                    return OldNameCall(table.unpack(Arguments))
                elseif table.find(Configuration.SilentAimMethods, "FindPartOnRayWithWhitelist") and self == workspace and (Method == "FindPartOnRayWithWhitelist" or Method == "findPartOnRayWithWhitelist") and ValidateArguments(Arguments, ValidArguments.FindPartOnRayWithWhitelist) then
                    Arguments[2] = Ray.new(Arguments[2].Origin, MathHandler:CalculateDirection(Arguments[2].Origin, select(4, IsReady(Target)), select(5, IsReady(Target))))
                    return OldNameCall(table.unpack(Arguments))
                end
            end
            return OldNameCall(...)
        end))
    end
end


--! Bots Handler

local function HandleBots()
    if Spinning and Configuration.SpinPart and Player.Character and Player.Character:FindFirstChildWhichIsA("Humanoid") and Player.Character:FindFirstChild(Configuration.SpinPart) and Player.Character:FindFirstChild(Configuration.SpinPart):IsA("BasePart") then
        Player.Character:FindFirstChild(Configuration.SpinPart).CFrame = Player.Character:FindFirstChild(Configuration.SpinPart).CFrame * CFrame.fromEulerAnglesXYZ(0, math.rad(Configuration.SpinBotVelocity), 0)
    end
    if not DEBUG and getfenv().mouse1click and IsComputer and Triggering and (Configuration.SmartTriggerBot and Aiming or not Configuration.SmartTriggerBot) and Mouse.Target and IsReady(Mouse.Target:FindFirstAncestorWhichIsA("Model")) and MathHandler:CalculateChance(Configuration.TriggerBotChance) then
        getfenv().mouse1click()
    end
end


--! Random Parts Handler

local function HandleRandomParts()
    if Fluent and os.clock() - Clock >= 1 then
        if Configuration.RandomAimPart and #Configuration.AimPartDropdownValues > 0 then
            Fluent.Options.AimPart:SetValue(Configuration.AimPartDropdownValues[Random.new():NextInteger(1, #Configuration.AimPartDropdownValues)])
        end
        if Configuration.RandomSpinPart and #Configuration.SpinPartDropdownValues > 0 then
            Fluent.Options.SpinPart:SetValue(Configuration.SpinPartDropdownValues[Random.new():NextInteger(1, #Configuration.SpinPartDropdownValues)])
        end
        Clock = os.clock()
    end
end


--! Visuals Handler

local VisualsHandler = {}

function VisualsHandler:Visualize(Object)
    if not DEBUG and Fluent and getfenv().Drawing and getfenv().Drawing.new and typeof(Object) == "string" then
        if string.lower(Object) == "fov" then
            local FoV = getfenv().Drawing.new("Circle")
            FoV.Visible = false
            FoV.ZIndex = 4
            FoV.NumSides = 1000
            FoV.Radius = Configuration.FoVRadius
            FoV.Thickness = Configuration.FoVThickness
            FoV.Transparency = Configuration.FoVOpacity
            FoV.Filled = Configuration.FoVFilled
            FoV.Color = Configuration.FoVColour
            return FoV
        elseif string.lower(Object) == "espbox" then
            local ESPBox = getfenv().Drawing.new("Square")
            ESPBox.Visible = false
            ESPBox.ZIndex = 2
            ESPBox.Thickness = Configuration.ESPThickness
            ESPBox.Transparency = Configuration.ESPOpacity
            ESPBox.Filled = Configuration.ESPBoxFilled
            ESPBox.Color = Configuration.ESPColour
            return ESPBox
        elseif string.lower(Object) == "nameesp" then
            local NameESP = getfenv().Drawing.new("Text")
            NameESP.Visible = false
            NameESP.ZIndex = 3
            NameESP.Center = true
            NameESP.Outline = true
            NameESP.OutlineColor = Configuration.NameESPOutlineColour
            NameESP.Font = getfenv().Drawing.Fonts and getfenv().Drawing.Fonts[Configuration.NameESPFont]
            NameESP.Size = Configuration.NameESPSize
            NameESP.Transparency = Configuration.ESPOpacity
            NameESP.Color = Configuration.ESPColour
            return NameESP
        elseif string.lower(Object) == "traceresp" then
            local TracerESP = getfenv().Drawing.new("Line")
            TracerESP.Visible = false
            TracerESP.ZIndex = 1
            TracerESP.Thickness = Configuration.ESPThickness
            TracerESP.Transparency = Configuration.ESPOpacity
            TracerESP.Color = Configuration.ESPColour
            return TracerESP
        end
    end
    return nil
end

local Visuals = { FoV = VisualsHandler:Visualize("FoV") }

function VisualsHandler:ClearVisual(Visual, Key)
    local FoundVisual = table.find(Visuals, Visual)
    if Visual and (FoundVisual or Key == "FoV") then
        if Visual.Destroy then
            Visual:Destroy()
        elseif Visual.Remove then
            Visual:Remove()
        end
        if FoundVisual then
            table.remove(Visuals, FoundVisual)
        elseif Key == "FoV" then
            Visuals.FoV = nil
        end
    end
end

function VisualsHandler:ClearVisuals()
    for Key, Visual in next, Visuals do
        self:ClearVisual(Visual, Key)
    end
end

function VisualsHandler:VisualizeFoV()
    if not Fluent then
        return self:ClearVisuals()
    end
    local MouseLocation = UserInputService:GetMouseLocation()
    Visuals.FoV.Position = Vector2.new(MouseLocation.X, MouseLocation.Y)
    Visuals.FoV.Radius = Configuration.FoVRadius
    Visuals.FoV.Thickness = Configuration.FoVThickness
    Visuals.FoV.Transparency = Configuration.FoVOpacity
    Visuals.FoV.Filled = Configuration.FoVFilled
    Visuals.FoV.Color = Configuration.FoVColour
    Visuals.FoV.Visible = ShowingFoV
end

function VisualsHandler:RainbowVisuals()
    if not Fluent then
        self:ClearVisuals()
    elseif Configuration.RainbowVisuals then
        local Hue = os.clock() % Configuration.RainbowDelay / Configuration.RainbowDelay
        Fluent.Options.FoVColour:SetValue({ Hue, 1, 1 })
        Fluent.Options.NameESPOutlineColour:SetValue({ 1 - Hue, 1, 1 })
        Fluent.Options.ESPColour:SetValue({ Hue, 1, 1 })
    end
end


--! ESP Library

local ESPLibrary = {}

function ESPLibrary:Initialize(_Character)
    if not Fluent then
        VisualsHandler:ClearVisuals()
        return nil
    elseif typeof(_Character) ~= "Instance" then
        return nil
    end
    local self = setmetatable({}, { __index = self })
    self.Player = Players:GetPlayerFromCharacter(_Character)
    self.Character = _Character
    self.ESPBox = VisualsHandler:Visualize("ESPBox")
    self.NameESP = VisualsHandler:Visualize("NameESP")
    self.HealthESP = VisualsHandler:Visualize("NameESP")
    self.MagnitudeESP = VisualsHandler:Visualize("NameESP")
    self.PremiumESP = VisualsHandler:Visualize("NameESP")
    self.TracerESP = VisualsHandler:Visualize("TracerESP")
    table.insert(Visuals, self.ESPBox)
    table.insert(Visuals, self.NameESP)
    table.insert(Visuals, self.HealthESP)
    table.insert(Visuals, self.MagnitudeESP)
    table.insert(Visuals, self.PremiumESP)
    table.insert(Visuals, self.TracerESP)
    local Head = self.Character:FindFirstChild("Head")
    local HumanoidRootPart = self.Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = self.Character:FindFirstChildWhichIsA("Humanoid")
    if Head and Head:IsA("BasePart") and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Humanoid then
        local IsCharacterReady = true
        if Configuration.SmartESP then
            IsCharacterReady = IsReady(self.Character)
        end
        local HumanoidRootPartPosition, IsInViewport = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position)
        local HeadPosition = workspace.CurrentCamera:WorldToViewportPoint(Head.Position)
        local TopPosition = workspace.CurrentCamera:WorldToViewportPoint(Head.Position + Vector3.new(0, 0.5, 0))
        local BottomPosition = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position - Vector3.new(0, 3, 0))
        if IsInViewport then
            self.ESPBox.Size = Vector2.new(2350 / HumanoidRootPartPosition.Z, TopPosition.Y - BottomPosition.Y)
            self.ESPBox.Position = Vector2.new(HumanoidRootPartPosition.X - self.ESPBox.Size.X / 2, HumanoidRootPartPosition.Y - self.ESPBox.Size.Y / 2)
            self.NameESP.Text = Aiming and IsReady(Target) and self.Character == Target and string.format("🎯@%s🎯", self.Player.Name) or string.format("@%s", self.Player.Name)
            self.NameESP.Position = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y + self.ESPBox.Size.Y / 2 - 25)
            self.HealthESP.Text = string.format("[%s%%]", MathHandler:Abbreviate(Humanoid.Health))
            self.HealthESP.Position = Vector2.new(HumanoidRootPartPosition.X, HeadPosition.Y)
            self.MagnitudeESP.Text = string.format("[%sm]", Player.Character and Player.Character:FindFirstChild("Head") and Player.Character:FindFirstChild("Head"):IsA("BasePart") and MathHandler:Abbreviate((Head.Position - Player.Character:FindFirstChild("Head").Position).Magnitude) or "?")
            self.MagnitudeESP.Position = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y)
            self.PremiumESP.Text = PremiumLabels[Random.new():NextInteger(1, #PremiumLabels)]
            self.PremiumESP.Position = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y - self.ESPBox.Size.Y / 2)
            self.TracerESP.From = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y)
            self.TracerESP.To = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y - self.ESPBox.Size.Y / 2)
            if Configuration.ESPUseTeamColour and not Configuration.RainbowVisuals then
                local TeamColour = self.Player.TeamColor.Color
                local InvertedTeamColour = Color3.fromRGB(255 - TeamColour.R * 255, 255 - TeamColour.G * 255, 255 - TeamColour.B * 255)
                self.ESPBox.Color = TeamColour
                self.NameESP.OutlineColor = InvertedTeamColour
                self.NameESP.Color = TeamColour
                self.HealthESP.OutlineColor = InvertedTeamColour
                self.HealthESP.Color = TeamColour
                self.MagnitudeESP.OutlineColor = InvertedTeamColour
                self.MagnitudeESP.Color = TeamColour
                self.PremiumESP.OutlineColor = InvertedTeamColour
                self.PremiumESP.Color = TeamColour
                self.TracerESP.Color = TeamColour
            end
        end
        local ShowESP = ShowingESP and IsCharacterReady and IsInViewport
        self.ESPBox.Visible = Configuration.ESPBox and ShowESP
        self.NameESP.Visible = Configuration.NameESP and ShowESP
        self.HealthESP.Visible = Configuration.HealthESP and ShowESP
        self.MagnitudeESP.Visible = Configuration.MagnitudeESP and ShowESP
        self.PremiumESP.Visible = Configuration.NameESP and self.Player:IsInGroup(Fluent.PremiumGroupId) and ShowESP
        self.TracerESP.Visible = Configuration.TracerESP and ShowESP
    end
    return self
end

function ESPLibrary:Visualize()
    if not Fluent then
        return VisualsHandler:ClearVisuals()
    elseif not self.Character then
        return self:Disconnect()
    end
    local Head = self.Character:FindFirstChild("Head")
    local HumanoidRootPart = self.Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = self.Character:FindFirstChildWhichIsA("Humanoid")
    if Head and Head:IsA("BasePart") and HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Humanoid then
        local IsCharacterReady = true
        if Configuration.SmartESP then
            IsCharacterReady = IsReady(self.Character)
        end
        local HumanoidRootPartPosition, IsInViewport = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position)
        local HeadPosition = workspace.CurrentCamera:WorldToViewportPoint(Head.Position)
        local TopPosition = workspace.CurrentCamera:WorldToViewportPoint(Head.Position + Vector3.new(0, 0.5, 0))
        local BottomPosition = workspace.CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position - Vector3.new(0, 3, 0))
        if IsInViewport then
            self.ESPBox.Size = Vector2.new(2350 / HumanoidRootPartPosition.Z, TopPosition.Y - BottomPosition.Y)
            self.ESPBox.Position = Vector2.new(HumanoidRootPartPosition.X - self.ESPBox.Size.X / 2, HumanoidRootPartPosition.Y - self.ESPBox.Size.Y / 2)
            self.ESPBox.Thickness = Configuration.ESPThickness
            self.ESPBox.Transparency = Configuration.ESPOpacity
            self.ESPBox.Filled = Configuration.ESPBoxFilled
            self.NameESP.Text = Aiming and IsReady(Target) and self.Character == Target and string.format("🎯@%s🎯", self.Player.Name) or string.format("@%s", self.Player.Name)
            self.NameESP.Font = getfenv().Drawing.Fonts and getfenv().Drawing.Fonts[Configuration.NameESPFont]
            self.NameESP.Size = Configuration.NameESPSize
            self.NameESP.Transparency = Configuration.ESPOpacity
            self.NameESP.Position = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y + self.ESPBox.Size.Y / 2 - 25)
            self.HealthESP.Text = string.format("[%s%%]", MathHandler:Abbreviate(Humanoid.Health))
            self.HealthESP.Font = getfenv().Drawing.Fonts and getfenv().Drawing.Fonts[Configuration.NameESPFont]
            self.HealthESP.Size = Configuration.NameESPSize
            self.HealthESP.Transparency = Configuration.ESPOpacity
            self.HealthESP.Position = Vector2.new(HumanoidRootPartPosition.X, HeadPosition.Y)
            self.MagnitudeESP.Text = string.format("[%sm]", Player.Character and Player.Character:FindFirstChild("Head") and Player.Character:FindFirstChild("Head"):IsA("BasePart") and MathHandler:Abbreviate((Head.Position - Player.Character:FindFirstChild("Head").Position).Magnitude) or "?")
            self.MagnitudeESP.Font = getfenv().Drawing.Fonts and getfenv().Drawing.Fonts[Configuration.NameESPFont]
            self.MagnitudeESP.Size = Configuration.NameESPSize
            self.MagnitudeESP.Transparency = Configuration.ESPOpacity
            self.MagnitudeESP.Position = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y)
            self.PremiumESP.Text = PremiumLabels[Random.new():NextInteger(1, #PremiumLabels)]
            self.PremiumESP.Font = getfenv().Drawing.Fonts and getfenv().Drawing.Fonts[Configuration.NameESPFont]
            self.PremiumESP.Size = Configuration.NameESPSize
            self.PremiumESP.Transparency = Configuration.ESPOpacity
            self.PremiumESP.Position = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y - self.ESPBox.Size.Y / 2)
            self.TracerESP.Thickness = Configuration.ESPThickness
            self.TracerESP.Transparency = Configuration.ESPOpacity
            self.TracerESP.From = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y)
            self.TracerESP.To = Vector2.new(HumanoidRootPartPosition.X, HumanoidRootPartPosition.Y - self.ESPBox.Size.Y / 2)
            if Configuration.ESPUseTeamColour and not Configuration.RainbowVisuals then
                local TeamColour = self.Player.TeamColor.Color
                local InvertedTeamColour = Color3.fromRGB(255 - TeamColour.R * 255, 255 - TeamColour.G * 255, 255 - TeamColour.B * 255)
                self.ESPBox.Color = TeamColour
                self.NameESP.OutlineColor = InvertedTeamColour
                self.NameESP.Color = TeamColour
                self.HealthESP.OutlineColor = InvertedTeamColour
                self.HealthESP.Color = TeamColour
                self.MagnitudeESP.OutlineColor = InvertedTeamColour
                self.MagnitudeESP.Color = TeamColour
                self.PremiumESP.OutlineColor = InvertedTeamColour
                self.PremiumESP.Color = TeamColour
                self.TracerESP.Color = TeamColour
            else
                self.ESPBox.Color = Configuration.ESPColour
                self.NameESP.OutlineColor = Configuration.NameESPOutlineColour
                self.NameESP.Color = Configuration.ESPColour
                self.HealthESP.OutlineColor = Configuration.NameESPOutlineColour
                self.HealthESP.Color = Configuration.ESPColour
                self.MagnitudeESP.OutlineColor = Configuration.NameESPOutlineColour
                self.MagnitudeESP.Color = Configuration.ESPColour
                self.PremiumESP.OutlineColor = Configuration.NameESPOutlineColour
                self.PremiumESP.Color = Configuration.ESPColour
                self.TracerESP.Color = Configuration.ESPColour
            end
        end
        local ShowESP = ShowingESP and IsCharacterReady and IsInViewport
        self.ESPBox.Visible = Configuration.ESPBox and ShowESP
        self.NameESP.Visible = Configuration.NameESP and ShowESP
        self.HealthESP.Visible = Configuration.HealthESP and ShowESP
        self.MagnitudeESP.Visible = Configuration.MagnitudeESP and ShowESP
        self.PremiumESP.Visible = Configuration.NameESP and self.Player:IsInGroup(Fluent.PremiumGroupId) and ShowESP
        self.TracerESP.Visible = Configuration.TracerESP and ShowESP
    else
        self.ESPBox.Visible = false
        self.NameESP.Visible = false
        self.HealthESP.Visible = false
        self.MagnitudeESP.Visible = false
        self.PremiumESP.Visible = false
        self.TracerESP.Visible = false
    end
end

function ESPLibrary:Disconnect()
    self.Player = nil
    self.Character = nil
    VisualsHandler:ClearVisual(self.ESPBox)
    VisualsHandler:ClearVisual(self.NameESP)
    VisualsHandler:ClearVisual(self.HealthESP)
    VisualsHandler:ClearVisual(self.MagnitudeESP)
    VisualsHandler:ClearVisual(self.PremiumESP)
    VisualsHandler:ClearVisual(self.TracerESP)
end


--! Tracking Handler

local TrackingHandler = {}

local Tracking = {}
local Connections = {}

function TrackingHandler:VisualizeESP()
    for _, Tracked in next, Tracking do
        Tracked:Visualize()
    end
end

function TrackingHandler:DisconnectTracking(Key)
    if Key and Tracking[Key] then
        Tracking[Key]:Disconnect()
        Tracking[Key] = nil
    end
end

function TrackingHandler:DisconnectConnection(Key)
    if Key and Connections[Key] then
        for _, Connection in next, Connections[Key] do
            Connection:Disconnect()
        end
        Connections[Key] = nil
    end
end

function TrackingHandler:DisconnectConnections()
    for Key, _ in next, Connections do
        self:DisconnectConnection(Key)
    end
    for Key, _ in next, Tracking do
        self:DisconnectTracking(Key)
    end
end

function TrackingHandler:DisconnectAimbot()
    FieldsHandler:ResetAimbotFields()
    FieldsHandler:ResetSecondaryFields()
    self:DisconnectConnections()
    VisualsHandler:ClearVisuals()
end

local function CharacterAdded(_Character)
    if typeof(_Character) == "Instance" then
        local _Player = Players:GetPlayerFromCharacter(_Character)
        Tracking[_Player.UserId] = ESPLibrary:Initialize(_Character)
    end
end

local function CharacterRemoving(_Character)
    if typeof(_Character) == "Instance" then
        for Key, Tracked in next, Tracking do
            if Tracked.Character == _Character then
                TrackingHandler:DisconnectTracking(Key)
            end
        end
    end
end

function TrackingHandler:InitializePlayers()
    if not DEBUG and getfenv().Drawing and getfenv().Drawing.new then
        for _, _Player in next, Players:GetPlayers() do
            if _Player ~= Player then
                CharacterAdded(_Player.Character)
                Connections[_Player.UserId] = { _Player.CharacterAdded:Connect(CharacterAdded), _Player.CharacterRemoving:Connect(CharacterRemoving) }
            end
        end
    end
end

TrackingHandler:InitializePlayers()


--! Player Events Handler

local OnTeleport; OnTeleport = Player.OnTeleport:Connect(function()
    if DEBUG or not Fluent or not getfenv().queue_on_teleport then
        OnTeleport:Disconnect()
    else
        getfenv().queue_on_teleport("getfenv().loadstring(game:HttpGet(\"https://raw.githubusercontent.com/walterblack-lab/open-aimbot/refs/heads/main/source.ported.lua\", true))()")
        OnTeleport:Disconnect()
    end
end)

local PlayerAdded; PlayerAdded = Players.PlayerAdded:Connect(function(_Player)
    if DEBUG or not Fluent or not getfenv().Drawing or not getfenv().Drawing.new then
        PlayerAdded:Disconnect()
    else
        Connections[_Player.UserId] = { _Player.CharacterAdded:Connect(CharacterAdded), _Player.CharacterRemoving:Connect(CharacterRemoving) }
    end
end)

local PlayerRemoving; PlayerRemoving = Players.PlayerRemoving:Connect(function(_Player)
    if not Fluent then
        PlayerRemoving:Disconnect()
    else
        if _Player == Player then
            Fluent:Destroy()
            TrackingHandler:DisconnectAimbot()
            PlayerRemoving:Disconnect()
        else
            TrackingHandler:DisconnectConnection(_Player.UserId)
            TrackingHandler:DisconnectTracking(_Player.UserId)
        end
    end
end)


--! Aimbot Handler

local AimbotLoop; AimbotLoop = RunService[UISettings.RenderingMode]:Connect(function()
    if Fluent.Unloaded then
        Fluent = nil
        TrackingHandler:DisconnectAimbot()
        AimbotLoop:Disconnect()
    elseif not Configuration.Aimbot and Aiming then
        FieldsHandler:ResetAimbotFields()
    elseif not Configuration.SpinBot and Spinning then
        Spinning = false
    elseif not Configuration.TriggerBot and Triggering then
        Triggering = false
    elseif not Configuration.FoV and ShowingFoV then
        ShowingFoV = false
    elseif not Configuration.ESPBox and not Configuration.NameESP and not Configuration.HealthESP and not Configuration.MagnitudeESP and not Configuration.TracerESP and ShowingESP then
        ShowingESP = false
    end
    if RobloxActive then
        HandleBots()
        HandleRandomParts()
        if not DEBUG and getfenv().Drawing and getfenv().Drawing.new then
            VisualsHandler:VisualizeFoV()
            VisualsHandler:RainbowVisuals()
            TrackingHandler:VisualizeESP()
        end
        if Aiming then
            local OldTarget = Target
            local Closest = math.huge
            if not IsReady(OldTarget) then
                if OldTarget and not Configuration.OffAimbotAfterKill or not OldTarget then
                    for _, _Player in next, Players:GetPlayers() do
                        local IsCharacterReady, Character, PartViewportPosition = IsReady(_Player.Character)
                        if IsCharacterReady and PartViewportPosition[2] then
                            local Magnitude = (Vector2.new(Mouse.X, Mouse.Y) - Vector2.new(PartViewportPosition[1].X, PartViewportPosition[1].Y)).Magnitude
                            if Magnitude <= Closest and Magnitude <= (Configuration.FoVCheck and Configuration.FoVRadius or Closest) then
                                Target = Character
                                Closest = Magnitude
                            end
                        end
                    end
                else
                    FieldsHandler:ResetAimbotFields()
                end
            end
            local IsTargetReady, _, PartViewportPosition, PartWorldPosition = IsReady(Target)
            if IsTargetReady then
                if not DEBUG and getfenv().mousemoverel and IsComputer and Configuration.AimMode == "Mouse" then
                    if PartViewportPosition[2] then
                        FieldsHandler:ResetAimbotFields(true, true)
                        local MouseLocation = UserInputService:GetMouseLocation()
                        local Sensitivity = Configuration.UseSensitivity and Configuration.Sensitivity / 5 or 10
                        getfenv().mousemoverel((PartViewportPosition[1].X - MouseLocation.X) / Sensitivity, (PartViewportPosition[1].Y - MouseLocation.Y) / Sensitivity)
                    else
                        FieldsHandler:ResetAimbotFields(true)
                    end
                elseif Configuration.AimMode == "Camera" then
                    UserInputService.MouseDeltaSensitivity = 0
                    if Configuration.UseSensitivity then
                        Tween = TweenService:Create(workspace.CurrentCamera, TweenInfo.new(math.clamp(Configuration.Sensitivity, 9, 99) / 100, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, PartWorldPosition) })
                        Tween:Play()
                    else
                        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, PartWorldPosition)
                    end
                elseif not DEBUG and getfenv().hookmetamethod and getfenv().newcclosure and getfenv().checkcaller and getfenv().getnamecallmethod and Configuration.AimMode == "Silent" then
                    FieldsHandler:ResetAimbotFields(true, true)
                end
            else
                FieldsHandler:ResetAimbotFields(true)
            end
        end
    end
end)
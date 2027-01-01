local DiscordInvite = "https://discord.gg/XG2xZkDbaF"

if getgenv().Evenesce and getgenv().Evenesce.Unload then
	getgenv().Evenesce:Unload()
end

local Evenesce = {}
local ref = cloneref or function(object) return object end
local Players = ref(game:GetService("Players"))
local UserInput = ref(game:GetService("UserInputService"))
local RunService = ref(game:GetService("RunService"))
local HttpService = ref(game:GetService("HttpService"))
local TweenService = ref(game:GetService("TweenService"))
local GuiService = ref(game:GetService("GuiService"))
local Marketplace = ref(game:GetService("MarketplaceService"))
local Stats = ref(game:GetService("Stats"))
local TextService = ref(game:GetService("TextService"))
local LocalPlayer = Players.LocalPlayer
local InsetY = GuiService:GetGuiInset().Y
local Touch = UserInput.TouchEnabled and not UserInput.MouseEnabled

Evenesce.__index = Evenesce
Evenesce.WindowWidth = 800
Evenesce.WindowHeight = 500
Evenesce.SidebarWidth = 168
Evenesce.Directory = "Evenesce"
Evenesce.ConfigFolder = "Evenesce/Configs"
Evenesce.AssetsFolder = "Evenesce/Assets"

if isfolder and makefolder then
	for _, path in { Evenesce.Directory, Evenesce.ConfigFolder, Evenesce.AssetsFolder } do
		if not isfolder(path) then
			makefolder(path)
		end
	end
end

local MEMORY = Evenesce.Directory .. "/settings.json"
local Memory = {}
local remembering = false

pcall(function()
	if isfile and isfile(MEMORY) then
		Memory = HttpService:JSONDecode(readfile(MEMORY))
	end
end)

if type(Memory) ~= "table" then
	Memory = {}
end

local function Remember(key, value)
	Memory[key] = value

	if remembering or not writefile then
		return
	end

	remembering = true
	task.delay(0.4, function()
		remembering = false
		pcall(function()
			writefile(MEMORY, HttpService:JSONEncode(Memory))
		end)
	end)
end

local ICONS = {
	search = "121018724060431",
	x = "110786993356448",
	check = "93898873302694",
	plus = "111774323017047",
	["chevron-down"] = "134243273101015",
	["chevron-right"] = "92473583511724",
	copy = "78979572434545",
	["sliders-horizontal"] = "85538382643347",
	ellipsis = "140019550645825",
	pin = "120978111007514",
	["pin-off"] = "127696372451750",
	smile = "105880397565283",
	["refresh-cw"] = "138133190015277",
	save = "126116963775616",
}
local IconPack

local function LoadIconPack()
	if IconPack then
		return
	end

	IconPack = {}
	pcall(function()
		local path = Evenesce.AssetsFolder .. "/lucide.txt"
		local body = isfile and isfile(path) and readfile(path)

		if not body or #body < 1000 then
			body = game:HttpGetAsync("https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua")

			if writefile and #body > 1000 then
				writefile(path, body)
			end
		end

		for name, id in string.gmatch(body, '%["([%w%-]+)"%]%s*=%s*"rbxassetid://(%d+)"') do
			IconPack[name] = id
		end
	end)
end

local function ResolveIcon(icon)
	if type(icon) == "number" then
		return "rbxassetid://" .. icon
	end

	if type(icon) ~= "string" or icon == "" then
		return ""
	end

	if string.match(icon, "^rbx") then
		return icon
	end

	if string.match(icon, "^%d+$") then
		return "rbxassetid://" .. icon
	end

	local name = string.lower(string.match(icon, ":(.+)$") or icon)

	if ICONS[name] then
		return "rbxassetid://" .. ICONS[name]
	end

	LoadIconPack()

	return IconPack[name] and "rbxassetid://" .. IconPack[name] or ""
end

local DISCORD = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAQAAAAAYLlVAAAFLklEQVR42u2ZXYhUZRjHf+f1OG272+bqrivix66rix+pmYjRhRtCVBeFqLGYRBeJ1Z1BUYKsgiVrH3fdCBERCKJgFIQkFHRVGSH0hW2l4grtKrZuy+7snDlz/l3MOcfZmfOeGdPVi/Y5NzNnnvd5nvf5+L/P+4wj7i4Zpg2YNmDagNqoifXs5jj31cB5gl08RFONkpX+zFCXntMXGlORelVtxf6Qc0xfa7e6NCOd3/6T0TK9pkFFlFdOOUkNk7gcOZO+N6ignHLKx+uG1KvOMq6Sx0lEwnt5ggOsAcAjwMVgAB+XI5xgJUvpoJkmmoFhrjPMBc7zK9t5CR8XCAAfyABwlgOcZqJSVZIBa/ieDOAB7i2naYCPwQUm2MiP1Q3IcIk2xqmzqPbxcMP0NbGSaMcZXIsZE9RzhYV41ZLwLUlZTQVlJR2slgMLGMAL43b7ySPDYi7ZccDhQ4IpBCdDwEc49hBskJTTVFJO0sO2EBh+YA2BJY1uD/kY+llFkBSCR3gwrOGpIxef5WxKKkOH71k3xfuPfHCO1ZEPTAn8rJ/y/Uc+WMnayhD0Tmn+l9fCm+UhaOXKHdl/FAaXuVwt9cA2Avw71oX4BOws9YChn847FgIIMAzQThB5oINOvFT1PhOMM3GjflOEFzn91CzwWMjSGyF4iiBFdICPSx311GGqBMrDhJxuFZnwdBQCh3N0WQNQfH+SowyziJfZmBIqH5ezvM8FZtFDT7w6WWo/y4t4PFtSwYLdBUmDWl7Sgj0uKZ/In5e0RSbmXaLzVSS3FHvCbmsHUFBeI2otO8M3hsoq1W8u47xfQxZjixofFQbotrbnPi47i/VaQt9xGLess/FwOcJXZZwjbMe1ZI0BNgNy9G3ijopOuiY3oZdtq1iRl9Se2FtftIShIOmMMNSxyuKBADieaP8VBnBLcjzA5W8GEmUcDSUl0QrqDW00WnLVB3623GZ+qRD7J4VE3t9CSUknQiNzDe0WhujsSqZ7auacmQJusMjQmap8feIvM1hdEbZOiwnrUoyDZYYuaw24wLaEvUI7LZOg2+DRRFeijB1W+QZYYuhIuSN71PN8wvuDFWsM8HYC51ZmW08ZA3ShM6lolZe0sqy0nrEC0a4yzsXKWYGoqPUbrHUaMRUkPRkDbEZ7LKhRfLtPdTFodysfrrcbcNHRKI1Vjlcw/M7H/MUKXmBWSucUYBjnA36ilWd5IOUwiugfR4Ua2pDSy1r6xW0yZ/W79XhtBhR7ggBTg8jaOQF8R1nq7uKM6rphuEr7eGutatr6ABgxDKUcFuDi4uPV0AtWivfwcau0+oOGwYqZRamFJ/kSlwyGiZrNCPCYwJDB5TSfWjcY4DGIeqVJU60bVV3QJ3KEOvSORuPazYbgUohrPPqcV07ZuO5H1aelQo5OhYBWLj8naS8y2hHe3AsVQHFNB9UcAtAGHdJlC1BNpss6pA3KhP1mn4YTeIpTiB6ZImrN1+mS1+XUpwVxf9OmTdqjY+rXcMmu8hrRHzqmV9SteTFqLtK71iGFdErzSgeVRls1JqlQZkT07cUylHfkqkHNalGrmtWgmRWjyD2hh8rlFSRltSXinzzl3B8vKpQ4eUx5tVUd0ZY/81XQ2CQ5kSn71Ggf1c7R4bhtzsc+eOOm1SN0IPZgPm77+9RSfVY8R6/Hw+ms8hoME+pmnzpdLVGd1auaXfuwOqPN+ixcuvY/qY+mbpL0uR6Lj+mahtURzaMHl/duAYr3MsoJhuwMzvT/htMGTBvwvzfgX48Ne/WiCKBqAAAAAElFTkSuQmCC"

local function DiscordMark()
	local path = Evenesce.AssetsFolder .. "/discord.png"

	if not isfile or not isfile(path) then
		local letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local values, out = {}, {}
		local held, bits = 0, 0

		for index = 1, 64 do
			values[string.byte(letters, index)] = index - 1
		end

		for index = 1, #DISCORD do
			local value = values[string.byte(DISCORD, index)]

			if value then
				held = held * 64 + value
				bits += 6

				if bits >= 8 then
					bits -= 8

					local base = 2 ^ bits

					table.insert(out, string.char(math.floor(held / base)))
					held %= base
				end
			end
		end

		writefile(path, table.concat(out))
	end

	return (getcustomasset or getsynasset)(path)
end
local function SetIcon(image, icon)
	image.Image = ResolveIcon(icon)
end

local function Palette(paper, ink, accent)
	return {
		Background = paper,
		Sidebar = paper,
		Section = paper:Lerp(ink, 0.05),
		Element = paper:Lerp(ink, 0.085),
		ElementAlt = paper:Lerp(ink, 0.065),
		Selected = paper:Lerp(ink, 0.145),
		Line = paper:Lerp(ink, 0.17),
		Text = ink,
		DimText = paper:Lerp(ink, 0.58),
		Accent = accent,
		Ripple = accent
	}
end

local rgb = Color3.fromRGB

Evenesce.Presets = {
	Evenesce = Palette(rgb(23, 27, 27), rgb(232, 238, 234), rgb(174, 214, 200)),
	External = Palette(rgb(20, 20, 20), rgb(242, 242, 240), rgb(242, 242, 240)),
	Crimson = Palette(rgb(31, 18, 19), rgb(247, 226, 219), rgb(236, 128, 112)),
	Ocean = Palette(rgb(15, 28, 38), rgb(217, 234, 242), rgb(124, 194, 226)),
	Emerald = Palette(rgb(17, 32, 26), rgb(220, 238, 226), rgb(126, 207, 160)),
	Gold = Palette(rgb(32, 28, 18), rgb(244, 233, 208), rgb(226, 186, 98)),
	Grape = Palette(rgb(29, 23, 36), rgb(236, 228, 242), rgb(192, 156, 228)),
	Rose = Palette(rgb(37, 25, 31), rgb(246, 228, 234), rgb(238, 156, 182)),
	Midnight = Palette(rgb(11, 13, 22), rgb(214, 221, 238), rgb(132, 156, 246)),
	Copper = Palette(rgb(35, 26, 21), rgb(243, 230, 219), rgb(226, 144, 88)),
	Paper = Palette(rgb(236, 237, 232), rgb(30, 33, 31), rgb(44, 92, 78)),
	Snow = Palette(rgb(240, 244, 248), rgb(24, 34, 46), rgb(30, 98, 168))
}
Evenesce.PresetList = {
	"Evenesce",
	"External",
	"Crimson",
	"Ocean",
	"Emerald",
	"Gold",
	"Grape",
	"Rose",
	"Midnight",
	"Copper",
	"Paper",
	"Snow"
}
Evenesce.ThemeKeys = { "Background", "Sidebar", "Section", "Element", "ElementAlt", "Selected", "Line", "Text", "DimText" }
Evenesce.CurrentPreset = "Evenesce"
Evenesce.Theme = table.clone(Evenesce.Presets.Evenesce)

local function RefreshDerived()
	local theme = Evenesce.Theme
	local accent = theme.Accent
	local light = accent.R * 0.299 + accent.G * 0.587 + accent.B * 0.114

	theme.AccentDark = accent:Lerp(Color3.new(0, 0, 0), 0.35)
	theme.CheckColor = light > 0.52 and rgb(18, 20, 20) or rgb(250, 250, 248)
end

local function KeepLook()
	local theme = Evenesce.Theme

	Remember("Look", {
		Preset = Evenesce.CurrentPreset,
		Background = theme.Background:ToHex(),
		Text = theme.Text:ToHex(),
		Accent = theme.Accent:ToHex()
	})
end
local function RecallLook()
	local look = Memory.Look

	if type(look) ~= "table" then
		return
	end

	local ok, theme = pcall(function()
		return Palette(Color3.fromHex(look.Background), Color3.fromHex(look.Text), Color3.fromHex(look.Accent))
	end)

	if not ok then
		return
	end

	for key, value in theme do
		Evenesce.Theme[key] = value
	end

	if Evenesce.Presets[look.Preset] then
		Evenesce.CurrentPreset = look.Preset
	end

	RefreshDerived()
	Evenesce.ThemeDirty = true
end

RefreshDerived()
Evenesce.Flags = {}
Evenesce.SetFlags = {}
Evenesce.Connections = {}
Evenesce.Threads = {}
Evenesce.ThemingStuff = {}
Evenesce.ThemeMap = {}
Evenesce.AccentGradients = {}
Evenesce.OpenFrames = {}
Evenesce.Windows = {}
Evenesce.Notifs = {}
Evenesce.TouchButtons = {}
Evenesce.TouchShields = {}
Evenesce.SearchIndex = {}
Evenesce.Keybinds = {}
Evenesce.MenuKeybind = Enum.KeyCode.RightControl
Evenesce.UserScale = type(Memory.Size) == "number" and math.clamp(Memory.Size, 0.5, 1.5) or 1
Evenesce.Silent = false
Evenesce.NotifsHidden = Memory.Notifications == false
Evenesce.WatermarkHidden = Memory.Watermark == false
Evenesce.KeybindsHidden = Memory.Keybinds == false
Evenesce.KeybindPinned = true
Evenesce.TabIcons = Memory.TabIcons == true
Evenesce.GlobalChatConfig = {
	Enabled = false,
	Url = "",
	ApiKey = "",
	PollInterval = 2.5,
	MaxMessages = 80,
	AutoConnect = true,
}
Evenesce.GlobalChatEnabled = true
Evenesce.GlobalChatCleanup = nil
Evenesce.SelectedConfig = nil
Evenesce.ThemeDirty = false
RecallLook()
pcall(function()
	if Memory.MenuKey then
		Evenesce.MenuKeybind = Enum.KeyCode[Memory.MenuKey]
	end
end)
Evenesce.Animation = {
	Time = 0.16,
	Style = Enum.EasingStyle.Quad,
	Direction = Enum.EasingDirection.Out
}

local SANS = "rbxasset://fonts/families/BuilderSans.json"

Evenesce.Font = Font.new(SANS, Enum.FontWeight.Medium)
Evenesce.StrongFont = Font.new(SANS, Enum.FontWeight.Bold)
Evenesce.TitleFont = Font.new("rbxasset://fonts/families/BuilderExtended.json", Enum.FontWeight.SemiBold)

local INSTANT = TweenInfo.new(0)
local SLIDE = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

Evenesce.Create = function(_, class, properties)
	local object = {
		Class = class,
		Instance = Instance.new(class)
	}

	for key, value in properties do
		if key == "Name" then
			object.Instance.Name = "\0"
		elseif key ~= "Parent" then
			object.Instance[key] = value
		end
	end

	object.Instance.Parent = properties.Parent

	return setmetatable(object, Evenesce)
end
Evenesce.Connect = function(self, signal, callback)
	local connection

	if type(signal) ~= "string" or not self.Instance then
		connection = signal:Connect(callback)
	elseif Touch and (signal == "MouseButton1Down" or signal == "MouseButton1Click") and self.Instance:IsA("GuiButton") then
		local last = 0

		local function fire(input)
			local now = os.clock()

			if now - last < 0.25 then
				return
			end

			last = now
			callback(input)
		end

		table.insert(Evenesce.TouchButtons, {
			Instance = self.Instance,
			Fire = fire
		})
		connection = self.Instance.Activated:Connect(fire)
	else
		connection = self.Instance[signal]:Connect(callback)
	end

	table.insert(Evenesce.Connections, connection)

	return connection
end
Evenesce.Thread = function(_, callback)
	local thread = coroutine.create(callback)

	coroutine.resume(thread)
	table.insert(Evenesce.Threads, thread)

	return thread
end
Evenesce.SafeCall = function(_, callback, ...)
	if type(callback) ~= "function" then
		return
	end

	local ok, result = pcall(callback, ...)

	if not ok then
		warn(result)
	end

	return ok, result
end
Evenesce.Round = function(_, value, step)
	step = step or 1

	local rounded = math.floor(value / step + 0.5) * step

	return tonumber(string.format("%." .. math.max(0, math.ceil(-math.log(step, 10))) .. "f", rounded))
end
Evenesce.Tween = function(self, goal, info, instance)
	local tween = TweenService:Create(instance or self.Instance, info or TweenInfo.new(Evenesce.Animation.Time, Evenesce.Animation.Style, Evenesce.Animation.Direction), goal)

	tween:Play()

	return tween
end

local FADES = {
	Frame = { "BackgroundTransparency" },
	ScrollingFrame = { "BackgroundTransparency" },
	TextLabel = { "TextTransparency", "BackgroundTransparency" },
	TextButton = { "TextTransparency", "BackgroundTransparency" },
	TextBox = { "TextTransparency", "BackgroundTransparency" },
	ImageLabel = { "ImageTransparency", "BackgroundTransparency" },
	ImageButton = { "ImageTransparency", "BackgroundTransparency" },
	UIStroke = { "Transparency" }
}

Evenesce.GetTweenProperty = function(self, instance)
	return FADES[(instance or self.Instance).ClassName]
end
Evenesce.RestingValues = setmetatable({}, { __mode = "k" })
Evenesce.FadeTokens = setmetatable({}, { __mode = "k" })
Evenesce.CaptureResting = function(_, instance, property)
	local values = Evenesce.RestingValues[instance]

	if not values then
		values = {}
		Evenesce.RestingValues[instance] = values
	end

	if values[property] == nil then
		values[property] = instance[property]
	end

	return values[property]
end
Evenesce.ReleaseResting = function(_, instance, property)
	local values = Evenesce.RestingValues[instance]

	if not values then
		return nil
	end

	local value = values[property]

	values[property] = nil

	return value
end
Evenesce.StampResting = function(_, instance, property, value)
	local values = Evenesce.RestingValues[instance]

	if not values then
		values = {}
		Evenesce.RestingValues[instance] = values
	end

	values[property] = value
end
Evenesce.Fade = function(self, property, show, instance)
	instance = instance or self.Instance

	local resting = Evenesce:CaptureResting(instance, property)

	if show then
		instance[property] = 1

		return Evenesce:Tween({ [property] = resting }, nil, instance)
	end

	return Evenesce:Tween({ [property] = 1 }, nil, instance)
end

local function Settle(list)
	for _, instance in list do
		for _, property in FADES[instance.ClassName] or {} do
			local resting = Evenesce:ReleaseResting(instance, property)

			if resting ~= nil then
				instance[property] = resting
			end
		end
	end
end

Evenesce.FadeDescendants = function(self, show, done)
	local root = self.Instance

	Evenesce.FadeTokens[root] = (Evenesce.FadeTokens[root] or 0) + 1

	local token = Evenesce.FadeTokens[root]

	if show then
		root.Visible = true
	end

	local list = root:GetDescendants()

	table.insert(list, root)

	for _, instance in list do
		for _, property in FADES[instance.ClassName] or {} do
			if Evenesce:CaptureResting(instance, property) < 1 then
				Evenesce:Fade(property, show, instance)
			end
		end
	end

	task.delay(Evenesce.Animation.Time + 0.03, function()
		if Evenesce.FadeTokens[root] == token then
			root.Visible = show
			Settle(list)
		end

		if done then
			done()
		end
	end)
end
Evenesce.CancelFade = function(self)
	Evenesce.FadeTokens[self.Instance] = (Evenesce.FadeTokens[self.Instance] or 0) + 1
end
Evenesce.ResetFade = function(self)
	self:CancelFade()

	local list = self.Instance:GetDescendants()

	table.insert(list, self.Instance)
	Settle(list)
end
Evenesce.AddToTheme = function(self, properties)
	local instance = self.Instance
	local entry = {
		Item = instance,
		Properties = properties
	}

	for key, value in properties do
		instance[key] = type(value) == "string" and Evenesce.Theme[value] or value()
	end

	table.insert(Evenesce.ThemingStuff, entry)
	Evenesce.ThemeMap[instance] = entry

	return self
end
Evenesce.ChangeItemTheme = function(self, properties)
	local entry = Evenesce.ThemeMap[self.Instance]

	if entry then
		entry.Properties = properties
	end
end
Evenesce.RegisterGradient = function(_, gradient)
	gradient.Color = ColorSequence.new(Evenesce.Theme.Accent)
	table.insert(Evenesce.AccentGradients, gradient)
end
Evenesce.ApplyThemeInstant = function()
	local kept = {}

	for _, entry in Evenesce.ThemingStuff do
		if entry.Item.Parent then
			table.insert(kept, entry)
		end

		for key, value in entry.Properties do
			entry.Item[key] = type(value) == "string" and Evenesce.Theme[value] or value()
		end
	end

	Evenesce.ThemingStuff = kept

	for _, gradient in Evenesce.AccentGradients do
		gradient.Color = ColorSequence.new(Evenesce.Theme.Accent)
	end

	for _, callback in Evenesce.ThemeHooks do
		Evenesce:SafeCall(callback)
	end
end
Evenesce.ThemeHooks = {}
Evenesce.SetAccent = function(_, color)
	Evenesce.Theme.Accent = color
	Evenesce.Theme.Ripple = color
	RefreshDerived()
	Evenesce.ThemeDirty = true
end
Evenesce.SetPreset = function(_, name)
	local preset = Evenesce.Presets[name]

	if not preset then
		return
	end

	for key, value in preset do
		Evenesce.Theme[key] = value
	end

	Evenesce.CurrentPreset = name
	RefreshDerived()
	Evenesce.ThemeDirty = true
end
Evenesce.SetColors = function(_, paper, ink, accent)
	local theme = Evenesce.Theme

	for key, value in Palette(paper or theme.Background, ink or theme.Text, accent or theme.Accent) do
		theme[key] = value
	end

	RefreshDerived()
	Evenesce.ThemeDirty = true
end
Evenesce.SetThemeColor = function(_, key, color)
	Evenesce.Theme[key] = color
	RefreshDerived()
	Evenesce.ThemeDirty = true
end
Evenesce.OnHover = function(self, enter, leave)
	Evenesce:Connect(self.Instance.MouseEnter, enter)
	Evenesce:Connect(self.Instance.MouseLeave, leave)
end
Evenesce.GetScreenScale = function()
	return Evenesce.UIScale and Evenesce.UIScale.Instance and Evenesce.UIScale.Instance.Scale or 1
end

local function MousePoint()
	return UserInput:GetMouseLocation() - Vector2.new(0, InsetY)
end
local function MouseOver(instance)
	local mouse, position, size = MousePoint(), instance.AbsolutePosition, instance.AbsoluteSize

	return mouse.X >= position.X and mouse.X <= position.X + size.X and mouse.Y >= position.Y and mouse.Y <= position.Y + size.Y
end
local function Pressed(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end
local function Moved(input)
	return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

Evenesce.IsMouseOverFrame = function(self, object)
	return MouseOver((object or self).Instance)
end

local function MouseOverPopup()
	for _, popup in Evenesce.OpenFrames do
		if popup.IsOpen and popup.Frame and popup.Frame.Instance and MouseOver(popup.Frame.Instance) then
			return true
		end
	end

	return false
end

local function Place(frame, x, y, size)
	local space, anchor = Evenesce.Holder.Instance.AbsoluteSize, frame.AnchorPoint

	size = size or frame.AbsoluteSize
	frame.Position = UDim2.fromScale((math.round(x) + size.X * anchor.X) / space.X, (math.round(y) + size.Y * anchor.Y) / space.Y)
end

Evenesce.MakeDraggable = function(_, frame, handle)
	handle = handle or frame
	handle.Active = true

	local dragging = false
	local from
	local origin

	Evenesce:Connect(handle.InputBegan, function(input)
		if not Pressed(input) or MouseOverPopup() or Evenesce.Holding then
			return
		end

		dragging = true
		from = input.Position
		origin = frame.AbsolutePosition + Vector2.new(0, InsetY)

		local ended

		ended = input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
				ended:Disconnect()
			end
		end)
	end)
	Evenesce:Connect(UserInput.InputChanged, function(input)
		if not dragging or not Moved(input) then
			return
		end

		if next(Evenesce.OpenFrames) then
			Evenesce:CloseAllPopups()
		end

		local delta = input.Position - from
		local space, size = Evenesce.Holder.Instance.AbsoluteSize, frame.AbsoluteSize

		Place(frame, math.clamp(origin.X + delta.X, 0, math.max(0, space.X - size.X)), math.clamp(origin.Y + delta.Y, 0, math.max(0, space.Y - size.Y)))
	end)
end
Evenesce.Unload = function()
	if Evenesce.GlobalChatCleanup then
		pcall(Evenesce.GlobalChatCleanup)
		Evenesce.GlobalChatCleanup = nil
	end

	for _, connection in Evenesce.Connections do
		connection:Disconnect()
	end

	for _, thread in Evenesce.Threads do
		pcall(task.cancel, thread)
	end

	if Evenesce.Holder then
		Evenesce.Holder.Instance:Destroy()
	end

	if Evenesce.UnusedHolder then
		Evenesce.UnusedHolder.Instance:Destroy()
	end

	getgenv().Evenesce = nil
end
Evenesce.Holder = Evenesce:Create("ScreenGui", {
	Parent = gethui and gethui() or game:GetService("CoreGui"),
	Name = "\0",
	ZIndexBehavior = Enum.ZIndexBehavior.Global,
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 20
})
Evenesce.UnusedHolder = Evenesce:Create("ScreenGui", {
	Parent = gethui and gethui() or game:GetService("CoreGui"),
	Name = "\0",
	Enabled = false,
	ResetOnSpawn = false
})

local probe = Evenesce:Create("Frame", {
	Parent = Evenesce.Holder.Instance,
	BackgroundTransparency = 1,
	Size = UDim2.fromOffset(1, 1),
	BorderSizePixel = 0
})

task.defer(function()
	InsetY = -probe.Instance.AbsolutePosition.Y
	probe.Instance:Destroy()
end)
Evenesce.UIScale = Evenesce:Create("UIScale", {
	Parent = Evenesce.Holder.Instance,
	Scale = 1
})

local touchStart

Evenesce:Connect(UserInput.InputBegan, function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		touchStart = input.Position
	end
end)
Evenesce:Connect(UserInput.InputEnded, function(input)
	if not Touch or input.UserInputType ~= Enum.UserInputType.Touch or not touchStart then
		return
	end

	local moved = input.Position - touchStart

	if math.abs(moved.X) > 12 or math.abs(moved.Y) > 12 then
		return
	end

	local point = input.Position

	local function inside(instance)
		local position, size = instance.AbsolutePosition, instance.AbsoluteSize

		return point.X >= position.X and point.X <= position.X + size.X and point.Y >= position.Y and point.Y <= position.Y + size.Y
	end
	local function shown(instance)
		if not instance:IsDescendantOf(Evenesce.Holder.Instance) then
			return false
		end

		while instance and instance ~= Evenesce.Holder.Instance do
			if instance:IsA("GuiObject") and not instance.Visible then
				return false
			end

			instance = instance.Parent
		end

		return true
	end

	local floor = 0

	for instance, z in Evenesce.TouchShields do
		if instance:IsDescendantOf(Evenesce.Holder.Instance) and inside(instance) then
			floor = math.max(floor, z)
		end
	end

	local best

	for _, entry in Evenesce.TouchButtons do
		local instance = entry.Instance

		if instance and shown(instance) and inside(instance) and floor <= instance.ZIndex then
			local area = instance.AbsoluteSize.X * instance.AbsoluteSize.Y

			if not best or instance.ZIndex > best.Instance.ZIndex or instance.ZIndex == best.Instance.ZIndex and area < best.Instance.AbsoluteSize.X * best.Instance.AbsoluteSize.Y then
				best = entry
			end
		end
	end

	if best then
		best.Fire(input)
	end
end)

local LEAST = Vector2.new(620, 330)

local function View()
	local camera = workspace.CurrentCamera

	return camera and camera.ViewportSize or Evenesce.Holder.Instance.AbsoluteSize
end
local function DeviceScale()
	local view = View()
	local short = math.min(view.X, view.Y)
	local scale = 1

	if Touch then
		scale = math.clamp(short / 430, 0.7, 1.15)
	elseif short >= 2000 then
		scale = 2
	elseif short >= 1700 then
		scale = 1.5
	elseif short >= 1300 then
		scale = 1.25
	elseif short < 680 then
		scale = math.max(0.75, short / 680)
	end

	return scale, math.min(view.X / LEAST.X, view.Y / LEAST.Y) * 0.94
end
local function ApplyScale()
	local scale, most = DeviceScale()

	scale = math.floor(math.min(scale * Evenesce.UserScale, most) * 100 + 0.5) / 100
	Evenesce.UIScale.Instance.Scale = math.max(scale, 0.3)

	for _, window in Evenesce.Windows do
		if window.Settle then
			window:Settle()
		end
	end
end

Evenesce.CloseAllPopups = function()
	for _, popup in table.clone(Evenesce.OpenFrames) do
		if popup.SetOpen then
			popup:SetOpen(false)
		end
	end
end
Evenesce.SetUIScale = function(_, scale)
	Evenesce.UserScale = scale
	Evenesce:CloseAllPopups()
	ApplyScale()
end
ApplyScale()
Evenesce:Connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), function()
	task.wait()
	ApplyScale()
end)

local function Corner(object, radius)
	Evenesce:Create("UICorner", {
		Parent = object.Instance,
		CornerRadius = radius and UDim.new(0, radius) or UDim.new(1, 0)
	})
end
local function Stroke(object, color, transparency)
	local stroke = Evenesce:Create("UIStroke", {
		Parent = object.Instance,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Thickness = 1,
		Transparency = transparency or 0
	})

	pcall(function()
		stroke.Instance.BorderStrokePosition = Enum.BorderStrokePosition.Inner
	end)

	return stroke:AddToTheme({ Color = color or "Line" })
end
local function Box(p)
	local box = Evenesce:Create("Frame", {
		Parent = p.Parent,
		BackgroundTransparency = p.Transparency or 0,
		Position = p.Pos or UDim2.new(),
		Size = p.Size or UDim2.new(),
		AnchorPoint = p.Anchor or Vector2.zero,
		Visible = p.Visible ~= false,
		ClipsDescendants = p.Clips or false,
		ZIndex = p.Z or 1,
		LayoutOrder = p.Order or 0,
		BorderSizePixel = 0,
		BackgroundColor3 = p.RawColor or Color3.new(1, 1, 1)
	})

	if p.Color then
		box:AddToTheme({ BackgroundColor3 = p.Color })
	end

	if p.Round then
		Corner(box, p.Round ~= true and p.Round or nil)
	end

	if p.Rim then
		box.Rim = Stroke(box, p.Rim ~= true and p.Rim or "Line")
	end

	return box
end
local function Label(p)
	local label = Evenesce:Create("TextLabel", {
		Parent = p.Parent,
		FontFace = p.Font or p.Strong and Evenesce.StrongFont or Evenesce.Font,
		Text = p.Text or "",
		TextSize = p.TextSize or 15,
		BackgroundTransparency = 1,
		AnchorPoint = p.Anchor or Vector2.zero,
		Position = p.Pos or UDim2.new(),
		Size = p.Size or UDim2.new(),
		AutomaticSize = p.Auto or Enum.AutomaticSize.None,
		TextXAlignment = p.Align or Enum.TextXAlignment.Left,
		TextYAlignment = p.YAlign or Enum.TextYAlignment.Center,
		TextWrapped = p.Wrapped or false,
		TextTruncate = p.Truncate and Enum.TextTruncate.AtEnd or Enum.TextTruncate.None,
		TextTransparency = p.Transparency or 0,
		Visible = p.Visible ~= false,
		ZIndex = p.Z or 1,
		LayoutOrder = p.Order or 0,
		BorderSizePixel = 0
	})

	return label:AddToTheme({ TextColor3 = p.Color or "Text" })
end
local function Icon(p)
	local image = Evenesce:Create("ImageLabel", {
		Parent = p.Parent,
		BackgroundTransparency = 1,
		Position = p.Pos or UDim2.new(),
		Size = p.Size,
		AnchorPoint = p.Anchor or Vector2.zero,
		Rotation = p.Rotation or 0,
		ImageTransparency = p.Transparency or 0,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = p.Z or 1,
		LayoutOrder = p.Order or 0,
		BorderSizePixel = 0
	})

	if p.Color then
		image:AddToTheme({ ImageColor3 = p.Color })
	end

	SetIcon(image.Instance, p.Icon)

	return image
end
local function Hit(parent, z, position, size)
	return Evenesce:Create("TextButton", {
		Parent = parent,
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = position or UDim2.new(),
		Size = size or UDim2.fromScale(1, 1),
		ZIndex = z,
		BorderSizePixel = 0
	})
end
local function TextSize(text, size, width, font)
	local ok, bounds = pcall(function()
		local params = Instance.new("GetTextBoundsParams")

		params.Text, params.Font, params.Size, params.Width = text, font or Evenesce.Font, size, width

		return TextService:GetTextBoundsAsync(params)
	end)

	if ok and bounds then
		return bounds
	end

	local perLine = math.max(1, math.floor(width / (size * 0.5)))

	return Vector2.new(math.min(width, #text * size * 0.5), math.ceil(#text / perLine) * size * 1.2)
end

local RunWidths = {}

local function RunWidth(text, size, strong)
	local key = size .. (strong and "b" or "m") .. text
	local known = RunWidths[key]

	if not known then
		known = math.ceil(TextSize(text, size, 2000, strong and Evenesce.StrongFont or nil).X)
		RunWidths[key] = known
	end

	return known
end

local WIDE = {
	[false] = { 0.4925, 0.31, 0.4575, 0.4575, 0.4775, 0.4575, 0.4725, 0.42, 0.485, 0.4725 },
	[true] = { 0.5175, 0.3275, 0.4725, 0.47, 0.5025, 0.4725, 0.495, 0.43, 0.5075, 0.495 }
}

local function Digits(p)
	local size = p.TextSize or 15
	local advance = WIDE[p.Strong == true]
	local cell = math.floor(size * advance[1] + 0.5)
	local space = math.floor(size * 0.24 + 0.5)
	local holder = Box({
		Parent = p.Parent,
		Transparency = 1,
		Anchor = p.Anchor,
		Pos = p.Pos,
		Size = UDim2.new(0, 0, p.Height and 0 or 1, p.Height or 0),
		Order = p.Order,
		Z = p.Z
	})
	local pool = {}
	local digits

	local function split(text)
		local parts, at, width = {}, 1, 0

		while at <= #text do
			local run = string.match(text, "^%d", at)

			if run then
				table.insert(parts, { Text = run, X = width, Width = cell, Digit = true })
				width += cell
			else
				run = string.match(text, "^%D+", at)

				local lead, word, tail = string.match(run, "^(%s*)(.-)(%s*)$")

				width += #lead * space

				if word ~= "" then
					local wide = RunWidth(word, size, p.Strong)

					if at > 1 and lead == "" and string.match(word, "^%a") then
						width += 1
					end

					table.insert(parts, { Text = word, X = width, Width = wide })
					width += wide
				end

				width += #tail * space
			end

			at += #run
		end

		return parts, width
	end

	local least = p.Reserve and select(2, split(p.Reserve)) or 0

	digits = {
		Holder = holder,
		Color = p.Color or "Text",
		Text = nil,
		Width = 0,
		Set = function(_, text)
			text = tostring(text)

			if digits.Text == text then
				return
			end

			digits.Text = text

			local parts, width = split(text)

			if p.Reserve then
				least = math.max(least, width)
			end

			local shift = math.max(0, least - width)

			if digits.Text ~= text then
				return
			end

			for index, part in parts do
				local label = pool[index]

				if not label then
					label = Label({
						Parent = holder.Instance,
						TextSize = size,
						Strong = p.Strong,
						Color = digits.Color,
						Z = p.Z
					})
					pool[index] = label
				end

				local inset = part.Digit and math.max(0, math.floor((cell - advance[tonumber(part.Text) + 1] * size) / 2 + 0.5)) or 0

				label.Instance.Text = part.Text
				label.Instance.Position = UDim2.fromOffset(part.X + shift + inset, 0)
				label.Instance.Size = UDim2.new(0, part.Width + 2, 1, 0)
			end

			for index = #parts + 1, #pool do
				pool[index].Instance.Text = ""
			end

			digits.Width = width + shift
			holder.Instance.Size = UDim2.new(0, digits.Width, p.Height and 0 or 1, p.Height or 0)
		end,
		Tint = function(_, color, instant)
			digits.Color = color

			for _, label in pool do
				label:ChangeItemTheme({ TextColor3 = color })
				Evenesce:Tween({ TextColor3 = Evenesce.Theme[color] }, instant and INSTANT or nil, label.Instance)
			end
		end
	}

	if p.Text then
		digits:Set(p.Text)
	end

	return digits
end

local TipFrame
local TipLabel
local tipFor

local function HideTip(object)
	if object and tipFor ~= object then
		return
	end

	tipFor = nil

	if TipFrame then
		TipFrame.Instance.Visible = false
	end
end
local function ShowTip(object, text)
	if not TipFrame then
		TipFrame = Box({
			Parent = Evenesce.Holder.Instance,
			Visible = false,
			Color = "Text",
			Round = 4,
			Z = 200
		})
		TipLabel = Label({
			Parent = TipFrame.Instance,
			TextSize = 13,
			Pos = UDim2.fromOffset(8, 4),
			Size = UDim2.new(1, -16, 1, -8),
			Color = "Background",
			Wrapped = true,
			Z = 201
		})
	end

	local bounds = TextSize(text, 13, 230)

	if tipFor ~= object then
		return
	end

	local instance = object.Instance
	local scale = Evenesce:GetScreenScale()
	local space = Evenesce.Holder.Instance.AbsoluteSize / scale
	local width, height = math.ceil(bounds.X) + 17, math.ceil(bounds.Y) + 9
	local x = (instance.AbsolutePosition.X + instance.AbsoluteSize.X / 2) / scale - width / 2
	local y = (instance.AbsolutePosition.Y + instance.AbsoluteSize.Y + InsetY) / scale + 6

	if y + height + 6 > space.Y then
		y = (instance.AbsolutePosition.Y + InsetY) / scale - height - 6
	end

	TipLabel.Instance.Text = text
	TipFrame.Instance.Size = UDim2.fromOffset(width, height)
	Place(TipFrame.Instance, math.clamp(x, 6, math.max(6, space.X - width - 6)) * scale, y * scale)
	TipFrame.Instance.Visible = true
end
local function Tip(object, text, over)
	if Touch then
		return
	end

	local hover = over or object

	hover:OnHover(function()
		tipFor = object
		task.delay(0.45, function()
			if tipFor ~= object or not object.Instance:IsDescendantOf(Evenesce.Holder.Instance) then
				return
			end

			local words = text

			if type(words) == "function" then
				words = words()
			end

			if type(words) == "string" and words ~= "" then
				ShowTip(object, words)
			end
		end)
	end, function()
		HideTip(object)
	end)
end
local function NameTip(label, hit, options)
	Tip(label, function()
		if options and options.Tooltip then
			return options.Tooltip
		end

		return not label.Instance.TextFits and label.Instance.Text or nil
	end, hit)
end
local function IconButton(p)
	local button = Evenesce:Create("ImageButton", {
		Parent = p.Parent,
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		AnchorPoint = p.Anchor or Vector2.zero,
		Position = p.Pos or UDim2.new(),
		Size = p.Size or UDim2.fromOffset(15, 15),
		Rotation = p.Rotation or 0,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = p.Z or 1,
		LayoutOrder = p.Order or 0,
		BorderSizePixel = 0
	}):AddToTheme({ ImageColor3 = p.Color or "DimText" })

	SetIcon(button.Instance, p.Icon)
	button.Lit = false
	button.Light = function(self, lit, instant)
		button.Lit = lit

		local color = lit and "Text" or p.Color or "DimText"

		button:ChangeItemTheme({ ImageColor3 = color })
		Evenesce:Tween({ ImageColor3 = Evenesce.Theme[color] }, instant and INSTANT or nil, button.Instance)
	end
	button:OnHover(function()
		Evenesce:Tween({ ImageColor3 = Evenesce.Theme.Text }, nil, button.Instance)
	end, function()
		button:Light(button.Lit)
	end)

	if p.Tip then
		Tip(button, p.Tip)
	end

	return button
end
local function TextLink(p)
	local button = Evenesce:Create("TextButton", {
		Parent = p.Parent,
		FontFace = p.Strong and Evenesce.StrongFont or Evenesce.Font,
		Text = p.Text or "",
		TextSize = p.TextSize or 15,
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		AnchorPoint = p.Anchor or Vector2.zero,
		Position = p.Pos or UDim2.new(),
		Size = p.Size or UDim2.fromOffset(0, 20),
		AutomaticSize = p.Size and Enum.AutomaticSize.None or Enum.AutomaticSize.X,
		TextXAlignment = p.Align or Enum.TextXAlignment.Left,
		ZIndex = p.Z or 1,
		LayoutOrder = p.Order or 0,
		BorderSizePixel = 0
	}):AddToTheme({ TextColor3 = p.Color or "DimText" })

	local arrow = p.Arrow and Icon({
		Parent = button.Instance,
		Icon = "chevron-down",
		Anchor = Vector2.new(0, 0.5),
		Pos = UDim2.new(1, 2, 0.5, 1),
		Size = UDim2.fromOffset(12, 12),
		Color = p.Color or "DimText",
		Z = p.Z or 1
	})

	if arrow then
		Evenesce:Create("UIPadding", {
			Parent = button.Instance,
			PaddingRight = UDim.new(0, 13)
		})
	end

	button.Lit = false
	button.Flip = function(_, open)
		if arrow then
			Evenesce:Tween({ Rotation = open and 180 or 0 }, nil, arrow.Instance)
		end
	end
	button.Light = function(self, lit, instant)
		button.Lit = lit

		local color = lit and "Text" or p.Color or "DimText"

		button:ChangeItemTheme({ TextColor3 = color })
		Evenesce:Tween({ TextColor3 = Evenesce.Theme[color] }, instant and INSTANT or nil, button.Instance)

		if arrow then
			arrow:ChangeItemTheme({ ImageColor3 = color })
			Evenesce:Tween({ ImageColor3 = Evenesce.Theme[color] }, instant and INSTANT or nil, arrow.Instance)
		end
	end
	button:OnHover(function()
		Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, button.Instance)

		if arrow then
			Evenesce:Tween({ ImageColor3 = Evenesce.Theme.Text }, nil, arrow.Instance)
		end
	end, function()
		button:Light(button.Lit)
	end)

	return button
end
local function Input(p)
	local box = Evenesce:Create("TextBox", {
		Parent = p.Parent,
		FontFace = Evenesce.Font,
		Text = p.Text or "",
		PlaceholderText = p.Placeholder or "",
		TextSize = p.TextSize or 15,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		BackgroundTransparency = 1,
		AnchorPoint = p.Anchor or Vector2.zero,
		Position = p.Pos or UDim2.new(),
		Size = p.Size,
		TextXAlignment = p.Align or Enum.TextXAlignment.Left,
		ZIndex = p.Z or 1,
		BorderSizePixel = 0
	}):AddToTheme({
		TextColor3 = p.Color or "Text",
		PlaceholderColor3 = "DimText"
	})

	if Touch then
		Hit(p.Grab and p.Parent or box.Instance, (p.Z or 1) + 2):Connect("MouseButton1Down", function()
			box.Instance:CaptureFocus()
		end)
	end

	return box
end
local function Scroll(p)
	return Evenesce:Create("ScrollingFrame", {
		Parent = p.Parent,
		BackgroundTransparency = 1,
		ScrollBarThickness = p.Bar or 0,
		ScrollBarImageTransparency = p.Bar and 0.35 or 1,
		Selectable = false,
		Active = true,
		AutomaticCanvasSize = p.AutoCanvas and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
		ScrollingDirection = p.Direction or Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		CanvasSize = UDim2.new(),
		Position = p.Pos or UDim2.new(),
		Size = p.Size,
		ZIndex = p.Z or 1,
		BorderSizePixel = 0
	}):AddToTheme({ ScrollBarImageColor3 = "DimText" })
end
local function SearchField(p)
	local bar = Box({
		Parent = p.Parent,
		Transparency = 1,
		Pos = p.Pos,
		Size = p.Size,
		Order = p.Order,
		Z = p.Z
	})
	local icon = Icon({
		Parent = bar.Instance,
		Icon = "search",
		Anchor = Vector2.new(0, 0.5),
		Pos = UDim2.new(0, 0, 0.5, 1),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = p.Z
	})
	local box = Input({
		Parent = bar.Instance,
		Placeholder = "Search",
		TextSize = 14,
		Pos = UDim2.fromOffset(21, 0),
		Size = UDim2.new(1, -21, 1, 0),
		Grab = true,
		Z = p.Z
	})
	local clear = IconButton({
		Parent = bar.Instance,
		Icon = "x",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.fromScale(1, 0.5),
		Size = UDim2.fromOffset(12, 12),
		Tip = "Clear",
		Z = p.Z + 4
	})

	clear.Instance.Visible = false
	box.Bar = bar

	local function sync()
		local typed = box.Instance.Text ~= ""
		local color = typed and "Text" or "DimText"

		clear.Instance.Visible = typed
		box.Instance.Size = UDim2.new(1, typed and -39 or -21, 1, 0)
		icon:ChangeItemTheme({ ImageColor3 = color })
		icon.Instance.ImageColor3 = Evenesce.Theme[color]
	end

	Evenesce:Connect(box.Instance:GetPropertyChangedSignal("Text"), sync)
	clear:Connect("MouseButton1Down", function()
		box.Instance.Text = ""
	end)

	return box
end
local function Shade(scroll, parent, z, paper)
	local instance = scroll.Instance
	local position, size = instance.Position, instance.Size

	local function strip(bottom)
		local tall = bottom and 40 or 16
		local box = Box({
			Parent = parent,
			Anchor = Vector2.new(0, bottom and 1 or 0),
			Pos = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale + (bottom and size.Y.Scale or 0), position.Y.Offset + (bottom and size.Y.Offset or 0)),
			Size = UDim2.new(size.X.Scale, size.X.Offset, 0, tall),
			Color = paper or "Background",
			Visible = false,
			Z = z
		})

		Evenesce:Create("UIGradient", {
			Parent = box.Instance,
			Rotation = 90,
			Transparency = bottom and NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.62, 0),
				NumberSequenceKeypoint.new(1, 0)
			}) or NumberSequence.new(0, 1)
		})

		return box
	end

	local top, bottom = strip(false), strip(true)

	local arrow = Icon({
		Parent = bottom.Instance,
		Icon = "chevron-down",
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.new(0.5, 0, 1, -12),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = z + 1
	})

	local function sync()
		local at = instance.CanvasPosition.Y

		arrow.Instance.Position = UDim2.new(0, math.floor(instance.AbsoluteWindowSize.X / Evenesce:GetScreenScale() / 2), 1, -12)
		top.Instance.Visible = at > 2
		bottom.Instance.Visible = instance.AbsoluteCanvasSize.Y - at - instance.AbsoluteWindowSize.Y > 6
	end

	for _, property in { "CanvasPosition", "AbsoluteCanvasSize", "AbsoluteWindowSize" } do
		Evenesce:Connect(instance:GetPropertyChangedSignal(property), sync)
	end

	sync()

	return sync
end
local function Flash(instance)
	local theme = Evenesce.Theme
	local entry = Evenesce.ThemeMap[instance]
	local key = entry and entry.Properties.BackgroundColor3
	local base = type(key) == "string" and theme[key] or instance.BackgroundColor3

	instance.BackgroundColor3 = base:Lerp(theme.Accent, 0.45)
	Evenesce:Tween({ BackgroundColor3 = base }, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), instance)
end
local function HoverFill(object, hit, rest, over)
	hit:OnHover(function()
		object:ChangeItemTheme({ BackgroundColor3 = over or "Selected" })
		Evenesce:Tween({ BackgroundColor3 = Evenesce.Theme[over or "Selected"] }, nil, object.Instance)
	end, function()
		object:ChangeItemTheme({ BackgroundColor3 = rest or "Element" })
		Evenesce:Tween({ BackgroundColor3 = Evenesce.Theme[rest or "Element"] }, nil, object.Instance)
	end)
end
local function Tint(object, property, color, instant)
	object:ChangeItemTheme({ [property] = color })
	Evenesce:Tween({ [property] = Evenesce.Theme[color] }, instant and INSTANT or nil, object.Instance)
end

Evenesce.Ripple = Flash
Evenesce.DimCount = 0
Evenesce.Dim = Box({
	Parent = Evenesce.UnusedHolder.Instance,
	Transparency = 1,
	Visible = false,
	Pos = UDim2.fromOffset(1, 1),
	Size = UDim2.new(1, -2, 1, -2),
	Color = "Background",
	Round = 7,
	Z = 30
})
Evenesce.SetDim = function(_, on)
	Evenesce.DimCount = math.max(0, Evenesce.DimCount + (on and 1 or -1))

	local window = Evenesce.Windows[1]

	if not window then
		return
	end

	local dim = Evenesce.Dim.Instance
	local target = Evenesce.DimCount > 0 and 0.42 or 1

	Evenesce:StampResting(dim, "BackgroundTransparency", target)

	if Evenesce.DimCount > 0 then
		dim.Parent = window.Items.MainFrame.Instance
		dim.Visible = true
	else
		task.delay(0.2, function()
			if Evenesce.DimCount == 0 then
				dim.Visible = false
				dim.Parent = Evenesce.UnusedHolder.Instance
			end
		end)
	end

	Evenesce:Tween({ BackgroundTransparency = target }, nil, dim)
end

local function Keycap(p)
	local cap = Evenesce:Create("TextButton", {
		Parent = p.Parent,
		FontFace = Evenesce.Font,
		Text = p.Text or "",
		TextSize = 13,
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		AnchorPoint = p.Anchor or Vector2.zero,
		Position = p.Pos or UDim2.new(),
		Size = UDim2.fromOffset(18, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = p.Order or 0,
		ZIndex = p.Z,
		BorderSizePixel = 0
	}):AddToTheme({ TextColor3 = p.Color or "DimText" })

	Corner(cap, 4)
	Evenesce:Create("UIPadding", {
		Parent = cap.Instance,
		PaddingLeft = UDim.new(0, 5),
		PaddingRight = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 2)
	})
	cap.Rim = Stroke(cap, "Line")

	return cap
end
local function Summary(names, width, size)
	if #names == 0 then
		return "None"
	end

	local all = table.concat(names, ", ")

	if #names == 1 or TextSize(all, size or 14, 4000).X <= width then
		return all
	end

	for keep = math.min(#names - 1, 6), 1, -1 do
		local text = table.concat(names, ", ", 1, keep) .. " +" .. #names - keep

		if TextSize(text, size or 14, 4000).X <= width then
			return text
		end
	end

	return #names .. " picked"
end
local function Switch(parent, position, z, order)
	local box = Box({
		Parent = parent,
		Pos = position,
		Size = UDim2.fromOffset(28, 16),
		Color = "Element",
		Round = 6,
		Rim = true,
		Order = order,
		Z = z
	})
	local knob = Box({
		Parent = box.Instance,
		Pos = UDim2.fromOffset(3, 3),
		Size = UDim2.fromOffset(10, 10),
		Color = "DimText",
		Round = 3,
		Z = z + 1
	})
	local switch

	switch = {
		Box = box,
		Check = knob,
		State = nil,
		SetVisual = function(_, on, instant)
			local state = on and true or false

			if switch.State == state then
				return
			end

			switch.State = state
			Tint(box, "BackgroundColor3", state and "Accent" or "Element", instant)
			Tint(box.Rim, "Color", state and "Accent" or "Line", instant)
			Tint(knob, "BackgroundColor3", state and "CheckColor" or "DimText", instant)
			Evenesce:Tween({
				Position = UDim2.fromOffset(state and 15 or 3, 3)
			}, instant and INSTANT or TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), knob.Instance)
		end
	}

	return switch
end
local function Track(parent, position, size, z)
	local rail = Box({
		Parent = parent,
		Pos = position,
		Size = size,
		Color = "Selected",
		Round = 2,
		Z = z
	})
	local fill = Box({
		Parent = rail.Instance,
		Size = UDim2.fromScale(0, 1),
		Color = "Accent",
		Round = 2,
		Z = z + 1
	})
	local function handle()
		return Box({
			Parent = rail.Instance,
			Anchor = Vector2.new(0.5, 0.5),
			Pos = UDim2.fromScale(0, 0.5),
			Size = UDim2.fromOffset(4, 14),
			Color = "Text",
			Round = 2,
			Z = z + 2
		})
	end

	return rail, fill, handle
end
local function Mark(alpha, length)
	return math.floor(2 + alpha * (length - 4) + 0.5)
end
local function Spot(alpha, length)
	return UDim2.new(0, Mark(alpha, length), 0.5, 0)
end
local function Span(from, to, length)
	local left = from > 0 and Mark(from, length) or 0

	return UDim2.fromOffset(left, 0), UDim2.new(0, Mark(to, length) - left, 1, 0)
end
local function HasOpenChild(popup)
	for _, other in Evenesce.OpenFrames do
		if other.Host == popup and other.IsOpen then
			return true
		end
	end

	return false
end
local function Popup(frame, z, place, keepOpen)
	local popup

	popup = {
		IsOpen = false,
		Host = nil,
		Frame = frame,
		SetOpen = function(_, open)
			if popup.IsOpen == open then
				return
			end

			popup.IsOpen = open
			HideTip()

			if popup.OnState then
				popup.OnState(open)
			end

			if open then
				if popup.OnOpen then
					popup.OnOpen()
				end

				frame.Instance.Parent = Evenesce.Holder.Instance
				frame.Instance.Visible = true
				Evenesce.TouchShields[frame.Instance] = z
				popup.DidDim = not popup.NoDim

				if popup.DidDim then
					Evenesce:SetDim(true)
				end

				popup.Above = false

				local rest = popup:Fit(place(6))

				frame.Instance.Position = rest + UDim2.fromOffset(0, popup.Above and 5 or -5)
				frame:Tween({ Position = rest })

				for _, other in table.clone(Evenesce.OpenFrames) do
					if other ~= popup and other ~= popup.Host and other.Host ~= popup and not (popup.Host and other == popup.Host.Host) then
						other:SetOpen(false)
					end
				end

				Evenesce.OpenFrames[popup] = popup

				if popup.Host and popup.Host.OnChildState then
					popup.Host.OnChildState()
				end

				frame:FadeDescendants(true)

				return
			end

			for _, other in table.clone(Evenesce.OpenFrames) do
				if other.Host == popup then
					other:SetOpen(false)
				end
			end

			Evenesce.OpenFrames[popup] = nil

			if popup.Host and popup.Host.OnChildState then
				popup.Host.OnChildState()
			end

			if popup.DidDim then
				Evenesce:SetDim(false)
			end

			frame:FadeDescendants(false, function()
				if popup.IsOpen then
					return
				end

				Evenesce.TouchShields[frame.Instance] = nil
				frame.Instance.Parent = Evenesce.UnusedHolder.Instance
			end)
		end,
		Fit = function(_, at)
			local scale = Evenesce:GetScreenScale()
			local screen = Evenesce.Holder.Instance.AbsoluteSize
			local size = frame.Instance.Size
			local x = math.clamp(at.X, 8, math.max(8, screen.X / scale - size.X.Offset - 8)) * scale
			local y = math.clamp(at.Y, 8, math.max(8, screen.Y / scale - size.Y.Offset - 8)) * scale

			return UDim2.fromScale(math.round(x) / screen.X, math.round(y) / screen.Y)
		end
	}
	Evenesce:Connect(UserInput.InputBegan, function(input)
		if not popup.IsOpen or not Pressed(input) then
			return
		end

		local anchor = keepOpen and keepOpen()

		if not MouseOver(frame.Instance) and not (anchor and MouseOver(anchor)) and not HasOpenChild(popup) then
			popup:SetOpen(false)
		end
	end)

	return popup
end
local function Below(getAnchor, gap, alignRight, width)
	local anchor = getAnchor()
	local scale = Evenesce:GetScreenScale()
	local x = anchor.AbsolutePosition.X / scale

	if alignRight then
		x = (anchor.AbsolutePosition.X + anchor.AbsoluteSize.X) / scale - width
	end

	return Vector2.new(x, (anchor.AbsolutePosition.Y + anchor.AbsoluteSize.Y + InsetY) / scale + (gap or 0))
end
local function Beside(getAnchor, gap, frame)
	local anchor = getAnchor()
	local scale = Evenesce:GetScreenScale()
	local x = (anchor.AbsolutePosition.X + anchor.AbsoluteSize.X) / scale + 6 + (gap or 0)
	local width = frame and frame.Instance.Size.X.Offset or 0

	if x + width + 8 > Evenesce.Holder.Instance.AbsoluteSize.X / scale then
		local left = anchor.AbsolutePosition.X / scale - width - 6 - (gap or 0)

		if left >= 8 then
			x = left
		end
	end

	return Vector2.new(x, (anchor.AbsolutePosition.Y + InsetY) / scale - 6)
end
local function Panel(width, height, z)
	return Box({
		Parent = Evenesce.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(width, height),
		Color = "Section",
		Round = 6,
		Rim = true,
		Z = z
	})
end
local function ListPopup(getAnchor, z, place)
	z = z or 40

	local items = {
		Frame = Panel(140, 0, z)
	}

	items.Search = SearchField({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(11, 1),
		Size = UDim2.new(1, -22, 0, 32),
		Z = z + 6
	})
	items.Nothing = Label({
		Parent = items.Frame.Instance,
		Text = "Nothing called that",
		TextSize = 14,
		Pos = UDim2.fromOffset(0, 33),
		Size = UDim2.new(1, 0, 0, 44),
		Align = Enum.TextXAlignment.Center,
		Color = "DimText",
		Visible = false,
		Z = z + 5
	})
	items.Rule = Box({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(1, 33),
		Size = UDim2.new(1, -2, 0, 1),
		Color = "Line",
		Z = z + 6
	})
	items.Scroll = Scroll({
		Parent = items.Frame.Instance,
		AutoCanvas = true,
		Bar = 2,
		Size = UDim2.fromScale(1, 1),
		Z = z + 4
	})
	Evenesce:Create("UIListLayout", {
		Parent = items.Scroll.Instance,
		SortOrder = Enum.SortOrder.LayoutOrder
	})
	Evenesce:Create("UIPadding", {
		Parent = items.Scroll.Instance,
		PaddingTop = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 5)
	})

	local popup

	local function anchor()
		return popup and popup.AnchorOverride or getAnchor()
	end

	popup = Popup(items.Frame, z, place or function(gap)
		local at = Below(anchor, gap - 2)
		local scale = Evenesce:GetScreenScale()
		local tall = items.Frame.Instance.Size.Y.Offset

		if at.Y + tall + 8 > Evenesce.Holder.Instance.AbsoluteSize.Y / scale then
			local above = (anchor().AbsolutePosition.Y + InsetY) / scale - tall - gap + 2

			if above >= 8 then
				popup.Above = true

				return Vector2.new(at.X, above)
			end
		end

		return at
	end, anchor)
	popup.Items = items
	popup.Order = {}
	popup.OnPick = function() end

	local function filter(text)
		text = string.lower(text)

		local first

		for _, row in popup.Order do
			local match = text == "" or string.find(string.lower(row.Name), text, 1, true) ~= nil

			row.Row.Instance.Visible = match
			first = first or match and row or nil
		end

		items.Nothing.Instance.Visible = first == nil and text ~= ""
		popup.First = text ~= "" and first or nil
	end

	Evenesce:Connect(items.Search.Instance:GetPropertyChangedSignal("Text"), function()
		filter(items.Search.Instance.Text)
	end)
	Evenesce:Connect(items.Search.Instance.FocusLost, function(enter)
		if enter and popup.IsOpen and popup.First then
			popup.OnPick(popup.First)
		end
	end)
	popup.AddRow = function(_, text)
		local frame = Box({
			Parent = items.Scroll.Instance,
			Transparency = 1,
			Size = UDim2.new(1, 0, 0, 28),
			Color = "Selected",
			Order = #popup.Order + 1,
			Z = z + 1
		})
		local tick = Icon({
			Parent = frame.Instance,
			Icon = "check",
			Anchor = Vector2.new(1, 0.5),
			Pos = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			Color = "Accent",
			Transparency = 1,
			Z = z + 2
		})
		local label = Label({
			Parent = frame.Instance,
			Text = text,
			TextSize = 14,
			Pos = UDim2.fromOffset(11, 0),
			Size = UDim2.new(1, -40, 1, 0),
			Color = "DimText",
			Truncate = true,
			Z = z + 2
		})
		local hit = Hit(frame.Instance, z + 3)
		local row

		Evenesce:StampResting(frame.Instance, "BackgroundTransparency", 1)
		row = {
			Name = text,
			Selected = false,
			Row = frame,
			Set = function(_, selected, instant)
				row.Selected = selected and true or false
				Evenesce:StampResting(tick.Instance, "ImageTransparency", selected and 0 or 1)
				Evenesce:Tween({ ImageTransparency = selected and 0 or 1 }, instant and INSTANT or nil, tick.Instance)
				Tint(label, "TextColor3", selected and "Text" or "DimText", instant)
			end
		}
		hit:OnHover(function()
			Evenesce:StampResting(frame.Instance, "BackgroundTransparency", 0.35)
			Evenesce:Tween({ BackgroundTransparency = 0.35 }, TweenInfo.new(0.08), frame.Instance)
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, TweenInfo.new(0.08), label.Instance)
		end, function()
			Evenesce:StampResting(frame.Instance, "BackgroundTransparency", 1)
			Evenesce:Tween({ BackgroundTransparency = 1 }, nil, frame.Instance)
			Evenesce:Tween({ TextColor3 = Evenesce.Theme[row.Selected and "Text" or "DimText"] }, nil, label.Instance)
		end)
		hit:Connect("MouseButton1Down", function()
			popup.OnPick(row)
		end)
		NameTip(label, hit)
		table.insert(popup.Order, row)

		return row
	end
	popup.Clear = function()
		for _, row in popup.Order do
			row.Row.Instance:Destroy()
		end

		popup.Order = {}
	end
	popup.OnOpen = function()
		local searching = #popup.Order > 10
		local width = popup.FixedWidth or math.max(120, anchor().AbsoluteSize.X / Evenesce:GetScreenScale())
		local height = math.min(#popup.Order * 28, 196) + 12

		items.Search.Instance.Text = ""
		filter("")
		items.Search.Bar.Instance.Visible = searching
		items.Rule.Instance.Visible = searching
		items.Scroll.Instance.Position = UDim2.fromOffset(1, searching and 34 or 1)
		items.Scroll.Instance.Size = UDim2.new(1, -2, 1, searching and -35 or -2)
		items.Frame.Instance.Size = UDim2.fromOffset(width, height + (searching and 33 or 0))

		local picked

		for index, row in popup.Order do
			if row.Selected then
				picked = picked or index
			end
		end

		items.Scroll.Instance.CanvasPosition = Vector2.new(0, picked and math.max(0, (picked - 4) * 28 * Evenesce:GetScreenScale()) or 0)
	end

	return popup
end
local function MenuPopup(entries, z)
	z = z or 55

	local frame = Panel(150, #entries * 28 + 10, z)
	local popup

	for index, entry in entries do
		local row = Box({
			Parent = frame.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(1, 5 + (index - 1) * 28),
			Size = UDim2.new(1, -2, 0, 28),
			Color = "Selected",
			Z = z + 1
		})
		local label = Label({
			Parent = row.Instance,
			Text = entry.Text,
			TextSize = 14,
			Pos = UDim2.fromOffset(11, 0),
			Size = UDim2.new(1, -22, 1, 0),
			Z = z + 2
		})
		local hit = Hit(row.Instance, z + 3)

		if entry.Red then
			label:ChangeItemTheme({
				TextColor3 = function()
					return Evenesce.Theme.Text:Lerp(rgb(226, 74, 66), 0.75)
				end
			})
			label.Instance.TextColor3 = Evenesce.Theme.Text:Lerp(rgb(226, 74, 66), 0.75)
		end

		Evenesce:StampResting(row.Instance, "BackgroundTransparency", 1)
		hit:OnHover(function()
			Evenesce:StampResting(row.Instance, "BackgroundTransparency", 0.35)
			Evenesce:Tween({ BackgroundTransparency = 0.35 }, TweenInfo.new(0.08), row.Instance)
		end, function()
			Evenesce:StampResting(row.Instance, "BackgroundTransparency", 1)
			Evenesce:Tween({ BackgroundTransparency = 1 }, nil, row.Instance)
		end)
		hit:Connect("MouseButton1Down", function()
			popup:SetOpen(false)
			Evenesce:SafeCall(entry.Callback)
		end)
	end

	popup = Popup(frame, z, function(gap)
		return Beside(function()
			return popup.Anchor
		end, gap, frame)
	end, function()
		return popup.Anchor
	end)

	return popup
end
local function Swatch(parent, position, z, order)
	local core = Box({
		Parent = parent,
		Pos = position,
		Size = UDim2.fromOffset(28, 16),
		Round = 5,
		Rim = true,
		Order = order,
		Z = z
	})

	return {
		Halo = core,
		Core = core,
		SetColor = function(_, color, alpha)
			alpha = alpha or 0
			Evenesce:StampResting(core.Instance, "BackgroundTransparency", alpha)
			Evenesce:Tween({
				BackgroundColor3 = color,
				BackgroundTransparency = alpha
			}, TweenInfo.new(0.1), core.Instance)
		end
	}
end
local function ColorPopup(getAnchor, title, z, solid)
	z = z or 50

	local WIDE, TALL = 176, 126
	local drop = solid and 18 or 0
	local hue, sat, val = 0, 0, 1
	local items = {
		Frame = Panel(WIDE + 24, TALL + 98 - drop, z)
	}
	local frame = items.Frame.Instance

	local function cursor(parent, size, round)
		local dot = Box({
			Parent = parent,
			Anchor = Vector2.new(0.5, 0.5),
			Size = size,
			RawColor = Color3.new(1, 1, 1),
			Round = round,
			Z = z + 5
		})

		Evenesce:Create("UIStroke", {
			Parent = dot.Instance,
			Color = rgb(24, 24, 24),
			Thickness = 1
		})

		return dot
	end

	items.SV = Box({
		Parent = frame,
		Transparency = 1,
		Pos = UDim2.fromOffset(12, 12),
		Size = UDim2.fromOffset(WIDE, TALL),
		Z = z + 1
	})

	local tone = Evenesce:Create("UIGradient", {
		Parent = Box({
			Parent = items.SV.Instance,
			Size = UDim2.new(1, 0, 1, -5),
			Round = 4,
			Z = z + 2
		}).Instance
	})

	Evenesce:Create("UIGradient", {
		Parent = Box({
			Parent = items.SV.Instance,
			Size = UDim2.fromScale(1, 1),
			RawColor = Color3.new(0, 0, 0),
			Round = 4,
			Z = z + 3
		}).Instance,
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.93, 0.05),
			NumberSequenceKeypoint.new(0.96, 0),
			NumberSequenceKeypoint.new(1, 0)
		})
	})
	items.SVCursor = cursor(items.SV.Instance, UDim2.fromOffset(10, 10), true)
	items.SVPick = Box({
		Parent = items.SVCursor.Instance,
		Pos = UDim2.fromOffset(2, 2),
		Size = UDim2.fromOffset(6, 6),
		Round = true,
		Z = z + 6
	})
	items.Hue = Box({
		Parent = frame,
		Pos = UDim2.fromOffset(12, TALL + 22),
		Size = UDim2.fromOffset(WIDE, 10),
		Round = 3,
		Z = z + 1
	})

	local rainbow = {}

	for index = 0, 6 do
		rainbow[index + 1] = ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6 % 1, 1, 1))
	end

	Evenesce:Create("UIGradient", {
		Parent = items.Hue.Instance,
		Color = ColorSequence.new(rainbow)
	})
	items.HueCursor = cursor(items.Hue.Instance, UDim2.fromOffset(4, 14), 2)
	items.Alpha = Box({
		Parent = frame,
		Pos = UDim2.fromOffset(12, TALL + 40),
		Size = UDim2.fromOffset(WIDE, 10),
		Round = 3,
		Rim = true,
		Visible = not solid,
		Z = z + 1
	})

	local alphaGradient = Evenesce:Create("UIGradient", {
		Parent = items.Alpha.Instance,
		Transparency = NumberSequence.new(0, 1)
	})

	items.AlphaCursor = cursor(items.Alpha.Instance, UDim2.fromOffset(4, 14), 2)
	items.Preview = Box({
		Parent = frame,
		Pos = UDim2.fromOffset(12, TALL + 62 - drop),
		Size = UDim2.fromOffset(26, 26),
		Round = 4,
		Rim = true,
		Z = z + 1
	})
	items.HexBox = Box({
		Parent = frame,
		Pos = UDim2.fromOffset(46, TALL + 62 - drop),
		Size = UDim2.fromOffset(solid and WIDE - 34 or WIDE - 76, 26),
		Color = "Element",
		Round = 4,
		Z = z + 1
	})
	items.Hex = Input({
		Parent = items.HexBox.Instance,
		Text = "#FFFFFF",
		TextSize = 14,
		Pos = UDim2.fromOffset(9, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Grab = true,
		Z = z + 2
	})
	items.Copy = IconButton({
		Parent = items.HexBox.Instance,
		Icon = "copy",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, -7, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		Tip = "Copy",
		Z = z + 6
	})
	items.Percent = Digits({
		Parent = frame,
		TextSize = 14,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -12, 0, TALL + 62),
		Height = 26,
		Reserve = "100%",
		Color = "DimText",
		Z = z + 2
	})
	items.Percent.Holder.Instance.Visible = not solid

	local popup

	local function anchor()
		return popup and popup.AnchorOverride or getAnchor()
	end

	popup = Popup(items.Frame, z, function(gap)
		return Beside(anchor, gap, items.Frame)
	end, anchor)
	popup.Color = Color3.new(1, 1, 1)
	popup.Alpha = 0
	popup.Callback = function() end

	local function along(alpha, width, edge)
		return math.clamp(math.floor(alpha * width + 0.5), edge, width - edge)
	end
	local function update(silent)
		popup.Color = Color3.fromHSV(hue, sat, val)
		tone.Instance.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHSV(hue, 1, 1))
		items.Preview.Instance.BackgroundColor3 = popup.Color
		Evenesce:StampResting(items.Preview.Instance, "BackgroundTransparency", popup.Alpha)
		items.Preview.Instance.BackgroundTransparency = popup.Alpha
		items.SVCursor.Instance.Position = UDim2.fromOffset(along(sat, WIDE, 5), along(1 - val, TALL, 5))
		items.SVPick.Instance.BackgroundColor3 = popup.Color
		items.HueCursor.Instance.Position = UDim2.new(0, along(hue, WIDE, 2), 0.5, 0)
		items.AlphaCursor.Instance.Position = UDim2.new(0, along(popup.Alpha, WIDE, 2), 0.5, 0)
		items.Percent:Set(math.floor((1 - popup.Alpha) * 100 + 0.5) .. "%")
		alphaGradient.Instance.Color = ColorSequence.new(popup.Color)
		items.Hex.Instance.Text = "#" .. string.upper(popup.Color:ToHex())

		if not silent then
			popup.Callback(popup.Color, popup.Alpha)
		end
	end

	popup.Set = function(_, color, alpha, silent)
		local h, s, v = color:ToHSV()

		if s > 0 and v > 0 then
			hue = h
		end

		if v > 0 then
			sat = s
		end

		val = v
		popup.Alpha = alpha or 0
		update(silent)
	end

	local held

	local function drag()
		local mouse = MousePoint()
		local target = held == "SV" and items.SV or held == "Hue" and items.Hue or items.Alpha
		local instance = target.Instance
		local x = math.clamp((mouse.X - instance.AbsolutePosition.X) / instance.AbsoluteSize.X, 0, 1)

		if held == "SV" then
			sat = x
			val = 1 - math.clamp((mouse.Y - instance.AbsolutePosition.Y) / instance.AbsoluteSize.Y, 0, 1)
		elseif held == "Hue" then
			hue = math.min(x, 0.999)
		else
			popup.Alpha = math.floor(x * 100 + 0.5) / 100
		end

		update()
	end

	for name, object in { SV = items.SV, Hue = items.Hue, Alpha = items.Alpha } do
		object.Instance.Active = true
		Evenesce:Connect(object.Instance.InputBegan, function(input)
			if Pressed(input) then
				held = name
				drag()
			end
		end)
	end

	Evenesce:Connect(UserInput.InputChanged, function(input)
		if held and Moved(input) then
			drag()
		end
	end)
	Evenesce:Connect(UserInput.InputEnded, function(input)
		if Pressed(input) then
			held = nil
		end
	end)
	Evenesce:Connect(items.Hex.Instance.FocusLost, function()
		local ok, color = pcall(Color3.fromHex, (string.gsub(items.Hex.Instance.Text, "[#%s]", "")))

		if ok then
			popup:Set(color, popup.Alpha)
		else
			update(true)
		end
	end)

	local copied = 0

	items.Copy:Connect("MouseButton1Down", function()
		if not setclipboard then
			return
		end

		copied += 1

		local token = copied

		pcall(setclipboard, items.Hex.Instance.Text)
		SetIcon(items.Copy.Instance, "check")
		task.delay(1, function()
			if copied == token then
				SetIcon(items.Copy.Instance, "copy")
			end
		end)
	end)
	update(true)

	return popup
end

Evenesce.GetConfig = function(_, created)
	local data = {}

	for flag, value in Evenesce.Flags do
		data[flag] = typeof(value) == "Color3" and { __color = value:ToHex() } or value
	end

	local theme = { Look = 2, Accent = Evenesce.Theme.Accent:ToHex() }

	for _, key in Evenesce.ThemeKeys do
		theme[key] = Evenesce.Theme[key]:ToHex()
	end

	data.__theme = theme
	data.__style = Evenesce.CurrentPreset
	data.__menuKeybind = typeof(Evenesce.MenuKeybind) == "EnumItem" and Evenesce.MenuKeybind.Name or nil
	data.__created = created or os.date("%d.%m.%Y")

	return HttpService:JSONEncode(data)
end
Evenesce.LoadConfig = function(_, json)
	local data = HttpService:JSONDecode(json)

	Evenesce.Silent = true

	for flag, value in data do
		local set = Evenesce.SetFlags[flag]

		if set then
			if type(value) == "table" and value.__color then
				set(Color3.fromHex(value.__color), value.__alpha)
			else
				set(value)
			end
		end
	end

	if type(data.__theme) == "table" and data.__theme.Look == 2 then
		for key, hex in data.__theme do
			if key ~= "Look" then
				local ok, color = pcall(Color3.fromHex, hex)

				if ok then
					Evenesce.Theme[key] = color
				end
			end
		end

		if Evenesce.Presets[data.__style] then
			Evenesce.CurrentPreset = data.__style
		end

		RefreshDerived()
		Evenesce.ThemeDirty = true
		Evenesce.ConfigLook = true
		KeepLook()
	end

	if type(data.__menuKeybind) == "string" then
		local ok, key = pcall(function()
			return Enum.KeyCode[data.__menuKeybind]
		end)

		if ok and key then
			Evenesce.MenuKeybind = key

			if Evenesce.RefreshMenuKeybind then
				pcall(Evenesce.RefreshMenuKeybind)
			end
		end
	end

	Evenesce.Silent = false
end
Evenesce.Notification = function(_, options)
	if Evenesce.Silent or Evenesce.NotifsHidden then
		return
	end

	options = options or {}

	local WIDTH = 290
	local title = options.Name or options.Title or "Message"
	local text = options.Description or options.Content or ""
	local duration = options.Duration or 5
	local tall = text ~= "" and math.ceil(TextSize(text, 14, WIDTH - 32).Y) or 0
	local height = text ~= "" and tall + 54 or 50
	local card = Box({
		Parent = Evenesce.Holder.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, WIDTH + 30, 0, 16),
		Size = UDim2.fromOffset(WIDTH, height),
		Color = "Background",
		Round = 6,
		Rim = true,
		Z = 80
	})

	Label({
		Parent = card.Instance,
		Text = title,
		Strong = true,
		Pos = UDim2.fromOffset(16, 11),
		Size = UDim2.new(1, -52, 0, 20),
		Truncate = true,
		Z = 81
	})

	if text ~= "" then
		Label({
			Parent = card.Instance,
			Text = text,
			TextSize = 14,
			Wrapped = true,
			Pos = UDim2.fromOffset(16, 32),
			Size = UDim2.new(1, -32, 0, tall + 2),
			Color = "DimText",
			YAlign = Enum.TextYAlignment.Top,
			Z = 81
		})
	end

	local close = IconButton({
		Parent = card.Instance,
		Icon = "x",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, -14, 0, 21),
		Size = UDim2.fromOffset(14, 14),
		Z = 82
	})
	local timer = Box({
		Parent = card.Instance,
		Pos = UDim2.fromOffset(16, height - 12),
		Size = UDim2.fromOffset(WIDTH - 32, 2),
		Color = "Accent",
		Round = 1,
		Z = 82
	})
	local entry = {
		Card = card,
		Dead = false,
		Height = height
	}

	table.insert(Evenesce.Notifs, entry)

	local function arrange()
		local y = 16

		for _, other in Evenesce.Notifs do
			if not other.Dead then
				Evenesce:Tween({ Position = UDim2.new(1, -16, 0, y) }, SLIDE, other.Card.Instance)
				y += other.Height + 8
			end
		end
	end

	local y = 16

	for _, other in Evenesce.Notifs do
		if other ~= entry and not other.Dead then
			y += other.Height + 8
		end
	end

	card.Instance.Position = UDim2.new(1, WIDTH + 30, 0, y)
	card:Tween({ Position = UDim2.new(1, -16, 0, y) }, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))

	local countdown

	entry.Dismiss = function()
		if entry.Dead then
			return
		end

		entry.Dead = true
		countdown:Cancel()
		card:FadeDescendants(false)
		task.delay(0.2, function()
			local index = table.find(Evenesce.Notifs, entry)

			if index then
				table.remove(Evenesce.Notifs, index)
			end

			card.Instance:Destroy()
			arrange()
		end)
	end
	close:Connect("MouseButton1Down", entry.Dismiss)
	countdown = Evenesce:Tween({ Size = UDim2.fromOffset(0, 2) }, TweenInfo.new(duration, Enum.EasingStyle.Linear), timer.Instance)
	Evenesce:Connect(countdown.Completed, function(state)
		if state == Enum.PlaybackState.Completed then
			entry.Dismiss()
		end
	end)
	card:OnHover(function()
		if not entry.Dead then
			countdown:Pause()
		end
	end, function()
		if not entry.Dead then
			countdown:Play()
		end
	end)

	local alive = {}

	for _, other in Evenesce.Notifs do
		if not other.Dead then
			table.insert(alive, other)
		end
	end

	for index = 1, #alive - 6 do
		alive[index].Dismiss()
	end
end

local function SetupRows(section, frame, width, pad, onResize)
	section.Width = width
	section.Pad = pad
	section.Frame = frame
	section.Rows = {}
	section.Dividers = {}
	section.NextY = 0
	section.RowCount = 0
	section.Fits = {}
	section.OnFit = function(_, callback)
		table.insert(section.Fits, callback)
	end
	section.SetWidth = function(_, now)
		if section.Width == now then
			return
		end

		section.Width = now

		for _, callback in section.Fits do
			callback()
		end
	end
	section.AddRow = function(_, height)
		local row = Box({
			Parent = frame.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(0, section.NextY),
			Size = UDim2.new(1, 0, 0, height),
			Z = frame.Instance.ZIndex + 1
		})

		table.insert(section.Rows, {
			Object = row,
			Y = section.NextY
		})
		section.NextY += height
		section.RowCount += 1
		onResize(section.NextY)

		return row
	end
	section.ResizeRow = function(_, row, height)
		local shift = 0

		for _, entry in section.Rows do
			if shift ~= 0 then
				entry.Y += shift
				entry.Object.Instance.Position = UDim2.fromOffset(0, entry.Y)
			elseif entry.Object == row then
				shift = height - row.Instance.Size.Y.Offset
				row.Instance.Size = UDim2.new(1, 0, 0, height)
			end
		end

		if shift ~= 0 then
			section.NextY += shift
			onResize(section.NextY)
		end
	end
end
local function Index(section, kind, name, object)
	if not section.NoSearch and section.SubSection then
		table.insert(Evenesce.SearchIndex, {
			Name = name,
			SectionName = section.NameText,
			SubSection = section.SubSection,
			Kind = kind,
			Ref = object
		})
	end
end
local function Tray(section, row, z)
	local tray = Box({
		Parent = row.Instance,
		Transparency = 1,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -section.Pad, 0, 0),
		Size = UDim2.new(0, 160, 1, 0),
		Z = z
	})

	Evenesce:Create("UIListLayout", {
		Parent = tray.Instance,
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 10)
	})

	return tray
end
local function ExtraPopup(section, parent, position, order, anchorPoint)
	local z = parent.Instance.ZIndex
	local spot = Box({
		Parent = parent.Instance,
		Transparency = 1,
		Anchor = anchorPoint,
		Pos = position,
		Size = UDim2.fromOffset(16, 16),
		Order = order,
		Z = z
	})
	local button = IconButton({
		Parent = spot.Instance,
		Icon = "sliders-horizontal",
		Pos = UDim2.fromOffset(1, 0),
		Size = UDim2.fromOffset(15, 15),
		Tip = "More options",
		Z = z + 6
	})
	local depth = math.max(45, z + 16)
	local frame = Panel(250, 20, depth)
	local popup = Popup(frame, depth, function(gap)
		return Beside(function()
			return button.Instance
		end, gap, frame)
	end, function()
		return button.Instance
	end)

	popup.Host = section.HostPopup
	popup.OnState = function(open)
		button:Light(open)
	end
	button:Connect("MouseButton1Down", function()
		popup:SetOpen(not popup.IsOpen)
	end)

	local extra = setmetatable({
		SubSection = nil,
		NameText = section.NameText,
		HostPopup = popup,
		NoSearch = true
	}, Evenesce)
	local body = Box({
		Parent = frame.Instance,
		Transparency = 1,
		Pos = UDim2.fromOffset(0, 8),
		Size = UDim2.new(1, 0, 1, -16),
		Z = depth
	})

	SetupRows(extra, body, 250, 14, function(height)
		frame.Instance.Size = UDim2.fromOffset(250, height + 16)
	end)
	extra.Popup = popup

	return extra
end

local KeyNames = {
	RightShift = "RShift",
	LeftShift = "LShift",
	RightControl = "RCtrl",
	LeftControl = "LCtrl",
	RightAlt = "RAlt",
	LeftAlt = "LAlt",
	Insert = "Ins",
	Delete = "Del",
	Backspace = "Back",
	Return = "Enter",
	CapsLock = "Caps",
	PageUp = "PgUp",
	PageDown = "PgDn",
	One = "1",
	Two = "2",
	Three = "3",
	Four = "4",
	Five = "5",
	Six = "6",
	Seven = "7",
	Eight = "8",
	Nine = "9",
	Zero = "0",
	MouseButton1 = "M1",
	MouseButton2 = "M2",
	MouseButton3 = "M3",
}

local function KeyText(key)
	return typeof(key) == "EnumItem" and (KeyNames[key.Name] or key.Name) or "None"
end

local KeybindList

local function GetKeybindList()
	if KeybindList then
		return KeybindList
	end

	local WIDTH = 210
	local list = {
		Rows = {}
	}
	local frame = Box({
		Parent = Evenesce.Holder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(WIDTH, 40),
		Color = "Background",
		Clips = true,
		Round = 6,
		Rim = true,
		Z = 20
	})

	Label({
		Parent = frame.Instance,
		Text = "Keybinds",
		TextSize = 14,
		Strong = true,
		Pos = UDim2.fromOffset(14, 8),
		Size = UDim2.new(1, -50, 0, 20),
		Z = 21
	})

	local pin = IconButton({
		Parent = frame.Instance,
		Icon = "pin",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, -13, 0, 18),
		Size = UDim2.fromOffset(14, 14),
		Tip = function()
			return Evenesce.KeybindPinned and "Stays when the menu is closed" or "Hides with the menu"
		end,
		Z = 22
	})

	list.Frame = frame
	Place(frame.Instance, 16, Evenesce.Holder.Instance.AbsoluteSize.Y * 0.4)

	local function allowed()
		if Touch or Evenesce.KeybindsHidden then
			return false
		end

		local window = Evenesce.Windows[1]

		return Evenesce.KeybindPinned or not (window and not window.IsOpen)
	end

	list.Reflow = function(_, instant)
		local y = 32
		local any = false

		for _, row in list.Rows do
			if row.ShouldShow then
				any = true
				row.Frame.Instance.Visible = true
				Evenesce:Tween({ Position = UDim2.fromOffset(0, y) }, instant and INSTANT or nil, row.Frame.Instance)
				y += 26
			end
		end

		local visible = any and allowed()

		if visible or instant then
			frame.Instance.Visible = visible
		end

		Evenesce:Tween({ Size = UDim2.fromOffset(WIDTH, y + 6) }, instant and INSTANT or nil, frame.Instance)

		if not visible and not instant then
			task.delay(0.2, function()
				local now = false

				for _, row in list.Rows do
					now = now or row.ShouldShow
				end

				frame.Instance.Visible = now and allowed()
			end)
		end
	end
	list.ApplyState = function()
		if allowed() then
			list:Reflow()

			if frame.Instance.Visible then
				frame:FadeDescendants(true)
			end
		else
			frame:FadeDescendants(false)
		end
	end

	local function syncPin()
		SetIcon(pin.Instance, Evenesce.KeybindPinned and "pin" or "pin-off")
		pin:Light(Evenesce.KeybindPinned)
	end

	syncPin()
	pin:Connect("MouseButton1Down", function()
		Evenesce.KeybindPinned = not Evenesce.KeybindPinned
		syncPin()

		local window = Evenesce.Windows[1]

		if window and not window.IsOpen then
			list:ApplyState()
		end
	end)
	list.AddRow = function(_, bind)
		local row = {
			ShouldShow = false,
			Frame = Box({
				Parent = frame.Instance,
				Visible = false,
				Transparency = 1,
				Pos = UDim2.fromOffset(0, 32),
				Size = UDim2.new(1, 0, 0, 26),
				Z = 21
			})
		}

		row.NameLabel = Label({
			Parent = row.Frame.Instance,
			TextSize = 14,
			Pos = UDim2.fromOffset(14, 0),
			Size = UDim2.new(1, -96, 1, 0),
			Color = "DimText",
			Truncate = true,
			Z = 22
		})
		row.ModeLabel = Label({
			Parent = row.Frame.Instance,
			TextSize = 13,
			Pos = UDim2.new(1, -84, 0, 0),
			Size = UDim2.fromOffset(36, 26),
			Align = Enum.TextXAlignment.Right,
			Color = "DimText",
			Z = 22
		})
		row.KeyLabel = Label({
			Parent = row.Frame.Instance,
			TextSize = 14,
			Pos = UDim2.new(1, -64, 0, 0),
			Size = UDim2.fromOffset(50, 26),
			Align = Enum.TextXAlignment.Right,
			Color = "DimText",
			Truncate = true,
			Z = 22
		})

		local hit = Hit(row.Frame.Instance, 23)

		hit:Connect("MouseButton1Down", function()
			bind:OpenEditor(row.Frame.Instance, true)
		end)
		hit:OnHover(function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, row.NameLabel.Instance)
		end, function()
			row.Update()
		end)
		row.Update = function()
			local on = bind.Toggle and bind.Toggle.Value
			local color = on and "Text" or "DimText"

			row.NameLabel.Instance.Text = bind.Name
			row.KeyLabel.Instance.Text = bind.Key and KeyText(bind.Key) or "none"
			row.ModeLabel.Instance.Text = bind.Mode == "Hold" and "hold" or ""
			row.ModeLabel.Instance.Visible = bind.Mode == "Hold"
			row.NameLabel.Instance.Size = UDim2.new(1, bind.Mode == "Hold" and -106 or -80, 1, 0)

			local keyWidth = math.min(50, TextSize(row.KeyLabel.Instance.Text, 14, 200).X)

			row.ModeLabel.Instance.Position = UDim2.new(1, -14 - keyWidth - 8 - 36, 0, 0)
			Tint(row.NameLabel, "TextColor3", color)
			Tint(row.KeyLabel, "TextColor3", on and "Accent" or "DimText")
		end
		row.SetVisible = function(_, shown)
			if row.ShouldShow == shown then
				return
			end

			row.ShouldShow = shown
			row.Frame.Instance.Visible = shown
			list:Reflow()
		end
		table.insert(list.Rows, row)
		list:Reflow(true)

		return row
	end
	Evenesce:MakeDraggable(frame.Instance)
	KeybindList = list
	Evenesce.KeybindListObj = list

	return list
end
local function AddKeybind(section, toggle, tray, options)
	options = options or {}

	local z = tray.Instance.ZIndex
	local chip = Keycap({
		Parent = tray.Instance,
		Order = 50,
		Z = z + 6
	})
	local rim = chip.Rim

	chip.Instance.Visible = not Touch

	local bind = {
		Name = options.Name or toggle.Name or "Keybind",
		Key = nil,
		Mode = "Toggle",
		ShowInBinds = options.ShowInBinds ~= false,
		Listening = false,
		ListenStamp = 0,
		Toggle = toggle,
		FromList = false,
		AnchorInstance = chip.Instance
	}
	local frame = Panel(220, 148, 70)

	local function line(y, text)
		Label({
			Parent = frame.Instance,
			Text = text,
			TextSize = 14,
			Pos = UDim2.fromOffset(14, y),
			Size = UDim2.fromOffset(120, 32),
			Color = "DimText",
			Z = 72
		})
	end

	line(10, "Key")
	line(42, "Mode")
	line(74, "Turned on")
	line(106, "Show in keybinds")

	local keyBox = Box({
		Parent = frame.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -14, 0, 13),
		Size = UDim2.fromOffset(104, 26),
		Color = "Element",
		Round = 4,
		Z = 71
	})
	local keyLabel = Label({
		Parent = keyBox.Instance,
		TextSize = 14,
		Size = UDim2.fromScale(1, 1),
		Align = Enum.TextXAlignment.Center,
		Truncate = true,
		Z = 72
	})
	local keyHit = Hit(keyBox.Instance, 73)
	local keyClear = IconButton({
		Parent = keyBox.Instance,
		Icon = "x",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, -7, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		Tip = "Clear",
		Z = 76
	})
	local hold = TextLink({
		Parent = frame.Instance,
		Text = "Hold",
		TextSize = 14,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -14, 0, 48),
		Z = 73
	})
	local press = TextLink({
		Parent = frame.Instance,
		Text = "Toggle",
		TextSize = 14,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -56, 0, 48),
		Z = 73
	})

	local function switchRow(y, callback)
		local row = Box({
			Parent = frame.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(0, y),
			Size = UDim2.new(1, 0, 0, 32),
			Z = 71
		})
		local switch = Switch(row.Instance, UDim2.new(1, -42, 0, 8), 72)

		Hit(row.Instance, 75):Connect("MouseButton1Down", callback)

		return switch
	end

	HoverFill(keyBox, keyHit)

	local popup = Popup(frame, 70, function(gap)
		return Beside(function()
			return bind.AnchorInstance
		end, gap, frame)
	end, function()
		return bind.AnchorInstance
	end)

	popup.Host = section.HostPopup
	bind.KeyName = function()
		return KeyText(bind.Key)
	end

	local row = GetKeybindList():AddRow(bind)

	local function store()
		if options.Flag then
			Evenesce.Flags[options.Flag] = {
				Key = bind.Key and bind.Key.Name or "None",
				KeyType = bind.Key and tostring(bind.Key.EnumType) or "None",
				Mode = bind.Mode,
				Binds = bind.ShowInBinds
			}
		end
	end

	local valueSwitch = switchRow(74, function()
		toggle:Set(not toggle.Value)
	end)
	local listSwitch = switchRow(106, function()
		bind.ShowInBinds = not bind.ShowInBinds
		store()
		bind:Sync()
		row:SetVisible(bind.ShowInBinds)
	end)

	bind.Sync = function(_, instant)
		keyLabel.Instance.Text = bind.Listening and "Press a key" or bind.Key and bind:KeyName() or "Click to set"
		keyClear.Instance.Visible = bind.Key ~= nil and not bind.Listening
		chip.Instance.Text = bind.Listening and "..." or bind.Key and bind:KeyName() or "bind"
		Tint(chip, "TextColor3", bind.Key and "Text" or "DimText", instant)
		press:Light(bind.Mode == "Toggle", instant)
		hold:Light(bind.Mode == "Hold", instant)
		valueSwitch:SetVisual(toggle.Value, instant)
		listSwitch:SetVisual(bind.ShowInBinds, instant)
		row:Update()
	end
	bind.SetKey = function(_, key)
		bind.Key = key
		store()
		bind:Sync(true)
	end
	bind.SetMode = function(_, mode)
		bind.Mode = mode
		store()
		bind:Sync()
	end
	bind.OpenEditor = function(_, anchor, fromList)
		bind.AnchorInstance = anchor or chip.Instance
		bind.FromList = fromList or false
		popup.NoDim = bind.FromList
		popup:SetOpen(true)
	end
	popup.OnState = function(open)
		if not open and bind.Listening then
			bind.Listening = false
			bind:Sync(true)
		end
	end
	chip:Connect("MouseButton1Down", function()
		if popup.IsOpen then
			popup:SetOpen(false)
		else
			bind:OpenEditor()
		end
	end)
	chip:OnHover(function()
		Evenesce:Tween({ Color = Evenesce.Theme.DimText }, nil, rim.Instance)
	end, function()
		Evenesce:Tween({ Color = Evenesce.Theme.Line }, nil, rim.Instance)
	end)
	keyHit:Connect("MouseButton1Down", function()
		bind.Listening = true
		bind.ListenStamp = os.clock()
		bind:Sync(true)
	end)
	keyClear:Connect("MouseButton1Down", function()
		bind:SetKey(nil)
	end)
	press:Connect("MouseButton1Down", function()
		bind:SetMode("Toggle")
	end)
	hold:Connect("MouseButton1Down", function()
		bind:SetMode("Hold")
	end)

	local function matches(input)
		local key = bind.Key

		return key and (key.EnumType == Enum.KeyCode and input.KeyCode == key or key.EnumType == Enum.UserInputType and input.UserInputType == key)
	end

	Evenesce:Connect(UserInput.InputBegan, function(input, processed)
		if bind.Listening then
			if os.clock() - bind.ListenStamp < 0.1 then
				return
			end

			bind.Listening = false

			if input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
					bind:SetKey(nil)
				else
					bind:SetKey(input.KeyCode)
				end
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
				bind:SetKey(input.UserInputType)
			else
				bind:Sync(true)
			end

			return
		end

		if processed or UserInput:GetFocusedTextBox() or not matches(input) then
			return
		end

		if bind.Mode == "Toggle" then
			toggle:Set(not toggle.Value)
		else
			toggle:Set(true)
		end
	end)
	Evenesce:Connect(UserInput.InputEnded, function(input)
		if bind.Mode == "Hold" and matches(input) then
			toggle:Set(false)
		end
	end)

	local set = toggle.Set

	toggle.Set = function(self, value, instant)
		set(self, value, instant)
		bind:Sync(instant)
	end

	if options.Flag then
		Evenesce.SetFlags[options.Flag] = function(data)
			if type(data) ~= "table" then
				return
			end

			local key

			pcall(function()
				if data.KeyType == "KeyCode" or data.KeyType == "Enum.KeyCode" then
					key = Enum.KeyCode[data.Key]
				elseif data.KeyType == "UserInputType" or data.KeyType == "Enum.UserInputType" then
					key = Enum.UserInputType[data.Key]
				end
			end)
			bind.Key = key
			bind.Mode = data.Mode or "Toggle"

			if data.Binds ~= nil then
				bind.ShowInBinds = data.Binds
				row:SetVisible(bind.ShowInBinds)
			end

			store()
			bind:Sync(true)
		end
	end

	bind.Key = options.Default
	bind.Mode = options.Mode or "Toggle"
	row:SetVisible(bind.ShowInBinds)
	store()
	bind:Sync(true)
	table.insert(Evenesce.Keybinds, bind)

	return bind
end

Evenesce.Toggle = function(section, options)
	options = options or {}

	local row = section:AddRow(32)
	local z = row.Instance.ZIndex
	local tray = Tray(section, row, z + 1)
	local switch = Switch(tray.Instance, nil, z + 2, 100)
	local label = Label({
		Parent = row.Instance,
		Text = options.Name or "Toggle",
		Pos = UDim2.fromOffset(section.Pad, 0),
		Size = UDim2.new(1, -section.Pad * 2 - 40, 1, 0),
		Color = "DimText",
		Truncate = true,
		Z = z + 1
	})
	local hit = Hit(row.Instance, z + 4)
	local toggle = {
		Value = options.Default or false,
		Name = options.Name or "Toggle"
	}

	local function reserve(amount)
		label.Instance.Size -= UDim2.fromOffset(amount, 0)
	end

	toggle.Set = function(_, value, instant)
		toggle.Value = value and true or false

		if options.Flag then
			Evenesce.Flags[options.Flag] = toggle.Value
		end

		switch:SetVisual(toggle.Value, instant)
		Tint(label, "TextColor3", toggle.Value and "Text" or "DimText", instant)
		Evenesce:SafeCall(options.Callback, toggle.Value)
	end
	toggle.Show = function(_, value, instant)
		toggle.Value = value and true or false
		switch:SetVisual(toggle.Value, instant)
		Tint(label, "TextColor3", toggle.Value and "Text" or "DimText", instant)
	end
	NameTip(label, hit, options)
	hit:Connect("MouseButton1Down", function()
		toggle:Set(not toggle.Value)
	end)
	hit:OnHover(function()
		Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, label.Instance)
	end, function()
		Evenesce:Tween({ TextColor3 = Evenesce.Theme[toggle.Value and "Text" or "DimText"] }, nil, label.Instance)
	end)

	if options.Flag then
		Evenesce.SetFlags[options.Flag] = function(value)
			toggle:Set(value)
		end
	end

	Index(section, "Toggle", toggle.Name, toggle)
	toggle.Extra = function()
		reserve(26)

		return ExtraPopup(section, tray, nil, 20)
	end
	toggle.Keybind = function(_, bindOptions)
		reserve(46)

		return AddKeybind(section, toggle, tray, bindOptions)
	end
	toggle:Set(toggle.Value, true)

	return toggle
end

local function SliderRow(section, name, width, options)
	local row = section:AddRow(46)
	local z = row.Instance.ZIndex
	local pad = section.Pad
	local label = Label({
		Parent = row.Instance,
		Text = name,
		Pos = UDim2.fromOffset(pad, 5),
		Size = UDim2.new(1, -pad * 2 - width, 0, 20),
		Color = "DimText",
		Truncate = true,
		Z = z + 1
	})
	local shown = Digits({
		Parent = row.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -pad, 0, 5),
		Height = 20,
		Z = z + 1
	})
	local line = Box({
		Parent = shown.Holder.Instance,
		Transparency = 1,
		Pos = UDim2.new(0, 0, 1, -2),
		Size = UDim2.new(1, 0, 0, 1),
		Color = "DimText",
		Z = z + 1
	})
	local input = Input({
		Parent = row.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -pad, 0, 5),
		Size = UDim2.fromOffset(28, 20),
		Align = Enum.TextXAlignment.Right,
		Z = z + 6
	})
	local value = {
		Input = input,
		Focused = false
	}

	NameTip(label, label, options)
	input.Instance.TextTransparency = 1
	value.Set = function(_, text)
		shown:Set(text)

		if not value.Focused then
			input.Instance.Text = text
			input.Instance.Size = UDim2.fromOffset(math.max(28, shown.Width + 8), 20)
		end
	end
	value.Shift = function(_, amount)
		shown.Holder.Instance.Position -= UDim2.fromOffset(amount, 0)
		input.Instance.Position -= UDim2.fromOffset(amount, 0)
	end

	local function editing(on)
		value.Focused = on
		shown.Holder.Instance.Visible = not on
		input.Instance.TextTransparency = on and 0 or 1
		Evenesce:StampResting(input.Instance, "TextTransparency", on and 0 or 1)
	end
	local function underline(on)
		Evenesce:StampResting(line.Instance, "BackgroundTransparency", on and 0.35 or 1)
		Evenesce:Tween({ BackgroundTransparency = on and 0.35 or 1 }, nil, line.Instance)
	end

	Evenesce:Connect(input.Instance.Focused, function()
		editing(true)
		input.Instance.Size = UDim2.fromOffset(width, 20)

		if value.OnFocus then
			value.OnFocus()
		end
	end)
	Evenesce:Connect(input.Instance.FocusLost, function()
		editing(false)
		value.OnDone(input.Instance.Text)
	end)
	input:OnHover(function()
		underline(true)
	end, function()
		underline(false)
	end)

	local rail, fill, handle = Track(row.Instance, UDim2.fromOffset(pad, 32), UDim2.new(1, -pad * 2, 0, 4), z + 1)
	local hit = Hit(row.Instance, z + 5, UDim2.fromOffset(pad - 2, 25), UDim2.new(1, -pad * 2 + 4, 0, 19))

	return row, value, rail, fill, handle, hit
end
local function Hold(hit, started, moved, ended)
	local held = false

	Evenesce:Connect(hit.Instance.InputBegan, function(input)
		if Pressed(input) then
			if started() then
				return
			end

			held = true
			Evenesce.Holding = true
			moved()
		end
	end)
	Evenesce:Connect(UserInput.InputChanged, function(input)
		if held and Moved(input) then
			moved()
		end
	end)
	Evenesce:Connect(UserInput.InputEnded, function(input)
		if held and Pressed(input) then
			held = false
			Evenesce.Holding = false

			if ended then
				ended()
			end
		end
	end)
end
local function Twice()
	local last, spot = 0, 0

	return function()
		if Touch then
			return false
		end

		local now, x = os.clock(), MousePoint().X
		local again = now - last < 0.3 and math.abs(x - spot) < 6

		last, spot = again and 0 or now, x

		return again
	end
end
local function Along(instance)
	return math.clamp((MousePoint().X - instance.AbsolutePosition.X) / math.max(instance.AbsoluteSize.X, 1), 0, 1)
end

Evenesce.Slider = function(section, options)
	options = options or {}

	local min, max = options.Min or 0, options.Max or 100
	local step = options.Float or 1
	local suffix = options.Suffix or ""
	local row, value, rail, fill, makeHandle, hit = SliderRow(section, options.Name or "Slider", 90, options)
	local knob = makeHandle()
	local twice = Twice()
	local slider = {
		Value = options.Default or min,
		MinValue = min,
		MaxValue = max,
		Suffix = suffix
	}

	local alpha = 0

	local function paint(info)
		local length = section.Width - section.Pad * 2
		local _, size = Span(0, alpha, length)

		Evenesce:Tween({ Size = size }, info, fill.Instance)
		Evenesce:Tween({ Position = Spot(alpha, length) }, info, knob.Instance)
	end

	section:OnFit(function()
		paint(INSTANT)
	end)
	slider.Set = function(_, number, instant)
		number = Evenesce:Round(math.clamp(tonumber(number) or min, min, max), step)
		slider.Value = number

		if options.Flag then
			Evenesce.Flags[options.Flag] = number
		end

		alpha = math.clamp((number - min) / math.max(max - min, 0.0001), 0, 1)
		paint(instant and INSTANT or TweenInfo.new(0.08))
		value:Set(tostring(number) .. suffix)
		Evenesce:SafeCall(options.Callback, number)
	end
	Hold(hit, function()
		if twice() then
			slider:Set(options.Default or min)

			return true
		end
	end, function()
		slider:Set(min + (max - min) * Along(rail.Instance))
	end)
	value.OnFocus = function()
		local box = value.Input.Instance

		box.Text = tostring(slider.Value)
		box.SelectionStart = 1
		box.CursorPosition = #box.Text + 1
	end
	value.OnDone = function(text)
		slider:Set(tonumber(string.match(text, "%-?%d*%.?%d+") or "") or slider.Value)
	end

	if options.Flag then
		Evenesce.SetFlags[options.Flag] = function(number)
			slider:Set(number, true)
		end
	end

	Index(section, "Slider", options.Name or "Slider", slider)
	slider.Extra = function()
		value:Shift(26)

		return ExtraPopup(section, row, UDim2.new(1, -section.Pad, 0, 7), nil, Vector2.new(1, 0))
	end
	slider:Set(slider.Value, true)

	return slider
end
Evenesce.RangeSlider = function(section, options)
	options = options or {}

	local min, max = options.Min or 0, options.Max or 100
	local step = options.Float or 1
	local suffix = options.Suffix or ""
	local gap = options.MinGap or 0
	local row, value, rail, fill, makeHandle, hit = SliderRow(section, options.Name or "Range", 130, options)
	local low, high = makeHandle(), makeHandle()
	local twice = Twice()
	local range = {
		Min = options.DefaultMin or min,
		Max = options.DefaultMax or max,
		MinValue = min,
		MaxValue = max,
		Suffix = suffix
	}
	local side = "Max"

	local a, b = 0, 1

	local function paint(info)
		local length = section.Width - section.Pad * 2
		local position, size = Span(a, b, length)

		Evenesce:Tween({ Position = position, Size = size }, info, fill.Instance)
		Evenesce:Tween({ Position = Spot(a, length) }, info, low.Instance)
		Evenesce:Tween({ Position = Spot(b, length) }, info, high.Instance)
	end

	section:OnFit(function()
		paint(INSTANT)
	end)
	range.Set = function(_, from, to, instant, which)
		from = Evenesce:Round(math.clamp(tonumber(from) or min, min, max), step)
		to = Evenesce:Round(math.clamp(tonumber(to) or max, min, max), step)

		if to - from < gap then
			if which == "Min" then
				from = math.max(min, to - gap)
			else
				to = math.min(max, from + gap)
			end

			if to - from < gap then
				from = math.max(min, to - gap)
			end
		end

		if to < from then
			from, to = to, from
		end

		range.Min, range.Max = from, to

		if options.Flag then
			Evenesce.Flags[options.Flag] = {
				Min = from,
				Max = to
			}
		end

		local span = math.max(max - min, 0.0001)

		a, b = (from - min) / span, (to - min) / span
		paint(instant and INSTANT or TweenInfo.new(0.08))
		value:Set(tostring(from) .. suffix .. " to " .. tostring(to) .. suffix)
		Evenesce:SafeCall(options.Callback, from, to)
	end
	Hold(hit, function()
		if twice() then
			range:Set(options.DefaultMin or min, options.DefaultMax or max)

			return true
		end

		local at = Along(rail.Instance)
		local span = math.max(max - min, 0.0001)
		local a, b = (range.Min - min) / span, (range.Max - min) / span

		side = math.abs(at - a) < math.abs(at - b) and "Min" or "Max"

		if a == b then
			side = at < a and "Min" or "Max"
		end
	end, function()
		local number = min + (max - min) * Along(rail.Instance)

		if side == "Min" then
			range:Set(math.min(number, range.Max), range.Max, false, "Min")
		else
			range:Set(range.Min, math.max(number, range.Min), false, "Max")
		end
	end)
	value.OnFocus = function()
		local box = value.Input.Instance

		box.Text = tostring(range.Min) .. " to " .. tostring(range.Max)
		box.SelectionStart = 1
		box.CursorPosition = #box.Text + 1
	end
	value.OnDone = function(text)
		local numbers = {}

		for number in string.gmatch(text, "%-?%d*%.?%d+") do
			table.insert(numbers, tonumber(number))
		end

		range:Set(numbers[1] or range.Min, numbers[2] or range.Max)
	end

	if options.Flag then
		Evenesce.SetFlags[options.Flag] = function(data)
			if type(data) == "table" and data.Min ~= nil then
				range:Set(data.Min, data.Max, true)
			end
		end
	end

	Index(section, "RangeSlider", options.Name or "Range", range)
	range.Extra = function()
		value:Shift(26)

		return ExtraPopup(section, row, UDim2.new(1, -section.Pad, 0, 7), nil, Vector2.new(1, 0))
	end
	range:Set(range.Min, range.Max, true)

	return range
end

local function FieldRow(section, name, options)
	local pad = section.Pad

	local function half()
		return math.floor((section.Width - pad * 2) * 0.54)
	end
	local function rest()
		return section.Width - pad * 2 - half()
	end

	local wide = not name or TextSize(name, 15, 1000).X > rest() - 10
	local row = section:AddRow(wide and name and 58 or 36)
	local z = row.Instance.ZIndex

	if name then
		local label = Label({
			Parent = row.Instance,
			Text = name,
			Pos = UDim2.fromOffset(pad, wide and 4 or 0),
			Size = wide and UDim2.new(1, -pad * 2, 0, 20) or UDim2.new(0, rest() - 8, 1, 0),
			Color = "DimText",
			Truncate = true,
			Z = z + 1
		})

		NameTip(label, label, options)

		if not wide then
			section:OnFit(function()
				label.Instance.Size = UDim2.new(0, rest() - 8, 1, 0)
			end)
		end
	end

	return row, z, function()
		return wide and section.Width - pad * 2 or half()
	end, wide and name and 27 or 4
end

Evenesce.Dropdown = function(section, options)
	options = options or {}

	local choices = options.Options or {}
	local multi = options.Multi or options.MultiSelect or false
	local row, z, room, top = FieldRow(section, options.Name or "Dropdown", options)
	local shift = 0
	local field = Box({
		Parent = row.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -section.Pad, 0, top),
		Size = UDim2.fromOffset(room(), 28),
		Color = "Element",
		Round = 5,
		Z = z + 1
	})
	local text = Label({
		Parent = field.Instance,
		Text = "None",
		TextSize = 14,
		Pos = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Truncate = true,
		Z = z + 2
	})
	local arrow = Icon({
		Parent = field.Instance,
		Icon = "chevron-down",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, -7, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = z + 2
	})
	local hit = Hit(field.Instance, z + 3)
	local popup = ListPopup(function()
		return field.Instance
	end, math.max(72, z + 12))

	HoverFill(field, hit)
	popup.NoDim = true
	popup.Host = section.HostPopup
	popup.OnState = function(open)
		Evenesce:Tween({ Rotation = open and 180 or 0 }, nil, arrow.Instance)
	end

	local dropdown = {
		Value = multi and {} or nil,
		Multi = multi,
		Popup = popup,
		Names = {}
	}

	Tip(field, function()
		return #dropdown.Names > 1 and table.concat(dropdown.Names, ", ") ~= text.Instance.Text and table.concat(dropdown.Names, ", ") or nil
	end, hit)

	local function sync(silent)
		if multi then
			local value = {}

			for _, entry in popup.Order do
				if entry.Selected then
					table.insert(value, entry.Option)
				end
			end

			local names = {}

			for index, option in value do
				names[index] = tostring(option)
			end

			dropdown.Value = value
			dropdown.Names = names
			text.Instance.Text = Summary(names, field.Instance.Size.X.Offset - 34)
		else
			dropdown.Names = dropdown.Value ~= nil and { tostring(dropdown.Value) } or {}
			text.Instance.Text = dropdown.Names[1] or "None"
		end

		Tint(text, "TextColor3", #dropdown.Names > 0 and "Text" or "DimText", true)

		if options.Flag then
			Evenesce.Flags[options.Flag] = dropdown.Value
		end

		if dropdown.SearchMini then
			dropdown.SearchMini.Text = text.Instance.Text
		end

		if not silent then
			Evenesce:SafeCall(options.Callback, dropdown.Value)
		end
	end

	section:OnFit(function()
		field.Instance.Size = UDim2.fromOffset(room() - shift, 28)
		sync(true)
	end)

	for _, option in choices do
		popup:AddRow(tostring(option)).Option = option
	end

	popup.OnPick = function(picked)
		if multi then
			picked:Set(not picked.Selected)
		else
			for _, entry in popup.Order do
				entry:Set(entry == picked)
			end

			dropdown.Value = picked.Option
		end

		sync()

		if not multi then
			popup:SetOpen(false)
		end
	end
	dropdown.Set = function(_, value, silent)
		if multi then
			local wanted = {}

			if type(value) == "table" then
				for _, option in value do
					wanted[tostring(option)] = true
				end
			end

			for _, entry in popup.Order do
				entry:Set(wanted[tostring(entry.Option)] == true, silent)
			end
		else
			dropdown.Value = nil

			for _, entry in popup.Order do
				local same = tostring(entry.Option) == tostring(value)

				entry:Set(same, silent)

				if same then
					dropdown.Value = entry.Option
				end
			end
		end

		sync(silent)
	end
	dropdown.Refresh = function(_, list)
		popup:Clear()

		for _, option in list do
			popup:AddRow(tostring(option)).Option = option
		end

		dropdown.Value = multi and {} or nil
		sync(true)
	end
	hit:Connect("MouseButton1Down", function()
		popup.AnchorOverride = nil
		popup.Host = section.HostPopup
		popup:SetOpen(not popup.IsOpen)
	end)

	if options.Flag then
		Evenesce.SetFlags[options.Flag] = function(value)
			dropdown:Set(value, true)
			Evenesce:SafeCall(options.Callback, dropdown.Value)
		end
	end

	Index(section, "Dropdown", options.Name or "Dropdown", dropdown)
	dropdown.Extra = function()
		shift = 26
		field.Instance.Position = UDim2.new(1, -section.Pad - shift, 0, top)
		field.Instance.Size = UDim2.fromOffset(room() - shift, 28)
		sync(true)

		return ExtraPopup(section, row, UDim2.new(1, -section.Pad, 0, top + 6), nil, Vector2.new(1, 0))
	end

	if options.Default == nil then
		sync(true)
	else
		dropdown:Set(options.Default, true)
	end

	return dropdown
end
Evenesce.Textbox = function(section, options)
	options = options or {}

	local inputs = options.Inputs or { {
		Placeholder = options.Placeholder,
		Default = options.Default,
		Flag = options.Flag
	} }
	local count = #inputs
	local row, z, room, top = FieldRow(section, options.Name, options)
	local shift = 0
	local fields = {}

	local function fit()
		local each = math.floor((room() - shift - (count - 1) * 8) / count)

		for index, field in fields do
			field.Instance.Position = UDim2.new(1, -section.Pad - shift - (count - index) * (each + 8), 0, top)
			field.Instance.Size = UDim2.fromOffset(each, 28)
		end
	end

	section:OnFit(fit)

	local textbox = {
		Values = {}
	}
	local boxes = {}

	local function report()
		Evenesce:SafeCall(options.Callback, table.unpack(textbox.Values, 1, count))
	end

	for index, input in inputs do
		local field = Box({
			Parent = row.Instance,
			Anchor = Vector2.new(1, 0),
			Color = "Element",
			Round = 5,
			Rim = "Element",
			Z = z + 1
		})
		local box = Input({
			Parent = field.Instance,
			Text = input.Default and tostring(input.Default) or "",
			Placeholder = input.Placeholder or "",
			TextSize = 14,
			Pos = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -20, 1, 0),
			Grab = true,
			Z = z + 2
		})

		fields[index] = field
		boxes[index] = box
		textbox.Values[index] = input.Default and tostring(input.Default) or ""

		local function store(tell)
			textbox.Values[index] = box.Instance.Text

			if input.Flag then
				Evenesce.Flags[input.Flag] = box.Instance.Text
			end

			if tell then
				report()
			end
		end

		Evenesce:Connect(box.Instance.Focused, function()
			Tint(field.Rim, "Color", "DimText")
		end)
		Evenesce:Connect(box.Instance.FocusLost, function()
			Tint(field.Rim, "Color", "Element")
			store(true)
		end)
		Evenesce:Connect(box.Instance:GetPropertyChangedSignal("Text"), function()
			store(false)
		end)

		if input.Flag then
			if input.Default ~= nil then
				Evenesce.Flags[input.Flag] = tostring(input.Default)
			end

			Evenesce.SetFlags[input.Flag] = function(value)
				box.Instance.Text = tostring(value)
				store(true)
			end
		end
	end

	fit()
	textbox.Set = function(_, index, value)
		if boxes[index] then
			boxes[index].Instance.Text = tostring(value)
			textbox.Values[index] = tostring(value)

			if inputs[index].Flag then
				Evenesce.Flags[inputs[index].Flag] = tostring(value)
			end
		end
	end
	textbox.Get = function(_, index)
		return textbox.Values[index]
	end
	textbox.Report = report
	Index(section, "Textbox", options.Name or inputs[1] and inputs[1].Placeholder or "Textbox", textbox)
	textbox.Extra = function()
		shift = 26
		fit()

		return ExtraPopup(section, row, UDim2.new(1, -section.Pad, 0, top + 6), nil, Vector2.new(1, 0))
	end

	return textbox
end
Evenesce.Button = function(section, options)
	options = options or {}

	local row = section:AddRow(38)
	local z = row.Instance.ZIndex
	local pad = section.Pad
	local face = Box({
		Parent = row.Instance,
		Pos = UDim2.fromOffset(pad, 5),
		Size = UDim2.new(1, -pad * 2, 0, 28),
		Color = "Element",
		Round = 5,
		Z = z + 1
	})
	local label = Label({
		Parent = face.Instance,
		Text = options.Name or "Button",
		TextSize = 14,
		Pos = UDim2.fromOffset(0, -1),
		Size = UDim2.fromScale(1, 1),
		Align = Enum.TextXAlignment.Center,
		Truncate = true,
		Z = z + 2
	})
	local hit = Hit(face.Instance, z + 4)
	local button = {
		Press = function()
			Flash(face.Instance)
			Evenesce:SafeCall(options.Callback)
		end,
		SetText = function(_, text)
			label.Instance.Text = text
		end
	}

	HoverFill(face, hit)
	NameTip(label, hit, options)
	hit:Connect("MouseButton1Down", function()
		button:Press()
	end)
	Index(section, "Button", options.Name or "Button", button)
	button.Extra = function()
		face.Instance.Size = UDim2.new(1, -pad * 2 - 26, 0, 28)

		return ExtraPopup(section, row, UDim2.new(1, -pad, 0, 11), nil, Vector2.new(1, 0))
	end

	return button
end
Evenesce.Colorpicker = function(section, options)
	options = options or {}

	local row = section:AddRow(32)
	local z = row.Instance.ZIndex
	local label = Label({
		Parent = row.Instance,
		Text = options.Name or "Color",
		Pos = UDim2.fromOffset(section.Pad, 0),
		Size = UDim2.new(1, -section.Pad * 2 - 54, 1, 0),
		Color = "DimText",
		Truncate = true,
		Z = z + 1
	})
	local swatch = Swatch(row.Instance, UDim2.new(1, -section.Pad - 42, 0, 8), z + 2)
	local arrow = Icon({
		Parent = row.Instance,
		Icon = "chevron-right",
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, -section.Pad + 4, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = z + 2
	})
	local hit = Hit(row.Instance, z + 4)
	local popup = ColorPopup(function()
		return row.Instance
	end, options.Name, math.max(73, z + 14), options.Solid)
	local picker = {
		Value = options.Default or Evenesce.Theme.Accent,
		Alpha = options.Alpha or 0,
		Popup = popup
	}

	popup.Host = section.HostPopup

	local function apply(color, alpha, silent)
		picker.Value = color
		picker.Alpha = alpha or 0
		swatch:SetColor(color, picker.Alpha)

		if picker.SearchSwatch and picker.SearchSwatch.Core.Instance.Parent then
			picker.SearchSwatch:SetColor(color, picker.Alpha)
		end

		if options.Flag then
			Evenesce.Flags[options.Flag] = {
				__color = color:ToHex(),
				__alpha = picker.Alpha
			}
		end

		if not silent then
			Evenesce:SafeCall(options.Callback, color, picker.Alpha)
		end
	end

	popup.Callback = function(color, alpha)
		apply(color, alpha, false)
	end
	picker.Set = function(_, color, alpha, silent)
		popup:Set(color, alpha or 0, true)
		apply(color, alpha, silent)
	end
	hit:Connect("MouseButton1Down", function()
		popup.AnchorOverride = nil
		popup.Host = section.HostPopup
		popup:SetOpen(not popup.IsOpen)
	end)
	hit:OnHover(function()
		Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, label.Instance)
		Evenesce:Tween({ ImageColor3 = Evenesce.Theme.Text }, nil, arrow.Instance)
	end, function()
		Evenesce:Tween({ TextColor3 = Evenesce.Theme.DimText }, nil, label.Instance)
		Evenesce:Tween({ ImageColor3 = Evenesce.Theme.DimText }, nil, arrow.Instance)
	end)
	NameTip(label, hit, options)

	if options.Flag then
		Evenesce.SetFlags[options.Flag] = function(color, alpha)
			if typeof(color) == "Color3" then
				picker:Set(color, alpha)
			end
		end
	end

	Index(section, "Colorpicker", options.Name or "Color", picker)
	picker:Set(picker.Value, picker.Alpha, true)

	return picker
end
Evenesce.Paragraph = function(section, options)
	options = options or {}

	local pad = section.Pad
	local row = section:AddRow(26)
	local z = row.Instance.ZIndex
	local head = Label({
		Parent = row.Instance,
		Pos = UDim2.fromOffset(pad, 4),
		Size = UDim2.new(1, -pad * 2, 0, 20),
		Truncate = true,
		Z = z + 1
	})
	local body = Label({
		Parent = row.Instance,
		TextSize = 14,
		Wrapped = true,
		Color = "DimText",
		YAlign = Enum.TextYAlignment.Top,
		Z = z + 1
	})
	local paragraph = {
		Title = options.Title or "Paragraph",
		Content = options.Content or ""
	}

	local function fit()
		local title, content = paragraph.Title, paragraph.Content
		local tall = content ~= "" and math.ceil(TextSize(content, 14, section.Width - pad * 2).Y) or 0
		local top = title ~= "" and 25 or 4

		head.Instance.Text = title
		body.Instance.Text = content
		body.Instance.Position = UDim2.fromOffset(pad, top)
		body.Instance.Size = UDim2.new(1, -pad * 2, 0, tall + 4)
		section:ResizeRow(row, (title ~= "" and 26 or 4) + (content ~= "" and tall + 8 or 0))
	end

	paragraph.SetTitle = function(_, text)
		paragraph.Title = tostring(text)
		fit()
	end
	paragraph.SetContent = function(_, text)
		paragraph.Content = tostring(text)
		fit()
	end
	fit()
	section:OnFit(fit)

	return paragraph
end

Evenesce.Window = function(_, options)
	options = options or {}

	local window = {
		Name = options.Name or "Evenesce",
		Icon = options.Icon,
		Tabs = {},
		SelectedTab = nil,
		CurrentSub = nil,
		SidebarOrder = {},
		Pages = {},
		TabCount = 0,
		IsOpen = true,
		IntroPlayed = false
	}
	local items = {}

	window.Items = items

	local SIDE = Evenesce.SidebarWidth
	local TOP = 62
	local EDGE = 24
	local GAP = 30
	local searchOpen = false

	local function spare()
		return (Touch and RunWidth("Close", 14) + 16 or 0) + (window.ChatNarrow and RunWidth("Chat", 14) + 16 or 0)
	end
	local SEARCH = RunWidth("Search", 14) + 23

	local function subRoom(searching)
		return UDim2.new(1, -SIDE - EDGE - 16 - (searching and 294 or 212) - spare(), 0, 36)
	end
	local function limit(width, height, margin)
		local space = View() / Evenesce:GetScreenScale()

		width = math.clamp(width, LEAST.X, math.max(LEAST.X, space.X - margin))
		height = math.clamp(height, LEAST.Y, math.max(LEAST.Y, space.Y - margin))

		return math.floor(width / 2) * 2, math.floor(height / 2) * 2
	end
	local function natural()
		local space = View() / Evenesce:GetScreenScale()
		local picked = type(Memory.Window) == "table" and Memory.Window or {}
		local width = tonumber(picked.Width) or math.min(Evenesce.WindowWidth, space.X * 0.9)
		local height = tonumber(picked.Height) or math.min(Evenesce.WindowHeight, space.Y * 0.9)

		return limit(width, height, 16)
	end

	window.Width, window.Height = natural()

	items.Rig = Box({
		Parent = Evenesce.Holder.Instance,
		Transparency = 1,
		Size = UDim2.fromOffset(window.Width, window.Height)
	})
	items.MainFrame = Box({
		Parent = items.Rig.Instance,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
		Clips = true,
		Color = "Background",
		Round = 8,
		Rim = true,
		Z = 1
	})
	items.TabsHolder = Box({
		Parent = items.MainFrame.Instance,
		Size = UDim2.new(0, SIDE, 1, 0),
		Transparency = 1,
		Z = 2
	})
	items.HubIcon = Icon({
		Parent = items.TabsHolder.Instance,
		Icon = window.Icon,
		Pos = UDim2.fromOffset(EDGE, 21),
		Size = UDim2.fromOffset(22, 22),
		Z = 3
	})
	items.HubIcon.Instance.Visible = false
	items.HubName = Label({
		Parent = items.TabsHolder.Instance,
		Text = window.Name,
		TextSize = 18,
		Font = Evenesce.TitleFont,
		Pos = UDim2.fromOffset(EDGE, 18),
		Size = UDim2.fromOffset(0, 28),
		Auto = Enum.AutomaticSize.X,
		Z = 3
	})
	Evenesce:Create("UIGradient", {
		Parent = items.HubName.Instance,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.42, 0),
			NumberSequenceKeypoint.new(1, 0.82)
		})
	})

	local function showIcon()
		local loaded = window.Icon ~= nil and items.HubIcon.Instance.Image ~= "" and items.HubIcon.Instance.IsLoaded

		items.HubIcon.Instance.Visible = loaded
		items.HubName.Instance.Position = UDim2.fromOffset(loaded and EDGE + 31 or EDGE, 18)
	end

	showIcon()
	Evenesce:Connect(items.HubIcon.Instance:GetPropertyChangedSignal("IsLoaded"), showIcon)
	items.TabList = Scroll({
		Parent = items.TabsHolder.Instance,
		AutoCanvas = true,
		Pos = UDim2.fromOffset(0, TOP - 2),
		Size = UDim2.new(1, 0, 1, Touch and -TOP - 10 or -TOP - 52),
		Z = 3
	})
	Shade(items.TabList, items.TabsHolder.Instance, 8)

	if not Touch then
		items.KeyHint = Box({
			Parent = items.TabsHolder.Instance,
			Transparency = 1,
			Anchor = Vector2.new(0, 1),
			Pos = UDim2.new(0, EDGE, 1, -20),
			Size = UDim2.fromOffset(SIDE - EDGE - 8, 20),
			Z = 3
		})
		Evenesce:Create("UIListLayout", {
			Parent = items.KeyHint.Instance,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 7)
		})
		items.KeyCap = Keycap({
			Parent = items.KeyHint.Instance,
			Text = KeyText(Evenesce.MenuKeybind),
			Order = 1,
			Z = 5
		})
		Evenesce:Create("UIPadding", {
			Parent = Label({
				Parent = items.KeyHint.Instance,
				Text = "to hide",
				TextSize = 13,
				Size = UDim2.new(0, 0, 1, 0),
				Auto = Enum.AutomaticSize.X,
				Color = "DimText",
				Order = 2,
				Z = 4
			}).Instance,
			PaddingBottom = UDim.new(0, 2)
		})
		Tip(items.KeyCap, "Change it in Settings")
	end

	items.SubBar = Scroll({
		Parent = items.MainFrame.Instance,
		Direction = Enum.ScrollingDirection.X,
		Pos = UDim2.fromOffset(SIDE, 14),
		Size = subRoom(false),
		Z = 3
	})
	items.SubBar.Instance.AutomaticCanvasSize = Enum.AutomaticSize.X
	items.SubRow = Box({
		Parent = items.SubBar.Instance,
		Transparency = 1,
		Size = UDim2.new(0, 0, 1, 0),
		Z = 3
	})
	items.SubRow.Instance.AutomaticSize = Enum.AutomaticSize.X
	Evenesce:Create("UIListLayout", {
		Parent = items.SubRow.Instance,
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 20)
	})
	items.SubLine = Box({
		Parent = items.SubBar.Instance,
		Anchor = Vector2.new(0, 1),
		Pos = UDim2.new(0, 0, 1, -1),
		Size = UDim2.fromOffset(0, 2),
		Color = "Accent",
		Z = 4
	})
	items.Tools = Box({
		Parent = items.MainFrame.Instance,
		Transparency = 1,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -EDGE, 0, 14),
		Size = UDim2.fromOffset(294 + spare(), 36),
		Z = 3
	})
	Evenesce:Create("UIListLayout", {
		Parent = items.Tools.Instance,
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 16)
	})
	items.SearchInput = SearchField({
		Parent = items.Tools.Instance,
		Size = UDim2.fromOffset(SEARCH, 26),
		Order = 1,
		Z = 4
	})
	items.SearchBar = items.SearchInput.Bar

	local function stretch(searching)
		searchOpen = searching
		Evenesce:Tween({ Size = UDim2.fromOffset(searching and 150 or SEARCH, 26) }, SLIDE, items.SearchBar.Instance)
		Evenesce:Tween({ Size = subRoom(searching) }, SLIDE, items.SubBar.Instance)
	end

	Evenesce:Connect(items.SearchInput.Instance.Focused, function()
		stretch(true)
	end)
	Evenesce:Connect(items.SearchInput.Instance.FocusLost, function()
		if items.SearchInput.Instance.Text == "" then
			stretch(false)
		end
	end)
	Evenesce:Connect(items.SearchInput.Instance:GetPropertyChangedSignal("Text"), function()
		if items.SearchInput.Instance.Text == "" and not items.SearchInput.Instance:IsFocused() then
			stretch(false)
		end
	end)
	items.ChatLink = TextLink({
		Parent = items.Tools.Instance,
		Text = "Chat",
		TextSize = 14,
		Order = 2,
		Z = 5
	})
	items.ChatLink.Instance.Visible = false
	window.FitTools = function()
		items.ChatLink.Instance.Visible = window.ChatNarrow == true
		items.Tools.Instance.Size = UDim2.fromOffset(294 + spare(), 36)
		stretch(searchOpen)
	end
	items.ConfigsButton = TextLink({
		Parent = items.Tools.Instance,
		Text = "Configs",
		TextSize = 14,
		Arrow = true,
		Order = 3,
		Z = 5
	})
	items.ConfigsHit = items.ConfigsButton
	items.SettingsButton = TextLink({
		Parent = items.Tools.Instance,
		Text = "Settings",
		TextSize = 14,
		Order = 4,
		Z = 5
	})
	items.SettingsHit = items.SettingsButton

	if Touch then
		items.CloseButton = TextLink({
			Parent = items.Tools.Instance,
			Text = "Close",
			TextSize = 14,
			Order = 5,
			Z = 5
		})
		items.CloseHit = items.CloseButton
		items.CloseHit:Connect("MouseButton1Down", function()
			window:SetOpen(false)
		end)
	end

	local function subEdge(right)
		local edge = Box({
			Parent = items.MainFrame.Instance,
			Anchor = Vector2.new(right and 1 or 0, 0),
			Pos = UDim2.fromOffset(SIDE, 14),
			Size = UDim2.fromOffset(40, 36),
			Color = "Background",
			Visible = false,
			Z = 6
		})
		local arrow = IconButton({
			Parent = edge.Instance,
			Icon = "chevron-right",
			Rotation = right and 0 or 180,
			Anchor = Vector2.new(0.5, 0.5),
			Pos = UDim2.new(right and 1 or 0, right and -6 or 6, 0.5, 1),
			Size = UDim2.fromOffset(16, 16),
			Z = 8
		})

		Evenesce:Create("UIGradient", {
			Parent = edge.Instance,
			Transparency = right and NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.55, 0),
				NumberSequenceKeypoint.new(1, 0)
			}) or NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.45, 0),
				NumberSequenceKeypoint.new(1, 1)
			})
		})
		arrow:Connect("MouseButton1Down", function()
			local bar = items.SubBar.Instance
			local most = math.max(0, bar.AbsoluteCanvasSize.X - bar.AbsoluteWindowSize.X)
			local step = (right and 140 or -140) * Evenesce:GetScreenScale()

			Evenesce:Tween({ CanvasPosition = Vector2.new(math.clamp(bar.CanvasPosition.X + step, 0, most), 0) }, SLIDE, bar)
		end)

		return edge
	end

	local subLeft, subRight = subEdge(false), subEdge(true)

	local function syncEdges()
		local bar = items.SubBar.Instance

		subRight.Instance.Position = UDim2.new(1, SIDE + bar.Size.X.Offset, 0, 14)
		subLeft.Instance.Visible = bar.CanvasPosition.X > 2
		subRight.Instance.Visible = bar.AbsoluteCanvasSize.X - bar.CanvasPosition.X - bar.AbsoluteWindowSize.X > 4
	end

	for _, property in { "CanvasPosition", "AbsoluteCanvasSize", "AbsoluteWindowSize", "Size" } do
		Evenesce:Connect(items.SubBar.Instance:GetPropertyChangedSignal(property), syncEdges)
	end

	items.ContentArea = Box({
		Parent = items.MainFrame.Instance,
		Transparency = 1,
		Clips = true,
		Pos = UDim2.fromOffset(SIDE - 8, TOP),
		Size = UDim2.new(1, 8 - SIDE, 1, -TOP - 2),
		Z = 2
	})
	window.Center = function()
		local scale = Evenesce:GetScreenScale()
		local space = Evenesce.Holder.Instance.AbsoluteSize
		local size = Vector2.new(window.Width, window.Height) * scale

		Place(items.Rig.Instance, math.max(0, (space.X - size.X) / 2), math.max(0, (space.Y - size.Y) / 2), size)
	end
	window.Resize = function(_, width, height)
		if width == window.Width and height == window.Height then
			return
		end

		local stretched = width ~= window.Width

		window.Width, window.Height = width, height
		items.Rig.Instance.Size = UDim2.fromOffset(width, height)

		if stretched then
			for _, sub in window.Pages do
				sub.Stale = true
			end

			if window.CurrentSub then
				window.CurrentSub:Reflow()
			end
		end
	end
	window.Settle = function()
		window:Resize(natural())
		window:Center()
	end
	window:Center()
	Evenesce:MakeDraggable(items.Rig.Instance, items.MainFrame.Instance)
	items.Notch = Box({
		Parent = items.MainFrame.Instance,
		Transparency = 1,
		Anchor = Vector2.new(1, 1),
		Pos = UDim2.new(1, -6, 1, -6),
		Size = UDim2.fromOffset(10, 10),
		Clips = true,
		Z = 27
	})

	local notchMark = Stroke(Box({
		Parent = items.Notch.Instance,
		Transparency = 1,
		Anchor = Vector2.new(1, 1),
		Pos = UDim2.fromScale(1, 1),
		Size = UDim2.fromOffset(30, 30),
		Round = 5,
		Z = 27
	}), "DimText")
	local notchHit = Hit(items.MainFrame.Instance, 28, UDim2.new(1, -26, 1, -26), UDim2.fromOffset(26, 26))
	local notchTwice = Twice()
	local notchFrom, notchSize
	local notchHeld, notchOver = false, false

	notchMark.Instance.Thickness = 2
	items.Notch.Show = function(_, shown)
		items.Notch.Instance.Visible = shown
		notchHit.Instance.Visible = shown
	end

	local function paintNotch()
		Tint(notchMark, "Color", notchHeld and "Accent" or notchOver and "Text" or "DimText")
	end

	notchHit:OnHover(function()
		notchOver = true
		paintNotch()
	end, function()
		notchOver = false
		paintNotch()
	end)
	Tip(items.Notch, "Drag to resize", notchHit)
	Hold(notchHit, function()
		HideTip()

		if notchTwice() then
			Remember("Window", nil)
			window:Settle()

			return true
		end

		Evenesce:CloseAllPopups()
		notchHeld = true
		notchFrom = MousePoint()
		notchSize = Vector2.new(window.Width, window.Height)
		paintNotch()
	end, function()
		local scale = Evenesce:GetScreenScale()
		local moved = (MousePoint() - notchFrom) / scale
		local corner = items.Rig.Instance.AbsolutePosition + Vector2.new(0, InsetY)
		local most = (Evenesce.Holder.Instance.AbsoluteSize - corner) / scale - Vector2.new(8, 8)

		window:Resize(limit(math.min(notchSize.X + moved.X, most.X), math.min(notchSize.Y + moved.Y, most.Y), 16))
	end, function()
		notchHeld = false
		paintNotch()
		Remember("Window", {
			Width = window.Width,
			Height = window.Height
		})
	end)
	table.insert(Evenesce.Windows, window)

	local function paintSubs(instant)
		local tab = window.SelectedTab

		if not tab then
			return
		end

		local at

		for index, sub in tab.SubSections do
			if sub == window.CurrentSub then
				at = index
			end
		end

		for index, sub in tab.SubSections do
			if sub.Link then
				sub.Link:Light(index == at, instant)
			end
		end

		local link = at and tab.SubSections[at].Link
		local line = items.SubLine.Instance

		line.Visible = link ~= nil and #tab.SubSections > 1

		if link and #tab.SubSections > 1 then
			local scale = Evenesce:GetScreenScale()
			local goal = {
				Position = UDim2.new(0, (link.Instance.AbsolutePosition.X - items.SubRow.Instance.AbsolutePosition.X) / scale, 1, -1),
				Size = UDim2.fromOffset(link.Instance.AbsoluteSize.X / scale, 2)
			}

			Evenesce:Tween(goal, instant and INSTANT or SLIDE, line)

			local bar = items.SubBar.Instance
			local from = link.Instance.AbsolutePosition.X - items.SubRow.Instance.AbsolutePosition.X
			local to = from + link.Instance.AbsoluteSize.X
			local edge = 36 * scale

			if from < bar.CanvasPosition.X + edge then
				bar.CanvasPosition = Vector2.new(math.max(0, from - edge), 0)
			elseif to > bar.CanvasPosition.X + bar.AbsoluteWindowSize.X - edge then
				bar.CanvasPosition = Vector2.new(math.max(0, math.min(to + edge, bar.AbsoluteCanvasSize.X) - bar.AbsoluteWindowSize.X), 0)
			end
		end
	end
	local function buildSubs()
		for _, child in items.SubRow.Instance:GetChildren() do
			if child:IsA("GuiObject") then
				child:Destroy()
			end
		end

		local tab = window.SelectedTab

		if not tab then
			return
		end

		for index, sub in tab.SubSections do
			local single = #tab.SubSections == 1
			local link = TextLink({
				Parent = items.SubRow.Instance,
				Text = single and sub.Name == "Main" and tab.Name or sub.Name,
				TextSize = 16,
				Strong = single,
				Size = nil,
				Order = index,
				Z = 5
			})

			link.Instance.Size = UDim2.fromOffset(0, 34)
			sub.Link = link
			link:Connect("MouseButton1Down", function()
				tab:ShowSub(sub)
			end)
		end

		items.SubBar.Instance.CanvasPosition = Vector2.zero
		task.defer(paintSubs, true)
	end

	window.UpdateHeader = function(_, animate)
		paintSubs(not animate)
	end
	window.PaintTabs = function(_, instant)
		local at

		for index, tab in window.Tabs do
			if tab == window.SelectedTab then
				at = index
			end
		end

		for index, tab in window.Tabs do
			tab.Distance = at and math.abs(index - at) or 1
			tab:Paint(instant)
		end

		items.SettingsButton:Light(window.SelectedTab ~= nil and window.SelectedTab == window.SettingsTab, instant)
	end
	window.SyncOutside = function()
		if not Touch then
			return
		end

		items.Opener.Instance.Visible = not window.IsOpen

		if Evenesce.WatermarkBar then
			Evenesce.WatermarkBar.Instance.Visible = not window.IsOpen and not Evenesce.WatermarkHidden
		end
	end
	window.SetOpen = function(_, open)
		if window.IsOpen == open then
			return
		end

		window.IsOpen = open

		HideTip()

		if not open then
			Evenesce:CloseAllPopups()
		end

		items.MainFrame:FadeDescendants(open)
		window:SyncOutside()

		if Evenesce.KeybindListObj and not Evenesce.KeybindPinned then
			Evenesce.KeybindListObj:ApplyState()
		end

		if window.GlobalChatObj and window.GlobalChatObj.SyncWindowState then
			window.GlobalChatObj:SyncWindowState()
		end
	end
	Evenesce:Connect(UserInput.InputBegan, function(input, processed)
		if Evenesce.ListeningMenuKey or Evenesce.MenuKeybindCooldown and os.clock() - Evenesce.MenuKeybindCooldown < 0.15 then
			return
		end

		if processed or UserInput:GetFocusedTextBox() then
			return
		end

		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Evenesce.MenuKeybind then
			window:SetOpen(not window.IsOpen)
		end
	end)

	if Touch then
		local opener = Evenesce:Create("TextButton", {
			Parent = Evenesce.Holder.Instance,
			FontFace = Evenesce.StrongFont,
			Text = window.Name,
			TextSize = 16,
			AutoButtonColor = false,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 10),
			Size = UDim2.fromOffset(0, 40),
			AutomaticSize = Enum.AutomaticSize.X,
			Visible = false,
			ZIndex = 95,
			BorderSizePixel = 0
		}):AddToTheme({
			BackgroundColor3 = "Background",
			TextColor3 = "Text"
		})

		items.Opener = opener
		Corner(opener, 6)
		Stroke(opener, "Line")
		Evenesce:Create("UIPadding", {
			Parent = opener.Instance,
			PaddingLeft = UDim.new(0, 16),
			PaddingRight = UDim.new(0, 16)
		})
		opener:Connect("MouseButton1Click", function()
			window:SetOpen(not window.IsOpen)
		end)
		Evenesce:MakeDraggable(opener.Instance)
	end

	local RESULT = 340
	local resultFrame = Panel(RESULT, 45, 60)
	local resultScroll = Scroll({
		Parent = resultFrame.Instance,
		AutoCanvas = true,
		Bar = 2,
		Pos = UDim2.fromOffset(0, 6),
		Size = UDim2.new(1, -2, 1, -12),
		Z = 61
	})

	Evenesce:Create("UIListLayout", {
		Parent = resultScroll.Instance,
		SortOrder = Enum.SortOrder.LayoutOrder
	})

	local resultPopup = Popup(resultFrame, 60, function(gap)
		return Below(function()
			return items.Tools.Instance
		end, gap - 2, true, RESULT)
	end, function()
		return items.SearchBar.Instance
	end)
	local resultRows = {}
	local firstResult

	local function goTo(entry)
		entry.SubSection.Tab:Select()
		entry.SubSection.Tab:ShowSub(entry.SubSection)
		resultPopup:SetOpen(false)
		items.SearchInput.Instance.Text = ""
	end
	local function buildResult(entry, order)
		local ref = entry.Ref
		local narrow = entry.Kind == "Toggle" or entry.Kind == "Button" or entry.Kind == "Colorpicker"
		local reach = narrow and 84 or 146
		local row = Box({
			Parent = resultScroll.Instance,
			Transparency = 1,
			Size = UDim2.new(1, 0, 0, 40),
			Order = order,
			Z = 62
		})
		local name = Label({
			Parent = row.Instance,
			Text = entry.Name,
			TextSize = 14,
			Pos = UDim2.fromOffset(14, 3),
			Size = UDim2.new(1, -reach - 14, 0, 18),
			Truncate = true,
			Z = 63
		})
		local where = entry.SubSection.Tab.Name .. ", " .. entry.SectionName
		local place = Label({
			Parent = row.Instance,
			Text = where,
			TextSize = 12,
			Pos = UDim2.fromOffset(14, 20),
			Size = UDim2.new(1, -reach - 30, 0, 16),
			Color = "DimText",
			Truncate = true,
			Z = 63
		})
		local arrow = Icon({
			Parent = row.Instance,
			Icon = "chevron-right",
			Anchor = Vector2.new(0, 0.5),
			Pos = UDim2.fromOffset(14 + math.min(RunWidth(where, 12), RESULT - reach - 30), 29),
			Size = UDim2.fromOffset(12, 12),
			Color = "DimText",
			Z = 63
		})
		local open = Hit(row.Instance, 64, UDim2.new(), UDim2.new(1, -reach, 1, 0))

		local function control(width, callback)
			local hit = Hit(row.Instance, 66, UDim2.new(1, -width, 0, 0), UDim2.new(0, width, 1, 0))

			hit:Connect("MouseButton1Down", callback)

			return hit
		end

		NameTip(name, open)
		open:OnHover(function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, place.Instance)
			Evenesce:Tween({ ImageColor3 = Evenesce.Theme.Text }, nil, arrow.Instance)
		end, function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.DimText }, nil, place.Instance)
			Evenesce:Tween({ ImageColor3 = Evenesce.Theme.DimText }, nil, arrow.Instance)
		end)
		open:Connect("MouseButton1Down", function()
			goTo(entry)
		end)

		if entry.Kind == "Toggle" then
			local switch = Switch(row.Instance, UDim2.new(1, -42, 0, 12), 63)

			switch:SetVisual(ref.Value, true)
			control(56, function()
				ref:Set(not ref.Value)
				switch:SetVisual(ref.Value)
			end)
		elseif entry.Kind == "Slider" or entry.Kind == "RangeSlider" then
			local ranged = entry.Kind == "RangeSlider"
			local amount = Digits({
				Parent = row.Instance,
				TextSize = 13,
				Anchor = Vector2.new(1, 0),
				Pos = UDim2.new(1, -14, 0, 4),
				Height = 16,
				Z = 63
			})
			local rail, fill, makeHandle = Track(row.Instance, UDim2.new(1, -134, 0, 27), UDim2.fromOffset(120, 4), 63)
			local low, high = makeHandle(), makeHandle()
			local side = "Max"
			local span = math.max(ref.MaxValue - ref.MinValue, 0.0001)
			local suffix = ref.Suffix or ""

			low.Instance.Visible = ranged

			local function paint()
				local a = ranged and (ref.Min - ref.MinValue) / span or 0
				local b = ((ranged and ref.Max or ref.Value) - ref.MinValue) / span
				local position, size = Span(a, b, 120)

				fill.Instance.Position = position
				fill.Instance.Size = size
				low.Instance.Position = Spot(a, 120)
				high.Instance.Position = Spot(b, 120)
				amount:Set(ranged and ref.Min .. suffix .. " to " .. ref.Max .. suffix or ref.Value .. suffix)
			end

			paint()
			Hold(Hit(row.Instance, 70, UDim2.new(1, -138, 0, 18), UDim2.fromOffset(128, 20)), function()
				if ranged then
					local at = Along(rail.Instance)

					side = math.abs(at - (ref.Min - ref.MinValue) / span) < math.abs(at - (ref.Max - ref.MinValue) / span) and "Min" or "Max"
				end
			end, function()
				if not rail.Instance.Parent then
					return
				end

				local number = ref.MinValue + span * Along(rail.Instance)

				if not ranged then
					ref:Set(number)
				elseif side == "Min" then
					ref:Set(math.min(number, ref.Max), ref.Max, false, "Min")
				else
					ref:Set(ref.Min, math.max(number, ref.Min), false, "Max")
				end

				paint()
			end)
		elseif entry.Kind == "Textbox" then
			local field = Box({
				Parent = row.Instance,
				Pos = UDim2.new(1, -134, 0, 7),
				Size = UDim2.fromOffset(120, 26),
				Color = "Element",
				Round = 5,
				Z = 66
			})
			local box = Input({
				Parent = field.Instance,
				Text = tostring(ref.Values[1] or ""),
				TextSize = 13,
				Pos = UDim2.fromOffset(9, 0),
				Size = UDim2.new(1, -18, 1, 0),
				Grab = true,
				Z = 67
			})

			Evenesce:Connect(box.Instance.FocusLost, function()
				ref:Set(1, box.Instance.Text)
				ref:Report()
			end)
		elseif entry.Kind == "Button" then
			local face = Box({
				Parent = row.Instance,
				Pos = UDim2.new(1, -74, 0, 7),
				Size = UDim2.fromOffset(60, 26),
				Color = "Element",
				Round = 5,
				Z = 63
			})

			Label({
				Parent = face.Instance,
				Text = "Run",
				TextSize = 13,
				Pos = UDim2.fromOffset(0, -1),
				Size = UDim2.fromScale(1, 1),
				Align = Enum.TextXAlignment.Center,
				Z = 64
			})
			HoverFill(face, control(84, function()
				Flash(face.Instance)
				ref:Press()
			end))
		elseif entry.Kind == "Dropdown" then
			local field = Box({
				Parent = row.Instance,
				Pos = UDim2.new(1, -134, 0, 7),
				Size = UDim2.fromOffset(120, 26),
				Color = "Element",
				Round = 5,
				Z = 63
			})
			local mini = Label({
				Parent = field.Instance,
				Text = Summary(ref.Names, 90, 13),
				TextSize = 13,
				Pos = UDim2.fromOffset(9, 0),
				Size = UDim2.new(1, -30, 1, 0),
				Truncate = true,
				Z = 64
			})

			Icon({
				Parent = field.Instance,
				Icon = "chevron-down",
				Anchor = Vector2.new(1, 0.5),
				Pos = UDim2.new(1, -6, 0.5, 0),
				Size = UDim2.fromOffset(14, 14),
				Color = "DimText",
				Z = 64
			})
			ref.SearchMini = mini.Instance
			HoverFill(field, control(140, function()
				ref.Popup.Host = resultPopup
				ref.Popup.AnchorOverride = field.Instance
				ref.Popup:SetOpen(not ref.Popup.IsOpen)
			end))
		elseif entry.Kind == "Colorpicker" then
			local swatch = Swatch(row.Instance, UDim2.new(1, -56, 0, 12), 63)

			Icon({
				Parent = row.Instance,
				Icon = "chevron-right",
				Anchor = Vector2.new(1, 0.5),
				Pos = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.fromOffset(14, 14),
				Color = "DimText",
				Z = 63
			})
			swatch:SetColor(ref.Value, ref.Alpha)
			ref.SearchSwatch = swatch
			control(84, function()
				ref.Popup.Host = resultPopup
				ref.Popup.AnchorOverride = row.Instance
				ref.Popup:SetOpen(not ref.Popup.IsOpen)
			end)
		end

		table.insert(resultRows, row)
	end
	local function runSearch(text)
		for _, row in resultRows do
			row.Instance:Destroy()
		end

		resultRows = {}

		local found, later = {}, {}

		for _, entry in Evenesce.SearchIndex do
			if string.find(string.lower(entry.Name), text, 1, true) then
				table.insert(entry.SubSection.Tab.Hidden and later or found, entry)
			end
		end

		for _, entry in Evenesce.SearchIndex do
			if entry.SectionName and not string.find(string.lower(entry.Name), text, 1, true) and string.find(string.lower(entry.SectionName), text, 1, true) then
				table.insert(entry.SubSection.Tab.Hidden and later or found, entry)
			end
		end

		table.move(later, 1, #later, #found + 1, found)

		local count = #found

		firstResult = found[1]

		for order = 1, math.min(count, 40) do
			buildResult(found[order], order)
		end

		if count == 0 then
			table.insert(resultRows, Label({
				Parent = resultScroll.Instance,
				Text = "Nothing called that",
				TextSize = 14,
				Size = UDim2.new(1, 0, 0, 40),
				Align = Enum.TextXAlignment.Center,
				Color = "DimText",
				Z = 62
			}))
		end

		resultFrame.Instance.Size = UDim2.fromOffset(RESULT, math.clamp(count, 1, 7) * 40 + 12)
	end

	Evenesce:Connect(items.SearchInput.Instance:GetPropertyChangedSignal("Text"), function()
		local text = string.lower(items.SearchInput.Instance.Text)

		if text == "" then
			resultPopup:SetOpen(false)

			return
		end

		runSearch(text)
		resultPopup:SetOpen(true)
	end)
	Evenesce:Connect(items.SearchInput.Instance.FocusLost, function(enter)
		if enter and items.SearchInput.Instance.Text ~= "" and firstResult then
			goTo(firstResult)
		end
	end)

	local CONFIG = 270
	local configFrame = Panel(CONFIG, 153, 45)
	local configPopup = Popup(configFrame, 45, function(gap)
		return Below(function()
			return items.ConfigsButton.Instance
		end, gap + 2, true, CONFIG)
	end, function()
		return items.ConfigsButton.Instance
	end)
	local configRows = {}
	local nameBox = Box({
		Parent = configFrame.Instance,
		Pos = UDim2.fromOffset(12, 12),
		Size = UDim2.new(1, -82, 0, 28),
		Color = "Element",
		Round = 5,
		Z = 46
	})
	local nameInput = Input({
		Parent = nameBox.Instance,
		Placeholder = "Config name",
		TextSize = 14,
		Pos = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -20, 1, 0),
		Grab = true,
		Z = 47
	})
	local saveFace = Box({
		Parent = configFrame.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, -12, 0, 12),
		Size = UDim2.fromOffset(52, 28),
		Color = "Accent",
		Round = 5,
		Z = 46
	})

	Label({
		Parent = saveFace.Instance,
		Text = "Save",
		TextSize = 14,
		Strong = true,
		Pos = UDim2.fromOffset(0, -1),
		Size = UDim2.fromScale(1, 1),
		Align = Enum.TextXAlignment.Center,
		Color = "CheckColor",
		Z = 47
	})

	local saveHit = Hit(saveFace.Instance, 48)
	local configScroll = Scroll({
		Parent = configFrame.Instance,
		AutoCanvas = true,
		Bar = 2,
		Pos = UDim2.fromOffset(1, 48),
		Size = UDim2.new(1, -2, 1, -54),
		Z = 46
	})
	local configEmpty = Label({
		Parent = configFrame.Instance,
		Text = "No configs yet. Name one and press Save.",
		TextSize = 13,
		Wrapped = true,
		Pos = UDim2.fromOffset(14, 46),
		Size = UDim2.new(1, -28, 0, 40),
		Color = "DimText",
		Visible = false,
		Z = 46
	})

	Evenesce:Create("UIListLayout", {
		Parent = configScroll.Instance,
		SortOrder = Enum.SortOrder.LayoutOrder
	})

	local MONTHS = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }

	local function configPath(name)
		return Evenesce.ConfigFolder .. "/" .. name .. ".json"
	end
	local function tell(text)
		Evenesce:Notification({
			Name = "Configs",
			Description = text,
			Duration = 3
		})
	end
	local function paintConfigs()
		for _, row in configRows do
			Tint(row.Label, "TextColor3", row.Name == Evenesce.SelectedConfig and "Text" or "DimText")
			Evenesce:StampResting(row.Tick.Instance, "ImageTransparency", row.Name == Evenesce.SelectedConfig and 0 or 1)
			row.Tick.Instance.ImageTransparency = row.Name == Evenesce.SelectedConfig and 0 or 1
		end
	end
	local function filterConfigs()
		local text = string.lower(nameInput.Instance.Text)

		for _, row in configRows do
			row.Row.Instance.Visible = #configRows <= 6 or text == "" or string.find(string.lower(row.Name), text, 1, true) ~= nil
		end
	end

	Evenesce:Connect(nameInput.Instance:GetPropertyChangedSignal("Text"), filterConfigs)

	local menuFor
	local refreshConfigs
	local function loadConfig(name)
		local path = configPath(name)

		if not isfile(path) then
			return
		end

		Evenesce.SelectedConfig = name
		paintConfigs()
		Evenesce:LoadConfig(readfile(path))
		tell("Loaded " .. name)
	end
	local function saveConfig(name)
		local path = configPath(name)
		local created

		pcall(function()
			if isfile(path) then
				created = HttpService:JSONDecode(readfile(path)).__created
			end
		end)
		writefile(path, Evenesce:GetConfig(created))
		Evenesce.SelectedConfig = name
		refreshConfigs()
	end
	local configMenu = MenuPopup({
		{
			Text = "Load",
			Callback = function()
				if menuFor then
					loadConfig(menuFor)
				end
			end
		},
		{
			Text = "Save over it",
			Callback = function()
				if menuFor then
					saveConfig(menuFor)
					tell("Saved over " .. menuFor)
				end
			end
		},
		{
			Text = "Delete",
			Red = true,
			Callback = function()
				if not menuFor then
					return
				end

				local path = configPath(menuFor)

				if isfile(path) then
					delfile(path)
				end

				if Evenesce.SelectedConfig == menuFor then
					Evenesce.SelectedConfig = nil
				end

				tell("Deleted " .. menuFor)
				refreshConfigs()
			end
		}
	}, 55)

	configMenu.Host = configPopup

	local function addConfig(name, order, made)
		local row = Box({
			Parent = configScroll.Instance,
			Transparency = 1,
			Size = UDim2.new(1, 0, 0, 30),
			Color = "Selected",
			Order = order,
			Z = 47
		})
		local tick = Icon({
			Parent = row.Instance,
			Icon = "check",
			Anchor = Vector2.new(0, 0.5),
			Pos = UDim2.new(0, 12, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			Color = "Accent",
			Transparency = 1,
			Z = 48
		})
		local label = Label({
			Parent = row.Instance,
			Text = name,
			TextSize = 14,
			Pos = UDim2.fromOffset(34, 0),
			Size = UDim2.new(1, made and -144 or -72, 1, 0),
			Color = "DimText",
			Truncate = true,
			Z = 48
		})

		if made then
			Label({
				Parent = row.Instance,
				Text = made,
				TextSize = 12,
				Anchor = Vector2.new(1, 0),
				Pos = UDim2.new(1, -38, 0, 0),
				Size = UDim2.new(0, 70, 1, 0),
				Align = Enum.TextXAlignment.Right,
				Color = "DimText",
				Z = 48
			})
		end

		local hit = Hit(row.Instance, 49)
		local more = IconButton({
			Parent = row.Instance,
			Icon = "ellipsis",
			Anchor = Vector2.new(1, 0.5),
			Pos = UDim2.new(1, -14, 0.5, 0),
			Size = UDim2.fromOffset(16, 16),
			Z = 51
		})

		Evenesce:StampResting(row.Instance, "BackgroundTransparency", 1)
		hit:OnHover(function()
			Evenesce:StampResting(row.Instance, "BackgroundTransparency", 0.35)
			Evenesce:Tween({ BackgroundTransparency = 0.35 }, TweenInfo.new(0.08), row.Instance)
		end, function()
			Evenesce:StampResting(row.Instance, "BackgroundTransparency", 1)
			Evenesce:Tween({ BackgroundTransparency = 1 }, nil, row.Instance)
		end)
		NameTip(label, hit)
		hit:Connect("MouseButton1Down", function()
			loadConfig(name)
		end)
		more:Connect("MouseButton1Down", function()
			menuFor = name
			configMenu.Anchor = more.Instance
			configMenu:SetOpen(true)
		end)
		table.insert(configRows, {
			Name = name,
			Row = row,
			Label = label,
			Tick = tick
		})
	end

	refreshConfigs = function()
		for _, row in configRows do
			row.Row.Instance:Destroy()
		end

		configRows = {}

		local names = {}

		if listfiles then
			for _, path in listfiles(Evenesce.ConfigFolder) do
				local name = string.match(path, "([^/\\]+)%.json$")

				if name then
					table.insert(names, name)
				end
			end
		end

		table.sort(names, function(a, b)
			return string.lower(a) < string.lower(b)
		end)

		for order, name in names do
			local made

			pcall(function()
				local day, month, year = string.match(HttpService:JSONDecode(readfile(configPath(name))).__created, "(%d+)%.(%d+)%.(%d+)")

				made = tonumber(day) .. " " .. MONTHS[tonumber(month)] .. " " .. year
			end)
			addConfig(name, order, made)
		end

		configEmpty.Instance.Visible = #names == 0
		paintConfigs()
		filterConfigs()
		configFrame.Instance.Size = UDim2.fromOffset(CONFIG, 54 + (#names == 0 and 40 or math.min(#names, 7) * 30))
	end

	local function saveTyped()
		local name = string.gsub(nameInput.Instance.Text, "[^%w _%-]", "")

		if name == "" then
			name = Evenesce.SelectedConfig or ""
		end

		if name == "" then
			tell("Type a name for it first")

			return
		end

		local known = isfile(configPath(name))

		Flash(saveFace.Instance)
		saveConfig(name)
		nameInput.Instance.Text = ""
		tell((known and "Saved over " or "Saved ") .. name)
	end

	saveHit:Connect("MouseButton1Down", saveTyped)
	Evenesce:Connect(nameInput.Instance.FocusLost, function(enter)
		if enter then
			saveTyped()
		end
	end)
	configPopup.OnState = function(open)
		items.ConfigsButton:Light(open)
		items.ConfigsButton:Flip(open)
	end
	items.ConfigsHit:Connect("MouseButton1Down", function()
		if not configPopup.IsOpen then
			refreshConfigs()
		end

		configPopup:SetOpen(not configPopup.IsOpen)
	end)

	do
		local env = getgenv and getgenv() or {}
		local override = type(rawget(env, "GlobalChatConfig")) == "table" and rawget(env, "GlobalChatConfig") or {}
		local base = Evenesce.GlobalChatConfig or {}

		if override.Enabled ~= nil then
			Evenesce.GlobalChatEnabled = override.Enabled == true
		elseif base.Enabled ~= nil then
			Evenesce.GlobalChatEnabled = base.Enabled == true
		else
			Evenesce.GlobalChatEnabled = true
		end
	end

	local chatSwitch = {
		SetVisual = function(_, on, instant)
			if window.ChatRow then
				window.ChatRow:Show(on, instant)
			end
		end
	}

	window.GlobalChat = function(selfWin, Params)
		if window.GlobalChatObj then
			if type(Params) == "table" and (Params.Url or Params.ApiKey) then
				window.GlobalChatObj:Configure(Params.Url or "", Params.ApiKey or "")
			end
			if type(Params) == "table" and Params.Visible ~= nil then
				Evenesce.GlobalChatEnabled = Params.Visible == true
				chatSwitch:SetVisual(Evenesce.GlobalChatEnabled, true)
				window.GlobalChatObj:SetVisibility(Evenesce.GlobalChatEnabled)
			end
			return window.GlobalChatObj
		end

		Params = Params or {}
		local envTbl = (typeof(getgenv) == "function" and getgenv()) or {}
		local gOv = type(rawget(envTbl, "GlobalChatConfig")) == "table" and rawget(envTbl, "GlobalChatConfig") or {}
		local bCfg = Evenesce.GlobalChatConfig or {}

		local _Url = tostring(Params.Url or Params.url or gOv.Url or bCfg.Url or "")
		local _ApiKey = tostring(Params.ApiKey or Params.apiKey or gOv.ApiKey or bCfg.ApiKey or "")

		local RawDiscordId = tostring(
			Params.DiscordId or Params.discordId
			or gOv.DiscordId or gOv.discordId
			or rawget(envTbl, "LRM_LinkedDiscordID")
			or ""
		)
		RawDiscordId = string.gsub(RawDiscordId, "%s+", "")
		if not string.match(RawDiscordId, "^%d+$") or #RawDiscordId < 17 then
			RawDiscordId = ""
		end

		local Chat = {
			Name = Params.Name or Params.name or "Global Chat",
			PollInterval = Params.PollInterval or gOv.PollInterval or bCfg.PollInterval or 2.5,
			MaxMessages = Params.MaxMessages or gOv.MaxMessages or bCfg.MaxMessages or 80,
			AutoConnect = Params.AutoConnect ~= nil and Params.AutoConnect or (gOv.AutoConnect ~= nil and gOv.AutoConnect or (bCfg.AutoConnect ~= false)),
			Visible = Params.Visible ~= nil and (Params.Visible == true) or Evenesce.GlobalChatEnabled,
			Connected = false,
			Mode = "OFFLINE",
			OnlineCount = 0,
			LastMessageId = 0,
			LastSendTime = 0,
			Disposed = false,
			Socket = nil,
			IsOwner = Params.IsOwner == true,
			DiscordId = RawDiscordId,
			SelfProfile = nil,
			SeenIds = {},
			RenderedRows = {},
			LastRenderedMeta = nil,
			Items = {},
		}
		Evenesce.GlobalChatEnabled = Chat.Visible
		chatSwitch:SetVisual(Chat.Visible, true)

		local DEFAULT_AVATAR = "rbxassetid://128193498106197"
		local LocalUserId = (LocalPlayer and LocalPlayer.UserId) or 0
		local ClientId = (RawDiscordId ~= "" and ("dc-" .. RawDiscordId))
			or (LocalUserId > 0 and ("rbx-" .. tostring(LocalUserId)))
			or ("rbx-anon-" .. tostring(math.random(100000, 999999)))

		local EmojiCatalog = {
			{ code = "1f602", char = "😂", name = "joy" },
			{ code = "1f923", char = "🤣", name = "rofl" },
			{ code = "1f480", char = "💀", name = "skull" },
			{ code = "1f62d", char = "😭", name = "sob" },
			{ code = "1f525", char = "🔥", name = "fire" },
			{ code = "1f4af", char = "💯", name = "100" },
			{ code = "2764",  char = "❤️", name = "heart" },
			{ code = "1f494", char = "💔", name = "broken_heart" },
			{ code = "1f440", char = "👀", name = "eyes" },
			{ code = "1f64f", char = "🙏", name = "pray" },
			{ code = "1f60e", char = "😎", name = "sunglasses" },
			{ code = "1f60f", char = "😏", name = "smirk" },
			{ code = "1f608", char = "😈", name = "smiling_imp" },
			{ code = "1f921", char = "🤡", name = "clown" },
			{ code = "1f5ff", char = "🗿", name = "moyai" },
			{ code = "1fae1", char = "🫡", name = "salute" },
			{ code = "1f92b", char = "🤫", name = "shush" },
			{ code = "1f914", char = "🤔", name = "thinking" },
			{ code = "1f976", char = "🥶", name = "cold" },
			{ code = "1f975", char = "🥵", name = "hot" },
			{ code = "1f621", char = "😡", name = "angry" },
			{ code = "1f97a", char = "🥺", name = "pleading" },
			{ code = "1f605", char = "😅", name = "sweat_smile" },
			{ code = "1f609", char = "😉", name = "wink" },
			{ code = "1f44d", char = "👍", name = "thumbsup" },
			{ code = "1f44e", char = "👎", name = "thumbsdown" },
			{ code = "1f44f", char = "👏", name = "clap" },
			{ code = "1f44b", char = "👋", name = "wave" },
			{ code = "1f44c", char = "👌", name = "ok_hand" },
			{ code = "1f4aa", char = "💪", name = "muscle" },
			{ code = "1f451", char = "👑", name = "crown" },
			{ code = "1f4b8", char = "💸", name = "money" },
			{ code = "1f410", char = "🐐", name = "goat" },
			{ code = "1f9e2", char = "🧢", name = "cap" },
			{ code = "26a1",  char = "⚡", name = "zap" },
			{ code = "2728",  char = "✨", name = "sparkles" },
			{ code = "1f680", char = "🚀", name = "rocket" },
			{ code = "1f3c6", char = "🏆", name = "trophy" },
			{ code = "2705",  char = "✅", name = "check" },
			{ code = "274c",  char = "❌", name = "x" },
		}

		local EmojiMap = {
			[":+1:"] = "👍", [":-1:"] = "👎", [":devil:"] = "😈", [":ok:"] = "👌",
			[":gg:"] = "🏆", [":cry:"] = "😢", [":star:"] = "⭐", [":warning:"] = "⚠️",
			[":angel:"] = "😇", [":peace:"] = "✌️", [":laughing:"] = "😆", [":wink2:"] = "😜",
		}
		for _, e in ipairs(EmojiCatalog) do
			EmojiMap[":" .. e.name .. ":"] = e.char
		end

		local function ReplaceEmojis(str)
			if type(str) ~= "string" or not string.find(str, ":", 1, true) then return str end
			return (string.gsub(str, ":[%w_%+%-]+:", function(tok)
				return EmojiMap[string.lower(tok)] or tok
			end))
		end

		local function ParseJumboEmojis(str)
			if type(str) ~= "string" then return nil end
			local trimmed = string.gsub(str, "%s+", "")
			if trimmed == "" or #trimmed > 24 then return nil end
			local found, pos, len = {}, 1, #trimmed
			while pos <= len do
				local matched = nil
				for _, entry in ipairs(EmojiCatalog) do
					local ec = entry.char
					if string.sub(trimmed, pos, pos + #ec - 1) == ec then
						matched = entry
						pos += #ec
						break
					end
					local stripped = string.gsub(ec, "\239\184\143", "")
					if stripped ~= ec and stripped ~= "" and string.sub(trimmed, pos, pos + #stripped - 1) == stripped then
						matched = entry
						pos += #stripped
						break
					end
				end
				if not matched then return nil end
				found[#found + 1] = matched
				if #found > 3 then return nil end
			end
			return #found > 0 and found or nil
		end

		local function ParseHexColor(hex, fallback)
			if type(hex) ~= "string" or #hex < 6 then return fallback end
			local clean = string.gsub(hex, "^#", "")
			if #clean ~= 6 then return fallback end
			local r = tonumber(string.sub(clean, 1, 2), 16)
			local g = tonumber(string.sub(clean, 3, 4), 16)
			local b = tonumber(string.sub(clean, 5, 6), 16)
			if not r or not g or not b then return fallback end
			return Color3.fromRGB(r, g, b)
		end

		local function GetIdentity()
			if typeof(getgenv) == "function" and getgenv().StreamerModeEnabled then
				return "Streamer", "Streamer"
			end
			local u = (LocalPlayer and LocalPlayer.Name) or "Player"
			local d = (LocalPlayer and LocalPlayer.DisplayName) or u
			return u, d
		end

		local function NormalizeBaseUrl(raw)
			if type(raw) ~= "string" then return "" end
			raw = string.gsub(raw, "^%s+", "")
			raw = string.gsub(raw, "%s+$", "")
			raw = string.gsub(raw, "/+$", "")
			return raw
		end

		local function ToWebSocketUrl(httpUrl)
			if string.sub(httpUrl, 1, 8) == "https://" then
				return "wss://" .. string.sub(httpUrl, 9)
			elseif string.sub(httpUrl, 1, 7) == "http://" then
				return "ws://" .. string.sub(httpUrl, 8)
			end
			return httpUrl
		end

		local function GetRequestFn()
			return (typeof(request) == "function" and request)
				or (typeof(http_request) == "function" and http_request)
				or (syn and typeof(syn.request) == "function" and syn.request)
				or (http and typeof(http.request) == "function" and http.request)
				or nil
		end

		local function GetWebSocketConnect()
			if WebSocket and typeof(WebSocket.connect) == "function" then return WebSocket.connect
			elseif websocket and typeof(websocket.connect) == "function" then return websocket.connect
			elseif syn and syn.websocket and typeof(syn.websocket.connect) == "function" then return syn.websocket.connect
			elseif fluxus and fluxus.websocket and typeof(fluxus.websocket.connect) == "function" then return fluxus.websocket.connect end
			return nil
		end

		local function GetCustomAssetFn()
			return (typeof(getcustomasset) == "function" and getcustomasset)
				or (typeof(getsynasset) == "function" and getsynasset)
				or nil
		end

		local AvatarAssetCache, AvatarWaiters = {}, {}
		local EmojiAssetCache, EmojiWaiters, EmojiQueue = {}, {}, {}
		local ActiveEmojiWorkers = 0
		local AvatarDir = Evenesce.AssetsFolder .. "/ChatAvatars"
		local EmojiDir = Evenesce.AssetsFolder .. "/ChatEmojis"
		local DirReady = false

		local function EnsureChatDirs()
			if DirReady then return true end
			if typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" then return false end
			pcall(function()
				if not isfolder(Evenesce.Directory) then makefolder(Evenesce.Directory) end
				if not isfolder(Evenesce.AssetsFolder) then makefolder(Evenesce.AssetsFolder) end
				if not isfolder(AvatarDir) then makefolder(AvatarDir) end
				if not isfolder(EmojiDir) then makefolder(EmojiDir) end
				DirReady = true
			end)
			return DirReady
		end

		local function PumpEmojiQueue()
			while ActiveEmojiWorkers < 5 and #EmojiQueue > 0 do
				local code = table.remove(EmojiQueue, 1)
				ActiveEmojiWorkers += 1
				task.spawn(function()
					local resolved = nil
					local customAsset = GetCustomAssetFn()
					if customAsset and typeof(writefile) == "function" and EnsureChatDirs() then
						local fPath = EmojiDir .. "/" .. code .. ".png"
						local hasFile = typeof(isfile) == "function" and pcall(isfile, fPath) and isfile(fPath)
						if not hasFile then
							local url = "https://cdn.jsdelivr.net/gh/jdecked/twemoji@latest/assets/72x72/" .. code .. ".png"
							local bytes = nil
							local req = GetRequestFn()
							if req then
								local ok, res = pcall(req, { Url = url, Method = "GET" })
								if ok and type(res) == "table" and tonumber(res.StatusCode) == 200 and type(res.Body) == "string" and #res.Body > 64 then
									bytes = res.Body
								end
							else
								local ok, body = pcall(game.HttpGet, game, url)
								if ok and type(body) == "string" and #body > 64 then bytes = body end
							end
							if bytes and pcall(writefile, fPath, bytes) then hasFile = true end
						end
						if hasFile then
							local okA, assetId = pcall(customAsset, fPath)
							if okA and type(assetId) == "string" and #assetId > 0 then resolved = assetId end
						end
					end
					EmojiAssetCache[code] = resolved or "FAIL"
					local targets = EmojiWaiters[code]
					EmojiWaiters[code] = nil
					if resolved and targets then
						for _, pair in ipairs(targets) do
							if pair[1] and pair[1].Parent then
								pair[1].Image = resolved
								pair[1].Visible = true
							end
							if pair[2] and pair[2].Parent then
								pair[2].Visible = false
							end
						end
					end
					ActiveEmojiWorkers -= 1
					PumpEmojiQueue()
				end)
			end
		end

		local function ApplyTwemojiAsync(imgInst, fbInst, code)
			if not imgInst or type(code) ~= "string" or code == "" then return end
			local cached = EmojiAssetCache[code]
			if cached then
				if cached ~= "FAIL" then
					imgInst.Image = cached
					imgInst.Visible = true
					if fbInst then fbInst.Visible = false end
				end
				return
			end
			if EmojiWaiters[code] then
				table.insert(EmojiWaiters[code], { imgInst, fbInst })
				return
			end
			EmojiWaiters[code] = { { imgInst, fbInst } }
			table.insert(EmojiQueue, code)
			PumpEmojiQueue()
		end

		local function FallbackAvatarFor(userId)
			local uid = tonumber(userId) or 0
			if uid > 0 then
				return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", uid)
			end
			return DEFAULT_AVATAR
		end

		local function ApplyAvatarAsync(imgInst, avatarUrl, userId)
			if not imgInst then return end
			imgInst.Image = FallbackAvatarFor(userId)
			if type(avatarUrl) ~= "string" or not string.match(avatarUrl, "^https?://") then return end
			local cached = AvatarAssetCache[avatarUrl]
			if cached then
				if cached ~= "FAIL" and imgInst.Parent then imgInst.Image = cached end
				return
			end
			if AvatarWaiters[avatarUrl] then
				table.insert(AvatarWaiters[avatarUrl], imgInst)
				return
			end
			AvatarWaiters[avatarUrl] = { imgInst }
			task.spawn(function()
				local resolved = nil
				local customAsset = GetCustomAssetFn()
				if customAsset and typeof(writefile) == "function" and EnsureChatDirs() then
					local clean = string.gsub(avatarUrl, "^https?://", "")
					clean = string.gsub(clean, "%?.*$", "")
					clean = string.gsub(clean, "[^%w_%-]", "_")
					if #clean > 72 then clean = string.sub(clean, #clean - 71) end
					local fPath = AvatarDir .. "/" .. clean .. ".png"
					local hasFile = typeof(isfile) == "function" and pcall(isfile, fPath) and isfile(fPath)
					if not hasFile then
						local bytes = nil
						local req = GetRequestFn()
						if req then
							local ok, res = pcall(req, { Url = avatarUrl, Method = "GET", Headers = { ["Accept"] = "image/png,image/*;q=0.8" } })
							if ok and type(res) == "table" and tonumber(res.StatusCode) == 200 and type(res.Body) == "string" and #res.Body > 64 then
								bytes = res.Body
							end
						else
							local ok, body = pcall(game.HttpGet, game, avatarUrl)
							if ok and type(body) == "string" and #body > 64 then bytes = body end
						end
						if bytes and pcall(writefile, fPath, bytes) then hasFile = true end
					end
					if hasFile then
						local okA, assetId = pcall(customAsset, fPath)
						if okA and type(assetId) == "string" and #assetId > 0 then resolved = assetId end
					end
				end
				AvatarAssetCache[avatarUrl] = resolved or "FAIL"
				local targets = AvatarWaiters[avatarUrl]
				AvatarWaiters[avatarUrl] = nil
				if resolved and targets then
					for _, im in ipairs(targets) do
						if im and im.Parent then im.Image = resolved end
					end
				end
			end)
		end

		local function ApiRequest(method, path, bodyTbl)
			local base = NormalizeBaseUrl(_Url)
			if base == "" then return false, 0, { error = "Global Chat URL is not configured." } end
			local req = GetRequestFn()
			if not req then return false, 0, { error = "HTTP request API unavailable." } end
			local headers = { ["Accept"] = "application/json", ["X-API-Key"] = _ApiKey }
			local bodyStr = nil
			if bodyTbl ~= nil then
				headers["Content-Type"] = "application/json"
				bodyStr = HttpService:JSONEncode(bodyTbl)
			end
			local ok, res = pcall(req, { Url = base .. path, Method = method, Headers = headers, Body = bodyStr })
			if not ok or type(res) ~= "table" then return false, 0, { error = "Network request failed." } end
			local status = tonumber(res.StatusCode) or 0
			local decoded = nil
			if type(res.Body) == "string" and #res.Body > 0 then
				local okD, data = pcall(HttpService.JSONDecode, HttpService, res.Body)
				if okD and type(data) == "table" then decoded = data end
			end
			return status >= 200 and status < 300, status, decoded or { error = "HTTP " .. tostring(status) }
		end

		local cItems = {}
		local chatWidth = 290

		cItems.Panel = Box({
			Parent = items.Rig.Instance,
			Anchor = Vector2.new(1, 0),
			Pos = UDim2.fromOffset(-10, 0),
			Size = UDim2.new(0, chatWidth, 1, 0),
			Visible = false,
			Clips = true,
			Color = "Background",
			Round = 8,
			Rim = true,
			Z = 31
		})

		local function SyncChatAnchor()
			local rig = items.Rig.Instance
			local panel = cItems.Panel.Instance
			local scale = math.max(Evenesce:GetScreenScale(), 0.01)
			local left = rig.AbsolutePosition.X / scale - 18
			local right = (Evenesce.Holder.Instance.AbsoluteSize.X - rig.AbsolutePosition.X - rig.AbsoluteSize.X) / scale - 18
			local onLeft = left >= chatWidth or right < chatWidth and left >= right
			local room = math.floor(onLeft and left or right)
			local narrow = room < 220

			if narrow then
				panel.AnchorPoint = Vector2.new(1, 1)
				panel.Position = UDim2.new(1, -8, 1, -8)
				panel.Size = UDim2.new(0, math.min(340, window.Width - SIDE - 16), 1, -TOP - 4)
			else
				panel.AnchorPoint = Vector2.new(onLeft and 1 or 0, 0)
				panel.Position = onLeft and UDim2.fromOffset(-10, 0) or UDim2.new(1, 10, 0, 0)
				panel.Size = UDim2.new(0, math.min(room, chatWidth), 1, 0)
			end

			narrow = narrow and Chat.Visible == true

			if window.ChatNarrow ~= narrow then
				window.ChatNarrow = narrow
				Chat.Unfolded = false
				window:FitTools()

				if Chat.SyncWindowState then
					Chat:SyncWindowState(true)
				end
			end
		end

		SyncChatAnchor()
		Evenesce:Connect(items.Rig.Instance:GetPropertyChangedSignal("AbsolutePosition"), SyncChatAnchor)
		Evenesce:Connect(items.Rig.Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncChatAnchor)
		Evenesce:Connect(Evenesce.Holder.Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncChatAnchor)

		cItems.Title = Label({
			Parent = cItems.Panel.Instance,
			Text = Chat.Name,
			TextSize = 16,
			Strong = true,
			Pos = UDim2.fromOffset(18, 12),
			Size = UDim2.new(1, -116, 0, 22),
			Truncate = true,
			Z = 33
		})
		cItems.StatusDot = Box({
			Parent = cItems.Panel.Instance,
			Pos = UDim2.fromOffset(18, 42),
			Size = UDim2.fromOffset(6, 6),
			RawColor = Evenesce.Theme.DimText,
			Round = true,
			Z = 34
		})
		cItems.OnlineText = Digits({
			Parent = cItems.Panel.Instance,
			Text = "Offline",
			TextSize = 13,
			Pos = UDim2.fromOffset(30, 35),
			Height = 18,
			Color = "DimText",
			Z = 34
		})

		local syncHit = TextLink({
			Parent = cItems.Panel.Instance,
			Text = "Reconnect",
			TextSize = 13,
			Anchor = Vector2.new(1, 0),
			Pos = UDim2.new(1, -18, 0, 13),
			Z = 35
		})

		Box({
			Parent = cItems.Panel.Instance,
			Pos = UDim2.fromOffset(0, 62),
			Size = UDim2.new(1, 0, 0, 1),
			Color = "Line",
			Z = 33
		})
		cItems.Messages = Scroll({
			Parent = cItems.Panel.Instance,
			Pos = UDim2.fromOffset(0, 63),
			Size = UDim2.new(1, 0, 1, -112),
			AutoCanvas = true,
			Bar = 2,
			Z = 32
		})
		Evenesce:Create("UIPadding", {
			Parent = cItems.Messages.Instance,
			PaddingTop = UDim.new(0, 12),
			PaddingBottom = UDim.new(0, 12),
			PaddingLeft = UDim.new(0, 18),
			PaddingRight = UDim.new(0, 18)
		})

		local msgLayout = Evenesce:Create("UIListLayout", {
			Parent = cItems.Messages.Instance,
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder
		})

		cItems.MessagesLayout = msgLayout
		cItems.EmptyWrap = Box({
			Parent = cItems.Panel.Instance,
			Anchor = Vector2.new(0.5, 0.5),
			Pos = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1, -60, 0, 60),
			Transparency = 1,
			Z = 33
		})
		cItems.EmptyState = Label({
			Parent = cItems.EmptyWrap.Instance,
			Text = "Connecting",
			TextSize = 14,
			Size = UDim2.fromScale(1, 1),
			Color = "DimText",
			Align = Enum.TextXAlignment.Center,
			Wrapped = true,
			Z = 34
		})

		local EmojiPickerOpen = false
		local EmojiAssetsHydrated = false
		local EmojiCells = {}

		cItems.EmojiPanel = Box({
			Parent = cItems.Panel.Instance,
			Anchor = Vector2.new(1, 1),
			Pos = UDim2.new(1, -12, 1, -58),
			Size = UDim2.fromOffset(254, 196),
			Visible = false,
			Clips = true,
			Color = "Section",
			Round = 6,
			Rim = true,
			Z = 50
		})

		local emojiGrid = Scroll({
			Parent = cItems.EmojiPanel.Instance,
			Pos = UDim2.fromOffset(6, 6),
			Size = UDim2.new(1, -12, 1, -12),
			AutoCanvas = true,
			Bar = 2,
			Z = 51
		})

		Evenesce:Create("UIGridLayout", {
			Parent = emojiGrid.Instance,
			CellSize = UDim2.fromOffset(36, 34),
			CellPadding = UDim2.fromOffset(4, 4),
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
		Box({
			Parent = cItems.Panel.Instance,
			Pos = UDim2.new(0, 0, 1, -49),
			Size = UDim2.new(1, 0, 0, 1),
			Color = "Line",
			Z = 33
		})
		cItems.InputBox = Box({
			Parent = cItems.Panel.Instance,
			Transparency = 1,
			Pos = UDim2.new(0, 18, 1, -48),
			Size = UDim2.new(1, -116, 0, 48),
			Z = 34
		})
		cItems.Input = Input({
			Parent = cItems.InputBox.Instance,
			Placeholder = "Say something",
			TextSize = 14,
			Size = UDim2.fromScale(1, 1),
			Z = 35
		})

		local emojiBtn = IconButton({
			Parent = cItems.Panel.Instance,
			Icon = "smile",
			Anchor = Vector2.new(1, 0.5),
			Pos = UDim2.new(1, -66, 1, -24),
			Size = UDim2.fromOffset(18, 18),
			Tip = "Emojis",
			Z = 37
		})
		local sendHit = TextLink({
			Parent = cItems.Panel.Instance,
			Text = "Send",
			TextSize = 14,
			Strong = true,
			Color = "Accent",
			Anchor = Vector2.new(1, 0.5),
			Pos = UDim2.new(1, -18, 1, -24),
			Z = 37
		})

		local function SetEmojiPickerOpen(state)
			EmojiPickerOpen = state == true
			cItems.EmojiPanel.Instance.Visible = EmojiPickerOpen
			if EmojiPickerOpen and not EmojiAssetsHydrated then
				EmojiAssetsHydrated = true
				for _, cell in ipairs(EmojiCells) do
					ApplyTwemojiAsync(cell.img.Instance, cell.fb.Instance, cell.entry.code)
				end
			end
			emojiBtn:Light(EmojiPickerOpen)
		end

		for idx, entry in ipairs(EmojiCatalog) do
			local eb = Evenesce:Create("TextButton", {
				Parent = emojiGrid.Instance,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = idx,
				BackgroundTransparency = 1,
				ZIndex = 52,
				BorderSizePixel = 0
			}):AddToTheme({ BackgroundColor3 = "Selected" })
			Corner(eb, 5)
			local eImg = Evenesce:Create("ImageLabel", {
				Parent = eb.Instance,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(20, 20),
				Visible = false,
				BackgroundTransparency = 1,
				ZIndex = 53,
				BorderSizePixel = 0
			})
			local eFb = Label({
				Parent = eb.Instance,
				Text = entry.char,
				TextSize = 17,
				Size = UDim2.fromScale(1, 1),
				Align = Enum.TextXAlignment.Center,
				Z = 53
			})
			eb:OnHover(function()
				Evenesce:Tween({ BackgroundTransparency = 0.3 }, nil, eb.Instance)
			end, function()
				Evenesce:Tween({ BackgroundTransparency = 1 }, nil, eb.Instance)
			end)
			eb:Connect("MouseButton1Down", function()
				local cur = cItems.Input.Instance.Text or ""
				if #cur + #entry.char <= 240 then
					cItems.Input.Instance.Text = cur .. entry.char
					cItems.Input.Instance.CursorPosition = #cItems.Input.Instance.Text + 1
				end
			end)
			EmojiCells[idx] = { entry = entry, img = eImg, fb = eFb }
		end

		emojiBtn:Connect("MouseButton1Down", function()
			SetEmojiPickerOpen(not EmojiPickerOpen)
		end)
		Evenesce:Connect(UserInput.InputBegan, function(inp)
			if not EmojiPickerOpen or not Pressed(inp) then return end
			if Evenesce:IsMouseOverFrame(cItems.EmojiPanel) or Evenesce:IsMouseOverFrame(emojiBtn) then return end
			SetEmojiPickerOpen(false)
		end)
		cItems.Input:Connect("FocusLost", function(enter)
			if enter then
				SetEmojiPickerOpen(false)
				local txt = cItems.Input.Instance.Text
				if txt and #string.gsub(txt, "%s+", "") > 0 then
					Chat:Send(txt)
				end
			end
		end)
		Evenesce:Connect(cItems.Input.Instance:GetPropertyChangedSignal("Text"), function()
			local cur = cItems.Input.Instance.Text
			if #cur > 240 then
				cItems.Input.Instance.Text = string.sub(cur, 1, 240)
			end
		end)

		local function ScrollToBottom(instant)
			task.defer(function()
				local scroller = cItems.Messages.Instance
				local layout = cItems.MessagesLayout.Instance
				if not scroller or not layout or not scroller.Parent then return end
				local targetY = math.max(0, layout.AbsoluteContentSize.Y + 20 - scroller.AbsoluteSize.Y)
				if instant then
					scroller.CanvasPosition = Vector2.new(0, targetY)
				else
					Evenesce:Tween({ CanvasPosition = Vector2.new(0, targetY) }, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), scroller)
				end
			end)
		end

		local function FormatTimestamp(ms)
			local secs = tonumber(ms)
			if not secs or secs <= 0 then return os.date("%H:%M") end
			if secs > 1e11 then secs = math.floor(secs / 1000) end
			return os.date("%H:%M", secs)
		end

		local function ClearFeed(noticeTxt)
			for _, row in ipairs(Chat.RenderedRows) do
				if row and row.Instance and row.Instance.Parent then row.Instance:Destroy() end
			end
			table.clear(Chat.RenderedRows)
			table.clear(Chat.SeenIds)
			Chat.LastRenderedMeta = nil
			Chat.LastMessageId = 0
			cItems.EmptyWrap.Instance.Visible = true
			cItems.EmptyState.Instance.Text = noticeTxt or "Chat cleared."
		end

		local function SetStatus(mode, dotCol, emptyHint)
			Chat.Mode = mode
			Evenesce:Tween({ BackgroundColor3 = dotCol }, nil, cItems.StatusDot.Instance)
			local isLive = (mode == "LIVE" or mode == "POLL")
			syncHit.Instance.Visible = not isLive and mode ~= "SYNCING"
			cItems.OnlineText:Tint(isLive and "Text" or "DimText", true)
			if not isLive then
				cItems.OnlineText:Set(mode == "SETUP" and "Not configured" or mode == "RETRY" and "Reconnecting" or mode == "SYNCING" and "Connecting" or "Offline")
			end
			if emptyHint and #Chat.RenderedRows == 0 then
				cItems.EmptyState.Instance.Text = emptyHint
			end
		end

		function Chat:SetOnlineCount(count)
			Chat.OnlineCount = math.max(0, tonumber(count) or 0)
			if Chat.Mode == "LIVE" or Chat.Mode == "POLL" then
				cItems.OnlineText:Set(Chat.OnlineCount .. " online")
			end
		end

		local function KeepNewest()
			while #Chat.RenderedRows > Chat.MaxMessages do
				local old = table.remove(Chat.RenderedRows, 1)
				if old and old.Instance and old.Instance.Parent then old.Instance:Destroy() end
			end
		end
		local function NewRow(order, top)
			local row = Box({
				Parent = cItems.Messages.Instance,
				Transparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				Order = order,
				Z = 33
			})
			row.Instance.AutomaticSize = Enum.AutomaticSize.Y
			if top then
				Evenesce:Create("UIPadding", { Parent = row.Instance, PaddingTop = UDim.new(0, top) })
			end
			return row
		end
		local function Body(parent, text, x, y, color)
			local label = Label({
				Parent = parent,
				Text = text,
				TextSize = 14,
				Pos = UDim2.fromOffset(x, y),
				Size = UDim2.new(1, -x, 0, 0),
				Auto = Enum.AutomaticSize.Y,
				Wrapped = true,
				Color = color,
				YAlign = Enum.TextYAlignment.Top,
				Z = 34
			})
			label.Instance.LineHeight = 1.1
			return label
		end

		local function RenderSystemNotice(noticeTxt)
			if type(noticeTxt) ~= "string" or noticeTxt == "" then return end
			cItems.EmptyWrap.Instance.Visible = false
			Chat.LastRenderedMeta = nil
			local row = NewRow((Chat.LastMessageId > 0 and Chat.LastMessageId + 1) or (#Chat.RenderedRows + 1), 8)
			Body(row.Instance, noticeTxt, 0, 0, "DimText").Instance.TextXAlignment = Enum.TextXAlignment.Center
			table.insert(Chat.RenderedRows, row)
			ScrollToBottom(false)
		end

		local function RenderMessage(Msg, animateIn)
			if type(Msg) ~= "table" then return end
			local msgId = tonumber(Msg.id)
			if msgId then
				if Chat.SeenIds[msgId] then return end
				Chat.SeenIds[msgId] = true
				if msgId > Chat.LastMessageId then Chat.LastMessageId = msgId end
			end
			local rawContent = tostring(Msg.content or "")
			if rawContent == "" then return end
			local content = ReplaceEmojis(rawContent)
			cItems.EmptyWrap.Instance.Visible = false

			local scroller = cItems.Messages.Instance
			local layout = cItems.MessagesLayout.Instance
			local nearBottom = (layout.AbsoluteContentSize.Y - (scroller.CanvasPosition.Y + scroller.AbsoluteSize.Y)) < 110

			local msgDiscordId = tostring(Msg.discordId or "")
			local msgClientId = tostring(Msg.clientId or "")
			local msgUserId = tonumber(Msg.userId) or 0
			local msgRole = tostring(Msg.role or "")
			local msgRoleCol = ParseHexColor(Msg.roleColor, Evenesce.Theme.Accent)
			local createdAtMs = tonumber(Msg.createdAt) or (os.time() * 1000)

			local isSelf = (msgClientId ~= "" and msgClientId == ClientId)
				or (Chat.DiscordId ~= "" and msgDiscordId ~= "" and msgDiscordId == Chat.DiscordId)
				or (LocalUserId > 0 and msgUserId == LocalUserId)

			local senderDisplay = tostring(Msg.displayName or Msg.username or "Player")
			local senderUser = tostring(Msg.username or senderDisplay)
			local senderKey = (msgDiscordId ~= "" and ("dc:" .. msgDiscordId))
				or (msgClientId ~= "" and msgClientId)
				or (msgUserId > 0 and ("rbx:" .. tostring(msgUserId)))
				or senderUser
			local order = msgId or (#Chat.RenderedRows + 1)

			if Msg.isAnnouncement == true then
				Chat.LastRenderedMeta = nil
				local row = NewRow(order, 10)
				Label({
					Parent = row.Instance,
					Text = "Announcement from " .. senderDisplay,
					TextSize = 13,
					Strong = true,
					Size = UDim2.new(1, -44, 0, 18),
					Color = "Accent",
					Truncate = true,
					Z = 34
				})
				Label({
					Parent = row.Instance,
					Text = FormatTimestamp(createdAtMs),
					TextSize = 12,
					Anchor = Vector2.new(1, 0),
					Pos = UDim2.fromScale(1, 0),
					Size = UDim2.fromOffset(40, 18),
					Align = Enum.TextXAlignment.Right,
					Color = "DimText",
					Z = 34
				})
				Body(row.Instance, content, 0, 19)
				table.insert(Chat.RenderedRows, row)
				KeepNewest()
				if nearBottom or isSelf then ScrollToBottom(not animateIn) end
				return
			end

			local prev = Chat.LastRenderedMeta
			local isGrouped = prev ~= nil and prev.key == senderKey and math.abs(createdAtMs - prev.at) <= 120000
			local row = NewRow(order, not isGrouped and #Chat.RenderedRows > 0 and 10 or nil)
			Chat.LastRenderedMeta = { key = senderKey, at = createdAtMs }

			local jumbo = ParseJumboEmojis(content)
			local function BuildBody(y)
				if not jumbo then
					Body(row.Instance, content, 36, y)
					return
				end
				local holder = Box({
					Parent = row.Instance,
					Transparency = 1,
					Pos = UDim2.fromOffset(36, y),
					Size = UDim2.new(1, -36, 0, 30),
					Z = 34
				})
				Evenesce:Create("UIListLayout", {
					Parent = holder.Instance,
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 6),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				for index, entry in ipairs(jumbo) do
					local slot = Box({
						Parent = holder.Instance,
						Transparency = 1,
						Size = UDim2.fromOffset(28, 28),
						Order = index,
						Z = 34
					})
					local image = Evenesce:Create("ImageLabel", {
						Parent = slot.Instance,
						Size = UDim2.fromScale(1, 1),
						Visible = false,
						BackgroundTransparency = 1,
						ZIndex = 34,
						BorderSizePixel = 0
					})
					local fallback = Label({
						Parent = slot.Instance,
						Text = entry.char,
						TextSize = 22,
						Size = UDim2.fromScale(1, 1),
						Z = 34
					})
					ApplyTwemojiAsync(image.Instance, fallback.Instance, entry.code)
				end
			end

			if isGrouped then
				BuildBody(0)
			else
				local avatar = Evenesce:Create("ImageLabel", {
					Parent = row.Instance,
					Position = UDim2.fromOffset(0, 2),
					Size = UDim2.fromOffset(26, 26),
					ScaleType = Enum.ScaleType.Crop,
					ZIndex = 34,
					BorderSizePixel = 0
				}):AddToTheme({ BackgroundColor3 = "Element" })
				Corner(avatar, 5)
				ApplyAvatarAsync(avatar.Instance, Msg.avatarUrl, msgUserId)

				local head = Box({
					Parent = row.Instance,
					Transparency = 1,
					Clips = true,
					Pos = UDim2.fromOffset(36, 0),
					Size = UDim2.new(1, -36, 0, 17),
					Z = 34
				})
				Evenesce:Create("UIListLayout", {
					Parent = head.Instance,
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Bottom,
					Padding = UDim.new(0, 7),
					SortOrder = Enum.SortOrder.LayoutOrder
				})
				local name = Label({
					Parent = head.Instance,
					Text = senderDisplay,
					TextSize = 14,
					Strong = true,
					Size = UDim2.fromOffset(0, 17),
					Auto = Enum.AutomaticSize.X,
					Truncate = true,
					Color = isSelf and "Accent" or "Text",
					Order = 1,
					Z = 34
				})
				Evenesce:Create("UISizeConstraint", {
					Parent = name.Instance,
					MaxSize = Vector2.new(msgRole ~= "" and 112 or 160, 20)
				})
				if msgRole ~= "" then
					local role = Label({
						Parent = head.Instance,
						Text = msgRole,
						TextSize = 12,
						Size = UDim2.fromOffset(0, 16),
						Auto = Enum.AutomaticSize.X,
						Order = 2,
						Z = 34
					})
					role:ChangeItemTheme({ TextColor3 = function() return msgRoleCol end })
					role.Instance.TextColor3 = msgRoleCol
				end
				Label({
					Parent = head.Instance,
					Text = FormatTimestamp(createdAtMs),
					TextSize = 12,
					Size = UDim2.fromOffset(0, 16),
					Auto = Enum.AutomaticSize.X,
					Color = "DimText",
					Order = 3,
					Z = 34
				})
				BuildBody(18)
			end

			table.insert(Chat.RenderedRows, row)
			KeepNewest()
			if nearBottom or isSelf then ScrollToBottom(not animateIn) end
		end

		local function CloseSocket()
			if Chat.Socket then
				pcall(function() Chat.Socket:Close() end)
				Chat.Socket = nil
			end
		end

		local ActiveSession = 0

		local function StartHttpPolling(sessionId)
			SetStatus("POLL", Color3.fromRGB(52, 211, 153), "No messages yet")
			Evenesce:Thread(function()
				local firstBatch = true
				while not Chat.Disposed and sessionId == ActiveSession do
					local q = string.format("/messages?since=%d&limit=60&clientId=%s", Chat.LastMessageId, HttpService:UrlEncode(ClientId))
					local ok, status, data = ApiRequest("GET", q, nil)
					if Chat.Disposed or sessionId ~= ActiveSession then return end
					if ok and type(data) == "table" then
						Chat.Connected = true
						SetStatus("POLL", Color3.fromRGB(52, 211, 153), "No messages yet")
						if data.online ~= nil then Chat:SetOnlineCount(data.online) end
						if type(data.messages) == "table" then
							for _, msg in ipairs(data.messages) do RenderMessage(msg, not firstBatch) end
							firstBatch = false
						end
					elseif status == 401 then
						Chat.Connected = false
						SetStatus("AUTH ERR", Color3.fromRGB(239, 68, 68), "The chat's ApiKey was rejected")
						return
					else
						Chat.Connected = false
						SetStatus("RETRY", Color3.fromRGB(245, 158, 11), "Can't reach the chat, trying again")
					end
					task.wait(math.max(1.2, tonumber(Chat.PollInterval) or 2.5))
				end
			end)
		end

		function Chat:Disconnect()
			ActiveSession += 1
			Chat.Connected = false
			CloseSocket()
			local base = NormalizeBaseUrl(_Url)
			if base ~= "" and _ApiKey ~= "" then
				task.spawn(function() ApiRequest("POST", "/leave", { clientId = ClientId }) end)
			end
			SetStatus("OFFLINE", Evenesce.Theme.DimText)
		end

		function Chat:Connect()
			if Chat.Disposed then return end
			ActiveSession += 1
			local sessionId = ActiveSession
			Chat.Connected = false
			CloseSocket()
			local base = NormalizeBaseUrl(_Url)
			if base == "" or _ApiKey == "" then
				SetStatus("SETUP", Color3.fromRGB(245, 158, 11), "This chat needs a Url and ApiKey in GlobalChatConfig.")
				return
			end
			SetStatus("SYNCING", Color3.fromRGB(245, 158, 11), "Connecting")
			Evenesce:Thread(function()
				local wsConnect = GetWebSocketConnect()
				if wsConnect then
					local uName, dName = GetIdentity()
					local wsUrl = string.format(
						"%s/ws?key=%s&clientId=%s&userId=%d&discordId=%s&username=%s&displayName=%s",
						ToWebSocketUrl(base), HttpService:UrlEncode(_ApiKey), HttpService:UrlEncode(ClientId),
						LocalUserId, HttpService:UrlEncode(Chat.DiscordId), HttpService:UrlEncode(uName), HttpService:UrlEncode(dName)
					)
					local ok, sock = pcall(wsConnect, wsUrl)
					if Chat.Disposed or sessionId ~= ActiveSession then
						if ok and sock then pcall(function() sock:Close() end) end
						return
					end
					if ok and sock then
						Chat.Socket = sock
						Chat.Connected = true
						SetStatus("LIVE", Color3.fromRGB(52, 211, 153), "No messages yet")
						local msgSig = sock.OnMessage or sock.MessageReceived
						if msgSig then
							msgSig:Connect(function(raw)
								if Chat.Disposed or sessionId ~= ActiveSession or raw == "pong" then return end
								local okD, payload = pcall(HttpService.JSONDecode, HttpService, raw)
								if not okD or type(payload) ~= "table" then return end
								if payload.online ~= nil then Chat:SetOnlineCount(payload.online) end
								if payload.type == "init" then
									if type(payload.self) == "table" and payload.self.isOwner == true then Chat.IsOwner = true end
									if type(payload.messages) == "table" then
										for _, m in ipairs(payload.messages) do RenderMessage(m, false) end
										ScrollToBottom(true)
									end
								elseif payload.type == "message" and type(payload.message) == "table" then
									RenderMessage(payload.message, true)
								elseif payload.type == "purge" then
									ClearFeed("Chat cleared by " .. tostring(payload.by or "Owner") .. ".")
								elseif payload.type == "notice" and payload.message then
									RenderSystemNotice(tostring(payload.message))
								elseif payload.type == "error" and payload.error then
									Evenesce:Notification({ Title = "Global Chat", Description = tostring(payload.error), Duration = 3 })
								end
							end)
						end
						local closeSig = sock.OnClose or sock.Closed
						if closeSig then
							closeSig:Connect(function()
								if Chat.Disposed or sessionId ~= ActiveSession then return end
								Chat.Socket = nil
								Chat.Connected = false
								SetStatus("RETRY", Color3.fromRGB(245, 158, 11), "Connection dropped, trying again")
								task.delay(1.5, function()
									if not Chat.Disposed and sessionId == ActiveSession then StartHttpPolling(sessionId) end
								end)
							end)
						end
						Evenesce:Thread(function()
							while not Chat.Disposed and sessionId == ActiveSession and Chat.Socket == sock do
								task.wait(25)
								if Chat.Disposed or sessionId ~= ActiveSession or Chat.Socket ~= sock then break end
								if not pcall(function() sock:Send("ping") end) then break end
							end
						end)
						return
					end
				end
				StartHttpPolling(sessionId)
			end)
		end

		function Chat:Send(rawText)
			local clean = string.gsub(tostring(rawText or ""), "^%s+", "")
			clean = string.gsub(clean, "%s+$", "")
			if clean == "" then return end
			local base = NormalizeBaseUrl(_Url)
			if base == "" or _ApiKey == "" then
				Evenesce:Notification({ Title = "Global Chat", Description = "This chat needs a Url and ApiKey in GlobalChatConfig", Duration = 3 })
				return
			end
			local now = os.clock()
			if not Chat.IsOwner and (now - Chat.LastSendTime < 1.2) then
				Evenesce:Notification({ Title = "Global Chat", Description = "Wait a second before sending again", Duration = 2 })
				return
			end
			Chat.LastSendTime = now
			SetEmojiPickerOpen(false)
			cItems.Input.Instance.Text = ""
			local uName, dName = GetIdentity()
			local outgoing = string.sub(ReplaceEmojis(clean), 1, 240)
			if Chat.Socket then
				local okS = pcall(function()
					Chat.Socket:Send(HttpService:JSONEncode({ type = "send", content = outgoing, username = uName, displayName = dName }))
				end)
				if okS then return end
				CloseSocket()
			end
			task.spawn(function()
				local ok, status, data = ApiRequest("POST", "/messages", {
					clientId = ClientId, userId = LocalUserId, discordId = Chat.DiscordId,
					username = uName, displayName = dName, content = outgoing
				})
				if ok and type(data) == "table" then
					if data.online ~= nil then Chat:SetOnlineCount(data.online) end
					if data.notice then RenderSystemNotice(tostring(data.notice)) end
					if type(data.message) == "table" then RenderMessage(data.message, true) end
				else
					local errMsg = (type(data) == "table" and data.error) or ("Failed to send (HTTP " .. tostring(status) .. ")")
					Evenesce:Notification({ Title = "Global Chat", Description = tostring(errMsg), Duration = 3 })
				end
			end)
		end

		function Chat:Configure(newUrl, newKey)
			_Url = tostring(newUrl or "")
			_ApiKey = tostring(newKey or "")
			Chat:Connect()
		end

		function Chat:SyncWindowState(quiet)
			if not quiet then
				SyncChatAnchor()
			end

			local shouldShow = window.IsOpen and Chat.Visible and (not window.ChatNarrow or Chat.Unfolded == true)

			items.ChatLink:Light(window.ChatNarrow == true and Chat.Unfolded == true)
			items.Notch:Show(not (window.ChatNarrow and shouldShow))

			if Chat.Shown ~= shouldShow then
				Chat.Shown = shouldShow
				cItems.Panel:FadeDescendants(shouldShow)
			end

			if shouldShow then
				task.defer(function()
					ScrollToBottom(true)
				end)
			end
		end

		function Chat:SetVisibility(bool)
			Chat.Visible = bool == true
			Evenesce.GlobalChatEnabled = Chat.Visible
			chatSwitch:SetVisual(Chat.Visible, true)
			if not Chat.Visible then SetEmojiPickerOpen(false) end
			Chat:SyncWindowState()
		end

		sendHit:Connect("MouseButton1Down", function()
			Chat:Send(cItems.Input.Instance.Text)
		end)
		syncHit:Connect("MouseButton1Down", function()
			Chat:Connect()
		end)
		items.ChatLink:Connect("MouseButton1Down", function()
			Chat.Unfolded = not Chat.Unfolded
			Chat:SyncWindowState()
		end)

		local prevCleanup = Evenesce.GlobalChatCleanup
		Evenesce.GlobalChatCleanup = function()
			Chat.Disposed = true
			Chat:Disconnect()
			if prevCleanup then pcall(prevCleanup) end
		end

		Chat.Items = cItems
		window.GlobalChatObj = Chat
		if Chat.AutoConnect then Chat:Connect() end
		if window.IsOpen and Chat.Visible then
			Chat:SyncWindowState()
		end
		return Chat
	end

	do
		local envTbl = (typeof(getgenv) == "function" and getgenv()) or {}
		local gOv = type(rawget(envTbl, "GlobalChatConfig")) == "table" and rawget(envTbl, "GlobalChatConfig") or {}
		local bCfg = Evenesce.GlobalChatConfig or {}
		local hasUrl = (type(gOv.Url) == "string" and gOv.Url ~= "") or (type(bCfg.Url) == "string" and bCfg.Url ~= "")
		if (Evenesce.GlobalChatEnabled or gOv.Enabled == true or bCfg.Enabled == true) and hasUrl then
			window:GlobalChat()
		end
	end

	local function CleanTitle(text)
		local out = {}

		pcall(function()
			for _, code in utf8.codes((string.gsub(text, "%b[]", " "))) do
				local picture = code >= 0x1F000 or code >= 0x2190 and code <= 0x2BFF or code == 0xFE0F or code == 0x200D

				table.insert(out, picture and " " or utf8.char(code))
			end
		end)

		local clean = string.gsub(table.concat(out), "%s+", " ")

		clean = string.match(clean, "^%s*(.-)%s*$")

		return clean ~= "" and clean or text
	end

	window.Watermark = function()
		local bar = Box({
			Parent = Evenesce.Holder.Instance,
			Anchor = Vector2.new(0.5, 0),
			Pos = UDim2.new(0.5, 0, 0, 12),
			Size = UDim2.fromOffset(0, 30),
			Color = "Background",
			Round = 6,
			Rim = true,
			Z = 25
		})

		bar.Instance.AutomaticSize = Enum.AutomaticSize.X
		Evenesce:Create("UIPadding", {
			Parent = bar.Instance,
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 14)
		})
		Evenesce:Create("UIListLayout", {
			Parent = bar.Instance,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 16)
		})

		local icon = Icon({
			Parent = bar.Instance,
			Icon = window.Icon,
			Size = UDim2.fromOffset(16, 16),
			Order = 1,
			Z = 26
		})
		local name = Label({
			Parent = bar.Instance,
			Text = window.Name,
			TextSize = 14,
			Strong = true,
			Size = UDim2.new(0, 0, 1, 0),
			Auto = Enum.AutomaticSize.X,
			Order = 2,
			Z = 26
		})

		local function syncIcon()
			icon.Instance.Visible = icon.Instance.Image ~= "" and icon.Instance.IsLoaded
		end

		syncIcon()
		Evenesce:Connect(icon.Instance:GetPropertyChangedSignal("IsLoaded"), syncIcon)

		local place = Label({
			Parent = bar.Instance,
			TextSize = 14,
			Size = UDim2.new(0, 0, 1, 0),
			Color = "DimText",
			Truncate = true,
			Visible = false,
			Order = 3,
			Z = 26
		})

		local function stat(order, text, reserve)
			return Digits({
				Parent = bar.Instance,
				Text = text,
				TextSize = 14,
				Reserve = reserve,
				Color = "DimText",
				Order = order,
				Z = 26
			})
		end

		local fps = stat(4, "0 fps", "00 fps")
		local ping = stat(5, "0 ms", "00 ms")
		local time = stat(6, os.date("%H:%M"))

		Evenesce:Thread(function()
			local ok, info = pcall(function()
				return Marketplace:GetProductInfo(game.PlaceId)
			end)
			local title = CleanTitle(ok and info.Name or "Unknown game")

			place.Instance.Text = title
			place.Instance.Size = UDim2.new(0, math.min(math.ceil(TextSize(title, 14, 2000).X) + 1, 240), 1, 0)
			place.Instance.Visible = true
		end)

		local frames = 0

		Evenesce:Connect(RunService.RenderStepped, function()
			frames += 1
		end)
		Evenesce:Thread(function()
			while task.wait(0.5) do
				fps:Set(frames * 2 .. " fps")
				frames = 0

				local ms = 0

				pcall(function()
					ms = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
				end)
				ping:Set(ms .. " ms")
				time:Set(os.date("%H:%M"))
			end
		end)
		bar.Instance.Visible = not Evenesce.WatermarkHidden
		Evenesce.WatermarkBar = bar

		if Touch then
			bar.Instance.Position = UDim2.new(0.5, 0, 0, 58)
			window:SyncOutside()
		end

		Evenesce:MakeDraggable(bar.Instance)

		return {
			Instance = bar.Instance,
			SetIcon = function(_, id)
				SetIcon(icon.Instance, id)
			end,
			SetName = function(_, text)
				name.Instance.Text = text
			end
		}
	end
	window.PlayIntro = function()
		if window.IntroPlayed then
			return
		end

		window.IntroPlayed = true

		if not Evenesce.ConfigLook then
			RecallLook()
		end

		if window.CurrentSub then
			window.CurrentSub:Show()
		end

		window:PaintTabs(true)
		items.MainFrame:FadeDescendants(window.IsOpen)
		window:SyncOutside()
		task.defer(function()
			window:UpdateHeader(false)
		end)

		if window.GlobalChatObj and window.GlobalChatObj.SyncWindowState then
			window.GlobalChatObj:SyncWindowState()
		end
	end
	Evenesce:Thread(function()
		task.wait(0.1)
		window:PlayIntro()
	end)
	window.Tab = function(_, tabOptions)
		tabOptions = tabOptions or {}

		local tab = {
			Name = tabOptions.Name or "Tab",
			Window = window,
			SubSections = {},
			Current = nil,
			Selected = false,
			Hidden = tabOptions.Hidden,
			Distance = 1
		}
		local label
		local picture
		local hit
		local over = false

		if not tab.Hidden then
			local row = Box({
				Parent = items.TabList.Instance,
				Transparency = 1,
				Pos = UDim2.fromOffset(0, window.TabCount * 34),
				Size = UDim2.new(1, 0, 0, 34),
				Z = 3
			})

			label = Label({
				Parent = row.Instance,
				Text = tab.Name,
				Truncate = true,
				Z = 4
			})
			picture = Icon({
				Parent = row.Instance,
				Anchor = Vector2.new(0, 0.5),
				Pos = UDim2.new(0, EDGE, 0.5, 0),
				Size = UDim2.fromOffset(18, 18),
				Color = "Text",
				Z = 4
			})
			hit = Hit(row.Instance, 5)
			window.TabCount += 1
			table.insert(window.SidebarOrder, {
				Object = row,
				X = 0,
				Y = row.Instance.Position.Y.Offset
			})
			NameTip(label, hit)
		end

		tab.Arrange = function()
			if tab.Hidden then
				return
			end

			if Evenesce.TabIcons and not tab.Drawn then
				tab.Drawn = true
				SetIcon(picture.Instance, tabOptions.Icon)
			end

			local shown = Evenesce.TabIcons and picture.Instance.Image ~= ""
			local indent = shown and EDGE + 28 or EDGE

			picture.Instance.Visible = shown
			label.Instance.TextSize = Evenesce.TabIcons and 16 or 18
			label.Instance.Position = UDim2.fromOffset(indent, 0)
			label.Instance.Size = UDim2.new(1, -indent - 10, 1, 0)
		end
		tab.Paint = function(_, instant)
			if tab.Hidden then
				return
			end

			local rest = 0

			if not tab.Selected then
				rest = over and 0.12 or math.min(0.3 + tab.Distance * 0.08, 0.6)
			end

			label.Instance.FontFace = tab.Selected and Evenesce.StrongFont or Evenesce.Font
			Evenesce:StampResting(label.Instance, "TextTransparency", rest)
			Evenesce:Tween({ TextTransparency = rest }, instant and INSTANT or SLIDE, label.Instance)
			Evenesce:StampResting(picture.Instance, "ImageTransparency", rest)
			Evenesce:Tween({ ImageTransparency = rest }, instant and INSTANT or SLIDE, picture.Instance)
		end
		tab:Arrange()
		tab.SetVisuals = function(selected, instant)
			tab.Selected = selected
			window:PaintTabs(instant)
		end
		tab.ShowSub = function(_, sub, force)
			local previous = window.CurrentSub

			if not sub then
				if previous and previous.Tab ~= tab then
					previous:Hide()
					window.CurrentSub = nil
				end

				window:UpdateHeader(window.IntroPlayed)

				return
			end

			if previous == sub and not force then
				return
			end

			Evenesce:CloseAllPopups()

			tab.Current = sub
			window.CurrentSub = sub

			if window.IntroPlayed then
				if previous and previous ~= sub then
					previous:Hide()
				end

				if previous ~= sub or not sub.Active then
					sub:Show()
				end
			end

			window:UpdateHeader(window.IntroPlayed)
		end
		tab.Select = function()
			if window.SelectedTab == tab then
				return
			end

			if window.SelectedTab then
				window.SelectedTab.Selected = false
			end

			window.SelectedTab = tab
			buildSubs()
			tab.SetVisuals(true, not window.IntroPlayed)
			tab:ShowSub(tab.Current or tab.SubSections[1], true)
		end

		if hit then
			hit:Connect("MouseButton1Down", function()
				tab:Select()
			end)
			hit:OnHover(function()
				over = true
				tab:Paint()
			end, function()
				over = false
				tab:Paint()
			end)
		end

		tab.SubSection = function(_, subOptions)
			subOptions = subOptions or {}

			local sub = {
				Name = subOptions.Name or "Main",
				Tab = tab,
				Window = window,
				Active = false,
				OneColumn = subOptions.OneColumn
			}
			local content = Box({
				Parent = Evenesce.UnusedHolder.Instance,
				Transparency = 1,
				Size = UDim2.fromScale(1, 1),
				Z = 2
			})
			local columns = {}

			local function columnWidth()
				local inner = window.Width - SIDE - EDGE

				return sub.OneColumn and inner or math.floor((inner - GAP) / 2)
			end

			sub.Content = content
			sub.Columns = columns
			table.insert(window.Pages, sub)

			for index = 1, sub.OneColumn and 1 or 2 do
				columns[index] = {
					Scroll = Scroll({
						Parent = content.Instance,
						Pos = index == 1 and UDim2.new() or UDim2.new(0.5, (GAP - EDGE - 8) / 2, 0, 0),
						Size = sub.OneColumn and UDim2.new(1, 8 - EDGE, 1, 0) or UDim2.new(0.5, 16 - (8 + EDGE + GAP) / 2, 1, 0),
						Z = 2
					}),
					Sections = {}
				}
				Shade(columns[index].Scroll, content.Instance, 24)
				Evenesce:Connect(columns[index].Scroll.Instance:GetPropertyChangedSignal("CanvasPosition"), function()
					if sub.Active and next(Evenesce.OpenFrames) then
						Evenesce:CloseAllPopups()
					end
				end)
			end

			local function arrange(column)
				local y = 4

				for _, section in column.Sections do
					section.Label.Instance.Position = UDim2.fromOffset(8, y)
					section.Rule.Instance.Position = UDim2.fromOffset(8, y + 27)
					section.Frame.Instance.Position = UDim2.fromOffset(8, y + 32)
					y += 32 + section.NextY + 24
				end

				column.Scroll.Instance.CanvasSize = UDim2.fromOffset(0, y)
			end

			sub.Reflow = function()
				if not sub.Stale then
					return
				end

				sub.Stale = false

				for _, column in columns do
					for _, section in column.Sections do
						section:SetWidth(columnWidth())
					end

					arrange(column)
				end
			end
			sub.Show = function()
				sub.Active = true
				sub:Reflow()
				content:CancelFade()
				content.Instance.Parent = items.ContentArea.Instance
				content.Instance.Visible = true
				content.Instance.Position = UDim2.fromOffset(0, 8)
				Evenesce:Tween({ Position = UDim2.new() }, SLIDE, content.Instance)
			end
			sub.Hide = function()
				sub.Active = false
				content.Instance.Parent = Evenesce.UnusedHolder.Instance
			end
			sub.Section = function(_, sectionOptions)
				sectionOptions = sectionOptions or {}

				local column = not sub.OneColumn and sectionOptions.Side == "Right" and columns[2] or columns[1]
				local section = setmetatable({
					SubSection = sub,
					NameText = sectionOptions.Name or "Section",
					HostPopup = nil
				}, Evenesce)

				section.Label = Label({
					Parent = column.Scroll.Instance,
					Text = section.NameText,
					Strong = true,
					Size = UDim2.new(1, -16, 0, 22),
					Truncate = true,
					Z = 3
				})
				section.Rule = Box({
					Parent = column.Scroll.Instance,
					Size = UDim2.new(1, -16, 0, 1),
					Color = "Line",
					Z = 3
				})

				local frame = Box({
					Parent = column.Scroll.Instance,
					Transparency = 1,
					Size = UDim2.new(1, -16, 0, 0),
					Z = 3
				})

				SetupRows(section, frame, columnWidth(), 0, function(height)
					frame.Instance.Size = UDim2.new(1, -16, 0, height)
					arrange(column)
				end)
				table.insert(column.Sections, section)
				arrange(column)

				return section
			end
			table.insert(tab.SubSections, sub)

			if window.SelectedTab == tab then
				buildSubs()

				if subOptions.Default or not window.CurrentSub or window.CurrentSub.Tab ~= tab then
					tab:ShowSub(sub, true)
				end
			end

			return sub
		end

		if tab.Hidden then
			return tab
		end

		table.insert(window.Tabs, tab)

		if not window.SelectedTab then
			tab:Select()
		else
			window:PaintTabs(true)
		end

		return tab
	end

	local settings = window:Tab({ Name = "Settings", Hidden = true })
	local settingsPage = settings:SubSection({ Name = "Main" })
	local menuSection = settingsPage:Section({ Name = "Menu", Side = "Left" })
	local settled = false

	window.SettingsTab = settings

	local function keep(key, value)
		if settled then
			Remember(key, value)
		end
	end

	local SIZES = { "50%", "75%", "100%", "125%", "150%" }
	local sizeNow = math.floor(Evenesce.UserScale * 100 + 0.5) .. "%"

	if not table.find(SIZES, sizeNow) then
		table.insert(SIZES, sizeNow)
	end

	menuSection:Dropdown({
		Name = "Menu size",
		Options = SIZES,
		Default = sizeNow,
		Callback = function(name)
			local scale = (tonumber(string.match(name or "", "%d+")) or 100) / 100

			Evenesce:SetUIScale(scale)
			keep("Size", scale)
		end
	})

	if not Touch then
		local keyRow = menuSection:AddRow(32)
		local z = keyRow.Instance.ZIndex
		local keyLabel = Label({
			Parent = keyRow.Instance,
			Text = "Menu key",
			Size = UDim2.new(1, -110, 1, 0),
			Color = "DimText",
			Z = z + 1
		})
		local keyHit = Hit(keyRow.Instance, z + 4)
		local keyCap = Keycap({
			Parent = keyRow.Instance,
			Anchor = Vector2.new(1, 0.5),
			Pos = UDim2.fromScale(1, 0.5),
			Color = "Text",
			Z = z + 2
		})
		local listenStamp = 0

		keyCap.Instance.Interactable = false

		local function showKey()
			local name = KeyText(Evenesce.MenuKeybind)

			keyCap.Instance.Text = Evenesce.ListeningMenuKey and "Press a key" or name

			if items.KeyCap then
				items.KeyCap.Instance.Text = name
			end
		end
		local function listen(on)
			Evenesce.ListeningMenuKey = on == true
			listenStamp = os.clock()
			Tint(keyCap, "TextColor3", on and "Accent" or "Text")
			Tint(keyCap.Rim, "Color", on and "Accent" or "Line")
			showKey()
		end

		Evenesce.RefreshMenuKeybind = showKey
		showKey()
		keyHit:Connect("MouseButton1Down", function()
			listen(not Evenesce.ListeningMenuKey)
		end)
		keyHit:OnHover(function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, keyLabel.Instance)
		end, function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.DimText }, nil, keyLabel.Instance)
		end)
		Evenesce:Connect(UserInput.InputBegan, function(input)
			if not Evenesce.ListeningMenuKey or os.clock() - listenStamp < 0.08 then
				return
			end

			if input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then
					Evenesce.MenuKeybind = input.KeyCode
					Evenesce.MenuKeybindCooldown = os.clock()
					keep("MenuKey", input.KeyCode.Name)
				end

				listen(false)
			elseif Pressed(input) and not MouseOver(keyRow.Instance) then
				listen(false)
			end
		end)
	end

	menuSection:Toggle({
		Name = "Watermark",
		Default = not Evenesce.WatermarkHidden,
		Callback = function(on)
			Evenesce.WatermarkHidden = not on
			keep("Watermark", on)

			if settled and Evenesce.WatermarkBar then
				Evenesce.WatermarkBar:FadeDescendants(on)
			end
		end
	})
	menuSection:Toggle({
		Name = "Notifications",
		Default = not Evenesce.NotifsHidden,
		Callback = function(on)
			Evenesce.NotifsHidden = not on
			keep("Notifications", on)
		end
	})

	if not Touch then
		menuSection:Toggle({
			Name = "Keybind list",
			Default = not Evenesce.KeybindsHidden,
			Callback = function(on)
				Evenesce.KeybindsHidden = not on
				keep("Keybinds", on)

				if settled and Evenesce.KeybindListObj then
					Evenesce.KeybindListObj:ApplyState()
				end
			end
		})
	end

	menuSection:Toggle({
		Name = "Tab icons",
		Default = Evenesce.TabIcons,
		Callback = function(on)
			Evenesce.TabIcons = on
			keep("TabIcons", on)

			for _, tab in window.Tabs do
				tab:Arrange()
			end
		end
	})
	window.ChatRow = menuSection:Toggle({
		Name = "Global chat",
		Default = Evenesce.GlobalChatEnabled,
		Callback = function(on)
			if not settled then
				return
			end

			Evenesce.GlobalChatEnabled = on

			if on and not window.GlobalChatObj then
				window:GlobalChat({ Visible = true })
			elseif window.GlobalChatObj then
				window.GlobalChatObj:SetVisibility(on)
			end
		end
	})

	local themeSection = settingsPage:Section({ Name = "Themes", Side = "Right" })
	local TALL, SPACE = 46, 8
	local grid = themeSection:AddRow(TALL)
	local tiles, places = {}, {}

	local function placeTiles()
		local across = math.clamp(math.floor((themeSection.Width + SPACE) / 90), 2, 6)
		local wide = math.floor((themeSection.Width - SPACE * (across - 1)) / across)

		for index, tile in places do
			tile.Instance.Position = UDim2.fromOffset((index - 1) % across * (wide + SPACE), math.floor((index - 1) / across) * (TALL + SPACE) + 4)
			tile.Instance.Size = UDim2.fromOffset(wide, TALL)
		end

		themeSection:ResizeRow(grid, math.ceil(#places / across) * (TALL + SPACE) + 4)
	end

	themeSection:OnFit(placeTiles)

	for index, name in Evenesce.PresetList do
		local look = Evenesce.Presets[name]
		local z = grid.Instance.ZIndex + 1
		local tile = Box({
			Parent = grid.Instance,
			RawColor = look.Background,
			Round = 6,
			Z = z
		})
		local rim = Evenesce:Create("UIStroke", {
			Parent = tile.Instance,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Thickness = 1,
			Color = look.Line
		})

		pcall(function()
			rim.Instance.BorderStrokePosition = Enum.BorderStrokePosition.Inner
		end)

		local label = Evenesce:Create("TextLabel", {
			Parent = tile.Instance,
			FontFace = Evenesce.StrongFont,
			Text = name,
			TextSize = 14,
			TextColor3 = look.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(11, 9),
			Size = UDim2.new(1, -14, 0, 18),
			ZIndex = z + 1,
			BorderSizePixel = 0
		})

		Box({
			Parent = tile.Instance,
			Pos = UDim2.fromOffset(11, 31),
			Size = UDim2.fromOffset(RunWidth(name, 14, true), 2),
			RawColor = look.Accent,
			Z = z + 1
		})

		places[index] = tile

		local hit = Hit(tile.Instance, z + 3)
		local chosen = false

		local function paint(over)
			Evenesce:Tween({ Color = chosen and look.Accent or over and look.DimText or look.Line }, nil, rim.Instance)
		end

		hit:OnHover(function()
			paint(true)
		end, function()
			paint(false)
		end)
		hit:Connect("MouseButton1Down", function()
			Evenesce:SetPreset(name)
			KeepLook()
		end)
		tiles[name] = function(on)
			chosen = on
			label.Instance.TextTransparency = on and 0 or 0.25
			Evenesce:StampResting(label.Instance, "TextTransparency", on and 0 or 0.25)
			paint(false)
		end
	end

	placeTiles()

	local colorSection = settingsPage:Section({ Name = "Your own colors", Side = "Right" })
	local pickers = {}

	local function colorRow(name, key, apply)
		pickers[key] = colorSection:Colorpicker({
			Name = name,
			Default = Evenesce.Theme[key],
			Solid = true,
			Callback = function(color)
				apply(color)
				KeepLook()
			end
		})
	end

	colorRow("Accent", "Accent", function(color)
		Evenesce:SetColors(nil, nil, color)
	end)
	colorRow("Background", "Background", function(color)
		Evenesce:SetColors(color)
	end)
	colorRow("Text", "Text", function(color)
		Evenesce:SetColors(nil, color)
	end)

	local function syncLook()
		local theme = Evenesce.Theme
		local now = Evenesce.Presets[Evenesce.CurrentPreset]
		local same = now and now.Accent == theme.Accent and now.Background == theme.Background and now.Text == theme.Text

		for name, mark in tiles do
			mark(same and name == Evenesce.CurrentPreset or false)
		end

		for key, picker in pickers do
			if not picker.Popup.IsOpen then
				picker:Set(theme[key], 0, true)
			end
		end
	end

	syncLook()
	table.insert(Evenesce.ThemeHooks, syncLook)

	if options.Discord ~= false then
		local discordSection = settingsPage:Section({ Name = "Discord", Side = "Left" })

		discordSection:Button({
			Name = "Join the Discord",
			Callback = function()
				window:JoinDiscord()
			end
		})
		window.AskRow = discordSection:Toggle({
			Name = "Ask me when it starts",
			Default = Memory.NoDiscord ~= true,
			Callback = function(on)
				keep("NoDiscord", not on)
			end
		})
	end

	local cameFrom

	local function openSettings()
		if window.SelectedTab == settings then
			local back = cameFrom or window.Tabs[1]

			if back then
				back:Select()
			end

			return
		end

		cameFrom = window.SelectedTab
		settings:Select()
	end

	items.SettingsHit:Connect("MouseButton1Down", openSettings)

	if items.KeyCap then
		items.KeyCap:Connect("MouseButton1Down", openSettings)
	end

	settled = true

	window.JoinDiscord = function()
		local code = string.match(tostring(window.Discord or ""), "([%w%-_]+)/*%s*$")

		if not code then
			Evenesce:Notification({
				Name = "Discord",
				Description = "There's no invite yet. Put it in DiscordInvite on the first line of the script.",
				Duration = 6
			})

			return
		end

		local link = "https://discord.gg/" .. code
		local copied = setclipboard and pcall(setclipboard, link)

		task.spawn(function()
			pcall(function()
				local send = request or http_request or syn and syn.request or http and http.request or fluxus and fluxus.request

				send({
					Url = "http://127.0.0.1:6463/rpc?v=1",
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json",
						Origin = "https://discord.com"
					},
					Body = HttpService:JSONEncode({
						cmd = "INVITE_BROWSER",
						nonce = HttpService:GenerateGUID(false),
						args = { code = code }
					})
				})
			end)
		end)
		Evenesce:Notification({
			Name = "Discord",
			Description = copied and "Invite copied. If Discord didn't open, paste it in your browser." or link,
			Duration = 7
		})
	end
	window.AskDiscord = function()
		if items.Ask then
			return
		end

		local WIDTH, HEIGHT = 312, 172
		local BLUE, BLUER = rgb(88, 101, 242), rgb(106, 118, 250)
		local veil = Box({
			Parent = items.MainFrame.Instance,
			Transparency = 0.3,
			Pos = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			Color = "Background",
			Round = 7,
			Z = 88
		})
		local block = Hit(veil.Instance, 89)
		local card = Box({
			Parent = items.MainFrame.Instance,
			Anchor = Vector2.new(0.5, 0.5),
			Pos = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(WIDTH, HEIGHT),
			Color = "Section",
			Round = 8,
			Rim = true,
			Z = 90
		})
		local wall = Hit(card.Instance, 91)
		local ticked = false

		items.Ask = card
		Label({
			Parent = card.Instance,
			Text = "Join the Discord",
			TextSize = 18,
			Strong = true,
			Pos = UDim2.fromOffset(20, 16),
			Size = UDim2.new(1, -64, 0, 24),
			Z = 92
		})
		Label({
			Parent = card.Instance,
			Text = "Updates and help are in there.",
			TextSize = 14,
			Pos = UDim2.fromOffset(20, 41),
			Size = UDim2.new(1, -40, 0, 20),
			Color = "DimText",
			Z = 92
		})

		local close = IconButton({
			Parent = card.Instance,
			Icon = "x",
			Anchor = Vector2.new(1, 0.5),
			Pos = UDim2.new(1, -18, 0, 28),
			Size = UDim2.fromOffset(16, 16),
			Z = 94
		})
		local row = Box({
			Parent = card.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(20, 78),
			Size = UDim2.fromOffset(150, 24),
			Z = 92
		})
		local box = Box({
			Parent = row.Instance,
			Pos = UDim2.fromOffset(0, 4),
			Size = UDim2.fromOffset(16, 16),
			Color = "Element",
			Round = 4,
			Rim = "DimText",
			Z = 92
		})
		local tick = Icon({
			Parent = box.Instance,
			Icon = "check",
			Anchor = Vector2.new(0.5, 0.5),
			Pos = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(12, 12),
			Color = "CheckColor",
			Transparency = 1,
			Z = 93
		})
		local words = Label({
			Parent = row.Instance,
			Text = "Stop telling me",
			TextSize = 14,
			Pos = UDim2.fromOffset(25, -1),
			Size = UDim2.new(1, -25, 1, 0),
			Color = "DimText",
			Z = 92
		})
		local rowHit = Hit(row.Instance, 94)
		local face = Box({
			Parent = card.Instance,
			Pos = UDim2.fromOffset(20, 114),
			Size = UDim2.new(1, -40, 0, 38),
			RawColor = BLUE,
			Round = 6,
			Z = 92
		})
		local inside = Box({
			Parent = face.Instance,
			Transparency = 1,
			Size = UDim2.fromScale(1, 1),
			Z = 92
		})

		Evenesce:Create("UIListLayout", {
			Parent = inside.Instance,
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 9)
		})

		local logo = Evenesce:Create("ImageLabel", {
			Parent = inside.Instance,
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(20, 20),
			ScaleType = Enum.ScaleType.Fit,
			LayoutOrder = 1,
			Visible = false,
			ZIndex = 93,
			BorderSizePixel = 0
		})
		local join = Label({
			Parent = inside.Instance,
			Text = "Join",
			Strong = true,
			Size = UDim2.new(0, 0, 1, 0),
			Auto = Enum.AutomaticSize.X,
			Order = 2,
			Z = 93
		})

		Evenesce:Create("UIPadding", {
			Parent = join.Instance,
			PaddingBottom = UDim.new(0, 2)
		})

		join:ChangeItemTheme({ TextColor3 = function()
			return Color3.new(1, 1, 1)
		end })
		join.Instance.TextColor3 = Color3.new(1, 1, 1)
		pcall(function()
			logo.Instance.Image = DiscordMark()
			logo.Instance.Visible = logo.Instance.Image ~= ""
		end)

		local joinHit = Hit(face.Instance, 94)

		joinHit:OnHover(function()
			Evenesce:Tween({ BackgroundColor3 = BLUER }, nil, face.Instance)
		end, function()
			Evenesce:Tween({ BackgroundColor3 = BLUE }, nil, face.Instance)
		end)
		rowHit:OnHover(function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme.Text }, nil, words.Instance)
		end, function()
			Evenesce:Tween({ TextColor3 = Evenesce.Theme[ticked and "Text" or "DimText"] }, nil, words.Instance)
		end)
		rowHit:Connect("MouseButton1Down", function()
			ticked = not ticked
			Evenesce:StampResting(tick.Instance, "ImageTransparency", ticked and 0 or 1)
			Evenesce:Tween({ ImageTransparency = ticked and 0 or 1 }, nil, tick.Instance)
			Tint(box, "BackgroundColor3", ticked and "Accent" or "Element")
			Tint(box.Rim, "Color", ticked and "Accent" or "DimText")
			Tint(words, "TextColor3", ticked and "Text" or "DimText")
			Remember("NoDiscord", ticked)

			if window.AskRow then
				window.AskRow:Show(not ticked)
			end
		end)

		local function leave()
			if items.Ask ~= card then
				return
			end

			items.Ask = nil
			card:FadeDescendants(false, function()
				card.Instance:Destroy()
			end)
			veil:FadeDescendants(false, function()
				veil.Instance:Destroy()
			end)
		end

		window.CloseAsk = leave
		close:Connect("MouseButton1Down", leave)
		block:Connect("MouseButton1Down", leave)
		joinHit:Connect("MouseButton1Down", function()
			leave()
			window:JoinDiscord()
		end)
		veil:FadeDescendants(true)
		card:FadeDescendants(true)
	end
	window.Discord = options.Discord == nil and DiscordInvite or options.Discord
	Evenesce:Thread(function()
		task.wait(0.55)

		if options.Discord ~= false and not Memory.NoDiscord then
			window:AskDiscord()
		end
	end)
	window:UpdateHeader(false)

	return window
end
Evenesce.GlobalChat = function(self, params)
	if type(self) == "table" and self ~= Evenesce and type(rawget(self, "GlobalChat")) == "function" then
		return self:GlobalChat(params)
	end

	local window = Evenesce.Windows[#Evenesce.Windows]

	return window and window:GlobalChat(params) or nil
end
Evenesce:Connect(RunService.Heartbeat, function()
	if Evenesce.ThemeDirty then
		Evenesce.ThemeDirty = false
		Evenesce:ApplyThemeInstant()
	end
end)
getgenv().Evenesce = Evenesce

return Evenesce

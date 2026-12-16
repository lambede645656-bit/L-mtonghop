local TenHub = "TÙNG LÂM HUB"
local TenTacGia = "Made by Tùng Lâm"

-- Thay đổi ID ảnh Roblox của bạn vào đây (mặc định là icon Spirit / Linh hồn)
local AvatarAssetId = "rbxassetid://13589417834" -- Bạn có thể đổi sang ID ảnh của bạn tùy ý

local function FixLagNhe()
	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)
	pcall(function()
		local Lighting = game:GetService("Lighting")
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 9e9
		Lighting.Brightness = 1
		for _, v in ipairs(Lighting:GetChildren()) do
			if v:IsA("PostEffect") or v:IsA("Atmosphere") then
				v:Destroy()
			end
		end
	end)
	pcall(function()
		local Terrain = workspace:FindFirstChildOfClass("Terrain")
		if Terrain then
			Terrain.WaterWaveSize = 0
			Terrain.WaterWaveSpeed = 0
			Terrain.WaterReflectance = 0
			Terrain.WaterTransparency = 0.8
		end
	end)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = TenHub,
			Text = "Đã bật Fix Lag Nhẹ!",
			Duration = 3
		})
	end)
end

local function FixLagManh()
	FixLagNhe()
	pcall(function()
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.Material = Enum.Material.SmoothPlastic
				obj.Reflectance = 0
				obj.CastShadow = false
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				obj:Destroy()
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
				obj.Enabled = false
			elseif obj:IsA("Explosion") then
				obj:Destroy()
			end
		end
	end)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = TenHub,
			Text = "Đã bật Fix Lag Mạnh (Tối ưu FPS)!",
			Duration = 3
		})
	end)
end

-- Danh sách tổng hợp (Fix Lag -> Không key -> Key/Cấu hình)
local DanhSachScript = {
	{
		Ten = "Fix Lag Nhẹ (Giữ Map)",
		Tag = "Fix Lag • FPS",
		Run = FixLagNhe
	},
	{
		Ten = "Fix Lag Mạnh (Xóa Trang Trí)",
		Tag = "Fix Lag • Boost",
		Run = FixLagManh
	},
	{
		Ten = "Redz Hub - Update 30",
		Tag = "No Key • Blox Fruits",
		Run = function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Redz/update30.luau"))()
		end
	},
	{
		Ten = "Gravity Hub - Main",
		Tag = "No Key • Blox Fruits",
		Run = function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/Main.lua"))()
		end
	},
	{
		Ten = "Black Hub",
		Tag = "No Key • Blox Fruits",
		Run = function()
			loadstring(game:HttpGet("https://auradt.site/script=blackhub"))()
		end
	},
	{
		Ten = "Lootora Hub",
		Tag = "No Key • Blox Fruits",
		Run = function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/ntduong16042009-oss/Lootora/refs/heads/main/LootoraHub.lua"))()
		end
	},
	{
		Ten = "Duck Hub",
		Tag = "No Key • Blox Fruits",
		Run = function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/duczsitink/DUCKHUB/refs/heads/main/main.lua"))()
		end
	},
	{
		Ten = "Gravity Hub - Premium",
		Tag = "Key / Config",
		Run = function()
			getgenv().GravityHub = {
				Key = "",
				Team = "Pirates",
				Color = "Red",
				SaveSetting = false,
				AutoExecute = false
			}
			loadstring(game:HttpGet("https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/MainPremium.lua"))()
		end
	},
	{
		Ten = "Real Kid Hub",
		Tag = "Key / BF",
		Run = function()
			getgenv().Key = ""
			loadstring(game:HttpGet("https://raw.githubusercontent.com/realkidhub/realkid/refs/heads/main/main.lua"))()
		end
	}
}

pcall(function()
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = TenHub,
		Text = TenTacGia .. " • " .. tostring(#DanhSachScript) .. " mục đã tải",
		Duration = 4
	})
end)

local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("TungLamHubRedGrid") then
	CoreGui.TungLamHubRedGrid:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TungLamHubRedGrid"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

-- Khung chính tông đỏ - đen
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 10, 12)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -155, 0.5, -155)
MainFrame.Size = UDim2.new(0, 310, 0, 310)
MainFrame.Active = true
MainFrame.Draggable = true

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local MainGradient = Instance.new("UIGradient")
MainGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 12, 16)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(15, 10, 13)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 11, 16))
})
MainGradient.Rotation = 45
MainGradient.Parent = MainFrame

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(239, 68, 68)
MainStroke.Thickness = 1.8

-- Thanh tiêu đề
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(29, 13, 18)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 46)

Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local TopFix = Instance.new("Frame")
TopFix.Parent = TopBar
TopFix.BackgroundColor3 = Color3.fromRGB(29, 13, 18)
TopFix.BorderSizePixel = 0
TopFix.Position = UDim2.new(0, 0, 0.65, 0)
TopFix.Size = UDim2.new(1, 0, 0.35, 0)

local Divider = Instance.new("Frame")
Divider.Parent = MainFrame
Divider.BackgroundColor3 = Color3.fromRGB(185, 28, 28)
Divider.BorderSizePixel = 0
Divider.Position = UDim2.new(0.04, 0, 0, 46)
Divider.Size = UDim2.new(0.92, 0, 0, 1)

-- Avatar tròn góc trái
local TopAvatar = Instance.new("ImageLabel")
TopAvatar.Name = "TopAvatar"
TopAvatar.Parent = TopBar
TopAvatar.BackgroundColor3 = Color3.fromRGB(36, 14, 20)
TopAvatar.Position = UDim2.new(0, 10, 0.5, -17)
TopAvatar.Size = UDim2.new(0, 34, 0, 34)
TopAvatar.Image = AvatarAssetId
TopAvatar.ScaleType = Enum.ScaleType.Crop
Instance.new("UICorner", TopAvatar).CornerRadius = UDim.new(1, 0)

local AvatarStroke = Instance.new("UIStroke", TopAvatar)
AvatarStroke.Color = Color3.fromRGB(239, 68, 68)
AvatarStroke.Thickness = 1.4

-- Tên và dòng phụ (dời sang phải nhường chỗ cho Avatar)
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 52, 0, 4)
TitleLabel.Size = UDim2.new(0.52, 0, 0, 20)
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.Text = TenHub
TitleLabel.TextColor3 = Color3.fromRGB(248, 113, 113)
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local SubLabel = Instance.new("TextLabel")
SubLabel.Parent = TopBar
SubLabel.BackgroundTransparency = 1
SubLabel.Position = UDim2.new(0, 52, 0, 23)
SubLabel.Size = UDim2.new(0.52, 0, 0, 16)
SubLabel.Font = Enum.Font.Gotham
SubLabel.Text = TenTacGia .. " • " .. tostring(#DanhSachScript) .. " Mục"
SubLabel.TextColor3 = Color3.fromRGB(203, 160, 166)
SubLabel.TextSize = 10
SubLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Nút thu gọn (-)
local MinBtn = Instance.new("TextButton")
MinBtn.Parent = TopBar
MinBtn.BackgroundColor3 = Color3.fromRGB(54, 20, 27)
MinBtn.Position = UDim2.new(1, -64, 0.5, -12)
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(254, 202, 202)
MinBtn.TextSize = 16
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

-- Nút đóng (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TopBar
CloseBtn.BackgroundColor3 = Color3.fromRGB(185, 28, 28)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -12)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- NÚT TRÒN THU GỌN NỔI (Có Avatar Spirit và viền phát sáng)
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.Visible = false
ToggleButton.BackgroundColor3 = Color3.fromRGB(22, 11, 15)
ToggleButton.Position = UDim2.new(0.03, 0, 0.2, 0)
ToggleButton.Size = UDim2.new(0, 48, 0, 48)
ToggleButton.Image = AvatarAssetId
ToggleButton.ScaleType = Enum.ScaleType.Crop
ToggleButton.Active = true
ToggleButton.Draggable = true

local ToggleCorner = Instance.new("UICorner", ToggleButton)
ToggleCorner.CornerRadius = UDim.new(1, 0)

local ToggleStroke = Instance.new("UIStroke", ToggleButton)
ToggleStroke.Color = Color3.fromRGB(239, 68, 68)
ToggleStroke.Thickness = 2

-- Chữ nhỏ "TL" phát sáng dưới nút tròn
local MiniBadge = Instance.new("TextLabel")
MiniBadge.Parent = ToggleButton
MiniBadge.BackgroundColor3 = Color3.fromRGB(185, 28, 28)
MiniBadge.Position = UDim2.new(0.5, -14, 1, -12)
MiniBadge.Size = UDim2.new(0, 28, 0, 14)
MiniBadge.Font = Enum.Font.GothamBlack
MiniBadge.Text = "TL"
MiniBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
MiniBadge.TextSize = 9
Instance.new("UICorner", MiniBadge).CornerRadius = UDim.new(0, 4)

MinBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
	ToggleButton.Visible = true
end)

ToggleButton.MouseButton1Click:Connect(function()
	ToggleButton.Visible = false
	MainFrame.Visible = true
end)

CloseBtn.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

-- Ô tìm kiếm tên script
local SearchBox = Instance.new("TextBox")
SearchBox.Name = "SearchBox"
SearchBox.Parent = MainFrame
SearchBox.BackgroundColor3 = Color3.fromRGB(26, 12, 16)
SearchBox.BorderSizePixel = 0
SearchBox.Position = UDim2.new(0.04, 0, 0, 54)
SearchBox.Size = UDim2.new(0.92, 0, 0, 32)
SearchBox.Font = Enum.Font.Gotham
SearchBox.PlaceholderText = "Tìm tên script hoặc Fix Lag..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(160, 115, 122)
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(254, 242, 242)
SearchBox.TextSize = 12
SearchBox.ClearTextOnFocus = false
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 8)

local SearchStroke = Instance.new("UIStroke", SearchBox)
SearchStroke.Color = Color3.fromRGB(153, 27, 27)
SearchStroke.Thickness = 1

-- Danh sách script có thể cuộn
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0.04, 0, 0, 93)
ScrollFrame.Size = UDim2.new(0.92, 0, 1, -101)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(239, 68, 68)

local Layout = Instance.new("UIListLayout", ScrollFrame)
Layout.Padding = UDim.new(0, 7)
Layout.SortOrder = Enum.SortOrder.LayoutOrder

local Cards = {}

for i, item in ipairs(DanhSachScript) do
	local Card = Instance.new("Frame")
	Card.Parent = ScrollFrame
	Card.BackgroundColor3 = Color3.fromRGB(27, 14, 18)
	Card.BorderSizePixel = 0
	Card.Size = UDim2.new(1, 0, 0, 42)
	Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 9)

	local CardStroke = Instance.new("UIStroke", Card)
	CardStroke.Color = Color3.fromRGB(127, 29, 29)
	CardStroke.Thickness = 1

	local NameText = Instance.new("TextLabel")
	NameText.Parent = Card
	NameText.BackgroundTransparency = 1
	NameText.Position = UDim2.new(0, 10, 0, 3)
	NameText.Size = UDim2.new(0.66, -10, 0, 20)
	NameText.Font = Enum.Font.GothamBold
	NameText.Text = tostring(i) .. ". " .. item.Ten
	NameText.TextColor3 = Color3.fromRGB(254, 242, 242)
	NameText.TextSize = 13
	NameText.TextXAlignment = Enum.TextXAlignment.Left
	NameText.TextTruncate = Enum.TextTruncate.AtEnd

	local TagText = Instance.new("TextLabel")
	TagText.Parent = Card
	TagText.BackgroundTransparency = 1
	TagText.Position = UDim2.new(0, 10, 0, 22)
	TagText.Size = UDim2.new(0.66, -10, 0, 15)
	TagText.Font = Enum.Font.Gotham
	TagText.Text = item.Tag or "Script"
	TagText.TextColor3 = Color3.fromRGB(180, 120, 128)
	TagText.TextSize = 11
	TagText.TextXAlignment = Enum.TextXAlignment.Left

	local RunBtn = Instance.new("TextButton")
	RunBtn.Parent = Card
	RunBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
	RunBtn.Position = UDim2.new(0.68, 0, 0.5, -13)
	RunBtn.Size = UDim2.new(0.29, 0, 0, 26)
	RunBtn.Font = Enum.Font.GothamBold
	RunBtn.Text = "CHẠY"
	RunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	RunBtn.TextSize = 11
	Instance.new("UICorner", RunBtn).CornerRadius = UDim.new(0, 7)

	RunBtn.MouseButton1Click:Connect(function()
		RunBtn.Text = "ĐANG MỞ"
		RunBtn.BackgroundColor3 = Color3.fromRGB(22, 163, 74)
		CardStroke.Color = Color3.fromRGB(34, 197, 94)
		task.wait(0.35)
		ScreenGui:Destroy()
		if item.Run then
			item.Run()
		elseif item.Link then
			loadstring(game:HttpGet(item.Link))()
		end
	end)

	table.insert(Cards, {
		Frame = Card,
		SearchHaystack = string.lower(item.Ten .. " " .. (item.Tag or ""))
	})
end

local function UpdateCanvasSize()
	ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 8)
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
	local query = string.lower(SearchBox.Text)
	query = string.match(query, "^%s*(.-)%s*$") or ""
	local matchedCount = 0

	for _, entry in ipairs(Cards) do
		local isMatch = (query == "") or (string.find(entry.SearchHaystack, query, 1, true) ~= nil)
		entry.Frame.Visible = isMatch
		if isMatch then
			matchedCount += 1
		end
	end

	SubLabel.Text = TenTacGia .. " • " .. tostring(matchedCount) .. "/" .. tostring(#DanhSachScript) .. " Mục"
	task.defer(UpdateCanvasSize)
end)

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvasSize)
UpdateCanvasSize()

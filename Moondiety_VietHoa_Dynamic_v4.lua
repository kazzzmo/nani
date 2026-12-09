--[[
    Moondiety Hub • Việt Hoá Dynamic  —  Giao diện v4
    Lớp dịch giao diện cho hub, KHÔNG sửa logic gốc.

    v4 — giữ nguyên code cũ (từ điển + bộ dịch + kéo thả + lưu trạng thái),
         đổi loader sang Moondiety, nâng cấp toàn bộ animation:

      • Thanh trượt vào bằng Back easing + UIScale pop
      • Gradient chảy liên tục trên cục VI/EN (shimmer loop)
      • Cục VI/EN trượt có squash & stretch, overshoot nhẹ
      • Glow phía sau "thở" theo nhịp, viền thanh sáng tối luân phiên
      • Ripple lan toả khi bấm bất kỳ nút nào
      • Nút DỊCH: đổi màu mượt + nháy sáng mỗi lần bật/tắt
      • Toast trượt lên + phóng nhẹ + tự mờ dần
      • Thu nhỏ / mở rộng morph kích thước có độ nảy
      • Hover chuyển màu mượt thay vì đổi tức thì
      • Vệt sáng quét ngang thanh mỗi ~6 giây
      • RightShift: ẩn/hiện cả thanh bằng animation trượt

    Nhận diện hub: quét mọi ScreenGui mới (theo tên hoặc theo từ khoá
    trong từ điển) nên không phụ thuộc tên GUI của bản loader nào.
--]]

local Players      = game:GetService('Players')
local CoreGui      = game:GetService('CoreGui')
local TweenService = game:GetService('TweenService')
local UIS          = game:GetService('UserInputService')

--====================== CONFIG ======================--
local Config = {
    StartInVietnamese = true,
    StartActive       = true,                          -- bật dịch ngay khi chạy
    Hotkey            = Enum.KeyCode.RightControl,     -- đổi nhanh VI <-> EN
    HideKey           = Enum.KeyCode.RightShift,       -- ẩn / hiện cả thanh
    Accent            = Color3.fromRGB(96, 126, 255),
    Accent2           = Color3.fromRGB(168, 92, 255),
    OnColor           = Color3.fromRGB(120, 255, 190),
    OffColor          = Color3.fromRGB(255, 130, 140),
    BarWidth          = 286,
    BarHeight         = 40,
    PillSize          = 42,
    AnimSpeed         = 1,                             -- 0.6 = nhanh hơn, 1.4 = chậm hơn
    SaveFile          = 'MoondietyVietHoa_v4.txt',
    LoaderURL         = 'https://moondiety.com/loader',
}
--====================================================--

local SP = Config.AnimSpeed or 1

local playerGui = Players.LocalPlayer:WaitForChild('PlayerGui')
local env = getgenv and getgenv() or _G
if env.MoondietyTranslationCleanup then pcall(env.MoondietyTranslationCleanup) end
if env.MatrixTranslationCleanup then pcall(env.MatrixTranslationCleanup) end

local roots = { playerGui, CoreGui }
if gethui then
    local ok, h = pcall(gethui)
    if ok and h and h ~= CoreGui and h ~= playerGui then table.insert(roots, h) end
end

--====================== TỪ ĐIỂN ======================--
local dict = {
['Info And Status']='Thông tin và trạng thái', ['Farming']='Cày cuốc', ['Setting']='Cài đặt', ['Fishing']='Câu cá', ['Quest And Item']='Nhiệm vụ và vật phẩm', ['Sea Event']='Sự kiện biển', ['Volcano Event']='Sự kiện núi lửa', ['Mirage And Race']='Đảo bí ẩn và tộc', ['Stats And Esp']='Chỉ số và ESP', ['Fruit And Raid']='Trái ác quỷ và Raid', ['Local Player']='Nhân vật', ['Teleport']='Dịch chuyển', ['Shopping']='Cửa hàng', ['Miscellaneous']='Khác', ['Dojo']='Võ đường', ['Droco Trial']='Thử thách Draco', ['Volcano Crafting']='Chế tạo núi lửa', ['Prehistoric Island']='Đảo tiền sử', ['Mirage Island']='Đảo bí ẩn', ['FullMoon Status']='Trạng thái trăng tròn', ['Races V2 And V3']='Tộc V2 và V3', ['Trial Race V4']='Thử thách tộc V4', ['Stats']='Chỉ số', ['Stats Value']='Số điểm cộng', ['Fruit']='Trái ác quỷ', ['Stock Fruit']='Trái đang bán', ['Advance Fruit Stock']='Kho trái nâng cao', ['Normal Fruit Stock']='Kho trái thường', ['Error while retrieving data.']='Lỗi khi lấy dữ liệu.', ['Raid']='Đột kích', ['Dungeon']='Hầm ngục', ['Combat']='Chiến đấu', ['Quest Player']='Nhiệm vụ người chơi', ['Local Player Setting']='Cài đặt nhân vật', ['Sea']='Biển', ['Island']='Đảo', ['Portal']='Cổng', ['Shop']='Cửa hàng', ['Fighting Style']='Võ thuật', ['Accessories']='Phụ kiện', ['Weapon']='Vũ khí', ['Fragment']='Mảnh vỡ', ['Server']='Máy chủ', ['GUI']='Giao diện', ['Boost FPS']='Tăng FPS', ['Other']='Khác', ['ChangeBusoStage']='Đổi cấp Haki vũ trang', ['Turn on Time']='Bật thời gian đã chọn', ['Turn on increase Boats']='Bật tăng tốc thuyền', ['Turn on Low CPU']='Giảm tải CPU', ['Turn on Fast Mode']='Bật chế độ nhanh', ['Turn on RTX Mode']='Bật chế độ RTX', ['Turn on Full Bright']='Bật sáng tối đa', ['Remove Sky Fog']='Xóa sương mù', ['Rain Fruits (Client)']='Mưa trái ác quỷ (hiển thị cục bộ)', ['Set Pirate Team']='Chọn phe hải tặc', ['Set Marine Team']='Chọn phe hải quân', ['Unlock All Portals']='Mở tất cả cổng', ['Select Haki States']='Chọn cấp Haki', ['Turn on Walk on Water']='Bật đi trên nước', ['Turn on Ice Walk']='Bật đi trên băng', ['Disable Leader Board GUI']='Ẩn bảng xếp hạng', ['Redeem All Codes']='Nhập tất cả code', ['Rejoin Server']='Vào lại máy chủ', ['Hop Server']='Đổi máy chủ', ['Hop to Lowest Players']='Đổi sang máy chủ ít người nhất', ['Hop to Lowest Pings Server']='Đổi sang máy chủ ping thấp nhất', ['Input Job Id']='Nhập Job ID', ['Copy Job ID']='Sao chép Job ID', ['Open Awakenings Expert']='Mở chuyên gia thức tỉnh', ['Open Title Selection']='Mở chọn danh hiệu', ['Dash No Cooldown']='Lướt không hồi chiêu', ['Enable Fly']='Bật bay', ['Speed Fly Mode']='Tốc độ bay', ['Ignore Same Teams']='Bỏ qua cùng phe', ['Accept Allies']='Chấp nhận đồng minh', ['Get Fruit In Inventory Below 1M']='Lấy trái dưới 1 triệu trong kho', ['Kill Aura']='Tự diệt quái xung quanh', ['Change Transparency can see']='Điều chỉnh độ trong suốt để dễ nhìn', ['Swap Drago Race']='Đổi tộc Draco', ['Look Moon + Auto V3']='Nhìn trăng và tự bật V3', ['Talk With Stone']='Nói chuyện với phiến đá', ['All Players On Server']='Tất cả người chơi trong máy chủ', ['Aimbot Status']='Trạng thái tự ngắm', ['Aimbot Method Skills']='Tự ngắm kỹ năng', ['Aimbot Camera Closet Players']='Tự ngắm người gần camera', ['Instance Energy [ INF ]']='Năng lượng vô hạn', ['Instance Soru [ INF ]']='Soru vô hạn', ['Instance Mink V3 [ INF ]']='Mink V3 vô hạn', ['Instance Observation Range [ INF ]']='Tầm quan sát vô hạn'
}

local phrases = {
{'Prehistoric Island','Đảo tiền sử'}, {'Mirage Island','Đảo bí ẩn'}, {'Dragon Eggs','trứng rồng'}, {'Dino Bones','xương khủng long'}, {'Volcanic Magnet','nam châm núi lửa'}, {'Volcano Event','sự kiện núi lửa'}, {'Dragon Dojo','võ đường rồng'}, {'Advanced Fruit Dealer','đại lý trái nâng cao'}, {'Highest Point','điểm cao nhất'}, {'Mirage Chest','rương đảo bí ẩn'}, {'Race Doors','cửa tộc'}, {'Temple of Time','đền thời gian'}, {'Ancient Clock','đồng hồ cổ'}, {'Ancient One','người cổ đại'}, {'Legendary Sword','kiếm huyền thoại'}, {'Haki Color','màu Haki'}, {'Sea Event Island','đảo sự kiện biển'}, {'Advanced Dealer','đại lý nâng cao'}, {'Player Quest','nhiệm vụ người chơi'}, {'Select Players','người chơi đã chọn'}, {'Blox Fruit','trái ác quỷ'}, {'Refund Stats','đặt lại chỉ số'}, {'Reroll Race','đổi tộc ngẫu nhiên'}, {'Safe Mode','chế độ an toàn'}, {'Next Island','đảo tiếp theo'}, {'Raid Chip','chip Raid'}, {'Microchip Law','chip Law'}, {'Tween To','di chuyển đến'}, {'Tween to','di chuyển đến'}, {'Teleport To','dịch chuyển đến'}, {'Teleport to','dịch chuyển đến'}, {'Auto','Tự động'}, {'Select','Chọn'}, {'Upgrade','nâng cấp'}, {'Collect','thu thập'}, {'Find','tìm'}, {'Start','bắt đầu'}, {'Complete','hoàn thành'}, {'Train','luyện'}, {'Craft','chế tạo'}, {'Buy','mua'}, {'Kill','tiêu diệt'}, {'Store','cất'}, {'Drop','thả'}, {'Random','quay ngẫu nhiên'}, {'Travel','đến'}, {'Teleport','dịch chuyển'}, {'Tween','di chuyển'}, {'Status','trạng thái'}, {'Esp','ESP'}, {'Player','người chơi'}, {'Chest','rương'}, {'Fruit','trái ác quỷ'}, {'Flower','hoa'}, {'Berry','quả mọng'}, {'Island','đảo'}, {'Melee','võ thuật'}, {'Swords','kiếm'}, {'Sword','kiếm'}, {'Gun','súng'}, {'Defense','phòng thủ'}, {'Gear','bánh răng'}, {'Pull Lever','kéo cần gạt'}, {'Look At Moon','nhìn trăng'}, {'Awakening','thức tỉnh'}, {'Enable','bật'}, {'Get','lấy'}, {'Reset','đặt lại'}, {'False','Không'}, {'True','Có'}, {'Moon','Trăng'}, {'Next Night','Đêm tiếp theo'}, {'Sea','Biển'}, {'Exit','lối thoát'}, {'Spectate','quan sát'}, {'Aim Method','cách ngắm'}, {'Time','thời gian'}, {'Open','mở'}, {'Farm','cày'}, {'Boss','boss'}, {'Mastery','thông thạo'}, {'Level','cấp độ'}, {'Attack','tấn công'}, {'Skill','kỹ năng'}, {'Skills','kỹ năng'}, {'Fast','nhanh'}, {'Speed','tốc độ'}, {'Boat','thuyền'}, {'Fishing','câu cá'}, {'Quest','nhiệm vụ'}, {'Material','nguyên liệu'}, {'Chest','rương'}, {'Hop','đổi máy chủ'}, {'Health','máu'}, {'Distance','khoảng cách'}, {'Weapon','vũ khí'}, {'Refresh','làm mới'}, {'Stop','dừng'}, {'Enable','bật'}, {'Disable','tắt'}, {'Patch','vá'}, {'After','sau'}, {'When','khi'}, {'All','tất cả'}, {'Method','phương thức'}, {'Human','người'}, {'Angel','thiên thần'}, {'FishMan','người cá'}, {'Black Leg','Hắc Cước'}, {'ElectricClaw','Vuốt Điện'}, {'DragonTalon','Long Trảo'}, {'Fishman Karate','Karate Người Cá'}, {'Buso','Haki vũ trang'}, {'Ken','Haki quan sát'}, {'Geppo','nhảy trên không'}, {'Soru','lướt nhanh'}
}

-- bỏ cụm trùng + ưu tiên cụm dài thay trước
do
    local seen, list = {}, {}
    for _, p in ipairs(phrases) do
        if p[1] and p[1] ~= '' and not seen[p[1]] then
            seen[p[1]] = true
            table.insert(list, p)
        end
    end
    table.sort(list, function(a, b) return #a[1] > #b[1] end)
    phrases = list
end

local lowerDict = {}
for k, v in pairs(dict) do
    local lk = string.lower(k)
    if lowerDict[lk] == nil then lowerDict[lk] = v end
end

--====================== DỊCH =========================--
local active = Config.StartActive
local vietnamese = Config.StartInVietnamese
local collapsed = false
local tracked = setmetatable({}, { __mode = 'k' })
local connections = {}
local transCache = {}
local cacheCount = 0

local function connect(signal, fn)
    if not signal then return end
    local c = signal:Connect(fn)
    table.insert(connections, c)
    return c
end

local function isWordChar(c)
    return c ~= '' and c:match('[%w_]') ~= nil
end

-- thay nguyên cụm, không thay khi nằm giữa một từ khác
local function replaceWord(s, from, to)
    local out, i, n = {}, 1, #from
    while true do
        local a, b = string.find(s, from, i, true)
        if not a then break end
        local before = a > 1 and s:sub(a - 1, a - 1) or ''
        local after = b < #s and s:sub(b + 1, b + 1) or ''
        if not isWordChar(before) and not isWordChar(after) then
            out[#out + 1] = s:sub(i, a - 1)
            out[#out + 1] = to
        else
            out[#out + 1] = s:sub(i, b)
        end
        i = b + 1
    end
    out[#out + 1] = s:sub(i)
    return table.concat(out)
end

local function translate(s)
    if type(s) ~= 'string' or s == '' then return s end
    local hit = transCache[s]
    if hit then return hit end

    local out = dict[s] or lowerDict[string.lower(s)]
    if not out then
        out = s
        for _, p in ipairs(phrases) do
            if string.find(out, p[1], 1, true) then
                out = replaceWord(out, p[1], p[2])
            end
        end
    end

    if cacheCount > 4000 then
        transCache = {}
        cacheCount = 0
    end
    transCache[s] = out
    cacheCount = cacheCount + 1
    return out
end

local function isText(o)
    return o:IsA('TextLabel') or o:IsA('TextButton') or o:IsA('TextBox')
end

local function apply(o, r)
    if not active or not o.Parent then return end
    local v = vietnamese and translate(r.original) or r.original
    if o.Text ~= v then
        r.writing = true
        o.Text = v
        r.writing = false
    end
end

local function track(o)
    if not isText(o) or o:IsA('TextBox') or tracked[o] then return end
    local r = { original = o.Text }
    tracked[o] = r
    connect(o:GetPropertyChangedSignal('Text'), function()
        if not r.writing then
            r.original = o.Text
            apply(o, r)
        end
    end)
    apply(o, r)
end

local function applyAll()
    for o, r in pairs(tracked) do
        pcall(apply, o, r)
    end
end

local function restoreAll()
    for o, r in pairs(tracked) do
        if o.Parent then
            pcall(function()
                if o.Text ~= r.original then o.Text = r.original end
            end)
        end
    end
end

--====================== HÀM ANIMATION ================--
local function tween(obj, t, style, dir, props)
    local tw = TweenService:Create(obj, TweenInfo.new((t or 0.25) * SP, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function ripple(btn, x, y)
    local r = Instance.new('Frame')
    r.AnchorPoint = Vector2.new(0.5, 0.5)
    r.Position = UDim2.fromOffset(x or btn.AbsoluteSize.X * 0.5, y or btn.AbsoluteSize.Y * 0.5)
    r.Size = UDim2.fromOffset(6, 6)
    r.BackgroundColor3 = Color3.new(1, 1, 1)
    r.BackgroundTransparency = 0.55
    r.BorderSizePixel = 0
    r.ZIndex = 9
    r.Parent = btn
    Instance.new('UICorner', r).CornerRadius = UDim.new(1, 0)
    TweenService:Create(r, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(70, 70),
        BackgroundTransparency = 1,
    }):Play()
    task.delay(0.55, function() if r then r:Destroy() end end)
end

--====================== GIAO DIỆN ====================--
local gui = Instance.new('ScreenGui')
gui.Name = 'MoondietyVietHoaUI'
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 100000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parented = pcall(function() gui.Parent = roots[#roots] end)
if not parented or not gui.Parent then gui.Parent = playerGui end

-- halo phát sáng phía sau thanh
local glow = Instance.new('Frame')
glow.Name = 'Glow'
glow.Size = UDim2.new(1, 18, 1, 18)
glow.Position = UDim2.fromOffset(-9, -9)
glow.BackgroundColor3 = Config.Accent
glow.BackgroundTransparency = 0.9
glow.BorderSizePixel = 0
glow.ZIndex = 0
glow.Parent = gui
Instance.new('UICorner', glow).CornerRadius = UDim.new(0, 27)

local bar = Instance.new('Frame')
bar.Name = 'Bar'
bar.Size = UDim2.fromOffset(Config.BarWidth, Config.BarHeight)
bar.AnchorPoint = Vector2.new(0.5, 0)
bar.Position = UDim2.new(0.5, 0, 0, 10)
bar.BackgroundColor3 = Color3.fromRGB(20, 22, 32)
bar.BorderSizePixel = 0
bar.ClipsDescendants = false
bar.Parent = gui
Instance.new('UICorner', bar).CornerRadius = UDim.new(0, 21)

local barGradient = Instance.new('UIGradient')
barGradient.Color = ColorSequence.new(Color3.fromRGB(30, 33, 49), Color3.fromRGB(17, 18, 27))
barGradient.Rotation = 90
barGradient.Parent = bar

local barStroke = Instance.new('UIStroke')
barStroke.Color = Color3.fromRGB(112, 126, 182)
barStroke.Transparency = 0.5
barStroke.Thickness = 1
barStroke.Parent = bar

local barScale = Instance.new('UIScale')
barScale.Scale = 1
barScale.Parent = bar

-- lớp cắt để vệt sáng không tràn ra ngoài thanh
local clipper = Instance.new('Frame')
clipper.Name = 'ShineLayer'
clipper.Size = UDim2.fromScale(1, 1)
clipper.BackgroundTransparency = 1
clipper.ClipsDescendants = true
clipper.ZIndex = 1
clipper.Parent = bar
Instance.new('UICorner', clipper).CornerRadius = UDim.new(0, 21)

local shine = Instance.new('Frame')
shine.Size = UDim2.fromOffset(58, Config.BarHeight)
shine.Position = UDim2.fromOffset(-90, 0)
shine.BackgroundColor3 = Color3.new(1, 1, 1)
shine.BackgroundTransparency = 1
shine.BorderSizePixel = 0
shine.Rotation = 16
shine.ZIndex = 1
shine.Parent = clipper
local shineGradient = Instance.new('UIGradient')
shineGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.84),
    NumberSequenceKeypoint.new(1, 1),
})
shineGradient.Parent = shine

-- glow bám theo thanh
do
    local function syncGlow()
        if not bar.Parent then return end
        local p, s = bar.AbsolutePosition, bar.AbsoluteSize
        glow.Position = UDim2.fromOffset(p.X - 9, p.Y - 9)
        glow.Size = UDim2.fromOffset(s.X + 18, s.Y + 18)
    end
    syncGlow()
    connect(bar:GetPropertyChangedSignal('AbsolutePosition'), syncGlow)
    connect(bar:GetPropertyChangedSignal('AbsoluteSize'), syncGlow)
end

-- cục trượt VI/EN
local indicator = Instance.new('Frame')
indicator.Name = 'Indicator'
indicator.Size = UDim2.fromOffset(58, 32)
indicator.Position = UDim2.fromOffset(24, 4)
indicator.BackgroundColor3 = Config.Accent
indicator.BorderSizePixel = 0
indicator.ZIndex = 3
indicator.Parent = bar
Instance.new('UICorner', indicator).CornerRadius = UDim.new(0, 16)

local indGradient = Instance.new('UIGradient')
indGradient.Color = ColorSequence.new(Config.Accent, Config.Accent2)
indGradient.Rotation = 0
indGradient.Parent = indicator

local indStroke = Instance.new('UIStroke')
indStroke.Color = Color3.fromRGB(180, 195, 255)
indStroke.Transparency = 0.75
indStroke.Thickness = 1
indStroke.Parent = indicator

-- tay nắm để kéo
local grip = Instance.new('TextButton')
grip.Name = 'Grip'
grip.Size = UDim2.fromOffset(14, 32)
grip.Position = UDim2.fromOffset(5, 4)
grip.BackgroundTransparency = 1
grip.Text = ''
grip.AutoButtonColor = false
grip.ZIndex = 5
grip.Parent = bar
for i = 1, 3 do
    local dot = Instance.new('Frame')
    dot.Size = UDim2.fromOffset(2, 2)
    dot.Position = UDim2.fromOffset(6, 12 + (i - 1) * 4)
    dot.BackgroundColor3 = Color3.fromRGB(110, 122, 158)
    dot.BorderSizePixel = 0
    dot.ZIndex = 5
    dot.Parent = grip
    Instance.new('UICorner', dot).CornerRadius = UDim.new(1, 0)
end

local function makeTab(text, x)
    local b = Instance.new('TextButton')
    b.Size = UDim2.fromOffset(58, 32)
    b.Position = UDim2.fromOffset(x, 4)
    b.BackgroundTransparency = 1
    b.Text = text
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.TextColor3 = Color3.fromRGB(150, 160, 190)
    b.AutoButtonColor = false
    b.ZIndex = 4
    b.Parent = bar
    return b
end

local vi = makeTab('VI', 24)
local en = makeTab('EN', 84)

-- NÚT DYNAMIC: bật / tắt dịch
local dynamicBtn = Instance.new('TextButton')
dynamicBtn.Name = 'DynamicButton'
dynamicBtn.Size = UDim2.fromOffset(104, 32)
dynamicBtn.Position = UDim2.fromOffset(148, 4)
dynamicBtn.BackgroundColor3 = Color3.fromRGB(28, 34, 44)
dynamicBtn.BackgroundTransparency = 0.15
dynamicBtn.BorderSizePixel = 0
dynamicBtn.Text = 'DỊCH • BẬT'
dynamicBtn.TextSize = 12
dynamicBtn.Font = Enum.Font.GothamBold
dynamicBtn.TextColor3 = Config.OnColor
dynamicBtn.AutoButtonColor = false
dynamicBtn.ZIndex = 4
dynamicBtn.Parent = bar
Instance.new('UICorner', dynamicBtn).CornerRadius = UDim.new(0, 14)

local dynStroke = Instance.new('UIStroke')
dynStroke.Color = Config.OnColor
dynStroke.Transparency = 0.6
dynStroke.Thickness = 1
dynStroke.Parent = dynamicBtn

-- nút thu nhỏ
local collapseBtn = Instance.new('TextButton')
collapseBtn.Name = 'Collapse'
collapseBtn.Size = UDim2.fromOffset(26, 32)
collapseBtn.Position = UDim2.fromOffset(254, 4)
collapseBtn.BackgroundTransparency = 1
collapseBtn.Text = '-'
collapseBtn.TextSize = 22
collapseBtn.Font = Enum.Font.GothamBold
collapseBtn.TextColor3 = Color3.fromRGB(125, 136, 170)
collapseBtn.AutoButtonColor = false
collapseBtn.ZIndex = 4
collapseBtn.Parent = bar

-- nút tròn khi thu nhỏ (NÚT THẬT, bấm là mở lại)
local pill = Instance.new('TextButton')
pill.Name = 'PillButton'
pill.Size = UDim2.fromScale(1, 1)
pill.Position = UDim2.fromOffset(0, 0)
pill.BackgroundColor3 = Config.Accent
pill.BorderSizePixel = 0
pill.Text = 'VI'
pill.TextSize = 14
pill.Font = Enum.Font.GothamBold
pill.TextColor3 = Color3.new(1, 1, 1)
pill.AutoButtonColor = false
pill.Visible = false
pill.ZIndex = 6
pill.Parent = bar
Instance.new('UICorner', pill).CornerRadius = UDim.new(1, 0)

local pillGradient = Instance.new('UIGradient')
pillGradient.Color = ColorSequence.new(Config.Accent, Config.Accent2)
pillGradient.Rotation = 45
pillGradient.Parent = pill

local pillStroke = Instance.new('UIStroke')
pillStroke.Color = Color3.fromRGB(190, 205, 255)
pillStroke.Transparency = 0.55
pillStroke.Thickness = 1
pillStroke.Parent = pill

-- chấm báo trạng thái dịch
local pillDot = Instance.new('Frame')
pillDot.Size = UDim2.fromOffset(10, 10)
pillDot.AnchorPoint = Vector2.new(1, 1)
pillDot.Position = UDim2.new(1, 2, 1, 2)
pillDot.BackgroundColor3 = Config.OnColor
pillDot.BorderSizePixel = 0
pillDot.ZIndex = 7
pillDot.Visible = false
pillDot.Parent = bar
Instance.new('UICorner', pillDot).CornerRadius = UDim.new(1, 0)

local toast = Instance.new('TextLabel')
toast.Name = 'Toast'
toast.Size = UDim2.fromOffset(250, 26)
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 1, 8)
toast.BackgroundColor3 = Color3.fromRGB(16, 18, 26)
toast.BackgroundTransparency = 1
toast.BorderSizePixel = 0
toast.Text = ''
toast.TextSize = 13
toast.Font = Enum.Font.GothamMedium
toast.TextColor3 = Color3.fromRGB(228, 234, 255)
toast.TextTransparency = 1
toast.ZIndex = 8
toast.Parent = bar
Instance.new('UICorner', toast).CornerRadius = UDim.new(0, 13)

local function colorTo(o, col, t)
    TweenService:Create(o, TweenInfo.new((t or 0.2) * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextColor3 = col,
    }):Play()
end

local function refreshColors()
    if vietnamese then
        vi.TextColor3 = Color3.new(1, 1, 1)
        en.TextColor3 = Color3.fromRGB(150, 160, 190)
    else
        vi.TextColor3 = Color3.fromRGB(150, 160, 190)
        en.TextColor3 = Color3.new(1, 1, 1)
    end
end

local function refreshPill()
    if active then
        pill.Text = vietnamese and 'VI' or 'EN'
        pillDot.BackgroundColor3 = Config.OnColor
        pill.TextColor3 = Color3.new(1, 1, 1)
    else
        pill.Text = 'OFF'
        pillDot.BackgroundColor3 = Config.OffColor
        pill.TextColor3 = Color3.fromRGB(200, 205, 220)
    end
end

local function refreshDynamic()
    dynamicBtn.Text = active and 'DỊCH • BẬT' or 'DỊCH • TẮT'
    dynamicBtn.TextColor3 = active and Config.OnColor or Config.OffColor
    dynStroke.Color = active and Config.OnColor or Config.OffColor
    dynamicBtn.BackgroundColor3 = active and Color3.fromRGB(28, 34, 44) or Color3.fromRGB(44, 28, 32)
end

--====================== LƯU / ĐỌC TRẠNG THÁI =========--
local function saveState()
    if not writefile then return end
    pcall(function()
        local p = bar.AbsolutePosition
        writefile(Config.SaveFile, table.concat({
            tostring(vietnamese), tostring(active), tostring(collapsed),
            tostring(math.floor(p.X)), tostring(math.floor(p.Y)),
        }, '|'))
    end)
end

local function loadState()
    if not (readfile and isfile) then return nil end
    local ok, data = pcall(function()
        if not isfile(Config.SaveFile) then return nil end
        return readfile(Config.SaveFile)
    end)
    if not ok or not data or data == '' then return nil end
    local viS, acS, miS, xS, yS = string.match(data, '([^|]*)|([^|]*)|([^|]*)|([^|]*)|([^|]*)')
    if not viS then return nil end
    return viS == 'true', acS == 'true', miS == 'true',
        tonumber(xS) or nil, tonumber(yS) or nil
end

--====================== TOAST ========================--
local toastTween
local toastToken = 0

local function showToast(msg)
    toast.Text = msg
    toastToken = toastToken + 1
    local token = toastToken
    if toastTween then pcall(function() toastTween:Cancel() end) end

    toast.Position = UDim2.new(0.5, 0, 1, 15)
    toast.TextTransparency = 1
    toast.BackgroundTransparency = 1

    toastTween = TweenService:Create(toast, TweenInfo.new(0.26 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 1, 8),
        TextTransparency = 0,
        BackgroundTransparency = 0.15,
    })
    toastTween:Play()

    task.delay(2.2, function()
        if token ~= toastToken then return end
        TweenService:Create(toast, TweenInfo.new(0.36 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 1, 15),
            TextTransparency = 1,
            BackgroundTransparency = 1,
        }):Play()
    end)
end

--====================== CHUYỂN NGÔN NGỮ ==============--
local animation

local function switch(v, silent)
    vietnamese = v
    if animation then pcall(function() animation:Cancel() end) end

    animation = TweenService:Create(indicator, TweenInfo.new(0.32 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.fromOffset(v and 24 or 84, 4),
    })
    animation:Play()

    -- squash & stretch lúc cục trượt đi
    local squash = TweenService:Create(indicator, TweenInfo.new(0.12 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(66, 30),
    })
    squash:Play()
    squash.Completed:Connect(function()
        TweenService:Create(indicator, TweenInfo.new(0.22 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(58, 32),
        }):Play()
    end)

    refreshColors()
    refreshPill()

    if active then applyAll() end
    if not silent then
        showToast(v and 'Đã chuyển sang Tiếng Việt' or 'Đã chuyển sang English')
    end
    saveState()
end

local function setActive(v, silent)
    active = v
    refreshDynamic()
    refreshPill()

    TweenService:Create(dynamicBtn, TweenInfo.new(0.22 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundColor3 = v and Color3.fromRGB(28, 34, 44) or Color3.fromRGB(44, 28, 32),
    }):Play()
    TweenService:Create(dynStroke, TweenInfo.new(0.22 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Color = v and Config.OnColor or Config.OffColor,
        Transparency = 0.25,
    }):Play()
    TweenService:Create(dynStroke, TweenInfo.new(0.4 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0.6,
    }):Play()

    if v then applyAll() else restoreAll() end
    if not silent then
        showToast(v and 'Đã bật dịch tiếng Việt' or 'Đã tắt dịch — trả về chữ gốc')
    end
    saveState()
end

--====================== THU NHỎ / MỞ RỘNG ============--
local function setCollapsed(v)
    collapsed = v
    TweenService:Create(bar, TweenInfo.new(0.3 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = v and UDim2.fromOffset(Config.PillSize, Config.PillSize)
                 or UDim2.fromOffset(Config.BarWidth, Config.BarHeight),
    }):Play()

    if v then
        grip.Visible = false
        vi.Visible = false
        en.Visible = false
        dynamicBtn.Visible = false
        collapseBtn.Visible = false
        indicator.Visible = false
        pill.Visible = true
        pillDot.Visible = true
        pill.TextTransparency = 1
        TweenService:Create(pill, TweenInfo.new(0.24 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            TextTransparency = 0,
        }):Play()
    else
        grip.Visible = true
        vi.Visible = true
        en.Visible = true
        dynamicBtn.Visible = true
        collapseBtn.Visible = true
        indicator.Visible = true
        pill.Visible = false
        pillDot.Visible = false
    end
    refreshPill()
    saveState()
end

--====================== KÉO THẢ + CANH MÀN HÌNH =====--
local dragging = false
local dragMoved = false
local dragStart
local dragOrigin

-- giữ thanh luôn nằm trong màn hình
local function clampBar()
    local view = gui.AbsoluteSize
    local size = bar.AbsoluteSize
    if view.X <= 0 or view.Y <= 0 then return end
    local p = bar.AbsolutePosition
    local minX, minY = 6, 6
    local maxX = math.max(minX, view.X - size.X - 6)
    local maxY = math.max(minY, view.Y - size.Y - 6)
    local nx = math.clamp(p.X, minX, maxX)
    local ny = math.clamp(p.Y, minY, maxY)
    if math.abs(nx - p.X) > 0.5 or math.abs(ny - p.Y) > 0.5 then
        bar.Position = UDim2.fromOffset(nx + size.X * 0.5, ny)
    end
end

local function startDrag(input)
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    dragging = true
    dragMoved = false
    local p = bar.AbsolutePosition
    dragStart = Vector2.new(input.Position.X, input.Position.Y)
    dragOrigin = Vector2.new(p.X, p.Y)
end

connect(grip.InputBegan, startDrag)
connect(pill.InputBegan, startDrag)
connect(bar.InputBegan, function(input)
    if collapsed then startDrag(input) end
end)

connect(UIS.InputChanged, function(input)
    if not dragging then return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local now = Vector2.new(input.Position.X, input.Position.Y)
    local d = now - dragStart
    if math.abs(d.X) > 3 or math.abs(d.Y) > 3 then dragMoved = true end
    local size = bar.AbsoluteSize
    bar.Position = UDim2.fromOffset(dragOrigin.X + d.X + size.X * 0.5, dragOrigin.Y + d.Y)
end)

connect(UIS.InputEnded, function(input)
    if not dragging then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
    dragging = false
    pcall(clampBar)
    if dragMoved then
        saveState()
        task.delay(0.08, function() dragMoved = false end)
    end
end)

--====================== ẨN / HIỆN THANH ==============--
local hidden = false
local lastPos = UDim2.new(0.5, 0, 0, 10)

local function setHidden(v)
    hidden = v
    if v then
        lastPos = bar.Position
        TweenService:Create(bar, TweenInfo.new(0.22 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 0, -60),
            BackgroundTransparency = 0.4,
        }):Play()
        TweenService:Create(barScale, TweenInfo.new(0.22 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Scale = 0.88,
        }):Play()
        task.delay(0.24, function()
            if hidden then
                bar.Visible = false
                glow.Visible = false
            end
        end)
    else
        bar.Visible = true
        glow.Visible = true
        bar.Position = UDim2.new(0.5, 0, 0, -60)
        bar.BackgroundTransparency = 0
        barScale.Scale = 0.88
        TweenService:Create(bar, TweenInfo.new(0.34 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = lastPos,
        }):Play()
        TweenService:Create(barScale, TweenInfo.new(0.34 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1,
        }):Play()
    end
end

--====================== SỰ KIỆN ======================--
connect(vi.Activated, function()
    if vietnamese then return end
    ripple(vi, 29, 16)
    switch(true)
end)

connect(en.Activated, function()
    if not vietnamese then return end
    ripple(en, 29, 16)
    switch(false)
end)

connect(dynamicBtn.Activated, function()
    ripple(dynamicBtn, 52, 16)
    setActive(not active)
end)

connect(collapseBtn.Activated, function()
    ripple(collapseBtn, 13, 16)
    setCollapsed(true)
end)

-- bấm nút tròn = mở lại (không phụ thuộc kéo thả)
connect(pill.Activated, function()
    if dragMoved then return end
    ripple(pill, 21, 21)
    setCollapsed(false)
end)

connect(vi.MouseEnter, function()
    if not collapsed and not vietnamese then colorTo(vi, Color3.fromRGB(210, 220, 250), 0.16) end
end)
connect(vi.MouseLeave, function() if not collapsed then refreshColors() end end)
connect(en.MouseEnter, function()
    if not collapsed and vietnamese then colorTo(en, Color3.fromRGB(210, 220, 250), 0.16) end
end)
connect(en.MouseLeave, function() if not collapsed then refreshColors() end end)
connect(dynamicBtn.MouseEnter, function()
    colorTo(dynamicBtn, Color3.new(1, 1, 1), 0.16)
end)
connect(dynamicBtn.MouseLeave, function() refreshDynamic() end)
connect(collapseBtn.MouseEnter, function()
    colorTo(collapseBtn, Color3.fromRGB(220, 228, 255), 0.16)
    TweenService:Create(collapseBtn, TweenInfo.new(0.16 * SP, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0,
    }):Play()
end)
connect(collapseBtn.MouseLeave, function()
    colorTo(collapseBtn, Color3.fromRGB(125, 136, 170), 0.16)
end)

connect(UIS.InputBegan, function(input, processed)
    if processed then return end
    if input.KeyCode == Config.Hotkey then
        switch(not vietnamese)
    elseif input.KeyCode == Config.HideKey then
        setHidden(not hidden)
    end
end)

--====================== NHẬN DIỆN HUB ================--
local targets = setmetatable({}, { __mode = 'k' })

local HINTS = { 'hub', 'moon', 'diety', 'loader', 'cheat', 'script', 'panel', 'menu' }

local function nameLooksHub(root)
    local n = string.lower(root.Name)
    for _, k in ipairs(HINTS) do
        if string.find(n, k, 1, true) then return true end
    end
    return false
end

local function textLooksHub(root)
    local hits = 0
    for _, obj in ipairs(root:GetDescendants()) do
        if isText(obj) and not obj:IsA('TextBox') then
            local t = obj.Text
            if t ~= '' and (dict[t] or lowerDict[string.lower(t)]) then
                hits = hits + 1
                if hits >= 2 then return true end
            end
        end
    end
    return false
end

local function attachRoot(root)
    if not root or root == gui or root.Name == gui.Name then return end
    if root.Name == 'MatrixLanguageSwitch' then return end
    if targets[root] then return end
    if not (nameLooksHub(root) or textLooksHub(root)) then return end

    targets[root] = true
    for _, obj in ipairs(root:GetDescendants()) do
        if isText(obj) then track(obj) end
    end
    connect(root.DescendantAdded, function(obj)
        if isText(obj) then
            task.defer(function()
                if active and obj.Parent then track(obj) end
            end)
        end
    end)
    if active then applyAll() end
    showToast('Đã nhận diện hub: ' .. root.Name)
end

local function scan()
    for _, root in ipairs(roots) do
        pcall(function()
            for _, obj in ipairs(root:GetDescendants()) do
                if obj:IsA('ScreenGui') then attachRoot(obj) end
            end
        end)
    end
end

for _, root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded, function(obj)
            if obj:IsA('ScreenGui') then
                task.defer(function() attachRoot(obj) end)
            elseif isText(obj) then
                task.defer(function()
                    if not active or not obj.Parent then return end
                    local r = obj:FindFirstAncestorWhichIsA('ScreenGui')
                    if r and targets[r] then track(obj) end
                end)
            end
        end)
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA('ScreenGui') then attachRoot(obj) end
        end
    end)
end

-- quét lại vài lần đầu, lỡ GUI của hub dựng chậm
task.spawn(function()
    for _ = 1, 12 do
        task.wait(1.5)
        if not gui or not gui.Parent then break end
        pcall(scan)
    end
end)

--====================== DỌN DẸP ======================--
env.MoondietyTranslationCleanup = function()
    active = false
    for _, c in ipairs(connections) do
        pcall(function() c:Disconnect() end)
    end
    connections = {}
    restoreAll()
    if gui then
        pcall(function() gui:Destroy() end)
        gui = nil
    end
end

--====================== KHỞI ĐỘNG ====================--
refreshColors()
refreshDynamic()
refreshPill()

local savedVI, savedActive, savedMini, savedX, savedY = loadState()

if savedX and savedY then
    bar.Position = UDim2.fromOffset(savedX + Config.BarWidth * 0.5, savedY)
else
    bar.Position = UDim2.new(0.5, 0, 0, -62)
    barScale.Scale = 0.85
    TweenService:Create(bar, TweenInfo.new(0.42 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0, 10),
    }):Play()
    TweenService:Create(barScale, TweenInfo.new(0.42 * SP, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1,
    }):Play()
end

-- glow thở
TweenService:Create(glow, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    BackgroundTransparency = 0.78,
    Size = UDim2.new(1, 24, 1, 24),
    Position = UDim2.fromOffset(-12, -12),
}):Play()

-- viền thanh nhấp nháy nhẹ
TweenService:Create(barStroke, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Transparency = 0.28,
}):Play()

-- gradient chảy trên cục VI/EN
TweenService:Create(indGradient, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Offset = Vector2.new(1, 0),
}):Play()
TweenService:Create(indStroke, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Transparency = 0.4,
}):Play()

-- chấm trạng thái nhấp nháy khi đang bật dịch
task.spawn(function()
    while gui and gui.Parent do
        if active and (collapsed or pillDot.Visible) then
            TweenService:Create(pillDot, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                BackgroundTransparency = 0.6,
            }):Play()
            task.wait(0.7)
            TweenService:Create(pillDot, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                BackgroundTransparency = 0,
            }):Play()
            task.wait(0.7)
        else
            task.wait(0.4)
        end
    end
end)

-- vệt sáng quét ngang thanh
task.spawn(function()
    while gui and gui.Parent do
        task.wait(6)
        if not collapsed and bar.Visible then
            shine.Position = UDim2.fromOffset(-90, 0)
            TweenService:Create(shine, TweenInfo.new(0.95, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                Position = UDim2.fromOffset(Config.BarWidth + 50, 0),
            }):Play()
        end
    end
end)

if savedVI ~= nil then
    switch(savedVI, true)
else
    switch(Config.StartInVietnamese, true)
end

if savedActive ~= nil and savedActive ~= Config.StartActive then
    setActive(savedActive, true)
end

if savedMini then
    setCollapsed(true)
end

-- canh lại vị trí sau khi màn hình ổn định + tự gắn lại nếu bị gỡ
task.delay(0.6, function()
    pcall(clampBar)
end)
task.spawn(function()
    for _ = 1, 600 do
        if not gui or gui.Parent then break end
        task.wait(1)
        pcall(function() gui.Parent = playerGui end)
    end
end)
if workspace.CurrentCamera then
    connect(workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'), function()
        task.delay(0.1, function() pcall(clampBar) end)
    end)
end

--====================== TẢI HUB ======================--
local success, err = pcall(function()
    loadstring(game:HttpGet(Config.LoaderURL))()
end)
if not success then warn('Moondiety Hub: ' .. tostring(err)) end

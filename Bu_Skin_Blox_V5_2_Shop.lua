-- BU SKIN BLOX 5.2 • Shop / VI + EN
-- Thử món mới trong bản sao riêng, giữ mẫu 3D cũ cho tới khi mẫu mới sẵn sàng.
-- Cài đặt > Tiện ích > Tải trước mẫu 3D. Tối đa 2 mẫu đang thấy, 1 ở chế độ nhẹ.
-- Chế độ siêu nhẹ tắt tải trước. Chỉ dùng các mẫu này khi chính bạn chọn.
-- V5.2 dùng chung tệp cài đặt V5. Không cần chạy cả hai phiên bản.
-- Mẫu đầy đủ cùng rig ưu tiên hình học tại máy. Có thể tắt trong Tiện ích.
-- Ảnh tạm lấy từ thẻ đã chọn. Chỉ áp dụng khi có mẫu 3D.
-- Tối đa 4 mẫu gần đây (nhẹ 2, siêu nhẹ 1). Hồ sơ ngoài máy chủ giữ 45 giây.
-- Tiện ích > Dọn bộ đệm để cập nhật hồ sơ ngay.
-- Tất cả mô hình và animation chỉ vẽ trong ViewportFrame trên máy bạn.
-- Chọn mẫu > Động tác / Hiệu ứng > Áp dụng. Nút Gốc luôn gỡ lớp đã mặc.
-- Bấm giữ nút nổi để mở vòng chọn nhanh. F8 khôi phục. Show chỉ chạy trong Studio.
-- Không tự đổi trang phục đang mặc theo giờ. Không mua, không ghi lên avatar tài khoản.
-- Dữ liệu riêng theo tài khoản. Đọc bản V3 khi chưa có V5. Skin Code là JSON dữ liệu, không chạy mã.

-- DÙNG NHANH
-- 1. Động tác > Mẫu có 12 động tác tự dựng. Emote và Gói tìm trong Shop Roblox.
--    Gói > chọn gói > Tốc độ để thử từng trạng thái. Chọn Dừng để bỏ động tác.
--    Ghép từng animation > chọn trạng thái > nhập ID > Gán. Lưu vào mục động tác.
-- 2. Hiệu ứng > chạm vào từng hiệu ứng để chuyển kiểu. Có thể bật cùng lúc.
--    Phụ kiện > chọn món đang thử > chỉnh vị trí, cỡ, xoay hoặc lắc.
-- 3. Nhấn Áp dụng sau khi xem thử. ☆ Lưu dưới mẫu để lưu bộ kèm hiệu ứng.
-- 4. Bộ sưu tập > ••• để đổi tên, gắn thẻ hoặc gán ô. Mở Quản lý để nhập Skin Code.
-- 5. Studio > Fashion Show > chọn 5–20 bộ, bấm Diễn. Chạm để đóng.
--    Studio Pro đặt khung quay, góc, phông xanh. Dùng trình quay màn hình của máy.
-- 6. Menu ≡ tìm chức năng. Ưu tiên Chế độ siêu nhẹ trên máy yếu.
-- Dữ liệu Shop, clip, giá và outfit có thể thiếu nếu Roblox từ chối truy cập.
-- Hồ sơ công khai dùng GET avatar.roblox.com. Không cần mật khẩu hoặc cookie.
-- Có thể bỏ quyền ghi tệp. Khi đó các mục đã lưu chỉ tồn tại trong phiên.
local Players = game:GetService("Players")
local Tween = game:GetService("TweenService")
local Input = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local me = Players.LocalPlayer
if not me then return end
local pg = me:WaitForChild("PlayerGui",15)
if not pg then warn("[Bu Skin Blox] Hãy đợi vào game rồi chạy lại.") return end
local guiName = "RubuWardrobeLocal_V1"
local old = pg:FindFirstChild(guiName)
if old then
    local stop = old:FindFirstChild("StopWardrobe")
    if stop and stop:IsA("BindableEvent") then
        stop:Fire()
        task.wait()
    end
    if old.Parent then old:Destroy() end
end
local gui=Instance.new("ScreenGui")
gui.Name=guiName
gui.ResetOnSpawn=false
gui.DisplayOrder=81
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local shutdown=Instance.new("BindableEvent")
shutdown.Name="StopWardrobe"
shutdown.Parent=gui
local alive=true
local links={}
local function listen(event,fn)
    table.insert(links,event:Connect(fn))
end
gui.Parent=pg
local rgb = Color3.fromRGB
local px = UDim2.fromOffset
local center = Vector2.new(0.5,0.5)
local full = UDim2.fromScale(1,1)

local H=game:GetService("HttpService")
local X={page="",pages={},q={},verified={},db={trash={},motions={},games={},slots={}},fx={},menu={},buffers={},color=1,
    mode=1,animList={},animRev=0,animStep=1,tick=0,frame=0,order={},nextId=1,pack=1,acc=1,foot=0,
    selected={},dt=0,actors={},busy={},top={},mixMode=1,camera=1,transform=1,style=1,rank=0}
local home="BuSkinBlox_V5_"..tostring(me.UserId)
local file=home..".json"
local cfg={lang="VI",theme=1,scale=1,auto=true,lite=false,x=0.87,y=0.36,icon="",bg=1,
    lock=false,ultra=false,beep=false,rgb=false,compact=true,metrics=false,hideNames=false,
    paper="",blur=0.35,dim=0.55,glass=0.05,font=1,particles=false,widget=false,shake=false,
    one=false,watermark=true,transition=1,aspect=1,spin=false,light=1,shadow=true,
    speed=1,cache=150,showTime=5,intro=true,quick=true,hideTag=false,fastRig=true,quickTry=true,ahead=true}
local favorites={}
local storage=type(readfile)=="function" and type(writefile)=="function"
local function T(vi,en) if cfg.lang=="EN" then return en end return vi end
local function clamp(v,lo,hi,def)
    if type(v)~="number" or v~=v or math.abs(v)==math.huge then return def or lo end
    return math.clamp(v,lo,hi)
end
local function copy(t,depth)
    if type(t)~="table" then return t end
    if (depth or 0)>9 then return nil end
    local out={}
    for k,v in pairs(t) do out[k]=copy(v,(depth or 0)+1) end
    return out
end
local function save(path)
    if not storage then return false end
    local ok=pcall(function()
        local raw=H:JSONEncode({version=5,settings=cfg,looks=favorites,db=X.db})
        assert(#raw<3500000)
        writefile(path or file,raw)
    end)
    if not ok and not path then storage=false end
    return ok
end
function X.read(path)
    local raw=readfile(path)
    assert(type(raw)=="string" and #raw<3500000)
    local d=H:JSONDecode(raw)
    assert(type(d)=="table" and (d.version==5 or d.version==3) and type(d.settings)=="table" and type(d.looks)=="table")
    return d
end
function X.importData(data)
    for k,v in pairs(cfg) do
        if type(data.settings[k])==type(v) then cfg[k]=data.settings[k] end
    end
    for _,spec in ipairs({{"theme",1,8},{"bg",1,7},{"font",1,4},{"light",1,5},{"aspect",1,4},{"transition",1,4},
        {"showTime",3,12},{"cache",30,400}}) do cfg[spec[1]]=math.floor(clamp(cfg[spec[1]],spec[2],spec[3])) end
    for _,k in ipairs({"x","y","blur","dim","glass"}) do cfg[k]=clamp(cfg[k],0,1) end
    cfg.glass=math.min(0.5,cfg.glass)
    cfg.speed=clamp(cfg.speed,0.25,2.5)
    cfg.scale=clamp(cfg.scale,0.72,1.15)
    if cfg.lang~="EN" then cfg.lang="VI" end
    for _,k in ipairs({"icon","paper"}) do if not cfg[k]:match("^%d+$") then cfg[k]="" end end
    favorites={}
    X.db={trash={},motions={},games={},slots={}}
    if type(data.db)=="table" then
        for k in pairs(X.db) do if type(data.db[k])=="table" then X.db[k]=data.db[k] end end
    end
    for _,f in ipairs(data.looks) do
        if type(f)=="table" and type(f.snap)=="table" and type(f.name)=="string" then
            f.uid=type(f.uid)=="string" and f.uid or "v3_"..(#favorites+1)
            f.count=math.floor(clamp(f.count,0,1e8))
            f.folder=type(f.folder)=="string" and f.folder or ""
            f.tags=type(f.tags)=="string" and f.tags or ""
            table.insert(favorites,f)
        end
        if #favorites>=100 then break end
    end
end
if storage then
    local ok,data=pcall(X.read,file)
    if not ok then
        local exists,body=pcall(readfile,file)
        if exists and type(body)=="string" and #body>0 then storage=false
        else ok,data=pcall(X.read,"BuSkinBlox_V3_"..tostring(me.UserId)..".json") end
    end
    if ok then pcall(X.importData,data) end
end
local accents={rgb(192,222,255),rgb(110,244,208),rgb(212,180,255),rgb(255,178,188),
    rgb(223,241,255),rgb(94,249,255),rgb(187,168,255),rgb(244,244,244)}
local shades={rgb(43,60,83),rgb(25,68,62),rgb(61,45,85),rgb(85,45,63),
    rgb(38,66,94),rgb(15,67,73),rgb(55,41,90),rgb(42,42,42)}

local c={bg=rgb(16,18,25),tile=rgb(36,40,52),edge=rgb(62,68,83),text=rgb(246,248,255),
    dim=rgb(186,193,209),mint=accents[cfg.theme],ink=rgb(14,22,31),active=shades[cfg.theme],
    bad=rgb(255,154,139),lavender=rgb(247,249,255)}
local P,U={},{}
local Fast={models={},profiles={},users={},epoch=0,running={},serial=0,ready={},fabrics={},sets={},
    info=setmetatable({},{__mode="k"})}
local S={tab=1,source=1,part=1,shop=1,sort=1,style=1,edit=1,library=1,log={},back={},forward={},
    queue=0,shopRev=0,items={},prices={},names={},epoch=0,angle=0,tilt=0,zoom=1,pan=0,
    pose=1,face=1,open=true,shopQ="",filter="",selected="",changed=0,autoTicket=0}

local function make(class,parent,props)
    local obj = Instance.new(class)
    for k,v in pairs(props or {}) do obj[k]=v end
    obj.Parent=parent
    return obj
end
local function round(obj,r)
    make("UICorner",obj,{CornerRadius=UDim.new(0,r or 12)})
    return obj
end
local function outline(obj,color)
    return make("UIStroke",obj,{Color=color or c.edge,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
end
local function frame(parent,color,r)
    local f = make("Frame",parent,{BackgroundColor3=color,BorderSizePixel=0})
    return round(f,r)
end
local function label(parent,str,size,color,bold)
    return make("TextLabel",parent,{BackgroundTransparency=1,Text=str,TextSize=size,
        TextColor3=color,Font=X.font and X.font(bold) or (bold and Enum.Font.GothamBold or Enum.Font.Gotham),
        TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
end
local function place(o,x,y,w,h)
    o.Position=px(x,y)
    o.Size=px(w,h)
end
local function tween(o,props,duration)
    local t=Tween:Create(o,TweenInfo.new(duration or 0.18,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),props)
    t:Play()
    return t
end
local function button(parent,str,bg,fg,size)
    local b=round(make("TextButton",parent,{Text=str,Font=X.font and X.font(true) or Enum.Font.GothamBold,
        TextColor3=fg,TextSize=size or 15,BackgroundColor3=bg,BorderSizePixel=0,AutoButtonColor=false}),11)
    local shine=outline(b,c.mint)
    shine.Transparency=1
    b.MouseEnter:Connect(function() tween(shine,{Transparency=0.4}) end)
    b.MouseLeave:Connect(function() tween(shine,{Transparency=1}) end)
    b.Activated:Connect(function()
        if X.click then X.click() end
        shine.Transparency=0
        tween(shine,{Transparency=1},0.32)
    end)
    return b
end

local root=make("Frame",gui,{BackgroundTransparency=1,Size=full})
local function centered(parent,str,size,color,bold)
    local o=label(parent,str,size,color,bold)
    o.TextXAlignment=Enum.TextXAlignment.Center
    return o
end
local function bind(b,fn) b.Activated:Connect(fn) return b end
local function action(parent,text,fn,sz)
    return bind(button(parent,text,c.tile,c.text,sz or 14),fn)
end
local function scroll(parent)
    return make("ScrollingFrame",parent,{BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
        ScrollBarImageColor3=c.edge,CanvasSize=px(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,
        ElasticBehavior=Enum.ElasticBehavior.WhenScrollable})
end
local panel=frame(root,c.bg,21)
panel.AnchorPoint=center
panel.Position=UDim2.fromScale(0.5,0.5)
panel.BackgroundTransparency=0.045
panel.Active=true
outline(panel,rgb(106,114,134))
local scale=make("UIScale",panel,{Scale=1})
local function monogram(parent)
    local tile=frame(parent,rgb(255,255,255),11)
    local g=make("UIGradient",tile,{Color=ColorSequence.new(c.lavender,c.mint),Rotation=46})
    local b=centered(tile,"B",22,c.ink,true)
    b.Size=full
    return tile,g
end
U.badge,U.tint=monogram(panel)
place(U.badge,14,10,34,34)
U.title=label(panel,"Bu Skin Blox",20,c.text,true)
place(U.title,58,9,144,35)
U.version=label(panel,"V5.2",11,c.mint,true)
place(U.version,196,11,29,32)
U.lang=action(panel,"EN",function() P.language() end)
U.close=action(panel,"",function() P.toggle(false) end)
U.close.BackgroundColor3=c.active
U.bar=frame(U.close,c.mint,2)
place(U.bar,11,16,19,3)
U.island=frame(panel,rgb(6,8,13),18)
outline(U.island)
U.dot=frame(U.island,c.mint,6)
place(U.dot,10,13,8,8)
U.message=label(U.island,"",13,c.text,false)
U.message.Position=px(24,0)
U.message.Size=UDim2.new(1,-32,1,0)
U.message.TextWrapped=true
U.message.TextTruncate=Enum.TextTruncate.None
U.pulse=make("UIScale",U.island,{Scale=1})
local function note(str,err)
    if not alive then return end
    U.message.Text=str
    U.message.TextColor3=err and c.bad or c.text
    U.dot.BackgroundColor3=err and c.bad or c.mint
    if not cfg.lite then U.pulse.Scale=0.955 tween(U.pulse,{Scale=1},0.24) end
end
-- Nút nổi. Thả sau khi kéo không mở nhầm giao diện.
U.float=button(root,"",rgb(14,17,24),c.text)
U.float.AnchorPoint=center
U.float.Size=px(154,54)
U.float.Visible=false
U.float:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
U.ring=outline(U.float,c.mint)
U.ring.Thickness=1.6
-- Viền kim loại trên cả nút nổi và nút thu gọn.
U.rim=make("UIGradient",U.ring,{Rotation=24,Color=ColorSequence.new(rgb(255,255,255),rgb(102,123,156))})
U.minBorder=outline(U.close,c.mint)
U.minBorder.Transparency=0.35
U.minGlow=make("UIGradient",U.minBorder,{Rotation=45,Color=ColorSequence.new(rgb(255,255,255),rgb(75,94,128))})
U.logo,U.logoTint=monogram(U.float)
place(U.logo,7,7,40,40)
U.icon=round(make("ImageLabel",U.float,{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop}),16)
place(U.icon,7,7,40,40)
U.floatText=label(U.float,"Bu Skin Blox",14,c.text,true)
place(U.floatText,54,6,98,23)
U.online=frame(U.float,c.mint,5)
place(U.online,55,34,7,7)
U.floatTag=label(U.float,"",11,c.mint,true)
place(U.floatTag,68,26,78,22)
U.fs=make("UIScale",U.float,{Scale=1})
function P.float()
    local sz=root.AbsoluteSize
    U.float.Position=px(math.clamp(cfg.x*sz.X,80,math.max(80,sz.X-80)),math.clamp(cfg.y*sz.Y,30,math.max(30,sz.Y-30)))
    U.icon.Visible=cfg.icon~=""
    U.logo.Visible=not U.icon.Visible
    U.icon.Image=U.icon.Visible and ("rbxthumb://type=Asset&id="..cfg.icon.."&w=150&h=150") or ""
    U.floatTag.Text=T("MỞ  /  V5.2","OPEN / V5.2")
end
local function pointer(i)
    return i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1
end
local function moving(i,who)
    return i==who or (who.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)
end
U.float.InputBegan:Connect(function(i)
    if pointer(i) and not S.fd then
        S.fd={input=i,x=i.Position.X,y=i.Position.Y,ox=U.float.Position.X.Offset,oy=U.float.Position.Y.Offset}
        local gesture=S.fd
        task.delay(0.48,function()
            if alive and cfg.quick and gesture==S.fd and not gesture.moved and not S.open then
                gesture.long=true X.wheel()
            end
        end)
        tween(U.fs,{Scale=0.95},0.12)
    end
end)
listen(Input.InputChanged,function(i)
    local d=S.fd
    if d and moving(i,d.input) then
        local x,y=i.Position.X-d.x,i.Position.Y-d.y
        if d.moved or x*x+y*y>64 then
            d.moved=true
            local size=root.AbsoluteSize
            cfg.x=math.clamp((d.ox+x)/math.max(1,size.X),0,1)
            cfg.y=math.clamp((d.oy+y)/math.max(1,size.Y),0,1)
            P.float()
        end
    end
end)
listen(Input.InputEnded,function(i)
    if S.fd and S.fd.input==i then
        local moved,long=S.fd.moved,S.fd.long
        S.fd=nil
        tween(U.fs,{Scale=1})
        if moved then save() elseif not long then P.toggle(true) end
    end
end)
U.tabs={}
local sections={{"Người chơi","Players"},{"Shop","Shop"},{"Phối đồ","Mix"},{"Bộ sưu tập","Saved"},{"Studio","Studio"},{"Cài đặt","Settings"},{"Động tác","Actions"},{"Hiệu ứng","Effects"}}
for i=1,#sections do U.tabs[i]=action(panel,"",function() P.tab(i) end,13) end
U.field=frame(panel,c.tile,10)
U.input=make("TextBox",U.field,{Text="",Font=Enum.Font.Gotham,TextSize=14,TextColor3=c.text,
    PlaceholderColor3=c.dim,ClearTextOnFocus=false,BackgroundTransparency=1,
    TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,-20,1,0),Position=px(10,0)})
U.search=action(panel,"",function() P.submit() end)
U.chips=make("Frame",panel,{BackgroundTransparency=1})
U.list=scroll(panel)
local stage=frame(panel,rgb(255,255,255),16)
stage.ClipsDescendants=true
U.sky=make("UIGradient",stage,{Rotation=65})
local view=make("ViewportFrame",stage,{BackgroundTransparency=1,Ambient=rgb(193,198,216),
    LightColor=rgb(255,245,235),LightDirection=Vector3.new(-0.45,-0.8,0.8),Active=true})
local world=make("WorldModel",view)
local camera=make("Camera",view,{FieldOfView=32})
view.CurrentCamera=camera
U.name=label(stage,"",15,c.text,true)
U.rig=centered(stage,"",12,c.mint,true)
U.hint=centered(stage,"",14,c.dim,false)
U.hint.Size=full
U.value=action(stage,"",function() S.edit=2 P.tab(3) end,12)
U.value.BackgroundColor3=rgb(14,18,27)
U.value.BackgroundTransparency=0.14
U.minus=action(stage,"−",function() P.zoom(-0.15) end,20)
U.plus=action(stage,"+",function() P.zoom(0.15) end,19)
U.actions={}
for i,handler in ipairs({"undo","redo","compare","favorite"}) do
    U.actions[i]=action(panel,"",function() P[handler]() end,13)
end
U.apply=action(panel,"",function() P.apply() end,16)
U.restore=action(panel,"",function() P.restore() end)
U.photo=make("Frame",root,{BackgroundTransparency=1,Size=full,Visible=false})
-- Lớp riêng cho ảnh toàn màn hình, chạm để trở về.
U.photoExit=make("TextButton",U.photo,{Size=full,BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=8})
bind(U.photoExit,function() if X.show then X.endShow() else P.photo(false) end end)
function P.palette()
    c.mint,c.active=accents[cfg.theme],shades[cfg.theme]
    U.tint.Color=ColorSequence.new(c.lavender,c.mint)
    U.logoTint.Color=U.tint.Color
    U.ring.Color=c.mint
    U.online.BackgroundColor3=c.mint
    U.floatTag.TextColor3=c.mint
    U.version.TextColor3=c.mint
    U.bar.BackgroundColor3=c.mint
    U.minBorder.Color=c.mint
    U.close.BackgroundColor3=c.active
    U.search.BackgroundColor3=c.active
    U.search.TextColor3=c.mint
    local palettes={{rgb(59,69,92),rgb(24,30,45)},{rgb(61,98,101),rgb(12,35,39)},
        {rgb(100,70,121),rgb(42,29,68)},{rgb(151,94,104),rgb(53,29,52)},
        {rgb(228,232,244),rgb(159,173,191)},{rgb(8,11,19),rgb(2,3,5)},{rgb(0,255,0),rgb(0,255,0)}}
    if X.style then X.style() end
    local pair=palettes[cfg.bg]
    U.sky.Color=ColorSequence.new(pair[1],pair[2])
    U.name.TextColor3=cfg.bg==5 and c.ink or c.text
    U.rig.TextColor3=cfg.bg==5 and c.ink or c.mint
    U.hint.TextColor3=cfg.bg==5 and c.ink or c.dim
end
function P.static()
    U.lang.Text=cfg.lang=="VI" and "EN" or "VI"
    for i,b in ipairs(U.tabs) do
        b.Text=T(sections[i][1],sections[i][2])
        b.TextColor3=i==S.tab and c.mint or c.dim
        b.BackgroundColor3=i==S.tab and c.active or c.tile
    end
    U.apply.Text=S.busy and T("Đang tải…","Loading…") or T("Áp dụng","Apply")
    U.apply.BackgroundColor3=S.model and not S.busy and not S.before and c.mint or c.tile
    U.apply.TextColor3=U.apply.BackgroundColor3==c.mint and c.ink or c.dim
    U.restore.Text=T("Đồ gốc","Reset")
    U.actions[1].Text=T("Hoàn tác","Undo")
    U.actions[2].Text=T("Làm lại","Redo")
    U.actions[3].Text=S.before and T("Sau","After") or T("Trước","Before")
    U.actions[4].Text=T("☆ Lưu","☆ Save")
    U.actions[1].TextColor3=#S.back>0 and c.text or c.dim
    U.actions[2].TextColor3=#S.forward>0 and c.text or c.dim
    U.actions[3].TextColor3=S.before and c.mint or c.text
    U.actions[4].TextColor3=c.mint
    U.hint.Visible=not S.model
    U.hint.Text=S.busy and T("Đang dựng mẫu…","Building preview…") or T("Chọn một mẫu","Choose a look")
    U.name.Text=cfg.hideNames and "BU • V5.2" or S.before and T("Trước · Đồ gốc","Before · Original") or S.title or T("Xem trước","Preview")
    P.float()
end
function P.layout()
    local sz=root.AbsoluteSize
    if sz.X<10 or sz.Y<10 then return end
    local tall=sz.Y>sz.X*1.1
    local compact=not tall and sz.Y<445
    local W=tall and 390 or (compact and 710 or 816)
    local H=tall and 740 or (compact and 386 or 494)
    local L=tall and W-28 or math.floor(W*0.5)-14
    local x=tall and 14 or L+26
    local y=tall and 419 or 100
    local R=W-14-x
    local bottom=H-14
    local endY=tall and y-9 or bottom
    S.w,S.h,S.left=W,H,L
    S.top=tall and 183 or 100
    S.endY=endY
    local maxFit=math.min((sz.X-10)/W,(sz.Y-8)/H)
    S.factor=math.min(maxFit,math.min(0.96*maxFit,1.23)*cfg.scale)
    S.maxScale=math.min(1.15,maxFit/math.min(0.96*maxFit,1.23))
    panel.Size=px(W,H)
    panel.Position=px(sz.X*0.5+(cfg.one and (sz.X-W*S.factor)*0.42 or 0),sz.Y*0.5+(cfg.one and (sz.Y-H*S.factor)*0.4 or 0))
    if U.tools then place(U.tools,W-155,9,38,36) end
    if X.show and X.show.box then X.fitAspect(X.show.box) end
    if S.motion then S.motion:Cancel() end
    scale.Scale=S.factor
    panel.Visible=S.open and not S.photo
    U.float.Visible=not S.open and not S.photo
    P.float()
    place(U.lang,W-110,9,46,36)
    place(U.close,W-56,9,42,36)
    place(U.island,tall and 14 or 225,tall and 53 or 10,tall and W-28 or W-390,34)
    local tw=(W-28-(tall and 15 or 35))/(tall and 4 or 8)
    for n0,i in ipairs({1,2,7,8,3,4,5,6}) do
        local n=n0-1
        place(U.tabs[i],14+(tall and n%4 or n)*(tw+5),tall and 94+math.floor(n/4)*42 or 55,tw,36)
    end
    if not S.photo then
        local sh=bottom-y-91
        place(stage,x,y,R,sh)
        place(U.name,12,4,R-69,24)
        place(U.rig,R-55,4,47,24)
        place(view,0,24,R,sh-54)
        place(U.value,9,sh-32,R-93,27)
        place(U.minus,R-78,sh-34,32,30)
        place(U.plus,R-40,sh-34,32,30)
    end
    local bw=(R-15)/4
    for i,b in ipairs(U.actions) do place(b,x+(i-1)*(bw+5),bottom-84,bw,35) end
    local a=math.floor(R*0.61)
    place(U.apply,x,bottom-43,a,43)
    place(U.restore,x+a+7,bottom-43,R-a-7,43)
    if P.reflow then P.reflow() end
    if P.orbit then P.orbit() end
end
function P.toggle(on)
    S.open=on
    if not on then Fast.stopAhead() end
    X.openedAt=os.clock()
    if X.compact then X.compact(false) end
    if S.motion then S.motion:Cancel() end
    U.float.Visible=not on
    panel.Visible=true
    if on then scale.Scale=S.factor*0.92
    else
        U.input:ReleaseFocus(false)
        U.fs.Scale=0.78
        tween(U.fs,{Scale=1},0.22)
        if not cfg.lite then
            U.rim.Rotation=-95
            tween(U.rim,{Rotation=24},0.55)
        end
    end
    S.motion=tween(scale,{Scale=S.factor*(on and 1 or 0.93)},cfg.lite and 0.04 or 0.18)
    S.motion.Completed:Once(function() panel.Visible=S.open and not S.photo end)
    if on and P.images then P.images() end
end
root:GetPropertyChangedSignal("AbsoluteSize"):Connect(P.layout)

local groups={
    {"Tất cả",{}},
    {"Áo",{"Shirt","TShirt","ShirtAccessory","TShirtAccessory","JacketAccessory","SweaterAccessory"}},
    {"Quần",{"Pants","PantsAccessory","ShortsAccessory","DressSkirtAccessory"}},
    {"Tóc",{"HairAccessory"}},
    {"Mũ",{"Hat"}},
    {"Phụ kiện",{"FaceAccessory","NeckAccessory","ShoulderAccessory","FrontAccessory","BackAccessory","WaistAccessory"}}
}

local typesByKey={}
for i=2,#groups do
    for _,k in ipairs(groups[i][2]) do
        local t=Enum.AvatarAssetType[k]
        typesByKey[t.Name]=t
        typesByKey[t.Value]=t
        table.insert(groups[1][2],k)
    end
end

local worn
local function isLayered(t)
    return t.Value>=64 and t.Value<=72
end
local function shopLook(item,h)
    local asset=item.asset
    if isLayered(asset) and h.RigType==Enum.HumanoidRigType.R6 then error("R15_ONLY") end
    local d
    if S.d then d=S.d:Clone()
    elseif worn then d=worn.look:Clone()
    else
        local ok,base=pcall(function() return h:GetAppliedDescription() end)
        d=ok and base or Players:GetHumanoidDescriptionFromUserIdAsync(me.UserId)
    end
    local ok,err=pcall(function()
        local field=({Shirt="Shirt",Pants="Pants",TShirt="GraphicTShirt"})[asset.Name]
        if field then d[field]=item.id return end
        local kind=game:GetService("AvatarEditorService"):GetAccessoryType(asset)
        if not kind or kind==Enum.AccessoryType.Unknown then error("Unsupported accessory") end
        local filtered,order={},0
        for _,acc in ipairs(d:GetAccessories(true)) do
            if acc.AccessoryType~=kind and acc.AssetId~=item.id then
                table.insert(filtered,acc)
                order=math.max(order,acc.Order or 0)
            end
        end
        local add={AssetId=item.id,AccessoryType=kind,IsLayered=isLayered(asset)}
        if add.IsLayered then add.Order=order+1 end
        table.insert(filtered,add)
        d:SetAccessories(filtered,true)
    end)
    if not ok then d:Destroy() error(err) end
    return d
end

-- 5.2 • Bộ nhớ chỉ tồn tại trong phiên. Không giữ Player, Character hoặc bản đang diễn.
function Fast.trim(list,limit)
    while #list>limit do
        local index=#list
        -- Không đẩy mẫu chuẩn cuối cùng ra chỉ vì đổi nhiều màu hoặc áo 2D liên tiếp.
        if list==Fast.models and limit>=2 then
            local last=Fast.info[list[index].obj]
            local first=Fast.info[list[1].obj]
            if first and last and last.native and first.rig==last.rig and Fast.sameBody(first.snap,last.snap) then
                local others=false
                for i=1,index-1 do
                    local t=Fast.info[list[i].obj]
                    if t and t.native and t.rig==last.rig and Fast.sameBody(t.snap,last.snap) then others=true break end
                end
                if not others then index=index-1 end
            end
        end
        local e=table.remove(list,index)
        if e.obj then e.obj:Destroy() end
    end
end
function Fast.prune()
    Fast.trim(Fast.models,cfg.ultra and 1 or cfg.lite and 2 or 4)
    Fast.trim(Fast.profiles,cfg.ultra and 4 or cfg.lite and 8 or 16)
    Fast.trim(Fast.users,32)
    Fast.trim(Fast.fabrics,cfg.ultra and 8 or cfg.lite and 16 or 32)
    Fast.trim(Fast.sets,cfg.ultra and 2 or 8)
    Fast.trim(Fast.ready,(not cfg.ahead or cfg.ultra) and 0 or cfg.lite and 1 or 2)
end
function Fast.clear()
    Fast.epoch=Fast.epoch+1
    Fast.stopAhead()
    Fast.started,Fast.cooldown=nil,nil
    Fast.info=setmetatable({},{__mode="k"})
    for _,list in ipairs({Fast.models,Fast.profiles,Fast.users,Fast.ready,Fast.fabrics,Fast.sets}) do Fast.trim(list,0) end
end
function Fast.take(list,key)
    for i,e in ipairs(list) do
        if e.key==key then return table.remove(list,i) end
    end
end
function Fast.remember(list,e)
    local old=Fast.take(list,e.key)
    if old and old.obj then old.obj:Destroy() end
    table.insert(list,1,e)
    Fast.prune()
end
function Fast.recent(list,key)
    local e=Fast.take(list,key)
    if e then
        if e.untilTime>os.clock() then table.insert(list,1,e) return e end
        if e.obj then e.obj:Destroy() end
    end
end
function Fast.user(value)
    local key=value:lower()
    local entry=Fast.recent(Fast.users,key)
    if entry then return entry.id end
    local epoch=Fast.epoch
    local id=Players:GetUserIdFromNameAsync(value)
    if alive and Fast.epoch==epoch and id then
        Fast.remember(Fast.users,{key=key,id=id,name=value,untilTime=os.clock()+180})
    end
    return id
end
function Fast.description(source,id)
    local key=source.."/"..tostring(id)
    local e=Fast.recent(Fast.profiles,key)
    if e then
        local ok,duplicate=pcall(function() return e.obj:Clone() end)
        if ok and duplicate then return duplicate end
    end
    local epoch=Fast.epoch
    local d
    if source=="outfit" then d=Players:GetHumanoidDescriptionFromOutfitIdAsync(id)
    else d=Players:GetHumanoidDescriptionFromUserIdAsync(id) end
    if alive and Fast.epoch==epoch and d then
        local ok,dup=pcall(function() return d:Clone() end)
        if ok and dup then
            Fast.remember(Fast.profiles,{key=key,obj=dup,untilTime=os.clock()+45})
        end
    end
    return d
end
function Fast.thumb(id,kind)
    id=tonumber(id)
    if id and id>0 then
        return "rbxthumb://type="..(kind or "Avatar").."&id="..tostring(id).."&w=150&h=150"
    end
end
-- Giữ mẫu hiện tại, kể cả khi đang chạy động tác. Chỉ mở ảnh lớn khi chưa có mẫu.
U.loading=round(make("Frame",stage,{Visible=false,Active=true,ZIndex=4,BackgroundColor3=rgb(20,25,40),
    BorderSizePixel=0,Size=full,ClipsDescendants=true}),12)
make("UIGradient",U.loading,{Color=ColorSequence.new(rgb(210,202,255),rgb(126,255,228)),Rotation=60})
U.thumb=make("ImageLabel",U.loading,{BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit})
U.loadingLabel=centered(U.loading,"",12,c.text,true)
U.cancelLoad=action(U.loading,"",function()
    if not S.busy or not U.loading.Visible or S.starting then return end
    local job=Fast.running[Fast.waiting or Fast.currentKey]
    if job then job.drop=true end
    P.cancel()
    P.static()
    if S.d then P.pricing() end
    note(T("Đã dừng chờ mẫu mới.","Stopped waiting for this preview."))
end,12)
U.cancelLoad.ZIndex=2
U.cancelLoad.Size=px(86,28)
function Fast.placeThumb()
    if not U.loading.Visible then return end
    local compact=S.model~=nil
    U.loading.Position=compact and px(5,3) or px(0,0)
    U.loading.Size=compact and UDim2.new(1,-10,0,34) or full
    U.loading.BackgroundTransparency=compact and 0.04 or 0
    U.cancelLoad.Position=compact and UDim2.new(1,-90,0,3) or UDim2.new(1,-95,0,8)
    U.loadingLabel.TextColor3=rgb(229,240,249)
    if compact then
        local offset=Fast.pic and 40 or 11
        U.thumb.Position=px(6,2) U.thumb.Size=px(30,30)
        U.loadingLabel.TextXAlignment=Enum.TextXAlignment.Left
        U.loadingLabel.Size=UDim2.new(1,-offset-94,1,0)
        U.loadingLabel.Position=px(offset,0)
    else
        U.thumb.Size=UDim2.new(1,-22,1,-39) U.thumb.Position=px(11,6)
        U.loadingLabel.TextXAlignment=Enum.TextXAlignment.Center
        U.loadingLabel.Size=UDim2.new(1,-10,0,28)
        U.loadingLabel.Position=Fast.pic and U.thumb.IsLoaded and UDim2.new(0,5,1,-34) or UDim2.new(0,5,0.5,-14)
    end
end
U.thumb:GetPropertyChangedSignal("IsLoaded"):Connect(Fast.placeThumb)
function Fast.hide()
    U.loading.Visible=false
    U.thumb.Image=""
    Fast.pic=nil
end
function Fast.placeholder(ticket,pic)
    Fast.pic=pic
    task.delay(0.1,function()
        if not alive or ticket~=S.queue or not S.busy then return end
        U.thumb.Image=Fast.pic or ""
        U.loadingLabel.Text=S.model and T("Đang thử đồ…","Trying on…") or T("Đang tải mẫu 3D…","Loading 3D preview…")
        U.cancelLoad.Text=T("Dừng chờ","Cancel")
        U.cancelLoad.Visible=not S.starting
        U.loading.Visible=true
        Fast.placeThumb()
    end)
end

function Fast.identify(ticket,id)
    if ticket~=S.queue or Fast.pic then return end
    Fast.pic=Fast.thumb(id,"Avatar")
    if U.loading.Visible and Fast.pic then
        U.thumb.Image=Fast.pic Fast.placeThumb()
    end
end

local function readLook(source,value)
    local char=me.Character
    local humanoid=char and char:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health<=0 then error("Character") end
    local ticket=S.queue
    local id,title,d,profile,from,lookupName
    if source=="shop" then
        id,title=value.id,value.title
        d=shopLook(value,humanoid)
    elseif source=="server" then
        local p=Players:GetPlayerByUserId(value)
        if not p then error("Left") end
        id,title=p.UserId,"@"..p.Name
        local body=p.Character
        local h=body and body:FindFirstChildOfClass("Humanoid")
        if h then
            local ok,desc=pcall(function() return h:GetAppliedDescription() end)
            if ok and desc then
                d=desc
                if h.RigType==humanoid.RigType and h.Health>0 then from=body end
            end
        end
        if not d then
            d=Fast.description("user",id)
            profile=true
        end
    else
        if #value>24 then error("ID") end
        local numeric=value:match("^%d+$")
        if numeric then id=tonumber(value)
        elseif source=="user" and value:match("^[%w_]+$") then id=Fast.user(value) end
        if not id or id<1 or id>=9007199254740992 then error("ID") end
        if not alive or ticket~=S.queue then error("closed") end
        if source=="outfit" then
            title="Outfit #"..value
        else
            Fast.identify(ticket,id)
            local p=Players:GetPlayerByUserId(id)
            if p then title="@"..p.Name
            elseif not numeric then title="@"..value
            else
                for _,e in ipairs(Fast.users) do
                    if e.id==id and e.untilTime>os.clock() then title="@"..(e.name or e.key) break end
                end
                if not title then title="User #"..value lookupName=true end
            end
        end
        d=Fast.description(source,id)
    end
    return {ok=true,desc=d,rig=humanoid.RigType.Name,title=title,id=id,profile=profile,from=from,lookupName=lookupName}
end
-- Tra tên hiển thị sau khi mẫu đã sẵn sàng, không bắt lần nhập User ID chờ thêm một lượt.
function Fast.label(meta,ticket)
    if not meta or not meta.lookupName then return end
    local epoch,id=Fast.epoch,meta.id
    task.defer(function()
        if not alive or S.queue~=ticket then return end
        local ok,name=pcall(function() return Players:GetNameFromUserIdAsync(id) end)
        if not ok or type(name)~="string" or not alive or epoch~=Fast.epoch then return end
        Fast.remember(Fast.users,{key=name:lower(),name=name,id=id,untilTime=os.clock()+180})
        if S.queue~=ticket or S.title~=meta.title then return end
        S.title=meta.title:gsub("User #%d+$","@"..name)
        if S.log[1] and S.log[1].snap==S.snap then S.log[1].name=S.title end
        P.static()
    end)
end

function Fast.clean(model)
    for _,o in ipairs(model:GetDescendants()) do
        if o:IsA("BaseScript") or o:IsA("ModuleScript") or o:IsA("Sound") then o:Destroy() end
    end
    local hrp=model:FindFirstChild("HumanoidRootPart")
    if not hrp then model:Destroy() error("Missing root") end
    hrp.Anchored=true
    model:PivotTo(CFrame.new())
    return model
end
local function buildRig(res)
    local rig=res.rig=="R6" and Enum.HumanoidRigType.R6 or Enum.HumanoidRigType.R15
    return Fast.clean(Players:CreateHumanoidModelFromDescriptionAsync(res.desc,rig,Enum.AssetTypeVerification.Always))
end

-- Chỉ thay LocalTransparencyModifier của phần thân và phụ kiện trên máy này.
local function restoreLocal()
    local state=worn
    worn=nil
    if not state then return end
    if X.stop then X.stop(state.actor) end
    if state.frame then state.frame:Disconnect() end
    if state.add then state.add:Disconnect() end
    if state.remove then state.remove:Disconnect() end
    for part,previous in pairs(state.hidden) do
        if part.Parent then part.LocalTransparencyModifier=previous end
    end
    state.screen:Destroy()
    state.look:Destroy()
end

local function attachment(part,name)
    local a=part:FindFirstChild(name)
    if a and a:IsA("Attachment") then return a.CFrame end
end
local function partOf(model,name)
    local part=model:FindFirstChild(name)
    if part and part:IsA("BasePart") then return part end
end
-- Duyệt từ gốc ra các chi. Góc mỗi khớp lấy từ tư thế thực trên máy.
local chains={
    {"HumanoidRootPart","LowerTorso","Root"},{"LowerTorso","UpperTorso","Waist"},
    {"UpperTorso","Head","Neck"}
}
for _,side in ipairs({"Left","Right"}) do
    for _,entry in ipairs({
        {"UpperTorso",side.."UpperArm","Shoulder"},{side.."UpperArm",side.."LowerArm","Elbow"},
        {side.."LowerArm",side.."Hand","Wrist"},{"LowerTorso",side.."UpperLeg","Hip"},
        {side.."UpperLeg",side.."LowerLeg","Knee"},{side.."LowerLeg",side.."Foot","Ankle"}
    }) do
        entry[3]=side..entry[3]
        table.insert(chains,entry)
    end
end

-- Lấy hình học đã hiện trong máy để thử cả bộ. Không bật Archivable trên nhân vật.
-- Chỉ sao chép từng bộ phận được phép, bỏ mọi liên kết cũ trước khi đưa vào bản mẫu.
Fast.r6={
    {"HumanoidRootPart","Torso","RootJoint"},{"Torso","Head","Neck"},
    {"Torso","Left Arm","Left Shoulder"},{"Torso","Right Arm","Right Shoulder"},
    {"Torso","Left Leg","Left Hip"},{"Torso","Right Leg","Right Hip"}
}
Fast.visual={Attachment=true,Bone=true,SpecialMesh=true,BlockMesh=true,CylinderMesh=true,
    SurfaceAppearance=true,Decal=true,Texture=true,FaceControls=true,WrapTarget=true,WrapLayer=true,
    NumberValue=true,Vector3Value=true,StringValue=true}
function Fast.piece(src,isAccessory)
    local item=assert(src:Clone())
    local handle=isAccessory and item:FindFirstChild("Handle") or nil
    for _,child in ipairs(item:GetDescendants()) do
        if child~=handle and not Fast.visual[child.ClassName] then child:Destroy()
        elseif child:IsA("Decal") then child.LocalTransparencyModifier=0
        elseif child:IsA("Bone") then child.Transform=CFrame.new() end
    end
    local part=handle or (item:IsA("BasePart") and item)
    if part then
        part.LocalTransparencyModifier=0
        part.Anchored=true part.CanCollide=false part.CanQuery=false part.CanTouch=false
    end
    return item
end
function Fast.live(char,rig,snap)
    if not cfg.fastRig or not char then return end
    local h=char:FindFirstChildOfClass("Humanoid")
    if not h or not h.Archivable or h.Health<=0 or h.RigType.Name~=rig then return end
    local mannequin=Instance.new("Model")
    local ok=pcall(function()
        local r6=rig=="R6"
        local edges=r6 and Fast.r6 or chains
        local cosmetics,hats,seen={}, {}, {}
        local classic={Shirt="Shirt",Pants="Pants",ShirtGraphic="GraphicTShirt"}
        for _,v in ipairs(char:GetChildren()) do
            local slot=classic[v.ClassName]
            if slot then
                assert(not seen[slot] and (snap[slot] or 0)>0)
                seen[slot]=true
                cosmetics[#cosmetics+1]=v
            elseif v:IsA("BodyColors") or v:IsA("CharacterMesh") then
                cosmetics[#cosmetics+1]=v
            elseif v:IsA("Accessory") then
                hats[#hats+1]=v
            end
        end
        for _,k in pairs(classic) do assert((snap[k] or 0)==0 or seen[k]) end
        assert(#hats==#snap.items and #hats<=30)
        local mapped={}
        local function copyPart(name)
            local src=assert(partOf(char,name))
            local piece=Fast.piece(src)
            mapped[src]=piece
            piece.Parent=mannequin
            return src,piece
        end
        local _,rootPart=copyPart("HumanoidRootPart")
        rootPart.CFrame=CFrame.new()
        rootPart.Transparency=1
        mannequin.PrimaryPart=rootPart
        for _,edge in ipairs(edges) do
            local origin=assert(partOf(char,edge[1]))
            local a=assert(mapped[origin])
            local src,b=copyPart(edge[2])
            local c0,c1
            if r6 then
                local motor=origin:FindFirstChild(edge[3]) or src:FindFirstChild(edge[3])
                assert(motor and motor:IsA("Motor6D") and motor.Part0==origin and motor.Part1==src)
                c0,c1=motor.C0,motor.C1
            else
                local name=edge[3].."RigAttachment"
                c0,c1=assert(attachment(a,name)),assert(attachment(b,name))
            end
            b.CFrame=a.CFrame*c0*c1:Inverse()
            make("Motor6D",r6 and a or b,{Name=edge[3],C0=c0,C1=c1,Part0=a,Part1=b})
        end
        local torso=assert(partOf(mannequin,r6 and "Torso" or "UpperTorso"))
        assert(torso.Transparency<1)
        for _,src in ipairs(cosmetics) do Fast.piece(src).Parent=mannequin end
        for _,src in ipairs(hats) do
            local old=assert(partOf(src,"Handle"))
            local weld=assert(old:FindFirstChild("AccessoryWeld"))
            local base,c0,c1
            if weld:IsA("Weld") then
                if weld.Part0==old then base,c0,c1=mapped[weld.Part1],weld.C0,weld.C1
                elseif weld.Part1==old then base,c0,c1=mapped[weld.Part0],weld.C1,weld.C0 end
            elseif weld:IsA("RigidConstraint") then
                local x,y=weld.Attachment0,weld.Attachment1
                if y.Parent==old then x,y=y,x end
                if x.Parent==old then base,c0,c1=mapped[y.Parent],x.CFrame,y.CFrame end
            end
            assert(base)
            local hat=Fast.piece(src,true)
            local handle=assert(partOf(hat,"Handle"))
            handle.CFrame=base.CFrame*c1*c0:Inverse()
            make("Weld",handle,{Name="AccessoryWeld",Part0=handle,Part1=base,C0=c0,C1=c1})
            hat.Parent=mannequin
        end
        local newH=Fast.piece(h)
        newH.RequiresNeck=false newH.BreakJointsOnDeath=false newH.AutoRotate=false
        newH.EvaluateStateMachine=false newH.AutomaticScalingEnabled=false
        newH.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
        newH.Parent=mannequin
        local _,sz=mannequin:GetBoundingBox()
        assert(sz.Magnitude>0.1 and sz.Magnitude<90)
    end)
    if ok then return mannequin end
    mannequin:Destroy()
    -- Thiếu một phần avatar hoặc rig tùy chỉnh thì dùng cách dựng chuẩn.
end

local function configure(state,char)
    local model=state.model
    local rootPart=partOf(char,"HumanoidRootPart")
    local targetRoot=partOf(model,"HumanoidRootPart")
    local head=partOf(char,"Head")
    local h=model:FindFirstChildOfClass("Humanoid")
    local actual=char:FindFirstChildOfClass("Humanoid")
    assert(head and rootPart and targetRoot and h and actual and h.RigType==actual.RigType)
    h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
    h.RequiresNeck=false
    h.AutoRotate=false
    h.EvaluateStateMachine=false
    h.BreakJointsOnDeath=false
    local bodies,clothes,steps,seen,parts={},{},{},{},{}
    for _,v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Anchored=true
            v.CanCollide=false
            v.CanTouch=false
            v.CanQuery=false
            v.CastShadow=false
            table.insert(parts,v)
            if v.Parent==model then
                local src=partOf(char,v.Name)
                assert(src,"Thiếu bộ phận "..v.Name)
                bodies[v]=src
            end
        elseif v:IsA("Decal") then
            table.insert(parts,v)
        end
    end
    seen[targetRoot]=true
    if h.RigType==Enum.HumanoidRigType.R15 then
        for _,edge in ipairs(chains) do
            local a,b=partOf(model,edge[1]),partOf(model,edge[2])
            if a and b then
                local sa,sb=bodies[a],bodies[b]
                local key=edge[3].."RigAttachment"
                local pa,pb=attachment(a,key),attachment(b,key)
                local qa,qb=attachment(sa,key),attachment(sb,key)
                if pa and pb and qa and qb then
                    table.insert(steps,{parent=a,part=b,from=sa,to=sb,
                        left=pa*qa:Inverse(),right=qb*pb:Inverse()})
                    seen[b]=true
                end
            end
        end
    end
    -- Xác định vị trí gắn phụ kiện theo khớp của mẫu.
    local supports={}
    for _,joint in ipairs(model:GetDescendants()) do
        if joint:IsA("Weld") or joint:IsA("WeldConstraint") then
            local a,b=joint.Part0,joint.Part1
            if a and b then
                if bodies[a] and not bodies[b] then supports[b]=a end
                if bodies[b] and not bodies[a] then supports[a]=b end
            end
        end
    end
    for _,part in ipairs(parts) do
        if part:IsA("BasePart") and not bodies[part] then
            local base=supports[part]
            if not base then
                for _,a in ipairs(part:GetChildren()) do
                    if a:IsA("Attachment") then
                        for body in pairs(bodies) do
                            if attachment(body,a.Name) then base=body break end
                        end
                    end
                    if base then break end
                end
            end
            base=base or partOf(model,"Head")
            table.insert(clothes,{part=part,body=base,offset=base.CFrame:ToObjectSpace(part.CFrame)})
        end
    end
    -- Mẫu có camera riêng. Chỉ ĐỌC tư thế nhân vật trong game.
    local test=RaycastParams.new()
    test.FilterType=Enum.RaycastFilterType.Exclude
    test.FilterDescendantsInstances={char}
    test.IgnoreWater=true
    local function track(v)
        if not (v:IsA("BasePart") or v:IsA("Decal")) or v:FindFirstAncestorOfClass("Tool") then return end
        local body=v:IsA("Decal") and v.Parent or v
        if (body and body.Parent==char and partOf(model,body.Name)) or v:FindFirstAncestorOfClass("Accessory") then
            if state.hidden[v]==nil then state.hidden[v]=v.LocalTransparencyModifier end
        end
    end
    state.track=track
    local showing=false
    local function display(on)
        if on or showing then
            for part,oldValue in pairs(state.hidden) do
                local value=on and 1 or oldValue
                if part.Parent and part.LocalTransparencyModifier~=value then part.LocalTransparencyModifier=value end
            end
        end
        if showing~=on then state.screen.Enabled=on end
        showing=on
    end
    state.update=function()
        if not alive or not gui.Parent or me.Character~=char or not rootPart.Parent or not head.Parent
            or actual.Health<=0 or not model.Parent or not state.screen.Parent then restoreLocal() return end
        if cfg.lock then
            if not actual.Parent or not rootPart:IsDescendantOf(char) then restoreLocal() return end
            for _,source in pairs(bodies) do
                if source.Parent~=char then restoreLocal() return end
            end
        end
        local cam=workspace.CurrentCamera
        if not cam or (cam.CFrame.Position-head.Position).Magnitude<1.05 then display(false) return end
        local eye=cam.CFrame.Position
        local hit=workspace:Raycast(eye,rootPart.Position-eye,test)
        if hit and not (hit.Instance:IsA("BasePart") and hit.Instance.Transparency>=0.95) then
            display(false)
            return
        end
        local origin=rootPart.CFrame
        state.camera.CFrame=origin:ToObjectSpace(cam.CFrame)
        state.camera.FieldOfView=cam.FieldOfView
        targetRoot.CFrame=CFrame.new()
        for part,src in pairs(bodies) do
            if not seen[part] then part.CFrame=origin:ToObjectSpace(src.CFrame) end
        end
        for _,link in ipairs(steps) do
            local motion=link.from.CFrame:ToObjectSpace(link.to.CFrame)
            link.part.CFrame=link.parent.CFrame*link.left*motion*link.right
        end
        for _,item in ipairs(clothes) do item.part.CFrame=item.body.CFrame*item.offset end
        if state.actor then X.updateActor(state.actor,state.delta or 1/60) end
        display(true)
    end
end
local function wear(preview,description,recover,visuals)
    local char=me.Character
    if not char or not preview or (not recover and preview~=S.model) or not description then return false end
    local state={hidden={},model=preview:Clone(),look=description:Clone()}
    local ok,err=pcall(function()
        state.model.Name="BuSkinLocalOutfit"
        state.screen=make("ScreenGui",nil,{Name="BuSkinOverlay",ResetOnSpawn=false,
            ScreenInsets=Enum.ScreenInsets.None,ClipToDeviceSafeArea=false,Enabled=false,DisplayOrder=-30})
        local layer=make("ViewportFrame",state.screen,{Name="Outfit",Size=full,BackgroundTransparency=1,
            Active=false,Selectable=false,Ambient=rgb(189,189,196),LightColor=rgb(245,241,231),
            LightDirection=Vector3.new(-0.4,-1,0.45)})
        state.camera=make("Camera",layer)
        layer.CurrentCamera=state.camera
        local scene=make("WorldModel",layer)
        state.model.Parent=scene
        configure(state,char)
        state.actor=X.actor(state.model,visuals or X.fx,true,description,false)
        restoreLocal()
        worn=state
        state.screen.Parent=pg
        for _,o in ipairs(char:GetDescendants()) do state.track(o) end
        state.add=char.DescendantAdded:Connect(state.track)
        state.remove=char.DescendantRemoving:Connect(function(o)
            local v=state.hidden[o]
            if v~=nil then o.LocalTransparencyModifier=v state.hidden[o]=nil end
        end)
        state.update()
        assert(worn==state)
        local elapsed=0
        state.frame=Run.RenderStepped:Connect(function(dt)
            elapsed=elapsed+(dt or 1/60)
            if (cfg.lite or cfg.ultra) and elapsed<(cfg.ultra and 1/20 or 1/30)-0.0001 then return end
            state.delta=elapsed elapsed=0
            if worn~=state then return end
            local good,why=pcall(state.update)
            if not good then
                restoreLocal()
                warn("[Bu Skin Blox] Pose:",why)
                note(T("Đã khôi phục do lỗi hiển thị.","Restored after display error."),true)
            end
        end)
    end)
    if not ok then
        if worn==state then restoreLocal()
        else
            X.stop(state.actor)
            if state.screen then state.screen:Destroy() end
            state.look:Destroy()
            state.model:Destroy()
        end
        warn("[Bu Skin Blox] Wear:",err)
    end
    return ok
end


local AES=game:GetService("AvatarEditorService")
local market=game:GetService("MarketplaceService")
local slots={"Shirt","Pants","GraphicTShirt","Face","Head","Torso","LeftArm","RightArm","LeftLeg","RightLeg"}
local sizes={"HeadScale","HeightScale","WidthScale","DepthScale","BodyTypeScale","ProportionScale"}
local colors={"HeadColor","TorsoColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor"}
local function validId(v) return type(v)=="number" and v>0 and v<9007199254740992 and v%1==0 end
local function accName(a)
    if typeof(a.AccessoryType)=="EnumItem" then return a.AccessoryType.Name end
    return tostring(a.AccessoryType):match("([%w_]+)$")
end
-- Chỉ lưu dữ liệu ngoại hình, không lưu mã chạy hay thông tin đăng nhập.
function P.pack(d)
    local r={items={}}
    for _,group in ipairs({slots,sizes}) do
        for _,k in ipairs(group) do r[k]=d[k] end
    end
    for _,k in ipairs(colors) do
        local v=d[k]
        if v then r[k]={v.R,v.G,v.B} end
    end
    for _,a in ipairs(d:GetAccessories(true)) do
        if validId(a.AssetId) then
            local item={id=a.AssetId,kind=accName(a),layer=a.IsLayered,order=a.Order,puff=a.Puffiness}
            for _,k in ipairs({"Position","Rotation","Scale"}) do
                if typeof(a[k])=="Vector3" then item[k]={a[k].X,a[k].Y,a[k].Z} end
            end
            table.insert(r.items,item)
        end
    end
    return r
end
-- Khóa ổn định theo rig, dáng, màu và mọi thuộc tính phụ kiện được lưu.
-- Động tác và hiệu ứng được tạo riêng trên bản sao sau khi đổi mẫu.
function Fast.key(rig,snap,mode)
    local fields={rig}
    local function add(v)
        fields[#fields+1]=type(v)=="number" and string.format("%.17g",v) or tostring(v)
    end
    local function vec(v)
        if v then add(v[1]) add(v[2]) add(v[3]) else add("-") end
    end
    for i,k in ipairs(slots) do if not mode or i>3 then add(snap[k]) end end
    for _,k in ipairs(sizes) do add(snap[k]) end
    if not mode then for _,k in ipairs(colors) do vec(snap[k]) end end
    for _,a in ipairs(snap.items) do
        add(a.id) add(a.kind) add(a.layer==true) add(a.order) add(a.puff)
        vec(a.Position) vec(a.Rotation) vec(a.Scale)
    end
    return table.concat(fields,"|")
end
function Fast.saveModel(key,model)
    model.Parent=nil
    Fast.remember(Fast.models,{key=key,obj=model})
end
function Fast.getModel(key,move)
    local src
    if S.model and S.modelKey==key then src=S.model
    else
        local list=Fast.models
        local e=Fast.take(list,key)
        if not e then list=Fast.ready e=Fast.take(list,key) end
        if not e then return end
        if move then return e.obj end
        table.insert(list,1,e)
        src=e.obj
    end
    local ok,m=pcall(function() return src:Clone() end)
    if ok and m then Fast.info[m]=Fast.info[src] return m end
end
-- Một mẫu chuẩn có thể dùng lại cho nhiều áo, quần và màu da.
-- Nhớ đường dẫn ảnh đã được Roblox gắn vào món đồ, không gán ID bán hàng làm ID ảnh.
Fast.cloth={{"Shirt","Shirt","ShirtTemplate"},{"Pants","Pants","PantsTemplate"},
    {"GraphicTShirt","ShirtGraphic","Graphic"}}
function Fast.capture(m,rig,snap,native)
    Fast.info[m]={rig=rig,snap=snap,kit=Fast.key(rig,snap,"kit"),native=native}
    for _,v in ipairs(Fast.cloth) do
        local id=snap[v[1]]
        if validId(id) then
            local o=m:FindFirstChildOfClass(v[2])
            local texture=o and o[v[3]]
            if type(texture)=="string" and #texture>0 then
                Fast.remember(Fast.fabrics,{key=v[1].."/"..id,texture=texture})
            end
        end
    end
    return m
end
function Fast.findModel(predicate)
    local function visit(m)
        local t=m and Fast.info[m]
        if t and predicate(t) then return m,t end
    end
    local m,t=visit(S.model)
    if m then return m,t end
    for _,list in ipairs({Fast.models,Fast.ready}) do
        for _,e in ipairs(list) do
            m,t=visit(e.obj)
            if m then return m,t end
        end
    end
end
function Fast.colorName(name)
    if name=="Head" then return "HeadColor" end
    if name=="Torso" or name=="UpperTorso" or name=="LowerTorso" then return "TorsoColor" end
    local side=name:match("^Left") or name:match("^Right")
    if not side then return end
    if name:find("Arm") or name:find("Hand") then return side.."ArmColor" end
    if name:find("Leg") or name:find("Foot") then return side.."LegColor" end
end
function Fast.restyle(rig,snap)
    if not cfg.quickTry then return end
    local family=Fast.key(rig,snap,"kit")
    local src,t=Fast.findModel(function(r) return r.kit==family end)
    if not src then return end
    local textures,paint={},{}
    for _,v in ipairs(Fast.cloth) do
        local slot=v[1]
        local id=snap[slot] or 0
        if id~=(t.snap[slot] or 0) then
            if id==0 then textures[slot]=false
            else
                local key=slot.."/"..id
                for _,e in ipairs(Fast.fabrics) do
                    if e.key==key then textures[slot]=e.texture break end
                end
                if not textures[slot] then return end
            end
        end
    end
    for _,key in ipairs(colors) do
        local from,to=t.snap[key],snap[key]
        if to and from and (from[1]~=to[1] or from[2]~=to[2] or from[3]~=to[3]) then
            paint[key]=Color3.new(to[1],to[2],to[3])
        elseif (from==nil)~=(to==nil) then return end
    end
    if not next(textures) and not next(paint) then return end
    local m
    local ok=pcall(function()
        m=assert(src:Clone())
        for _,v in ipairs(Fast.cloth) do
            local texture=textures[v[1]]
            if texture~=nil then
                local obj=m:FindFirstChildOfClass(v[2])
                if texture then
                    obj=obj or Instance.new(v[2])
                    obj[v[3]]=texture
                    obj.Parent=m
                elseif obj then obj:Destroy() end
            end
        end
        if next(paint) then
            local bc=m:FindFirstChildOfClass("BodyColors")
            if bc then for field,color in pairs(paint) do bc[field.."3"]=color end end
            for _,p in ipairs(m:GetChildren()) do
                if p:IsA("BasePart") then
                    local color=paint[Fast.colorName(p.Name)]
                    if color then p.Color=color end
                end
            end
        end
    end)
    if ok then return Fast.capture(m,rig,snap,false) end
    if m then m:Destroy() end
end

-- Kiểm tra hình dáng nền trước khi đổi một phần. Không gọi ApplyDescription trên nhân vật thật.
function Fast.sameBody(a,b)
    for i=4,#slots do
        local k=slots[i]
        if (a[k] or 0)~=(b[k] or 0) then return false end
    end
    return true
end
function Fast.matches(d,snap)
    -- Roblox có thể sắp xếp lại phụ kiện. Đối chiếu theo ID và loại.
    for _,k in ipairs(slots) do if (d[k] or 0)~=(snap[k] or 0) then return false end end
    for _,k in ipairs(sizes) do
        if snap[k] and math.abs((d[k] or -1)-snap[k])>0.0001 then return false end
    end
    for _,k in ipairs(colors) do
        local a,b=d[k],snap[k]
        if b and (not a or math.abs(a.R-b[1])>0.004 or math.abs(a.G-b[2])>0.004 or math.abs(a.B-b[3])>0.004) then return false end
    end
    local counts={}
    for _,v in ipairs(snap.items) do
        local k=tostring(v.id).."/"..tostring(v.kind)
        counts[k]=(counts[k] or 0)+1
    end
    local items=d:GetAccessories(true)
    if #items~=#snap.items then return false end
    for _,v in ipairs(items) do
        local k=tostring(v.AssetId).."/"..tostring(accName(v))
        if (counts[k] or 0)<1 then return false end
        counts[k]=counts[k]-1
    end
    return true
end
function Fast.applied(h,snap)
    local ok,d=pcall(function() return h:GetAppliedDescription() end)
    if not ok or not d then return false end
    local checked,match=pcall(Fast.matches,d,snap)
    d:Destroy()
    return checked and match
end
function Fast.increment(res)
    if not cfg.quickTry or (Fast.cooldown or 0)>os.clock() then return end
    local src,prev=Fast.findModel(function(t)
        return t.native and t.rig==res.rig and Fast.sameBody(t.snap,res.snap)
    end)
    if not src then return end
    local m,holder,tried
    local ok=pcall(function()
        m=assert(src:Clone())
        local h=assert(m:FindFirstChildOfClass("Humanoid"))
        assert(h.ApplyDescriptionAsync and h.RigType.Name==res.rig)
        -- Những mẫu sao chép từ game có thể không có mô tả hợp lệ trong Humanoid.
        if not Fast.applied(h,prev.snap) then prev.native=false error("UNSYNCED") end
        holder=make("ViewportFrame",gui,{Name="BuFitBuffer",Visible=false,Size=px(1,1),BackgroundTransparency=1})
        local sandbox=make("WorldModel",holder)
        local hrp=assert(partOf(m,"HumanoidRootPart"))
        for _,p in ipairs(m:GetDescendants()) do
            if p:IsA("BasePart") then p.Anchored=p==hrp p.CanCollide=false end
        end
        h.AutoRotate=false h.RequiresNeck=false h.EvaluateStateMachine=false
        h.BreakJointsOnDeath=false h.AutomaticScalingEnabled=true
        m.Parent=sandbox
        tried=true
        h:ApplyDescriptionAsync(res.desc,Enum.AssetTypeVerification.Always)
        assert(alive and m.Parent==sandbox and Fast.applied(h,res.snap))
        local n=0
        for _,o in ipairs(m:GetChildren()) do
            if o:IsA("Accessory") then
                n=n+1
                local handle=assert(partOf(o,"Handle"))
                -- Không dùng mẫu chưa gắn xong hoặc có phụ kiện trôi.
                assert(handle:FindFirstChild("AccessoryWeld") or handle:FindFirstChildOfClass("WrapLayer"))
            end
        end
        assert(n==#res.snap.items and partOf(m,"Head") and partOf(m,"HumanoidRootPart"))
        for _,v in ipairs(Fast.cloth) do
            if validId(res.snap[v[1]]) then
                local item=assert(m:FindFirstChildOfClass(v[2]))
                assert(item[v[3]]~="")
            end
        end
        m.Parent=nil
        Fast.clean(m)
        local _,size=m:GetBoundingBox()
        assert(size.Magnitude>0.1 and size.Magnitude<90)
    end)
    if holder then holder:Destroy() end
    if ok then return m end
    if m then m:Destroy() end
    if tried and alive then Fast.cooldown=os.clock()+20 end
end
function Fast.present(key)
    if S.model and S.modelKey==key then return true end
    for _,list in ipairs({Fast.models,Fast.ready}) do
        for _,e in ipairs(list) do if e.key==key then return true end end
    end
    return false
end
-- Chỉ cho các lượt thật đang xử lý chiếm chỗ. Tải trước không chặn một món khác.
function Fast.room(key)
    local n,now=0,os.clock()
    for k,job in pairs(Fast.running) do
        if job.epoch==Fast.epoch then
            local age=now-job.at
            -- Đừng bỏ một mẫu sắp tải xong chỉ vì mạng chậm.
            if k==key and not job.drop and age<25 then return false end
            if not job.warm and not job.drop and age<2.5 then n=n+1 end
        end
    end
    return n<2
end
function Fast.request(res,job)
    local result=Fast.increment(res)
    if result then return result end
    if not alive or not (job.epoch==Fast.epoch or res.ticket==S.queue) then return end
    if Fast.waiting~=res.key then
        if res.ticket and res.ticket~=S.queue then return end
        if job.warm and (S.busy or not S.open or job.serial~=Fast.serial) then return end
    end
    return buildRig(res)
end
local function render(res)
    local snap=res.snap or P.pack(res.desc)
    local key=res.key or Fast.key(res.rig,snap)
    res.snap,res.key=snap,key
    local ticket=res.ticket
    local cached=Fast.getModel(key,res.move)
    if cached then return cached end
    local model=Fast.live(res.from,res.rig,snap)
    if model then return Fast.capture(model,res.rig,snap,true) end
    local ok,localModel=pcall(Fast.restyle,res.rig,snap)
    if ok and localModel then return localModel end
    if not ticket and not res.warm then return buildRig(res) end
    if res.warm then
        if Fast.running[key] or S.busy then return end
    else
        Fast.waiting=key
        while not Fast.room(key) do
            task.wait(0.016)
            if not alive or S.queue~=ticket then return end
            cached=Fast.getModel(key,res.move)
            if cached then Fast.waiting=nil return cached end
        end
        Fast.waiting=nil
    end
    local job={at=os.clock(),epoch=Fast.epoch,warm=res.warm,serial=Fast.serial}
    Fast.running[key]=job
    if ticket then Fast.currentKey=key end
    local built,result=pcall(Fast.request,res,job)
    local mine=Fast.running[key]==job
    if mine then Fast.running[key]=nil end
    if not built then error(result) end
    if not result then return end
    if not alive or not mine then result:Destroy() return end
    if job.epoch==Fast.epoch then Fast.capture(result,res.rig,snap,true) end
    if ticket and S.queue~=ticket then
        if job.epoch==Fast.epoch and Fast.waiting==key then Fast.saveModel(key,result)
        else result:Destroy() end
        return
    end
    return result
end

function P.unpack(r)
    local d=Instance.new("HumanoidDescription")
    for _,k in ipairs(slots) do if validId(r[k]) or r[k]==0 then d[k]=r[k] end end
    for _,k in ipairs(sizes) do if type(r[k])=="number" then d[k]=math.clamp(r[k],0,3) end end
    for _,k in ipairs(colors) do
        local a=r[k]
        if type(a)=="table" then d[k]=Color3.new(a[1],a[2],a[3]) end
    end
    local acc={}
    for _,v in ipairs(r.items or {}) do
        if validId(v.id) and type(v.kind)=="string" then
            local item={AssetId=v.id,AccessoryType=Enum.AccessoryType[v.kind],IsLayered=v.layer==true}
            if item.IsLayered then item.Order=v.order or (#acc+1) item.Puffiness=v.puff end
            for _,k in ipairs({"Position","Rotation","Scale"}) do
                local t=v[k]
                if type(t)=="table" then item[k]=Vector3.new(t[1],t[2],t[3]) end
            end
            table.insert(acc,item)
        end
        if #acc>=40 then break end
    end
    d:SetAccessories(acc,true)
    X.decoded[d]=r.bu or {}
    return d
end
local function humanoid()
    return me.Character and me.Character:FindFirstChildOfClass("Humanoid")
end
local function original()
    local h=humanoid()
    if not h or h.Health<=0 then error("NO_CHARACTER") end
    local ok,d=pcall(function() return h:GetAppliedDescription() end)
    if ok and d then return d,{from=me.Character} end
    return Fast.description("user",me.UserId)
end
function P.base()
    if S.d then return S.d:Clone() end
    if worn then return worn.look:Clone() end
    return original()
end
local slotText={Shirt={"Áo","Shirt"},Pants={"Quần","Pants"},GraphicTShirt={"Áo thun","T-shirt"},Face={"Mặt","Face"},
    Head={"Đầu","Head"},Torso={"Thân","Torso"},LeftLeg={"Chân trái","Left leg"},RightLeg={"Chân phải","Right leg"},
    LeftArm={"Tay trái","Left arm"},RightArm={"Tay phải","Right arm"},Hair={"Tóc","Hair"},Hat={"Mũ","Hat"},
    Back={"Lưng","Back"},Neck={"Cổ","Neck"},Waist={"Eo","Waist"},Front={"Trước ngực","Front"},Shoulder={"Vai","Shoulder"},
    Jacket={"Áo khoác","Jacket"},Sweater={"Áo len","Sweater"},DressSkirt={"Váy","Skirt"},Shorts={"Quần ngắn","Shorts"}}
function P.slot(k)
    local t=slotText[k]
    return t and T(t[1],t[2]) or k
end
function P.inventory(d)
    local list={}
    if not d then return list end
    for _,k in ipairs(slots) do
        if validId(d[k]) then table.insert(list,{id=d[k],kind=k,field=k}) end
    end
    for _,a in ipairs(d:GetAccessories(true)) do
        if validId(a.AssetId) then table.insert(list,{id=a.AssetId,kind=accName(a)}) end
    end
    return list
end
function P.cost(raw,id)
    if not validId(id) then return end
    S.names[id]=raw.Name or S.names[id]
    local price=tonumber(raw.PriceInRobux or raw.Price or raw.LowestPrice)
    local state=tostring(raw.PriceStatus or ""):lower()
    if raw.IsForSale==false or state:find("off sale") or state:find("offsale") then
        S.prices[id]=false
    elseif price and price>=0 then S.prices[id]=price
    elseif state=="free" then S.prices[id]=0 end
end
function P.amount(v)
    if type(v)~="number" then return "R$ —" end
    if v==0 then return T("Miễn phí","Free") end
    local n=tostring(math.floor(v)):reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","")
    return "R$ "..n
end
function P.total()
    local sum,n,total,seen=0,0,0,{}
    local d=S.before and S.compareD or S.d
    for _,v in ipairs(P.inventory(d)) do
        if not seen[v.id] then
            seen[v.id]=true
            total=total+1
            local cost=S.prices[v.id]
            if type(cost)=="number" then n=n+1 sum=sum+cost end
        end
    end
    U.value.Text=(total==0 and T("Danh sách đồ","Worn items")) or
        ((n>0 and P.amount(sum) or "R$ —").."  ·  "..n.."/"..total..T(" có giá"," priced"))
end
function P.pricing()
    S.priceTicket=(S.priceTicket or 0)+1
    local ticket=S.priceTicket
    P.total()
    task.delay(0.5,function()
        if not alive or ticket~=S.priceTicket then return end
        local need,seen={},{}
        for _,v in ipairs(P.inventory(S.before and S.compareD or S.d)) do
            if not seen[v.id] and S.prices[v.id]==nil then table.insert(need,v.id) seen[v.id]=true end
        end
        if #need==0 then return end
        local ok,info=pcall(function() return AES:GetBatchItemDetailsAsync(need,Enum.AvatarItemType.Asset) end)
        if ok and type(info)=="table" then
            for _,v in ipairs(info) do P.cost(v,tonumber(v.Id or v.AssetId)) end
        end
        if not alive or ticket~=S.priceTicket then return end
        P.total()
        local tries=0
        for _,id in ipairs(need) do
            if not alive or ticket~=S.priceTicket then return end
            if S.prices[id]==nil and tries<(cfg.lite and 2 or 8) then
                tries=tries+1
                local got,raw=pcall(function() return market:GetProductInfoAsync(id,Enum.InfoType.Asset) end)
                if got and raw then P.cost(raw,id) end
                task.wait(0.16)
            end
        end
        if alive and ticket==S.priceTicket then
            P.total()
            if S.tab==3 and S.edit==2 then P.fill(true) end
        end
    end)
end
local function push(stack,snapshot)
    table.insert(stack,snapshot)
    if #stack>24 then table.remove(stack,1) end
end
local function clearScene()
    X.dropPreview()
    S.shot=(S.shot or 0)+1
    if S.scene then S.scene:Destroy() S.scene=nil end
    if S.compareD then S.compareD:Destroy() S.compareD=nil end
    S.before=false
    if alive and S.model then S.model.Parent=world end
end
local function dispose(keep)
    clearScene()
    if S.model then
        if keep and S.modelKey and S.cacheEpoch==Fast.epoch then Fast.saveModel(S.modelKey,S.model)
        else S.model:Destroy() end
        S.model,S.modelKey,S.cacheEpoch=nil,nil,nil
    end
    if S.d then S.d:Destroy() S.d=nil end
    S.title,S.snap,S.bounds=nil,nil,nil
    U.rig.Text=""
end
function P.cancel()
    S.queue=S.queue+1
    S.priceTicket=(S.priceTicket or 0)+1
    S.busy=false
    Fast.stopAhead()
    Fast.currentKey=nil
    Fast.waiting,Fast.pending=nil,nil
    Fast.hide()
end
local function errorText(err)
    if tostring(err):find("NO_SET",1,true) then return T("Không tìm được set. Thử tăng ngân sách hoặc rút gọn từ khóa.","No match. Raise budget or simplify keywords.") end
    if tostring(err):find("R15_ONLY",1,true) then return T("Món này cần R15. Hãy thử đồ 2D.","Requires R15. Try classic clothes.") end
    if tostring(err):find("NO_CHARACTER",1,true) then return T("Đợi nhân vật tải xong.","Wait for your character.") end
    return T("Không tải được mẫu. Kiểm tra ID hoặc thử lại.","Could not load. Check the ID or retry.")
end
-- Các thao tác sửa gom vào bản xem trước. Chỉ nút Áp dụng mới thay lớp nhân vật.
function P.load(title,producer,opt)
    opt=opt or {}
    local pending=opt.key and (opt.key.."/"..tostring(S.part))
    if pending and S.busy and pending==Fast.pending then return end
    P.cancel()
    Fast.pending=pending
    local ticket,epoch=S.queue,Fast.epoch
    local char=me.Character
    S.busy=true
    if not opt.silent then X.respawning=false end
    S.starting=opt.silent==true
    P.static()
    note(T("Đang dựng mẫu 3D…","Building 3D preview…"))
    local pic=Fast.thumb(opt.thumb or (producer==original and me.UserId or nil),opt.kind)
    -- Gom những thao tác chạm sát nhau. Mẫu hiện có và thao tác hoàn tác đi ngay ở lượt kế.
    task.delay(0,function()
        if not alive or ticket~=S.queue then return end
        local d,model,snap,rig,meta,key
        local ok,err=pcall(function()
            local h=humanoid()
            if not h or h.Health<=0 then error("NO_CHARACTER") end
            rig=h.RigType.Name
            d,meta=producer()
            if ticket~=S.queue then return end
            snap=P.pack(d)
            snap.bu=X.sanitize(X.decoded[d] or (opt.resetFX and {} or X.fx))
            key=Fast.key(rig,snap)
            model=render({desc=d,rig=rig,snap=snap,key=key,from=meta and meta.from,
                ticket=ticket,move=not opt.compare})
            if not alive or ticket~=S.queue then return end
            local _,size=model:GetBoundingBox()
            assert(size.Magnitude>0.01)
        end)
        if not ok or not alive or ticket~=S.queue or char~=me.Character then
            if d then d:Destroy() end
            if model then model:Destroy() end
            if alive and ticket==S.queue then
                S.busy=false
                Fast.hide()
                P.static()
                if S.d then P.pricing() end
                if not ok then warn("[Bu Skin Blox]",err) end
                note(errorText(err),true)
            end
            return
        end
        if opt.compare then
            clearScene()
            S.before=true
            S.model.Parent=nil
            S.scene=model S.compareD=d
        else
            if S.snap and not opt.silent then
                local previous={snap=S.snap,name=S.title}
                if opt.move=="undo" then table.remove(S.back) push(S.forward,previous)
                elseif opt.move=="redo" then table.remove(S.forward) push(S.back,previous)
                else push(S.back,previous) S.forward={} end
            end
            dispose(S.modelKey~=key)
            S.d,S.model,S.snap=d,model,snap
            S.modelKey,S.cacheEpoch=key,epoch
            X.fx=copy(snap.bu)
            X.draft=opt.uid
            S.title=(meta and meta.title) or title
            if opt.log then
                table.insert(S.log,1,{name=S.title,snap=snap,thumb=opt.thumb or (meta and meta.id),kind=opt.kind})
                if #S.log>32 then table.remove(S.log) end
            end
            if opt.key then S.selected=opt.key end
        end
        model.Parent=world
        U.rig.Text=rig
        S.busy=false
        Fast.hide()
        P.scene()
        P.static()
        P.pricing()
        local rebuild=S.tab==3 or S.tab==7 or S.tab==8 or (S.tab==4 and (X.page~="" or opt.log))
            or (S.tab==1 and S.source~=1 and opt.log)
        if rebuild then P.fill(true) else
            P.highlight()
            if S.tab==2 or S.tab==4 or X.page=="week" or S.source~=1 then P.images() end
        end
        note(opt.compare and T("Đồ gốc · Nhấn Sau để quay lại.","Original · Press After to return.") or
            T("Đã xem trước · Nhấn Áp dụng để mặc","Preview ready · Tap Apply to wear"))
        if opt.rewear then P.apply(true) end
        if opt.after then opt.after() end
        Fast.label(meta,ticket)
    end)
    Fast.placeholder(ticket,pic)
end
function P.edit(title,fn,opt)
    P.load(title,function()
        local d=P.base()
        local ok,err=pcall(fn,d)
        if not ok then d:Destroy() error(err) end
        return d
    end,opt)
end
function P.history(action)
    if S.busy then return end
    local stack=action=="undo" and S.back or S.forward
    local v=stack[#stack]
    if not v then note(T("Không còn bước nào.","No more steps.")) return end
    P.load(v.name,function() return P.unpack(v.snap) end,{move=action})
end
function P.undo() P.history("undo") end
function P.redo() P.history("redo") end
function P.compare()
    if S.busy or not S.model then return end
    if S.before then
        clearScene() P.scene() P.static() P.pricing()
        note(T("Đang xem bản phối","Showing your edit"))
    else P.load("",original,{compare=true}) end
end
function P.favorite() X.saveLook() end
function P.apply(auto)
    if S.busy or not S.model or S.before then note(T("Chọn bản phối trước.","Choose an edited look."),true) return end
    local ok,success=pcall(wear,S.model,S.d)
    if ok and success then
        S.autoTicket=S.autoTicket+1
        S.applied={name=S.title,snap=S.snap,uid=X.draft}
        if X.draft and not auto then X.countWear(X.draft) end
        if not auto then X.flash(S.open and stage or root,cfg.transition) end
        note(auto and T("Đã mặc lại sau hồi sinh.","Reapplied after respawn.") or T("Đã mặc · Chỉ hiển thị trên máy bạn","Applied · Visible only to you"))
    else note(T("Không thể mặc. Thử mẫu R6 hoặc R15 khác.","Cannot wear this look. Try another rig."),true) end
end
function P.restore()
    S.autoTicket=S.autoTicket+1
    S.applied=nil
    X.fx={} X.draft=nil
    restoreLocal()
    S.pose,S.face=1,1
    P.load(T("Đồ gốc","Original"),original,{resetFX=true})
    note(T("Đã trả về đồ gốc.","Original restored."))
end

-- Xoay tay, chân và phụ kiện trên bản sao dùng riêng trong phòng chụp.
local function pose(model)
    local head=model:FindFirstChild("Head")
    local fc=head and head:FindFirstChildWhichIsA("FaceControls",true)
    if fc and S.face>1 then
        pcall(function()
            fc.LeftLipCornerPuller=0.95
            fc.RightLipCornerPuller=0.95
            if S.face==3 then fc.LeftEyeClosed=1 else fc.JawDrop=0.21 end
        end)
    end
    if S.pose==1 then return fc~=nil end
    local parts,offsets={},{}
    for _,v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Anchored=true
            if v.Parent==model then parts[v.Name]=v end
        end
    end
    for _,v in ipairs(model:GetDescendants()) do
        if v:IsA("Weld") or v:IsA("WeldConstraint") then
            local a,b=v.Part0,v.Part1
            if a and b then
                if a.Parent~=model then a,b=b,a end
                if a.Parent==model and b.Parent~=model then
                    table.insert(offsets,{a,b,a.CFrame:ToObjectSpace(b.CFrame)})
                end
            end
        end
    end
    local function joint(side,limb,rx,rz)
        local arm=limb=="Arm"
        local upper=parts[side.."Upper"..limb] or parts[side.." "..limb]
        if not upper then return end
        local att=attachment(upper,side..(arm and "Shoulder" or "Hip").."RigAttachment")
        local point=att and (upper.CFrame*att).Position or (upper.CFrame*CFrame.new(0,upper.Size.Y*0.4,0)).Position
        local mat=CFrame.new(point)*CFrame.Angles(math.rad(rx),0,math.rad(rz))*CFrame.new(-point)
        for _,name in ipairs({upper.Name,side.."Lower"..limb,side..(arm and "Hand" or "Foot")}) do
            local part=parts[name]
            if part then part.CFrame=mat*part.CFrame end
        end
    end
    if S.pose==2 then joint("Right","Arm",12,148) joint("Left","Arm",0,-14)
    elseif S.pose==3 then joint("Left","Arm",0,-106) joint("Right","Arm",0,106) joint("Right","Leg",-30,16)
    elseif S.pose==4 then
        joint("Right","Arm",73,12) joint("Left","Arm",-50,-12)
        joint("Left","Leg",42,-4) joint("Right","Leg",-42,5)
    end
    for _,v in ipairs(offsets) do v[2].CFrame=v[1].CFrame*v[3] end
    return fc~=nil
end
function P.orbit()
    local size=S.bounds
    if not size or view.AbsoluteSize.Y<1 then return end
    local aspect=math.max(0.1,view.AbsoluteSize.X/view.AbsoluteSize.Y)
    local radius=math.sqrt(size.X^2+size.Z^2)*0.5
    local d=(math.max(size.Y*0.53,radius/aspect)/math.tan(math.rad(16))+radius*0.72)/S.zoom
    local t,a=S.tilt,S.angle
    local focus=S.focus+Vector3.new(0,S.pan*size.Y,0)
    local eye=focus+Vector3.new(math.sin(a)*math.cos(t)*d,math.sin(t)*d,-math.cos(a)*math.cos(t)*d)
    camera.CFrame=CFrame.lookAt(eye,focus)
end
function P.zoom(delta)
    S.zoom=math.clamp(S.zoom+delta,0.55,2.7)
    P.orbit()
end
local function fit(model)
    local box,size=model:GetBoundingBox()
    S.bounds,S.focus=size,box.Position
    P.orbit()
end
local function baseScene()
    if not S.model then return end
    if S.before then fit(S.scene) return end
    clearScene()
    if S.pose==1 and S.face==1 then fit(S.model) return end
    local duplicate=S.model:Clone()
    S.model.Parent=nil
    S.scene=duplicate
    duplicate.Parent=world
    local ok,dynamic=pcall(pose,duplicate)
    if not ok then warn("[Bu Studio]",dynamic) end
    fit(duplicate)
    if S.face>1 and not dynamic then
        local ticket=S.shot
        local d=S.d:Clone()
        local rig=U.rig.Text
        d.Face=S.face==2 and 7699174 or 7074864
        task.spawn(function()
            local good,shot=pcall(render,{desc=d,rig=rig})
            d:Destroy()
            if not alive or S.shot~=ticket or S.scene~=duplicate then
                if good then shot:Destroy() end
                return
            end
            if not good then note(T("Đầu này không hỗ trợ biểu cảm.","Expression unavailable on this head."),true) return end
            X.dropPreview()
            duplicate:Destroy()
            S.scene=shot
            shot.Parent=world
            pcall(pose,shot)
            fit(shot)
            X.preview()
        end)
    end
end
function P.scene()
    X.dropPreview()
    baseScene()
    X.preview()
end
view:GetPropertyChangedSignal("AbsoluteSize"):Connect(P.orbit)
view.InputBegan:Connect(function(i)
    if pointer(i) then S.drag={who=i,x=i.Position.X,y=i.Position.Y,a=S.angle,t=S.tilt} end
end)
listen(Input.InputChanged,function(i)
    local d=S.drag
    if d and moving(i,d.who) then
        S.angle=d.a+(i.Position.X-d.x)*0.017
        S.tilt=math.clamp(d.t+(i.Position.Y-d.y)*0.008,-1.23,1.23)
        P.orbit()
    end
end)
listen(Input.InputEnded,function(i) if S.drag and i==S.drag.who then S.drag=nil end end)
function P.photo(kind)
    if kind=="studio" and (not S.model or S.busy) then note(T("Chọn mẫu trước.","Choose a look first."),true) return end
    S.photo=kind
    if kind and U.stats then U.stats.Visible=false U.worn.Visible=false end
    if kind then
        U.photo.Visible=true
        panel.Visible=false U.float.Visible=false
        if kind=="studio" then
            stage.Parent=U.photo
            stage.Position=px(0,0) stage.Size=full
            view.Position=px(0,0) view.Size=full
            for _,v in ipairs({U.name,U.rig,U.value,U.plus,U.minus}) do v.Visible=false end
            P.orbit()
        end
    else
        stage.Parent=panel
        for _,v in ipairs({U.name,U.rig,U.value,U.plus,U.minus}) do v.Visible=true end
        U.photo.Visible=false
        P.layout()
    end
end

function Fast.shopDescription(item,h)
    if item.field then
        if item.field=="RightLeg" and h.RigType==Enum.HumanoidRigType.R6 then error("R15_ONLY") end
        local d=P.base()
        d[item.field]=item.id
        if item.field=="Head" then d.Face=0 end
        return d
    end
    return shopLook(item,h)
end
-- Chỉ chuẩn bị những thẻ thực sự ở trong khung nhìn, từng mẫu một.
-- Không sửa S.d, lịch sử, lựa chọn hay bản đang mặc khi tải nền.
function Fast.stopAhead()
    Fast.serial=Fast.serial+1
    Fast.first,Fast.second,Fast.basis,Fast.follow=nil,nil,nil,nil
end
function Fast.allow(serial)
    return alive and cfg.ahead and not cfg.ultra and S.open and not S.photo and not S.busy
        and S.model~=nil and S.d~=nil and not S.before and serial==Fast.serial
end
function Fast.prime(model)
    if Fast.priming or cfg.ultra then return end
    Fast.priming=true
    task.defer(function()
        pcall(function()
            if not alive or not Fast.info[model] then return end
            local assets={}
            for _,o in ipairs(model:GetDescendants()) do
                if o:IsA("MeshPart") or o:IsA("SpecialMesh") or o:IsA("Decal") or o:IsA("Shirt")
                    or o:IsA("Pants") or o:IsA("ShirtGraphic") then
                    assets[#assets+1]=o
                    if #assets>=40 then break end
                end
            end
            if #assets>0 then game:GetService("ContentProvider"):PreloadAsync(assets) end
        end)
        Fast.priming=false
    end)
end
function Fast.prepare(row,serial)
    if not row or not row.inView or not Fast.allow(serial) or not row.offer then return end
    if Fast.warming then
        Fast.follow={row=row,serial=serial}
        return
    end
    local now=os.clock()
    if not Fast.started or now-Fast.started>=10 then Fast.started=now Fast.used=0 end
    if Fast.used>=(cfg.lite and 2 or 5) then return end
    local h=humanoid()
    if not h or h.Health<=0 then return end
    local epoch,rig=Fast.epoch,h.RigType.Name
    local d,m,key
    Fast.warming=true
    local ok=pcall(function()
        local offer=row.offer
        if offer.item then d=Fast.shopDescription(offer.item,h)
        elseif offer.snap then d=P.unpack(offer.snap) else return end
        local snap=P.pack(d)
        key=Fast.key(rig,snap)
        if not Fast.allow(serial) or Fast.present(key) or Fast.running[key] then return end
        Fast.used=Fast.used+1
        m=render({desc=d,rig=rig,snap=snap,key=key,warm=true})
    end)
    if d then d:Destroy() end
    if m then
        local picked=Fast.waiting==key or (S.busy and row.key and Fast.pending==row.key.."/"..tostring(S.part))
        if ok and epoch==Fast.epoch and alive and (picked or Fast.allow(serial)) and not Fast.present(key) then
            m.Parent=nil
            if picked then Fast.saveModel(key,m)
            else Fast.remember(Fast.ready,{key=key,obj=m}) Fast.prime(m) end
        else m:Destroy() end
    end
    Fast.warming=false
    local follow=Fast.follow
    Fast.follow=nil
    if follow and Fast.allow(follow.serial) then
        task.delay(0.08,function() Fast.prepare(follow.row,follow.serial) end)
    end
end
function Fast.window(first,second)
    if not cfg.ahead or cfg.ultra or not S.model or S.before or S.busy then first,second=nil,nil end
    if cfg.lite then second=nil end
    if not first then
        if Fast.first then Fast.stopAhead() end
        return
    end
    if first==Fast.first and second==Fast.second and Fast.basis==S.modelKey then return end
    Fast.stopAhead()
    Fast.first,Fast.second,Fast.basis=first,second,S.modelKey
    local serial=Fast.serial
    task.delay(cfg.lite and 0.36 or 0.17,function()
        if not Fast.allow(serial) then return end
        Fast.prepare(first,serial)
        if second and Fast.allow(serial) then
            task.delay(0.33,function() Fast.prepare(second,serial) end)
        end
    end)
end
function Fast.listenCard(r,offer)
    r.offer=offer
    r.box.InputBegan:Connect(function(input)
        if not pointer(input) or not cfg.ahead or cfg.ultra or not r.inView then return end
        local serial=Fast.serial
        local pos=input.Position
        task.delay(0.045,function()
            if not Fast.allow(serial) or not r.inView or input.UserInputState==Enum.UserInputState.End then return end
            if math.abs(input.Position.Y-pos.Y)<8 and math.abs(input.Position.X-pos.X)<8 then Fast.prepare(r,serial) end
        end)
    end)
end

-- Danh sách chỉ tải hình ở gần phần đang hiển thị.
function P.images()
    if not S.open or not S.rows or S.photo then return end
    local factor=math.max(0.1,S.factor or 1)
    local y=U.list.CanvasPosition.Y/factor
    local pad=cfg.lite and 18 or 86
    local h=U.list.AbsoluteSize.Y/factor
    local first,second
    for _,r in ipairs(S.rows) do
        if r.img or r.offer then
            local pos=r.y-y
            if r.box.AbsolutePosition and U.list.AbsolutePosition and r.box.AbsoluteSize.Y>0 then
                pos=(r.box.AbsolutePosition.Y-U.list.AbsolutePosition.Y)/factor
            end
            local visible=pos+60>-pad and pos<h+pad
            if r.img then
                if visible and r.img.Image~=r.src then r.img.Image=r.src
                elseif not visible and cfg.lite and r.img.Image~="" then r.img.Image="" end
            end
            if r.offer then
                r.inView=pos+60>16 and pos<h-16
                if r.inView and (not r.key or r.key~=S.selected) then
                    if not first then first=r elseif not second then second=r end
                end
            end
        end
    end
    Fast.window(first,second)
end
U.list:GetPropertyChangedSignal("CanvasPosition"):Connect(P.images)
U.list:GetPropertyChangedSignal("AbsoluteSize"):Connect(P.images)
function P.highlight()
    for _,r in ipairs(S.rows or {}) do
        if r.key then r.box.BackgroundColor3=r.key==S.selected and c.active or c.tile end
    end
end
local function row(h,passive)
    local o=passive and frame(U.list,c.tile,10) or button(U.list,"",c.tile,c.text)
    place(o,0,S.y,S.left-7,h)
    local r={box=o,y=S.y}
    table.insert(S.rows,r)
    S.y=S.y+h+6
    return o,r
end
function P.card(title,sub,id,kind,key,fn,del,tagText,offer)
    local box,r=row(60)
    r.key=key
    if offer then Fast.listenCard(r,offer) end
    local w=S.left-7
    if id and validId(id) then
        local bg=frame(box,rgb(56,61,77),9)
        place(bg,5,5,50,50)
        r.img=make("ImageLabel",bg,{Image="",BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,Size=full})
        r.src="rbxthumb://type="..(kind or "Asset").."&id="..tostring(id).."&w=150&h=150"
    else
        local mark=centered(box,"B",22,c.mint,true)
        place(mark,6,6,44,48)
    end
    local name=label(box,title,15,c.text,true)
    local tag=label(box,sub,13,c.dim,false)
    local width=w-(del and 114 or 76)
    place(name,65,6,width,24) place(tag,65,30,width,22)
    bind(box,fn)
    if del then
        local remove=action(box,tagText or "×",del,tagText and 13 or 21)
        remove.TextColor3=tagText and c.mint or c.bad
        place(remove,w-43,11,37,38)
    end
end
function P.line(text)
    local o=label(U.list,text,13,c.dim,false)
    o.TextWrapped=true o.TextTruncate=Enum.TextTruncate.None
    place(o,4,S.y,S.left-16,39)
    S.y=S.y+44
end
function P.choices(names,active,fn,cols)
    cols=cols or #names
    local w=(S.left-7-5*(cols-1))/cols
    for i,name in ipairs(names) do
        local b=action(U.list,name,function() fn(i) end,13)
        if i==active then b.BackgroundColor3=c.active b.TextColor3=c.mint end
        place(b,((i-1)%cols)*(w+5),S.y+math.floor((i-1)/cols)*43,w,38)
    end
    S.y=S.y+math.ceil(#names/cols)*43
end
function P.setting(name,text,fn)
    local box=row(45)
    local w=S.left-7
    place(label(box,name,14,c.text,true),12,0,w-125,45)
    local tag=label(box,text,13,c.mint,true)
    tag.TextXAlignment=Enum.TextXAlignment.Right
    place(tag,w-116,0,104,45)
    bind(box,fn)
end
function P.stepper(name,value,fn)
    local box=row(45,true)
    local w=S.left-7
    place(label(box,name,14,c.text,true),10,0,w-160,45)
    place(action(box,"−",function() fn(-1) end,20),w-145,3,40,39)
    place(centered(box,value,14,c.mint,true),w-105,0,60,45)
    place(action(box,"+",function() fn(1) end,19),w-45,3,40,39)
end
function P.chips(names,active,fn,widths)
    local w=S.left
    for i,name in ipairs(names) do
        local bw=widths and widths[i]*w or w/#names
        local x=S.chipX
        local b=action(U.chips,name,function() fn(i) end,13)
        if active==i then b.BackgroundColor3=c.active b.TextColor3=c.mint end
        place(b,x,S.chipY,bw-4,33)
        S.chipX=x+bw
    end
    S.chipX=0 S.chipY=S.chipY+38
end
function P.reflow()
    local y=S.top
    if U.field.Visible then
        local sw=X.page=="" and S.tab==1 and S.source==1 and 0 or 70
        place(U.field,14,y,S.left-sw,37)
        U.search.Visible=sw>0
        place(U.search,14+S.left-64,y,64,37)
        y=y+43
    else U.search.Visible=false end
    place(U.chips,14,y,S.left,S.chipY or 0)
    y=y+(S.chipY or 0)
    place(U.list,14,y,S.left,math.max(60,S.endY-y))
    task.defer(P.images)
end
function P.field(value,placeholder,send)
    S.typing=true
    U.field.Visible=value~=nil
    U.input.PlaceholderText=placeholder or ""
    U.input.Text=value or ""
    U.search.Text=send or T("Tìm","Find")
    S.typing=false
end
function P.fill(keep)
    if not alive then return end
    local previous=U.list.CanvasPosition
    U.chips:ClearAllChildren()
    U.list:ClearAllChildren()
    S.y,S.chipX,S.chipY=0,0,0
    S.rows={}
    X.inputKey=nil X.submit=nil
    P.field(nil)
    local fn=X.pages[X.page] or ({P.players,P.shop,P.mix,X.library,P.studio,P.settings,X.actions,X.effects})[S.tab]
    fn()
    P.reflow()
    U.list.CanvasSize=px(0,math.max(0,S.y-5))
    U.list.CanvasPosition=keep and previous or Vector2.new(0,0)
    P.highlight()
    P.images()
end
function P.tab(index)
    X.page="" X.assign=nil
    if not cfg.lite and not cfg.ultra and S.tab~=index then
        U.list.ScrollBarImageTransparency=1
        tween(U.list,{ScrollBarImageTransparency=0},0.19)
        U.tabs[index].TextTransparency=0.7 tween(U.tabs[index],{TextTransparency=0},0.2)
    end
    if S.before and not S.busy then P.compare() end
    if S.tab~=index and S.busy and not S.starting then P.cancel() end
    S.tab=index
    S.confirm=nil
    P.static()
    P.fill()
    if index==7 and (X.mode==2 or X.mode==3) then X.animSearch(false)
    elseif index==2 and not S.shopStarted then P.browse(false)
    elseif index==5 then note(T("Kéo để xoay · Chạm ảnh toàn màn để thoát","Drag to orbit · Tap fullscreen photo to exit"))
    elseif index==3 then note(T("Chỉnh mẫu rồi nhấn Áp dụng","Edit your look, then tap Apply"))
    else note(T("Thay đổi chỉ hiển thị trên máy bạn","Changes are visible only to you")) end
end
function P.language()
    cfg.lang=cfg.lang=="VI" and "EN" or "VI"
    save()
    P.static() P.fill(true) P.total()
    note(T("Đã chuyển sang tiếng Việt","English enabled"))
end

local partNames={{"Toàn bộ","All"},{"Tóc","Hair"},{"Đầu + mặt","Head + face"},{"Áo","Top"},{"Quần","Pants"},
    {"Chân trái","L. leg"},{"Chân phải","R. leg"},{"Phụ kiện","Accessories"},{"Màu da","Skin tone"},
    {"Cơ thể","Body"},{"Mặt","Face"},{"Mũ","Hat"},{"Tay trái","L. arm"},{"Tay phải","R. arm"}}
local function partLabel(i) return T(partNames[i][1],partNames[i][2]) end
local function merge(base,other,part)
    local map={[3]={"Head","Face","HeadScale"},[4]={"Shirt","GraphicTShirt"},[5]={"Pants"},
        [6]={"LeftLeg"},[7]={"RightLeg"},[9]=colors,[10]={"Torso","LeftArm","RightArm","LeftLeg","RightLeg",
        "HeightScale","DepthScale","WidthScale","BodyTypeScale","ProportionScale"},[11]={"Face"},[13]={"LeftArm"},[14]={"RightArm"}}
    for _,k in ipairs(map[part] or {}) do base[k]=other[k] end
    if part==2 or part==4 or part==5 or part==8 or part==12 then
        local function match(a)
            local n=accName(a)
            if part==2 then return n=="Hair" end
            if part==4 then return n=="Shirt" or n=="TShirt" or n=="Sweater" or n=="Jacket" end
            if part==5 then return n=="Pants" or n=="Shorts" or n=="DressSkirt" end
            if part==12 then return n=="Hat" end
            return not a.IsLayered and n~="Hair"
        end
        local list={}
        for _,a in ipairs(base:GetAccessories(true)) do if not match(a) then table.insert(list,a) end end
        for _,a in ipairs(other:GetAccessories(true)) do if match(a) then table.insert(list,a) end end
        local order=0
        for _,a in ipairs(list) do if a.IsLayered then order=order+1 a.Order=order end end
        base:SetAccessories(list,true)
    end
end
function P.choose(source,value)
    local part=S.part
    P.load("",function()
        local res=readLook(source,value)
        if part~=1 then
            local d=P.base()
            merge(d,res.desc,part)
            res.desc:Destroy()
            res.desc=d
            res.from=nil
            res.title=partLabel(part).." · "..res.title
        end
        return res.desc,res
    end,{log=true,kind=source=="outfit" and "Outfit" or "Avatar",thumb=tonumber(value),key=source..tostring(value)})
end
function P.random()
    local people={}
    for _,p in ipairs(Players:GetPlayers()) do if p~=me then table.insert(people,p.UserId) end end
    P.load(T("Phối ngẫu nhiên","Shuffle"),function()
        local d=P.base()
        if #people==0 and #favorites>0 then
            d:Destroy() d=P.unpack(favorites[math.random(#favorites)].snap)
        elseif #people>0 then
            for _,part in ipairs({2,3,4,5,8,10}) do
                local id=people[math.random(#people)]
                local target=Players:GetPlayerByUserId(id)
                local h=target and target.Character and target.Character:FindFirstChildOfClass("Humanoid")
                if h then
                    local donor=h:GetAppliedDescription()
                    merge(d,donor,part) donor:Destroy()
                end
            end
        end
        local tone=Color3.fromHSV(math.random(),0.12+math.random()*0.34,0.72+math.random()*0.28)
        for _,k in ipairs(colors) do d[k]=tone end
        if humanoid().RigType==Enum.HumanoidRigType.R15 then
            d.HeightScale=math.random(90,105)/100 d.WidthScale=math.random(76,100)/100
        end
        return d
    end,{log=true})
end
function P.peopleRows(except)
    local people=Players:GetPlayers()
    table.sort(people,function(a,b) return a.Name:lower()<b.Name:lower() end)
    local q=S.filter:lower():gsub("^@","")
    for idx,p in ipairs(people) do
        if p~=except and (p.DisplayName.." "..p.Name.." "..p.UserId):lower():find(q,1,true) then
            P.card(cfg.hideNames and ("#"..idx) or p.DisplayName..(p==me and T("  ·  Bạn","  ·  You") or ""),cfg.hideNames and "BU" or "@"..p.Name,p.UserId,"Avatar","server"..p.UserId,
                function() P.choose("server",p.UserId) end)
        end
    end
    if #S.rows==0 then P.line(T("Không có người phù hợp.","No matching player.")) end
end
function P.players()
    local names={T("Máy chủ","Server"),"Roblox","Outfit ID",T("Hồ sơ +","Profile +")}
    P.field(S.source==1 and S.filter or S.lookup or "",({T("Tìm trong máy chủ…","Find a player…"),
        "@username / User ID","Outfit ID"})[S.source],T("Xem","View"))
    P.chips(names,S.source,function(i)
        if i==4 then X.open("people") return end
        S.source=i S.lookup="" S.partMenu=false P.fill()
    end)
    P.chips({T("Sao chép · ","Copy · ")..partLabel(S.part).."  ▾",T("Ngẫu nhiên","Shuffle")},S.partMenu and 1 or 0,
        function(i)
            if i==1 then S.partMenu=not S.partMenu P.fill() else P.random() end
        end,{0.65,0.35})
    if S.partMenu then
        local parts={}
        for i=1,#partNames do parts[i]=partLabel(i) end
        P.choices(parts,S.part,function(i) S.part=i S.partMenu=false P.fill() end,3)
        P.line(T("Mỗi lần chọn chỉ đổi phần này. Chọn Toàn bộ để sao chép cả bộ.","Only this section changes. Pick All to copy a full avatar."))
    elseif S.source==1 then P.peopleRows(S.except)
    else
        P.line(S.source==2 and T("Nhập username Roblox hoặc User ID rồi bấm Xem.","Enter a Roblox username or user ID, then tap View.")
            or T("Nhập ID bộ trang phục. ID món riêng dùng ở Shop.","Enter an outfit ID. Individual item IDs belong in Shop."))
        for _,v in ipairs(S.log) do
            if v.kind==(S.source==2 and "Avatar" or "Outfit") then
                P.card(v.name,T("Đã xem","Recent"),v.thumb,v.kind,nil,function() P.load(v.name,function() return P.unpack(v.snap) end,{thumb=v.thumb,kind=v.kind}) end,nil,nil,{snap=v.snap})
            end
        end
    end
end
function P.updatePeople(except)
    if X.page~="" or S.tab~=1 or S.source~=1 or S.partMenu then return end
    U.list:ClearAllChildren()
    S.rows={} S.y=0
    P.peopleRows(except)
    U.list.CanvasSize=px(0,S.y)
    U.list.CanvasPosition=Vector2.new(0,0)
    P.highlight() P.images()
end

local kinds={{"Tất cả","All"},{"Áo","Tops"},{"Quần","Bottoms"},{"Tóc","Hair"},{"Mũ","Hats"},{"Phụ kiện","Accessories"},
    {"Headless","Headless"},{"Korblox","Korblox"},{"Limited","Limited"},{"UGC","UGC"}}
local orders={{"Đề xuất","Featured"},{"Miễn phí","Free"},{"Đắt nhất","Highest"},{"Phổ biến","Popular"},{"Mới nhất","Newest"}}
local styles={{"Mọi kiểu","Any style"},{"Anime","Anime"},{"Y2K","Y2K"},{"Gothic","Gothic"},{"Cute","Cute"},{"Streetwear","Streetwear"}}
local function labels(array)
    local out={}
    for i,pair in ipairs(array) do out[i]=T(pair[1],pair[2]) end
    return out
end
local function parseAsset(r)
    local id=tonumber(r.Id or r.AssetId)
    local k=r.AssetType or r.AssetTypeId
    if typeof(k)=="EnumItem" then k=k.Name end
    if type(k)=="string" then k=tonumber(k) or k:match("([%w_]+)$") end
    local asset=typesByKey[k] or typesByKey[tonumber(r.AssetTypeId)]
    if not asset and type(k)=="string" then
        for name,t in pairs(typesByKey) do
            if type(name)=="string" and k:lower()==name:lower() then asset=t break end
        end
    end
    if not validId(id) or not asset then return end
    P.cost(r,id)
    return {id=id,title=r.Name or tostring(id),asset=asset}
end
local function fetch(q,category,sort,style,nextPage,cap)
    if nextPage then
        nextPage:AdvanceToNextPageAsync()
        return nextPage,nextPage:GetCurrentPage()
    end
    local id=q:match("^%d+$") or q:match("/catalog/(%d+)")
    if id then
        id=tonumber(id)
        assert(validId(id))
        local raw=market:GetProductInfoAsync(id,Enum.InfoType.Asset)
        return nil,{{Id=id,Name=raw.Name,AssetTypeId=raw.AssetTypeId,PriceInRobux=raw.PriceInRobux,IsForSale=raw.IsForSale}}
    end
    local params=CatalogSearchParams.new()
    local types={}
    for _,k in ipairs((groups[category] or groups[1])[2]) do table.insert(types,typesByKey[k]) end
    params.AssetTypes=types
    if cap then params.MaxPrice=cap end
    if category==9 then params.SalesTypeFilter=Enum.SalesTypeFilter.Collectibles end
    if category==10 then params.CategoryFilter=Enum.CatalogCategoryFilter.CommunityCreations end
    if sort==2 then params.MinPrice=0 params.MaxPrice=0
    elseif sort==3 then params.SortType=Enum.CatalogSortType.PriceHighToLow
    elseif sort==4 then params.SortType=Enum.CatalogSortType.Bestselling
    elseif sort==5 then params.SortType=Enum.CatalogSortType.RecentlyCreated end
    if style>1 then q=styles[style][2].." "..q end
    if category==7 or category==8 then q=kinds[category][2].." "..q end
    if q~="" then params.SearchKeyword=q end
    local pages=AES:SearchCatalogAsync(params)
    return pages,pages:GetCurrentPage()
end
local function shopPick(item)
    P.load(item.title,function() return Fast.shopDescription(item,humanoid()) end,
        {log=true,kind="Asset",thumb=item.id,key="shop"..item.id})
end
function P.browse(more)
    if more and (not S.pages or S.pages.IsFinished or S.fetching) then return end
    local pages=more and S.pages or nil
    if not more then X.cap=X.nextCap X.nextCap=nil end
    local cap=X.cap
    if not more and S.busy and not S.starting then P.cancel() P.static() end
    S.shopRev=S.shopRev+1
    local v=S.shopRev
    local q,cat,ord,style=S.shopQ:match("^%s*(.-)%s*$"),S.shop,S.sort,S.style
    S.fetching=true S.shopStarted=true S.picker=nil S.apiError=false
    if not more then
        S.items={} S.pages=nil S.itemSet={}
        if (cat==7 or cat==8) and ord==1 and style==1 and q=="" then
            local item=cat==7 and {field="Head",id=134082579,title="Headless Head"} or
                {field="RightLeg",id=139607718,title="Korblox Deathspeaker"}
            S.items[1]=item S.itemSet[item.id]=true
        end
    end
    P.fill(more)
    note(T("Đang tìm trên Shop…","Searching Shop…"))
    task.delay(0.045,function()
        if not alive or S.shopRev~=v then return end
        local ok,results,items=pcall(fetch,q,cat,ord,style,pages,cap)
        if not ok and not more and alive and S.shopRev==v then
            task.wait(0.7)
            if not alive or S.shopRev~=v then return end
            ok,results,items=pcall(fetch,q,cat,ord,style,pages,cap)
        end
        if not alive or S.shopRev~=v then return end
        S.fetching=false
        if ok then
            S.pages=results
            for _,raw in ipairs(items) do
                local row=parseAsset(raw)
                if row and not S.itemSet[row.id] and (not cap or (type(S.prices[row.id])=="number" and S.prices[row.id]<=cap)) and (ord~=2 or S.prices[row.id]==0) then
                    table.insert(S.items,row)
                    S.itemSet[row.id]=true
                end
            end
        else S.apiError=true warn("[Bu Shop]",results) end
        X.prune()
        if S.tab==2 and X.page=="" then
            P.fill(more)
            if not S.busy then
                if ok then note(T("Chọn món để phối trên mẫu 3D","Select an item to mix in 3D"))
                else note(T("Shop bận. Thử lại hoặc nhập ID món đồ.","Shop unavailable. Retry or enter item ID."),true) end
            end
        end
    end)
end
function P.shop()
    P.field(S.shopQ,T("Tên, ID hoặc link Catalog","Name, ID or Catalog link"))
    local sets={kinds,orders,styles}
    local key={"shop","sort","style"}
    P.chips({labels(kinds)[S.shop].." ▾",labels(orders)[S.sort].." ▾",labels(styles)[S.style].." ▾","+"},S.picker,function(i)
        if i==4 then X.open("catalog") return end
        if S.picker==i then S.picker=nil else S.picker=i end
        P.fill()
    end,{0.3,0.29,0.29,0.12})
    if S.picker then
        local k=key[S.picker]
        P.choices(labels(sets[S.picker]),S[k],function(i)
            S[k]=i
            if k=="shop" and (i==7 or i==8) then S.sort=1 S.style=1 S.shopQ="" end
            if S.shopQ:match("^%d+$") or S.shopQ:find("/catalog/",1,true) then S.shopQ="" end
            P.browse(false)
        end,3)
        return
    end
    P.choices({T("Set đồ","Sets"),"Emote",T("Gói động tác","Packs")},0,function(i)
        if i==1 then X.open("catalog") else X.mode=i X.q.motion="" P.tab(7) end
    end)
    for _,item in ipairs(S.items) do
        local tag=item.field and T("Bộ phận","Body part") or
            (isLayered(item.asset) and "3D · R15" or P.slot(item.asset.Name:gsub("Accessory$","")))
        P.card(item.title,P.amount(S.prices[item.id]).."  ·  "..tag,item.id,"Asset","shop"..item.id,function() shopPick(item) end,function() X.copyText(tostring(item.id)) end,"ID",{item=item})
    end
    if S.fetching then P.line(T("Đang tải kết quả…","Loading results…"))
    elseif S.apiError then P.choices({T("Thử lại","Retry")},0,function() P.browse(false) end)
    else
        if #S.items==0 then P.line(T("Không có món phù hợp. Thử đổi bộ lọc.","No results. Try a different filter.")) end
        if S.pages and not S.pages.IsFinished then
            P.choices({T("Xem thêm","Show more")},0,function() P.browse(true) end)
        end
    end
end

local colorPicks={rgb(255,226,198),rgb(232,184,145),rgb(190,133,94),rgb(126,82,58),rgb(76,49,39),rgb(247,247,249),
    rgb(38,40,48),rgb(249,210,70),rgb(253,167,194),rgb(165,137,234),rgb(112,204,241),rgb(107,230,193)}
local dims={
    {"Chiều cao","Height","HeightScale",0.9,1.05},{"Chiều ngang","Width","WidthScale",0.7,1},
    {"Độ dày","Depth","DepthScale",0.7,1},{"Kích thước đầu","Head size","HeadScale",0.95,1.05},
    {"Tỉ lệ cơ thể","Body type","BodyTypeScale",0,1},{"Dáng người","Proportion","ProportionScale",0,1}}
function P.mix()
    P.chips({T("Cơ thể","Body"),T("Món đang phối","Items"),T("Phối nhanh","Quick mix")},S.edit,function(i) S.edit=i P.fill() end)
    if S.edit==1 then
        local w=(S.left-7-25)/6
        for i,hue in ipairs(colorPicks) do
            local pick=button(U.list,"",hue,c.ink)
            place(pick,((i-1)%6)*(w+5),S.y+math.floor((i-1)/6)*37,w,32)
            bind(pick,function()
                P.edit(T("Màu da","Skin tone"),function(d) for _,k in ipairs(colors) do d[k]=hue end end)
            end)
        end
        S.y=S.y+76
        if not humanoid() or humanoid().RigType~=Enum.HumanoidRigType.R15 then
            P.line(T("Điều chỉnh kích thước cần R15.","Size changes need an R15 avatar."))
        else
            for _,v in ipairs(dims) do
                local title=T(v[1],v[2])
                local val=(S.d and S.d[v[3]]) or (v[4]==0 and 0 or 1)
                P.stepper(title,math.floor(val*100+0.5).."%",function(n)
                    P.edit(title,function(d) d[v[3]]=math.clamp(val+n*(v[4]==0 and 0.1 or 0.05),v[4],v[5]) end)
                end)
            end
        end
    elseif S.edit==2 then
        P.line(T("Chạm món để tháo. Tổng chỉ tính giá đã biết, chưa tính gói.",
            "Tap to remove. Only known prices count. Bundles may differ."))
        local items=P.inventory(S.d)
        for _,v in ipairs(items) do
            local function remove()
                P.edit(T("Bỏ ","Remove ")..P.slot(v.kind),function(d)
                    if v.field then d[v.field]=0 return end
                    local keep={}
                    for _,a in ipairs(d:GetAccessories(true)) do if a.AssetId~=v.id then table.insert(keep,a) end end
                    d:SetAccessories(keep,true)
                end)
            end
            P.card(S.names[v.id] or (P.slot(v.kind).." #"..v.id),P.amount(S.prices[v.id]).."  ·  "..P.slot(v.kind),
                v.id,"Asset",nil,remove,remove)
        end
        if #items==0 then P.line(T("Mẫu chưa có món rời.","No individual items on this look.")) end
    else
        P.choices({T("Tạo set","Builder"),T("Phụ kiện","Accessories"),T("Tương tự","Similar")},0,function(i) X.open(({"builder","acc","similar"})[i]) end)
        P.choices({T("Ngẫu nhiên","Shuffle"),T("Chọn từng phần","Copy parts")},0,function(i)
            if i==1 then P.random() else S.partMenu=true P.tab(1) end
        end)
        P.choices({"Headless","Korblox"},0,function(i)
            S.shop=i+6 S.style=1 S.sort=1 S.shopQ="" S.shopStarted=false P.tab(2)
        end)
        P.choices({T("Mẫu đang mặc","Currently worn"),T("Mẫu gốc","Original look")},0,function(i)
            if i==1 and S.applied then
                local data=S.applied
                P.load(data.name,function() return P.unpack(data.snap) end)
            else P.load(T("Đồ gốc","Original"),original) end
        end)
        P.line(T("Chọn từng phần từ nhiều người. Quay lại Toàn bộ khi cần sao chép nguyên bộ.",
            "Mix different players’ parts. Select All to copy the complete look."))
    end
end

function P.studio()
    P.chips({T("Chụp mẫu","Studio shot"),T("Ẩn menu","Hide menu"),"Studio Pro"},1,function(i)
        if i==3 then X.open("studio") return end
        P.photo(i==1 and "studio" or "game")
    end)
    P.choices({"Fashion Show",T("Ảnh đôi","Duo"),T("Trước / Sau","Before / After")},0,function(i) if i==3 then X.startShow("compare") else X.open(i==1 and "show" or "duo") end end)
    P.line(T("Chụp bằng điện thoại, chạm để trở lại. Dáng và biểu cảm chỉ dùng khi xem trước.",
        "Use a screenshot, tap to return. Poses and faces are preview only."))
    P.choices({T("Đứng","Stand"),T("Chào","Wave"),T("Sao","Star"),T("Chạy","Run")},S.pose,function(i)
        S.pose=i P.scene() P.fill(true)
    end)
    P.choices({T("Tự nhiên","Neutral"),T("Cười","Smile"),T("Nháy mắt","Wink")},S.face,function(i)
        S.face=i P.scene() P.fill(true)
    end)
    P.choices({T("Bạc","Silver"),T("Ngọc","Jade"),T("Tím","Violet"),T("Hồng","Rose"),T("Trắng","White"),T("Đen","Black")},cfg.bg,
        function(i) cfg.bg=i P.palette() save() P.fill(true) end,3)
    P.stepper(T("Zoom","Zoom"),math.floor(S.zoom*100+0.5).."%",function(n) P.zoom(n*0.15) P.fill(true) end)
    P.stepper(T("Góc dọc","Elevation"),math.floor(math.deg(S.tilt)).."°",function(n)
        S.tilt=math.clamp(S.tilt+math.rad(10)*n,-1.22,1.22) P.orbit() P.fill(true)
    end)
    P.stepper(T("Độ cao khung","Frame height"),math.floor(S.pan*100+0.5).."%",function(n)
        S.pan=math.clamp(S.pan+n*0.05,-0.6,0.6) P.orbit() P.fill(true)
    end)
    P.choices({T("Đặt lại góc và dáng","Reset angle and pose")},0,function()
        S.tilt,S.pan,S.angle,S.zoom,S.pose,S.face=0,0,0,1,1,1 P.scene() P.fill(true)
    end)
end
function P.settings()
    P.field(S.iconEdit or cfg.icon,T("ID ảnh nút nổi · trống để đặt lại","Button image ID · blank to reset"),T("Đổi","Set"))
    P.chips({T("Giao diện","Themes"),T("Tiện ích","Tools"),T("Tìm kiếm","Search")},0,function(i) X.open(({"design","perf","hub"})[i]) end)
    P.choices({T("Bạc","Silver"),T("Ngọc","Mint"),T("Tím","Lilac"),T("Hồng","Rose")},cfg.theme,function(i)
        cfg.theme=i P.palette() save() P.static() P.fill(true)
    end)
    local function check(name,key)
        P.setting(name,cfg[key] and T("Bật","On") or T("Tắt","Off"),function()
            cfg[key]=not cfg[key] save() P.fill(true)
            if key=="lite" then Fast.prune() P.images() end
        end)
    end
    check(T("Mặc lại khi hồi sinh","Reapply after respawn"),"auto")
    check(T("Chế độ nhẹ","Lite mode"),"lite")
    P.stepper(T("Cỡ menu","Menu size"),math.floor(cfg.scale*100+0.5).."%",function(n)
        local prev=math.min(cfg.scale,S.maxScale)
        cfg.scale=math.clamp(prev+n*0.05,0.72,S.maxScale)
        save() P.layout() P.fill(true)
        if n>0 and cfg.scale>=S.maxScale then note(T("Đã vừa khung màn hình.","Maximum size for this screen.")) end
    end)
    P.setting(T("Ngôn ngữ","Language"),cfg.lang,P.language)
    P.setting(T("Đặt lại nút nổi","Reset floating button"),T("Đặt lại","Reset"),function()
        cfg.icon="" S.iconEdit=nil cfg.x=0.87 cfg.y=0.36 P.float() save() P.fill(true)
    end)
    P.line(storage and T("Tự lưu cài đặt và bộ yêu thích trên máy. Kéo nút nổi để đổi vị trí.",
        "Settings and favorites save locally. Drag the button to move it.") or
        T("Máy chưa hỗ trợ lưu tệp. Cài đặt và bộ yêu thích chỉ giữ trong phiên.",
        "Storage unavailable. Settings and favorites last for this session."))
    P.choices({T("Gỡ menu và khôi phục đồ gốc","Close script and restore avatar")},0,function() shutdown:Fire() end)
end
function P.submit()
    local q=U.input.Text:match("^%s*(.-)%s*$")
    if X.submit then
        if X.inputKey then X.q[X.inputKey]=q end
        X.submit(q) return
    end
    if S.tab==2 then
        S.shopQ=q
        if q:match("^%d+$") or q:find("/catalog/",1,true) then S.shop,S.style,S.sort=1,1,1 end
        P.browse(false)
    elseif S.tab==1 and S.source>1 then
        q=q:gsub("^@","")
        if q=="" then note(T("Nhập tên hoặc ID.","Enter a username or ID."),true) return end
        P.choose(S.source==2 and "user" or "outfit",q:match("/users/(%d+)") or q)
    elseif S.tab==6 then
        if q~="" and (#q>16 or not q:match("^%d+$") or not validId(tonumber(q))) then
            note(T("ID ảnh phải là số.","Enter a numeric image ID."),true) return
        end
        cfg.icon=q S.iconEdit=nil P.float()
        local disk=save()
        note(disk and T("Đã lưu nút nổi.","Floating button saved.") or T("Đã đổi trong phiên này.","Updated for this session."))
    end
end
U.input.FocusLost:Connect(function(enter) if enter then P.submit() end end)
U.input:GetPropertyChangedSignal("Text"):Connect(function()
    if S.typing then return end
    if X.inputKey then X.q[X.inputKey]=U.input.Text return end
    if X.page~="" then return end
    if S.tab==1 then
        if S.source==1 then S.filter=U.input.Text P.updatePeople() else S.lookup=U.input.Text end
    elseif S.tab==2 then S.shopQ=U.input.Text
    elseif S.tab==6 then S.iconEdit=U.input.Text end
end)
listen(Players.PlayerAdded,function() P.updatePeople() end)
listen(Players.PlayerRemoving,function(p) P.updatePeople(p) end)
listen(me.CharacterRemoving,function()
    X.endShow()
    X.respawning=true
    S.autoTicket=S.autoTicket+1
    if not cfg.auto then S.applied=nil X.fx={} end
    P.cancel()
    if S.photo then P.photo(false) end
    restoreLocal()
    dispose(true)
    S.back,S.forward={},{}
    S.pose,S.face=1,1
    P.static() P.total()
    note(T("Đợi hồi sinh…","Waiting for respawn…"))
end)
local function onSpawn(char)
    S.autoTicket=S.autoTicket+1
    local ticket,queue=S.autoTicket,S.queue
    task.spawn(function()
        for _=1,80 do
            if not alive or me.Character~=char or ticket~=S.autoTicket or queue~=S.queue then return end
            local h=humanoid()
            if h and h.Health>0 and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Head") then break end
            task.wait(0.15)
        end
        -- Làm việc ngay khi avatar sẵn sàng. Chờ ngắn có điều kiện khi vừa hồi sinh.
        for _=1,8 do
            if not alive or me.Character~=char or ticket~=S.autoTicket or queue~=S.queue then return end
            local ok,loaded=pcall(function() return me:HasAppearanceLoaded() end)
            if not ok or loaded then break end
            task.wait(0.08)
        end
        if not alive or me.Character~=char or ticket~=S.autoTicket or queue~=S.queue then return end
        X.respawning=false
        local data=cfg.auto and S.applied
        if data then
            P.load(data.name,function() return P.unpack(data.snap) end,{silent=true,rewear=true})
        else P.load(T("Đồ gốc","Original"),original,{silent=true,resetFX=true}) end
    end)
end
listen(me.CharacterAdded,onSpawn)
local function cleanup()
    if not alive then return end
    X.endShow()
    alive=false
    P.cancel()
    restoreLocal()
    dispose()
    Fast.clear()
    for _,conn in ipairs(links) do conn:Disconnect() end
    links={}
    S.rows={}
end
-- BU EXTENSIONS
-- BỘ CHUYỂN ĐỘNG. Mọi track đều chạy trên mô hình phụ của một WorldModel.
local states={"Idle","Walk","Run","Jump","Fall","Climb","Swim"}
local stateVI={"Đứng","Đi","Chạy","Nhảy","Rơi","Leo","Bơi"}
local dances={{"Vẫy tay","Wave"},{"Nhún nhảy","Bounce"},{"Shuffle","Shuffle"},{"Robot","Robot"},
    {"Chào cờ","Salute"},{"Đấm gió","Boxing"},{"Dab","Dab"},{"Xoay người","Spin"},{"Ngồi","Sit"},
    {"Vũ điệu sóng","Wave dance"},{"Catwalk","Catwalk"},{"Thiền","Meditation"}}
local function names(arr)
    local a={}
    for i,v in ipairs(arr) do a[i]=T(v[1],v[2]) end
    return a
end
local sin,cos,pi=math.sin,math.cos,math.pi
local function A(x,y,z) return CFrame.Angles(math.rad(x or 0),math.rad(y or 0),math.rad(z or 0)) end
local function V(x,y,z) return Vector3.new(x,y,z) end
local function C(x,y,z) return CFrame.new(x,y,z) end
local function part(parent,name,size,color,shape)
    local o=make("Part",parent,{Name=name,Size=size,Color=color,Anchored=true,CanCollide=false,CanQuery=false,CanTouch=false,
        CastShadow=false,Material=Enum.Material.SmoothPlastic,Shape=shape or Enum.PartType.Block})
    return o
end
local function normalizeMotion(m)
    if type(m)~="table" then return end
    local mode=m.k
    local out={k=mode,id=m.id,n=type(m.n)=="string" and m.n or "Motion"}
    if mode=="dance" then out.id=math.floor(clamp(m.id,1,#dances))
    elseif mode=="set" then
        out.clips={}
        for _,s in ipairs(states) do
            if type(m.clips)=="table" and validId(m.clips[s]) then out.clips[s]=m.clips[s] end
        end
        out.id=validId(m.id) and m.id or 0
        out.builtin=math.floor(clamp(m.builtin,0,3))
    elseif (mode~="emote" and mode~="clip") or not validId(m.id) then return end
    return out
end
local function stopTrack(a)
    a.serial=(a.serial or 0)+1
    if a.track then pcall(function() a.track:Stop(0) a.track:Destroy() end) a.track=nil end
    if a.driver then a.driver:Destroy() a.driver=nil end
    a.mapped=nil
end
local function motionState(a)
    if a.live then
        local h=humanoid()
        if not h then return "Idle" end
        local st=h:GetState().Name
        if st=="Freefall" then return "Fall" end
        if st=="Jumping" then return "Jump" end
        if st=="Climbing" then return "Climb" end
        if st=="Swimming" then return "Swim" end
        if h.MoveDirection.Magnitude>0.05 then
            local rp=me.Character:FindFirstChild("HumanoidRootPart")
            local vel=rp and rp.AssemblyLinearVelocity
            return vel and (vel.X^2+vel.Z^2)>145 and "Run" or "Walk"
        end
        return "Idle"
    end
    return states[X.animStep] or "Idle"
end
-- Lấy ID clip trong gói animation, chỉ đọc đối tượng Animation. Không gắn tài nguyên tải về vào game.
local function clipFor(id,raw)
    if raw then return id end
    if X.buffers[id] then return X.buffers[id] end
    -- A shared code cannot request arbitrary models. Only unwrap verified animation assets.
    if not X.verified[id] then
        local checked,meta=pcall(function() return market:GetProductInfoAsync(id,Enum.InfoType.Asset) end)
        if not checked or type(meta)~="table" then return id end
        local t=tonumber(meta.AssetTypeId)
        if t==24 then X.buffers[id]=id return id end
        if not (t==61 or t==48 or (t and t>=50 and t<=55)) then return id end
        X.verified[id]=true
    end
    local clip
    local function inspect(o)
        if o:IsA("Animation") then
            local n=tonumber(o.AnimationId:match("%d+"))
            if validId(n) and not clip then clip=n end
        end
    end
    local function scan(obj)
        inspect(obj)
        for _,child in ipairs(obj:GetDescendants()) do inspect(child) end
        obj:Destroy()
    end
    pcall(function()
        local model=game:GetService("AssetService"):LoadAssetAsync(id)
        if model then scan(model) end
    end)
    if not clip then
        pcall(function()
            local items=game:GetObjects("rbxassetid://"..id)
            for _,o in ipairs(items) do scan(o) end
        end)
    end
    if clip then X.buffers[id]=clip end
    return clip or id
end
local function loadTrack(a,id,raw)
    stopTrack(a)
    if not validId(id) then return end
    local rev=a.serial
    local function current() return alive and a.serial==rev and a.model and a.model.Parent and not a.dead end
    task.spawn(function()
        local driver
        local ok,err=pcall(function()
            local clip=clipFor(id,raw)
            if not current() then return end
            driver=a.model:Clone()
            driver.Name="BuMotionRig"
            local rootPart=driver:FindFirstChild("HumanoidRootPart")
            assert(rootPart)
            for _,obj in ipairs(driver:GetDescendants()) do
                if obj:IsA("BaseScript") or obj:IsA("Accessory") or obj:IsA("Decal") or obj:IsA("Animator") then
                    obj:Destroy()
                elseif obj:IsA("BasePart") then
                    obj.Transparency=1 obj.Anchored=obj==rootPart obj.CanCollide=false
                end
            end
            local h=driver:FindFirstChildOfClass("Humanoid")
            h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None h.AutoRotate=false h.RequiresNeck=false
            local animator=Instance.new("Animator")
            animator.Parent=h
            driver.Parent=a.model.Parent
            local animation=make("Animation",driver,{AnimationId="rbxassetid://"..clip})
            local tr=animator:LoadAnimation(animation)
            tr.Looped=true tr.Priority=Enum.AnimationPriority.Action
            tr:Play(0.12,1,cfg.speed)
            for _=1,55 do
                if not current() or tr.Length>0 then break end
                task.wait(0.08)
            end
            if not current() then driver:Destroy() return end
            assert(tr.Length>0,"Clip unavailable")
            local map={}
            for _,p in ipairs(driver:GetChildren()) do
                if p:IsA("BasePart") and p~=rootPart and a.body[p.Name] then table.insert(map,{a.body[p.Name],p}) end
            end
            a.track,a.driver,a.mapped,a.motionRoot=tr,driver,map,rootPart
            a.trackSpeed=cfg.speed
            a.fallback=false
            if not a.live and not X.show then note(T("Đang phát clip Roblox","Playing Roblox clip")) end
        end)
        if not ok then
            if driver then driver:Destroy() end
            if current() then
                a.fallback=true
                if a.live and not S.open then return end
                note(T("Clip không tải được · Đang dùng động tác mẫu","Clip unavailable · Local fallback motion"),true)
            end
        end
    end)
end
local function motionParts(a)
    local model=a.model
    a.body={} a.joints={} a.hats={} a.bases={}
    local hrp=partOf(model,"HumanoidRootPart")
    a.root=hrp
    a.orig=hrp.CFrame
    for _,p in ipairs(model:GetChildren()) do
        if p:IsA("BasePart") then
            a.body[p.Name]=p
            a.bases[p]=hrp.CFrame:ToObjectSpace(p.CFrame)
            if a.move then p.Anchored=true end
        end
    end
    local function joint(from,to,name,key)
        local p,q=a.body[from],a.body[to]
        if not p or not q then return end
        local pt=attachment(q,name.."RigAttachment")
        local pivot=pt and pt.Position or V(0,q.Size.Y*(name=="Neck" and -0.45 or 0.42),0)
        if name=="Root" then pivot=V(0,0,0) end
        local target=q.CFrame*CFrame.new(pivot)
        table.insert(a.joints,{p,q,p.CFrame:ToObjectSpace(target),CFrame.new(-pivot),key or name})
    end
    if a.body.UpperTorso then
        for _,j in ipairs(chains) do joint(j[1],j[2],j[3]) end
    else
        joint("HumanoidRootPart","Torso","Root")
        joint("Torso","Head","Neck")
        for _,side in ipairs({"Left","Right"}) do
            joint("Torso",side.." Arm",side.."Shoulder")
            joint("Torso",side.." Leg",side.."Hip")
        end
    end
    local assigned={}
    for _,acc in ipairs(model:GetChildren()) do
        if acc:IsA("Accessory") then
            local h=partOf(acc,"Handle")
            if h then
                local w=h:FindFirstChild("AccessoryWeld")
                local target=w and (w.Part0==h and w.Part1 or w.Part0)
                if not target or not a.bases[target] then
                    target=nil
                    for _,v in ipairs(h:GetChildren()) do
                        if v:IsA("Attachment") then
                            for _,p in pairs(a.body) do if p:FindFirstChild(v.Name) then target=p break end end
                        end
                    end
                end
                target=target or a.body.Head
                local id=0
                pcall(function() id=acc.SourceAssetId end)
                local kind=acc.AccessoryType.Name
                if not validId(id) then
                    for _,item in ipairs(a.items) do
                        if not assigned[item.id] and item.kind==kind then id=item.id break end
                    end
                end
                if not validId(id) then
                    for _,item in ipairs(a.items) do
                        if not item.field and not assigned[item.id] then id=item.id break end
                    end
                end
                assigned[id]=true
                local edit=a.fx.edits and a.fx.edits[tostring(id)]
                if edit or a.move then h.Anchored=true end
                if edit then
                    local mesh=h:FindFirstChildOfClass("SpecialMesh")
                    if mesh then mesh.Scale=mesh.Scale*edit.s else h.Size=h.Size*edit.s end
                end
                if target then table.insert(a.hats,{target,h,target.CFrame:ToObjectSpace(h.CFrame),edit,id}) end
            end
        end
    end
end
local function procedural(a,state,t)
    local m=a.move
    local k=m.k=="dance" and m.id or (m.k=="set" and 0 or 2)
    local phase=t*2*pi
    local s,b=sin(phase),cos(phase)
    local lean,twist,rock,lift=0,0,0,0
    local l,r,ls,rs,lh,rh,lk,rk,el,er=0,0,-6,6,0,0,0,0,0,0
    local style=m.builtin or 0
    if k==0 then
        if state=="Idle" then
            lift=0.045*sin(t*3) rock=2*sin(t*2) ls=-8-lift*40 rs=8+lift*40
        elseif state=="Jump" or state=="Fall" then
            ls,rs=-108,108 lh,rh=30,-16 lk=38 lean=-8
            if not a.live then lift=0.95*math.max(0,sin(t*4.4)) end
        elseif state=="Climb" then l,r=120+46*s,120-46*s lh,rh=30-25*s,30+25*s lk,rk=39-19*s,39+19*s
        elseif state=="Swim" then lean=-72 l,r=100+66*s,100-66*s lh,rh=22*b,-22*b
        else
            local run=state=="Run"
            local f=t*(run and 11 or 7.7)
            local stride=sin(f)*(run and 50 or 29)
            lh,rh=stride,-stride lk,rk=math.max(0,cos(f)*43),math.max(0,-cos(f)*43)
            l,r=-stride,stride el,er=run and 65 or 18,run and 65 or 18
            lift=math.abs(cos(f))*0.095 lean=run and -13 or -3 twist=sin(f)*8
        end
        if style==1 then lean=lean-15 l,r=-46,-46 ls,rs=-14,14
        elseif style==2 then lift=lift+0.32+0.12*sin(t*4) ls,rs=-50,50 lh=lh+18 lk=lk+30
        elseif style==3 then l,r=78+8*s,86-8*s lean=lean-10 rock=rock+6*b end
    elseif k==1 then rs=146+19*s er=18 twist=10 rock=4*b
    elseif k==2 then lift=0.2*math.abs(b) ls,rs=-64-42*s,64-42*s el,er=40,40 rock=11*s lk=20+15*s rk=20-15*s
    elseif k==3 then lh,rh=34*s,-34*s lk,rk=27+25*b,27-25*b ls,rs=-30,30 l,r=-42*s,42*s twist=23*b lift=0.1*math.abs(b)
    elseif k==4 then local n=math.floor(4*t)%4 rock=({-12,0,12,0})[n+1] ls,rs=-82,82 el,er=n<2 and 85 or 0,n<2 and 0 or 85
    elseif k==5 then r,rs,er=62,48,112 twist=-6
    elseif k==6 then l,r=52+35*s,52-35*s el,er=54-50*s,54+50*s twist=25*s lean=-9
    elseif k==7 then ls,rs=-125,52 r=66 er=105 rock=-19 twist=20
    elseif k==8 then twist=180*t ls,rs=-91,91 lift=0.09*math.abs(b)
    elseif k==9 then lh,rh=90,90 lk,rk=90,90 lift=-0.95 l,r=22,22
    elseif k==10 then ls,rs=-106-54*s,106+54*b el,er=40*s,40*b twist=20*b rock=9*s
    elseif k==11 then lh,rh=28*s,-28*s l,r=-23*s,23*s twist=14*s rock=7*b lift=0.065*math.abs(b)
    elseif k==12 then lh,rh=76,76 lk,rk=126,126 ls,rs=-35,35 el,er=52,52 lift=0.34+0.17*sin(3*t) end
    local transforms={Root=C(0,lift,0)*A(lean,twist,rock),Waist=A(0,0,-rock*0.3),Neck=A(0,-8*sin(t),-rock*0.4),
        LeftShoulder=A(l,0,ls),RightShoulder=A(r,0,rs),LeftElbow=A(el,0,0),RightElbow=A(er,0,0),
        LeftHip=A(lh,0,k==12 and -42 or 0),RightHip=A(rh,0,k==12 and 42 or 0),
        LeftKnee=A(-lk,0,0),RightKnee=A(-rk,0,0)}
    for _,j in ipairs(a.joints) do j[2].CFrame=j[1].CFrame*j[3]*(transforms[j[5]] or CFrame.new())*j[4] end
end
local function motionFrame(a,t)
    local m=a.move
    if m then
        local state=m.k=="set" and motionState(a) or "Emote"
        if a.state~=state then
            a.state=state
            local id=m.k=="set" and m.clips[state] or (m.k~="set" and m.k~="dance" and m.id or nil)
            loadTrack(a,id,m.k=="clip")
        end
        if a.track and a.mapped then
            if a.trackSpeed~=cfg.speed then a.track:AdjustSpeed(cfg.speed) a.trackSpeed=cfg.speed end
            local basis=a.root.CFrame*a.motionRoot.CFrame:Inverse()
            for _,pair in ipairs(a.mapped) do pair[1].CFrame=basis*pair[2].CFrame end
        else procedural(a,state,t) end
    end
    for _,v in ipairs(a.hats) do
        local e=v[4]
        if m or e then
            local pos=v[1].CFrame*v[3]
            if e then
                local lift=e.anim==2 and 0.16*sin(t*4) or 0
                local spin=e.anim==3 and t*90 or 0
                local sway=e.anim==4 and 16*sin(t*3.8) or 0
                pos=pos*C(e.x,e.y+lift,e.z)*A(e.rx,e.ry+spin,e.rz+sway)
            end
            v[2].CFrame=pos
        end
    end
end


-- Hình học 3D trong WorldModel. Không dùng ParticleEmitter trong ViewportFrame.
local effectNames={{"Cánh","Wings"},{"Quầng sáng","Halo"},{"Hào quang","Aura"},{"Thời tiết","Particles"},
    {"Pet bay","Flying pet"},{"Bước chân","Steps"},{"Viền neon","Neon trim"},{"Da RGB","RGB skin"}}
local effectKeys={"wings","halo","aura","weather","pet","steps","rim","skin"}
local fxColors={rgb(110,245,255),rgb(255,177,75),rgb(176,131,255),rgb(255,95,140),rgb(126,255,155),rgb(235,244,255)}
local function scrubFX(src)
    local fx={edits={}}
    if type(src)~="table" then return fx end
    for i,k in ipairs(effectKeys) do fx[k]=math.floor(clamp(src[k],0,({2,1,2,3,2,1,1,1})[i])) end
    fx.tint=math.floor(clamp(src.tint,1,6))
    fx.motion=normalizeMotion(src.motion)
    if type(src.edits)=="table" then
        local cnt=0
        for k,v in pairs(src.edits) do
            if type(k)=="string" and validId(tonumber(k)) and type(v)=="table" then
                local e={s=clamp(v.s,0.3,2.5,1),anim=math.floor(clamp(v.anim,1,4))}
                for _,n in ipairs({"x","y","z"}) do
                    e[n]=clamp(v[n],-3,3,0) e["r"..n]=clamp(v["r"..n],-180,180,0)
                end
                fx.edits[k]=e cnt=cnt+1
                if cnt>=40 then break end
            end
        end
    end
    return fx
end
function X.has(f)
    if not f then return false end
    if f.motion or (f.edits and next(f.edits)) then return true end
    for _,k in ipairs(effectKeys) do if (f[k] or 0)>0 then return true end end
    return false
end
local function line(o,x,y,w)
    local d=(x-y).Magnitude
    if d<0.001 then return end
    o.Size=V(w,w,d)
    o.CFrame=CFrame.lookAt((x+y)*0.5,y)
end
local function createFX(a)
    local f=a.fx
    local hub=a.body.UpperTorso or a.body.Torso or a.root
    local head=a.body.Head or hub
    local tint=fxColors[f.tint or 1]
    local n=cfg.ultra and 5 or (cfg.lite and 8 or 14)
    local group=make("Folder",a.model.Parent,{Name="BuVFX"})
    a.group=group
    a.fn={}
    local function animate(cb) table.insert(a.fn,cb) end
    local function gem(sz,col,alpha,ball)
        local p=part(group,"Light",sz,col or tint,ball and Enum.PartType.Ball or nil)
        p.Material=Enum.Material.Neon
        p.Transparency=alpha or 0.05
        return p
    end
    local function bead(d,col,alpha) return gem(V(d,d,d),col,alpha,true) end
    local white=rgb(250,251,255)
    if f.skin==1 then
        animate(function(t)
            local hue=Color3.fromHSV(t*0.13%1,0.72,1)
            for _,p in pairs(a.body) do if p~=a.root then p.Color=hue end end
        end)
    end
    if f.wings>0 then
        local dark=f.wings==2
        local amount=math.max(5,n-2)
        for _,side in ipairs({-1,1}) do
            local feathers={}
            for i=1,amount do
                local s=i/amount
                local feather=gem(V(0.27,1.2+1.25*s,0.12),dark and rgb(45,22,62) or (i%2==0 and white or tint),0.06)
                local tip=gem(V(0.14,0.52,0.105),dark and rgb(255,56,107) or white,0)
                feathers[i]={feather,tip,s}
            end
            animate(function(t)
                local base=hub.CFrame*C(side*0.43,0.32,0.55)*A(0,-side*(22+21*sin(t*4)),side*7*sin(t*4))
                for _,pair in ipairs(feathers) do
                    local s=pair[3]
                    local x=0.22+s*2.23
                    local y=0.28+1.96*s^1.65
                    local feather=base*C(side*x,y,0.3*s)*A(6,0,side*(15+19*s))
                    pair[1].CFrame=feather
                    pair[2].CFrame=feather*C(0,-0.72-0.61*s,0)
                end
            end)
        end
    end
    if f.halo>0 then
        local ring={}
        for i=1,n+4 do ring[i]=gem(V(0.1,0.1,0.1),i%4==0 and white or tint) end
        animate(function(t)
            local r=head.CFrame*C(0,head.Size.Y*0.5+0.57+0.08*sin(t*3),0)*A(10,20*t,0)
            for i,v in ipairs(ring) do
                local a1,a2=2*pi*(i-1)/#ring,2*pi*i/#ring
                line(v,r:PointToWorldSpace(V(cos(a1)*0.79,0,sin(a1)*0.79)),r:PointToWorldSpace(V(cos(a2)*0.79,0,sin(a2)*0.79)),0.068)
            end
        end)
    end
    if f.aura>0 then
        local bubbles={}
        for i=1,n*2 do bubbles[i]=bead(0.06+0.095*(i%3)/2,i%4==0 and white or tint) end
        animate(function(t)
            for i,v in ipairs(bubbles) do
                local p=i*pi/n
                local h=f.aura==1 and (-2.5+0.13*sin(p*4+t*3)) or (2.4*sin(t*1.6+p*1.8))
                local theta=p+t*1.7
                v.CFrame=a.root.CFrame*C(cos(theta)*1.98,h,sin(theta)*1.98)
                v.Transparency=0.24+0.2*sin(t*3+p*4)
            end
        end)
    end
    if f.weather==1 or f.weather==2 then
        local snow=f.weather==1
        local particles={}
        for i=1,n*2 do particles[i]=bead(snow and 0.08 or 0.24,snow and white or (i%3==0 and rgb(255,217,83) or rgb(255,87,35))) end
        animate(function(t)
            for i,v in ipairs(particles) do
                local progress=(i*0.618+t*(snow and 0.26 or 0.8))%1
                local r=1.3+0.72*sin(i*17)
                local b=i*7.4+0.22*sin(t*2+i)
                v.CFrame=a.root.CFrame*C(r*cos(b),snow and 3.6-6.4*progress or -2.6+2.75*progress,r*sin(b))
                v.Transparency=snow and 0.2 or progress*0.93
            end
        end)
    elseif f.weather==3 then
        local bolts={}
        for i=1,n do bolts[i]=gem(V(0.05,0.05,0.4),i%2==1 and white or tint,0.23) end
        animate(function(t)
            local last
            for i=0,n do
                local b=t*1.6+6.4*i/n
                local r=1.54+0.31*sin(i*21+t*6)
                local p=a.root.CFrame:PointToWorldSpace(V(cos(b)*r,-2.65+i*5.6/n+0.2*sin(i*13+t*8),sin(b)*r))
                if last then line(bolts[i],last,p,0.065) end
                last=p
            end
        end)
    end
    if f.pet>0 then
        local cat=f.pet==1
        local body=gem(V(0.79,0.73,0.72),cat and rgb(31,31,54) or tint,0,not cat)
        body.Material=Enum.Material.SmoothPlastic
        local ears={bead(0.3,tint),bead(0.3,tint)}
        local eyes={bead(0.115,white),bead(0.115,white)}
        local trail={bead(0.13),bead(0.09),bead(0.055)}
        animate(function(t)
            local pos=a.root.CFrame*C(2.12+0.27*sin(t*2),1+0.24*cos(t*3),0.35+0.54*sin(t))*A(3*cos(t*3),sin(t)*26,-8*sin(t*3))
            body.CFrame=pos
            for i=1,2 do
                local k=i*2-3
                ears[i].CFrame=pos*C(k*(cat and 0.25 or 0.5),cat and 0.37 or 0.16*sin(t*9),0)
                eyes[i].CFrame=pos*C(k*0.18,0.06,-0.37)
            end
            for i,p in ipairs(trail) do p.CFrame=pos*C(i*0.14,0.12*sin(i+t*6),0.4+i*0.2) end
        end)
    end
    if f.steps>0 then
        local marks={}
        for i=1,6 do marks[i]={p=gem(V(0.41,0.045,0.76),tint,1)} end
        local last,index=0,0
        animate(function(t)
            local liveRoot=a.live and me.Character and partOf(me.Character,"HumanoidRootPart")
            local moving=not a.live or (humanoid() and humanoid().MoveDirection.Magnitude>0.05)
            if moving and t-last>0.26 then
                last=t index=index%#marks+1
                local r=marks[index]
                local side=index%2==0 and "Right" or "Left"
                local foot=a.body[side.."Foot"] or a.body[side.." Leg"]
                local cf=foot and foot.CFrame*C(0,-foot.Size.Y/2+0.035,0) or a.root.CFrame*C((index%2-0.5)*0.8,-2.9,0)
                r.cf=liveRoot and liveRoot.CFrame*cf or cf r.time=t
            end
            for _,r in ipairs(marks) do
                if r.time then
                    local age=t-r.time
                    r.p.Transparency=clamp(age/1.15,0.12,1)
                    r.p.CFrame=liveRoot and liveRoot.CFrame:ToObjectSpace(r.cf) or r.cf*C(0,0,age*2.7)
                    if age>=1.15 then r.time=nil end
                end
            end
        end)
    end
    if f.rim>0 then
        local strips={}
        for name,p in pairs(a.body) do
            if name~="HumanoidRootPart" then
                for _,d in ipairs({-1,1}) do
                    local w=p.Size.X/2
                    table.insert(strips,{p,gem(V(0.039,p.Size.Y*0.91,0.053),tint,0.18),C(w*d,0,-p.Size.Z*0.4)})
                end
            end
        end
        animate(function() for _,s in ipairs(strips) do s[2].CFrame=s[1].CFrame*s[3] end end)
    end
end
function X.stop(a)
    if not a or a.dead then return end
    a.dead=true
    stopTrack(a)
    if a.group then a.group:Destroy() end
    if a.own and a.model then a.model:Destroy() end
    X.actors[a]=nil
end
function X.actor(model,fx,live,d,own)
    if not X.has(fx) then return end
    local a={model=model,fx=scrubFX(fx),live=live,own=own,t=0,items=P.inventory(d)}
    a.move=a.fx.motion
    local ok,why=pcall(function()
        motionParts(a)
        createFX(a)
    end)
    if not ok then X.stop(a) warn("[Bu FX]",why) return end
    X.actors[a]=true
    return a
end
function X.updateActor(a,dt)
    if not a or a.dead then return end
    a.t=a.t+math.min(0.12,dt)*cfg.speed
    local ok,why=pcall(function()
        motionFrame(a,a.t)
        for _,fn in ipairs(a.fn) do fn(a.t) end
    end)
    if not ok then
        if a==X.previewActor then X.dropPreview() else X.stop(a) end
        warn("[Bu FX]",why)
        if not a.live then note(T("Không hỗ trợ hiệu ứng trên mẫu này.","Effect unavailable on this rig."),true) end
    end
end
function X.preview()
    X.stop(X.previewActor) X.previewActor=nil
    if not S.model or S.before or not X.has(X.fx) then return end
    local base=S.scene or S.model
    local duplicate=base:Clone()
    base.Parent=nil
    duplicate.Parent=world
    X.previewActor=X.actor(duplicate,X.fx,false,S.d,true)
    if not X.previewActor then base.Parent=world return end
    X.previewActor.source=base
end
function X.dropPreview()
    local a=X.previewActor
    if a then
        X.stop(a)
        if a.source and alive then pcall(function() a.source.Parent=world end) end
        X.previewActor=nil
    end
end
function X.refreshPreview()
    X.dropPreview()
    if not S.model or S.before then return end
    X.preview()
    if X.previewActor then X.updateActor(X.previewActor,0.016) end
end
function X.change(mutator)
    if S.busy or S.before or not S.snap then note(T("Chờ mẫu sẵn sàng.","Wait for the model."),true) return end
    push(S.back,{name=S.title,snap=S.snap})
    S.forward={}
    local f=scrubFX(X.fx)
    mutator(f)
    X.fx=scrubFX(f)
    S.snap=copy(S.snap)
    S.snap.bu=copy(X.fx)
    X.refreshPreview()
    P.static()
    P.fill(true)
    note(T("Đang xem thử · Nhấn Áp dụng","Preview · Tap Apply to wear"))
end


-- Điều hướng, giới hạn dữ liệu tạm và điều khiển động tác
local function onOff(flag) return flag and T("Bật","On") or T("Tắt","Off") end
local function message(text,eng,bad) note(T(text,eng),bad) end
local function copyText(text)
    if type(setclipboard)=="function" and pcall(setclipboard,text) then
        message("Đã sao chép.","Copied.")
    else
        X.open("code") U.input.Text=text X.q.code=text
        message("Chọn nội dung ô để sao chép.","Select the text to copy it.")
    end
end
local function toggleOption(name,key,cb)
    P.setting(name,onOff(cfg[key]),function()
        cfg[key]=not cfg[key]
        if cb then cb(cfg[key]) end
        save() P.fill(true)
    end)
end
local function field(key,placeholder,btn,callback)
    X.inputKey=key X.submit=callback
    P.field(X.q[key] or "",placeholder,btn)
end
function X.open(k)
    if S.before and not S.busy then P.compare() end
    X.page=k or "" X.pending=nil S.confirm=nil
    P.fill()
    P.static()
end
local function nav(name,page,tag)
    P.setting(name,tag or "›",function() X.open(page) end)
end
local function pageTop(text,parent)
    P.chips({T("‹ Trở lại","‹ Back"),text},2,function(i) if i==1 then X.open(parent) end end,{0.33,0.67})
end
local function asyncView(key,callback,finish)
    if X.busy[key] then message("Đang xử lý…","Still working…") return end
    X.busy[key]=true
    local origin=X.page
    local tab=S.tab
    message("Đang tải…","Loading…")
    task.spawn(function()
        local ok,result=pcall(callback)
        X.busy[key]=nil
        if not alive or X.page~=origin or tab~=S.tab then return end
        if ok then finish(result)
        else
            warn("[Bu]",key,result)
            message("Không có dữ liệu. Thử ID khác hoặc thử lại.","No data. Try another ID or retry.",true)
        end
    end)
end
local function resolveSet(id,name)
    local assetService=game:GetService("AssetService")
    local info=assetService:GetBundleDetailsAsync(id)
    local ids,clips={},{}
    local function motionType(str)
        local text=tostring(str):lower()
        for _,s in ipairs(states) do if text:find(s:lower(),1,true) then return s end end
    end
    for _,v in ipairs(info.Items or {}) do
        if v.Type=="UserOutfit" then
            pcall(function()
                local d=Players:GetHumanoidDescriptionFromOutfitIdAsync(v.Id)
                for _,k in ipairs(states) do if validId(d[k.."Animation"]) then clips[k]=d[k.."Animation"] end end
                d:Destroy()
            end)
        elseif v.Type=="Asset" and validId(v.Id) then
            table.insert(ids,v.Id)
            local k=motionType(v.Name)
            if k then clips[k]=v.Id end
        end
    end
    if #ids>0 then
        pcall(function()
            local meta=AES:GetBatchItemDetailsAsync(ids,Enum.AvatarItemType.Asset)
            for _,v in ipairs(meta) do
                local k=motionType(v.AssetType or v.Name)
                for _,s in ipairs(states) do if tonumber(v.AssetType)==Enum.AvatarAssetType[s.."Animation"].Value then k=s end end
                if k then clips[k]=tonumber(v.Id) end
            end
        end)
    end
    assert(next(clips))
    return {k="set",clips=clips,id=id,n=info.Name or name}
end
local function chooseMove(m)
    if not m and worn and worn.actor then
        stopTrack(worn.actor)
        worn.actor.move=nil worn.actor.fx.motion=nil
        if S.applied and S.applied.snap.bu then
            S.applied.snap=copy(S.applied.snap) S.applied.snap.bu.motion=nil
        end
    end
    S.pose=1 S.face=1
    if S.scene and not S.before then P.scene() end
    X.change(function(f) f.motion=m end)
end
local function selectAnimation(r)
    if r.k=="bundle" then
        asyncView("bundle",function() return resolveSet(r.id,r.n) end,chooseMove)
    else chooseMove(r) end
end
function X.animSearch(more)
    local q=X.q.motion or ""
    local mode=X.mode
    X.animRev=X.animRev+1
    local rev=X.animRev
    local prev=more and X.animPages
    if not more then X.animPages=nil X.animList={} end
    X.animLoading=true
    P.fill(more)
    task.delay(0.15,function()
        if not alive or rev~=X.animRev then return end
        local ok,pages,rows=pcall(function()
            local id=tonumber(q:match("^%s*(%d+)%s*$") or q:match("/catalog/(%d+)") or q:match("/bundles/(%d+)") or "")
            if validId(id) then
                if mode==3 then return nil,{{Id=id,Name="Bundle #"..id}} end
                local raw=market:GetProductInfoAsync(id,Enum.InfoType.Asset)
                local t=tonumber(raw.AssetTypeId)
                assert(t==61 or t==24 or t==48 or (t and t>=50 and t<=55),"Not an emote or animation")
                raw.Id=id
                return nil,{raw}
            end
            local pages=prev
            if pages then pages:AdvanceToNextPageAsync()
            else
                local params=CatalogSearchParams.new()
                if mode==3 then params.BundleTypes={Enum.BundleType.Animations}
                else params.AssetTypes={Enum.AvatarAssetType.EmoteAnimation} end
                if q~="" then params.SearchKeyword=q end
                pages=AES:SearchCatalogAsync(params)
            end
            return pages,pages:GetCurrentPage()
        end)
        if not alive or rev~=X.animRev then return end
        X.animLoading=false
        if ok then
            X.animPages=pages
            for _,raw in ipairs(rows) do
                local id=tonumber(raw.Id or raw.AssetId or raw.BundleId)
                if validId(id) then
                    local kind=mode==3 and "bundle" or (tonumber(raw.AssetTypeId)==24 and "clip" or "emote")
                    if kind=="emote" then X.verified[id]=true end
                    table.insert(X.animList,{id=id,k=kind,n=raw.Name or tostring(id),price=raw.Price or raw.PriceInRobux})
                    if #X.animList>cfg.cache then table.remove(X.animList,1) end
                end
            end
        end
        if S.tab==7 and X.mode==mode and X.page=="" then
            P.fill(more)
            if not ok then message("Shop bận. Thử ID hoặc chọn mục Mẫu.","Shop unavailable. Enter an ID or use Local.",true) end
        end
    end)
end
local function speedRow()
    P.stepper(T("Tốc độ phát","Playback speed"),string.format("%.2fx",cfg.speed),function(n)
        cfg.speed=clamp(cfg.speed+n*0.25,0.25,2.5) save() P.fill(true)
    end)
end
function X.actions()
    local mode=X.mode
    local m=X.fx.motion
    if mode==2 or mode==3 then
        field("motion",mode==3 and T("Tên hoặc ID gói animation","Animation pack name or ID") or T("Emote, ID clip / Catalog","Emote, clip ID / Catalog"),T("Tìm","Find"),function() X.animSearch(false) end)
    end
    P.chips({T("Mẫu","Local"),"Emote",T("Gói","Packs"),T("Đã lưu","Saved")},mode,function(i)
        X.mode=i X.animRev=X.animRev+1 X.animLoading=false
        if i==2 or i==3 then X.q.motion="" X.animSearch(false) else P.fill() end
    end)
    if m then
        P.chips({T("Dừng","Stop"),"☆ "..T("Lưu","Save"),T("Tốc độ","Speed")},0,function(i)
            if i==1 then chooseMove(nil)
            elseif i==2 then
                for _,v in ipairs(X.db.motions) do if v.k==m.k and v.n==m.n then message("Đã có trong danh sách.","Already saved.") return end end
                table.insert(X.db.motions,1,copy(m))
                if #X.db.motions>50 then table.remove(X.db.motions) end
                save() message("Đã thêm động tác.","Motion added.")
            else X.open("play") end
        end)
        if X.previewActor and X.previewActor.fallback then
            P.line(T("Clip không khả dụng. Đang phát động tác dự phòng.","Clip unavailable. Playing a local fallback."))
        end
        P.setting(m.n,m.k=="set" and (cfg.lang=="VI" and stateVI[X.animStep] or states[X.animStep]).."  ›" or string.format("%.2fx",cfg.speed),function() X.open("play") end)
    end
    if mode==1 then
        nav(T("Ghép từng animation","Mix by movement"),"motionMix")
        P.choices(names(dances),m and m.k=="dance" and m.id or 0,function(i)
            chooseMove({k="dance",id=i,n=names(dances)[i]})
        end,3)
        speedRow()
        P.line(T("Gói đổi dáng theo lúc đi, chạy, nhảy. Emote lặp đến khi dừng.","Packs follow your movement. Emotes loop until stopped."))
    elseif mode==4 then
        if #X.db.motions==0 then P.line(T("Chọn động tác rồi bấm ☆ Lưu.","Pick a motion and tap ☆ Save.")) end
        for i,v in ipairs(X.db.motions) do
            local item=normalizeMotion(v)
            if item then P.card(item.n,T("Phát lại","Replay"),item.k~="dance" and item.id or nil,item.k=="set" and "BundleThumbnail" or "Asset",nil,
                function() chooseMove(item) end,function() table.remove(X.db.motions,i) save() P.fill(true) end) end
        end
    else
        if mode==3 then
            local sets={T("Cơ bản","Basic"),"Ninja",T("Bay","Hover"),"Zombie"}
            P.choices(sets,0,function(i) chooseMove({k="set",builtin=i-1,clips={},n=sets[i].." · BU"}) end,4)
        end
        for _,r in ipairs(X.animList) do
            P.card(r.n,P.amount(tonumber(r.price)).."  ·  "..r.id,r.id,mode==3 and "BundleThumbnail" or "Asset",nil,function() selectAnimation(r) end)
        end
        if X.animLoading then P.line(T("Đang tìm…","Searching…"))
        elseif #X.animList==0 then P.choices({T("Thử tìm lại","Retry")},0,function() X.animSearch(false) end)
        elseif X.animPages and not X.animPages.IsFinished then P.choices({T("Xem thêm","More")},0,function() X.animSearch(true) end) end
    end
end
function X.pages.play()
    pageTop(T("Điều khiển","Playback"))
    speedRow()
    local m=X.fx.motion
    nav(T("Ghép từng animation","Mix by movement"),"motionMix")
    if m and m.k=="set" then
        P.line(T("Chọn trạng thái xem thử. Khi áp dụng sẽ bám theo chuyển động thật.","Pick a preview state. Applied packs follow actual movement."))
        P.choices(cfg.lang=="VI" and stateVI or states,X.animStep,function(i)
            X.animStep=i P.fill(true)
        end,4)
    end
    P.line(T("Clip bị khóa sẽ dùng động tác dự phòng. R15 hỗ trợ nhiều clip hơn.","Blocked clips use local fallback moves. R15 supports more clips."))
    P.choices({T("Tắt động tác","Stop motion")},0,function() chooseMove(nil) X.open() end)
end
function X.pages.motionMix()
    pageTop(T("Ghép động tác","Movement mix"))
    field("motionId",T("ID clip hoặc ID animation","Clip ID or animation asset ID"),T("Gán","Set"),function(q)
        local id=tonumber(q:match("^%d+$") or q:match("/catalog/(%d+)") or "")
        if not validId(id) then message("ID không hợp lệ.","Invalid ID.",true) return end
        local m=X.fx.motion
        local pack=m and m.k=="set" and copy(m) or {k="set",clips={}}
        local step=states[X.animStep]
        pack.clips[step]=id pack.n=T("Gói tự ghép","Custom pack")
        chooseMove(pack)
    end)
    P.choices(cfg.lang=="VI" and stateVI or states,X.animStep,function(i)
        X.animStep=i X.q.motionId="" P.fill()
    end,4)
    local m=X.fx.motion
    local clip=m and m.k=="set" and m.clips[states[X.animStep]]
    P.line(clip and "ID "..tostring(clip) or T("Trạng thái này dùng dáng dựng sẵn.","This state uses a local move."))
    if clip then P.choices({T("Gỡ ID","Remove ID"),"Copy ID"},0,function(i)
        if i==2 then copyText(tostring(clip)) else
            local pack=copy(m) pack.clips[states[X.animStep]]=nil chooseMove(pack)
        end
    end) end
    speedRow()
end
function X.pages.fxShop()
    pageTop(T("Shop phụ kiện","FX Shop"))
    local choices={"Animated","Wings","Aura","Floating pet","Halo","Shoulder","Lightning","Fire"}
    P.line(T("Tìm phụ kiện theo tên. Để tạo chuyển động vào Phụ kiện rồi chọn Nhún, Xoay hoặc Lắc.",
        "Search by name. Open Accessories to add bounce, spin or sway."))
    P.choices(choices,0,function(i)
        S.shopQ=choices[i] S.shop=1 S.sort=1 S.style=1 S.shopStarted=false P.tab(2)
    end,2)
end
function X.effects()
    P.chips({T("Phụ kiện","Accessories"),T("Màu","Tint"),T("Bỏ FX","Clear FX")},0,function(i)
        if i==1 then X.open("acc")
        elseif i==2 then X.change(function(f) f.tint=f.tint%6+1 end)
        else X.change(function(f) for _,k in ipairs(effectKeys) do f[k]=0 end f.edits={} end) end
    end)
    local f=X.fx
    nav(T("Shop phụ kiện động","FX accessory shop"),"fxShop")
    local opts={{T("Thiên thần","Angel"),T("Ác quỷ","Demon")},{T("Bật","On")},{T("Vòng","Ring"),T("Xoắn","Spiral")},
        {T("Tuyết","Snow"),T("Lửa","Fire"),T("Sét","Bolts")},{T("Mèo","Cat"),T("Tinh linh","Spirit")}}
    local w=(S.left-32)/6
    for i,col in ipairs(fxColors) do
        local b=button(U.list,i==(f.tint or 1) and "✓" or "",col,c.ink)
        place(b,(i-1)*(w+5),S.y,w,33)
        bind(b,function() X.change(function(v) v.tint=i end) end)
    end
    S.y=S.y+39
    for i,k in ipairs(effectKeys) do
        local list=opts[i] or {T("Bật","On")}
        local j=f[k] or 0
        P.setting(T(effectNames[i][1],effectNames[i][2]),(list[j] or T("Tắt","Off")).."  ›",function()
            X.change(function(v) v[k]=(j+1)%(#list+1) end)
        end)
    end
    P.line(T("Nhấn để đổi kiểu hoặc tắt. Bấm Áp dụng để đưa lên nhân vật.","Tap to cycle styles or disable. Apply to see it on your avatar."))
end
function X.pages.acc()
    pageTop(T("Phụ kiện","Accessories"))
    local any=false
    local overlaps={}
    local actor=X.previewActor
    if not actor and S.model and not S.before then
        local probe={model=S.model,fx={edits={}},items=P.inventory(S.d)}
        if pcall(motionParts,probe) then actor=probe end
    end
    if actor then
        for i,h in ipairs(actor.hats) do
            for j=1,i-1 do
                local a,b=h[2],actor.hats[j][2]
                if (a.Position-b.Position).Magnitude<math.min(a.Size.Magnitude,b.Size.Magnitude)*0.23 then
                    overlaps[h[5]]=true overlaps[actor.hats[j][5]]=true
                end
            end
        end
    end
    for _,v in ipairs(P.inventory(S.d)) do
        if not v.field then
            any=true
            local hint=overlaps[v.id] and T("Có thể chồng lên nhau","Possible overlap") or T("Vị trí, cỡ, xoay, chuyển động","Position, size, motion")
            P.card(S.names[v.id] or P.slot(v.kind),hint,v.id,"Asset",nil,function()
                X.acc=tostring(v.id) X.open("adjust")
            end)
        end
    end
    if not any then P.line(T("Thêm mũ, tóc hoặc phụ kiện từ Shop.","Add an accessory from Shop.")) end
    P.line(T("Ước lượng va chạm theo tâm phụ kiện. Đồ nhiều lớp có thể không chỉnh được.","Checks nearby accessory centers. Layered items may not support edits."))
end
function X.pages.adjust()
    pageTop("ID "..X.acc,"acc")
    local edit=X.fx.edits and X.fx.edits[X.acc] or {s=1,x=0,y=0,z=0,rx=0,ry=0,rz=0,anim=1}
    local function update(k,v)
        X.change(function(f)
            local e=copy(edit) e[k]=v f.edits[X.acc]=e
        end)
    end
    P.choices({T("Tĩnh","Still"),T("Nhún","Bounce"),T("Xoay","Spin"),T("Lắc","Sway")},edit.anim,function(i) update("anim",i) end,4)
    for i,k in ipairs({"s","x","y","z","rx","ry","rz"}) do
        local title=({T("Kích cỡ","Scale"),"X","Y","Z","↻ X","↻ Y","↻ Z"})[i]
        P.stepper(title,string.format("%.1f",edit[k]),function(n) update(k,edit[k]+n*(i>4 and 10 or 0.1)) end)
    end
    P.choices({T("Đặt lại","Reset"),T("Sao chép ID","Copy ID")},0,function(i)
        if i==1 then X.change(function(f) f.edits[X.acc]=nil end) else copyText(X.acc) end
    end)
end


-- Bộ sưu tập, trao đổi mã ngoại hình. Dữ liệu nhập chỉ được giải mã dưới dạng JSON.
local gameKey=tostring(game.GameId or game.PlaceId or 0)
local function uid()
    X.nextId=X.nextId+1
    return tostring(os.time()).."_"..tostring(X.nextId).."_"..math.random(1000,9999)
end
local function lookup(id)
    for i,f in ipairs(favorites) do if f.uid==id then return f,i end end
end
local function openFavorite(f,applyNow)
    if not f then message("Ô trống. Gán bộ trong Đã lưu.","Empty slot. Assign a saved look first.",true) return end
    P.load(f.name,function() return P.unpack(f.snap) end,{rewear=applyNow,uid=f.uid,key=f.uid})
end
function X.saveLook()
    if not S.snap or S.before or S.busy then message("Chọn mẫu trước.","Choose a preview first.",true) return end
    if #favorites>=100 then message("Tối đa 100 bộ.","100 looks maximum.",true) return end
    local f={uid=uid(),name=S.title or "Bu",snap=copy(S.snap),folder="",tags="",count=0}
    table.insert(favorites,1,f)
    X.focus=f.uid X.draft=f.uid
    local disk=save()
    if S.tab==4 then S.library=1 X.folder=nil X.filter=nil X.open() end
    note(disk and T("Đã lưu bộ yêu thích trên máy.","Favorite saved on device.") or T("Đã lưu trong phiên này.","Saved for this session."))
end
local function trash(f)
    local _,idx=lookup(f.uid)
    if not idx then return end
    if S.confirm~=f then S.confirm=f P.fill(true) return end
    S.confirm=nil
    table.insert(X.db.trash,1,table.remove(favorites,idx))
    if #X.db.trash>30 then table.remove(X.db.trash) end
    save() X.open()
end
local function cover(f)
    if validId(f.cover) then return f.cover end
    if validId(f.snap.Shirt) then return f.snap.Shirt end
    for _,a in ipairs(f.snap.items or {}) do if validId(a.id) then return a.id end end
end
function X.library()
    P.chips({T("Yêu thích","Favorites").." "..#favorites,T("Đã xem","Recent"),T("Quản lý","Manage")},S.library,function(i) S.library=i X.confirm=nil P.fill() end)
    if S.library==3 then
        nav("Skin Code","code")
        nav(T("Thư mục & thẻ","Folders & tags"),"folders")
        nav(T("Bộ hay mặc","Most worn"),"stats")
        nav(T("5 ô chọn nhanh","5 quick slots"),"slots")
        nav(T("Bộ riêng game này","This game"),"game")
        nav(T("Thùng rác","Trash"),"trash",tostring(#X.db.trash))
        nav(T("Sao lưu & khôi phục","Backup & restore"),"backup")
        return
    end
    if S.library==1 then
        if #favorites==0 then P.line(T("Nhấn ☆ Lưu để tạo bộ. Vào Quản lý để nhập mã.","Tap ☆ Save to save a look. Import a code via Manage.")) end
        if X.folder or X.filter then
            P.choices({T("Bỏ lọc","Clear filter").." · "..(X.folder or X.filter)},0,function() X.folder=nil X.filter=nil P.fill() end)
        end
        for _,f in ipairs(favorites) do
            if (not X.folder or f.folder==X.folder) and (not X.filter or (f.tags.." "..f.name):lower():find(X.filter:lower(),1,true)) then
                local caption=(f.folder~="" and f.folder.." · " or "")..(f.tags~="" and f.tags.." · " or "")..(f.count or 0)..T(" lần mặc"," wears")
                P.card(f.name,caption,cover(f),"Asset",f.uid,function() X.focus=f.uid openFavorite(f) end,
                    function() X.focus=f.uid X.open("editSave") end,"•••",{snap=f.snap})
            end
        end
    else
        if #S.log==0 then P.line(T("Các mẫu đã xem sẽ xuất hiện ở đây.","Recent looks will appear here.")) end
        for i,v in ipairs(S.log) do
            P.card(v.name,T("Đã xem #","Recent #")..i,v.thumb,v.kind,nil,function()
                P.load(v.name,function() return P.unpack(v.snap) end,{thumb=v.thumb,kind=v.kind})
            end,function() table.remove(S.log,i) P.fill(true) end,nil,{snap=v.snap})
        end
    end
end
local function gamePin(f)
    if not f then return end
    X.db.games[gameKey]=f.uid save()
    message("Đã ghim cho game này. Mở thủ công ở Quản lý.","Pinned for this experience. Open via Manage.")
end
function X.pages.editSave()
    local f=lookup(X.focus)
    pageTop(f and f.name or "…")
    if not f then return end
    for i,k in ipairs({"name","folder","tags","cover"}) do
        P.setting(({T("Tên bộ","Look name"),T("Thư mục","Folder"),T("Thẻ","Tags"),T("Ảnh bìa ID","Cover ID")})[i],
            tostring(f[k] or "")~="" and tostring(f[k]) or "›",function()
            X.editKey=k X.q.rename=tostring(f[k] or "") X.open("rename")
        end)
    end
    P.choices({T("Ghim theo game","Pin to game"),T("Chọn ô nhanh","Quick slot")},0,function(i)
        if i==1 then gamePin(f) else X.assign=f.uid X.open("slots") end
    end)
    P.choices({T("Mã chia sẻ","Copy code"),T("Sao chép bộ","Duplicate")},0,function(i)
        if i==1 then X.export(f.snap)
        elseif #favorites<100 then
            local dupe=copy(f) dupe.name=f.name.." • 2" dupe.uid=uid() dupe.count=0
            table.insert(favorites,1,dupe) save() X.open()
        end
    end)
    P.choices({S.confirm==f and T("Bấm lại để xóa","Confirm delete") or T("Đưa vào thùng rác","Move to trash")},0,function() trash(f) end)
end
function X.pages.rename()
    local f=lookup(X.focus)
    pageTop(T("Sửa thông tin","Edit details"),"editSave")
    if not f then return end
    field("rename",T("Nhập giá trị","Enter value"),T("Lưu","Save"),function(q)
        if #q>110 or (#q==0 and X.editKey=="name") then message("Nhập tên ngắn hơn.","Enter a shorter name.",true) return end
        if X.editKey=="cover" then
            if q~="" and not validId(tonumber(q)) then message("ID ảnh không hợp lệ.","Invalid asset ID.",true) return end
            f.cover=tonumber(q)
        else f[X.editKey]=q end
        save() X.open("editSave")
    end)
    P.line(T("Nhập tên thư mục để tạo mới hoặc chuyển bộ. Dùng ID ảnh Roblox để đổi bìa.",
        "Enter a folder name to create or move. A Roblox asset ID sets the cover."))
end
function X.pages.folders()
    pageTop(T("Thư mục & thẻ","Folders & tags"))
    field("filter",T("Tìm tên hoặc thẻ…","Search by name or tag"),T("Tìm","Find"),function(q)
        X.filter=q X.folder=nil S.library=1 X.open()
    end)
    local folders={}
    for _,f in ipairs(favorites) do folders[f.folder]=(folders[f.folder] or 0)+1 end
    for name,count in pairs(folders) do
        P.setting(name=="" and T("Chưa phân loại","Unsorted") or name,tostring(count),function()
            S.library=1 X.filter=nil X.folder=name X.open()
        end)
    end
    P.line(T("Bấm ••• cạnh bộ yêu thích để tạo thư mục hoặc gắn thẻ.","Use ••• next to a favorite to create a folder or tag."))
end
function X.pages.stats()
    pageTop(T("Lượt mặc","Wear count"))
    local ordered={}
    for _,f in ipairs(favorites) do table.insert(ordered,f) end
    table.sort(ordered,function(a,b) return a.count>b.count end)
    for _,f in ipairs(ordered) do P.setting(f.name,tostring(f.count),function() openFavorite(f) end) end
end
function X.pages.game()
    pageTop(T("Bộ đã ghim","Pinned look"))
    local f=lookup(X.db.games[gameKey])
    P.line("Roblox · "..gameKey)
    if f then
        P.setting(f.name,T("Xem","Preview"),function() openFavorite(f) end)
        P.choices({T("Bỏ ghim","Unpin")},0,function() X.db.games[gameKey]=nil save() P.fill() end)
    else P.line(T("Bấm ••• ở bộ muốn ghim rồi chọn Ghim theo game.","Open ••• on a favorite, then Pin to game.")) end
end
function X.pages.slots()
    pageTop(T("Ô chọn nhanh","Quick slots"))
    local f=lookup(X.assign)
    P.line(f and (T("Chọn ô cho ","Assign slot for ")..f.name) or T("Giữ nút nổi hoặc bấm Alt + 1–5. Gán ô từ ••• ở bộ yêu thích.","Hold the floating button or Alt + 1–5. Assign via ••• on a favorite."))
    for i=1,5 do
        local v=lookup(X.db.slots["s"..i])
        P.setting(i.."  ·  "..(v and v.name or "—"),f and T("Gán","Assign") or T("Mặc","Wear"),function()
            if f then X.db.slots["s"..i]=f.uid X.assign=nil save() P.fill(true)
            else openFavorite(v,true) end
        end)
    end
    if f then P.choices({T("Hủy gán","Cancel")},0,function() X.assign=nil P.fill() end) end
end
function X.pages.trash()
    pageTop(T("Thùng rác","Trash"))
    P.line(T("Giữ 30 bộ vừa xóa. Chạm một bộ để khôi phục.","Last 30 deleted looks. Tap to restore."))
    for i,f in ipairs(X.db.trash) do
        P.setting(f.name,T("Khôi phục","Restore"),function()
            if #favorites>=100 then message("Danh sách đầy.","List full.",true) return end
            table.insert(favorites,1,table.remove(X.db.trash,i)) save() P.fill()
        end)
    end
end
function X.pages.backup()
    pageTop(T("Sao lưu","Backup"))
    if not storage then P.line(T("Máy không hỗ trợ tệp. Dùng Skin Code cho từng bộ.","File access unavailable. Use Skin Code for individual looks.")) return end
    P.line(home.."_backup.json")
    local path=home.."_backup.json"
    P.choices({T("Tạo bản sao","Back up"),T("Khôi phục","Restore")},0,function(i)
        if X.pending~=i then X.pending=i message("Bấm lần nữa để xác nhận ghi đè.","Tap again to confirm overwrite.") return end
        X.pending=nil
        if i==1 then
            if save(path) then message("Đã lưu bản sao.","Backup saved.") else message("Không ghi được.","Write failed.",true) end
        else
            local ok,data=pcall(X.read,path)
            if not ok then message("Không có bản sao hợp lệ.","No valid backup.",true) return end
            if not save(home.."_previous.json") then message("Chưa thể giữ bản cũ.","Could not preserve current data.",true) return end
            X.importData(data) save() P.palette() P.static() P.layout() X.open()
            message("Đã khôi phục.","Restored.")
        end
    end)
end
function X.export(snap)
    if not snap then return end
    local ok,str=pcall(function() return "BUS5:"..H:JSONEncode(snap) end)
    if ok then copyText(str) else message("Không thể tạo mã.","Cannot encode.",true) end
end
function X.pages.code()
    pageTop("Skin Code")
    field("code","BUS5:…",T("Nhập","Load"),function(q)
        local ok,snap=pcall(function()
            assert(#q<=42000 and q:sub(1,5)=="BUS5:")
            local raw=H:JSONDecode(q:sub(6))
            assert(type(raw)=="table" and type(raw.items)=="table" and #raw.items<=40)
            raw.bu=scrubFX(raw.bu)
            return raw
        end)
        if not ok then message("Mã không hợp lệ.","Invalid look code.",true) return end
        P.load("Skin Code",function() return P.unpack(snap) end,{log=true})
    end)
    P.choices({T("Sao chép bản phối","Copy preview code"),T("Xóa ô","Clear")},0,function(i)
        if i==1 then X.export(S.snap) else X.q.code="" P.fill() end
    end)
    P.line(T("Chia sẻ mã dạng văn bản. Chỉ nhập dữ liệu trang phục, không chạy mã lệnh.",
        "Share as plain text. Only look data is read, never executable code."))
end


-- Dữ liệu Shop công khai. Chỉ lấy danh sách outfit theo yêu cầu, không đính kèm thông tin đăng nhập.
local function numeric(s)
    local id=tonumber(s:match("^%d+$") or s:match("/users/(%d+)") or s:match("/catalog/(%d+)") or "")
    if validId(id) then return id end
end
local function getPlayerId(q)
    return numeric(q) or Players:GetUserIdFromNameAsync(q:gsub("^@",""))
end
function X.pages.people()
    pageTop(T("Hồ sơ","Profile"))
    field("profile","@username / User ID / URL",T("Xem","View"),function(q)
        if q~="" then P.choose("user",tostring(numeric(q) or q:gsub("^@",""))) end
    end)
    P.choices({T("Bộ công khai","Public looks"),T("Xếp hạng R$","R$ ranking")},0,function(i)
        if i==2 then X.open("rank") return end
        local q=U.input.Text
        asyncView("profile",function()
            local id=getPlayerId(q)
            assert(validId(id))
            local url="https://avatar.roblox.com/v2/avatar/users/"..tostring(id).."/outfits?page=1&itemsPerPage=50"
            local d=H:JSONDecode(game:HttpGet(url))
            assert(type(d.data)=="table" and #d.data>0)
            return d.data
        end,function(data) X.public=data P.fill() message("Đã tải danh sách.","List loaded.") end)
    end)
    if not X.public then P.line(T("Nhập hồ sơ rồi bấm Bộ công khai. Nếu không tải được, dùng Outfit ID.",
        "Enter a profile and tap Public looks. Use Outfit ID when unavailable.")) end
    for _,v in ipairs(X.public or {}) do
        if validId(v.id) then P.card(v.name or tostring(v.id),"Outfit #"..v.id,v.id,"Outfit",nil,function() P.choose("outfit",tostring(v.id)) end) end
    end
end
local function quoteLook(snap)
    local ids,seen={},{}
    local function add(id)
        if validId(id) and not seen[id] then table.insert(ids,id) seen[id]=true end
    end
    for _,k in ipairs(slots) do add(snap[k]) end
    for _,it in ipairs(snap.items or {}) do add(it.id) end
    local cost,count=0,0
    for _,id in ipairs(ids) do if type(S.prices[id])=="number" then cost=cost+S.prices[id] count=count+1 end end
    return cost,count,#ids,ids
end
local function report(snap)
    local cost,n,total=quoteLook(snap)
    return (n>0 and P.amount(cost) or "R$ —").." · "..n.."/"..total
end
local function priceBatch(looks,check)
    local missing,seen={},{}
    for _,r in ipairs(looks) do
        local _,_,_,ids=quoteLook(r.snap)
        for _,id in ipairs(ids) do if S.prices[id]==nil and not seen[id] then table.insert(missing,id) seen[id]=true end end
    end
    for i=1,#missing,35 do
        if not alive or (check and not check()) then return end
        local chunk={}
        for j=i,math.min(#missing,i+34) do table.insert(chunk,missing[j]) end
        local ok,info=pcall(function() return AES:GetBatchItemDetailsAsync(chunk,Enum.AvatarItemType.Asset) end)
        if ok then for _,v in ipairs(info) do P.cost(v,tonumber(v.Id or v.AssetId)) end end
        if i+35<=#missing then task.wait(0.32) end
    end
end
function X.pages.rank()
    pageTop(T("Ước tính","Estimates"),"people")
    P.choices({T("Tính giá trong máy chủ","Estimate server looks")},0,function()
        asyncView("rank",function()
            local ranked={}
            for _,p in ipairs(Players:GetPlayers()) do
                local h=p.Character and p.Character:FindFirstChildOfClass("Humanoid")
                if h then
                    pcall(function()
                        local d=h:GetAppliedDescription()
                        local snap=P.pack(d)
                        d:Destroy()
                        table.insert(ranked,{name=p.Name,id=p.UserId,snap=snap})
                    end)
                end
            end
            priceBatch(ranked,function() return X.page=="rank" end)
            table.sort(ranked,function(a,b) return quoteLook(a.snap)>quoteLook(b.snap) end)
            return ranked
        end,function(rows)
            X.ranked=rows P.fill()
            message("Chỉ cộng món đã biết giá.","Known prices only.")
        end)
    end)
    P.line(T("Giá món đã biết / tổng số món. Không phản ánh số dư Robux.","Known vs. total items. This is not anyone’s Robux balance."))
    for i,v in ipairs(X.ranked or {}) do
        P.card("#"..i.."  "..(cfg.hideNames and T("Người chơi","Player") or "@"..v.name),report(v.snap),v.id,"Avatar",nil,
            function() P.choose("server",v.id) end)
    end
end
local presets={
    {"Rich","white gold luxury","gold"},{"Troll","funny meme","yellow"},{"Cute","kawaii pastel","pink"},
    {"Slender","black slender","black"},{"Emo","emo striped","black"},{"Anime","anime street","red"},
    {"Mafia","mafia suit","black"},{"Y2K","Y2K star","blue"},{"Gothic","gothic lace","black"},
    {"Streamer","streamer gaming","purple"},{"YouTuber","video creator hoodie","red"},
    {"Noël","Christmas knit","red"},{"Halloween","Halloween pumpkin","orange"},{"Tết","Vietnam Tet ao dai","red"},
    {"Duo A","matching couple hearts","black"},{"Duo B","matching couple hearts","white"}
}
local colorWords={"black","white","pink","red","blue","purple","green","yellow","orange","gold","brown","gray","grey","cyan","silver","beige"}
local function catalog(q,types,cap,weekly)
    local params=CatalogSearchParams.new()
    local t={}
    for _,k in ipairs(types) do table.insert(t,typesByKey[k]) end
    params.AssetTypes=t
    if #q>0 then params.SearchKeyword=q end
    if cap then params.MaxPrice=math.floor(cap) end
    if weekly then params.SortType=Enum.CatalogSortType.Bestselling params.SortAggregation=Enum.CatalogSortAggregation.PastWeek end
    local data=AES:SearchCatalogAsync(params)
    local items={}
    for _,r in ipairs(data:GetCurrentPage()) do
        local item=parseAsset(r)
        if item and (not cap or (type(S.prices[item.id])=="number" and S.prices[item.id]<=cap)) then table.insert(items,item) end
    end
    return items
end
function X.related(v,colorOnly)
    local text=S.names[v.id] or ""
    local color="black"
    local detected=false
    for _,w in ipairs(colorWords) do if text:lower():find(w,1,true) then color=w detected=true break end end
    local words=text:gsub("[^%w%s]"," "):match("^%s*(%w+%s*%w*%s*%w*)")
    local word=colorOnly and color or words or color
    S.shop=colorOnly and 6 or (({Shirt=2,Pants=3,Hair=4,Hat=5,GraphicTShirt=2})[v.kind] or 6)
    S.shopQ=word S.style=1 S.sort=1 S.shopStarted=false
    P.tab(2)
    if colorOnly and not detected then message("Không rõ màu. Gợi ý màu đen trung tính.","Unknown color. Showing neutral black.") end
end
-- Không có ngân sách thì hai nhóm đồ có thể tìm cùng lúc.
-- Nếu có ngân sách, tính lại số dư sau mỗi nhóm như cũ.
function Fast.setRows(q,types,index,cap,ticket)
    local function query(i)
        local key=q.."/"..table.concat(types[i],",")
        if not cap then
            local e=Fast.recent(Fast.sets,key)
            if e then return e.rows end
        end
        local epoch=Fast.epoch
        local ok,rows=pcall(catalog,q,types[i],cap)
        if not ok then return {} end
        if not cap and alive and Fast.epoch==epoch and #rows>0 then
            Fast.remember(Fast.sets,{key=key,rows=rows,untilTime=os.clock()+25})
        end
        return rows
    end
    if cap or cfg.ultra then return query(index) end
    local other
    if index<#types then task.spawn(function() other=query(index+1) end) end
    local rows=query(index)
    while index<#types and not other and alive and S.queue==ticket do task.wait(0.016) end
    return rows,other
end

local function generator(q,name,cap)
    if #q>90 then message("Dùng từ khóa ngắn hơn.","Use shorter keywords.",true) return end
    local seed=math.random(1,4)
    local count=0
    P.load(name,function()
        local chosen={}
        local left=cap
        local types={{"Shirt"},{"Pants"},{"Hat","HairAccessory"},{"FaceAccessory","BackAccessory"}}
        local ticket=S.queue
        local ahead
        for i,group in ipairs(types) do
            if not alive or S.queue~=ticket then error("closed") end
            local budget=left and math.floor(left/(i<3 and 3-i or 1))
            local rows=ahead
            ahead=nil
            if not rows then rows,ahead=Fast.setRows(q,types,i,budget,ticket) end
            if not alive or S.queue~=ticket then error("closed") end
            if rows then
                local valid={}
                for _,item in ipairs(rows) do
                    if table.find(group,item.asset.Name) then table.insert(valid,item) end
                end
                if #valid>0 then
                    local item=valid[math.min(seed,#valid)]
                    table.insert(chosen,item)
                    if left then left=left-S.prices[item.id] end
                end
            end
        end
        count=#chosen
        assert(count>0,"NO_SET")
        local d=P.base()
        d.Shirt=0 d.GraphicTShirt=0 d.Pants=0
        local acc={}
        for _,item in ipairs(chosen) do
            local k=item.asset.Name
            if k=="Shirt" or k=="Pants" then d[k]=item.id
            else
                local kind=AES:GetAccessoryType(item.asset)
                table.insert(acc,{AssetId=item.id,AccessoryType=kind,IsLayered=false})
            end
        end
        d:SetAccessories(acc,true)
        local title=name.."  ·  "..count.."/4"
        return d,{title=title}
    end,{log=true,after=function()
        note(T("Đã tìm ","Matched ")..count..T("/4 món. Ngân sách chỉ tính món mới.","/4. Budget covers new items only."))
    end})
end
local function shopOptions()
    local tags={T("Mọi kiểu","All"),T("Nam","Men"),T("Nữ","Women"),T("Đôi","Couples")}
    P.choices(tags,X.mixMode,function(i) X.mixMode=i P.fill(true) end,4)
end
local function themeQuery()
    local suffix=({""," boy"," girl"," matching couple"})[X.mixMode]
    return (X.q.theme or "streetwear")..suffix
end
function X.pages.catalog()
    pageTop(T("Shop mở rộng","Shop tools"))
    nav(T("Tạo set & ngân sách","Build by budget"),"builder")
    nav(T("Kho phong cách","Style sets"),"presets")
    nav(T("Bán chạy tuần","Weekly bestsellers"),"week")
    nav(T("Màu, món tương tự, ID","Match, replace, IDs"),"similar")
    nav(T("So giá hai bộ","Compare prices"),"prices")
    P.choices({T("Điệu nhảy","Emotes"),T("Gói animation","Packs")},0,function(i) X.mode=i+1 P.tab(7) end)
    nav(T("Phụ kiện chuyển động","Motion accessories"),"acc")
end
function X.pages.builder()
    pageTop(T("Phối theo chủ đề","Outfit builder"),"catalog")
    field("theme",T("Chủ đề, ví dụ black techwear","Theme, e.g. pink anime"),T("Tạo","Build"),function(q)
        X.q.theme=q~="" and q or "streetwear" generator(themeQuery(),X.q.theme,X.budget)
    end)
    shopOptions()
    P.setting(T("Giới hạn món mới","New items budget"),X.budget and P.amount(X.budget) or "∞",function() X.open("budget") end)
    P.choices({"0","100","500","1K","10K","1M"},0,function(i) X.budget=({0,100,500,1000,10000,1000000})[i] P.fill(true) end,3)
    P.choices({T("Tìm món theo bộ lọc","Find items with filters"),T("Không giới hạn","No cap")},0,function(i)
        if i==2 then X.budget=nil P.fill(true) else
            S.shopQ=themeQuery() S.shop=1 S.sort=1 S.style=1 S.shopStarted=false X.nextCap=X.budget P.tab(2)
        end
    end)
    P.line(T("Thay áo, quần, phụ kiện theo kết quả Shop. Giá không tính phần cơ thể.","Replaces clothes and accessories from Shop. Body prices excluded."))
end
function X.pages.budget()
    pageTop(T("Robux tối đa","Robux limit"),"builder")
    field("budget","0 – 1,000,000","OK",function(q)
        local n=tonumber(q)
        if n and n>=0 and n<=1000000 then X.budget=math.floor(n) X.open("builder") else message("Số không hợp lệ.","Invalid amount.",true) end
    end)
end
function X.pages.presets()
    pageTop(T("Kho phong cách","Style sets"),"catalog")
    P.line(T("Các công thức lấy món trực tiếp từ Shop. Không cố định giá hay tồn kho.","Recipes use live Shop results. Prices and availability change."))
    for _,v in ipairs(presets) do
        P.setting(v[1],T("Thử set","Try set"),function()
            local query=v[3].." "..v[2]..({""," boy"," girl"," couple"})[X.mixMode]
            generator(query,v[1],X.budget)
        end)
    end
end
function X.pages.week()
    pageTop(T("Tuần này","This week"),"catalog")
    P.choices({T("Xem món bán chạy tuần","Fetch weekly bestsellers")},0,function()
        asyncView("weekly",function() return catalog("",groups[1][2],nil,true) end,function(items)
            X.week=items P.fill() message("Đã tải Shop.","Shop updated.")
        end)
    end)
    for _,v in ipairs(X.week or {}) do P.card(v.title,P.amount(S.prices[v.id]),v.id,"Asset",nil,function() shopPick(v) end,nil,nil,{item=v}) end
end
function X.pages.similar()
    pageTop(T("Thay món & ID","Replace & ID"),"catalog")
    P.line(T("Gợi ý màu dựa trên tên món. Dùng Tương tự khi món bị gỡ.","Color matches use item names. Use Similar for removed items."))
    for _,v in ipairs(P.inventory(S.d)) do
        local name=S.names[v.id] or P.slot(v.kind)
        P.card(name,"ID "..v.id.." · "..P.amount(S.prices[v.id]),v.id,"Asset",nil,function() copyText(tostring(v.id)) end)
        P.choices({T("Tương tự","Similar"),T("Cùng màu","Match color"),"Copy ID"},0,function(i)
            if i==3 then copyText(tostring(v.id)) else X.related(v,i==2) end
        end)
    end
end
function X.pages.prices()
    pageTop(T("So giá","Compare"),"catalog")
    local first=X.priceA
    if first then P.line("A  ·  "..first.name.."   "..report(first.snap)) end
    if X.priceB then P.line("B  ·  "..X.priceB.name.."   "..report(X.priceB.snap)) end
    local function compare(f)
        if not first or X.priceB then X.priceA=f X.priceB=nil P.fill()
        else
            asyncView("pair",function() priceBatch({first,f}) return f end,function(b)
                X.priceB=b P.fill() message("Chỉ cộng món có giá.","Known prices only.")
            end)
        end
    end
    P.line(T("Chạm hai mẫu liên tiếp để so sánh.","Choose two looks to compare."))
    if S.snap then P.setting(T("Mẫu đang xem","Current preview"),report(S.snap),function() compare({name=S.title,snap=S.snap}) end) end
    if S.applied then P.setting(T("Đang mặc","Worn"),report(S.applied.snap),function() compare(S.applied) end) end
    for _,v in ipairs(favorites) do P.setting(v.name,report(v.snap),function() compare(v) end) end
end


-- Sàn diễn ở một ViewportFrame tách biệt. Không gọi wear, không thay đồ đang áp dụng.
local function studioLight(v)
    local i=cfg.light
    v.Ambient=rgb(68+31*i,69+31*i,79+30*i)
    v.LightColor=rgb(255,236,225)
    v.LightDirection=V(-0.35,-0.74,0.91)
end
local function fitAspect(obj)
    local sz=root.AbsoluteSize
    local ratio=({0,9/16,16/9,1})[cfg.aspect]
    obj.AnchorPoint=center obj.Position=UDim2.fromScale(0.5,0.5)
    if ratio==0 then obj.Size=full return end
    local w=math.min(sz.X,sz.Y*ratio)
    obj.Size=px(w,w/ratio)
end
function X.flash(parent,style)
    if style==4 or cfg.ultra then return end
    local count=style==2 and 6 or 1
    for i=1,count do
        local f=make("Frame",parent,{ZIndex=6,BackgroundColor3=style==1 and c.lavender or (i%2==0 and c.mint or c.lavender),
            BorderSizePixel=0,BackgroundTransparency=style==1 and 0.48 or 0.6,Size=full})
        if style==2 then f.Size=UDim2.fromScale(1,0.036) f.Position=UDim2.fromScale(0,i/8)
        elseif style==3 then f.AnchorPoint=center f.Position=UDim2.fromScale(0.5,0.5) f.Size=UDim2.fromScale(0.16,0.16) end
        local props={BackgroundTransparency=1}
        if style==3 then props.Size=full elseif style==2 then props.Position=UDim2.fromScale(i%2==0 and 1 or -1,i/8) end
        tween(f,props,0.44)
        task.delay(0.5,function() f:Destroy() end)
    end
end
function X.endShow()
    local s=X.show
    if not s then return end
    X.show=nil
    for _,actor in ipairs(s.actors) do X.stop(actor) end
    s.box:Destroy()
    U.photo.Visible=false U.photo.BackgroundTransparency=1
    S.photo=false
    P.layout()
end
local function showSlide(s)
    if X.show~=s or s.loading then return end
    s.loading=true
    s.index=s.index+1
    local entry=s.entries[s.index]
    if not entry then X.endShow() message("Đã kết thúc trình diễn.","Show complete.") return end
    task.spawn(function()
        local ok,err=pcall(function()
            local group=s.duo and s.entries or {entry}
            local rigs={}
            local sizeY,sizeX=5,4
            for i,f in ipairs(group) do
                if X.show~=s then return end
                local d=P.unpack(f.snap)
                local m=render({desc=d,rig=U.rig.Text})
                if X.show~=s then m:Destroy() d:Destroy() return end
                local box,size=m:GetBoundingBox()
                local offset=s.duo and (i==1 and -1.65 or 1.65) or 0
                local pivot=m:GetPivot()
                m:PivotTo(C(offset,0,0)*A(0,-offset*8,0)*C(-box.Position.X,size.Y/2-box.Position.Y,-box.Position.Z)*pivot)
                sizeY=math.max(sizeY,size.Y) sizeX=math.max(sizeX,size.X+(s.duo and 3.3 or 0))
                table.insert(rigs,{m=m,d=d,f=f})
            end
            for _,a in ipairs(s.actors) do X.stop(a) end
            s.actors={}
            s.scene:ClearAllChildren()
            local green=cfg.bg==7
            if not green then
                local floor=part(s.scene,"Stage",V(0.23,10.5,10.5),rgb(26,31,52),Enum.PartType.Cylinder)
                floor.CFrame=C(0,-0.14,0)*A(0,0,90)
                local ring=part(s.scene,"Ring",V(0.09,10.65,10.65),c.mint,Enum.PartType.Cylinder)
                ring.CFrame=C(0,-0.28,0)*A(0,0,90) ring.Material=Enum.Material.Neon
                for i=1,17 do
                    local angle=pi*i/18
                    local bar=part(s.scene,"Bar",V(0.07,1.1+2.8*math.abs(sin(i*0.78)),0.08),i%2==0 and c.mint or c.lavender)
                    bar.CFrame=C(5.8*cos(angle),1.1,5.8*sin(angle))
                    bar.Material=Enum.Material.Neon
                end
            end
            for i,v in ipairs(rigs) do
                v.m.Parent=s.scene
                local fx=scrubFX(v.f.snap.bu)
                if not fx.motion and s.mode=="show" then
                    fx.motion={k="dance",n="Runway",id=({11,1,2,7,10})[(s.index-1)%5+1]}
                elseif not fx.motion and S.pose>1 then pcall(pose,v.m) end
                local actor=X.actor(v.m,fx,false,v.d,false)
                if actor then table.insert(s.actors,actor) end
                if cfg.shadow and not green then
                    local shadow=part(s.scene,"Shadow",V(0.01,2.1,1.1),rgb(4,5,10),Enum.PartType.Cylinder)
                    shadow.CFrame=C(s.duo and (i==1 and -1.65 or 1.65) or 0,0,0)*A(0,0,90)
                    shadow.Transparency=0.44
                end
                v.d:Destroy()
            end
            s.height=sizeY s.width=sizeX
            s.age=0 s.loading=false
            local n=cfg.hideNames and ("LOOK "..s.index) or entry.name
            s.title.Text=s.duo and (cfg.hideNames and "DUO" or n.."   ×   "..s.entries[2].name) or n
            s.count.Text=s.duo and "DUO" or string.format("%02d / %02d",s.index,#s.entries)
            s.price.Text=""
            X.flash(s.box,cfg.transition)
            priceBatch(group,function() return X.show==s end)
        end)
        if not ok and X.show==s then
            warn("[Bu Studio]",err)
            s.loading=false s.age=0 s.title.Text=T("Mẫu chưa tải được","Look unavailable")
            if s.duo or s.mode=="single" then X.endShow() message("Lỗi tải mẫu Studio.","Studio look unavailable.",true)
            else task.delay(1.2,function() if X.show==s then showSlide(s) end end) end
        end
    end)
end
function X.startShow(mode)
    if S.busy or not S.snap or X.show then message("Chọn mẫu trước.","Choose a look first.",true) return end
    local entries={}
    if mode=="show" then
        for _,id in ipairs(X.order) do
            local f=lookup(id)
            if f then table.insert(entries,f) end
        end
        if #entries<5 then message("Hãy chọn từ 5 đến 20 bộ đã lưu.","Choose 5–20 saved looks.",true) return end
    else
        if mode=="compare" then
            local ok,snap=pcall(function() local d=original() local r=P.pack(d) d:Destroy() return r end)
            if not ok then return end
            table.insert(entries,{snap=snap,name=T("Trước","Before")})
        end
        table.insert(entries,{snap=S.snap,name=mode=="compare" and T("Sau","After") or S.title})
        if mode=="duo" then
            local other=lookup(X.duo)
            if not other then message("Chọn bộ thứ hai từ mục Đôi.","Pick a second saved look.",true) return end
            table.insert(entries,other)
        end
    end
    local s={mode=mode,entries=entries,index=0,age=0,actors={},duo=mode=="duo"}
    X.show=s S.photo="runway" panel.Visible=false U.float.Visible=false U.stats.Visible=false U.worn.Visible=false
    U.photo.Visible=true U.photo.BackgroundTransparency=0 U.photo.BackgroundColor3=rgb(3,4,7)
    local box=make("Frame",U.photo,{BackgroundColor3=rgb(255,255,255),BorderSizePixel=0,ClipsDescendants=true})
    fitAspect(box) s.box=box
    make("UIGradient",box,{Color=U.sky.Color,Rotation=55})
    local vf=make("ViewportFrame",box,{Size=full,BackgroundTransparency=1})
    s.viewport=vf studioLight(vf)
    s.cam=make("Camera",vf,{FieldOfView=36})
    vf.CurrentCamera=s.cam
    s.scene=make("WorldModel",vf)
    s.title=centered(box,T("Đang tải…","Loading…"),19,c.text,true)
    s.title.Size=UDim2.new(1,-28,0,32) s.title.Position=UDim2.new(0,14,1,-65)
    s.price=centered(box,"",15,c.mint,true)
    s.price.Size=UDim2.new(1,0,0,24) s.price.Position=UDim2.new(0,0,1,-34)
    s.count=label(box,"",13,c.text,true) place(s.count,13,9,80,25)
    s.brand=label(box,"BU SKIN BLOX",13,c.text,true)
    s.brand.Size=px(136,24) s.brand.Position=UDim2.new(1,-149,0,10) s.brand.TextXAlignment=Enum.TextXAlignment.Right
    s.brand.Visible=cfg.watermark
    s.title.Visible=mode~="single" and cfg.bg~=7
    s.count.Visible=s.title.Visible s.price.Visible=s.title.Visible
    if cfg.bg==5 then s.title.TextColor3=c.bg s.price.TextColor3=c.bg s.brand.TextColor3=c.bg s.count.TextColor3=c.bg end
    showSlide(s)
end
function X.tickShow(s,dt)
    if not s.height then return end
    s.age=s.age+dt
    for _,actor in ipairs(s.actors) do X.updateActor(actor,dt) end
    local p=math.min(1,s.age/cfg.showTime)
    local rot=cfg.spin and s.age*0.6 or (s.mode=="show" and (p-0.5)*1.2 or S.angle)
    local ratio=math.max(0.12,s.viewport.AbsoluteSize.X/math.max(1,s.viewport.AbsoluteSize.Y))
    local zoom=(s.mode=="show" and 1+p*0.08 or S.zoom)
    if cfg.transition==3 and s.mode~="single" then zoom=zoom*(1+0.2*math.max(0,1-s.age*2)) end
    local dist=(math.max(s.height*0.73,s.width*0.61/ratio)/math.tan(math.rad(18))+1.2)/zoom
    local focus=V(0,s.height*(0.44+S.pan),0)
    local tilt=s.mode=="show" and 0.085+0.12*math.sin(pi*p) or S.tilt
    s.cam.CFrame=CFrame.lookAt(focus+V(sin(rot)*cos(tilt)*dist,sin(tilt)*dist,-cos(rot)*cos(tilt)*dist),focus)
    if s.price.Visible and not s.loading then
        local price,count,total=quoteLook(s.entries[s.index].snap)
        s.price.Text=count>0 and (P.amount(math.floor(price*math.min(1,s.age/1.2))).." · "..count.."/"..total) or "R$ —"
        if s.duo then s.price.Text=report(s.entries[1].snap).."  /  "..report(s.entries[2].snap) end
    end
    if not s.loading and (s.mode=="show" or s.mode=="compare") and p>=1 then showSlide(s) end
end
function X.pages.studio()
    pageTop("Studio Pro")
    P.choices({T("Toàn màn","Full screen"),T("Trước / Sau","Before / After")},0,function(i) X.startShow(i==1 and "single" or "compare") end)
    nav("BU Fashion Show","show")
    nav(T("Ảnh đôi","Duo portrait"),"duo")
    P.choices({T("Tự do","Fit"),"9:16","16:9","1:1"},cfg.aspect,function(i) cfg.aspect=i save() P.fill(true) end,4)
    P.choices({"Flash","Glitch","Zoom",T("Êm","None")},cfg.transition,function(i) cfg.transition=i save() P.fill(true) end,4)
    P.choices({T("Phông xanh","Green screen"),T("Phông bạc","Silver")},cfg.bg==7 and 1 or 2,function(i)
        cfg.bg=i==1 and 7 or 1 save() P.palette() P.fill(true)
    end)
    P.stepper(T("Ánh sáng","Lighting"),tostring(cfg.light),function(n) cfg.light=clamp(cfg.light+n,1,5) save() studioLight(view) P.fill(true) end)
    toggleOption(T("Xoay 360°","Auto orbit"),"spin")
    toggleOption(T("Bóng sân khấu","Stage shadow"),"shadow")
    toggleOption("Watermark","watermark")
    toggleOption(T("Ẩn tên trong Bu","Hide Bu names"),"hideNames",function() P.static() end)
    speedRow()
    P.line(T("Chạm để thoát. Dùng nút quay/chụp của điện thoại để lưu.","Tap to exit. Use your device screenshot or recorder to save."))
end
function X.pages.show()
    pageTop("BU Fashion Show","studio")
    P.choices({T("Diễn","Play").." • "..#X.order,T("Chọn 5","First 5"),T("Bỏ chọn","Clear")},1,function(i)
        if i==1 then X.startShow("show") return end
        X.order={}
        if i==2 then for j=1,math.min(#favorites,5) do X.order[j]=favorites[j].uid end end
        P.fill()
    end)
    P.stepper(T("Giây / bộ","Seconds / look"),tostring(cfg.showTime),function(n) cfg.showTime=clamp(cfg.showTime+n,3,12) save() P.fill(true) end)
    P.line(T("Chọn 5–20 bộ theo thứ tự. Chỉ diễn một lượt trong Studio.","Select 5–20 looks in order. Plays once, inside Studio only."))
    for _,f in ipairs(favorites) do
        local idx=table.find(X.order,f.uid)
        P.setting(f.name,idx and "#"..idx or "+",function()
            if idx then table.remove(X.order,idx) elseif #X.order<20 then table.insert(X.order,f.uid) end P.fill(true)
        end)
    end
end
function X.pages.duo()
    pageTop(T("Ảnh đôi","Duo portrait"),"studio")
    P.line(T("Ghép mẫu đang xem với một bộ yêu thích. Chạm ảnh để thoát.","Pair your preview with a favorite. Tap the picture to exit."))
    for _,f in ipairs(favorites) do P.setting(f.name,T("Ghép","Pair"),function() X.duo=f.uid X.startShow("duo") end) end
end


-- Giao diện và phím tắt
local function stylePanel()
    if not U.paper then return end
    local dark=cfg.theme==8
    panel.BackgroundColor3=dark and rgb(0,0,0) or (cfg.theme==7 and rgb(21,14,45) or c.bg)
    panel.BackgroundTransparency=dark and 0 or cfg.glass
    U.paper.Visible=cfg.paper~="" and not dark
    if U.paper.Visible then
        local res=cfg.blur>0.67 and "150" or "420"
        U.paper.Image="rbxthumb://type=Asset&id="..cfg.paper.."&w="..res.."&h="..res
        U.paper.ImageTransparency=cfg.dim
        U.paper.ImageColor3=rgb(190,198,217)
        for i,im in ipairs(U.haze) do
            im.Image=U.paper.Image im.ImageTransparency=1-0.2*cfg.blur*(1-cfg.dim)
            im.Position=px(math.floor(6*cfg.blur*cos(i*pi/2)),math.floor(6*cfg.blur*sin(i*pi/2)))
        end
    end
    for _,v in ipairs(U.stars) do v.Visible=cfg.particles and not cfg.ultra end
    if cfg.theme==8 then c.tile=rgb(17,17,19) else c.tile=rgb(36,40,52) end
    if not cfg.rgb then U.ring.Color=c.mint end
    if U.tools then U.tools.TextColor3=c.mint end
end
local function textFont(bold)
    local normal={Enum.Font.Gotham,Enum.Font.SourceSans,Enum.Font.Ubuntu,Enum.Font.Code}
    local heavy={Enum.Font.GothamBold,Enum.Font.SourceSansBold,Enum.Font.Ubuntu,Enum.Font.Code}
    return (bold and heavy or normal)[cfg.font] or Enum.Font.Gotham
end
function X.fonts()
    for _,obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("TextButton") or obj:IsA("TextLabel") or obj:IsA("TextBox") then
            obj.Font=textFont(not obj:IsA("TextBox"))
        end
    end
end
local function sound()
    if cfg.beep and U.sound and alive then pcall(function() U.sound.TimePosition=0 U.sound:Play() end) end
end
function X.compact(small)
    X.small=small
    U.floatText.Visible=not small U.floatTag.Visible=not small U.online.Visible=not small
    tween(U.float,{Size=px(small and 54 or 154,54)},0.26)
end
function X.top()
    U.paper=round(make("ImageLabel",panel,{BackgroundTransparency=1,Size=full,ScaleType=Enum.ScaleType.Crop,
        ZIndex=0,ClipsDescendants=true,Visible=false}),20)
    U.haze={} U.stars={}
    for i=1,4 do U.haze[i]=make("ImageLabel",U.paper,{BackgroundTransparency=1,Size=full,ScaleType=Enum.ScaleType.Crop}) end
    for i=1,14 do
        local p=frame(panel,c.mint,8) p.BackgroundTransparency=0.66 p.ZIndex=0 p.Size=px(i%3+2,i%3+2)
        U.stars[i]=p
    end
    U.sound=make("Sound",gui,{SoundId="rbxasset://sounds/electronicpingshort.wav",Volume=0.21})
    U.tools=action(panel,"≡",function() X.q.search="" X.open("hub") end,22)
    place(U.tools,0,0,38,36)
    U.stats=round(make("TextLabel",root,{Text="",Visible=false,BackgroundTransparency=0.16,BackgroundColor3=c.bg,
        TextColor3=c.text,TextSize=12,Font=textFont(true),AnchorPoint=Vector2.new(0.5,0)}),10)
    U.stats.Position=UDim2.new(0.5,0,0,3) U.stats.Size=px(275,26)
    U.worn=action(root,"",function() P.toggle(true) S.edit=2 P.tab(3) end,13)
    U.worn.Visible=false U.worn.AnchorPoint=Vector2.new(0.5,0)
    U.worn.Position=UDim2.new(0.5,0,0,32) U.worn.Size=px(202,32) U.worn.TextTruncate=Enum.TextTruncate.AtEnd
    stylePanel()
    X.started=os.clock() X.openedAt=X.started
end
function X.intro()
    if not cfg.intro then return end
    local intro=frame(root,rgb(11,14,23),20)
    intro.ZIndex=12 intro.AnchorPoint=center intro.Position=UDim2.fromScale(0.5,0.5)
    intro.Size=px(312,126) outline(intro,c.mint)
    local logo=monogram(intro) place(logo,16,17,38,38)
    local text=label(intro,"Bu Skin Blox",21,c.text,true)
    place(text,66,14,176,39)
    local portrait=round(make("ImageLabel",intro,{BackgroundColor3=c.tile,
        Image="rbxthumb://type=AvatarHeadShot&id="..me.UserId.."&w=150&h=150"}),24)
    place(portrait,243,13,50,50)
    local hello=label(intro,T("Chào ","Welcome ")..(cfg.hideNames and "BU" or me.DisplayName),15,c.dim,true)
    place(hello,17,60,277,27)
    local line=frame(intro,c.mint,4) place(line,18,103,3,4)
    tween(line,{Size=px(276,4)},0.35)
    task.delay(0.45,function() if intro.Parent then intro:Destroy() end end)
end
function X.wheel()
    if U.radial then U.radial:Destroy() U.radial=nil return end
    if S.photo then return end
    local f=round(make("TextButton",root,{Text="",Size=full,BackgroundColor3=rgb(4,6,14),BackgroundTransparency=0.4,
        AutoButtonColor=false,ZIndex=10}),4)
    U.radial=f
    local function close()
        if U.radial==f then U.radial=nil f:Destroy() end
    end
    bind(f,close)
    local disc=frame(f,c.bg,150)
    disc.AnchorPoint=center disc.Position=UDim2.fromScale(cfg.one and 0.67 or 0.5,0.5)
    disc.Size=px(300,300) outline(disc)
    make("UIScale",disc,{Scale=math.min(1,root.AbsoluteSize.Y/308,root.AbsoluteSize.X/(cfg.one and 470 or 310))})
    for i=1,5 do
        local look=lookup(X.db.slots["s"..i])
        local b=action(disc,"",function() close() openFavorite(look,true) end)
        b.Size=px(85,65) b.AnchorPoint=center
        local a=i*2*pi/5-2*pi/5-pi/2
        b.Position=px(150+98*cos(a),150+98*sin(a))
        place(centered(b,tostring(i),20,c.mint,true),4,5,77,26)
        place(centered(b,look and look.name or T("Trống","Empty"),12,c.text,true),4,32,77,24)
    end
    place(action(disc,T("Gốc","Reset"),function() close() X.emergency() end),115,130,70,41)
end
function X.emergency()
    X.endShow()
    if S.photo then P.photo(false) end
    if U.radial then U.radial:Destroy() U.radial=nil end
    X.fx={} X.draft=nil X.face=nil
    X.dropPreview()
    P.restore()
end
local routes={
    {"Người chơi · copy","Players",1},{"Hồ sơ & bộ công khai","Profile & public outfits","people"},
    {"Shop Roblox","Shop",2},{"Emote & animation","Motions",7},{"Cánh, pet & hiệu ứng","Wings and effects",8},
    {"Ghép dáng, chạy, nhảy","Animation pack editor","motionMix"},{"Shop cánh, pet, hiệu ứng","FX accessories","fxShop"},{"Phụ kiện động","Accessory editor","acc"},{"Ghép skin","Mix",3},{"Bộ sưu tập","Saved",4},
    {"Tạo set theo giá","Budget builder","builder"},{"Màu, ID, thay món","Color and replacements","similar"},
    {"So giá","Compare prices","prices"},{"Xếp hạng máy chủ","Server ranking","rank"},
    {"Kho phong cách","Style recipes","presets"},{"Bán chạy tuần","Weekly popular","week"},
    {"Skin Code","Skin Code","code"},{"Thư mục và thẻ","Folders","folders"},{"Đã xóa","Trash","trash"},
    {"5 ô nhanh","Slots","slots"},{"Lượt mặc","Usage","stats"},{"Bộ theo game","Per game","game"},
    {"Sao lưu","Backup","backup"},{"Studio","Studio",5},{"Fashion Show","Fashion Show","show"},
    {"Studio Pro · ảnh & video","Studio Pro","studio"},{"Ảnh đôi","Duo","duo"},
    {"Cài đặt","Settings",6},{"Màu nền, font, giao diện","Themes","design"},
    {"Tiện ích & hiệu năng","Performance","perf"},{"Hướng dẫn V5.2","V5.2 notes","notes"}
}
local function norm(str)
    local v=str:lower()
    local repl={a="áàảãạăắằẳẵặâấầẩẫậ",e="éèẻẽẹêếềểễệ",u="úùủũụưứừửữự",i="íìỉĩị",d="đĐ",y="ýỳỷỹỵ",o="óòỏõọôốồổỗộơớờởỡợ"}
    for ch,all in pairs(repl) do for _,n in utf8.codes(all) do v=v:gsub(utf8.char(n),ch) end end
    return v
end
function X.pages.hub()
    pageTop(T("Tìm chức năng","Find a tool"))
    field("search",T("Tìm tính năng…","Search tools"),T("Tìm","Find"),function(q) X.q.search=q P.fill() end)
    P.choices({T("Vòng nhanh","Wheel"),T("Khôi phục ngay","Reset now")},0,function(i) if i==1 then X.wheel() else X.emergency() end end)
    local q=norm(X.q.search or "")
    for _,r in ipairs(routes) do
        if norm(r[1].." "..r[2]):find(q,1,true) then
            P.setting(T(r[1],r[2]),"›",function()
                if type(r[3])=="number" then P.tab(r[3]) else X.open(r[3]) end
            end)
        end
    end
end
function X.pages.notes()
    pageTop("Bu Skin Blox 5.2","hub")
    P.line(T("Tải trước tối đa 2 mẫu đang thấy trong Shop hoặc Bộ sưu tập. Siêu nhẹ bỏ qua bước này.",
        "Previews up to two visible Shop or Saved looks ahead. Ultra lite turns off preloading."))
    P.line(T("Tải nhanh dùng mẫu đã có trên máy. Nếu trang phục khác hình mong muốn, tắt Tải nhanh mẫu máy chủ trong Tiện ích rồi chọn lại.",
        "Fast preview uses local geometry. If a look seems off, turn off Fast server preview in Tools, then select it again."))
    P.line(T("Mới • Động tác, cánh, pet, Skin Code, phối đồ theo giá và Studio Pro.","New • Motions, wings, pets, Skin Code, outfit builder, Studio Pro."))
    P.line(T("Nhấn Áp dụng để mặc. F8 hoặc Gốc để gỡ ngay. Không tự đổi skin.","Apply to wear. F8 or Reset to restore. No automatic outfit cycling."))
    P.line(T("Giữ nút nổi để mở 5 ô. Alt + 1–5 gọi ô. Tất cả chỉ trên máy bạn.","Hold the bubble or Alt + 1–5 for slots. All changes are local."))
    P.line(T("Bộ đã lưu từ V3 được đọc lần đầu. Thư viện riêng lưu cục bộ khi có thể.","Imports V3 favorites on first run. Saves locally if available."))
end
function X.pages.design()
    pageTop(T("Giao diện","Appearance"))
    field("paper",T("ID ảnh nền, để trống để xóa","Wallpaper ID or empty to clear"),T("Đặt","Set"),function(q)
        if q~="" and not validId(tonumber(q)) then message("Nhập ID bằng số.","Numeric asset ID required.",true) return end
        cfg.paper=q stylePanel() save()
    end)
    P.choices({"Silver","Mint","Lilac","Rose","Glass","Cyber","Galaxy","AMOLED"},cfg.theme,function(i)
        cfg.theme=i cfg.glass=i==5 and 0.22 or 0.035 save() P.palette() P.static() P.fill(true)
    end,4)
    P.choices({"Gotham","Source","Ubuntu","Code"},cfg.font,function(i) cfg.font=i save() P.fill(true) X.fonts() end,4)
    for i,key in ipairs({"glass","dim","blur"}) do
        local v=cfg[key]
        P.stepper(({T("Độ trong","Transparency"),T("Độ tối nền","Dim wallpaper"),T("Làm mềm ảnh","Soft focus")})[i],math.floor(v*100+0.5).."%",function(n)
            cfg[key]=clamp(v+n*0.05,0,key=="glass" and 0.5 or 1) stylePanel() save() P.fill(true)
        end)
    end
    toggleOption(T("Hạt chuyển động","Particles"),"particles",stylePanel)
    toggleOption(T("Nút RGB","RGB button"),"rgb",stylePanel)
    toggleOption(T("Thu nhỏ nút nổi","Auto shrink"),"compact",function() X.compact(false) end)
    toggleOption(T("Màn hình chào","Intro"),"intro")
    toggleOption(T("Âm thanh nhấn","Tap sound"),"beep")
end
function X.pages.perf()
    pageTop(T("Tiện ích","Tools"))
    toggleOption(T("Giữ skin khi đổi hình","Skin lock"),"lock")
    toggleOption(T("FPS, ping, thời gian","FPS, ping, time"),"metrics")
    toggleOption(T("Tên bộ đang mặc","Worn widget"),"widget")
    toggleOption(T("Dùng một tay","One hand"),"one",P.layout)
    toggleOption(T("Giữ để chọn nhanh","Hold to select"),"quick")
    toggleOption(T("Lắc để đổi ô nhanh","Shake for next slot"),"shake")
    toggleOption(T("Tải trước mẫu 3D","Preload 3D try-ons"),"ahead",function()
        Fast.stopAhead() Fast.prune()
    end)
    toggleOption(T("Thử đồ nhanh","Quick try-on"),"quickTry",function()
        Fast.clear() S.modelKey=nil
    end)
    toggleOption(T("Tải nhanh mẫu máy chủ","Fast server preview"),"fastRig",function()
        Fast.clear()
        S.modelKey=nil
    end)
    toggleOption(T("Chế độ siêu nhẹ","Ultra lite"),"ultra",function(v)
        if v then cfg.lite=true end Fast.stopAhead() Fast.prune() stylePanel() X.refreshPreview()
    end)
    P.stepper(T("Bộ nhớ đệm (món)","Item cache"),tostring(cfg.cache),function(n)
        cfg.cache=clamp(cfg.cache+n*30,30,400) X.prune() save() P.fill(true)
    end)
    P.choices({T("Dọn bộ đệm","Clear cache"),T("Khôi phục F8","Reset F8")},0,function(i)
        if i==1 then
            Fast.clear()
            S.modelKey=nil
            S.prices={} S.names={} X.buffers={} S.items={} S.pages=nil S.shopStarted=false
            X.animList={} X.animPages=nil X.ranked={} X.week={} X.public={} P.pricing()
            message("Đã dọn bộ đệm.","Cache cleared.")
        else X.emergency() end
    end)
    P.line(T("Lắc cần cảm biến và ô đã gán. Khóa skin chỉ dùng với cùng loại R6/R15.",
        "Shake needs sensors and assigned slots. Lock works on matching rigs."))
end
function X.prune()
    Fast.prune()
    for _,cache in ipairs({S.prices,S.names,X.buffers}) do
        local keep={} local n=0
        for _,v in ipairs(P.inventory(S.d)) do keep[v.id]=true end
        for id in pairs(cache) do
            n=n+1
            if n>cfg.cache and not keep[id] then cache[id]=nil end
        end
    end
    for _,list in ipairs({S.items,X.animList}) do
        while #list>cfg.cache do
            local old=table.remove(list,1)
            if list==S.items and S.itemSet then S.itemSet[old.id]=nil end
        end
    end
end
function X.hud(dt)
    X.tick=X.tick+dt X.frame=X.frame+1
    if X.tick>=0.7 then
        local fps=math.floor(X.frame/X.tick+0.5)
        X.tick=0 X.frame=0
        local hidden=not S.open and not S.photo
        U.stats.Visible=cfg.metrics and hidden
        U.worn.Visible=cfg.widget and hidden and S.applied~=nil
        if U.worn.Visible then U.worn.Text=cfg.hideNames and "BU • ON" or "BU • "..S.applied.name end
        if U.stats.Visible then
            local ping="—"
            pcall(function() ping=tostring(math.floor(me:GetNetworkPing()*1000+0.5)) end)
            local sec=math.floor(os.clock()-X.started)
            U.stats.Text=string.format("%d FPS   ·   %s ms   ·   %02d:%02d:%02d",fps,ping,math.floor(sec/3600),math.floor(sec/60)%60,sec%60)
        end
        if hidden and cfg.compact and not S.fd and not X.small and os.clock()-X.openedAt>6 then X.compact(true) end
        if cfg.lock and S.applied and not worn and not S.busy and humanoid() and humanoid().Health>0 and not X.respawning
            and os.clock()>(X.lockAt or 0) and not S.photo then
            X.lockAt=os.clock()+4
            X.recover()
        end
        if os.clock()>(X.pruned or 0) then X.pruned=os.clock()+12 X.prune() end
    end
end
function X.recover()
    local current=S.applied
    if not current then return end
    local char=me.Character
    task.spawn(function()
        local d,m
        pcall(function()
            d=P.unpack(current.snap)
            m=render({desc=d,rig=humanoid().RigType.Name})
            if alive and current==S.applied and char==me.Character and not worn then
                wear(m,d,true,current.snap.bu)
            end
        end)
        if d then d:Destroy() end if m then m:Destroy() end
    end)
end
function X.step(dt)
    if not alive then return end
    dt=dt or 1/60
    X.hud(dt)
    X.dt=X.dt+dt
    if X.dt<(cfg.ultra and 1/18 or cfg.lite and 1/30 or 1/90)-0.0001 then return end
    dt=X.dt X.dt=0
    if X.show then X.tickShow(X.show,dt) return end
    if U.float.Visible and cfg.rgb and not cfg.ultra then U.ring.Color=Color3.fromHSV(os.clock()*0.15%1,0.7,1) end
    if S.open and S.photo~="game" then
        if X.previewActor then X.updateActor(X.previewActor,dt) end
        if cfg.spin and not S.drag then S.angle=S.angle+dt*0.59 P.orbit() end
        if not S.photo and cfg.particles and not cfg.ultra then
            local t=os.clock()
            for i,v in ipairs(U.stars) do v.Position=UDim2.fromScale((i*0.618+0.03*sin(t+i))%1,1-(t*0.045+i*0.217)%1) end
        end
    end
end
function X.start()
    X.top()
    listen(Run.RenderStepped,function(dt)
        local ok,e=pcall(X.step,dt)
        if not ok and not X.warned then warn("[Bu UI]",e) X.warned=true end
    end)
    listen(Input.InputBegan,function(io,processed)
        if processed or Input:GetFocusedTextBox() then return end
        if io.KeyCode==Enum.KeyCode.F8 then X.emergency() return end
        if not S.photo and (Input:IsKeyDown(Enum.KeyCode.LeftAlt) or Input:IsKeyDown(Enum.KeyCode.RightAlt)) then
            local i=table.find({Enum.KeyCode.One,Enum.KeyCode.Two,Enum.KeyCode.Three,Enum.KeyCode.Four,Enum.KeyCode.Five},io.KeyCode)
            if i then openFavorite(lookup(X.db.slots["s"..i]),true) end
        end
    end)
    pcall(function()
        if Input.AccelerometerEnabled then
            listen(Input.DeviceAccelerationChanged,function(io)
                if not cfg.shake or S.photo or S.busy or S.open then return end
                if io.Position.Magnitude>2.5 and os.clock()>(X.shakeAt or 0) then
                    X.shakeAt=os.clock()+2
                    for _=1,5 do
                        X.shakeIndex=(X.shakeIndex or 0)%5+1
                        local f=lookup(X.db.slots["s"..X.shakeIndex])
                        if f then openFavorite(f,true) break end
                    end
                end
            end)
        end
    end)
end

X.decoded=setmetatable({},{__mode="k"})
X.sanitize=scrubFX X.copyText=copyText X.style=stylePanel X.fitAspect=fitAspect
X.click=sound X.font=textFont
function X.countWear(id)
    local f=lookup(id)
    if f then f.count=(f.count or 0)+1 save() end
end
shutdown.Event:Connect(function() cleanup() gui:Destroy() end)
gui.Destroying:Connect(cleanup)
X.start()
P.palette()
P.layout()
P.tab(1)
if me.Character then onSpawn(me.Character) end

X.fonts()
X.intro()

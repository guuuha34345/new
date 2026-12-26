
local cloneref=cloneref or function (o)return o end local function Svc(n)return cloneref(game:GetService(n))end local Players=Svc("Players")local RunService=Svc("RunService")
local UIS=Svc("UserInputService")local TweenService=Svc("TweenService")local HttpService=Svc("HttpService")local CoreGui=Svc("CoreGui")local Stats=Svc("Stats")
local GuiService=Svc("GuiService")local Market=Svc("MarketplaceService")local Teleport=Svc("TeleportService")local TextService=Svc("TextService")local LocalPlayer=Players.LocalPlayer
local function PickFont(...)
		for _,n in ipairs({...})do
				local ok,f=pcall(function ()return Enum.Font[n]end)if ok and f then return f end
		end return Enum.Font.Gotham
end
local EXTERNAL_LOGO="rbxthumb://type=Asset&id=132857511218951&w=420&h=420"
local Lib={__IsAether=true,ExternalLogo=EXTERNAL_LOGO,Version="4.0.0",Name="External",ConfigFolder="External",Flags={},Options={},Toggles={},Registry={},Connections={},Keybinds={},Panels={},Rainbows={},
Unloaded=false,Visible=true,Popup=nil,Scale=1,NotifyEnabled=true,UserScaled=false,ESPOptions={},ESPHooks={},PreviewTarget=nil,ImgAssets={},PreviewCache={},BlockList={},
LinkPreviews=true,ShowImages=true,ShareServer=true,Touch=UIS.TouchEnabled and not UIS.KeyboardEnabled,ToggleKey=Enum.KeyCode.RightShift,Font=PickFont("BuilderSansMedium",
"GothamMedium"),FontBold=PickFont("BuilderSansBold","GothamBold"),FontFace=nil,FontBoldFace=nil,IconSources={"https://raw.githubusercontent.com/Footagesus/Icons/main/Main.lua",
"https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua",},CustomIcons={external=EXTERNAL_LOGO,logo=EXTERNAL_LOGO},DefaultChatUrl="https://aether-chat.j6n7.workers.dev",PtrShift=Vector2.zero,StartTime=os.clock(),}
Lib.Theme={Bg=Color3.fromRGB(10,11,15),Surface=Color3.fromRGB(15,16,22),Card=Color3.fromRGB(18,19,26),Field=Color3.fromRGB(24,26,36),
FieldHover=Color3.fromRGB(32,35,48),Stroke=Color3.fromRGB(38,41,56),Accent=Color3.fromRGB(139,92,246),OnAccent=Color3.fromRGB(255,255,255),Text=Color3.fromRGB(244,
245,252),SubText=Color3.fromRGB(142,147,168),Dim=Color3.fromRGB(96,101,120),Good=Color3.fromRGB(52,211,153),Bad=Color3.fromRGB(239,68,68),
Warn=Color3.fromRGB(245,158,11),}
Lib.Themes={Dark={Bg=Color3.fromRGB(10,11,15),Surface=Color3.fromRGB(15,16,22),Card=Color3.fromRGB(18,19,26),Field=Color3.fromRGB(24,26,36),
FieldHover=Color3.fromRGB(32,35,48),Stroke=Color3.fromRGB(38,41,56),Text=Color3.fromRGB(244,245,252),SubText=Color3.fromRGB(142,147,168),Dim=Color3.fromRGB(96,
101,120)},Midnight={Bg=Color3.fromRGB(9,11,20),Surface=Color3.fromRGB(13,16,28),Card=Color3.fromRGB(16,20,34),Field=Color3.fromRGB(24,29,48),
FieldHover=Color3.fromRGB(32,38,62),Stroke=Color3.fromRGB(36,43,68),Text=Color3.fromRGB(224,230,245),SubText=Color3.fromRGB(135,146,175),Dim=Color3.fromRGB(86,
96,125)},Graphite={Bg=Color3.fromRGB(24,24,26),Surface=Color3.fromRGB(30,30,33),Card=Color3.fromRGB(35,35,38),Field=Color3.fromRGB(45,45,49),
FieldHover=Color3.fromRGB(56,56,61),Stroke=Color3.fromRGB(62,62,68),Text=Color3.fromRGB(235,235,238),SubText=Color3.fromRGB(160,160,168),Dim=Color3.fromRGB(110,
110,118)},Mocha={Bg=Color3.fromRGB(19,15,14),Surface=Color3.fromRGB(25,20,18),Card=Color3.fromRGB(30,24,22),Field=Color3.fromRGB(41,33,30),
FieldHover=Color3.fromRGB(53,43,39),Stroke=Color3.fromRGB(60,49,45),Text=Color3.fromRGB(240,230,224),SubText=Color3.fromRGB(165,148,139),Dim=Color3.fromRGB(115,
99,91)},Forest={Bg=Color3.fromRGB(12,17,14),Surface=Color3.fromRGB(16,22,18),Card=Color3.fromRGB(19,27,22),Field=Color3.fromRGB(27,38,31),
FieldHover=Color3.fromRGB(35,49,40),Stroke=Color3.fromRGB(40,56,46),Text=Color3.fromRGB(222,236,227),SubText=Color3.fromRGB(135,160,144),Dim=Color3.fromRGB(88,
109,96)},Light={Bg=Color3.fromRGB(244,245,248),Surface=Color3.fromRGB(236,238,243),Card=Color3.fromRGB(255,255,255),Field=Color3.fromRGB(230,233,240),
FieldHover=Color3.fromRGB(218,222,232),Stroke=Color3.fromRGB(206,211,223),Text=Color3.fromRGB(28,31,40),SubText=Color3.fromRGB(88,94,110),Dim=Color3.fromRGB(140,
146,162)},}
local function Merge(d,g)
		local o={}for k,v in pairs(d)do o[k]=v end for k,v in pairs(g or {})do o[k]=v end return o
end local function Round(n,d)local m=10^(d or 0)return math.floor(n*m+0.5)/m end local function Clamp(n,a,b)return math.max(a,math.min(b,n))end local function Lerp(a,b,t)return a+(b-a)*t end
local function Map(n,a,b,c,d)if b==a then return c end return c+(n-a)*(d-c)/(b-a)end local function Trim(s)return (tostring(s):gsub("^%s+",""):gsub("%s+$",""))end
local function IndexOf(t,v)for i,x in ipairs(t)do if x==v then return i end end end local function H(n)return Lib.Touch and math.floor(n*1.1+0.5)or n end
local function ToHex(c)return string.format("%02X%02X%02X",math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5))end local function FromHex(hex)
		hex=tostring(hex):gsub("#","")if #hex==3 then hex=hex:sub(1,1):rep(2)..hex:sub(2,2):rep(2)..hex:sub(3,3):rep(2)end if #hex~=6 then return nil end
		local r,g,b=tonumber(hex:sub(1,2),16),tonumber(hex:sub(3,4),16),tonumber(hex:sub(5,6),16)if not (r and g and b)then return nil end return Color3.fromRGB(r,g,b)
end local function Clock(sec)
		sec=math.max(0,math.floor(sec))local h,m,s=math.floor(sec/3600),math.floor(sec%3600/60),sec%60 if h>0 then return string.format("%dh %02dm %02ds",h,m,s)end
		return string.format("%dm %02ds",m,s)
end local function Measure(text,size,font,maxW)
		local ok,v=pcall(function ()return TextService:GetTextSize(text,size,font,Vector2.new(maxW,10000))end)if ok and v then return v end return Vector2.new(maxW,size+2)
end local function CloneChar(char)
		local saved={}for _,d in ipairs(char:GetDescendants())do
				if not d.Archivable then
						table.insert(saved,d)pcall(function ()d.Archivable=true end)
				end
		end local was=char.Archivable pcall(function ()char.Archivable=true end)local ok,clone=pcall(function ()return char:Clone()end)pcall(function ()char.Archivable=was end)
		for _,d in ipairs(saved)do pcall(function ()d.Archivable=false end)end if ok and clone then return clone end
end Lib.Util={Merge=Merge,Round=Round,Clamp=Clamp,Lerp=Lerp,Map=Map,Trim=Trim,ToHex=ToHex,FromHex=FromHex,Clock=Clock}local function Safe(fn,...)
		if type(fn)~="function"then return end local ok,err=pcall(fn,...)if not ok then warn("[External] "..tostring(err))end return ok
-- SECTION 2 - CORE UI FACTORIES, ICONS, POPUPS, TOOLTIPS, INPUT
end local STAGE={}local Signal={}Signal.__index=Signal function Signal.new()return setmetatable({_h={}},Signal)end function Signal:Connect(fn)
		local h={fn=fn,alive=true}table.insert(self._h,h)return {Disconnect=function ()h.alive=false end}
end function Signal:Fire(...)
		for i=#self._h,1,-1 do if not self._h[i].alive then table.remove(self._h,i)end end for _,h in ipairs(self._h)do if h.alive then Safe(h.fn,...)end end
end function Lib:Connect(signal,fn)
		local c=signal:Connect(fn)table.insert(self.Connections,c)return c
end function Lib:Themed(inst,prop,key)
		table.insert(self.Registry,{inst,prop,key})inst[prop]=self.Theme[key]
end STAGE.Lib_SetThemeColor_1=function (self,key,color)
		self.Theme[key]=color for i=#self.Registry,1,-1 do
				local r=self.Registry[i]if r[1].Parent==nil then
						table.remove(self.Registry,i)
				elseif r[3]==key then
						pcall(function ()r[1][r[2]]=color end)
				end
		end
end Lib.SetThemeColor=STAGE.Lib_SetThemeColor_1 function Lib:SetAccent(color)
		local lum=0.299*color.R+0.587*color.G+0.114*color.B self:SetThemeColor("OnAccent",lum>0.55 and Color3.fromRGB(10,12,16)or Color3.new(1,1,1))self:SetThemeColor("Accent",color)
		local w=self.MainWindow if w and w._RestyleDock then w:_RestyleDock()end
end Lib.Glass,Lib.GlassT={},0 function Lib:_Glass(inst,mult)
		table.insert(self.Glass,{inst,mult or 1})inst.BackgroundTransparency=Clamp(self.GlassT*(mult or 1),0,1)
end function Lib:SetGlass(t)
		self.GlassT=Clamp(tonumber(t)or 0,0,0.8)for i=#self.Glass,1,-1 do
				local g=self.Glass[i]if g[1].Parent==nil then table.remove(self.Glass,i)else g[1].BackgroundTransparency=Clamp(self.GlassT*g[2],0,1)end
		end
end function Lib:SetTheme(name)
		local t=self.Themes[name]if not t then return false end for k,v in pairs(t)do self:SetThemeColor(k,v)end return true
end 
do
    local function isValidTtf(bytes)
        if type(bytes)~="string"or #bytes<128 then return false end
        local b1,b2,b3,b4=bytes:byte(1,4)
        return (b1==0 and b2==1 and b3==0 and b4==0) or bytes:sub(1,4)=="OTTO"
    end
    local function applyToGui()
        if not Lib.FontFace then return end
        for _,root in ipairs({Lib.Gui,Lib.Overlay})do
            if root then
                for _,d in ipairs(root:GetDescendants())do
                    if d:IsA("TextLabel")or d:IsA("TextButton")or d:IsA("TextBox")then
                        if d.Font==Lib.FontBold and Lib.FontBoldFace then
                            d.FontFace=Lib.FontBoldFace
                        elseif d.Font==Lib.Font then
                            d.FontFace=Lib.FontFace
                        end
                    end
                end
            end
        end
    end
    Lib._ApplyInterFont=applyToGui
    local function initInter()
        if type(getcustomasset)~="function"or type(writefile)~="function"or type(isfile)~="function"then return end
        local dir=(Lib.ConfigFolder or "External").."/assets"
        pcall(function()
            if type(isfolder)=="function"and type(makefolder)=="function"then
                if not isfolder(Lib.ConfigFolder or "External")then makefolder(Lib.ConfigFolder or "External")end
                if not isfolder(dir)then makefolder(dir)end
            end
        end)
        local sbPath=dir.."/Inter-SemiBold.ttf"
        local bdPath=dir.."/Inter-Bold.ttf"
        local jsonPath=dir.."/InterSemiBold.font"
        local sbUrl="https://fonts.gstatic.com/s/inter/v21/UcCO3FwrK3iLTeHuS_nVMrMxCp50SjIw2boKoduKmMEVuGKYMZg.ttf"
        local bdUrl="https://fonts.gstatic.com/s/inter/v21/UcCO3FwrK3iLTeHuS_nVMrMxCp50SjIw2boKoduKmMEVuFuYMZg.ttf"
        local function ensureTtf(path,url)
            local okRead,existing=pcall(function()return isfile(path)and readfile(path)or nil end)
            if okRead and isValidTtf(existing)then return true end
            local okGet,body=pcall(function()return game:HttpGet(url)end)
            if okGet and isValidTtf(body)then
                pcall(writefile,path,body)
                return true
            end
            return false
        end
        if not ensureTtf(sbPath,sbUrl)then return end
        local hasBold=ensureTtf(bdPath,bdUrl)
        local okSb,sbAsset=pcall(getcustomasset,sbPath)
        if not okSb or type(sbAsset)~="string"or sbAsset==""then return end
        local bdAsset=sbAsset
        if hasBold then
            local okBd,a=pcall(getcustomasset,bdPath)
            if okBd and type(a)=="string"and a~=""then bdAsset=a end
        end
        local desc=HttpService:JSONEncode({
            name="InterSemiBold",
            faces={
                {name="SemiBold",weight=600,style="normal",assetId=sbAsset},
                {name="Bold",weight=700,style="normal",assetId=bdAsset},
            }
        })
        pcall(writefile,jsonPath,desc)
        local okJson,jsonAsset=pcall(getcustomasset,jsonPath)
        if not okJson or type(jsonAsset)~="string"or jsonAsset==""then return end
        local okFace,faceSb=pcall(Font.new,jsonAsset,Enum.FontWeight.SemiBold,Enum.FontStyle.Normal)
        local okFaceBd,faceBd=pcall(Font.new,jsonAsset,Enum.FontWeight.Bold,Enum.FontStyle.Normal)
        if okFace and faceSb then
            Lib._InterFace=faceSb
            Lib._InterBoldFace=(okFaceBd and faceBd)or faceSb
            if not Lib._CustomUIFontActive then
                Lib.FontFace=Lib._InterFace
                Lib.FontBoldFace=Lib._InterBoldFace
                applyToGui()
            end
        end
    end
    if not pcall(function()
        local dir=(Lib.ConfigFolder or "External").."/assets"
        if type(isfile)=="function"and isfile(dir.."/Inter-SemiBold.ttf")and isfile(dir.."/InterSemiBold.font")then
            initInter()
        else
            task.spawn(initInter)
        end
    end)then
        task.spawn(initInter)
    end
end

local TextClasses={TextLabel=true,TextButton=true,TextBox=true}
local BorderClasses={Frame=true,ScrollingFrame=true,TextButton=true,TextLabel=true,TextBox=true,ImageLabel=true,ImageButton=true,ViewportFrame=true}local function New(class,props,children)
		local inst=Instance.new(class)props=props or {}local theme,parent=props.Theme,props.Parent if BorderClasses[class]then inst.BorderSizePixel=0 end if TextClasses[class]then
				inst.BackgroundTransparency=1 inst.Font=Lib.Font inst.TextSize=13 if class=="TextButton"then inst.AutoButtonColor=false end if class=="TextBox"then inst.ClearTextOnFocus=false end
				if props.TextColor3==nil and not (theme and theme.TextColor3)then
						theme=theme or {}theme.TextColor3="Text"
				end
		end if class=="ImageLabel"or class=="ImageButton"then inst.BackgroundTransparency=1 end if class=="ScrollingFrame"then
				inst.BackgroundTransparency=1 inst.ScrollBarImageColor3=Lib.Theme.Stroke inst.ScrollBarThickness=3 inst.CanvasSize=UDim2.new()inst.ScrollingDirection=Enum.ScrollingDirection.Y
				inst.BottomImage="rbxasset://textures/ui/Scroll/scroll-middle.png"inst.TopImage="rbxasset://textures/ui/Scroll/scroll-middle.png"
				inst.MidImage="rbxasset://textures/ui/Scroll/scroll-middle.png"
		end for k,v in pairs(props)do if k~="Theme"and k~="Parent"then inst[k]=v end end
		if TextClasses[class]and props.FontFace==nil then
				if props.Font==nil and Lib.FontFace then inst.FontFace=Lib.FontFace
				elseif props.Font==Lib.FontBold and Lib.FontBoldFace then inst.FontFace=Lib.FontBoldFace
				elseif props.Font==Lib.Font and Lib.FontFace then inst.FontFace=Lib.FontFace end
		end
		if theme then for prop,key in pairs(theme)do Lib:Themed(inst,prop,key)end end
		for _,child in ipairs(children or {})do child.Parent=inst end if parent then inst.Parent=parent end return inst
end local function Corner(p,r)return New("UICorner",{CornerRadius=UDim.new(0,r or 5),Parent=p})end local function Stroke(p,key,th,tr)
		return New("UIStroke",{Thickness=th or 1,Transparency=tr or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Theme={Color=key or "Stroke"},Parent=p})
end local function Pad(p,l,t,r,b)
		return New("UIPadding",{PaddingLeft=UDim.new(0,l or 0),PaddingTop=UDim.new(0,t or l or 0),PaddingRight=UDim.new(0,r or l or 0),PaddingBottom=UDim.new(0,b or t or l or 0),Parent=p})
end local function List(p,pad,dir,ha,va)
		return New("UIListLayout",{Padding=UDim.new(0,pad or 0),FillDirection=dir or Enum.FillDirection.Vertical,HorizontalAlignment=ha or Enum.HorizontalAlignment.Left,
		VerticalAlignment=va or Enum.VerticalAlignment.Top,SortOrder=Enum.SortOrder.LayoutOrder,Parent=p})
end local function Tween(inst,props,d,style,dir)
	if typeof(inst)=="Instance"and type(props)=="table"then
		if props.BackgroundTransparency~=nil and (inst:GetAttribute("p75bar")or inst:GetAttribute("p70flat"))then
			local rest,n={},0 for k,v in pairs(props)do
				if k~="BackgroundTransparency"then rest[k]=v n=n+1 end
			end if n==0 then
				return {Completed=Signal.new(),Cancel=function ()end,Play=function ()end,Pause=function ()end}
			end props=rest
		end if props.Position~=nil then
			local n=inst.Name if n:sub(1,5)=="Page_"or n:sub(1,4)=="Sub_"then
				inst.Position=props.Position return {Completed=Signal.new(),Cancel=function ()end,Play=function ()end,Pause=function ()end}
			end
		end
	end local t=TweenService:Create(inst,TweenInfo.new(d or 0.14,style or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out),props)t:Play()return t
end local function Sink(f)f.Active=true return f end Lib.New,Lib.Corner,Lib.Stroke,Lib.Pad,Lib.List,Lib.Tween,Lib.Sink=New,Corner,Stroke,Pad,List,Tween,Sink
local X,Y=Enum.AutomaticSize.X,Enum.AutomaticSize.Y local LEFT,CENTER,RIGHT=Enum.TextXAlignment.Left,Enum.TextXAlignment.Center,Enum.TextXAlignment.Right local WHITE=Color3.new(1,1,1)
local function Wrap(label,container,extra,minH)
		label.TextWrapped=true label.AutomaticSize=Enum.AutomaticSize.None minH=minH or 14 local function Fit()
				if not label.Parent then return end local h=math.max(math.ceil(label.TextBounds.Y),minH)local sx=label.Size.X
				if label.Size.Y.Offset~=h then label.Size=UDim2.new(sx.Scale,sx.Offset,0,h)end if container and container.Parent then
						local cs=container.Size container.Size=UDim2.new(cs.X.Scale,cs.X.Offset,0,h+(extra or 0))
				end
		end label:GetPropertyChangedSignal("TextBounds"):Connect(Fit)label:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)Fit()task.defer(Fit)
end function Lib.KnobOn()
		local c=Lib.Theme.Accent return (0.299*c.R+0.587*c.G+0.114*c.B)>0.6 and Lib.Theme.OnAccent or WHITE
end local function Fetch(url)
		local ok,body=pcall(function ()return game:HttpGet(url)end)if ok and type(body)=="string"and #body>0 then return body end
		local req=(syn and syn.request)or request or http_request or (http and http.request)or (fluxus and fluxus.request)if req then
				local ok2,res=pcall(req,{Url=url,Method="GET"})if ok2 and type(res)=="table"and res.StatusCode==200 and type(res.Body)=="string"then return res.Body end
		end
end local IconMod,IconInit,IconCache=nil,false,{}local function Probe(mod)
		local ok,r=pcall(function ()local fn=mod.Icon or mod.GetIcon or mod.icon return fn("x")end)return ok and r~=nil
end local function InitIcons()
		if IconInit then return end IconInit=true for _,src in ipairs(Lib.IconSources)do
				local body=Fetch(src)local fn=body and loadstring(body)if fn then
						local ok,mod=pcall(fn)if ok and type(mod)=="table"then
								if mod.SetIconsType then pcall(mod.SetIconsType,"lucide")end if Probe(mod)then IconMod=mod break end
						end
				end
		end
end local function ToAsset(i)if type(i)=="number"then return "rbxassetid://"..i end return tostring(i)end local function ResolveIcon(name)
		name=tostring(name)if IconCache[name]~=nil then return IconCache[name]or nil end local res=false if Lib.CustomIcons[name]then
				res={Image=Lib.CustomIcons[name]}
		elseif name:find("rbxasset")or name:find("rbxthumb://")then
				res={Image=name}
		elseif IconMod then
				local ok,r=pcall(function ()local fn=IconMod.Icon or IconMod.GetIcon or IconMod.icon return fn(name)end)if ok and r then
						if type(r)=="string"then
								res={Image=r}
						elseif type(r)=="table"then
								local img=r[1]or r.Image or r.Id or r.id local rect=type(r[2])=="table"and r[2]or r local pos=rect.ImageRectPosition or rect.ImageRectOffset or rect.Position
								local sz=rect.ImageRectSize or rect.Size if img then res={Image=img,Pos=pos,Size=sz}end
						end
				end
		end IconCache[name]=res return res or nil
end local function IsBrandLogo(name)local s=tostring(name or "")return s=="external"or s=="logo"or s:find("132857511218951",1,true)~=nil end
STAGE.Lib_Icon_1=function (name,size,key,props,fallback)
		local isBrand=IsBrandLogo(name)
		local baseProps=isBrand and {Size=UDim2.fromOffset(size,size),ImageColor3=Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit}or {Size=UDim2.fromOffset(size,size),Theme={ImageColor3=key or "SubText"}}
		local img=New("ImageLabel",Merge(baseProps,props))if isBrand then img:SetAttribute("FullColorLogo",true)Corner(img,math.max(4,math.floor(size*0.24+0.5)))end local r=ResolveIcon(name)if r then
				img.Image=ToAsset(r.Image)if r.Pos then img.ImageRectOffset=r.Pos end if r.Size then img.ImageRectSize=r.Size end
		else
				New("TextLabel",{Text=fallback or "•",Font=Lib.FontBold,TextSize=math.max(size-2,8),Size=UDim2.fromScale(1,1),Theme={TextColor3=key or "SubText"},Parent=img})
		end return img
end Lib.Icon=STAGE.Lib_Icon_1 local function Tint(img,color,d)
		if img and img:GetAttribute("FullColorLogo")then return end
		Tween(img,{ImageColor3=color},d or 0.14)local t=img:FindFirstChildOfClass("TextLabel")if t then Tween(t,{TextColor3=color},d or 0.14)end
end local function IconButton(parent,icon,fallback,size,tip,hover,restT)
		restT=restT or 1 local b=New("TextButton",{Text="",Size=UDim2.fromOffset(size,size),ZIndex=3,Parent=parent})
		local fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=restT,Theme={BackgroundColor3=hover=="Bad"and "Bad"or "Field"},Parent=b})Corner(fill,6)
		if restT<1 then Stroke(fill,"Stroke",1,0.4)end local img=Lib.Icon(icon,14,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=4,Parent=b},fallback)
		local api={Button=b,Icon=img,Rest="SubText",Fill=fill}
		b.MouseEnter:Connect(function ()if restT<1 then Tween(fill,{BackgroundColor3=Lib.Theme.FieldHover},0.08)else Tween(fill,{BackgroundTransparency=hover=="Bad"and 0.8 or 0.35},
		0.08)end Tint(img,Lib.Theme[hover or "Text"],0.1)end)
		b.MouseLeave:Connect(function ()if restT<1 then Tween(fill,{BackgroundColor3=Lib.Theme.Field},0.1)else Tween(fill,{BackgroundTransparency=1},0.1)end Tint(img,Lib.Theme[api.Rest],0.1)end)
		if tip then Lib:AddTooltip(b,tip)end return api
end local function GetGuiParent()
		local ok,parent=pcall(function ()if gethui then return gethui()end end)if ok and parent then return parent end ok,parent=pcall(function ()return CoreGui end)if ok and parent then
				local test=Instance.new("Folder")local okp=pcall(function ()test.Parent=parent end)test:Destroy()if okp then return parent end
		end return LocalPlayer:WaitForChild("PlayerGui")
end local function MakeGui(order)
		local c={}for i=1,12 do c[i]=string.char(math.random(97,122))end local gui=Instance.new("ScreenGui")gui.Name,gui.ResetOnSpawn,gui.IgnoreGuiInset=table.concat(c),false,true
		gui.ZIndexBehavior,gui.DisplayOrder=Enum.ZIndexBehavior.Sibling,order if syn and syn.protect_gui then pcall(syn.protect_gui,gui)end gui.Parent=GetGuiParent()return gui
end Lib.Gui,Lib.Overlay=MakeGui(900),MakeGui(960)if getgenv then
		local env=getgenv()if type(env.__AetherUI)=="table"and env.__AetherUI.Unload and env.__AetherUI~=Lib then pcall(function ()env.__AetherUI:Unload()end)end env.__AetherUI=Lib
end local function GetViewport()
		local s=Lib.Gui.AbsoluteSize if s.X>0 and s.Y>0 then return s end local cam=workspace.CurrentCamera return cam and cam.ViewportSize or Vector2.new(1280,720)
end local function IsPress(i)return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function IsMove(i)return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end local function Pointer(input)
		if input and input.UserInputType==Enum.UserInputType.Touch then
				return Vector2.new(input.Position.X,input.Position.Y+(Lib.TouchDY or GuiService:GetGuiInset().Y))
		end return UIS:GetMouseLocation()+Lib.PtrShift
end local function IsOver(frame,pos)
		if not frame or not frame.Parent then return false end local m=pos or Pointer()local p,s=frame.AbsolutePosition,frame.AbsoluteSize
		return m.X>=p.X and m.X<=p.X+s.X and m.Y>=p.Y and m.Y<=p.Y+s.Y
end local function Press(btn,fn)
		local last=0 local function Go()
				if os.clock()-last<0.25 then return end last=os.clock()fn()
		end btn.InputBegan:Connect(function (i)if i.UserInputType==Enum.UserInputType.MouseButton1 then Go()end end)btn.Activated:Connect(Go)
end local function LockScroll(inst,locked)
		local sf=inst:FindFirstAncestorWhichIsA("ScrollingFrame")if sf then sf.ScrollingEnabled=not locked end local w=Lib.MainWindow
		if w then for _,t in ipairs(w.Tabs)do t.Scroll.ScrollingEnabled=not locked end end
end Lib.IsOver,Lib.IsPress,Lib.IsMove,Lib.Pointer,Lib.GetViewport,Lib.Press=IsOver,IsPress,IsMove,Pointer,GetViewport,Press if not Lib.Touch then
		local insetY=GuiService:GetGuiInset().Y local cands,seen={},{}for _,y in ipairs({0,insetY,-insetY,36,-36,58,-58})do
				if not seen[y]then seen[y]=true table.insert(cands,y)end
		end local pg=MakeGui(995)Lib.ProbeGui=pg local votes,probes,total,frames,done={},{},0,0,false for i=1,#cands do
				votes[i]=0 local p=Instance.new("Frame")p.AnchorPoint,p.Size=Vector2.new(0.5,0.5),UDim2.fromOffset(12,12)p.BackgroundTransparency,p.BorderSizePixel=1,0 p.Parent=pg
				p.MouseMoved:Connect(function ()votes[i]=votes[i]+1 total=total+1 end)probes[i]=p
		end
		Lib:Connect(RunService.RenderStepped,function ()if done then return end frames=frames+1 local m,o=UIS:GetMouseLocation(),pg.AbsolutePosition for i,y in ipairs(cands)do probes[i].
		Position=UDim2.fromOffset(m.X-o.X,m.Y+y-o.Y)end if total>=30 then local best=1 for i=2,#cands do if votes[i]>votes[best]then best=i end end if votes[best]>=total*0.6
		then Lib.PtrShift=Vector2.new(0,cands[best])end done=true elseif frames>2400 then done=true end if done then pcall(function ()pg:Destroy()end)Lib.ProbeGui=nil end end)
end local function OverlayOrigin()
		local ok,p=pcall(function ()return Lib.Overlay.AbsolutePosition end)return (ok and p)or Vector2.zero
end local function WinBounds()
		local w=Lib.MainWindow if not w or not w.Main or not w.Main.Parent or w.Minimized then return nil end local o=OverlayOrigin()local p,s=w.Main.AbsolutePosition-o,w.Main.AbsoluteSize
		return {p.X+6,p.Y+6,p.X+s.X-6,p.Y+s.Y-6}
end local function PlaceBelow(anchor,w,h,gap,alignRight,bounds)
		local origin=OverlayOrigin()local ap,as=anchor.AbsolutePosition-origin,anchor.AbsoluteSize local vp=Lib.Overlay.AbsoluteSize gap=gap or 4 local function Room(b)
				local minX,minY,maxX,maxY=4,4,vp.X-4,vp.Y-4 if b then
						minX,minY=math.max(minX,b[1]),math.max(minY,b[2])maxX,maxY=math.min(maxX,b[3]),math.min(maxY,b[4])
				end return minX,minY,maxX,maxY,maxY-(ap.Y+as.Y)-gap,ap.Y-gap-minY
		end local minX,minY,maxX,maxY,below,above=Room(bounds)if bounds and math.max(below,above)<math.min(h,90)then
				minX,minY,maxX,maxY,below,above=Room(nil)
		end local useBelow if below>=h then useBelow=true elseif above>=h then useBelow=false else useBelow=below>=above end local hh=math.min(h,math.max(useBelow and below or above,24))
		local y=useBelow and (ap.Y+as.Y+gap)or (ap.Y-gap-hh)local x=alignRight and (ap.X+as.X-w)or ap.X x=Clamp(x,minX,math.max(minX,maxX-w))return Vector2.new(x,y),hh
end local function PlaceAt(pos,w,h)
		local vp=Lib.Overlay.AbsoluteSize local p=pos-OverlayOrigin()return Vector2.new(Clamp(p.X,4,math.max(4,vp.X-w-4)),Clamp(p.Y,4,math.max(4,vp.Y-h-4)))
end  function Lib:_Catcher()
		if self._catcher and self._catcher.Parent then return self._catcher end
		local c=New("TextButton",{Name="PopupCatcher",Text="",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2,Visible=false,Active=true,Parent=self.Overlay})
		c.InputBegan:Connect(function (i)if IsPress(i)then Lib:ClosePopup()end end)
		c.InputChanged:Connect(function (i)if i.UserInputType==Enum.UserInputType.MouseWheel then Lib:ClosePopup()end end)self._catcher=c return c
end function Lib:OpenPopup(frame,closeFn,ignore,noCatch)
		self:ClosePopup()self.Popup={Frame=frame,Close=closeFn,Ignore=ignore,NoCatch=noCatch}if not noCatch then self:_Catcher().Visible=true end
end function Lib:ClosePopup()
		local p=self.Popup self.Popup=nil if self._catcher then self._catcher.Visible=false end if p then Safe(p.Close)end
end
Lib:Connect(UIS.InputBegan,function (input)local p=Lib.Popup if p and p.NoCatch and IsPress(input)then local pos=Pointer(input)if not IsOver(p.Frame,
pos)and not (p.Ignore and IsOver(p.Ignore,pos))then task.defer(function ()if Lib.Popup==p then Lib:ClosePopup()end end)end end end)
Lib:Connect(RunService.Heartbeat,function ()local c,p=Lib._catcher,Lib.Popup if not p and not (c and c.Visible)then return end if p and (not p.Frame or not p.Frame.Parent or not p.Frame.Visible)then Lib.Popup,p=nil,nil end if c and c.Visible and (not p or p.NoCatch)then c.Visible=false end end)
do
		local tip=New("TextLabel",{Name="Tooltip",Visible=false,AutomaticSize=Enum.AutomaticSize.XY,Size=UDim2.new(),TextSize=12,BackgroundTransparency=0,
		Theme={BackgroundColor3="Surface"},ZIndex=50,Parent=Lib.Overlay})
		Corner(tip,4)Stroke(tip)Pad(tip,7,4,7,4)local source=nil function Lib:AddTooltip(inst,text)
				if Lib.Touch or not text or text==""then return end local hover=false
				inst.MouseEnter:Connect(function ()hover=true task.delay(0.3,function ()if hover and not Lib.Unloaded then source=text tip.Text=tostring(type(text)=="function"and text()or text)
				tip.Visible=true end end)end)
				inst.MouseLeave:Connect(function ()hover=false tip.Visible=false source=nil end)inst.InputBegan:Connect(function (i)if IsPress(i)then hover=false tip.Visible=false source=nil end end)
		end
		Lib:Connect(RunService.RenderStepped,function ()if tip.Visible then if type(source)=="function"then tip.Text=tostring(source())end local m=UIS:GetMouseLocation()tip.Position=UDim2
		.fromOffset(m.X+14,m.Y+12)end end)
end Lib.FPS=60 do
		local frames,last=0,os.clock()
		Lib:Connect(RunService.RenderStepped,function ()frames=frames+1 local now=os.clock()if now-last>=0.5 then Lib.FPS=math.floor(frames/(now-last)+0.5)frames,last=0,now end end)
end function Lib:GetPing()
		local ok,v=pcall(function ()return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()end)return (ok and v)and math.floor(v+0.5)or 0
end
Lib:Connect(RunService.RenderStepped,function ()if next(Lib.Rainbows)==nil then return end local hue=(os.clock()%6)/6 for p in pairs(Lib.Rainbows)do p.Hue=hue p:_Display()p:
_Fire(p.Transparency)end end)
local KeyShort={LeftControl="LCtrl",RightControl="RCtrl",LeftShift="LShift",RightShift="RShift",LeftAlt="LAlt",RightAlt="RAlt",Return="Enter",Backspace="Bksp",Escape="Esc",
Insert="Ins",Delete="Del",PageUp="PgUp",PageDown="PgDn",CapsLock="Caps",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",
Nine="9"}
local function KeyName(key)
		if key==nil or key=="None"then return "None"end if typeof(key)=="EnumItem"then
				local n=key.Name if key.EnumType==Enum.UserInputType then
						if n=="MouseButton1"then return "MB1"elseif n=="MouseButton2"then return "MB2"elseif n=="MouseButton3"then return "MB3"end
				end return KeyShort[n]or n
		end return tostring(key)
end local function ResolveKey(name)
		if name==nil or name=="None"then return nil end if typeof(name)=="EnumItem"then return name end if name=="MB1"then return Enum.UserInputType.MouseButton1 end
		if name=="MB2"then return Enum.UserInputType.MouseButton2 end if name=="MB3"then return Enum.UserInputType.MouseButton3 end local ok,k=pcall(function ()return Enum.KeyCode[name]end)
		if ok and k then return k end for full,short in pairs(KeyShort)do
				if short==name then
						local ok2,k2=pcall(function ()return Enum.KeyCode[full]end)if ok2 and k2 then return k2 end
				end
		end
end local AvatarCache={}local function GetAvatar(userId,cb,kind,size)
		local key=userId..":"..tostring(kind or "HeadShot")if AvatarCache[key]then cb(AvatarCache[key])return end
		task.spawn(function ()local ok,url=pcall(function ()return (Players:GetUserThumbnailAsync(userId,Enum.ThumbnailType[kind or "HeadShot"],Enum.ThumbnailSize[size or "Size48x48"]))end)
		if ok and url then AvatarCache[key]=url cb(url)end end)
-- SECTION 3 - PANELS & DOCK CORE (panel solver layers live in the patch sections)
end STAGE.Lib__NewPanel_1=function (self,name,frame,startShown)
		local scale=New("UIScale",{Scale=Lib.Scale,Parent=frame})local p={Name=name,Frame=frame,Scale=scale,Enabled=startShown and true or false,_shown=startShown and true or false,_gen=0}
		frame.Visible=p._shown function p:Refresh(instant)
				local win=Lib.MainWindow local hiddenByMin=self.Side and not self.Moved and win and win.Minimized local want=Lib.Visible and self.Enabled and not hiddenByMin
				if want==self._shown then return end self._shown=want self._gen=self._gen+1 local gen,base=self._gen,Lib.Scale if instant then frame.Visible=want scale.Scale=base return end if want then
						frame.Visible=true scale.Scale=base*0.96 Tween(scale,{Scale=base},0.2,Enum.EasingStyle.Quint)
				else
						Tween(scale,{Scale=base*0.97},0.12)task.delay(0.13,function ()if self._gen==gen then frame.Visible=false scale.Scale=Lib.Scale end end)
				end
		end function p:Set(state,instant)
				self.Enabled=state and true or false self:Refresh(instant)if self.OnChanged then Safe(self.OnChanged,self.Enabled)end
		end Lib.Panels[name]=p if name~="Window"then Lib:_Glass(frame,1)end return p
end Lib._NewPanel=STAGE.Lib__NewPanel_1 function Lib:SetVisible(state)
		self.Visible=state and true or false if not self.Visible then self:ClosePopup()elseif self.MainWindow then task.defer(function ()self.MainWindow:Clamp()end)end
		for _,p in pairs(self.Panels)do p:Refresh()end
end function Lib:ToggleVisible()self:SetVisible(not self.Visible)end
Lib:Connect(UIS.InputBegan,function (input)if UIS:GetFocusedTextBox()then return end if Lib.ToggleKey~=Enum.KeyCode.Unknown and input.KeyCode==Lib.ToggleKey then Lib:ToggleVisible()end end)
STAGE.Lib__ApplyScale_1=function (self,s)
		local w=self.MainWindow local old,cx,cy=self.Scale,nil,nil if w and w.Main then
				local p=w.Main.Position cx,cy=p.X.Offset+w.W*old/2,p.Y.Offset+(w.Minimized and 46 or w.H)*old/2
		end self.Scale=Clamp(tonumber(s)or 1,0.5,1.5)for _,p in pairs(self.Panels)do p.Scale.Scale=self.Scale end if w then
				w:_Fit()if cx then
						local hh=w.Minimized and 46 or w.H w.Main.Position=UDim2.fromOffset(cx-w.W*self.Scale/2,cy-hh*self.Scale/2)w:Clamp(true)
				end for _,p in pairs(self.Panels)do if p.Side then self:_Place(p)end end
		end
end Lib._ApplyScale=STAGE.Lib__ApplyScale_1 STAGE.Lib_SetScale_1=function (self,s)
		self.UserScaled=true self:_ApplyScale(s)
end Lib.SetScale=STAGE.Lib_SetScale_1 function Lib:_DockPos(panel)
		local win,s=self.MainWindow,self.Scale local pos=win.Main.Position local ax,ay,aw=pos.X.Offset,pos.Y.Offset,win.W*s local vp=GetViewport()
		local pw,ph=(panel.CW or panel.W)*s,(panel.CH or panel.H)*s local x=(panel.Side=="left")and (ax-12-pw)or (ax+aw+12)if win.Dragged then return Vector2.new(x,ay)end
		return Vector2.new(Clamp(x,4,math.max(4,vp.X-pw-4)),Clamp(ay,4,math.max(4,vp.Y-ph-4)))
end function Lib:_HasRoom(panel)
		local win,s=self.MainWindow,self.Scale local pos=win.Main.Position local vp=GetViewport()local pw=(panel.CW or panel.W)*s if win.Dragged then return true end
		if panel.Side=="left"then return pos.X.Offset-12-pw>=4 end return pos.X.Offset+win.W*s+12+pw<=vp.X-4
end STAGE.Lib__Place_1=function (self,panel,animate)
		local win=self.MainWindow if not win or panel.Moved or not panel.Side then return end local vp,s=GetViewport(),self.Scale
		local w,h=math.min(panel.W,(vp.X-8)/s),math.min(panel.H,(vp.Y-8)/s)panel.CW,panel.CH=w,h panel.Frame.Size=UDim2.fromOffset(w,h)local p if self:_HasRoom(panel)then
				p=self:_DockPos(panel)
		else
				p=Vector2.new(Clamp((vp.X-w*s)/2,4,math.max(4,vp.X-w*s-4)),Clamp((vp.Y-h*s)/2,4,math.max(4,vp.Y-h*s-4)))
		end local target=UDim2.fromOffset(p.X,p.Y)if animate then Tween(panel.Frame,{Position=target},0.22,Enum.EasingStyle.Quint)else panel.Frame.Position=target end
end Lib._Place=STAGE.Lib__Place_1 STAGE.Lib__MakePanel_1=function (self,name,title,icon,w,h,side,short)
		local vp,s=GetViewport(),self.Scale w,h=math.min(w,(vp.X-8)/s),math.min(h,(vp.Y-8)/s)
		local frame=Sink(New("Frame",{Name=name,Size=UDim2.fromOffset(w,h),Theme={BackgroundColor3="Bg"},Parent=self.Gui}))Corner(frame,8)Stroke(frame)local panel=self:_NewPanel(name,frame,false)
		panel.Side,panel.W,panel.H=side,w,h local head=New("Frame",{Name="Head",Size=UDim2.new(1,0,0,38),BackgroundTransparency=1,Parent=frame})
		New("Frame",{Size=UDim2.new(1,-24,0,1),Position=UDim2.fromOffset(12,37),BackgroundTransparency=0.35,Theme={BackgroundColor3="Stroke"},Parent=frame})
		Lib.Icon(icon,14,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),Parent=head})
		panel.TitleLabel=New("TextLabel",{Text=title,Font=Lib.FontBold,TextSize=13,Size=UDim2.new(1,-100,1,0),Position=UDim2.fromOffset(33,0),TextXAlignment=LEFT,Parent=head})
		local close=IconButton(head,"x","×",H(26),"Close","Bad")close.Button.AnchorPoint,close.Button.Position=Vector2.new(1,0.5),UDim2.new(1,-8,0.5,0)
		close.Button.Activated:Connect(function ()panel.UserSet=true panel:Set(false)end)local dock=IconButton(head,"link","o",H(26),"Snap back to the menu","Accent")
		dock.Button.AnchorPoint,dock.Button.Position,dock.Button.Visible=Vector2.new(1,0.5),UDim2.new(1,-(8+H(26)+2),0.5,0),false function panel:Dock(animate)
				self.Moved=false dock.Button.Visible=false Lib:_Place(self,animate~=false)self:Refresh()
		end dock.Button.Activated:Connect(function ()panel:Dock(true)end)
		self:MakeDraggable(head,frame,{OnMove=function ()panel.Moved=true dock.Button.Visible=true end,OnEnd=function ()if not self.MainWindow then return end if (frame.AbsolutePosition-self
		:_DockPos(panel)).Magnitude<36 then panel:Dock(true)end end,})
		panel.Head=head if self.MainWindow then self.MainWindow:_AddPanelButton(panel,icon,short or title,title)end return panel,frame
-- SECTION 4 - WINDOW, TABS, SUB-TABS, GROUPBOXES, ELEMENTS, PICKERS, NOTIFY, DIALOG, PROMPT
end Lib._MakePanel=STAGE.Lib__MakePanel_1 local Elements,Groupbox,SubTab,Tab,Window={},{},{},{},{}SubTab.__index,Tab.__index,Window.__index=SubTab,Tab,Window
local BoxMT={__index=function (_,k)local v=Groupbox[k]if v~=nil then return v end return Elements[k]end}
Lib.Elements,Lib.Window,Lib.Tab,Lib.SubTab,Lib.Groupbox=Elements,Window,Tab,SubTab,Groupbox local function SideButton(parent,icon,text,order,compact)
		local b={}b.Button=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(32)),LayoutOrder=order,Parent=parent})
		b.Fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Theme={BackgroundColor3="Field"},Parent=b.Button})Corner(b.Fill,5)
		b.Bar=New("Frame",{Size=UDim2.fromOffset(2,14),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),BackgroundTransparency=1,Theme={BackgroundColor3="Accent"},Parent=b.Button})
		Corner(b.Bar,1)b.Icon=Lib.Icon(icon,16,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,22,0.5,0),ZIndex=2,Parent=b.Button})
		if not compact then
				b.Label=New("TextLabel",{Text=text,TextSize=13,Size=UDim2.new(1,-44,1,0),Position=UDim2.fromOffset(40,0),TextXAlignment=LEFT,ZIndex=2,
				TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=b.Button})
		end b.Active=false function b:Style(active)
				self.Active=active Tween(self.Fill,{BackgroundTransparency=active and 0 or 1},0.14)Tween(self.Bar,{BackgroundTransparency=active and 0 or 1},0.14)
				Tint(self.Icon,active and Lib.Theme.Text or Lib.Theme.SubText)if self.Label then Tween(self.Label,{TextColor3=active and Lib.Theme.Text or Lib.Theme.SubText},0.14)end
		end b.Button.MouseEnter:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=0.6},0.08)end end)
		b.Button.MouseLeave:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=1},0.1)end end)return b
end local function Chip(parent,icon,text,order)
		local b={Active=false,Count=0,Compact=false}local tw,th=Lib.Touch and 38 or 30,Lib.Touch and 22 or 16 local kn=th-6 local function KX(on)return on and (tw-kn-3)or 3 end
		b.Button=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(32)),LayoutOrder=order,Parent=parent})
		b.Fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0.6,Theme={BackgroundColor3="Field"},Parent=b.Button})Corner(b.Fill,7)
		b.Icon=Lib.Icon(icon,15,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,19,0.5,0),ZIndex=2,Parent=b.Button})
		b.Label=New("TextLabel",{Text=text,TextSize=13,Size=UDim2.new(1,-(38+tw+14),1,0),Position=UDim2.fromOffset(38,0),TextXAlignment=LEFT,ZIndex=2,
		TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=b.Button})
		b.Track=New("Frame",{Size=UDim2.fromOffset(tw,th),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-9,0.5,0),ZIndex=2,Theme={BackgroundColor3="Stroke"},Parent=b.Button})
		Corner(b.Track,th/2)b.Knob=New("Frame",{Size=UDim2.fromOffset(kn,kn),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),ZIndex=3,Theme={BackgroundColor3="Dim"},Parent=b.Track})
		Corner(b.Knob,kn/2)
		b.Dot=New("Frame",{Size=UDim2.fromOffset(6,6),AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-4,1,-4),Visible=false,ZIndex=3,Theme={BackgroundColor3="Accent"},Parent=b.Button})
		Corner(b.Dot,3)b.BadgeFrame=New("Frame",{Size=UDim2.fromOffset(15,15),Position=UDim2.new(0,24,0,-3),Visible=false,ZIndex=6,Theme={BackgroundColor3="Bad"},Parent=b.Button})
		Corner(b.BadgeFrame,8)b.BadgeText=New("TextLabel",{Text="1",Font=Lib.FontBold,TextSize=9,Size=UDim2.fromScale(1,1),TextColor3=WHITE,ZIndex=7,Parent=b.BadgeFrame})
		function b:Layout(_,compact)
				self.Compact=compact and true or false self.Label.Visible=not self.Compact self.Track.Visible=not self.Compact self.Dot.Visible=self.Compact and self.Active
				self.Icon.Position=self.Compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,19,0.5,0)self.BadgeFrame.AnchorPoint=self.Compact and Vector2.new(1,0)or Vector2.new(0,0)
				self.BadgeFrame.Position=self.Compact and UDim2.new(1,-1,0,1)or UDim2.new(0,24,0,-3)
		end function b:Style(on)
				self.Active=on if self.Compact then
						Tween(self.Fill,{BackgroundColor3=on and Lib.Theme.FieldHover or Lib.Theme.Field,BackgroundTransparency=on and 0 or 0.6},0.14)
				else
						Tween(self.Fill,{BackgroundTransparency=on and 0.3 or 0.6},0.14)
				end Tween(self.Track,{BackgroundColor3=on and Lib.Theme.Accent or Lib.Theme.Stroke},0.14)
				Tween(self.Knob,{Position=UDim2.new(0,KX(on),0.5,0),BackgroundColor3=on and Lib.KnobOn()or Lib.Theme.Dim},0.18,Enum.EasingStyle.Quint)
				Tint(self.Icon,on and Lib.Theme.Accent or Lib.Theme.SubText)Tween(self.Label,{TextColor3=on and Lib.Theme.Text or Lib.Theme.SubText},0.14)self.Dot.Visible=self.Compact and on
		end function b:SetBadge(n)
				self.Count=n self.BadgeFrame.Visible=n>0 self.BadgeText.Text=n>9 and "9+"or tostring(n)
		end function b:AddBadge()self:SetBadge(self.Count+1)end b.Button.MouseEnter:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=0.35},0.08)end end)
		b.Button.MouseLeave:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=0.6},0.1)end end)return b
end STAGE.Lib_CreateWindow_1=function (self,cfg)
		cfg=Merge({Title="External",Subtitle="",Icon="external",Size=nil,ToggleKey=Enum.KeyCode.RightShift,Folder="External",Accent=Color3.fromRGB(139,92,246),SearchPlaceholder="Search settings...",
		MinSize=Vector2.new(400,280),Sidebar="icons"},cfg)
		self.Name=cfg.Title self.ConfigFolder=cfg.Folder or cfg.Title if cfg.ToggleKey then self.ToggleKey=cfg.ToggleKey end InitIcons()if cfg.Accent then self:SetAccent(cfg.Accent)end
		local scale,aw,ah=self:_Metrics()local explicit=typeof(cfg.Size)=="UDim2"self.Scale=scale
		local win=setmetatable({Cfg=cfg,Tabs={},PanelButtons={},Locked=false,Auto=not explicit,UserSized=false,BaseW=explicit and cfg.Size.X.Offset or aw,
		BaseH=explicit and cfg.Size.Y.Offset or ah},Window)
		self.MainWindow=win local vp,s=GetViewport(),self.Scale local W,Hh=math.min(win.BaseW,(vp.X-16)/s),math.min(win.BaseH,(vp.Y-16)/s)win.W,win.H=W,Hh local compact=cfg.Sidebar~="full"
		local SW=compact and 54 or 156 win.SW,win.Compact=SW,compact win.OneCol=(W-SW-24)*s<440
		local main=Sink(New("Frame",{Name="Window",Size=UDim2.fromOffset(W,Hh),Position=UDim2.fromOffset((vp.X-W*s)/2,(vp.Y-Hh*s)/2),Theme={BackgroundColor3="Bg"},Parent=self.Gui}))
		Corner(main,8)Stroke(main)win.Main=main self:_Glass(main,1)win.Panel=self:_NewPanel("Window",main,true)
		local side=New("Frame",{Name="Sidebar",Size=UDim2.new(0,SW,1,0),Theme={BackgroundColor3="Surface"},Parent=main})Corner(side,8)win.Side=side
		win.SideFill=New("Frame",{Size=UDim2.new(0,10,1,0),Position=UDim2.new(1,-10,0,0),Theme={BackgroundColor3="Surface"},Parent=side})self:_Glass(side,1)self:_Glass(win.SideFill,1)
		New("Frame",{Size=UDim2.new(0,1,1,0),Position=UDim2.fromOffset(SW,0),Theme={BackgroundColor3="Stroke"},Parent=main})
		local brand=New("Frame",{Size=UDim2.new(1,0,0,52),BackgroundTransparency=1,Parent=side})
		local dragOpts={Check=function ()return not win.Locked end,OnMove=function ()win.Dragged=true end,OnEnd=function ()win:Clamp()end}self:MakeDraggable(brand,main,dragOpts)
		local logoSz=IsBrandLogo(cfg.Icon)and (win.Compact and 30 or 26)or 20
		win.Logo=Lib.Icon(cfg.Icon,logoSz,"Accent",{AnchorPoint=Vector2.new(0.5,0.5),Position=win.Compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,24,0.5,0),Parent=brand},
		tostring(cfg.Title):sub(1,1):upper())
		if not win.Compact then
				win.BrandLabel=New("TextLabel",{Text=cfg.Title,Font=Lib.FontBold,TextSize=15,Size=UDim2.new(1,-52,1,0),Position=UDim2.fromOffset(42,0),TextXAlignment=LEFT,
				TextTruncate=Enum.TextTruncate.AtEnd,Parent=brand})
		end if win.Compact then Lib:AddTooltip(brand,cfg.Title)end win.TabList=New("Frame",{Position=UDim2.fromOffset(8,56),Size=UDim2.new(1,-16,1,-64),BackgroundTransparency=1,Parent=side})
		List(win.TabList,3)
		win.Bottom=New("Frame",{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,-8),Size=UDim2.new(1,-16,0,0),AutomaticSize=Y,BackgroundTransparency=1,ZIndex=2,Parent=side})
		List(win.Bottom,6,Enum.FillDirection.Vertical,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Bottom)
		local me=New("TextButton",{Name="Profile",Text="",Size=UDim2.new(1,0,0,H(36)),LayoutOrder=99,Parent=win.Bottom})
		New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,-4),BackgroundTransparency=0.4,Theme={BackgroundColor3="Stroke"},Parent=me})
		win.MeFill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Theme={BackgroundColor3="Field"},Parent=me})Corner(win.MeFill,6)
		local av=New("ImageLabel",{Size=UDim2.fromOffset(24,24),AnchorPoint=Vector2.new(0,0.5),Position=win.Compact and UDim2.new(0.5,-12,0.5,0)or UDim2.new(0,8,0.5,0),
		BackgroundTransparency=0,ZIndex=2,Theme={BackgroundColor3="Field"},Parent=me})
		Corner(av,12)win.Avatar=av GetAvatar(LocalPlayer.UserId,function (url)if av.Parent and not win.NameHidden then av.Image=url end end)if win.Compact then
				Lib:AddTooltip(me,"Profile")
		else
				win.NameLabel=New("TextLabel",{Text=LocalPlayer.DisplayName,TextSize=12,Size=UDim2.new(1,-66,0,14),Position=UDim2.fromOffset(40,4),TextXAlignment=LEFT,
				TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=2,Parent=me})
				New("TextLabel",{Text="Profile & server",TextSize=10,Size=UDim2.new(1,-66,0,12),Position=UDim2.fromOffset(40,18),TextXAlignment=LEFT,ZIndex=2,Theme={TextColor3="Dim"},Parent=me})
				Lib.Icon("chevron-right",12,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),ZIndex=2,Parent=me},">")
		end me.MouseEnter:Connect(function ()if win.ActiveTab~=win.ProfileTab then Tween(win.MeFill,{BackgroundTransparency=0.6},0.08)end end)
		me.MouseLeave:Connect(function ()if win.ActiveTab~=win.ProfileTab then Tween(win.MeFill,{BackgroundTransparency=1},0.1)end end)me.Activated:Connect(function ()win:OpenProfile()end)
		local header=New("Frame",{Name="Header",Position=UDim2.fromOffset(SW+1,0),Size=UDim2.new(1,-(SW+1),0,46),BackgroundTransparency=1,Parent=main})local lastTap=0
		self:MakeDraggable(header,main,Merge(dragOpts,{OnTap=function ()if os.clock()-lastTap<0.35 then lastTap=0 win:ToggleMinimize()else lastTap=os.clock()end end}))
		win.TitleLabel=New("TextLabel",{Text="",Font=Lib.FontBold,TextSize=15,Size=UDim2.new(0.5,-10,0,18),Position=UDim2.fromOffset(14,7),TextXAlignment=LEFT,
		TextTruncate=Enum.TextTruncate.AtEnd,Parent=header})
		win.SubLabel=New("TextLabel",{Text="",TextSize=11,Size=UDim2.new(0.5,-10,0,13),Position=UDim2.fromOffset(14,25),TextXAlignment=LEFT,
		TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Dim"},Parent=header})
		local closeB=IconButton(header,"x","×",H(26),"Close","Bad")closeB.Button.AnchorPoint,closeB.Button.Position=Vector2.new(1,0.5),UDim2.new(1,-12,0,23)
		closeB.Button.Activated:Connect(function ()Lib:SetVisible(false)end)local minB=IconButton(header,"minus","-",H(26),function ()return win.Minimized and "Restore"or "Minimize"end,"Accent")
		minB.Button.AnchorPoint,minB.Button.Position=Vector2.new(1,0.5),UDim2.new(1,-(12+H(26)+6),0,23)minB.Button.Activated:Connect(function ()win:ToggleMinimize()end)
		win.MinBtn,win.MinIcon=minB,minB.Icon local sw=Clamp((W-SW)*0.38,100,220)
		local search=New("Frame",{Size=UDim2.fromOffset(sw,H(26)),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(12+(H(26)+6)*2),0,23),
		BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=header})
		Lib:_Glass(search,0.7)Corner(search,5)local searchStroke=Stroke(search,"Stroke",1,0.4)
		Lib.Icon("search",13,"Dim",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),Parent=search},"?")
		win.SearchBox=New("TextBox",{Text="",PlaceholderText=cfg.SearchPlaceholder,PlaceholderColor3=Lib.Theme.Dim,TextSize=12,Size=UDim2.new(1,-48,1,0),
		Position=UDim2.fromOffset(28,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=search})
		local clear=New("TextButton",{Text="×",TextSize=15,Size=UDim2.fromOffset(20,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-3,0.5,0),Visible=false,
		Theme={TextColor3="SubText"},Parent=search})
		clear.Activated:Connect(function ()win.SearchBox.Text=""end)win.SearchBox.Focused:Connect(function ()Tween(searchStroke,{Color=Lib.Theme.Accent,Transparency=0.2},0.1)end)
		win.SearchBox.FocusLost:Connect(function ()Tween(searchStroke,{Color=Lib.Theme.Stroke,Transparency=0.4},0.1)end)win:_BuildSearch(search,clear)
		win.SubBar=New("Frame",{Name="SubBar",Position=UDim2.fromOffset(SW+14,46),Size=UDim2.new(1,-(SW+28),0,30),BackgroundTransparency=1,Visible=false,Parent=main})
		win.Pages=New("Frame",{Name="Pages",Position=UDim2.fromOffset(SW+12,52),Size=UDim2.new(1,-(SW+20),1,-60),BackgroundTransparency=1,ClipsDescendants=true,Parent=main})
		win.Pages:GetPropertyChangedSignal("AbsoluteSize"):Connect(function ()win:_Relayout()end)
		local grip=New("TextButton",{Text="",Size=UDim2.fromOffset(H(20),H(20)),AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,1),ZIndex=10,Parent=main})
		Lib.Icon("move-diagonal-2",10,"Dim",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,1,0.5,1),ZIndex=11,Parent=grip},"")
		grip.InputBegan:Connect(function (input)if not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch local sc=Lib.Scale local start,
		size0=Pointer(input),main.AbsoluteSize/sc LockScroll(grip,true)local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i~=input then return end elseif i.UserInputType~=
		Enum.UserInputType.MouseMovement then return end local d,v=(Pointer(i)-start)/sc,GetViewport()local maxW,maxH=(v.X-16)/sc,(v.Y-16)/sc local nw=Clamp(size0.X+d.X,
		math.min(cfg.MinSize.X,maxW),maxW)local nh=Clamp(size0.Y+d.Y,math.min(cfg.MinSize.Y,maxH),maxH)win.W,win.H,win.BaseW,win.BaseH,win.UserSized=nw,nh,nw,
		nh,true main.Size=UDim2.fromOffset(nw,nh)end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.
		MouseButton1)if fin then mc:Disconnect()ec:Disconnect()LockScroll(grip,false)win:Clamp()end end)end)
		win.Grip=grip local function Replace()for _,p in pairs(Lib.Panels)do if p.Side then Lib:_Place(p)end end end main:GetPropertyChangedSignal("Position"):Connect(Replace)
		main:GetPropertyChangedSignal("Size"):Connect(Replace)
		Lib:Connect(self.Gui:GetPropertyChangedSignal("AbsoluteSize"),function ()if win.Auto and not win.UserSized and not Lib.UserScaled then win:AutoFit()else win:_Fit()end end)
		if self.Touch then self:CreateMobileButton()end return win
end Lib.CreateWindow=STAGE.Lib_CreateWindow_1 STAGE.Window__Fit_1=function (self)
		local vp,s=GetViewport(),Lib.Scale local w,h=math.min(self.BaseW,(vp.X-16)/s),math.min(self.BaseH,(vp.Y-16)/s)self.W,self.H=w,h
		self.Main.Size=UDim2.fromOffset(w,self.Minimized and 46 or h)self:Clamp(true)
end Window._Fit=STAGE.Window__Fit_1 STAGE.Window_AutoFit_1=function (self,resetPosition)
		local s,w,h=Lib:_Metrics()self.BaseW,self.BaseH=w,h Lib:_ApplyScale(s)local sl=Lib.Options.UiScale if sl then sl:SetValue(math.floor(Lib.Scale*100+0.5),true)end
		if resetPosition then self:ResetPosition()end
end Window.AutoFit=STAGE.Window_AutoFit_1 STAGE.Window_Clamp_1=function (self,strict)
		local vp,s=GetViewport(),Lib.Scale local sz=Vector2.new(self.W*s,self.H*s)local pos=self.Main.Position local x,y if strict then
				x=Clamp(pos.X.Offset,4,math.max(4,vp.X-sz.X-4))y=Clamp(pos.Y.Offset,4,math.max(4,vp.Y-sz.Y-4))
		else
				x=Clamp(pos.X.Offset,44-sz.X,vp.X-44)y=Clamp(pos.Y.Offset,14-52*s,vp.Y-24)
		end if x~=pos.X.Offset or y~=pos.Y.Offset then
				self.Main.Position=UDim2.new(pos.X.Scale,x,pos.Y.Scale,y)
		end
end Window.Clamp=STAGE.Window_Clamp_1 function Window:ResetPosition()
		self.Dragged=false local vp,s=GetViewport(),Lib.Scale self.Main.Position=UDim2.fromOffset((vp.X-self.W*s)/2,(vp.Y-self.H*s)/2)self:Clamp(true)
end STAGE.Window_SetMinimized_1=function (self,state,instant)
		state=state and true or false if self.Minimized==state then return end self.Minimized=state self._minGen=(self._minGen or 0)+1 local gen=self._minGen Lib:ClosePopup()
		local main,MINH=self.Main,46 if self.MinBtn then
				self.MinBtn.Rest=state and "Accent"or "SubText"Tint(self.MinBtn.Icon,Lib.Theme[self.MinBtn.Rest],0.12)
		end for _,p in pairs(Lib.Panels)do p:Refresh()end local function Body(v)
				for _,f in ipairs({self.Pages,self.TabList,self.Bottom,self.Grip})do f.Visible=v end if v then self:_UpdateSubBar()else self.SubBar.Visible=false end
		end if state then
				self.Bottom.Position=UDim2.new(0,8,0,self.H-8)main.ClipsDescendants=true local function Done()if self._minGen==gen then Body(false)end end
				if instant then main.Size=UDim2.fromOffset(self.W,MINH)Done()return end local t=Tween(main,{Size=UDim2.fromOffset(self.W,MINH)},0.3,Enum.EasingStyle.Quint)t.Completed:Connect(Done)
		else
				Body(true)main.ClipsDescendants=true local function Done()
						if self._minGen~=gen then return end main.ClipsDescendants=false self.Bottom.Position=UDim2.new(0,8,1,-8)self.Grip.Visible=true
				end if instant then main.Size=UDim2.fromOffset(self.W,self.H)Done()return end local t=Tween(main,{Size=UDim2.fromOffset(self.W,self.H)},0.34,Enum.EasingStyle.Quint)
				t.Completed:Connect(Done)
		end
end Window.SetMinimized=STAGE.Window_SetMinimized_1 function Window:ToggleMinimize()self:SetMinimized(not self.Minimized)end function Window:SetTransparency(t)Lib:SetGlass(t)end
function Window:SetLocked(s)self.Locked=s and true or false end function Window:SetNameHidden(s)
		self.NameHidden=s and true or false if self.NameLabel then self.NameLabel.Text=s and "Hidden"or LocalPlayer.DisplayName end local key=LocalPlayer.UserId..":HeadShot"
		if s then self.Avatar.Image=""elseif AvatarCache[key]then self.Avatar.Image=AvatarCache[key]end
end function Window:_Relayout()
		local one=self.Pages.AbsoluteSize.X<440 if one==self.OneCol then return end self.OneCol=one for _,t in ipairs(self.Tabs)do for _,s in ipairs(t.Subs)do s:_SetColumns(one)end end
end function Window:SetTitle(t)self.Cfg.Title=t if self.BrandLabel then self.BrandLabel.Text=t end Lib.Name=t self:_UpdateSub()end
function Window:SetSubtitle(t)self.Cfg.Subtitle=t self:_UpdateSub()end STAGE.Window__UpdateSub_1=function (self)
		local tab=self.ActiveTab self.TitleLabel.Text=tab and tab.Name or ""local s=self.Cfg.Title if self.Cfg.Subtitle~=""then s=s.." · "..self.Cfg.Subtitle end self.SubLabel.Text=s
end Window._UpdateSub=STAGE.Window__UpdateSub_1 function Window:_LayoutDock()
		if self.DockTitle and self.DockTitle:IsA("TextLabel")then self.DockTitle.Visible=not self.Compact end for _,b in ipairs(self.PanelButtons)do b:Layout(nil,self.Compact)end
end function Window:_RestyleDock()for _,b in ipairs(self.PanelButtons)do b:Style(b.Active)end end STAGE.Window__AddPanelButton_1=function (self,panel,icon,label,tip)
		if not self.Dock then
				self.Dock=New("Frame",{Name="Dock",Size=UDim2.new(1,0,0,0),AutomaticSize=Y,LayoutOrder=50,BackgroundTransparency=1,Parent=self.Bottom})List(self.Dock,4)if self.Compact then
						self.DockTitle=New("Frame",{Size=UDim2.new(1,0,0,1),LayoutOrder=0,BackgroundTransparency=0.4,Theme={BackgroundColor3="Stroke"},Parent=self.Dock})
				else
						self.DockTitle=New("TextLabel",{Text="PANELS",Font=Lib.FontBold,TextSize=10,Size=UDim2.new(1,0,0,14),LayoutOrder=0,TextXAlignment=LEFT,Visible=true,
						Theme={TextColor3="Dim"},Parent=self.Dock})
						Pad(self.DockTitle,6,0,0,0)
				end
		end local b=Chip(self.Dock,icon,label,#self.PanelButtons+1)table.insert(self.PanelButtons,b)self:_LayoutDock()Lib:AddTooltip(b.Button,tip or label)
		b.Button.Activated:Connect(function ()panel.UserSet=true panel:Set(not panel.Enabled)end)panel.RailButton=b panel.OnChanged=function (state)
				b:Style(state)if state then b:SetBadge(0)end local t=Lib.Toggles["Show"..panel.Name]if t and t.Value~=state then t:SetValue(state,true)end
		end return b
end Window._AddPanelButton=STAGE.Window__AddPanelButton_1 STAGE.Window_AddTab_1=function (self,name,icon,hidden)
		local tab=setmetatable({Window=self,Name=name,Subs={},Default=nil,ActiveSub=nil,Hidden=hidden},Tab)tab.Rail=SideButton(self.TabList,icon or "circle",name,#self.Tabs+1,self.Compact)
		if hidden then tab.Rail.Button.Visible=false end if self.Compact and not hidden then Lib:AddTooltip(tab.Rail.Button,name)end
		tab.Rail.Button.Activated:Connect(function ()self:SelectTab(tab)end)
		tab.Scroll=New("ScrollingFrame",{Name="Page_"..name,Size=UDim2.fromScale(1,1),AutomaticCanvasSize=Y,Visible=false,Parent=self.Pages})Pad(tab.Scroll,0,0,8,12)
		tab.Stack=New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,Parent=tab.Scroll})List(tab.Stack,8)
		tab.PillHolder=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,Parent=self.SubBar})
		List(tab.PillHolder,18,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Top)table.insert(self.Tabs,tab)
		if not self.ActiveTab and not hidden then self:SelectTab(tab)end return tab
end Window.AddTab=STAGE.Window_AddTab_1 STAGE.Window__UpdateSubBar_1=function (self)
		local tab=self.ActiveTab local multi=tab~=nil and #tab.Subs>1 local top=multi and 82 or 52 self.SubBar.Visible=multi and not self.Minimized
		self.Pages.Position=UDim2.fromOffset(self.SW+12,top)self.Pages.Size=UDim2.new(1,-(self.SW+20),1,-(top+8))for _,t in ipairs(self.Tabs)do t.PillHolder.Visible=(t==tab)end
end Window._UpdateSubBar=STAGE.Window__UpdateSubBar_1 STAGE.Window_SelectTab_1=function (self,tab)
		if self.ActiveTab==tab then return end local first=self.ActiveTab==nil Lib:ClosePopup()for _,t in ipairs(self.Tabs)do
				t.Scroll.Visible=(t==tab)t.Rail:Style(t==tab)
		end self.ActiveTab=tab if self.MeFill then Tween(self.MeFill,{BackgroundTransparency=(tab==self.ProfileTab)and 0.3 or 1},0.14)end self:_UpdateSub()self:_UpdateSubBar()if not first then
				tab.Scroll.Position=UDim2.fromOffset(0,8)Tween(tab.Scroll,{Position=UDim2.new()},0.22,Enum.EasingStyle.Quint)
		end
end Window.SelectTab=STAGE.Window_SelectTab_1 function Window:OpenProfile()
		if self._settingsTab then self:SelectTab(self._settingsTab)end
end function Tab:Show()self.Window:SelectTab(self)end  function Window:Goto(gb,row)
		if self.Minimized then self:SetMinimized(false,true)end local sub=gb.Sub local tab=sub.Tab self:SelectTab(tab)tab:SelectSub(sub)if gb.Collapsed then gb:SetCollapsed(false)end
		task.spawn(function ()task.wait(0.12)if not row.Parent then return end local sc=tab.Scroll local y=row.AbsolutePosition.Y-sc.AbsolutePosition.Y+sc.CanvasPosition.Y-28 Tween(sc,
		{CanvasPosition=Vector2.new(0,math.max(0,y))},0.25)local hl=New("Frame",{Size=UDim2.new(1,10,1,6),Position=UDim2.fromOffset(-5,-3),BackgroundTransparency=0.7,
		ZIndex=0,Theme={BackgroundColor3="Accent"},Parent=row})Corner(hl,4)Tween(hl,{BackgroundTransparency=1},1.4)task.delay(1.5,function ()hl:Destroy()end)end)
end function Lib:CreateMobileButton()
		if self.MobileButton then return self.MobileButton end
		local btn=New("TextButton",{Name="MobileToggle",Text="",Size=UDim2.fromOffset(46,46),Position=UDim2.new(0,14,0.55,0),BackgroundTransparency=0,ZIndex=20,
		Theme={BackgroundColor3="Surface"},Parent=self.Gui})
		Corner(btn,12)Stroke(btn,"Accent",1.2,0.25)local win=self.MainWindow local ico=(win and win.Cfg.Icon)or "external"
		Lib.Icon(ico,IsBrandLogo(ico)and 30 or 22,"Accent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=21,Parent=btn})
		self:MakeDraggable(btn,btn,{OnTap=function ()Lib:ToggleVisible()end})self.MobileButton=btn return btn
end STAGE.Tab_AddSubTab_1=function (self,name,icon)
		local win=self.Window local sub=setmetatable({Tab=self,Name=name,Groupboxes={}},SubTab)
		sub.Frame=New("Frame",{Name="Sub_"..name,Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=#self.Subs+1,Visible=false,Parent=self.Stack})
		sub.Layout=List(sub.Frame,8,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Top)local function Col(order)
				local c=New("Frame",{Size=UDim2.new(0.5,-4,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=order,Parent=sub.Frame})List(c,8)return c
		end sub.Left,sub.Right=Col(1),Col(2)
		sub.Pill=New("TextButton",{Name="Pill_"..name,Text=name,TextSize=13,Size=UDim2.fromOffset(0,H(28)),AutomaticSize=X,LayoutOrder=#self.Subs+1,
		Theme={TextColor3="SubText"},Parent=self.PillHolder})
		sub.Under=New("Frame",{Size=UDim2.new(1,0,0,2),AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),BackgroundTransparency=1,Theme={BackgroundColor3="Accent"},Parent=sub.Pill})
		sub.Pill.Activated:Connect(function ()self:SelectSub(sub)end)table.insert(self.Subs,sub)sub:_SetColumns(win.OneCol)if not self.ActiveSub then self:SelectSub(sub)end
		if win.ActiveTab==self then win:_UpdateSubBar()end return sub
end Tab.AddSubTab=STAGE.Tab_AddSubTab_1 function SubTab:_SetColumns(one)
		if one then
				self.Layout.FillDirection=Enum.FillDirection.Vertical self.Left.Size,self.Right.Size=UDim2.new(1,0,0,0),UDim2.new(1,0,0,0)
		else
				self.Layout.FillDirection=Enum.FillDirection.Horizontal self.Left.Size,self.Right.Size=UDim2.new(0.5,-4,0,0),UDim2.new(0.5,-4,0,0)
		end
end STAGE.Tab_SelectSub_1=function (self,sub)
		self.ActiveSub=sub for _,s in ipairs(self.Subs)do
				local on=(s==sub)s.Frame.Visible=on Tween(s.Pill,{TextColor3=on and Lib.Theme.Text or Lib.Theme.SubText},0.14)Tween(s.Under,{BackgroundTransparency=on and 0 or 1},0.14)
		end if self.Window.ActiveTab==self then
				sub.Frame.Position=UDim2.fromOffset(0,6)Tween(sub.Frame,{Position=UDim2.new()},0.2,Enum.EasingStyle.Quint)
		end
end Tab.SelectSub=STAGE.Tab_SelectSub_1 function Tab:_Default()
		if not self.Default then self.Default=self:AddSubTab("General")end return self.Default
end function Tab:AddGroupbox(n,side,o)return self:_Default():AddGroupbox(n,side,o)end function Tab:AddLeftGroupbox(n,o)return self:_Default():AddGroupbox(n,"Left",o)end
function Tab:AddRightGroupbox(n,o)return self:_Default():AddGroupbox(n,"Right",o)end function SubTab:AddLeftGroupbox(n,o)return self:AddGroupbox(n,"Left",o)end
function SubTab:AddRightGroupbox(n,o)return self:AddGroupbox(n,"Right",o)end STAGE.SubTab_AddGroupbox_1=function (self,name,side,opts)
		opts=opts or {}local column=(side=="Right")and self.Right or self.Left local box=setmetatable({Name=name,Sub=self,Order=0,Entries={},Collapsed=false},BoxMT)box.Groupbox=box
		local frame=New("Frame",{Name="Groupbox_"..name,Size=UDim2.new(1,0,0,0),AutomaticSize=Y,LayoutOrder=#self.Groupboxes+1,Theme={BackgroundColor3="Card"},Parent=column})Lib:_Glass(frame,1)
		Corner(frame,6)Stroke(frame,"Stroke",1,0.3)local head=New("TextButton",{Name="Head",Text="",Size=UDim2.new(1,0,0,30),Parent=frame})local tx=12 if opts.Icon then
				Lib.Icon(opts.Icon,13,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),Parent=head})tx=32
		end box.TitleLabel=New("TextLabel",{Text=name,Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,-(tx+30),1,0),Position=UDim2.fromOffset(tx,0),TextXAlignment=LEFT,Parent=head})
		New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,30),BackgroundTransparency=0.3,Theme={BackgroundColor3="Stroke"},Parent=frame})
		local container=New("Frame",{Name="Container",Size=UDim2.new(1,0,0,0),Position=UDim2.fromOffset(0,31),AutomaticSize=Y,BackgroundTransparency=1,Parent=frame})Pad(container,12,9,12,12)
		List(container,8)box.Frame,box.Container=frame,container local arrow if opts.Collapsible then
				arrow=Lib.Icon("chevron-down",14,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Parent=head},"v")
				head.Activated:Connect(function ()box:SetCollapsed(not box.Collapsed)end)
		end function box:SetCollapsed(state)
				if not arrow then return end self.Collapsed=state container.Visible=not state Tween(arrow,{Rotation=state and -90 or 0},0.15)
		end table.insert(self.Groupboxes,box)return box
end SubTab.AddGroupbox=STAGE.SubTab_AddGroupbox_1 function Groupbox:SetTitle(t)self.TitleLabel.Text=t self.Name=t end function Groupbox:SetVisible(s)self.Frame.Visible=s end
function Groupbox:_NextOrder()self.Order=self.Order+10 return self.Order end local DepBox={}function Elements:AddDependencyBox()
		local box=setmetatable({Order=0,Dependencies={}},{__index=function (_,k)local v=DepBox[k]if v~=nil then return v end return Elements[k]end})box.Groupbox=self.Groupbox
		box.Holder=New("Frame",{Name="DependencyBox",Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})List(box.Holder,8)
		box.Container=box.Holder function box:_NextOrder()self.Order=self.Order+10 return self.Order end return box
end function DepBox:Update()
		local visible=true for _,dep in ipairs(self.Dependencies)do
				local v=dep[1].Value if type(v)=="table"then
						if not v[dep[2]]then visible=false break end
				elseif v~=dep[2]then visible=false break end
		end self.Holder.Visible=visible self.Holder.AutomaticSize=visible and Y or Enum.AutomaticSize.None if not visible then self.Holder.Size=UDim2.new(1,0,0,0)end
end function DepBox:SetupDependencies(deps)
		self.Dependencies=deps for _,d in ipairs(deps)do d[1]:OnChanged(function ()self:Update()end)end self:Update()
end function Elements:_Row(height)
		return New("Frame",{Name="Row",Size=UDim2.new(1,0,0,height),BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})
end local function NewObject(kind,idx,info,row,owner,text)
		local obj={Type=kind,Index=idx,Info=info,Row=row,Changed=Signal.new(),Visible=true,_ok=true}function obj:OnChanged(fn)return self.Changed:Connect(fn)end function obj:_Fire(...)
				if self.Index then Lib.Flags[self.Index]=self.Value end Safe(self.Info.Callback,self.Value,...)self.Changed:Fire(self.Value,...)
		end function obj:SetVisible(s)self.Visible=s and true or false self.Row.Visible=self.Visible end if idx then
				Lib.Options[idx]=obj if kind=="Toggle"then Lib.Toggles[idx]=obj end
		end if owner and owner.Groupbox and text then
				table.insert(owner.Groupbox.Entries,{row=row,obj=obj,name=tostring(text),text=(tostring(text).." "..tostring(info.Keywords or "")):lower()})
		end return obj
end local function Static(owner,row)
		if owner.Groupbox then table.insert(owner.Groupbox.Entries,{row=row,obj={Visible=true,_ok=true},name="",text="",static=true})end
end local function AddonHolder(obj)
		if obj.AddonFrame then return obj.AddonFrame end
		local f=New("Frame",{Name="Addons",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-(obj.AddonOffset or 0),0,0),Size=UDim2.new(0,0,1,0),AutomaticSize=X,
		BackgroundTransparency=1,ZIndex=3,Parent=obj.Row})
		List(f,5,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Right,Enum.VerticalAlignment.Center)obj.AddonFrame=f
		f:GetPropertyChangedSignal("AbsoluteSize"):Connect(function ()local l=obj.Label if l and l.Parent then l.Size=UDim2.new(1,-((obj.LabelLeft or 0)+(obj.AddonOffset or 0)+f.
		AbsoluteSize.X+8),l.Size.Y.Scale,l.Size.Y.Offset)end end)
		return f
end local function InlinePanel(row)
		local n=(row:GetAttribute("PanelCount")or 0)+1 row:SetAttribute("PanelCount",n)
		local p=New("Frame",{Name="Inline",Size=UDim2.new(1,0,0,0),BackgroundTransparency=0,ClipsDescendants=true,Visible=false,LayoutOrder=row.LayoutOrder+n,
		Theme={BackgroundColor3="Surface"},Parent=row.Parent})
		Corner(p,6)Stroke(p,"Stroke",1,0.2)local o={Frame=p,Open=false,_gen=0}function o:Set(state,h)
				self.Open=state self._gen=self._gen+1 local gen=self._gen if state then
						p.Visible=true Tween(p,{Size=UDim2.new(1,0,0,h)},0.18,Enum.EasingStyle.Quint)
				else
						local t=Tween(p,{Size=UDim2.new(1,0,0,0)},0.14,Enum.EasingStyle.Quint)t.Completed:Connect(function ()if self._gen==gen then p.Visible=false end end)
				end
		end function o:Resize(h)if self.Open then Tween(p,{Size=UDim2.new(1,0,0,h)},0.1)end end return o
end function Elements:AddLabel(text,wrap)
		local row=New("Frame",{Name="Label",Size=UDim2.new(1,0,0,16),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})
		local label=New("TextLabel",{Text=text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,Theme={TextColor3="SubText"},Parent=row})
		if wrap~=false then Wrap(label,nil,nil,16)else label.TextTruncate=Enum.TextTruncate.AtEnd end local obj=NewObject("Label",nil,{},row,self,text)
		obj.TextLabel,obj.Label,obj.Text=label,label,text function obj:SetText(t)label.Text=t self.Text=t end function obj:AddColorPicker(i,inf)return Lib:_CreateColorPicker(self,i,inf)end
		function obj:AddKeyPicker(i,inf)return Lib:_CreateKeyPicker(self,i,inf)end return obj
end function Elements:AddParagraph(title,text)
		local row=New("Frame",{Name="Paragraph",Size=UDim2.new(1,0,0,16),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})List(row,3)
		local t=New("TextLabel",{Text=title,Font=Lib.FontBold,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,LayoutOrder=1,Parent=row})
		local b=New("TextLabel",{Text=text or "",TextSize=12,Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,
		Theme={TextColor3="SubText"},Parent=row})
		Wrap(b)local obj=NewObject("Paragraph",nil,{},row,self,title)function obj:SetTitle(v)t.Text=v end function obj:SetText(v)b.Text=v end return obj
end function Elements:AddSection(text)
		local row=self:_Row(18)
		New("TextLabel",{Text=string.upper(text),Font=Lib.FontBold,TextSize=10,Size=UDim2.fromScale(1,1),TextXAlignment=LEFT,Position=UDim2.fromOffset(0,3),Theme={TextColor3="Dim"},Parent=row})
		Static(self,row)return row
end function Elements:AddDivider(text)
		local row=self:_Row(text and 14 or 5)if text then
				New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromScale(0,0.5),Theme={BackgroundColor3="Stroke"},Parent=row})
				local l=New("TextLabel",{Text=text,TextSize=10,AutomaticSize=X,Size=UDim2.fromOffset(0,14),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),
				BackgroundTransparency=0,Theme={TextColor3="Dim",BackgroundColor3="Card"},Parent=row})
				Pad(l,6,0,6,0)Lib:_Glass(l,1)
		else
				New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,2),BackgroundTransparency=0.35,Theme={BackgroundColor3="Stroke"},Parent=row})
		end Static(self,row)return row
end function Elements:AddBlank(h)
		local row=self:_Row(h or 6)Static(self,row)return row
end function Elements:AddCallout(text,kind)
		local key=({info="Accent",success="Good",warn="Warn",error="Bad"})[kind or "info"]or "Accent"
		local row=New("Frame",{Name="Callout",Size=UDim2.new(1,0,0,30),BackgroundTransparency=0.88,LayoutOrder=self:_NextOrder(),Theme={BackgroundColor3=key},Parent=self.Container})Corner(row,5)
		New("Frame",{Size=UDim2.new(0,2,1,-10),Position=UDim2.fromOffset(6,5),Theme={BackgroundColor3=key},Parent=row})
		local l=New("TextLabel",{Text=text,TextSize=12,Size=UDim2.new(1,-28,0,14),Position=UDim2.fromOffset(18,8),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,Parent=row})
		Wrap(l,row,16)Static(self,row)local o={Row=row}function o:SetText(t)l.Text=t end return o
end function Elements:AddImage(info)
		info=Merge({Image="",Height=90,Fit=true,Round=6},type(info)=="table"and info or {Image=info})local row=self:_Row(info.Height)
		local img=New("ImageLabel",{Image=ToAsset(info.Image),Size=UDim2.fromScale(1,1),ScaleType=info.Fit and Enum.ScaleType.Fit or Enum.ScaleType.Crop,Parent=row})Corner(img,info.Round)
		Static(self,row)local o={Row=row,Image=img}function o:SetImage(v)img.Image=ToAsset(v)end return o
end local function FitLabelHit(row,label,lhit,obj,reserve)
		local function Fit()
				if not row.Parent then return end local sc=math.max(Lib.Scale,0.01)local addon=obj.AddonFrame and (obj.AddonFrame.AbsoluteSize.X/sc)or 0
				local avail=math.max(row.AbsoluteSize.X/sc-reserve-addon-8,0)lhit.Size=UDim2.new(0,math.min(label.TextBounds.X+8,avail),1,0)
		end label:GetPropertyChangedSignal("TextBounds"):Connect(Fit)label:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)row:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)
		task.defer(Fit)
end function Elements:AddToggle(idx,info)
		info=Merge({Text=idx or "Toggle",Default=false,Risky=false,Disabled=false},info)local row=self:_Row(H(26))local obj=NewObject("Toggle",idx,info,row,self,info.Text)
		obj.Value=info.Default and true or false obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local tw,th=Lib.Touch and 42 or 32,Lib.Touch and 24 or 18 local kn=th-6
		local function KX(on)return on and (tw-kn-3)or 3 end obj.AddonOffset=tw+10
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-(tw+8),1,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,
		TextColor3=info.Risky and Lib.Theme.Bad or (obj.Value and Lib.Theme.Text or Lib.Theme.SubText),Parent=row})
		local track=New("Frame",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(tw,th),Theme={BackgroundColor3="Field"},Parent=row})Corner(track,th/2)
		Lib:_Glass(track,0.7)local tStroke=Stroke(track,"Stroke",1,obj.Value and 1 or 0.15)
		local fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=obj.Value and 0 or 1,Theme={BackgroundColor3="Accent"},Parent=track})Corner(fill,th/2)
		local knob=New("Frame",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,KX(obj.Value),0.5,0),Size=UDim2.fromOffset(kn,kn),ZIndex=2,
		BackgroundColor3=obj.Value and Lib.KnobOn()or Lib.Theme.Dim,Parent=track})
		Corner(knob,kn/2)local hit=New("TextButton",{Name="SwitchHit",Text="",Size=UDim2.new(0,tw+8,1,0),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,4,0,0),ZIndex=2,Parent=row})
		local lhit=New("TextButton",{Name="LabelHit",Text="",Size=UDim2.new(0,0,1,0),ZIndex=2,Parent=row})FitLabelHit(row,label,lhit,obj,tw+10)Lib:_AttachPinMenu(lhit,obj)
		Lib:_AttachPinMenu(hit,obj)obj.Label=label local function Render()
				Tween(fill,{BackgroundTransparency=obj.Value and 0 or 1},0.14)Tween(tStroke,{Transparency=obj.Value and 1 or 0.15},0.14)
				Tween(knob,{Position=UDim2.new(0,KX(obj.Value),0.5,0),BackgroundColor3=obj.Value and Lib.KnobOn()or Lib.Theme.Dim},0.18,Enum.EasingStyle.Quint)
				if not info.Risky then Tween(label,{TextColor3=obj.Value and Lib.Theme.Text or Lib.Theme.SubText},0.12)end
		end function obj:SetValue(v,silent)
				v=v and true or false if self.Value==v then return end self.Value=v Render()if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetText(t)label.Text=t end function obj:SetDisabled(s)info.Disabled=s label.TextTransparency=s and 0.55 or 0 track.BackgroundTransparency=s and 0.5 or 0 end
		function obj:Toggle()self:SetValue(not self.Value)end function obj:AddColorPicker(i,inf)return Lib:_CreateColorPicker(self,i,inf)end
		function obj:AddKeyPicker(i,inf)return Lib:_CreateKeyPicker(self,i,inf)end local function Flip()if Lib._PinHold or info.Disabled then return end obj:SetValue(not obj.Value)end
		hit.Activated:Connect(Flip)lhit.Activated:Connect(Flip)obj:SetDisabled(info.Disabled)Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddCheckbox(idx,info)
		info=Merge({Text=idx or "Checkbox",Default=false,Disabled=false},info)local row=self:_Row(H(24))local obj=NewObject("Toggle",idx,info,row,self,info.Text)
		obj.Value=info.Default and true or false obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local bs=Lib.Touch and 20 or 16 obj.AddonOffset,obj.LabelLeft=0,bs+10
		local box=New("Frame",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(bs,bs),Theme={BackgroundColor3="Field"},Parent=row})
		Corner(box,4)Stroke(box,"Stroke",1,0.2)local fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=obj.Value and 0 or 1,Theme={BackgroundColor3="Accent"},Parent=box})
		Corner(fill,4)local tick=Lib.Icon("check",bs-4,"OnAccent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3,Visible=obj.Value,Parent=box},"✓")
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-(bs+10),1,0),Position=UDim2.fromOffset(bs+10,0),TextXAlignment=LEFT,
		TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=obj.Value and Lib.Theme.Text or Lib.Theme.SubText,Parent=row})
		local hit=New("TextButton",{Name="BoxHit",Text="",Size=UDim2.new(0,bs+6,1,0),ZIndex=2,Parent=row})
		local lhit=New("TextButton",{Name="LabelHit",Text="",Size=UDim2.new(0,0,1,0),Position=UDim2.fromOffset(bs+6,0),ZIndex=2,Parent=row})FitLabelHit(row,label,lhit,obj,bs+10)obj.Label=label
		local function Render()
				Tween(fill,{BackgroundTransparency=obj.Value and 0 or 1},0.12)tick.Visible=obj.Value Tween(label,{TextColor3=obj.Value and Lib.Theme.Text or Lib.Theme.SubText},0.12)
		end function obj:SetValue(v,silent)
				v=v and true or false if self.Value==v then return end self.Value=v Render()if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetText(t)label.Text=t end function obj:SetDisabled(s)info.Disabled=s label.TextTransparency=s and 0.55 or 0 end
		function obj:AddColorPicker(i,inf)return Lib:_CreateColorPicker(self,i,inf)end function obj:AddKeyPicker(i,inf)return Lib:_CreateKeyPicker(self,i,inf)end
		local function Flip()if not info.Disabled then obj:SetValue(not obj.Value)end end hit.Activated:Connect(Flip)lhit.Activated:Connect(Flip)Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddButton(textOrInfo,func)
		local info=type(textOrInfo)=="table"and textOrInfo or {Text=textOrInfo,Func=func}info=Merge({Text="Button",Func=function ()end,DoubleClick=false,Disabled=false,Icon=nil},info)
		local row=self:_Row(H(28))local obj=NewObject("Button",nil,info,row,self,info.Text)
		local button=New("TextButton",{Text=info.Text,TextSize=13,Size=UDim2.fromScale(1,1),BackgroundTransparency=0,ClipsDescendants=true,TextTruncate=Enum.TextTruncate.AtEnd,
		Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=row})
		Corner(button,5)if info.Icon then
				button.TextXAlignment=LEFT Pad(button,30,3,10,3)
		else
				Pad(button,10,3,10,3)
		end Lib:_Glass(button,0.7)local stroke=Stroke(button,"Stroke",1,0.3)local padL,padT,padR,padB=info.Icon and 30 or 10,3,10,3
		local flash=New("Frame",{Size=UDim2.new(1,padL+padR,1,padT+padB),Position=UDim2.fromOffset(-padL,-padT),BackgroundTransparency=1,Theme={BackgroundColor3="Accent"},Parent=button})
		Corner(flash,5)if info.Icon then
				Lib.Icon(info.Icon,14,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,-20,0.5,0),Parent=button})
		end button.MouseEnter:Connect(function ()if info.Disabled then return end Tween(button,{BackgroundColor3=Lib.Theme.FieldHover,TextColor3=Lib.Theme.Text},0.08)end)
		button.MouseLeave:Connect(function ()Tween(button,{BackgroundColor3=Lib.Theme.Field,TextColor3=Lib.Theme.SubText},0.12)end)local armed=false
		button.Activated:Connect(function ()if info.Disabled then return end if info.DoubleClick then if not armed then armed=true button.Text="Tap again to confirm"stroke.Color,
		stroke.Transparency=Lib.Theme.Warn,0 task.delay(2,function ()if armed then armed=false button.Text=info.Text stroke.Color,stroke.Transparency=Lib.Theme.Stroke,
		0.3 end end)return end armed=false button.Text=info.Text stroke.Color,stroke.Transparency=Lib.Theme.Stroke,0.3 end flash.BackgroundTransparency=0.86 Tween(flash,
		{BackgroundTransparency=1},0.3)Safe(info.Func)obj.Changed:Fire()end)
		function obj:SetText(t)info.Text=t button.Text=t end function obj:SetDisabled(s)info.Disabled=s button.TextTransparency=s and 0.6 or 0 end function obj:Click()Safe(info.Func)end
		Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddButtonRow(buttons)
		local n=math.max(#buttons,1)local row=self:_Row(H(28))List(row,6,Enum.FillDirection.Horizontal)local out={}for i,bi in ipairs(buttons)do
				local b=New("TextButton",{Text=bi.Text or "Button",TextSize=12,Size=UDim2.new(1/n,-(6*(n-1))/n,1,0),LayoutOrder=i,BackgroundTransparency=0,
				TextTruncate=Enum.TextTruncate.AtEnd,Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=row})
				Corner(b,5)Stroke(b,"Stroke",1,0.3)Pad(b,8,2,8,2)Lib:_Glass(b,0.7)b.MouseEnter:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.FieldHover,TextColor3=Lib.Theme.Text},0.08)end)
				b.MouseLeave:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.Field,TextColor3=Lib.Theme.SubText},0.12)end)b.Activated:Connect(function ()Safe(bi.Func)end)out[i]=b
		end Static(self,row)return out
end function Elements:AddSlider(idx,info)
		info=Merge({Text=idx or "Slider",Min=0,Max=100,Default=0,Rounding=0,Prefix="",Suffix="",Display=nil,Disabled=false},info)local row=self:_Row(H(38))
		local obj=NewObject("Slider",idx,info,row,self,info.Text)obj.Min,obj.Max=info.Min,info.Max obj.Value=Clamp(info.Default,info.Min,info.Max)obj._def=obj.Value
		if idx then Lib.Flags[idx]=obj.Value end
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-72,0,18),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=row})
		local valueBox=New("TextBox",{Text="",TextSize=12,Size=UDim2.fromOffset(66,18),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),TextXAlignment=RIGHT,
		ClearTextOnFocus=true,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(valueBox,4)Pad(valueBox,8,0,8,0)local vStroke=Stroke(valueBox,"Stroke",1,1)local th=Lib.Touch and 6 or 4
		local track=New("Frame",{Size=UDim2.new(1,0,0,th),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0,H(30)),Theme={BackgroundColor3="Field"},Parent=row})Corner(track,2)
		Lib:_Glass(track,0.7)local fill=New("Frame",{Size=UDim2.fromScale(0,1),Theme={BackgroundColor3="Accent"},Parent=track})Corner(fill,2)local kw,kh=Lib.Touch and 8 or 5,Lib.Touch and 18 or 13
		local knob=New("Frame",{Size=UDim2.fromOffset(kw,kh),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=2,BackgroundColor3=WHITE,Parent=track})Corner(knob,2)
		local hit=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(22)),Position=UDim2.fromOffset(0,H(19)),ZIndex=3,Parent=row})local function Format(v)
				if info.Display then return tostring(info.Display(v))end local s=info.Rounding>0 and string.format("%."..info.Rounding.."f",v)or tostring(math.floor(v+0.5))
				return info.Prefix..s..info.Suffix
		end local function Render()
				local ratio=Clamp(Map(obj.Value,obj.Min,obj.Max,0,1),0,1)if obj._drag then
						fill.Size=UDim2.fromScale(ratio,1)knob.Position=UDim2.fromScale(ratio,0.5)
				else
						Tween(fill,{Size=UDim2.fromScale(ratio,1)},0.1)Tween(knob,{Position=UDim2.fromScale(ratio,0.5)},0.1)
				end if not valueBox:IsFocused()then valueBox.Text=Format(obj.Value)end
		end function obj:SetValue(v,silent)
				v=tonumber(v)if not v then return end v=Clamp(Round(v,info.Rounding),self.Min,self.Max)if v==self.Value then Render()return end self.Value=v Render()
				if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetMin(v)self.Min=v self:SetValue(self.Value,true)Render()end function obj:SetMax(v)self.Max=v self:SetValue(self.Value,true)Render()end
		function obj:SetText(t)label.Text=t end local function FromPos(pos)
				obj:SetValue(Lerp(obj.Min,obj.Max,Clamp((pos.X-track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1)))
		end
		hit.InputBegan:Connect(function (input)if info.Disabled or not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch obj._drag=true LockScroll(row,
		true)Tween(label,{TextColor3=Lib.Theme.Text},0.08)FromPos(Pointer(input))local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i==input then FromPos(Pointer(
		i))end elseif i.UserInputType==Enum.UserInputType.MouseMovement then FromPos(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not
		isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)if fin then obj._drag=false LockScroll(row,false)Tween(label,{TextColor3=Lib.Theme.SubText},
		0.12)mc:Disconnect()ec:Disconnect()end end)end)
		valueBox.Focused:Connect(function ()valueBox.BackgroundTransparency=0 Tween(vStroke,{Transparency=0.2,Color=Lib.Theme.Accent},0.08)valueBox.Text=tostring(obj.Value)end)
		valueBox.FocusLost:Connect(function ()valueBox.BackgroundTransparency=1 Tween(vStroke,{Transparency=1},0.08)local n=tonumber(valueBox.Text:match("%-?[%d%.]+"))if n then obj:
		SetValue(n)end valueBox.Text=Format(obj.Value)end)
		Render()Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddRange(idx,info)
		info=Merge({Text=idx or "Range",Min=0,Max=100,Default={25,75},Rounding=0,Prefix="",Suffix="",Disabled=false},info)local row=self:_Row(H(38))
		local obj=NewObject("Range",idx,info,row,self,info.Text)obj.Min,obj.Max=info.Min,info.Max local lo,hi=tonumber(info.Default[1])or info.Min,tonumber(info.Default[2])or info.Max
		obj.Value={Min=Clamp(math.min(lo,hi),info.Min,info.Max),Max=Clamp(math.max(lo,hi),info.Min,info.Max)}obj._def={Min=obj.Value.Min,Max=obj.Value.Max}if idx then Lib.Flags[idx]=obj.Value end
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-110,0,18),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=row})
		local vl=New("TextLabel",{Text="",TextSize=12,Size=UDim2.fromOffset(106,18),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),TextXAlignment=RIGHT,Parent=row})
		local th=Lib.Touch and 6 or 4 local track=New("Frame",{Size=UDim2.new(1,0,0,th),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0,H(30)),Theme={BackgroundColor3="Field"},Parent=row})
		Corner(track,2)Lib:_Glass(track,0.7)local fill=New("Frame",{Size=UDim2.fromScale(1,1),Theme={BackgroundColor3="Accent"},Parent=track})Corner(fill,2)
		local kw,kh=Lib.Touch and 8 or 5,Lib.Touch and 18 or 13
		local k1=New("Frame",{Size=UDim2.fromOffset(kw,kh),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=2,BackgroundColor3=WHITE,Parent=track})
		local k2=New("Frame",{Size=UDim2.fromOffset(kw,kh),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(1,0.5),ZIndex=2,BackgroundColor3=WHITE,Parent=track})Corner(k1,2)Corner(k2,2)
		local hit=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(22)),Position=UDim2.fromOffset(0,H(19)),ZIndex=3,Parent=row})local function Fmt(v)
				local s=info.Rounding>0 and string.format("%."..info.Rounding.."f",v)or tostring(math.floor(v+0.5))return info.Prefix..s..info.Suffix
		end local function Render()
				local a=Clamp(Map(obj.Value.Min,obj.Min,obj.Max,0,1),0,1)local b=Clamp(Map(obj.Value.Max,obj.Min,obj.Max,0,1),0,1)fill.Position,fill.Size=UDim2.fromScale(a,0),UDim2.fromScale(b-a,1)
				k1.Position,k2.Position=UDim2.fromScale(a,0.5),UDim2.fromScale(b,0.5)vl.Text=Fmt(obj.Value.Min).." - "..Fmt(obj.Value.Max)
		end function obj:SetValue(v,silent)
				if type(v)~="table"then return end local a,b=tonumber(v.Min or v[1]),tonumber(v.Max or v[2])if not (a and b)then return end
				a,b=Clamp(Round(a,info.Rounding),self.Min,self.Max),Clamp(Round(b,info.Rounding),self.Min,self.Max)if a>b then a,b=b,a end self.Value={Min=a,Max=b}Render()
				if silent then if idx then Lib.Flags[idx]=self.Value end else self:_Fire()end
		end
		hit.InputBegan:Connect(function (input)if info.Disabled or not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch LockScroll(row,
		true)local function Ratio(pos)return Clamp((pos.X-track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1)end local r=Ratio(Pointer(input))local ra,
		rb=Map(obj.Value.Min,obj.Min,obj.Max,0,1),Map(obj.Value.Max,obj.Min,obj.Max,0,1)local which if ra==rb then which=r<ra and "Min"or "Max"else which=(math.abs(r-ra)
		<=math.abs(r-rb))and "Min"or "Max"end local function Upd(pos)local v=Lerp(obj.Min,obj.Max,Ratio(pos))local a,b=obj.Value.Min,obj.Value.Max if which=="Min"then a=math
		.min(v,b)else b=math.max(v,a)end obj:SetValue({Min=a,Max=b})end Upd(Pointer(input))local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i==input
		then Upd(Pointer(i))end elseif i.UserInputType==Enum.UserInputType.MouseMovement then Upd(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin
		=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)if fin then LockScroll(row,false)mc:Disconnect()ec:Disconnect()end end)end)
		Render()Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddInput(idx,info)
		info=Merge({Text=idx or "Input",Default="",Placeholder="",Numeric=false,Finished=false,MaxLength=200},info)local fh=H(26)local row=self:_Row(info.Text~=""and (fh+20)or fh)
		local obj=NewObject("Input",idx,info,row,self,info.Text)obj.Value=tostring(info.Default)obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local y=0 if info.Text~=""then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})y=20
		end local field=New("Frame",{Size=UDim2.new(1,0,0,fh),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})Corner(field,5)
		Lib:_Glass(field,0.7)local stroke=Stroke(field,"Stroke",1,0.3)
		local box=New("TextBox",{Text=obj.Value,PlaceholderText=info.Placeholder,PlaceholderColor3=Lib.Theme.Dim,TextSize=13,Size=UDim2.new(1,-20,1,0),
		Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=field})
		box.Focused:Connect(function ()Tween(stroke,{Color=Lib.Theme.Accent,Transparency=0.1},0.1)end)local function Clean(t)
				if info.Numeric then t=t:gsub("[^%d%.%-]","")end return t:sub(1,info.MaxLength)
		end
		box.FocusLost:Connect(function (enter)Tween(stroke,{Color=Lib.Theme.Stroke,Transparency=0.3},0.1)if info.Finished and not enter then return end box.Text=Clean(box.Text)obj.
		Value=box.Text obj:_Fire()end)
		if not info.Finished then
				box:GetPropertyChangedSignal("Text"):Connect(function ()if not box:IsFocused()then return end local c=Clean(box.Text)if c~=box.Text then box.Text=c return end obj.Value=c obj:_Fire()end)
		end function obj:SetValue(v,silent)
				v=tostring(v or "")self.Value=v box.Text=v if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddTextArea(idx,info)
		info=Merge({Text=idx or "Text",Default="",Placeholder="",Height=80,MaxLength=2000},info)local y=info.Text~=""and 20 or 0 local row=self:_Row(info.Height+y)
		local obj=NewObject("Input",idx,info,row,self,info.Text)obj.Value=tostring(info.Default)obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end if info.Text~=""then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})
		end local field=New("Frame",{Size=UDim2.new(1,0,0,info.Height),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})Corner(field,5)
		Lib:_Glass(field,0.7)local stroke=Stroke(field,"Stroke",1,0.3)
		local box=New("TextBox",{Text=obj.Value,PlaceholderText=info.Placeholder,PlaceholderColor3=Lib.Theme.Dim,TextSize=13,Size=UDim2.new(1,-20,1,-14),
		Position=UDim2.fromOffset(10,7),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,MultiLine=true,TextWrapped=true,ClipsDescendants=true,Parent=field})
		box.Focused:Connect(function ()Tween(stroke,{Color=Lib.Theme.Accent,Transparency=0.1},0.1)end)
		box.FocusLost:Connect(function ()Tween(stroke,{Color=Lib.Theme.Stroke,Transparency=0.3},0.1)box.Text=box.Text:sub(1,info.MaxLength)obj.Value=box.Text obj:_Fire()end)
		function obj:SetValue(v,silent)
				v=tostring(v or "")self.Value=v box.Text=v if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end return obj
end function Elements:AddDropdown(idx,info)
		info=Merge({Text=idx or "Dropdown",Values={},Default=nil,Multi=false,AllowNull=false,MaxVisible=7,Searchable=nil,Placeholder="Select...",SpecialType=nil,
		ExcludeLocalPlayer=false,Disabled=false},info)
		local hasText=info.Text~=""local fh=H(26)local row=self:_Row(hasText and (fh+20)or fh)local obj=NewObject("Dropdown",idx,info,row,self,info.Text)local function PlayerValues()
				local out={}for _,p in ipairs(Players:GetPlayers())do
						if not (info.ExcludeLocalPlayer and p==LocalPlayer)then table.insert(out,p.Name)end
				end table.sort(out)return out
		end obj.Values=info.SpecialType=="Player"and PlayerValues()or info.Values if info.Searchable==nil then info.Searchable=info.SpecialType=="Player"or #obj.Values>7 end
		local function InitValue()
				local def=info.Default if info.Multi then
						local t={}if type(def)=="table"then
								for k,v in pairs(def)do
										if type(k)=="number"then t[type(v)=="number"and obj.Values[v]or v]=true elseif v then t[k]=true end
								end
						elseif type(def)=="string"then t[def]=true elseif type(def)=="number"and obj.Values[def]then t[obj.Values[def]]=true end return t
				end if type(def)=="number"then return obj.Values[def]end if type(def)=="string"then return def end if info.AllowNull then return nil end return obj.Values[1]
		end obj.Value=InitValue()if info.Multi then
				obj._def={}for k,v in pairs(obj.Value)do obj._def[k]=v end
		else
				obj._def=obj.Value
		end if idx then Lib.Flags[idx]=obj.Value end local y=0 if hasText then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})y=20
		end local field=New("TextButton",{Name="Field",Text="",Size=UDim2.new(1,0,0,fh),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(field,5)Lib:_Glass(field,0.7)local fieldStroke=Stroke(field,"Stroke",1,0.3)
		local valueLabel=New("TextLabel",{Text="",TextSize=13,Size=UDim2.new(1,-34,1,0),Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=field})
		local chevron=Lib.Icon("chevron-down",14,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Parent=field},"v")local function DisplayText()
				if info.Multi then
						local picked={}for _,v in ipairs(obj.Values)do if obj.Value[v]then table.insert(picked,v)end end if #picked==0 then return info.Placeholder,true end
						if #picked<=2 then return table.concat(picked,", "),false end return #picked.." selected",false
				end if obj.Value==nil then return info.Placeholder,true end return tostring(obj.Value),false
		end local panel=InlinePanel(row)local pf=panel.Frame local optH=H(26)local searchH=info.Searchable and 34 or 0 local search if info.Searchable then
				local sb=New("Frame",{Size=UDim2.new(1,-12,0,24),Position=UDim2.fromOffset(6,5),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=pf})Corner(sb,4)
				search=New("TextBox",{Text="",PlaceholderText="Search...",PlaceholderColor3=Lib.Theme.Dim,TextSize=12,Size=UDim2.new(1,-16,1,0),Position=UDim2.fromOffset(8,0),
				TextXAlignment=LEFT,Parent=sb})
		end local scroll=New("ScrollingFrame",{Size=UDim2.new(1,-8,1,-(8+searchH)),Position=UDim2.fromOffset(4,4+searchH),AutomaticCanvasSize=Y,ScrollBarThickness=2,Parent=pf})List(scroll,2)
		local buttons={}local function IsSelected(v)if info.Multi then return obj.Value[v]==true end return obj.Value==v end local function PanelH()
				local count=0 for _,b in ipairs(buttons)do if b.Visible then count=count+1 end end return math.min(math.max(count,1),info.MaxVisible)*(optH+2)+8+searchH
		end local function Style(open)
				Tween(fieldStroke,{Color=open and Lib.Theme.Accent or Lib.Theme.Stroke,Transparency=open and 0.1 or 0.3},0.1)Tween(chevron,{Rotation=open and 180 or 0},0.12)
		end local function Select(v)
				if info.Multi then
						obj.Value[v]=(not obj.Value[v])or nil obj:_Refresh()obj:_Fire()
				else
						if obj.Value==v and info.AllowNull then obj.Value=nil else obj.Value=v end obj:_Refresh()obj:_Fire()obj:Close()
				end
		end local function BuildButtons()
				for _,b in ipairs(buttons)do b:Destroy()end buttons={}for i,v in ipairs(obj.Values)do
						local b=New("TextButton",{Name=tostring(v),Text="",Size=UDim2.new(1,0,0,optH),BackgroundTransparency=1,LayoutOrder=i,Theme={BackgroundColor3="Field"},Parent=scroll})Corner(b,4)
						New("TextLabel",{Name="T",Text=tostring(v),TextSize=13,Size=UDim2.new(1,-40,1,0),Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,
						TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=b})
						if info.Multi then
								local box=New("Frame",{Name="Mark",Size=UDim2.fromOffset(13,13),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-9,0.5,0),BackgroundTransparency=0,
								Theme={BackgroundColor3="Field"},Parent=b})
								Corner(box,3)Stroke(box,"Stroke",1,0.2)
								New("TextLabel",{Name="Tick",Text="✓",Font=Enum.Font.GothamBold,TextSize=10,Size=UDim2.fromScale(1,1),TextTransparency=1,Theme={TextColor3="OnAccent"},Parent=box})
						else
								local dot=New("Frame",{Name="Mark",Size=UDim2.fromOffset(6,6),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-11,0.5,0),BackgroundTransparency=1,
								Theme={BackgroundColor3="Accent"},Parent=b})
								Corner(dot,3)
						end b.MouseEnter:Connect(function ()if not IsSelected(v)then Tween(b,{BackgroundTransparency=0.4},0.06)end end)
						b.MouseLeave:Connect(function ()if not IsSelected(v)then Tween(b,{BackgroundTransparency=1},0.06)end end)Press(b,function ()Select(v)end)table.insert(buttons,b)
				end obj:_Refresh()
		end if search then
				search:GetPropertyChangedSignal("Text"):Connect(function ()local q=search.Text:lower()for _,b in ipairs(buttons)do b.Visible=q==""or b.Name:lower():find(q,1,
				true)~=nil end panel:Resize(PanelH())end)
		end function obj:_Refresh()
				local t,empty=DisplayText()valueLabel.Text=t valueLabel.TextColor3=empty and Lib.Theme.Dim or Lib.Theme.Text for i,b in ipairs(buttons)do
						local v=obj.Values[i]local sel=IsSelected(v)b.BackgroundTransparency=sel and 0.5 or 1 local tl=b:FindFirstChild("T")
						if tl then tl.TextColor3=sel and Lib.Theme.Text or Lib.Theme.SubText end local m=b:FindFirstChild("Mark")if m then
								if info.Multi then
										m.BackgroundColor3=sel and Lib.Theme.Accent or Lib.Theme.Field local tk=m:FindFirstChild("Tick")if tk then tk.TextTransparency=sel and 0 or 1 end
								else
										m.BackgroundTransparency=sel and 0 or 1
								end
						end
				end
		end function obj:Open()
				if info.Disabled or panel.Open then return end BuildButtons()if search then search.Text=""end panel:Set(true,PanelH())Style(true)
		end function obj:Close()
				if not panel.Open then return end panel:Set(false)Style(false)
		end function obj:SetValue(v,silent)
				if info.Multi then
						local t={}if type(v)=="table"then
								for k,val in pairs(v)do if type(k)=="number"then t[val]=true elseif val then t[k]=true end end
						end self.Value=t
				else
						self.Value=v
				end self:_Refresh()if silent then if idx then Lib.Flags[idx]=self.Value end else self:_Fire()end
		end function obj:SetValues(values)
				self.Values=values if info.Multi then
						for k in pairs(self.Value)do if not IndexOf(values,k)then self.Value[k]=nil end end
				elseif self.Value~=nil and not IndexOf(values,self.Value)then
						self.Value=(not info.AllowNull)and values[1]or nil
				end self:_Refresh()if panel.Open then BuildButtons()panel:Resize(PanelH())end
		end function obj:GetActive()
				local out={}if info.Multi then for _,v in ipairs(self.Values)do if self.Value[v]then table.insert(out,v)end end end return out
		end function obj:SetDisabled(s)info.Disabled=s valueLabel.TextTransparency=s and 0.6 or 0 end field.Activated:Connect(function ()if panel.Open then obj:Close()else obj:Open()end end)
		field.MouseEnter:Connect(function ()if not panel.Open then Tween(field,{BackgroundColor3=Lib.Theme.FieldHover},0.08)end end)
		field.MouseLeave:Connect(function ()Tween(field,{BackgroundColor3=Lib.Theme.Field},0.1)end)if info.SpecialType=="Player"then
				local function Update()obj:SetValues(PlayerValues())end Lib:Connect(Players.PlayerAdded,Update)Lib:Connect(Players.PlayerRemoving,function ()task.defer(Update)end)
		end obj:_Refresh()Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddSegmented(idx,info)
		info=Merge({Text=idx or "Segmented",Values={},Default=1,Disabled=false},info)local hasText=info.Text~=""local fh=H(26)local row=self:_Row(hasText and (fh+20)or fh)
		local obj=NewObject("Segmented",idx,info,row,self,info.Text)obj.Values=info.Values obj.Value=type(info.Default)=="number"and obj.Values[info.Default]or info.Default or obj.Values[1]
		obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local y=0 if hasText then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})y=20
		end local bar=New("Frame",{Size=UDim2.new(1,0,0,fh),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(bar,5)Stroke(bar,"Stroke",1,0.3)Lib:_Glass(bar,0.7)local n=math.max(#obj.Values,1)
		local sel=New("Frame",{Size=UDim2.new(1/n,-4,1,-4),Position=UDim2.new(0,2,0,2),BackgroundTransparency=0.8,Theme={BackgroundColor3="Accent"},Parent=bar})Corner(sel,4)local buttons={}
		local function Render()
				local i=IndexOf(obj.Values,obj.Value)or 1 Tween(sel,{Position=UDim2.new((i-1)/n,2,0,2)},0.14,Enum.EasingStyle.Quint)
				for j,b in ipairs(buttons)do Tween(b,{TextColor3=(j==i)and Lib.Theme.Text or Lib.Theme.SubText},0.12)end
		end for i,v in ipairs(obj.Values)do
				local b=New("TextButton",{Text=tostring(v),TextSize=12,Size=UDim2.new(1/n,0,1,0),Position=UDim2.new((i-1)/n,0,0,0),ZIndex=2,
				TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=bar})
				Pad(b,4,0,4,0)b.Activated:Connect(function ()if not info.Disabled then obj:SetValue(v)end end)buttons[i]=b
		end function obj:SetValue(v,silent)
				if not IndexOf(self.Values,v)or self.Value==v then return end self.Value=v Render()if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetDisabled(s)info.Disabled=s end task.defer(Render)Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddStat(idx,info)
		info=Merge({Text=idx or "Stat",Default="-"},info)local row=self:_Row(H(20))local obj=NewObject("Stat",idx,info,row,self,info.Text)obj.Value=info.Default
		New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(0.42,0,1,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=row})
		local v=New("TextLabel",{Text=tostring(obj.Value),TextSize=13,Size=UDim2.new(0.58,0,1,0),Position=UDim2.fromScale(0.42,0),TextXAlignment=RIGHT,
		TextTruncate=Enum.TextTruncate.AtEnd,Parent=row})
		function obj:SetValue(val,color)self.Value=val v.Text=tostring(val)v.TextColor3=color or Lib.Theme.Text end return obj
end function Elements:AddProgress(idx,info)
		info=Merge({Text=idx or "Progress",Min=0,Max=100,Default=0,Suffix="%",Rounding=0},info)local row=self:_Row(H(30))local obj=NewObject("Progress",idx,info,row,self,info.Text)
		obj.Value=Clamp(info.Default,info.Min,info.Max)New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-60,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})
		local vl=New("TextLabel",{Text="",TextSize=12,Size=UDim2.fromOffset(60,16),AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),TextXAlignment=RIGHT,Parent=row})
		local back=New("Frame",{Size=UDim2.new(1,0,0,4),Position=UDim2.new(0,0,1,-6),Theme={BackgroundColor3="Field"},Parent=row})Corner(back,2)
		local fill=New("Frame",{Size=UDim2.fromScale(0,1),Theme={BackgroundColor3="Accent"},Parent=back})Corner(fill,2)local function Render()
				Tween(fill,{Size=UDim2.fromScale(Clamp(Map(obj.Value,info.Min,info.Max,0,1),0,1),1)},0.2)
				vl.Text=(info.Rounding>0 and string.format("%."..info.Rounding.."f",obj.Value)or tostring(math.floor(obj.Value+0.5)))..info.Suffix
		end function obj:SetValue(v)self.Value=Clamp(tonumber(v)or self.Value,info.Min,info.Max)Render()end Render()return obj
end function Elements:AddLog(idx,info)
		info=Merge({Text="",Height=110,MaxLines=100},info)local row=self:_Row(info.Height)local obj=NewObject("Log",idx,info,row,self,info.Text~=""and info.Text or nil)
		local scroll=New("ScrollingFrame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,AutomaticCanvasSize=Y,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(scroll,5)Stroke(scroll,"Stroke",1,0.3)List(scroll,1)Pad(scroll,8,6,8,6)Lib:_Glass(scroll,0.7)local count=0 local colors={info="SubText",good="Good",warn="Warn",bad="Bad"}
		function obj:Log(text,kind)
				count=count+1
				local l=New("TextLabel",{Text=os.date("%H:%M:%S").." "..tostring(text),TextSize=11,Size=UDim2.new(1,0,0,13),TextXAlignment=LEFT,
				TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=count,Theme={TextColor3=colors[kind or "info"]or "SubText"},Parent=scroll})
				Wrap(l,nil,nil,13)local kids={}for _,c in ipairs(scroll:GetChildren())do if c:IsA("TextLabel")then table.insert(kids,c)end end
				if #kids>info.MaxLines then table.sort(kids,function (a,b)return a.LayoutOrder<b.LayoutOrder end)kids[1]:Destroy()end task.defer(function ()scroll.CanvasPosition=Vector2.new(0,1e6)end)
		end function obj:Clear()for _,c in ipairs(scroll:GetChildren())do if c:IsA("TextLabel")then c:Destroy()end end end return obj
end function Elements:AddAvatar3D(height)
		local S=height or 160 local row=self:_Row(S)Static(self,row)local sub=self.Groupbox.Sub
		local holder=New("Frame",{Name="Avatar3D",Size=UDim2.fromScale(1,1),BackgroundTransparency=0,ClipsDescendants=true,Theme={BackgroundColor3="Surface"},Parent=row})
		Corner(holder,8)Stroke(holder,"Stroke",1,0.3)
		local vp=New("ViewportFrame",{Size=UDim2.fromOffset(S,S),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,
		Ambient=Color3.fromRGB(165,165,178),LightColor=Color3.fromRGB(255,244,230),LightDirection=Vector3.new(-0.4,-0.6,-0.7),Parent=holder})
		local cam=Instance.new("Camera")cam.FieldOfView=30 cam.Parent=vp vp.CurrentCamera=cam
		local msg=New("TextLabel",{Text="Loading avatar...",TextSize=11,Size=UDim2.fromScale(1,1),Theme={TextColor3="Dim"},Parent=holder})
		local hint=New("TextLabel",{Text="drag to rotate",TextSize=10,AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-5),Size=UDim2.new(1,0,0,12),ZIndex=4,
		Theme={TextColor3="Dim"},Parent=holder})
		task.delay(4,function ()if hint.Parent then Tween(hint,{TextTransparency=1},0.6)end end)local st={model=nil,angle=0.35,base=0,vel=0,dist=10,drag=false,idle=0}local function Build()
				if st.model then st.model:Destroy()st.model=nil end local char=LocalPlayer.Character
				if not (char and char:FindFirstChild("HumanoidRootPart"))then msg.Text="Loading avatar..."msg.Visible=true return end local clone=CloneChar(char)
				if not clone then msg.Text="Preview unavailable"msg.Visible=true return end for _,d in ipairs(clone:GetDescendants())do
						if d:IsA("BaseScript")or d:IsA("Sound")or d:IsA("Highlight")or d:IsA("BillboardGui")or d:IsA("SurfaceGui")or d:IsA("ForceField")
								or d:IsA("ParticleEmitter")or d:IsA("Fire")or d:IsA("Smoke")or d:IsA("Sparkles")or d:IsA("Beam")or d:IsA("Trail")then
								d:Destroy()
						elseif d:IsA("BasePart")then
								d.Anchored,d.CanCollide,d.Massless=true,false,true
						end
				end local hum=clone:FindFirstChildOfClass("Humanoid")if hum then
						hum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None hum.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff
				end clone.Parent=vp local cf,size=clone:GetBoundingBox()local croot=clone:FindFirstChild("HumanoidRootPart")local look=croot and croot.CFrame.LookVector or Vector3.new(0,0,-1)
				st.base=math.atan2(look.X,look.Z)clone:PivotTo(CFrame.new(-cf.Position)*clone:GetPivot())st.dist=((size.Y/0.8)/2)/math.tan(math.rad(cam.FieldOfView)/2)+size.Z/2 st.model=clone
				msg.Visible=false
		end Build()Lib:Connect(LocalPlayer.CharacterAdded,function ()task.wait(1.5)if holder.Parent then Build()end end)
		task.delay(2,function ()if holder.Parent and not st.model then Build()end end)local hit=New("TextButton",{Text="",Size=UDim2.fromScale(1,1),ZIndex=5,Parent=holder})
		hit.InputBegan:Connect(function (input)if not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch LockScroll(hit,
		true)st.drag=true if hint.TextTransparency<1 then Tween(hint,{TextTransparency=1},0.3)end local last,lastT=Pointer(input).X,os.clock()local mc,
		ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i~=input then return end elseif i.UserInputType~=Enum.UserInputType.MouseMovement then return end local x,t=Pointer(i).X,
		os.clock()local d=(x-last)/math.max(Lib.Scale,0.01)*0.014 st.angle=st.angle-d st.vel=Lerp(st.vel,Clamp(-d/math.max(t-lastT,1/240),-10,10),0.4)last,
		lastT=x,t end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)if not fin then return end mc
		:Disconnect()ec:Disconnect()LockScroll(hit,false)st.drag=false if os.clock()-lastT>0.08 then st.vel=0 end st.idle=os.clock()+2 end)end)
		Lib:Connect(RunService.RenderStepped,function (dt)if not holder.Parent or not st.model then return end local w=Lib.MainWindow if not (Lib.Visible and sub.Frame.Visible and sub.Tab.Scroll.
		Visible and not (w and w.Minimized))then return end if not st.drag then st.angle=st.angle+st.vel*dt st.vel=st.vel*math.exp(-dt*3.5)if os.clock()>st.idle then st.angle=st
		.angle+0.55*dt end end local a=st.angle+st.base cam.CFrame=CFrame.lookAt(Vector3.new(math.sin(a),0.06,math.cos(a))*st.dist,Vector3.zero)end)
		return row
end local function DragArea(frame,fn,guard)
		frame.Active=true
		frame.InputBegan:Connect(function (input)if not IsPress(input)then return end if guard and not guard()then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch LockScroll(
		frame,true)local function Update(pos)local p,s=frame.AbsolutePosition,frame.AbsoluteSize fn(Clamp((pos.X-p.X)/math.max(s.X,1),0,1),Clamp((pos.Y-p.Y)/math.
		max(s.Y,1),0,1))end Update(Pointer(input))local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i==input then Update(Pointer(i))end elseif i.UserInputType
		==Enum.UserInputType.MouseMovement then Update(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.
		UserInputType.MouseButton1)if fin then mc:Disconnect()ec:Disconnect()LockScroll(frame,false)end end)end)
end
local Rainbow=ColorSequence.new({ColorSequenceKeypoint.new(0.00,Color3.fromHSV(0.00,1,1)),ColorSequenceKeypoint.new(0.17,Color3.fromHSV(0.17,1,1)),
ColorSequenceKeypoint.new(0.33,Color3.fromHSV(0.33,1,1)),ColorSequenceKeypoint.new(0.50,Color3.fromHSV(0.50,1,1)),ColorSequenceKeypoint.new(0.67,Color3.fromHSV(0.67,1,
1)),ColorSequenceKeypoint.new(0.83,Color3.fromHSV(0.83,1,1)),ColorSequenceKeypoint.new(1.00,Color3.fromHSV(1.00,1,1)),})
STAGE.Lib__CreateColorPicker_1=function (self,owner,idx,info)
		info=Merge({Default=Color3.new(1,1,1),Transparency=nil,Rainbow=true},info)local holder=AddonHolder(owner)local picker=NewObject("ColorPicker",idx,info,owner.Row)
		picker.Hue,picker.Sat,picker.Vib=info.Default:ToHSV()picker.Value,picker.Transparency,picker.RainbowOn=info.Default,info.Transparency,false picker._def=info.Default
		if idx then Lib.Flags[idx]=picker.Value end
		local swatch=New("TextButton",{Text="",Size=UDim2.fromOffset(Lib.Touch and 30 or 24,Lib.Touch and 18 or 14),BackgroundTransparency=0,BackgroundColor3=picker.Value,
		LayoutOrder=#holder:GetChildren(),Parent=holder})
		Corner(swatch,3)local swStroke=Stroke(swatch,"Stroke",1)local hasAlpha=info.Transparency~=nil local svH=110 local height=8+svH+8+12+8+(hasAlpha and 20 or 0)+24+10
		local panel=InlinePanel(owner.Row)local popup=panel.Frame local function Hit(parent)return New("TextButton",{Text="",Size=UDim2.fromScale(1,1),ZIndex=5,Parent=parent})end
		local sv=New("Frame",{Size=UDim2.new(1,-16,0,svH),Position=UDim2.fromOffset(8,8),BackgroundTransparency=0,BackgroundColor3=Color3.fromHSV(picker.Hue,1,1),Parent=popup})Corner(sv,4)
		local white=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,BackgroundColor3=WHITE,ZIndex=2,Parent=sv})Corner(white,4)
		New("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}),Parent=white})
		local black=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,BackgroundColor3=Color3.new(0,0,0),ZIndex=3,Parent=sv})Corner(black,4)
		New("UIGradient",{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}),Parent=black})
		local svMarker=New("Frame",{Size=UDim2.fromOffset(10,10),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ZIndex=4,Parent=sv})Corner(svMarker,5)Stroke(svMarker,"Text",2)
		local svHit=Hit(sv)local hueBar=New("Frame",{Size=UDim2.new(1,-16,0,12),Position=UDim2.fromOffset(8,8+svH+8),BackgroundTransparency=0,BackgroundColor3=WHITE,Parent=popup})Corner(hueBar,3)
		New("UIGradient",{Color=Rainbow,Parent=hueBar})
		local hueMarker=New("Frame",{Size=UDim2.fromOffset(4,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),BackgroundTransparency=0,BackgroundColor3=WHITE,
		ZIndex=4,Parent=hueBar})
		Corner(hueMarker,2)Stroke(hueMarker,"Bg",1)local hueHit=Hit(hueBar)local nextY=8+svH+8+12+8 local alphaBar,alphaMarker,alphaHit if hasAlpha then
				alphaBar=New("Frame",{Size=UDim2.new(1,-16,0,12),Position=UDim2.fromOffset(8,nextY),BackgroundTransparency=0,BackgroundColor3=picker.Value,Parent=popup})Corner(alphaBar,3)
				New("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}),Parent=alphaBar})
				alphaMarker=New("Frame",{Size=UDim2.fromOffset(4,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),BackgroundTransparency=0,BackgroundColor3=WHITE,
				ZIndex=4,Parent=alphaBar})
				Corner(alphaMarker,2)Stroke(alphaMarker,"Bg",1)alphaHit=Hit(alphaBar)nextY=nextY+20
		end
		local hexBox=New("TextBox",{Text="",PlaceholderText="HEX",TextSize=12,Size=UDim2.new(1,-(16+(info.Rainbow and 74 or 0)),0,24),Position=UDim2.fromOffset(8,nextY),
		BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=popup})
		Corner(hexBox,4)Stroke(hexBox,"Stroke",1,0.3)
		local rbBtn=New("TextButton",{Text="Rainbow",TextSize=11,Size=UDim2.fromOffset(66,24),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,nextY),
		BackgroundTransparency=0,Visible=info.Rainbow,Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=popup})
		Corner(rbBtn,4)local rbStroke=Stroke(rbBtn,"Stroke",1,0.3)local function Display()
				picker.Value=Color3.fromHSV(picker.Hue,picker.Sat,picker.Vib)swatch.BackgroundColor3=picker.Value sv.BackgroundColor3=Color3.fromHSV(picker.Hue,1,1)
				svMarker.Position=UDim2.fromScale(picker.Sat,1-picker.Vib)hueMarker.Position=UDim2.fromScale(picker.Hue,0.5)if hexBox~=UIS:GetFocusedTextBox()then hexBox.Text="#"..ToHex(picker.Value)end
				if alphaBar then alphaBar.BackgroundColor3=picker.Value alphaMarker.Position=UDim2.fromScale(picker.Transparency,0.5)end
				rbStroke.Color=picker.RainbowOn and Lib.Theme.Accent or Lib.Theme.Stroke
		end picker._Display=Display function picker:SetValue(color,transparency,silent)
				if typeof(color)~="Color3"then return end local h,s,v=color:ToHSV()if transparency~=nil and hasAlpha then self.Transparency=transparency end self.Hue,self.Sat,self.Vib=h,s,v Display()
				if silent then if idx then Lib.Flags[idx]=self.Value end else self:_Fire(self.Transparency)end
		end function picker:SetRainbow(s)
				self.RainbowOn=s and true or false Lib.Rainbows[self]=self.RainbowOn or nil Display()
		end DragArea(svHit,function (x,y)picker.Sat,picker.Vib=x,1-y Display()picker:_Fire(picker.Transparency)end)
		DragArea(hueHit,function (x)picker.Hue=x if picker.RainbowOn then picker:SetRainbow(false)end Display()picker:_Fire(picker.Transparency)end)
		if alphaHit then DragArea(alphaHit,function (x)picker.Transparency=x Display()picker:_Fire(picker.Transparency)end)end
		hexBox.FocusLost:Connect(function ()local c=FromHex(hexBox.Text)if c then picker:SetValue(c)else Display()end end)
		rbBtn.Activated:Connect(function ()picker:SetRainbow(not picker.RainbowOn)end)function picker:Close()
				if not panel.Open then return end panel:Set(false)swStroke.Color=Lib.Theme.Stroke
		end function picker:Open()
				if panel.Open then return end panel:Set(true,height)swStroke.Color=Lib.Theme.Accent
		end swatch.Activated:Connect(function ()if panel.Open then picker:Close()else picker:Open()end end)Display()return picker
end Lib._CreateColorPicker=STAGE.Lib__CreateColorPicker_1 local KeyModes={"Always","Toggle","Hold"}function Lib:_CreateKeyPicker(owner,idx,info)
		info=Merge({Default="None",Mode="Toggle",SyncToggleState=false,Callback=nil,ChangedCallback=nil},info)local holder=AddonHolder(owner)local picker=NewObject("KeyPicker",idx,info,owner.Row)
		picker.Key,picker.Mode=ResolveKey(info.Default),info.Mode picker.State=(picker.Mode=="Always")picker.Title=(owner.Info and owner.Info.Text)or owner.Text or idx or "Keybind"
		picker.Value={Key=KeyName(picker.Key),Mode=picker.Mode}if idx then Lib.Flags[idx]=picker.Value end
		local button=New("TextButton",{Text="",TextSize=11,AutomaticSize=X,Size=UDim2.fromOffset(0,H(18)),BackgroundTransparency=0,LayoutOrder=100,Theme={BackgroundColor3="Field",
		TextColor3="SubText"},Parent=holder})
		Corner(button,3)Pad(button,6,0,6,0)local binding,bindConn=false,nil local function Sync()
				picker.Value={Key=KeyName(picker.Key),Mode=picker.Mode}if idx then Lib.Flags[idx]=picker.Value end button.Text=binding and "..."or KeyName(picker.Key)
				button.TextColor3=binding and Lib.Theme.Accent or Lib.Theme.SubText
		end function picker:GetState()if self.Mode=="Always"then return true end return self.State end function picker:SetState(state,silent)
				self.State=state and true or false if info.SyncToggleState and owner.Type=="Toggle"then owner:SetValue(self.State)end
				if not silent then Safe(info.Callback,self.State)self.Changed:Fire(self.State)end
		end function picker:SetValue(data,silent)
				if type(data)=="table"then
						self.Key=ResolveKey(data.Key or data[1])self.Mode=data.Mode or data[2]or self.Mode
				else
						self.Key=ResolveKey(data)
				end if self.Mode=="Always"then self.State=true elseif self.Mode=="Hold"then self.State=false end Sync()if not silent then Safe(info.ChangedCallback,self.Key)end
		end function picker:SetMode(mode)
				if not IndexOf(KeyModes,mode)then return end self.Mode=mode self.State=(mode=="Always")Sync()Safe(info.ChangedCallback,self.Key)
		end local pinnable=picker.Index~=nil local MENU_W=100 local menuH=(#KeyModes+(pinnable and 1 or 0))*H(26)+6
		local menu=Sink(New("Frame",{Visible=false,Size=UDim2.fromOffset(MENU_W,menuH),BackgroundTransparency=0,ZIndex=80,Theme={BackgroundColor3="Surface"},Parent=Lib.Overlay}))
		Corner(menu,6)Stroke(menu,"Stroke",1,0)List(menu,0)Pad(menu,3,3,3,3)New("UIScale",{Scale=Lib.Scale,Parent=menu})local mbtn={}for i,mode in ipairs(KeyModes)do
				local b=New("TextButton",{Text=mode,TextSize=12,Size=UDim2.new(1,0,0,H(26)),LayoutOrder=i,ZIndex=81,Theme={TextColor3="SubText"},Parent=menu})
				Press(b,function ()picker:SetMode(mode)Lib:ClosePopup()end)mbtn[mode]=b
		end local pinBtn if pinnable then
				pinBtn=New("TextButton",{Text="",TextSize=12,Size=UDim2.new(1,0,0,H(26)),LayoutOrder=#KeyModes+1,ZIndex=81,Theme={TextColor3="SubText"},Parent=menu})
				Press(pinBtn,function ()if Lib:IsPinned(picker.Index)then Lib:Unpin(picker.Index)else Lib:Pin(picker)end Lib:ClosePopup()end)
		end local function OpenMenu()
				for mode,b in pairs(mbtn)do b.TextColor3=(picker.Mode==mode)and Lib.Theme.Accent or Lib.Theme.SubText end if pinBtn then
						local pinned=Lib:IsPinned(picker.Index)pinBtn.Text=pinned and "Unpin"or "Pin to screen"pinBtn.TextColor3=pinned and Lib.Theme.Accent or Lib.Theme.SubText
				end local pos=PlaceBelow(button,MENU_W*Lib.Scale,menuH*Lib.Scale,4,true,WinBounds())menu.Position=UDim2.fromOffset(pos.X,pos.Y)menu.UIScale.Scale=Lib.Scale menu.Visible=true
				Lib:OpenPopup(menu,function ()menu.Visible=false end,button)
		end button.MouseButton2Click:Connect(OpenMenu)
		button.InputBegan:Connect(function (input)if input.UserInputType~=Enum.UserInputType.Touch then return end local held,c=true,nil c=UIS.InputEnded:Connect(function (i)if i==input then
		held=false c:Disconnect()end end)task.delay(0.45,function ()if held then held=false OpenMenu()end end)end)
		button.Activated:Connect(function ()if binding then binding=false if bindConn then bindConn:Disconnect()bindConn=nil end Sync()return end binding=true Sync()task.wait(0.1)bindConn=UIS.
		InputBegan:Connect(function (input)local key if input.UserInputType==Enum.UserInputType.Keyboard then key=input.KeyCode elseif input.UserInputType==Enum.UserInputType.MouseButton2 or input.
		UserInputType==Enum.UserInputType.MouseButton3 then key=input.UserInputType else return end if bindConn then bindConn:Disconnect()bindConn=nil end binding=false if key==Enum.KeyCode.Escape or
		key==Enum.KeyCode.Backspace then key=nil end picker.Key=key Sync()Safe(info.ChangedCallback,key)end)end)
		table.insert(Lib.Keybinds,picker)Sync()return picker
end local function KeyMatches(p,input)
		if not p.Key then return false end if typeof(p.Key)=="EnumItem"and p.Key.EnumType==Enum.UserInputType then return input.UserInputType==p.Key end return input.KeyCode==p.Key
end
Lib:Connect(UIS.InputBegan,function (input)if UIS:GetFocusedTextBox()then return end for _,kb in ipairs(Lib.Keybinds)do if KeyMatches(kb,input)then if kb.Mode=="Toggle"then kb:
SetState(not kb.State)elseif kb.Mode=="Hold"then kb:SetState(true)end end end end)
Lib:Connect(UIS.InputEnded,function (input)for _,kb in ipairs(Lib.Keybinds)do if kb.Mode=="Hold"and KeyMatches(kb,input)then kb:SetState(false)end end end)
function Elements:AddColorPicker(idx,info)info=info or {}return self:AddLabel(info.Text or idx or "Color"):AddColorPicker(idx,info)end
function Elements:AddKeyPicker(idx,info)info=info or {}return self:AddLabel(info.Text or idx or "Keybind"):AddKeyPicker(idx,info)end STAGE.Lib_CreateWatermark_1=function (self,cfg)
		cfg=Merge({Title=nil,Logo=EXTERNAL_LOGO,Position=UDim2.new(0.5,0,0,8),ShowGame=true,ShowFPS=true,ShowPing=true},cfg)
		local frame=New("Frame",{Name="Watermark",AnchorPoint=Vector2.new(0.5,0),Position=cfg.Position,Size=UDim2.fromOffset(0,28),AutomaticSize=X,Theme={BackgroundColor3="Bg"},Parent=self.Gui})
		Corner(frame,6)Stroke(frame)Pad(frame,8,0,12,0)
		List(frame,7,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Center)
		local wmLogo=New("ImageLabel",{Image=cfg.Logo or EXTERNAL_LOGO,ImageColor3=Color3.new(1,1,1),ScaleType=Enum.ScaleType.Fit,Size=UDim2.fromOffset(18,18),LayoutOrder=1,BackgroundTransparency=0,Theme={BackgroundColor3="Surface"},Parent=frame})Corner(wmLogo,5)
		local label=New("TextLabel",{RichText=true,Text="",TextSize=12,LayoutOrder=2,AutomaticSize=X,Size=UDim2.fromOffset(0,28),Parent=frame})local gameName=""if cfg.ShowGame then
				task.spawn(function ()local ok,r=pcall(function ()return Market:GetProductInfo(game.PlaceId).Name end)gameName=ok and r or ""end)
		end local wm={Frame=frame,Enabled=true}local acc=0
		Lib:Connect(RunService.RenderStepped,function (dt)acc=acc+dt if acc<0.25 or not wm.Enabled then return end acc=0 local parts={"<b>"..(cfg.Title or Lib.Name).."</b>"}if cfg.ShowGame
		and gameName~=""then table.insert(parts,(gameName:gsub("[<>&]","")))end if cfg.ShowFPS then table.insert(parts,Lib.FPS.." fps")end if cfg.ShowPing then table.insert(parts,
		Lib:GetPing().." ms")end label.Text=table.concat(parts," <font color='#5C5F6B'>|</font> ")end)
		self:MakeDraggable(frame,frame)function wm:SetVisible(s)self.Enabled=s and true or false frame.Visible=self.Enabled end Lib.Watermark=wm return wm
end Lib.CreateWatermark=STAGE.Lib_CreateWatermark_1 STAGE.Lib_CreateKeybindList_1=function (self,cfg)
		cfg=Merge({Position=UDim2.new(0,10,0.64,0)},cfg)
		local frame=New("Frame",{Name="KeybindList",Position=cfg.Position,Size=UDim2.fromOffset(160,0),AutomaticSize=Y,Visible=false,Theme={BackgroundColor3="Bg"},Parent=self.Gui})
		Corner(frame,5)Stroke(frame)Pad(frame,10,6,10,8)List(frame,2)
		New("TextLabel",{Text="Keybinds",Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,LayoutOrder=0,Parent=frame})local lines={}local kl={Frame=frame,Enabled=true}
		local acc=0
		Lib:Connect(RunService.RenderStepped,function (dt)if not kl.Enabled then return end acc=acc+dt if acc<0.12 then return end acc=0 local n=0 local on,off=ToHex(Lib.Theme.Accent),ToHex(Lib.Theme.Dim)for _,
		kb in ipairs(Lib.Keybinds)do if kb.Key and kb.Mode~="Always"then n=n+1 local l=lines[n]if not l then l=New("TextLabel",{RichText=true,Text="",TextSize=12,
		Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,LayoutOrder=n,Parent=frame})lines[n]=l end l.Visible=true local title=(tostring(kb.Title):gsub("[<>&]",
		""))local active=kb:GetState()l.Text="<font color='#"..(active and on or off).."'>["..KeyName(kb.Key).."]</font> <font color='#"..(active and ToHex(Lib.Theme.Text)or off).."'>"
		..title.."</font>"end end for i=n+1,#lines do lines[i].Visible=false end frame.Visible=kl.Enabled and n>0 and not (Lib.MainWindow and Lib.MainWindow.Fullscreen)end)
		self:MakeDraggable(frame,frame)function kl:SetVisible(s)self.Enabled=s and true or false if not self.Enabled then frame.Visible=false end end Lib.KeybindList=kl return kl
end Lib.CreateKeybindList=STAGE.Lib_CreateKeybindList_1 do
		local holder local function GetHolder()
				if holder and holder.Parent then return holder end
				holder=New("Frame",{Name="Notifications",Size=UDim2.new(0,280,1,-20),Position=UDim2.new(1,-290,0,0),BackgroundTransparency=1,Parent=Lib.Overlay})
				List(holder,6,Enum.FillDirection.Vertical,Enum.HorizontalAlignment.Right,Enum.VerticalAlignment.Bottom)return holder
		end local Kinds={info="Accent",success="Good",error="Bad",warn="Warn"}STAGE.Lib_Notify_1=function (self,a,b,c)
				local info=type(a)=="table"and a or {Text=a,Duration=b,Type=c}info=Merge({Title=nil,Text="",Duration=4,Type="info"},info)
				if self.NotifyEnabled==false and info.Type~="error"then return end local key=Kinds[info.Type]or "Accent"local hold=GetHolder()
				local wrapper=New("Frame",{Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,ClipsDescendants=true,Parent=hold})
				local card=New("Frame",{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(300,0),Theme={BackgroundColor3="Bg"},Parent=wrapper})Corner(card,6)Stroke(card)
				local content=New("Frame",{Size=UDim2.new(1,-30,0,0),Position=UDim2.fromOffset(16,9),AutomaticSize=Y,BackgroundTransparency=1,Parent=card})List(content,2)
				if info.Title then New("TextLabel",{Text=info.Title,Font=Lib.FontBold,TextSize=13,Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,LayoutOrder=1,Parent=content})end
				local body=New("TextLabel",{Text=info.Text,TextSize=12,Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,
				Theme={TextColor3=info.Title and "SubText"or "Text"},LayoutOrder=2,Parent=content})
				Wrap(body)New("Frame",{Size=UDim2.new(0,2,1,-14),Position=UDim2.fromOffset(7,7),Theme={BackgroundColor3=key},Parent=card})
				local timer=New("Frame",{Size=UDim2.new(1,-16,0,1),AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,-2),BackgroundTransparency=0.5,Theme={BackgroundColor3=key},Parent=card})
				local function Fit()wrapper.Size=UDim2.new(1,0,0,math.max(content.AbsoluteSize.Y+22,36))end content:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)task.defer(Fit)
				Tween(card,{Position=UDim2.new()},0.3,Enum.EasingStyle.Quint)Tween(timer,{Size=UDim2.new(0,0,0,1)},info.Duration,Enum.EasingStyle.Linear)
				task.delay(info.Duration,function ()if not card.Parent then return end Tween(card,{Position=UDim2.fromOffset(300,0)},0.24,Enum.EasingStyle.Quint)task.wait(0.26)wrapper:Destroy()end)
		end Lib.Notify=STAGE.Lib_Notify_1 Lib.Toast=Lib.Notify
end function Lib:Dialog(cfg)
		cfg=Merge({Title="Confirm",Text="",Buttons={{Text="OK",Primary=true}}},cfg)
		local dim=New("TextButton",{Text="",Size=UDim2.fromScale(1,1),BackgroundTransparency=0.5,BackgroundColor3=Color3.new(0,0,0),ZIndex=100,Parent=self.Overlay})
		local card=Sink(New("Frame",{Size=UDim2.fromOffset(310,0),AutomaticSize=Y,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=101,
		Theme={BackgroundColor3="Bg"},Parent=dim}))
		Corner(card,8)Stroke(card)Pad(card,16,14,16,14)List(card,8)New("UIScale",{Scale=math.min(1,Lib.Overlay.AbsoluteSize.X/340),Parent=card})
		New("TextLabel",{Text=cfg.Title,Font=Lib.FontBold,TextSize=15,Size=UDim2.new(1,0,0,20),TextXAlignment=LEFT,LayoutOrder=1,ZIndex=102,Parent=card})
		local body=New("TextLabel",{Text=cfg.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,ZIndex=102,
		Theme={TextColor3="SubText"},Parent=card})
		Wrap(body,nil,nil,16)local extra=cfg.Extra and cfg.Extra(card)or nil local bar=New("Frame",{Size=UDim2.new(1,0,0,H(28)),BackgroundTransparency=1,LayoutOrder=4,ZIndex=102,Parent=card})
		List(bar,6,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Right,Enum.VerticalAlignment.Center)local d={}function d:Close()if dim.Parent then dim:Destroy()end end
		for i,bt in ipairs(cfg.Buttons)do
				local b=New("TextButton",{Text=bt.Text,TextSize=13,AutomaticSize=X,Size=UDim2.fromOffset(0,H(28)),BackgroundTransparency=0,LayoutOrder=i,ZIndex=103,
				Theme=bt.Primary and {BackgroundColor3="Accent",TextColor3="OnAccent"}or {BackgroundColor3="Field",TextColor3="Text"},Parent=bar})
				Corner(b,5)Pad(b,14,0,14,0)b.Activated:Connect(function ()d:Close()Safe(bt.Callback,extra and extra.Text or nil)end)
		end return d
end function Lib:Prompt(cfg,cb)
		cfg=Merge({Title="Input",Text="",Default="",Placeholder="",Confirm="OK",Cancel="Cancel"},cfg)
		return self:Dialog({Title=cfg.Title,Text=cfg.Text,Extra=function (card)local f=New("Frame",{Size=UDim2.new(1,0,0,H(28)),LayoutOrder=3,ZIndex=102,
		Theme={BackgroundColor3="Field"},Parent=card})Corner(f,5)Stroke(f,"Stroke",1,0.3)return New("TextBox",{Text=cfg.Default,PlaceholderText=cfg.Placeholder,
		PlaceholderColor3=Lib.Theme.Dim,TextSize=13,Size=UDim2.new(1,-20,1,0),Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,ZIndex=103,Parent=f})end,
		Buttons={{Text=cfg.Cancel},{Text=cfg.Confirm,Primary=true,Callback=function (t)Safe(cb,t or "")end}}})
end local function CPath(n)return Lib.ConfigFolder.."/configs/"..n..".json"end function Lib:SerializeConfig()
		local data={}for idx,obj in pairs(self.Options)do
				if not (obj.Info and obj.Info.IgnoreConfig)and not tostring(idx):find("^__")then
						local t=obj.Type if t=="Toggle"or t=="Slider"or t=="Input"or t=="Segmented"then
								data[idx]={Type=t,Value=obj.Value}
						elseif t=="Range"then
								data[idx]={Type=t,Min=obj.Value.Min,Max=obj.Value.Max}
						elseif t=="Dropdown"then
								local v=obj.Value if obj.Info.Multi then
										local l={}for _,n in ipairs(obj.Values)do if v[n]then table.insert(l,n)end end v=l
								end data[idx]={Type=t,Value=v}
						elseif t=="ColorPicker"then
								data[idx]={Type=t,R=obj.Value.R,G=obj.Value.G,B=obj.Value.B,Transparency=obj.Transparency,Rainbow=obj.RainbowOn}
						elseif t=="KeyPicker"then
								data[idx]={Type=t,Key=KeyName(obj.Key),Mode=obj.Mode}
						end
				end
		end
		local mk=self.Options.__MenuKey
		local mkName=(mk and KeyName(mk.Key))or (self.ToggleKey and self.ToggleKey.Name)or "RightShift"
		data["MenuKeybind"]={Type="KeyPicker",Key=mkName,Mode="Always"}
		return data
end function Lib:ApplyConfig(data)
		local mkSaved=data["MenuKeybind"]or data["__MenuKey"]
		if type(mkSaved)=="table"and mkSaved.Key then
				local kStr=tostring(mkSaved.Key):gsub("^Enum%.KeyCode%.","")
				local okKc,kc=pcall(function ()return Enum.KeyCode[kStr]end)
				if okKc and kc then
						self.ToggleKey=kc self.MenuKeybind=tostring(kc)
						self.Flags["MenuKeybind"]={Mode="Toggle",Key=tostring(kc),Toggled=false}
						if self.Options.__MenuKey and self.Options.__MenuKey.SetValue then pcall(function ()self.Options.__MenuKey:SetValue({Key=kStr,Mode="Always"})end)end
				end
		end
		for idx,saved in pairs(data)do
				local obj=self.Options[idx]if obj and obj.Type==saved.Type then
						pcall(function ()local t=obj.Type if t=="Dropdown"then if saved.Value==nil and not obj.Info.AllowNull then return end obj:SetValue(saved.Value)elseif t=="Toggle"or t=="Slider"or t
						=="Input"or t=="Segmented"then obj:SetValue(saved.Value)elseif t=="Range"then obj:SetValue({Min=saved.Min,Max=saved.Max})elseif t=="ColorPicker"then obj:SetValue(Color3.
						new(saved.R,saved.G,saved.B),saved.Transparency)obj:SetRainbow(saved.Rainbow)elseif t=="KeyPicker"then obj:SetValue({Key=saved.Key,Mode=saved.Mode})end end)
				end
		end
end function Lib:ResetAll()
		for idx,obj in pairs(self.Options)do
				if obj._def~=nil and not (obj.Info and obj.Info.IgnoreConfig)and not tostring(idx):find("^__")then
						pcall(function ()if obj.Type=="ColorPicker"then obj:SetRainbow(false)obj:SetValue(obj._def)else obj:SetValue(obj._def)end end)
				end
		end
-- SECTION 7 - PERSISTENCE: CONFIGS, AUTOLOAD, PINS
end function Lib:SaveConfig(name)
		if not self.HasFS then return false,"Your executor has no file functions."end name=Sanitize(name or "")if name==""then return false,"Config name is empty."end Ensure()
		local ok,err=pcall(function ()writefile(CPath(name),HttpService:JSONEncode(self:SerializeConfig()))end)if not ok then return false,tostring(err)end return true
end function Lib:LoadConfig(name)
		if not self.HasFS then return false,"Your executor has no file functions."end name=Sanitize(name or "")
		local ok,content=pcall(function ()if isfile(CPath(name))then return readfile(CPath(name))end end)if not ok or not content then return false,"Config not found."end
		local dec,data=pcall(HttpService.JSONDecode,HttpService,content)if not dec or type(data)~="table"then return false,"Config file is corrupted."end self:ApplyConfig(data)return true
end function Lib:DeleteConfig(name)
		if not self.HasFS or type(delfile)~="function"then return false end name=Sanitize(name or "")return pcall(function ()if isfile(CPath(name))then delfile(CPath(name))end end)
end function Lib:ListConfigs()
		local out={}if not self.HasFS then return out end Ensure()local ok,files=pcall(listfiles,self.ConfigFolder.."/configs")if ok and files then
				for _,p in ipairs(files)do
						local n=tostring(p):match("([^/\\]+)%.json$")if n then table.insert(out,n)end
				end
		end table.sort(out)return out
end Lib.Pins={}do
		local PinCfg={Show=true,Lock=false,Size=40,Opacity=0.45}local PinPos={}local loaded,saveQueued=false,false local function PinFile()return Lib.ConfigFolder.."/pins.json"end
		local function ReadPins()
				if loaded then return end loaded=true if not Lib.HasFS then return end
				pcall(function ()if not isfile(PinFile())then return end local d=HttpService:JSONDecode(readfile(PinFile()))if type(d.cfg)=="table"then for k,v in pairs(PinCfg)do if type(d.
				cfg[k])==type(v)then PinCfg[k]=d.cfg[k]end end PinCfg.Size=math.clamp(PinCfg.Size,28,72)PinCfg.Opacity=math.clamp(PinCfg.Opacity,0.1,1)end if type(d.pins)==
				"table"then for id,p in pairs(d.pins)do if type(p)=="table"and tonumber(p.x)and tonumber(p.y)then PinPos[id]={x=tonumber(p.x),y=tonumber(p.y)}end end end end)
		end function Lib:_SavePins()
				if not self.HasFS or saveQueued then return end saveQueued=true
				task.delay(0.4,function ()saveQueued=false pcall(function ()Ensure()writefile(PinFile(),HttpService:JSONEncode({v=1,cfg=PinCfg,pins=PinPos}))end)end)
		end local function PinLabel(obj)
				return tostring((obj.Type=="KeyPicker"and obj.Title)or (obj.Info and obj.Info.Text)or obj.Index or "?")
		end local function PinOn(obj)
				if obj.Type=="KeyPicker"then return obj:GetState()end return obj.Value
		end local function PinFire(obj,down)
				if obj.Type=="KeyPicker"then
						if obj.Mode=="Hold"then obj:SetState(down)elseif obj.Mode=="Toggle"and down then obj:SetState(not obj.State)end
				elseif down then
						obj:SetValue(not obj.Value)
				end
		end function Lib:IsPinned(id)return id~=nil and PinPos[id]~=nil end function Lib:_BuildPin(id)
				local obj,pos=self.Options[id],PinPos[id]if not obj or not pos or self.Pins[id]then return end if obj.Type~="Toggle"and obj.Type~="KeyPicker"then return end
				local btn=New("TextButton",{Name="Pin_"..tostring(id),Text="",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(pos.x,pos.y),
				Size=UDim2.fromOffset(PinCfg.Size,PinCfg.Size),BackgroundTransparency=0,BackgroundColor3=Lib.Theme.Surface,ZIndex=18,Visible=PinCfg.Show,Parent=self.Gui})
				Corner(btn,12)local st=Stroke(btn,"Accent",1.5,0.6)
				local lbl=New("TextLabel",{Text=Short(PinLabel(obj),14),TextSize=9,TextWrapped=true,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2.new(1,-6,1,-6),
				Position=UDim2.fromOffset(3,3),ZIndex=19,TextColor3=Lib.Theme.SubText,Font=Lib.FontBold,Parent=btn})
				local dot=New("Frame",{Size=UDim2.fromOffset(6,6),Position=UDim2.new(1,-9,0,3),ZIndex=20,BackgroundColor3=Lib.Theme.Dim,Parent=btn})Corner(dot,3)
				self.Pins[id]={Obj=obj,Btn=btn,Stroke=st,Label=lbl,Dot=dot}local function Dragging()return Lib.Visible and not PinCfg.Lock end
				self:MakeDraggable(btn,btn,{Check=Dragging,OnTap=function ()Safe(PinFire,obj,true)Safe(PinFire,obj,false)end,OnEnd=function ()local g=Lib.Gui local c=btn.
				AbsolutePosition+btn.AbsoluteSize/2 local x=math.clamp((c.X-g.AbsolutePosition.X)/g.AbsoluteSize.X,0.02,0.98)local y=math.clamp((c.Y-g.AbsolutePosition.Y)/g.
				AbsoluteSize.Y,0.02,0.98)btn.Position=UDim2.fromScale(x,y)PinPos[id]={x=x,y=y}Lib:_SavePins()end,})
				btn.InputBegan:Connect(function (input)if Dragging()or not IsPress(input)then return end Safe(PinFire,obj,true)local c c=UIS.InputEnded:Connect(function (i)local fin=(i==input
				)or (input.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseButton1)if fin then c:Disconnect()Safe(PinFire,obj,false)end end)end)
		end function Lib:Pin(obj,silent)
				local id=obj and obj.Index if not id or (obj.Type~="Toggle"and obj.Type~="KeyPicker")then return false end ReadPins()if PinPos[id]then return true end local n=0
				for _ in pairs(PinPos)do n=n+1 end PinPos[id]={x=0.9,y=math.min(0.25+0.1*n,0.9)}self:_BuildPin(id)self:_SavePins()
				if not silent then self:Notify({Title="Pinned",Text=PinLabel(obj)..". Drag it while the menu is open.",Type="success",Duration=3})end return true
		end function Lib:Unpin(id)
				local p=self.Pins[id]if p then p.Btn:Destroy()self.Pins[id]=nil end PinPos[id]=nil self:_SavePins()
		end function Lib:_ApplyPins()
				for _,p in pairs(self.Pins)do
						p.Btn.Visible=PinCfg.Show p.Btn.Size=UDim2.fromOffset(PinCfg.Size,PinCfg.Size)p.Label.TextSize=math.max(8,math.floor(PinCfg.Size/4.4))
				end
		end function Lib:LoadPins()
				ReadPins()for id in pairs(PinPos)do self:_BuildPin(id)end self:_ApplyPins()
		end local acc=0
		Lib:Connect(RunService.RenderStepped,function (dt)if next(Lib.Pins)==nil then return end acc=acc+dt if acc<0.1 then return end acc=0 local T=Lib.Theme for _,p in pairs(Lib.Pins)do local on=PinOn(p.Obj)and true or false
		local a=on and math.min(1,PinCfg.Opacity+0.35)or PinCfg.Opacity p.Btn.BackgroundTransparency=1-a p.Btn.BackgroundColor3=on and T.Accent or T.Surface p.Label.TextColor3=on and T.
		OnAccent or T.SubText p.Label.TextTransparency=1-math.min(1,a+0.3)p.Stroke.Transparency=on and 0.2 or 0.6 p.Dot.BackgroundColor3=on and T.Good or T.Dim end end)
		local pinMenu local function PinMenu()
				if pinMenu and pinMenu.Frame.Parent then return pinMenu end
				local f=Sink(New("Frame",{Visible=false,Size=UDim2.fromOffset(120,H(26)+6),BackgroundTransparency=0,ZIndex=80,Theme={BackgroundColor3="Surface"},Parent=Lib.Overlay}))
				Corner(f,6)Stroke(f,"Stroke",1,0)Pad(f,3,3,3,3)New("UIScale",{Scale=Lib.Scale,Parent=f})
				local b=New("TextButton",{Text="",TextSize=12,Size=UDim2.new(1,0,0,H(26)),ZIndex=81,Theme={TextColor3="SubText"},Parent=f})pinMenu={Frame=f,Btn=b}
				Press(b,function ()if pinMenu.Fn then pinMenu.Fn()end Lib:ClosePopup()end)return pinMenu
		end function Lib:_AttachPinMenu(btn,obj)
				local function Open(input)
						if not obj.Index then return end local m=PinMenu()local pinned=Lib:IsPinned(obj.Index)m.Btn.Text=pinned and "Unpin from screen"or "Pin to screen"
						m.Btn.TextColor3=pinned and Lib.Theme.Accent or Lib.Theme.SubText m.Fn=function ()if Lib:IsPinned(obj.Index)then Lib:Unpin(obj.Index)else Lib:Pin(obj)end end
						local pos=PlaceBelow(btn,120*Lib.Scale,(H(26)+6)*Lib.Scale,4,true,WinBounds())m.Frame.Position=UDim2.fromOffset(pos.X,pos.Y)m.Frame.UIScale.Scale=Lib.Scale m.Frame.Visible=true
						Lib:OpenPopup(m.Frame,function ()m.Frame.Visible=false end,btn)
				end btn.MouseButton2Click:Connect(function ()Open()end)
				btn.InputBegan:Connect(function (input)if input.UserInputType~=Enum.UserInputType.Touch then return end local held,c=true,nil c=UIS.InputEnded:Connect(function (i)if i==input then
				held=false c:Disconnect()end end)task.delay(0.45,function ()if not held then return end held=false Lib._PinHold=input UIS.InputEnded:Once(function ()task.delay(0.15,
				function ()Lib._PinHold=nil end)end)Open()end)end)
		end function Lib:BuildPinSettings(g)
				ReadPins()task.defer(function ()Lib:LoadPins()end)local function Changed()Lib:_ApplyPins()Lib:_SavePins()end
				g:AddToggle("__PinShow",{Text="Show pinned buttons",Default=PinCfg.Show,IgnoreConfig=true,Callback=function (v)PinCfg.Show=v Changed()end})
				g:AddToggle("__PinLock",{Text="Lock positions",Default=PinCfg.Lock,IgnoreConfig=true,Callback=function (v)PinCfg.Lock=v Changed()end})
				g:AddSlider("__PinSize",{Text="Button size",Min=28,Max=72,Default=PinCfg.Size,Rounding=0,IgnoreConfig=true,Callback=function (v)PinCfg.Size=v Changed()end})
				g:AddSlider("__PinOpacity",{Text="Idle opacity",Min=0.1,Max=1,Default=PinCfg.Opacity,Rounding=2,IgnoreConfig=true,Callback=function (v)PinCfg.Opacity=v Changed()end})
				g:AddButton({Text="Unpin all",DoubleClick=true,Func=function ()local ids={}for id in pairs(PinPos)do table.insert(ids,id)end for _,id in ipairs(ids)do Lib:Unpin(id)end end})
				g:AddLabel("Right-click (or long-press on mobile) a toggle or keybind to pin it. Drag pins while this menu is open.")
		end
end function Lib:ImportConfig(name,data)
		if not self.HasFS then return false,"Your executor has no file functions."end if type(data)~="table"then return false,"That isn't a valid config."end local clean,count={},0
		for k,v in pairs(data)do
				if type(k)=="string"and not k:find("^__")and type(v)=="table"and type(v.Type)=="string"then
						clean[k]=v count=count+1
				end
		end if count==0 then return false,"That config is empty."end name=Sanitize(name or ""):sub(1,40)if name==""then name="Imported"end local taken={}
		for _,n in ipairs(self:ListConfigs())do taken[n:lower()]=true end local final,i=name,2 while taken[final:lower()]do final=name.." "..i i=i+1 end Ensure()
		local ok,err=pcall(function ()writefile(CPath(final),HttpService:JSONEncode(clean))end)if not ok then return false,tostring(err)end
		pcall(function ()local dd=Lib.Options.__ConfigList if dd then dd:SetValues(Lib:ListConfigs())end end)return final
end STAGE.Lib__BuildConfigCard_1=function (self,chat,parent,cfg,order)
		local id=tostring(cfg.id or "")
		local card=New("Frame",{Name="ConfigCard",Size=UDim2.new(1,0,0,50),LayoutOrder=order,BackgroundTransparency=0.35,Theme={BackgroundColor3="Bg"},Parent=parent})Corner(card,6)
		New("Frame",{Size=UDim2.new(0,2,1,-10),Position=UDim2.fromOffset(5,5),Theme={BackgroundColor3="Accent"},Parent=card})
		New("TextLabel",{Text="CONFIG",TextSize=10,Size=UDim2.new(1,-86,0,13),Position=UDim2.fromOffset(14,5),TextXAlignment=LEFT,Theme={TextColor3="Dim"},Parent=card})
		New("TextLabel",{Text=Short(cfg.name or "Config",28),Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,-86,0,16),Position=UDim2.fromOffset(14,18),
		TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Text"},Parent=card})
		local sub=New("TextLabel",{Text=tonumber(cfg.n)and (math.floor(cfg.n).." settings")or "Shared config",TextSize=10,Size=UDim2.new(1,-86,0,13),
		Position=UDim2.fromOffset(14,34),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=card})
		local btn=New("TextButton",{Text="Copy",Font=Lib.FontBold,TextSize=12,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(58,
		28),BackgroundTransparency=0,Theme={BackgroundColor3="Accent",TextColor3="OnAccent"},Parent=card})
		Corner(btn,6)local busy,done=false,false
		Press(btn,function ()if busy or done then return end busy=true btn.Text="..."task.spawn(function ()local d=Decode(chat:_Do("/cfg",{id=id}))local data if d and d.ok and type(d.
		data)=="string"and #d.data<=60000 then local dec,t=pcall(HttpService.JSONDecode,HttpService,d.data)if dec and type(t)=="table"then data=t end end if not btn.Parent then return end if
		not data then busy=false btn.Text=(d and d.error=="expired")and "Expired"or "Retry"Lib:Notify({Title="Config",Text=(d and d.error=="expired")and "That config has expired."or ((d and
		d.error)or "Couldn't fetch that config."),Type="error"})return end if Lib.HasFS then local saved,err=Lib:ImportConfig(d.name or cfg.name,data)if saved then done=true btn.Text="Saved"
		sub.Text="Saved as "..saved Lib:Notify({Title="Config",Text="Added «"..saved.."» to your configs.",Type="success"})else busy=false btn.Text="Retry"Lib:Notify({Title="Config",
		Text=err or "Couldn't save it.",Type="error"})end elseif type(setclipboard)=="function"then setclipboard(HttpService:JSONEncode(data))done=true btn.Text="Copied"Lib:Notify({Title=
		"Config",Text="No file access, so it was copied as text. Paste it under Configs > Import.",Type="info",Duration=5})else busy=false btn.Text="Retry"Lib:Notify({Title="Config",
		Text="Your executor can neither save files nor copy text.",Type="error"})end end)end)
		Lib:AddTooltip(card,"Copy adds it to your saved configs. It doesn't apply it.")
end Lib._BuildConfigCard=STAGE.Lib__BuildConfigCard_1 function Lib:SetAutoload(name)
		if not self.HasFS then return false end Ensure()return pcall(function ()writefile(self.ConfigFolder.."/autoload.txt",Sanitize(name or ""))end)
end function Lib:GetAutoload()
		if not self.HasFS then return nil end local ok,c=pcall(function ()local p=self.ConfigFolder.."/autoload.txt"if isfile(p)then return readfile(p)end end)
		if ok and c and c~=""then return c end
end STAGE.Lib_LoadAutoload_1=function (self)
		local name=self:GetAutoload()if not name then return false end local ok=self:LoadConfig(name)if ok then self:Notify({Title="Config",Text="Autoloaded "..name,Type="success"})end return ok
end Lib.LoadAutoload=STAGE.Lib_LoadAutoload_1
-- SECTION 8 - SETTINGS TAB BUILDER (base) + UNLOAD
Lib.Presets={Blue=Color3.fromRGB(116,148,242),Teal=Color3.fromRGB(86,182,170),Violet=Color3.fromRGB(139,92,246),Rose=Color3.fromRGB(232,110,140),
Amber=Color3.fromRGB(226,170,80),Red=Color3.fromRGB(224,96,104),Green=Color3.fromRGB(92,184,128),Mono=Color3.fromRGB(200,202,210),}
STAGE.Lib_BuildSettingsTab_1=function (self,window)
		local tab=window:AddTab("Settings","settings")local ui=tab:AddSubTab("Interface")local menu=ui:AddLeftGroupbox("Menu",{Icon="layout-panel-left"})
		menu:AddLabel("Menu keybind"):AddKeyPicker("__MenuKey",{Default=Lib.ToggleKey.Name,Mode="Always",IgnoreConfig=true,ChangedCallback=function (k)local kc=(typeof(k)=="EnumItem"and k.EnumType==Enum.KeyCode)and k or Enum.KeyCode.Unknown Lib.ToggleKey=kc Lib.MenuKeybind=tostring(kc)Lib.Flags["MenuKeybind"]={Mode="Toggle",Key=tostring(kc),Toggled=false}end})
		menu:AddToggle("ShowWatermark",{Text="Watermark",Default=true,Callback=function (v)if Lib.Watermark then Lib.Watermark:SetVisible(v)end end})
		menu:AddToggle("ShowKeybinds",{Text="Keybind list",Default=true,Callback=function (v)if Lib.KeybindList then Lib.KeybindList:SetVisible(v)end end})
		menu:AddToggle("ShowChat",{Text="Chat panel",Default=false,Callback=function (v)local p=Lib.Panels.GlobalChat or Lib.Panels.Chat if p then p.UserSet=true p:Set(v)end end})
		menu:AddToggle("NotifyOn",{Text="Notifications",Default=true,Callback=function (v)Lib.NotifyEnabled=v end})
		menu:AddToggle("HideName",{Text="Hide my name",Default=false,Callback=function (v)window:SetNameHidden(v)end})
		menu:AddButton({Text="Minimize window",Icon="minus",Func=function ()window:SetMinimized(true)end})
		menu:AddButtonRow({{Text="Re-dock panels",Func=function ()for _,p in pairs(Lib.Panels)do if p.Dock then p:Dock(true)end end end},{Text="Reset position",
		Func=function ()window:ResetPosition()end},})
		menu:AddDivider()
		menu:AddButton({Text="Reset all options",DoubleClick=true,Icon="rotate-ccw",Func=function ()Lib:ResetAll()Lib:Notify({Title="Options",Text="Everything is back to its default.",
		Type="success"})end})
		menu:AddButton({Text="Unload",Icon="power",Func=function ()Lib:Dialog({Title="Unload "..Lib.Name,Text="This removes the UI and stops everything it started.",
		Buttons={{Text="Cancel"},{Text="Unload",Primary=true,Callback=function ()Lib:Unload()end}}})end})
		local look=ui:AddRightGroupbox("Appearance",{Icon="palette"})
		look:AddDropdown("__Theme",{Text="Theme",Values={"Dark","Midnight","Graphite","Mocha","Forest","Light"},Default=1,IgnoreConfig=true,Callback=function (n)Lib:SetTheme(n)end})
		look:AddDropdown("__Preset",{Text="Accent preset",Values={"Blue","Teal","Violet","Rose","Amber","Red","Green","Mono"},Default=3,IgnoreConfig=true,
		Callback=function (n)if Lib.Presets[n]and Lib.Options.AccentColor then Lib.Options.AccentColor:SetValue(Lib.Presets[n])end end})
		look:AddLabel("Accent color"):AddColorPicker("AccentColor",{Default=Lib.Theme.Accent,Rainbow=false})Lib.Options.AccentColor:OnChanged(function (c)Lib:SetAccent(c)end)
		local pendingScale,pendingAt
		look:AddSlider("UiScale",{Text="UI size (applies on release)",Min=50,Max=150,Default=math.floor(Lib.Scale*100+0.5),Suffix="%",IgnoreConfig=true,
		Tooltip="Sized automatically for your screen. Drag, then let go to apply.",Callback=function (v)pendingScale,pendingAt=v,os.clock()end})
		Lib:Connect(RunService.Heartbeat,function ()local sl=Lib.Options.UiScale if pendingScale and os.clock()-pendingAt>0.12 and not (sl and sl._drag)then local v=pendingScale pendingScale=
		nil Lib:SetScale(v/100)end end)
		look:AddButton({Text="Auto fit to my screen",Icon="maximize",Func=function ()Lib.UserScaled,window.UserSized=false,false window:AutoFit(true)end})
		look:AddSlider("WinOpacity",{Text="UI transparency",Min=0,Max=60,Default=0,Suffix="%",Callback=function (v)window:SetTransparency(v/100)end})
		look:AddToggle("LockWindow",{Text="Lock window position",Default=false,Callback=function (v)window:SetLocked(v)end})
		look:AddSlider("PtrOffset",{Text="Cursor offset (Y)",Min=-80,Max=80,Default=0,Suffix="px",IgnoreConfig=true,
		Tooltip="Only if clicks land away from your cursor. It auto-calibrates, this is a manual override.",Callback=function (v)Lib.PtrShift=Vector2.new(0,v)end})
		local cfgTab=tab:AddSubTab("Configs")
		local share=cfgTab:AddRightGroupbox("Share",{Icon="clipboard"})share:AddInput("__ImportText",{Text="Paste a config here",Placeholder="{...}",IgnoreConfig=true,MaxLength=100000})
		share:AddButton({Text="Import from text",Func=function ()local ok,data=pcall(HttpService.JSONDecode,HttpService,Lib.Options.__ImportText.Value)if ok and type(data)=="table"then
		Lib:ApplyConfig(data)Lib:Notify({Title="Config",Text="Imported.",Type="success"})else Lib:Notify({Title="Config",Text="That isn't a valid config.",Type="error"})end end})
		share:AddButton({Text="Copy current config",Func=function ()Copy(HttpService:JSONEncode(Lib:SerializeConfig()),"Config copied to clipboard")end})
		Lib:BuildPinSettings(cfgTab:AddRightGroupbox("Pinned buttons",{Icon="pin"}))local cfg=cfgTab:AddLeftGroupbox("Configuration",{Icon="save"})if not Lib.HasFS then
				cfg:AddCallout("Your executor doesn't expose file functions, so saving configs is disabled. Copy/paste still works.","warn")
				task.defer(function ()for _,n in ipairs({"GlobalChat"})do local p,t=Lib.Panels[n],Lib.Toggles["Show"..n]if p and t then t:SetValue(p.Enabled,true)end end end)return tab
		end cfg:AddInput("__ConfigName",{Text="Config name",Placeholder="my config",IgnoreConfig=true})
		cfg:AddDropdown("__ConfigList",{Text="Saved configs",Values=Lib:ListConfigs(),AllowNull=true,Placeholder="Pick a config",IgnoreConfig=true})local function Picked()
				local n=Lib.Options.__ConfigList.Value if not n then Lib:Notify({Text="Pick a config from the list first.",Type="warn"})end return n
		end local function Refresh()Lib.Options.__ConfigList:SetValues(Lib:ListConfigs())end
		cfg:AddButton({Text="Create config",Icon="plus",Func=function ()local n=Sanitize(Lib.Options.__ConfigName.Value)local ok,err=Lib:SaveConfig(n)if ok then Lib:Notify({Title=
		"Config",Text="Saved "..n,Type="success"})Refresh()Lib.Options.__ConfigList:SetValue(n,true)else Lib:Notify({Title="Config",Text=err or "Could not save.",
		Type="error"})end end})
		local act=cfgTab:AddRightGroupbox("Actions",{Icon="folder-open"})
		act:AddButton({Text="Load selected",Func=function ()local n=Picked()if not n then return end local ok,err=Lib:LoadConfig(n)Lib:Notify({Title="Config",
		Text=ok and ("Loaded "..n)or err,Type=ok and "success"or "error"})end})
		act:AddButton({Text="Overwrite selected",DoubleClick=true,Func=function ()local n=Picked()if not n then return end local ok,err=Lib:SaveConfig(n)Lib:Notify({Title="Config",
		Text=ok and ("Overwrote "..n)or err,Type=ok and "success"or "error"})end})
		act:AddButton({Text="Delete selected",DoubleClick=true,Func=function ()local n=Picked()if not n then return end Lib:DeleteConfig(n)Refresh()Lib.Options.__ConfigList:SetValue(nil,true)end})
		act:AddButton({Text="Refresh list",Func=Refresh})act:AddDivider()local autoLabel=act:AddLabel("Autoload: "..(Lib:GetAutoload()or "none"))
		act:AddButton({Text="Set selected as autoload",Func=function ()local n=Picked()if not n then return end Lib:SetAutoload(n)autoLabel:SetText("Autoload: "..n)Lib:Notify({Title=
		"Config",Text="Autoload set to "..n,Type="success"})end})
		act:AddButton({Text="Clear autoload",Func=function ()Lib:SetAutoload("")autoLabel:SetText("Autoload: none")Lib:Notify({Title="Config",Text="Autoload cleared.",Type="success"})end})
		task.defer(function ()for _,n in ipairs({"GlobalChat"})do local p,t=Lib.Panels[n],Lib.Toggles["Show"..n]if p and t then t:SetValue(p.Enabled,true)end end end)return tab
end Lib.BuildSettingsTab=STAGE.Lib_BuildSettingsTab_1 STAGE.Lib_Unload_1=function (self)
		if self.Unloaded then return end self.Unloaded=true self:ClosePopup()if self.OnUnload then Safe(self.OnUnload)end if self.ChatObj then self.ChatObj.Alive=false end
		if self.Preview then self.Preview.Alive=false end for _,c in ipairs(self.Connections)do pcall(function ()c:Disconnect()end)end self.Connections={}self.Rainbows={}
		pcall(function ()self.Gui:Destroy()end)pcall(function ()self.Overlay:Destroy()end)pcall(function ()if self.ProbeGui then self.ProbeGui:Destroy()end end)
		if getgenv and getgenv().__AetherUI==self then getgenv().__AetherUI=nil end
end Lib.Unload=STAGE.Lib_Unload_1
do
local function SFmt(o,v)
		local i=o.Info or {}if i.Display then
				local ok,r=pcall(i.Display,v)return ok and tostring(r)or tostring(v)
		end local rd=i.Rounding or 0 local s=rd>0 and string.format("%."..rd.."f",v)or tostring(math.floor(v+0.5))return (i.Prefix or "")..s..(i.Suffix or "")
end local Reserve={Toggle=52,Button=64,Segmented=128,Dropdown=128,Slider=90}STAGE.Window__BuildSearch_3=function (self,field,clear)
		local win,box=self,self.SearchBox local results=Sink(New("Frame",{Visible=false,BackgroundTransparency=0,ZIndex=90,Theme={BackgroundColor3="Surface"},Parent=Lib.Overlay}))
		Corner(results,6)Stroke(results)
		local rlist=New("ScrollingFrame",{Size=UDim2.new(1,-8,1,-8),Position=UDim2.fromOffset(4,4),ZIndex=91,ScrollBarThickness=2,AutomaticCanvasSize=Y,Parent=results})List(rlist,2)
		local first,live,total,pressAt=nil,{},8,0 local function Drop()for _,c in ipairs(live)do pcall(function ()c:Disconnect()end)end live={}end
		local function Hide()results.Visible=false rlist.ScrollingEnabled=true Drop()end local function Place()
				local w=Clamp(math.max(field.AbsoluteSize.X,290),220,Lib.Overlay.AbsoluteSize.X-8)local bounds if UIS.OnScreenKeyboardVisible then
						local kp=UIS.OnScreenKeyboardPosition if kp.Y>0 then
								local o,vp=OverlayOrigin(),Lib.Overlay.AbsoluteSize bounds={4,4,vp.X-4,math.max(140,kp.Y-o.Y-6)}
						end
				end local pos,hh=PlaceBelow(field,w,math.min(total,340),4,true,bounds)results.Size=UDim2.fromOffset(w,hh)results.Position=UDim2.fromOffset(pos.X,pos.Y)
		end local function Pick(gb,e)
				Hide()if Lib.Popup and Lib.Popup.Frame==results then Lib.Popup=nil end box.Text=""pcall(function ()box:ReleaseFocus()end)task.defer(function ()pcall(function ()win:Goto(gb,e.row)end)end)
		end local function Build(n,tab,sub,gb,e)
				local o=e.obj local kind,info=o.Type,o.Info or {}
				local can=not info.Disabled and (kind=="Toggle"or kind=="Slider"or kind=="Button"or kind=="Segmented"or (kind=="Dropdown"and not info.Multi))
				local hgt=(can and kind=="Slider")and 58 or 38 local reserve=can and Reserve[kind]or 12
				local b=New("TextButton",{Text="",Size=UDim2.new(1,0,0,hgt),LayoutOrder=n,ZIndex=92,Theme={BackgroundColor3="Field"},Parent=rlist})Corner(b,4)
				New("TextLabel",{Text=e.name,TextSize=13,Size=UDim2.new(1,-(8+reserve),0,16),Position=UDim2.fromOffset(8,3),TextXAlignment=LEFT,ZIndex=93,TextTruncate=Enum.TextTruncate.AtEnd,Parent=b})
				New("TextLabel",{Text=tab.Name.." › "..sub.Name.." › "..gb.Name,TextSize=10,Size=UDim2.new(1,-(8+reserve),0,12),Position=UDim2.fromOffset(8,20),
				TextXAlignment=LEFT,ZIndex=93,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Dim"},Parent=b})
				b.MouseEnter:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.FieldHover},0.06)end)b.MouseLeave:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.Field},0.08)end)
				local fired=false b.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)b.Activated:Connect(function ()if fired then return end fired=true Pick(gb,e)end)
				if not can then return hgt end if kind=="Toggle"then
						local tw,th=30,16 local kn=th-6 local sw=New("TextButton",{Text="",Size=UDim2.fromOffset(tw+12,26),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-4,0.5,0),ZIndex=93,Parent=b})
						local tr=New("Frame",{Size=UDim2.fromOffset(tw,th),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=94,BackgroundColor3=Lib.Theme.Stroke,Parent=sw})
						Corner(tr,th/2)local kb=New("Frame",{Size=UDim2.fromOffset(kn,kn),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),ZIndex=95,BackgroundColor3=Lib.Theme.Dim,Parent=tr})
						Corner(kb,kn/2)local function Paint(anim)
								local on=o.Value==true local tc=on and Lib.Theme.Accent or Lib.Theme.Stroke local kp=UDim2.new(0,on and (tw-kn-3)or 3,0.5,0)local kc=on and Lib.KnobOn()or Lib.Theme.Dim if anim then
										Tween(tr,{BackgroundColor3=tc},0.14)Tween(kb,{Position=kp,BackgroundColor3=kc},0.18,Enum.EasingStyle.Quint)
								else
										tr.BackgroundColor3,kb.Position,kb.BackgroundColor3=tc,kp,kc
								end
						end Paint(false)table.insert(live,o.Changed:Connect(function ()Paint(true)end))sw.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)
						sw.Activated:Connect(function ()o:SetValue(not o.Value)end)
				elseif kind=="Slider"then
						local vl=New("TextLabel",{Text="",TextSize=12,Size=UDim2.fromOffset(78,16),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,3),TextXAlignment=RIGHT,ZIndex=93,Parent=b})
						local tr=New("Frame",{Size=UDim2.new(1,-16,0,4),Position=UDim2.new(0,8,1,-14),ZIndex=93,BackgroundColor3=Lib.Theme.Stroke,Parent=b})Corner(tr,2)
						local fl=New("Frame",{Size=UDim2.fromScale(0,1),ZIndex=94,Theme={BackgroundColor3="Accent"},Parent=tr})Corner(fl,2)
						local kn=New("Frame",{Size=UDim2.fromOffset(6,14),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=95,BackgroundColor3=WHITE,Parent=tr})Corner(kn,2)
						local function Paint(anim)
								local r=Clamp(Map(o.Value,o.Min,o.Max,0,1),0,1)vl.Text=SFmt(o,o.Value)if anim then
										Tween(fl,{Size=UDim2.fromScale(r,1)},0.1)Tween(kn,{Position=UDim2.fromScale(r,0.5)},0.1)
								else
										fl.Size,kn.Position=UDim2.fromScale(r,1),UDim2.fromScale(r,0.5)
								end
						end Paint(false)table.insert(live,o.Changed:Connect(function ()Paint(true)end))
						local hit=New("TextButton",{Text="",Size=UDim2.new(1,-8,0,24),Position=UDim2.fromOffset(4,32),ZIndex=96,Parent=b})
						hit.InputBegan:Connect(function (input)if not IsPress(input)then return end pressAt=os.clock()local isTouch=input.UserInputType==Enum.UserInputType.Touch rlist.ScrollingEnabled=
						false local function From(pos)o:SetValue(Lerp(o.Min,o.Max,Clamp((pos.X-tr.AbsolutePosition.X)/math.max(tr.AbsoluteSize.X,1),0,1)))end From(Pointer(input))
						local mc,ec mc=UIS.InputChanged:Connect(function (i)pressAt=os.clock()if isTouch then if i==input then From(Pointer(i))end elseif i.UserInputType==Enum.UserInputType.
						MouseMovement then From(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.
						MouseButton1)if fin then rlist.ScrollingEnabled=true mc:Disconnect()ec:Disconnect()end end)end)
				elseif kind=="Button"then
						local armed=false
						local rb=New("TextButton",{Text="Run",TextSize=12,Size=UDim2.fromOffset(52,22),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),
						BackgroundTransparency=0,ZIndex=93,Theme={BackgroundColor3="Accent",TextColor3="OnAccent"},Parent=b})
						Corner(rb,4)rb.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)
						rb.Activated:Connect(function ()if info.DoubleClick and not armed then armed=true rb.Text="Sure?"task.delay(2,function ()if armed and rb.Parent then armed=false rb.Text="Run"end
						end)return end armed=false o:Click()rb.Text="Done"task.delay(0.9,function ()if rb.Parent then rb.Text="Run"end end)end)
				else
						local holder=New("Frame",{Size=UDim2.fromOffset(118,24),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),BackgroundTransparency=1,ZIndex=93,Parent=b})
						local val=New("TextLabel",{Text="",TextSize=12,Size=UDim2.new(1,-44,1,0),Position=UDim2.fromOffset(22,0),ZIndex=94,TextTruncate=Enum.TextTruncate.AtEnd,Parent=holder})
						local function Paint()val.Text=o.Value~=nil and tostring(o.Value)or "-"end Paint()table.insert(live,o.Changed:Connect(Paint))local function Step(d)
								local list=o.Values or {}if #list==0 then return end local i=IndexOf(list,o.Value)or (d>0 and 0 or 1)o:SetValue(list[(i-1+d)%#list+1])
						end for _,def in ipairs({{"<",0,-1},{">",1,1}})do
								local sb=New("TextButton",{Text=def[1],TextSize=13,Size=UDim2.fromOffset(20,22),AnchorPoint=Vector2.new(def[2],0.5),Position=UDim2.new(def[2],0,0.5,0),
								BackgroundTransparency=0,ZIndex=94,Theme={BackgroundColor3="FieldHover",TextColor3="SubText"},Parent=holder})
								Corner(sb,4)sb.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)sb.Activated:Connect(function ()Step(def[3])end)
						end
				end return hgt
		end local function Rebuild()
				Drop()for _,c in ipairs(rlist:GetChildren())do if not c:IsA("UIListLayout")then c:Destroy()end end first=nil local q=box.Text:lower()clear.Visible=q~=""if q==""then Hide()return end
				local n=0 total=8 for _,tab in ipairs(win.Tabs)do for _,sub in ipairs(tab.Subs)do for _,gb in ipairs(sub.Groupboxes)do
						for _,e in ipairs(gb.Entries)do
								if n<12 and not e.static and (e.text:find(q,1,true)or gb.Name:lower():find(q,1,true))then
										n=n+1 if not first then first={gb,e}end local hgt=Build(n,tab,sub,gb,e)if n<=7 then total=total+hgt+2 end
								end
						end
				end end end if n==0 then
						New("TextLabel",{Text="No matches",TextSize=12,Size=UDim2.new(1,0,0,30),ZIndex=92,Theme={TextColor3="Dim"},Parent=rlist})total=46
				end Place()if not results.Visible then
						results.Visible=true Lib:OpenPopup(results,Hide,field,true)
				end
		end box:GetPropertyChangedSignal("Text"):Connect(Rebuild)box.FocusLost:Connect(function (enter)if enter and first then Pick(first[1],first[2])end end)local function Refit()
				task.delay(0.3,function ()if results.Visible and os.clock()-pressAt>0.8 then Place()end end)
		end Lib:Connect(UIS:GetPropertyChangedSignal("OnScreenKeyboardVisible"),Refit)Lib:Connect(UIS:GetPropertyChangedSignal("OnScreenKeyboardSize"),Refit)

end Window._BuildSearch=STAGE.Window__BuildSearch_3
end

-- SECTION 8.5 - RESPONSIVE METRICS, DRAGGING, TYPOGRAPHY & BUILTINS
do
	function Lib:MakeDraggable(handle,target,opts)
		opts=opts or {}
		handle.InputBegan:Connect(function (input)
			if not IsPress(input)then return end
			if opts.Check and not opts.Check()then return end
			local isTouch=input.UserInputType==Enum.UserInputType.Touch
			local function Raw(i)if isTouch then return Vector2.new(i.Position.X,i.Position.Y)end return UIS:GetMouseLocation()end
			local start,startPos,abs0=Raw(input),target.Position,target.AbsolutePosition
			local hBot=(handle.AbsolutePosition.Y-abs0.Y)+handle.AbsoluteSize.Y
			local threshold=isTouch and 6 or 3
			local moved,mc,ec=false,nil,nil
			mc=UIS.InputChanged:Connect(function (i)
				if isTouch then if i~=input then return end elseif i.UserInputType~=Enum.UserInputType.MouseMovement then return end
				local d=Raw(i)-start
				if not moved then
					if d.Magnitude<threshold then return end
					moved=true
					if opts.OnMove then Safe(opts.OnMove)end
				end
				local vp,sz=GetViewport(),target.AbsoluteSize
				local nx=Clamp(abs0.X+d.X,40-sz.X,vp.X-40)
				local ny=Clamp(abs0.Y+d.Y,12-hBot,vp.Y-24)
				target.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+(nx-abs0.X),startPos.Y.Scale,startPos.Y.Offset+(ny-abs0.Y))
			end)
			ec=UIS.InputEnded:Connect(function (i)
				local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)
				if fin then
					mc:Disconnect()ec:Disconnect()
					if moved and opts.OnEnd then Safe(opts.OnEnd)end
					if not moved and opts.OnTap then Safe(opts.OnTap)end
				end
			end)
		end)
	end

	function Lib:_Metrics()
		local vp=GetViewport()local scale,w,h
		if self.Touch then
			scale=Clamp(math.min(vp.X/820,vp.Y/470),0.65,1)
			w=Clamp(vp.X*0.82/scale,440,780)
			h=Clamp(vp.Y*0.86/scale,270,500)
		else
			scale=Clamp(math.min(vp.X/1920,vp.Y/1080),0.8,1.4)
			w=Clamp(vp.X*0.42/scale,560,800)
			h=Clamp(vp.Y*0.60/scale,380,540)
		end
		return scale,w,h
	end

	Lib.FontValues,Lib.FontSet={"Default"},{}
	do
		local names={}
		for _,f in ipairs(Enum.Font:GetEnumItems())do
			if f.Name~="Unknown"then table.insert(names,f.Name)Lib.FontSet[f.Name]=true end
		end
		table.sort(names)
		for _,n in ipairs(names)do table.insert(Lib.FontValues,n)end
	end

	local BaseFont,BaseBold=Lib.Font,Lib.FontBold
	function Lib:SetUIFont(name)
		local f,fb
		local isDef=(name==nil or name=="Default")
		if isDef then
			f,fb=BaseFont,BaseBold
			self._CustomUIFontActive=false
			self.FontFace=self._InterFace
			self.FontBoldFace=self._InterBoldFace
		else
			local ok,v=pcall(function ()return Enum.Font[name]end)
			if not (ok and v)then return false end
			local okb,vb=pcall(function ()return Enum.Font[name.."Bold"]end)
			f,fb=v,(okb and vb)or v
			self._CustomUIFontActive=true
			self.FontFace=nil
			self.FontBoldFace=nil
		end
		local old,oldB=self.Font,self.FontBold
		self.Font,self.FontBold=f,fb
		for _,root in ipairs({self.Gui,self.Overlay})do
			if root then
				for _,d in ipairs(root:GetDescendants())do
					if TextClasses[d.ClassName]then
						if isDef and self.FontFace then
							if d.Font==old then d.Font=f d.FontFace=self.FontFace
							elseif d.Font==oldB then d.Font=fb d.FontFace=(self.FontBoldFace or self.FontFace)end
						else
							if d.Font==old then d.Font=f elseif d.Font==oldB then d.Font=fb end
						end
					end
				end
			end
		end
		return true
	end

	function Lib:SaveUIFont(name)
		if not FsOk()then return end
		pcall(function ()
			if not isfolder(self.ConfigFolder)then makefolder(self.ConfigFolder)end
			writefile(self.ConfigFolder.."/uifont.txt",tostring(name or "Default"))
		end)
	end

	function Lib:LoadUIFont()
		if not FsOk()then return "Default"end
		local ok,c=pcall(function ()local p=self.ConfigFolder.."/uifont.txt"if isfile(p)then return readfile(p)end end)
		c=ok and c and Trim(c)or "Default"
		if c~="Default"and not Lib.FontSet[c]then c="Default"end
		return c
	end

	local origBuildSettings=Lib.BuildSettingsTab
	function Lib:BuildSettingsTab(window)
		window=window or self.MainWindow
		if window and window._settingsTab then return window._settingsTab end
		local tab=origBuildSettings(self,window)
		if window then window._settingsTab=tab end
		if tab and not tab._typo then
			tab._typo=true
			pcall(function ()
				local saved=Lib:LoadUIFont()
				local gb=tab.Subs[1]:AddRightGroupbox("Typography",{Icon="type",Collapsible=true})
				gb:AddDropdown("__UIFont",{Text="UI font",Values=Lib.FontValues,Default=saved,IgnoreConfig=true,Callback=function (v)Lib:SetUIFont(v or "Default")Lib:SaveUIFont(v)end})
				if saved~="Default"then task.defer(function ()Lib:SetUIFont(saved)end)end
			end)
		end
		return tab
	end

	function Window:BuildBuiltins()
		if self._builtBuiltins then return end
		self._builtBuiltins=true
		pcall(function ()Lib:BuildSettingsTab(self)end)
		pcall(function ()Lib:LoadAutoload()end)
	end

	local origCreateWin=Lib.CreateWindow
	function Lib:CreateWindow(cfg)
		local win=origCreateWin(self,cfg)
		if win then
			task.defer(function ()
				if not Lib.Unloaded and win.BuildBuiltins then win:BuildBuiltins()end
			end)
		end
		return win
	end
end
-- SECTION 9.2 - EXPANDABLE TOGGLE OPTIONS PATCH
-- SECTION 10 - FINALIZE
xpcall(function ()local Aether=Lib if type(Aether)~="table"or Aether.__Patch5 then return end Aether.__Patch5=true local New,Corner,Stroke,List,
Pad=Aether.New,Aether.Corner,Aether.Stroke,Aether.List,Aether.Pad local Elements=Aether.Elements local UIS=game:GetService("UserInputService")local Http=game:GetService("HttpService")
local Options=function ()return Aether.Options end local data={wheel={},rules={},links={},layout={},games={}}local loaded,ownerGames=false,
{}local function file()return Aether.ConfigFolder.."/extras.json"end local function load()if loaded then return end loaded=true pcall(function ()if isfile(file())then for k,
v in pairs(Http:JSONDecode(readfile(file())))do data[k]=v end end end)end local function save()pcall(function ()if not isfolder(Aether
.ConfigFolder)then makefolder(Aether.ConfigFolder)end writefile(file(),Http:JSONEncode(data))end)end local function note(text)Aether:Notify({Title="External",Text=text,
Duration=3})end local function copy(v)if type(v)=="table"then return table.clone(v)end return v end local function set(e,v)pcall(function ()e:SetValue(copy(v))end)end local function
pack(v)if typeof(v)=="Color3"then return {hex=v:ToHex()}end return {v=v}end local function unpackValue(p)if p.hex then return Color3.fromHex(p.hex)end return p.v end local function
idOf(e)for id,o in pairs(Options())do if o==e then return tostring(id)end end end local function nameOf(e)return (e.Info and e.Info.Text)or idOf(e)or "?"end local gui local function
layer()if gui and gui.Parent then return gui end gui=Instance.new("ScreenGui")gui.Name,gui.ResetOnSpawn,gui.IgnoreGuiInset="AetherExtras",false,
true gui.DisplayOrder=Aether.Gui.DisplayOrder+5 gui.Parent=Aether.Gui.Parent return gui end local function pressed(i)return i.UserInputType==Enum.
UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end local function drag(handle,frame)handle.InputBegan:Connect(function (i)if not pressed(i)then return end local start,
origin=i.Position,frame.Position local move=UIS.InputChanged:Connect(function (m)if m.UserInputType==Enum.UserInputType.MouseMovement or m==i then local d=m.Position-start frame.
Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y)end end)local stop stop=i.Changed:Connect(function ()if i.UserInputState==
Enum.UserInputState.End then move:Disconnect()stop:Disconnect()end end)end)end local function button(parent,text,fn,order)local b=New("TextButton",{Text=text,TextSize=12,
Size=UDim2.new(1,0,0,28),LayoutOrder=order or 0,BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=parent,})Corner(b,6)if fn then b.Activated:Connect(fn)
end return b end local function panel(title,width,height)local frame=New("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.fromOffset(width,height),Theme={BackgroundColor3="Card"},Parent=layer(),})Corner(frame,8)Stroke(frame)local head=New("TextButton",{Text=title,
Font=Aether.FontBold,TextSize=13,Size=UDim2.new(1,-30,0,30),Parent=frame})drag(head,frame)local x=New("TextButton",{Text="X",TextSize=12,Position=UDim2.new(1,
-30,0,0),Size=UDim2.fromOffset(30,30),Parent=frame})local body=New("ScrollingFrame",{Position=UDim2.fromOffset(8,32),Size=UDim2.new(1,-16,1,-40),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,Parent=frame,})List(body,5)return frame,body,
x end local menuFrame local function closeMenu()if menuFrame then menuFrame:Destroy()menuFrame=nil end end local function menu(items)closeMenu()local m=UIS:GetMouseLocation()local screen=
workspace.CurrentCamera.ViewportSize local h=math.min(#items*33+45,320)local frame,body,x=panel("Options",190,h)frame.AnchorPoint=Vector2.new()frame.Position=UDim2.
fromOffset(math.clamp(m.X,0,screen.X-190),math.clamp(m.Y,0,screen.Y-h))menuFrame=frame x.Activated:Connect(closeMenu)for i,item in ipairs(items)do button(body,
item[1],function ()closeMenu()item[2]()end,i)end end local function onMenu(obj,fn)obj.InputBegan:Connect(function (i)if i.UserInputType==Enum.UserInputType.MouseButton2 then fn()elseif i.UserInputType==Enum.UserInputType.Touch then local start,held=i.Position,true local c=i.Changed:Connect(function ()if i.UserInputState==Enum.UserInputState.End then held=
false end end)task.delay(0.55,function ()c:Disconnect()if held and (i.Position-start).Magnitude<10 then Aether._PinHold=i UIS.InputEnded:Once(function ()task.delay(0.15,function ()Aether._PinHold=nil end)end)fn()end end)end end)end local clipValue,clipPanel,
ruleSource local function inside(box)local list={}for _,e in pairs(Options())do if e.Row and e.Row:IsDescendantOf(box.Frame)then list[#list+1]=e end end return list end local function
toggleMenu(e)load()local id=e.Index and tostring(e.Index)local items={{"Reset",function ()set(e,e._def)end}}if id then table.insert(items,
{Aether:IsPinned(e.Index)and "Unpin from screen"or "Pin to screen",function ()if Aether:IsPinned(e.Index)then Aether:Unpin(e.Index)else Aether:Pin(e)end end})local at=table.find(data
.wheel,id)table.insert(items,{at and "Remove from wheel"or "Add to wheel",function ()if at then table.remove(data.wheel,at)elseif #data.wheel<8 then table.insert(data.wheel,
id)else note("The wheel is full.")end save()end})table.insert(items,{"Use as rule source",function ()ruleSource=id note("Now right-click the toggle it should turn on.")end})if ruleSource
and ruleSource~=id then table.insert(items,{"Turn on with source",function ()table.insert(data.rules,{from=ruleSource,to=id})save()note("Rule added.")end})end table.insert(
items,{"Auto off: 30s",function ()table.insert(data.rules,{to=id,after=30})save()end})table.insert(items,{"Auto off: 5 min",function ()table.insert(data.rules,{to=id,
after=300})save()end})table.insert(items,{"Clear rules",function ()for i=#data.rules,1,-1 do if data.rules[i].to==id or data.rules[i].from==id then table.remove(data
.rules,i)end end save()end})end local box=e.OptionsBox if box then table.insert(items,{"Copy settings",function ()clipPanel={}for _,c in ipairs(inside(box))do clipPanel[c.Type
..nameOf(c)]=copy(c.Value)end note("Settings copied.")end})if clipPanel then table.insert(items,{"Paste settings",function ()for _,c in ipairs(inside(box))do local v=clipPanel[
c.Type..nameOf(c)]if v~=nil then set(c,v)end end end})end end menu(items)end function Aether:_AttachPinMenu(hit,e)onMenu(hit,function ()if e.Type=="KeyPicker"then if e.Index
then menu({{self:IsPinned(e.Index)and "Unpin from screen"or "Pin to screen",function ()if self:IsPinned(e.Index)then self:Unpin(e.Index)else self:Pin(e)end end}})end else
toggleMenu(e)end end)end local function valueMenu(e)load()local items={{"Reset",function ()set(e,e._def)end},{"Copy value",function ()clipValue={type=e.Type,
value=copy(e.Value)}end},}if clipValue and clipValue.type==e.Type then table.insert(items,{"Paste value",function ()set(e,clipValue.value)end})end if e.Type=="Slider"then local
info=e.Info or {}local step=10^-(info.Rounding or 0)local function nudge(d)set(e,math.clamp(e.Value+d,info.Min or -math.huge,info.Max or math.huge))valueMenu(e)end
table.insert(items,1,{"Fine +"..step,function ()nudge(step)end})table.insert(items,2,{"Fine -"..step,function ()nudge(-step)end})end local id=idOf(e)if e.Type==
"ColorPicker"and id then local at=table.find(data.links,id)table.insert(items,{at and "Unlink color"or "Link color",function ()if at then table.remove(data.links,
at)else table.insert(data.links,id)end save()end})end menu(items)end local summaries,previews,gears={},{},{}local function container(parent,frame)local box=setmetatable({Order=0,
Container=frame,Frame=frame,Groupbox=parent.Groupbox},{__index=Elements})function box:_NextOrder()self.Order=self.Order+10 return self.Order end return box end local function column(
parent,order)local f=New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=order,Parent=parent})List(f,
6)return f end local function chips(self,names,fn)local row=self:_Row(26)local made={}for i,name in ipairs(names)do local b=button(row,name,nil,i)b.Size=UDim2.new(1/#
names,-4,1,0)b.Position=UDim2.new((i-1)/#names,2,0,0)b.Activated:Connect(function ()fn(name,made)end)made[name]=b end return made end function Elements:AddTabs(
names)local pages={}local function show(name,buttons)for other,page in pairs(pages)do page.Frame.Visible=other==name end for other,b in pairs(buttons)do b.TextTransparency=other==
name and 0 or 0.5 end end local buttons=chips(self,names,show)for _,name in ipairs(names)do pages[name]=container(self,column(self.Container,self:_NextOrder()))end show(names[1]
,buttons)return pages end function Elements:AddModes(modes)local names={}for name in pairs(modes)do names[#names+1]=name end table.sort(names)chips(self,names,
function (name)for id,v in pairs(modes[name])do local e=Options()[id]if e then set(e,v)end end end)end function Elements:AddPreview(kind,ids)local row=self:_Row(90)local canvas=
New("Frame",{Size=UDim2.fromScale(1,1),ClipsDescendants=true,Theme={BackgroundColor3="Field"},Parent=row})Corner(canvas,6)previews[#previews+1]={kind=kind,
ids=ids or {},canvas=canvas}end local function line(canvas,x,y,w,h,color)New("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,x,0.5,y),
Size=UDim2.fromOffset(w,h),BackgroundColor3=color,Parent=canvas})end local function draw(p)local function get(key,fallback)local e=Options()[p.ids[key]]if e and e.Value~=nil
then return e.Value end return fallback end local color=get("Color",Color3.new(1,1,1))local size,gap,thick=get("Size",10),get("Gap",3),get("Thickness",
2)local sign=color:ToHex()..size..gap..thick if sign==p.sign then return end p.sign=sign for _,c in ipairs(p.canvas:GetChildren())do if c:IsA("Frame")then c:Destroy()end end if p
.kind=="crosshair"then local o=gap+size/2 line(p.canvas,-o,0,size,2,color)line(p.canvas,o,0,size,2,color)line(p.canvas,0,-o,2,size,color)line(p.canvas,0,
o,2,size,color)else line(p.canvas,0,-32,40,thick,color)line(p.canvas,0,32,40,thick,color)line(p.canvas,-20,0,thick,64,color)line(p.canvas,20,0,thick,
64,color)end end function Aether:AddInfo(e,text)local row=e.Row local tip=New("TextLabel",{Text=text,TextSize=11,TextWrapped=true,Visible=false,
AutomaticSize=Enum.AutomaticSize.Y,Size=UDim2.new(1,0,0,0),LayoutOrder=row.LayoutOrder+3,Theme={TextColor3="Dim"},Parent=row.Parent,})local b=New("TextButton",
{Text="i",Font=Aether.FontBold,TextSize=12,Size=UDim2.fromOffset(16,16),ZIndex=8,Theme={TextColor3="Accent"},Parent=row})local label=row:FindFirstChildOfClass("TextLabel")
b.Position=UDim2.new(0,label and (label.Position.X.Offset+label.TextBounds.X+18)or 0,0.5,-8)b.Activated:Connect(function ()tip.Visible=not tip.Visible end)end function
Elements:AddMasterSwitch(id,info)info=table.clone(info or {})info.Default=info.Default~=false local master=self:AddToggle(id,info)master.Row.LayoutOrder=-1 local group,
memory=self.Groupbox,{}master:OnChanged(function (on)for _,e in pairs(Options())do if e~=master and e.Type=="Toggle"and e.Groupbox==group then if on then if memory[e]then set(e,
true)end else memory[e]=e.Value set(e,false)end end end end)return master end local origAddToggle=Elements.AddToggle function Elements:AddToggle(...)local t=origAddToggle(self,
...)local parent=self t.Groupbox=parent.Groupbox function t:AddSummary()local label=New("TextLabel",{Text="",TextSize=11,Size=UDim2.new(1,0,0,13),
TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=self.Row.LayoutOrder+2,Theme={TextColor3="Dim"},Parent=self.Row.Parent,})summaries[self]=label return self end function t:
AddGear(builder)local frame,body,x=panel(nameOf(self),260,280)frame.Visible=false gears[#gears+1]=frame local box=container(parent,column(body,1))x.Activated:Connect(function ()frame.Visible=
false end)local gear=New("TextButton",{Text="",Size=UDim2.fromOffset(20,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(self.AddonOffset or 40),0.5,0),
ZIndex=6,Parent=self.Row})Aether.Icon("settings",14,"Dim",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Parent=gear},
"*")gear.Activated:Connect(function ()frame.Visible=not frame.Visible end)if builder then builder(box)end return box end return t end function Aether:LinkColors(...)load()for _,
id in ipairs({...})do if not table.find(data.links,id)then table.insert(data.links,id)end end end local island,wheel,wheelItems local function openWheel()load()if wheel then return end
if #data.wheel==0 then note("Right-click a toggle to add it to the wheel.")return end local m=UIS:GetMouseLocation()if UIS.TouchEnabled then m=workspace.CurrentCamera.ViewportSize/2 end wheel=
New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=layer()})wheelItems={}for i,id in ipairs(data.wheel)do local e=Options()[id]if e then local a=(i-
1)/#data.wheel*math.pi*2-math.pi/2 local b=button(wheel,nameOf(e)..(e.Value and ": on"or ": off"))b.AnchorPoint,b.Size=Vector2.new(0.5,0.5),UDim2.fromOffset(104,
34)b.Position=UDim2.fromOffset(m.X+math.cos(a)*110,m.Y+math.sin(a)*110)b.Activated:Connect(function ()set(e,not e.Value)wheel:Destroy()wheel=nil end)wheelItems
[#wheelItems+1]={b=b,e=e}end end local close=button(wheel,"X",function ()wheel:Destroy()wheel=nil end)close.AnchorPoint,close.Size,close.Position=Vector2.new(0.5,
0.5),UDim2.fromOffset(34,34),UDim2.fromOffset(m.X,m.Y)end function Aether:SetMini(on)if island then island:Destroy()island=nil end self:SetVisible(not on)if not on then return
end island=New("TextButton",{Text=self.Name or "Aether",TextSize=12,AutomaticSize=Enum.AutomaticSize.XY,Size=UDim2.fromOffset(110,30),Position=UDim2.fromOffset(20,90),
BackgroundTransparency=0,Theme={BackgroundColor3="Card"},Parent=layer(),})Corner(island,14)Stroke(island)Pad(island,12,7,12,7)drag(island,
island)local held=false local from island.MouseButton1Down:Connect(function ()held,from=true,island.Position task.delay(0.55,function ()if held and island and island.Position==from then held
=false openWheel()end end)end)island.MouseButton1Up:Connect(function ()if held and island.Position==from then held=false self:SetMini(false)end held=false end)end local origSetVisible=Aether.SetVisible function Aether:SetVisible(v,...)origSetVisible(self,v,...)if self.Visible then if island then island:Destroy()island=nil end else closeMenu()for _,f in ipairs(gears)do f.Visible=false end end end
Aether:Connect(UIS.InputBegan,function (i)if not menuFrame or not pressed(i)then return end local p,s,at=menuFrame.AbsolutePosition,menuFrame.AbsoluteSize,i.Position if at.X<p.X or at.Y<p.Y or at.X>p.X+s.X or at.Y>p.Y+s.Y then closeMenu()end end)
Aether:Connect(UIS.InputBegan,function(i,typing)if not typing and i.KeyCode==(Aether.WheelKey or Enum.KeyCode.LeftAlt)then openWheel()end end)Aether:Connect(UIS.InputEnded,
function (i)if i.KeyCode~=(Aether.WheelKey or Enum.KeyCode.LeftAlt)or not wheel then return end local m=UIS:GetMouseLocation()for _,item in ipairs(wheelItems)do local p,
s=item.b.AbsolutePosition+game:GetService("GuiService"):GetGuiInset(),item.b.AbsoluteSize if m.X>=p.X and m.X<=p.X+s.X and m.Y>=p.Y and m.Y<=p.Y+s.Y then set(item
.e,not item.e.Value)end end wheel:Destroy()wheel=nil end)local function changed()local list={}for id,e in pairs(Options())do if e._def~=nil and e.Type~="KeyPicker"and not (e.
Info and e.Info.IgnoreConfig)and not tostring(id):find("^__")then if Http:JSONEncode(pack(e.Value))~=Http:JSONEncode(pack(e._def))then list[#list+1]={id=tostring(id),
e=e}end end end return list end local function inputBox(parent,hint,order)local b=New("TextBox",{Text="",PlaceholderText=hint,TextSize=12,ClearTextOnFocus=false,
ClipsDescendants=true,Size=UDim2.new(1,0,0,28),LayoutOrder=order,BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=parent,})Corner(b,
6)return b end function Aether:OpenShare()local frame,body,x=panel("Share settings",280,340)x.Activated:Connect(function ()frame:Destroy()end)local out=inputBox(body,
"Your code appears here / paste one",1)local pick={}button(body,"Copy selected",function ()local payload={}for id,item in pairs(pick)do if item.on then payload[id]=pack(item.e.Value
)end end out.Text="AE2:"..Http:JSONEncode(payload)if setclipboard then pcall(setclipboard,out.Text)note("Copied.")end end,2)button(body,"Review pasted code",function ()local ok,
payload=pcall(function ()return Http:JSONDecode(out.Text:match("^%s*AE2:(.+)$"))end)if not ok or type(payload)~="table"then note("That code is not valid.")return end local view,list,
close=panel("Will change",260,300)close.Activated:Connect(function ()view:Destroy()end)local apply={}for id,p in pairs(payload)do local e=Options()[id]local good,
v=pcall(unpackValue,p)if e and good and typeof(v)==typeof(e._def)then apply[#apply+1]={e,v}button(list,nameOf(e).."  →  "..(p.hex and "#"..p.hex or tostring(v)),nil,
1)end end button(list,"Apply "..#apply.." changes",function ()for _,a in ipairs(apply)do set(a[1],a[2])end view:Destroy()end,2)end,3)for _,
c in ipairs(changed())do local item={e=c.e,on=true}pick[c.id]=item local b=button(body,"[x] "..nameOf(c.e),nil,4)b.Activated:Connect(function ()item.on=not item.on b
.Text=(item.on and "[x] "or "[ ] ")..nameOf(c.e)end)end end function Aether:SetGameProfiles(map)ownerGames=map end function Aether:AddExtraControls(group)load()local gameId=group:
AddInput("__GameId",{Text="Game ID",Default=tostring(game.PlaceId),IgnoreConfig=true})local cfg=group:AddInput("__GameCfg",{Text="Config for that game",Placeholder="config name",
IgnoreConfig=true})group:AddButton({Text="Save game profile",Func=function ()data.games[tostring(gameId.Value)]=cfg.Value~=""and cfg.Value or nil save()note("Game profile saved."
)end})group:AddButton({Text="Mini mode",Func=function ()self:SetMini(true)end})group:AddButton({Text="Share settings...",Func=function ()self:OpenShare()end})end local seen
=setmetatable({},{__mode="k"})local function hookGroup(g)local head=g:FindFirstChild("Head")if not head then return end local key=g.Name local home,order=g.Parent,
g.LayoutOrder local other for _,s in ipairs(home.Parent:GetChildren())do if s~=home and s.ClassName==home.ClassName then other=s end end local function apply()local s=data.layout[key]g.
Parent=(s and s.other and other)or home g.LayoutOrder=s and s.order or order end local function change(delta,swap)local s=data.layout[key]or {order=order,
other=false}s.order=s.order+delta if swap then s.other=not s.other end data.layout[key]=s apply()save()end apply()onMenu(head,function ()menu({{"Move up",
function ()change(-1)end},{"Move down",function ()change(1)end},{"Switch column",function ()change(0,true)end},{"Reset position",function ()data.layout[key]=nil apply()save(
)end},})end)end local was,onSince={},{}local function step()load()for _,d in ipairs(Aether.Gui:GetDescendants())do if not seen[d]and d.Name:sub(1,
9)=="Groupbox_"then seen[d]=true hookGroup(d)end end for _,e in pairs(Options())do if e.Row and e.Type~="Toggle"and e.Type~="KeyPicker"and e._def~=nil and not seen[e]then seen[e]
=true onMenu(e.Row,function ()valueMenu(e)end)end end for _,r in ipairs(data.rules)do local to,from=Options()[r.to],r.from and Options()[r.from]if to and from and from.
Value and was[r.from]==false then set(to,true)end if to and r.after then if not to.Value then onSince[r]=nil else onSince[r]=onSince[r]or os.clock()if os.clock()-onSince[r]>=
r.after then set(to,false)onSince[r]=nil end end end end for _,r in ipairs(data.rules)do local from=r.from and Options()[r.from]if from then was[r.from]=from.Value and true or
false end end local newest for _,id in ipairs(data.links)do local e=Options()[id]if e then local hex=e.Value:ToHex()if was["c"..id]and was["c"..id]~=hex then newest=e.Value end
end end for _,id in ipairs(data.links)do local e=Options()[id]if e then if newest and e.Value:ToHex()~=newest:ToHex()then set(e,newest)end was["c"..id]=e.Value:ToHex()end
end for t,label in pairs(summaries)do local parts={}if t.OptionsBox then for _,e in pairs(Options())do if #parts<3 and e.Row and e.Row:IsDescendantOf(t.OptionsBox.Frame)and e.Value
~=nil and type(e.Value)~="table"then local v=typeof(e.Value)=="Color3"and "#"..e.Value:ToHex()or tostring(e.Value)parts[#parts+1]=nameOf(e).." "..v end end end label.
Text="    "..table.concat(parts," · ")label.Visible=not t.Expanded and #parts>0 end for _,p in ipairs(previews)do draw(p)end if island then local on={}for id,e in pairs(Options())do if e.Type=="Toggle"and e.Value and not tostring(id):find("^__")then on[#on+1]=nameOf(e)end end table.sort(on)local text=Aether.Name or "Aether"for n=1,math.min(#on,3)do text=text.."  ·  "..on[n]end if #on>3 then text=text.."  +"..(#on-3)end island.Text=text end end local origCreateWindow=Aether.CreateWindow function
Aether:CreateWindow(...)local window=origCreateWindow(self,...)task.spawn(function ()task.wait(2)load()local place=game.PlaceId local name=data.games[tostring(place)]or data.games[tostring(game.GameId)]or ownerGames[place]or ownerGames[tostring(place)]or ownerGames[game.GameId]or ownerGames[tostring(game.GameId)]if name then pcall(function ()self:LoadConfig(name)end)end while not self.Unloaded do local ok,err=pcall(step)if not ok then warn("[External] patch 5: "..tostring(err))
task.wait(5)end task.wait(0.3)end if gui then gui:Destroy()end end)return window end end,function (e)warn("[External] patch 5 failed: "..tostring(e))end);

-- SECTION 11 - EXTERNAL API COMPATIBILITY BRIDGE
do
    Lib.Directory = Lib.ConfigFolder or "External"
    Lib.Folders = { Assets = "/assets", Configs = "/configs" }
    Lib.FontSize = 14
    Lib.MenuKeybind = tostring(Lib.ToggleKey)

    -- Theme compatibility aliases for legacy lookups
    local ThemeAliases = {
        ["Background"] = "Bg",
        ["Inline"] = "Card",
        ["Tab"] = "Field",
        ["Inactive Text"] = "SubText",
        ["Outline"] = "Stroke",
        ["Hovered Element"] = "FieldHover",
    }
    setmetatable(Lib.Theme, {
        __index = function(t, k)
            local mapped = ThemeAliases[k]
            return mapped and rawget(t, mapped) or nil
        end,
    })

    Lib.SetFlags = setmetatable({}, {
        __index = function(t, flag)
            local existing = rawget(t, flag)
            if existing then return existing end
            local ctrl = Lib.Toggles[flag] or Lib.Options[flag]
            if ctrl and type(ctrl.SetValue) == "function" then
                return function(val, alpha)
                    if ctrl.Type == "ColorPicker" and type(val) == "string" then
                        local okHex, col = pcall(Color3.fromHex, val:gsub("^#", ""))
                        if okHex and col then val = col end
                    end
                    ctrl:SetValue(val, alpha)
                end
            end
            return nil
        end,
    })

    local _NativeUnload = Lib.Unload
    Lib.Exit = function(self)
        return _NativeUnload(self)
    end

    function Lib:GetScreenScale()
        return self.Scale or 1
    end

    function Lib:Notification(params)
        params = params or {}
        local title = tostring(params.Name or params.name or params.Title or "External")
        local desc = tostring(params.Description or params.description or params.Text or params.Content or "")
        local dur = tonumber(params.Duration or params.duration or params.LifeTime) or 4
        local lower = (title .. " " .. desc):lower()
        local kind = params.Type or "info"
        if not params.Type then
            if lower:find("error", 1, true) or lower:find("fail", 1, true) or lower:find("invalid", 1, true) or lower:find("not found", 1, true) or lower:find("dead", 1, true) then
                kind = "error"
            elseif lower:find("warn", 1, true) or lower:find("slow down", 1, true) or lower:find("unavailable", 1, true) then
                kind = "warn"
            elseif lower:find("success", 1, true) or lower:find("loaded", 1, true) or lower:find("purchased", 1, true) or lower:find("bought", 1, true) or lower:find("delivered", 1, true) then
                kind = "success"
            end
        end
        return self:Notify({ Title = title, Text = desc, Duration = dur, Type = kind })
    end

    Lib.Notifications = {
        Create = function(_, opts)
            opts = opts or {}
            local hasContent = opts.Content ~= nil and tostring(opts.Content) ~= ""
            local title = hasContent and tostring(opts.Name or "External") or "External"
            local desc = hasContent and tostring(opts.Content) or tostring(opts.Description or opts.Name or "")
            return Lib:Notification({
                Name = title,
                Description = desc,
                Duration = opts.LifeTime or opts.Duration or 3,
                Type = opts.Type,
            })
        end,
    }

    local TabIconMap = {
        ["player"] = "user",
        ["combat"] = "swords",
        ["players"] = "users",
        ["visuals"] = "eye",
        ["money"] = "banknote",
        ["duping"] = "layers",
        ["shops"] = "shopping-bag",
        ["vehicles"] = "car",
        ["teleports"] = "map-pin",
        ["settings"] = "settings",
    }

    local function CleanList(list)
        local out, seen = {}, {}
        if type(list) ~= "table" then return out end
        for _, v in ipairs(list) do
            local s = type(v) == "string" and v or (v ~= nil and tostring(v) or "")
            if s ~= "" and s ~= "nil" and not seen[s] then
                seen[s] = true
                out[#out + 1] = s
            end
        end
        return out
    end

    local function MakeFlag(secName, kind, elemName)
        local raw = string.format("EXT_%s_%s_%s", tostring(secName or "Sec"), tostring(kind or "El"), tostring(elemName or "Item"))
        local clean = raw:gsub("[^%w_]+", "_"):gsub("_+", "_"):gsub("^_", ""):gsub("_$", "")
        return clean ~= "" and clean or "EXT_Flag"
    end

    local function AttachPickers(ownerObj, secName, baseName)
        function ownerObj:Colorpicker(cData)
            cData = cData or {}
            local cName = tostring(cData.Name or cData.name or (tostring(baseName) .. " Color"))
            local cFlag = cData.Flag or cData.flag or MakeFlag(secName, "Color", cName)
            local cDef = cData.Default or cData.default or cData.Color or Color3.fromRGB(255, 255, 255)
            local cCb = cData.Callback or cData.callback
            local cp = ownerObj:AddColorPicker(cFlag, {
                Text = cName,
                Default = cDef,
                Callback = cCb,
            })
            if cp then
                cp.Set = function(s, col, alpha) return s:SetValue(col, alpha) end
            end
            return cp
        end

        function ownerObj:Keybind(kData)
            kData = kData or {}
            local kName = tostring(kData.Name or kData.name or baseName or "Keybind")
            local kFlag = kData.Flag or kData.flag or MakeFlag(secName, "Keybind", kName)
            local kDef = kData.Default or kData.default or "None"
            if typeof(kDef) == "EnumItem" then
                kDef = (kDef == Enum.KeyCode.Unknown) and "None" or kDef.Name
            end
            local kMode = kData.Mode or kData.mode or "Toggle"
            local kCb = kData.Callback or kData.callback
            local kp = ownerObj:AddKeyPicker(kFlag, {
                Text = kName,
                Default = kDef,
                Mode = kMode,
                Callback = kCb,
            })
            if kp then
                kp.Set = function(s, v) return s:SetValue(v) end
            end
            return kp
        end

        return ownerObj
    end

    local function WrapGroupbox(box, secName)
        local wrapped = {}

        function wrapped:Toggle(tData)
            tData = tData or {}
            local name = tostring(tData.Name or tData.name or "Toggle")
            local flag = tData.Flag or tData.flag or MakeFlag(secName, "Toggle", name)
            local def = tData.Default
            if def == nil then
                if tData.default ~= nil then def = tData.default
                elseif tData.Value ~= nil then def = tData.Value
                elseif tData.value ~= nil then def = tData.value
                else def = false end
            end
            local cb = tData.Callback or tData.callback
            local t = box:AddToggle(flag, {
                Text = name,
                Default = def == true,
                Callback = cb,
            })
            t.Set = function(s, v) return s:SetValue(v == true) end
            t.SetVisibility = function(s, v) if s.SetVisible then s:SetVisible(v) elseif s.Row then s.Row.Visible = v end end
            AttachPickers(t, secName, name)
            return t
        end

        function wrapped:Button(bData)
            bData = bData or {}
            local name = tostring(bData.Name or bData.name or bData.Text or "Button")
            local cb = bData.Callback or bData.callback or bData.Func or function() end
            local b = box:AddButton({
                Text = name,
                Icon = bData.Icon or bData.icon,
                DoubleClick = bData.DoubleClick,
                Func = cb,
            })
            b.Press = function(s) return s:Click() end
            b.SetVisibility = function(s, v) if s.Row then s.Row.Visible = v end end
            return b
        end

        function wrapped:Slider(sData)
            sData = sData or {}
            local name = tostring(sData.Name or sData.name or "Slider")
            local flag = sData.Flag or sData.flag or MakeFlag(secName, "Slider", name)
            local minV = tonumber(sData.Min or sData.min) or 0
            local maxV = tonumber(sData.Max or sData.max) or 100
            local def = sData.Default
            if def == nil then
                if sData.default ~= nil then def = sData.default
                elseif sData.Value ~= nil then def = sData.Value
                elseif sData.value ~= nil then def = sData.value
                else def = minV end
            end
            local rounding = 0
            local dec = tonumber(sData.Decimals or sData.decimals)
            if dec and dec > 0 and dec < 1 then
                rounding = math.clamp(math.floor(-math.log10(dec) + 0.5), 0, 4)
            elseif sData.Rounding ~= nil or sData.rounding ~= nil then
                rounding = tonumber(sData.Rounding or sData.rounding) or 0
            end
            local suffix = tostring(sData.Suffix or sData.suffix or "")
            local cb = sData.Callback or sData.callback
            local sl = box:AddSlider(flag, {
                Text = name,
                Min = minV,
                Max = maxV,
                Default = tonumber(def) or minV,
                Rounding = rounding,
                Suffix = suffix,
                Callback = cb,
            })
            sl.Set = function(s, v) return s:SetValue(v) end
            sl.SetVisibility = function(s, v) if s.Row then s.Row.Visible = v end end
            return sl
        end

        function wrapped:Dropdown(dData)
            dData = dData or {}
            local name = tostring(dData.Name or dData.name or "Dropdown")
            local flag = dData.Flag or dData.flag or MakeFlag(secName, "Dropdown", name)
            local items = CleanList(dData.options or dData.Options or dData.Items or dData.items or dData.Values or {})
            local multi = (dData.Multi or dData.multi or dData.Multiple or dData.multiple) == true
            local def = dData.Default
            if def == nil then
                def = dData.default or dData.Value or dData.value
            end
            if not multi and (def == "" or def == "...") then
                def = nil
            end
            local userCb = dData.Callback or dData.callback
            local dd
            dd = box:AddDropdown(flag, {
                Text = name,
                Values = items,
                Multi = multi,
                AllowNull = not multi,
                Default = def,
                Callback = function(val)
                    if not userCb then return end
                    if multi and dd and type(dd.GetActive) == "function" then
                        userCb(dd:GetActive())
                    else
                        userCb(val)
                    end
                end,
            })
            dd.Multi = multi
            dd.Set = function(s, val)
                if multi then
                    if type(val) ~= "table" then return end
                    return s:SetValue(val)
                else
                    if type(val) == "table" then val = val[1] end
                    return s:SetValue(val)
                end
            end
            dd.Refresh = function(s, list)
                return s:SetValues(CleanList(list))
            end
            dd.RefreshOptions = function(list)
                return dd:SetValues(CleanList(list))
            end
            dd.Add = function(s, opt)
                local cur = CleanList(s.Values or {})
                if opt ~= nil and not table.find(cur, tostring(opt)) then
                    cur[#cur + 1] = tostring(opt)
                    s:SetValues(cur)
                end
            end
            dd.Remove = function(s, opt)
                local cur = {}
                for _, v in ipairs(s.Values or {}) do
                    if v ~= opt then cur[#cur + 1] = v end
                end
                s:SetValues(cur)
            end
            dd.SetVisibility = function(s, v) if s.Row then s.Row.Visible = v end end
            dd.SetText = function(s, txt)
                if s.Row then
                    local lbl = s.Row:FindFirstChildOfClass("TextLabel")
                    if lbl then lbl.Text = tostring(txt) end
                end
            end
            if userCb and ((multi and type(def) == "table" and #def > 0) or (not multi and def ~= nil)) then
                task.defer(function()
                    pcall(function()
                        if multi then userCb(dd:GetActive()) else userCb(dd.Value) end
                    end)
                end)
            end
            return dd
        end

        function wrapped:ListBox(lData)
            return self:Dropdown(lData)
        end

        function wrapped:Textbox(tData)
            tData = tData or {}
            local name = tostring(tData.Name or tData.name or "Textbox")
            local flag = tData.Flag or tData.flag or MakeFlag(secName, "Textbox", name)
            local def = tostring(tData.Default or tData.default or tData.Value or tData.value or "")
            local ph = tostring(tData.Placeholder or tData.placeholder or "")
            local cb = tData.Callback or tData.callback
            local inp = box:AddInput(flag, {
                Text = name,
                Default = def,
                Placeholder = ph,
                Numeric = (tData.Numeric or tData.numeric) == true,
                Finished = (tData.Finished or tData.finished) == true,
                Callback = cb,
            })
            inp.Set = function(s, v) return s:SetValue(v) end
            inp.SetVisibility = function(s, v) if s.Row then s.Row.Visible = v end end
            inp.SetText = function(s, txt)
                if s.Row then
                    local lbl = s.Row:FindFirstChildOfClass("TextLabel")
                    if lbl then lbl.Text = tostring(txt) end
                end
            end
            return inp
        end

        function wrapped:Label(lData)
            local text = type(lData) == "table" and tostring(lData.Name or lData.name or lData.Text or "Label") or tostring(lData or "Label")
            local lbl = box:AddLabel(text, true)
            lbl.SetVisibility = function(s, v) if s.Row then s.Row.Visible = v end end
            AttachPickers(lbl, secName, text)
            return lbl
        end

        function wrapped:Colorpicker(cData)
            if type(cData) ~= "table" then cData = { Name = tostring(cData) } end
            local name = tostring(cData.Name or cData.name or "Color")
            local lbl = self:Label({ Name = name })
            return lbl:Colorpicker(cData)
        end

        function wrapped:Keybind(kData)
            kData = kData or {}
            local name = tostring(kData.Name or kData.name or "Keybind")
            local lbl = self:Label({ Name = name })
            return lbl:Keybind(kData)
        end

        function wrapped:Divider(text)
            return box:AddDivider(text)
        end

        return setmetatable(wrapped, {
            __index = function(_, k)
                local v = box[k]
                if type(v) == "function" then
                    return function(_, ...) return v(box, ...) end
                end
                return v
            end,
        })
    end

    local function ResolveTabIcon(tabName, rawIcon)
        local key = tostring(tabName or ""):lower()
        if TabIconMap[key] then
            return TabIconMap[key]
        end
        local ico = tostring(rawIcon or "")
        if ico ~= "" then
            return ico
        end
        return "layout-grid"
    end

    function Lib:Window(data)
        data = data or {}
        local title = tostring(data.Prefix or data.Name or data.name or data.Title or "External")
        local sub = tostring(data.SubName or data.subname or data.Suffix or data.Subtitle or "")
        local logo = data.Logo or data.logo or data.Icon or "external"
        local win = self:CreateWindow({
            Title = title,
            Subtitle = sub,
            Icon = logo,
            Accent = data.Accent or Color3.fromRGB(139, 92, 246),
            Folder = self.Directory or "External",
            EnvKey = "__ExternalUI",
            ToggleKey = Enum.KeyCode.RightShift,
            ESPPreview = false,
            Watermark = true,
            KeybindList = true,
            Chat = false,
            Settings = true,
        })

        win.IsOpen = true
        function win:SetOpen(bool)
            win.IsOpen = bool == true
            Lib:SetVisible(win.IsOpen)
        end

        local function MakeTab(tabData)
            tabData = tabData or {}
            local tName = tostring(tabData.Name or tabData.name or "Tab")
            local tIcon = ResolveTabIcon(tName, tabData.Icon or tabData.icon)
            local tab = win:AddTab(tName, tIcon)

            function tab:Section(secData)
                secData = secData or {}
                local sName = tostring(secData.Name or secData.name or "Section")
                local sideRaw = secData.Side or secData.side or 1
                local isRight = (sideRaw == 2) or (type(sideRaw) == "string" and (sideRaw:lower() == "right" or sideRaw == "2"))
                local box = isRight and tab:AddRightGroupbox(sName) or tab:AddLeftGroupbox(sName)
                return WrapGroupbox(box, sName)
            end

            function tab:SubTab(subData)
                subData = subData or {}
                local subName = tostring(subData.Name or subData.name or "SubTab")
                local subObj = tab:AddSubTab(subName)
                function subObj:Section(secData)
                    secData = secData or {}
                    local sName = tostring(secData.Name or secData.name or "Section")
                    local sideRaw = secData.Side or secData.side or 1
                    local isRight = (sideRaw == 2) or (type(sideRaw) == "string" and (sideRaw:lower() == "right" or sideRaw == "2"))
                    local box = isRight and subObj:AddRightGroupbox(sName) or subObj:AddLeftGroupbox(sName)
                    return WrapGroupbox(box, sName)
                end
                return subObj
            end

            return tab
        end

        win.Tab = function(_, tabData) return MakeTab(tabData) end
        win.Page = function(_, tabData) return MakeTab(tabData) end
        win.Watermark = function(_, wmCfg)
            wmCfg = wmCfg or {}
            return Lib:CreateWatermark({
                Title = wmCfg.Name or wmCfg.Title or title,
                Logo = wmCfg.Logo or logo,
            })
        end
        win.KeybindList = function(_, klCfg)
            return Lib:CreateKeybindList(klCfg)
        end
        win.ESPPreview = function()
            return { SetVisibility = function() end }
        end
        win.Init = function()
            if win.BuildBuiltins then
                pcall(function() win:BuildBuiltins() end)
            end
        end
        win.GlobalChat = function(_, gcCfg)
            return Lib:GlobalChat(gcCfg)
        end

        return win
    end

    function Lib:FinalizeSettings(win)
        if win and win.BuildBuiltins then
            pcall(function() win:BuildBuiltins() end)
        end
    end
end


-- SECTION 12 - GLOBAL CHAT (External Cloudflare Worker backend: WebSocket + HTTP polling, Discord identity)
do
    local New, Corner, Stroke, Pad, List, Tween = Lib.New, Lib.Corner, Lib.Stroke, Lib.Pad, Lib.List, Lib.Tween

    function Lib:GlobalChat(params)
        params = params or {}
        if self._globalChat then return self._globalChat end
        local win = self.MainWindow
        if not win then return nil end

        local HttpService = game:GetService("HttpService")
        local Players = game:GetService("Players")
        local LP = Players.LocalPlayer
        local AX, AY = Enum.AutomaticSize.X, Enum.AutomaticSize.Y
        local LEFT, CENTER = Enum.TextXAlignment.Left, Enum.TextXAlignment.Center
        local EnvT = (typeof(getgenv) == "function" and getgenv()) or {}

        local function CleanUrl(u)
            u = tostring(u or "")
            u = u:gsub("^%s+", ""):gsub("%s+$", ""):gsub("/+$", "")
            return u
        end

        local did = tostring(params.DiscordId or params.discordId or EnvT.LRM_LinkedDiscordID or ""):gsub("%s+", "")
        if not did:match("^%d+$") or #did < 17 then did = "" end

        local C = {
            Name = tostring(params.Name or "Global Chat"),
            Url = CleanUrl(params.Url or params.url),
            ApiKey = tostring(params.ApiKey or params.apiKey or ""),
            DiscordId = did,
            IsOwner = params.IsOwner == true,
            Poll = tonumber(params.PollInterval) or 2.5,
            Max = tonumber(params.MaxMessages) or 80,
            Rows = {}, Seen = {}, LastId = 0, LastMeta = nil, Online = 0,
            Session = 0, Mode = "OFFLINE", LastSend = 0, Stick = true, Disposed = false, Counter = 0,
        }
        local UserId = (LP and LP.UserId) or 0
        local ClientId = (did ~= "" and ("dc-" .. did)) or (UserId > 0 and ("rbx-" .. UserId)) or ("rbx-anon-" .. math.random(100000, 999999))

        local ReqFn = (typeof(request) == "function" and request) or (typeof(http_request) == "function" and http_request)
            or (syn and typeof(syn.request) == "function" and syn.request) or (http and typeof(http.request) == "function" and http.request) or nil

        -- ===== helpers =====
        local EMOJI = {
            joy = "😂", rofl = "🤣", skull = "💀", sob = "😭", fire = "🔥", ["100"] = "💯", heart = "❤️", broken_heart = "💔",
            eyes = "👀", pray = "🙏", sunglasses = "😎", smirk = "😏", clown = "🤡", moyai = "🗿", salute = "🫡",
            thinking = "🤔", cold = "🥶", hot = "🥵", angry = "😡", pleading = "🥺", wink = "😉", ["+1"] = "👍", ["-1"] = "👎",
            thumbsup = "👍", thumbsdown = "👎", clap = "👏", wave = "👋", ok = "👌", muscle = "💪", crown = "👑", money = "💸",
            goat = "🐐", cap = "🧢", zap = "⚡", sparkles = "✨", rocket = "🚀", trophy = "🏆", gg = "🏆", check = "✅", x = "❌",
            cry = "😢", star = "⭐", angel = "😇", devil = "😈", laughing = "😆", warning = "⚠️", peace = "✌️",
        }
        local PICKER = { "😂", "🤣", "💀", "😭", "🔥", "💯", "❤️", "💔", "👀", "🙏", "😎", "😏", "😈", "🤡", "🗿", "🫡",
            "🤫", "🤔", "🥶", "🥵", "😡", "🥺", "😅", "😉", "👍", "👎", "👏", "👋", "👌", "💪", "👑", "💸",
            "🐐", "🧢", "⚡", "✨", "🚀", "🏆", "✅", "❌" }

        local function ReplaceEmojis(s)
            if type(s) ~= "string" or not s:find(":", 1, true) then return s end
            return (s:gsub(":([%w_%+%-]+):", function(n) return EMOJI[n:lower()] end))
        end

        local function HexColor(hex, fallback)
            if type(hex) ~= "string" then return fallback end
            local c = hex:gsub("^#", "")
            if #c ~= 6 then return fallback end
            local r, g, b = tonumber(c:sub(1, 2), 16), tonumber(c:sub(3, 4), 16), tonumber(c:sub(5, 6), 16)
            if not (r and g and b) then return fallback end
            return Color3.fromRGB(r, g, b)
        end

        local function Identity()
            if EnvT.StreamerModeEnabled then return "Streamer", "Streamer" end
            local u = (LP and LP.Name) or "Player"
            return u, (LP and LP.DisplayName) or u
        end

        local function ToWs(u)
            if u:sub(1, 8) == "https://" then return "wss://" .. u:sub(9) end
            if u:sub(1, 7) == "http://" then return "ws://" .. u:sub(8) end
            return u
        end

        local function WsConnect()
            if WebSocket and typeof(WebSocket.connect) == "function" then return WebSocket.connect end
            if websocket and typeof(websocket.connect) == "function" then return websocket.connect end
            if syn and syn.websocket and typeof(syn.websocket.connect) == "function" then return syn.websocket.connect end
            return nil
        end

        local function Api(method, path, body)
            if C.Url == "" then return false, 0, { error = "Global Chat URL is not configured." } end
            if not ReqFn then return false, 0, { error = "HTTP request API unavailable." } end
            local headers = { Accept = "application/json", ["X-API-Key"] = C.ApiKey }
            local bodyStr
            if body ~= nil then
                headers["Content-Type"] = "application/json"
                bodyStr = HttpService:JSONEncode(body)
            end
            local ok, res = pcall(ReqFn, { Url = C.Url .. path, Method = method, Headers = headers, Body = bodyStr })
            if not ok or type(res) ~= "table" then return false, 0, { error = "Network request failed." } end
            local status = tonumber(res.StatusCode) or 0
            local data
            if type(res.Body) == "string" and #res.Body > 0 then
                local dok, dec = pcall(function() return HttpService:JSONDecode(res.Body) end)
                if dok and type(dec) == "table" then data = dec end
            end
            return status >= 200 and status < 300, status, data or { error = "HTTP " .. status }
        end

        -- Discord avatar cache (disk + getcustomasset)
        local AvCache, AvWait = {}, {}
        local function ApplyAvatar(img, url, uid)
            img.Image = (uid and uid > 0) and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", uid) or "rbxasset://textures/ui/GuiImagePlaceholder.png"
            if type(url) ~= "string" or not url:match("^https?://") then return end
            local cached = AvCache[url]
            if cached then
                if cached ~= "FAIL" then img.Image = cached end
                return
            end
            if AvWait[url] then table.insert(AvWait[url], img) return end
            AvWait[url] = { img }
            task.spawn(function()
                local asset
                local gca = getcustomasset or getsynasset
                if gca and typeof(writefile) == "function" and ReqFn then
                    local dir = (Lib.ConfigFolder or "External") .. "/chatcache"
                    pcall(function() if not isfolder(dir) then makefolder(dir) end end)
                    local name = url:gsub("^https?://", ""):gsub("%?.*$", ""):gsub("[^%w_%-]", "_")
                    if #name > 72 then name = name:sub(#name - 71) end
                    local path = dir .. "/" .. name .. ".png"
                    local has = false
                    pcall(function() has = isfile(path) end)
                    if not has then
                        local ok, res = pcall(ReqFn, { Url = url, Method = "GET" })
                        if ok and type(res) == "table" and tonumber(res.StatusCode) == 200 and type(res.Body) == "string" and #res.Body > 64 then
                            has = pcall(writefile, path, res.Body)
                        end
                    end
                    if has then
                        local ok, id = pcall(gca, path)
                        if ok and type(id) == "string" and #id > 0 then asset = id end
                    end
                end
                AvCache[url] = asset or "FAIL"
                for _, im in ipairs(AvWait[url] or {}) do
                    if asset and im.Parent then im.Image = asset end
                end
                AvWait[url] = nil
            end)
        end

        -- ===== panel + layout =====
        local panel, frame = self:_MakePanel("GlobalChat", C.Name, "message-square", 330, win.H or 440, "right", "Global")
        C.Panel, C.Frame = panel, frame
        panel.TitleLabel.Size = UDim2.new(1, -150, 1, 0)

        local pill = New("TextButton", {
            Text = "Connecting", TextSize = 11, AutomaticSize = AX, Size = UDim2.fromOffset(0, 22),
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -68, 0.5, 0), BackgroundTransparency = 0,
            Theme = { BackgroundColor3 = "Field", TextColor3 = "SubText" }, Parent = panel.Head,
        })
        Corner(pill, 11)
        Pad(pill, 20, 0, 10, 0)
        local dot = New("Frame", {
            Size = UDim2.fromOffset(6, 6), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -12, 0.5, 0),
            Theme = { BackgroundColor3 = "Dim" }, Parent = pill,
        })
        Corner(dot, 3)

        local list = New("ScrollingFrame", {
            Name = "Feed", Position = UDim2.fromOffset(0, 44), Size = UDim2.new(1, 0, 1, -102),
            AutomaticCanvasSize = AY, ScrollBarThickness = 3, Parent = frame,
        })
        Pad(list, 10, 6, 10, 8)
        List(list, 2)

        local empty = New("TextLabel", {
            Text = "Connecting to Global Chat...", TextSize = 12, TextWrapped = true, Size = UDim2.new(1, -40, 0, 40),
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, -20), TextXAlignment = CENTER,
            Theme = { TextColor3 = "Dim" }, Parent = frame,
        })

        list:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            local s = math.max(Lib.Scale or 1, 0.01)
            C.Stick = (list.CanvasPosition.Y + list.AbsoluteWindowSize.Y / s) >= (list.AbsoluteCanvasSize.Y / s) - 40
        end)

        local function ScrollBottom()
            task.defer(function()
                task.wait()
                if list.Parent then list.CanvasPosition = Vector2.new(0, 1e6) end
            end)
        end

        -- composer
        local bar = New("Frame", {
            Size = UDim2.new(1, 0, 0, 58), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0),
            BackgroundTransparency = 1, Parent = frame,
        })
        New("Frame", { Size = UDim2.new(1, -24, 0, 1), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 0.35, Theme = { BackgroundColor3 = "Stroke" }, Parent = bar })
        local field = New("Frame", {
            Size = UDim2.new(1, -20, 0, 36), Position = UDim2.fromOffset(10, 11), BackgroundTransparency = 0,
            Theme = { BackgroundColor3 = "Field" }, Parent = bar,
        })
        Corner(field, 8)
        local fStroke = Stroke(field, "Stroke", 1, 0.3)
        local input = New("TextBox", {
            Text = "", PlaceholderText = "Message " .. C.Name .. "...", PlaceholderColor3 = Lib.Theme.Dim, TextSize = 13,
            Size = UDim2.new(1, -84, 1, 0), Position = UDim2.fromOffset(12, 0), TextXAlignment = LEFT, ClearTextOnFocus = false, Parent = field,
        })
        input.Focused:Connect(function() Tween(fStroke, { Color = Lib.Theme.Accent, Transparency = 0.1 }, 0.1) end)
        input.FocusLost:Connect(function() Tween(fStroke, { Color = Lib.Theme.Stroke, Transparency = 0.3 }, 0.1) end)

        local emojiBtn = New("TextButton", {
            Text = "", Size = UDim2.fromOffset(28, 28), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -40, 0.5, 0), Parent = field,
        })
        Lib.Icon("smile", 16, "SubText", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = emojiBtn }, ":)")
        local sendBtn = New("TextButton", {
            Text = "", Size = UDim2.fromOffset(28, 28), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0),
            BackgroundTransparency = 0, Theme = { BackgroundColor3 = "Accent" }, Parent = field,
        })
        Corner(sendBtn, 7)
        Lib.Icon("send", 14, "OnAccent", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = sendBtn }, ">")

        -- emoji popup
        local popup = New("Frame", {
            Size = UDim2.fromOffset(236, 172), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -10, 1, -62), Visible = false,
            ZIndex = 30, BackgroundTransparency = 0, Theme = { BackgroundColor3 = "Surface" }, Parent = frame,
        })
        Corner(popup, 8)
        Stroke(popup, "Stroke", 1, 0)
        local grid = New("ScrollingFrame", { Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), AutomaticCanvasSize = AY, ScrollBarThickness = 2, ZIndex = 31, Parent = popup })
        New("UIGridLayout", { CellSize = UDim2.fromOffset(32, 30), CellPadding = UDim2.fromOffset(3, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
        for i, e in ipairs(PICKER) do
            local b = New("TextButton", { Text = e, TextSize = 18, LayoutOrder = i, ZIndex = 32, BackgroundTransparency = 1, Theme = { BackgroundColor3 = "FieldHover" }, Parent = grid })
            Corner(b, 6)
            b.MouseEnter:Connect(function() b.BackgroundTransparency = 0.3 end)
            b.MouseLeave:Connect(function() b.BackgroundTransparency = 1 end)
            b.Activated:Connect(function()
                if #input.Text + #e <= 240 then input.Text = input.Text .. e end
                input:CaptureFocus()
            end)
        end
        emojiBtn.Activated:Connect(function() popup.Visible = not popup.Visible end)

        -- ===== status =====
        local function SetStatus(mode, colorKey, hint)
            C.Mode = mode
            local live = (mode == "LIVE" or mode == "POLL")
            pill.Text = live and (C.Online .. " online") or mode
            dot.BackgroundColor3 = Lib.Theme[colorKey] or Lib.Theme.Dim
            if hint and #C.Rows == 0 and empty.Parent then empty.Text = hint end
        end

        function C:SetOnline(n)
            self.Online = math.max(0, tonumber(n) or 0)
            if self.Mode == "LIVE" or self.Mode == "POLL" then pill.Text = self.Online .. " online" end
        end

        -- ===== rendering =====
        local function Trim()
            while #C.Rows > C.Max do
                local old = table.remove(C.Rows, 1)
                if old and old.Parent then old:Destroy() end
            end
        end

        local function FormatTime(ms)
            local s = tonumber(ms)
            if not s or s <= 0 then return os.date("%H:%M") end
            if s > 1e11 then s = math.floor(s / 1000) end
            return os.date("%H:%M", s)
        end

        local function Notice(text)
            if type(text) ~= "string" or text == "" then return end
            empty.Visible = false
            C.LastMeta = nil
            C.Counter += 1
            local row = New("TextLabel", {
                Text = text, TextSize = 11, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY,
                LayoutOrder = (C.LastId > 0 and C.LastId + 1) or C.Counter, TextXAlignment = CENTER, Theme = { TextColor3 = "Dim" }, Parent = list,
            })
            Pad(row, 0, 5, 0, 5)
            table.insert(C.Rows, row)
            Trim()
            ScrollBottom()
        end

        local function ClearFeed(msg)
            for _, r in ipairs(C.Rows) do if r.Parent then r:Destroy() end end
            table.clear(C.Rows)
            table.clear(C.Seen)
            C.LastMeta, C.LastId = nil, 0
            empty.Visible = true
            empty.Text = msg or "Chat cleared."
        end

        local function Render(msg, animate)
            if type(msg) ~= "table" then return end
            local id = tonumber(msg.id)
            if id then
                if C.Seen[id] then return end
                C.Seen[id] = true
                if id > C.LastId then C.LastId = id end
            end
            local raw = tostring(msg.content or "")
            if raw == "" then return end
            local content = ReplaceEmojis(raw)
            empty.Visible = false

            local mDid = tostring(msg.discordId or "")
            local mCid = tostring(msg.clientId or "")
            local mUid = tonumber(msg.userId) or 0
            local role = tostring(msg.role or "")
            local roleCol = HexColor(msg.roleColor, Lib.Theme.Accent)
            local display = tostring(msg.displayName or msg.username or "Player")
            local uname = tostring(msg.username or display)
            local at = tonumber(msg.createdAt) or (os.time() * 1000)
            local isSelf = (mCid ~= "" and mCid == ClientId) or (C.DiscordId ~= "" and mDid == C.DiscordId) or (UserId > 0 and mUid == UserId)
            local key = (mDid ~= "" and ("dc:" .. mDid)) or (mCid ~= "" and mCid) or (mUid > 0 and ("rbx:" .. mUid)) or uname
            C.Counter += 1
            local order = id or C.Counter

            if msg.isAnnouncement == true then
                C.LastMeta = nil
                local row = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1, LayoutOrder = order, Parent = list })
                Pad(row, 0, 5, 0, 5)
                local card = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 0, Theme = { BackgroundColor3 = "Card" }, Parent = row })
                Corner(card, 8)
                Stroke(card, "Accent", 1, 0.55)
                New("Frame", { Size = UDim2.new(0, 3, 1, 0), Theme = { BackgroundColor3 = "Accent" }, Parent = card })
                local body = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1, Parent = card })
                Pad(body, 14, 8, 12, 8)
                List(body, 3)
                New("TextLabel", {
                    Text = "ANNOUNCEMENT  ·  " .. display .. "  ·  " .. FormatTime(at), Font = Lib.FontBold, TextSize = 10,
                    Size = UDim2.new(1, 0, 0, 14), TextXAlignment = LEFT, LayoutOrder = 1, Theme = { TextColor3 = "Accent" }, Parent = body,
                })
                New("TextLabel", {
                    Text = content, TextSize = 13, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY,
                    TextXAlignment = LEFT, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2, Parent = body,
                })
                table.insert(C.Rows, row)
                Trim()
                if C.Stick or isSelf then ScrollBottom() end
                return
            end

            local prev = C.LastMeta
            local grouped = prev ~= nil and prev.key == key and math.abs(at - prev.at) <= 120000
            C.LastMeta = { key = key, at = at }

            local row = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY, BackgroundTransparency = 1, LayoutOrder = order, Parent = list })
            Pad(row, 4, grouped and 1 or 7, 4, 1)

            local col = New("Frame", { Size = UDim2.new(1, -42, 0, 0), Position = UDim2.fromOffset(42, 0), AutomaticSize = AY, BackgroundTransparency = 1, Parent = row })
            List(col, 2)

            if not grouped then
                local av = New("ImageLabel", { Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(0, 2), BackgroundTransparency = 0, ScaleType = Enum.ScaleType.Crop, Theme = { BackgroundColor3 = "Field" }, Parent = row })
                Corner(av, 16)
                ApplyAvatar(av, msg.avatarUrl, mUid)

                local head = New("Frame", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = 1, Parent = col })
                List(head, 6, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
                local nameLbl = New("TextLabel", {
                    Text = display, Font = Lib.FontBold, TextSize = 13, AutomaticSize = AX, Size = UDim2.fromOffset(0, 18), LayoutOrder = 1,
                    TextColor3 = (role ~= "") and roleCol or nil,
                    Theme = (role == "" and { TextColor3 = isSelf and "Accent" or "Text" }) or nil, Parent = head,
                })
                nameLbl.Name = "Name"
                if uname ~= "" and uname:lower() ~= display:lower() then
                    New("TextLabel", { Text = "@" .. uname, TextSize = 11, AutomaticSize = AX, Size = UDim2.fromOffset(0, 18), LayoutOrder = 2, Theme = { TextColor3 = "Dim" }, Parent = head })
                end
                if role ~= "" then
                    local badge = New("TextLabel", {
                        Text = role:upper(), Font = Lib.FontBold, TextSize = 9, AutomaticSize = AX, Size = UDim2.fromOffset(0, 15), LayoutOrder = 3,
                        TextColor3 = roleCol, BackgroundTransparency = 0.84, BackgroundColor3 = roleCol, Parent = head,
                    })
                    Corner(badge, 4)
                    Pad(badge, 5, 0, 5, 0)
                end
                New("TextLabel", { Text = FormatTime(at), TextSize = 10, AutomaticSize = AX, Size = UDim2.fromOffset(0, 18), LayoutOrder = 4, Theme = { TextColor3 = "Dim" }, Parent = head })
            end

            local bodyLbl = New("TextLabel", {
                Text = content, TextSize = 13, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AY,
                TextXAlignment = LEFT, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2,
                TextTransparency = animate and 0.6 or 0, Parent = col,
            })
            if animate then Tween(bodyLbl, { TextTransparency = 0 }, 0.18) end

            table.insert(C.Rows, row)
            Trim()
            if C.Stick or isSelf then ScrollBottom() end
            if not isSelf and not panel.Enabled and panel.RailButton and panel.RailButton.AddBadge then
                pcall(function() panel.RailButton:AddBadge() end)
            end
        end

        -- ===== networking =====
        local function CloseSocket()
            if C.Socket then
                pcall(function() C.Socket:Close() end)
                C.Socket = nil
            end
        end

        local function FetchSelf()
            if C.DiscordId == "" then return end
            task.spawn(function()
                local u, d = Identity()
                local path = string.format("/profile?discordId=%s&username=%s&displayName=%s", HttpService:UrlEncode(C.DiscordId), HttpService:UrlEncode(u), HttpService:UrlEncode(d))
                local ok, _, data = Api("GET", path, nil)
                if ok and type(data.profile) == "table" and data.profile.isOwner == true then C.IsOwner = true end
            end)
        end

        local function StartPolling(session)
            SetStatus("POLL", "Good", "No messages yet — say hello!")
            FetchSelf()
            task.spawn(function()
                local first = true
                while not C.Disposed and not Lib.Unloaded and session == C.Session do
                    local ok, status, data = Api("GET", string.format("/messages?since=%d&limit=60&clientId=%s", C.LastId, HttpService:UrlEncode(ClientId)), nil)
                    if C.Disposed or session ~= C.Session then return end
                    if ok and type(data) == "table" then
                        if data.online ~= nil then C:SetOnline(data.online) end
                        SetStatus("POLL", "Good", "No messages yet — say hello!")
                        if type(data.messages) == "table" then
                            for _, m in ipairs(data.messages) do Render(m, not first) end
                            first = false
                        end
                    elseif status == 401 then
                        SetStatus("AUTH ERR", "Bad", "Invalid Global Chat API key (401).")
                        return
                    else
                        SetStatus("RETRY", "Warn", "Unable to reach Global Chat — retrying...")
                    end
                    task.wait(math.max(1.2, C.Poll))
                end
            end)
        end

        function C:Disconnect()
            self.Session += 1
            CloseSocket()
            if self.Url ~= "" and self.ApiKey ~= "" and ReqFn then
                task.spawn(function() Api("POST", "/leave", { clientId = ClientId }) end)
            end
            SetStatus("OFFLINE", "Dim")
        end

        function C:Connect()
            if self.Disposed then return end
            self.Session += 1
            local session = self.Session
            CloseSocket()
            if self.Url == "" or self.ApiKey == "" then
                SetStatus("SETUP", "Warn", "Global Chat URL / API key not set.")
                return
            end
            SetStatus("SYNCING", "Warn", "Connecting to Global Chat...")
            task.spawn(function()
                local connect = WsConnect()
                if connect then
                    local u, d = Identity()
                    local wsUrl = string.format("%s/ws?key=%s&clientId=%s&userId=%d&discordId=%s&username=%s&displayName=%s",
                        ToWs(self.Url), HttpService:UrlEncode(self.ApiKey), HttpService:UrlEncode(ClientId), UserId,
                        HttpService:UrlEncode(self.DiscordId), HttpService:UrlEncode(u), HttpService:UrlEncode(d))
                    local ok, sock = pcall(connect, wsUrl)
                    if self.Disposed or session ~= self.Session then
                        if ok and sock then pcall(function() sock:Close() end) end
                        return
                    end
                    if ok and sock then
                        self.Socket = sock
                        SetStatus("LIVE", "Good", "No messages yet — say hello!")
                        local onMsg = sock.OnMessage or sock.MessageReceived
                        if onMsg then
                            onMsg:Connect(function(rawMsg)
                                if self.Disposed or session ~= self.Session or rawMsg == "pong" then return end
                                local dok, p = pcall(function() return HttpService:JSONDecode(rawMsg) end)
                                if not dok or type(p) ~= "table" then return end
                                if p.online ~= nil then self:SetOnline(p.online) end
                                if p.type == "init" then
                                    if type(p.self) == "table" and p.self.isOwner == true then self.IsOwner = true end
                                    if type(p.messages) == "table" then
                                        for _, m in ipairs(p.messages) do Render(m, false) end
                                        ScrollBottom()
                                    end
                                elseif p.type == "message" and type(p.message) == "table" then
                                    Render(p.message, true)
                                elseif p.type == "purge" then
                                    ClearFeed("Chat cleared by " .. tostring(p.by or "Owner") .. ".")
                                elseif p.type == "notice" and p.message then
                                    Notice(tostring(p.message))
                                elseif p.type == "error" and p.error then
                                    Lib:Notify({ Title = self.Name, Text = tostring(p.error), Type = "error", Duration = 3 })
                                end
                            end)
                        end
                        local onClose = sock.OnClose or sock.Closed
                        if onClose then
                            onClose:Connect(function()
                                if self.Disposed or session ~= self.Session then return end
                                self.Socket = nil
                                SetStatus("RETRY", "Warn", "Connection closed — switching to HTTP polling...")
                                task.delay(1.5, function()
                                    if not self.Disposed and session == self.Session then StartPolling(session) end
                                end)
                            end)
                        end
                        task.spawn(function()
                            while not self.Disposed and not Lib.Unloaded and session == self.Session and self.Socket == sock do
                                task.wait(25)
                                if self.Disposed or session ~= self.Session or self.Socket ~= sock then break end
                                if not pcall(function() sock:Send("ping") end) then break end
                            end
                        end)
                        return
                    end
                end
                StartPolling(session)
            end)
        end

        function C:Send(rawText)
            local text = tostring(rawText or ""):gsub("^%s+", ""):gsub("%s+$", "")
            if text == "" then return end
            if self.Url == "" or self.ApiKey == "" then
                Lib:Notify({ Title = self.Name, Text = "Global Chat URL / API key not configured.", Type = "warn", Duration = 3 })
                return
            end
            local now = os.clock()
            if not self.IsOwner and now - self.LastSend < 1.2 then
                Lib:Notify({ Title = self.Name, Text = "Slow down — wait a moment before sending again.", Type = "warn", Duration = 2 })
                return
            end
            self.LastSend = now
            popup.Visible = false
            input.Text = ""
            local u, d = Identity()
            local out = ReplaceEmojis(text):sub(1, 240)
            if self.Socket then
                local ok = pcall(function()
                    self.Socket:Send(HttpService:JSONEncode({ type = "send", content = out, username = u, displayName = d }))
                end)
                if ok then return end
                CloseSocket()
            end
            task.spawn(function()
                local ok, status, data = Api("POST", "/messages", {
                    clientId = ClientId, userId = UserId, discordId = self.DiscordId, username = u, displayName = d, content = out,
                })
                if ok and type(data) == "table" then
                    if data.online ~= nil then self:SetOnline(data.online) end
                    if data.notice then Notice(tostring(data.notice)) end
                    if type(data.message) == "table" then Render(data.message, true) end
                else
                    Lib:Notify({ Title = self.Name, Text = tostring((type(data) == "table" and data.error) or ("Failed to send (HTTP " .. tostring(status) .. ")")), Type = "error", Duration = 3 })
                end
            end)
        end

        function C:Configure(url, key)
            self.Url = CleanUrl(url)
            self.ApiKey = tostring(key or "")
            self:Connect()
        end

        sendBtn.Activated:Connect(function() C:Send(input.Text) end)
        input.FocusLost:Connect(function(enter) if enter then C:Send(input.Text) end end)
        pill.Activated:Connect(function() C:Connect() end)
        input:GetPropertyChangedSignal("Text"):Connect(function()
            if #input.Text > 240 then input.Text = input.Text:sub(1, 240) end
        end)

        -- cleanup on unload
        local prevUnload = Lib.OnUnload
        Lib.OnUnload = function()
            C.Disposed = true
            pcall(function() C:Disconnect() end)
            if type(prevUnload) == "function" then pcall(prevUnload) end
        end

        self._globalChat = C
        self.GlobalChatObj = C
        if params.AutoConnect ~= false then C:Connect() end
        return C
    end
end

return Lib

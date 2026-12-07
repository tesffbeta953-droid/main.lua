local LP=game:GetService("Players").LocalPlayer
local PGui=LP:WaitForChild("PlayerGui")
local R={}
task.spawn(function()for _,v in pairs(game:GetDescendants())do
local n=v.Name
if n=="SellAll" then R.SA=v end
if n=="Sell" then R.S=v end
if n=="Cast"or n=="Fish" then R.F=v end
if n:lower():find("luck")or n:lower():find("boost") then R.L=v end
end end)
local ST={sell=false,fish=false,luck=false}
local function fire(r)pcall(function()
if r:IsA("RemoteFunction")then r:InvokeServer()else r:FireServer()end
end)end
local sg=Instance.new("ScreenGui",PGui)
sg.ResetOnSpawn=false;sg.DisplayOrder=999
local mf=Instance.new("Frame",sg)
mf.Size=UDim2.new(0,260,0,320)
mf.Position=UDim2.new(0,10,0,120)
mf.BackgroundColor3=Color3.fromRGB(10,10,20)
Instance.new("UICorner",mf).CornerRadius=UDim.new(0,10)
local hd=Instance.new("TextLabel",mf)
hd.Size=UDim2.new(1,0,0,38)
hd.BackgroundColor3=Color3.fromRGB(60,100,255)
hd.Text="🎣 FISH SECRET SCRIPT"
hd.TextColor3=Color3.new(1,1,1)
hd.TextSize=13;hd.Font=Enum.Font.GothamBold
hd.BorderSizePixel=0
Instance.new("UICorner",hd).CornerRadius=UDim.new(0,10)
local drag,ds,dp=false,nil,nil
hd.InputBegan:Connect(function(i)if i.UserInputType.Name:find("Touch")or i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true;ds=i.Position;dp=mf.Position end end)
hd.InputChanged:Connect(function(i)if drag then local d=i.Position-ds;mf.Position=UDim2.new(dp.X.Scale,dp.X.Offset+d.X,dp.Y.Scale,dp.Y.Offset+d.Y)end end)
hd.InputEnded:Connect(function()drag=false end)
local function MkBtn(y,lbl,key)
local f=Instance.new("Frame",mf)
f.Size=UDim2.new(1,-16,0,40)
f.Position=UDim2.new(0,8,0,y)
f.BackgroundColor3=Color3.fromRGB(20,20,35)
f.BorderSizePixel=0
Instance.new("UICorner",f).CornerRadius=UDim.new(0,8)
local t=Instance.new("TextLabel",f)
t.Size=UDim2.new(0.6,0,1,0);t.Position=UDim2.new(0,8,0,0)
t.BackgroundTransparency=1;t.Text=lbl
t.TextColor3=Color3.new(1,1,1);t.TextSize=12
t.Font=Enum.Font.GothamSemibold
t.TextXAlignment=Enum.TextXAlignment.Left
local b=Instance.new("TextButton",f)
b.Size=UDim2.new(0,65,0,26)
b.Position=UDim2.new(1,-73,0.5,-13)
b.Text="OFF";b.TextSize=12
b.Font=Enum.Font.GothamBold
b.TextColor3=Color3.new(1,1,1)
b.BackgroundColor3=Color3.fromRGB(180,40,40)
b.BorderSizePixel=0
Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
b.MouseButton1Click:Connect(function()
ST[key]=not ST[key]
b.Text=ST[key] and"ON"or"OFF"
b.BackgroundColor3=ST[key] and Color3.fromRGB(40,180,80)or Color3.fromRGB(180,40,40)
end)end
MkBtn(45,"💰 Auto Sell All","sell")
MkBtn(93,"🎣 Auto Fish","fish")
MkBtn(141,"🍀 Auto Luck","luck")
local sf=Instance.new("ScrollingFrame",mf)
sf.Size=UDim2.new(1,-16,0,120)
sf.Position=UDim2.new(0,8,0,195)
sf.BackgroundColor3=Color3.fromRGB(20,20,35)
sf.BorderSizePixel=0
sf.ScrollBarThickness=2
sf.AutomaticCanvasSize=Enum.AutomaticSize.Y
sf.CanvasSize=UDim2.new(0,0,0,0)
Instance.new("UICorner",sf).CornerRadius=UDim.new(0,8)
Instance.new("UIListLayout",sf).Padding=UDim.new(0,2)
local tc=Instance.new("TextLabel",mf)
tc.Size=UDim2.new(1,-16,0,20)
tc.Position=UDim2.new(0,8,0,175)
tc.BackgroundTransparency=1
tc.Text="📋 Catch Log"
tc.TextColor3=Color3.fromRGB(255,200,50)
tc.TextSize=11;tc.Font=Enum.Font.GothamBold
tc.TextXAlignment=Enum.TextXAlignment.Left
local tot=0
local function Log(name)
tot+=1;tc.Text="📋 Catch Log — Total: "..tot
local e=Instance.new("TextLabel",sf)
e.Size=UDim2.new(1,-4,0,18)
e.BackgroundTransparency=1
local n=name:lower()
e.TextColor3=n:find("legend")or n:find("kaiju")and Color3.fromRGB(255,60,60)or n:find("mythic")or n:find("dragon")and Color3.fromRGB(180,50,255)or n:find("secret")or n:find("anomal")and Color3.fromRGB(255,200,50)or Color3.new(1,1,1)
e.Text="• "..name;e.TextSize=11
e.Font=Enum.Font.Gotham
e.TextXAlignment=Enum.TextXAlignment.Left
task.wait();sf.CanvasPosition=Vector2.new(0,sf.AbsoluteCanvasSize.Y)
end
PGui.DescendantAdded:Connect(function(o)
if o:IsA("TextLabel")then
local t=o.Text or""
local c=t:match("[Mm]enangkap%s+(.-)%s*$")or t:match("[Cc]aught%s+(.-)%s*$")
if c and#c>1 and#c<50 then Log(c)end
end end)
task.spawn(function()while task.wait(0.8)do
if ST.sell and R.SA then fire(R.SA)end
if ST.luck and R.L then fire(R.L)
elseif ST.luck then
for _,v in pairs(game:GetDescendants())do
local n=v.Name:lower()
if(n:find("luck")or n:find("boost")or n:find("bait"))and(v:IsA("RemoteEvent")or v:IsA("RemoteFunction"))then
pcall(function()if v:IsA("RemoteFunction")then v:InvokeServer()else v:FireServer()end end)
end end end
if ST.fish then
pcall(function()if R.F then fire(R.F)end end)
for _,v in pairs(PGui:GetDescendants())do
if(v:IsA("TextButton")or v:IsA("ImageButton"))then
local n=v.Name:lower()
if n:find("catch")or n:find("reel")or n:find("shake")then
pcall(function()v.MouseButton1Click:Fire()end)end end end
end end end)

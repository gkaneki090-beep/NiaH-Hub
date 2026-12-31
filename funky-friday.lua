local m=Color3 .fromRGB local bo=string.gsub local L=math.clamp local K=tostring local C=table.insert local bB=string.sub local B=task.wait local h=UDim2 .new local g=UDim2 .fromOffset local I=ipairs local j=Enum.UserInputType local bT=workspace local u=task.spawn local ag=table.clear local function bS(an,aS)return an:FindFirstChild(aS)end local function dm(an)return an:GetChildren()end local function
O(an,aS)return an:GetService(aS)end local function bR(an,aS,dh)return an:WaitForChild(aS,dh)end local function dp(an,aS)return an:IsA(aS)end if not game:IsLoaded()then game.Loaded:Wait()end local au=(getgenv and getgenv())or _G if au.NiaHFechar then pcall(au.NiaHFechar)end local function cq(by,p,ligado,cfg,az,Z)local bk=O(game,"Players").LocalPlayer local A=O(game,"UserInputService")local cf=m(16,
14,21)local bu=m(23,20,30)local aQ=m(32,28,42)local G=m(59,53,75)local ae=m(244,241,249)local ai=m(160,152,179)local cS=m(86,214,146)local ci={Rosa=m(232,62,98),Roxo=m(139,92,246),Azul=m(56,132,255),Verde=m(34,168,107),Laranja=m(235,104,36),}local ad={Completa=1,["Rápida"]=0.55,Desligada=0}local bJ={Pequena=0.85,Normal=1,Grande=1.15}local cP=O(game,"HttpService")local bp="NiaHHub-"..bo(by,"%W","")
..".json"local visual={cor="Rosa",tamanho="Normal",religar=false,animacao="Completa"}local H={}pcall(function()if isfile(bp)then H=cP:JSONDecode(readfile(bp))end end)if type(H)~="table"then H={}end for id,v in pairs(type(H.cfg)=="table"and H.cfg or{})do if az[id]and table.find(az[id],v)then cfg[id]=v elseif Z[id]and type(v)=="number"then cfg[id]=L(v,Z[id].min,Z[id].max)end end if type(H.visual)=="table"
then visual.cor=ci[H.visual.cor]and H.visual.cor or"Rosa"visual.tamanho=bJ[H.visual.tamanho]and H.visual.tamanho or"Normal"visual.religar=H.visual.religar==true visual.animacao=ad[H.visual.animacao]and H.visual.animacao or"Completa"end local s=ci[visual.cor]local cb=false pcall(function()cb=os.time()-(tonumber(readfile("NiaHHub-retomar.txt"))or 0)<240 writefile("NiaHHub-retomar.txt","0")end)au.NiaHRetomar
=function()pcall(writefile,"NiaHHub-retomar.txt",K(os.time()))end local function aa()pcall(function()local cc={}for id,v in pairs(ligado)do cc[id]=v==true end writefile(bp,cP:JSONEncode({cfg=cfg,visual=visual,ligado=cc}))end)end local cR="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"
local cv pcall(function()local bt="NiaHHub-foto-ee71ac.jpg"if not isfile(bt)then local J={}local cI="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"for i=1,64 do J[string.byte(cI,i)]=i-1 end local cr={}for i=1,#cR,4 do local a,b,c,d=string.byte(cR,i,i+3)local n=J[a]*262144+J[b]*4096+(J[c]or 0)*64+(J[d]or 0)local dd=string.char(n//65536,n//256%256,n%256)C(cr,bB(dd,1,not J[c]and 1 or
not J[d]and 2 or 3))end writefile(bt,table.concat(cr))end cv=(getcustomasset or getsynasset)(bt)end)local function D(cO,as,bD)local ah=Instance.new(cO)for k,v in pairs(bD)do ah[k]=v end ah.Parent=as return ah end local function r(ah,bD,bf,estilo)local bm=ad[visual.animacao]local dl=bm>0 and pcall(function()local di=TweenInfo.new((bf or 0.18)*bm,Enum.EasingStyle[estilo or"Quint"],Enum.EasingDirection
.Out)O(game,"TweenService"):Create(ah,di,bD):Play()end)if not dl then for k,v in pairs(bD)do ah[k]=v end end end local function Q(bf)local bm=ad[visual.animacao]if bm>0 then B(bf*bm)end end local function aq(ah,aU)D("UICorner",ah,{CornerRadius=UDim.new(0,aU)})return ah end local function w(as,tamanho,S,cor,aU)return aq(D("Frame",as,{Size=tamanho,Position=S,BackgroundColor3=cor,BorderSizePixel=0,})
,aU)end local function texto(as,aP,tamanho,S,cG,cor)return D("TextLabel",as,{Size=tamanho,Position=S,BackgroundTransparency=1,Text=aP,TextColor3=cor or ae,TextSize=14,TextTruncate=Enum.TextTruncate.AtEnd,Font=cG and Enum.Font.GothamBold or Enum.Font.GothamMedium,TextXAlignment=Enum.TextXAlignment.Left,})end local function botao(as,aP,tamanho,S,cor,aU)return aq(D("TextButton",as,{Size=tamanho,Position
=S,BackgroundColor3=cor,BorderSizePixel=0,AutoButtonColor=false,Text=aP,TextColor3=ae,TextSize=13,TextTruncate=Enum.TextTruncate.AtEnd,Font=Enum.Font.GothamBold,}),aU or 7)end local function br(as,aU,bi)if cv then D("ImageLabel",as,{Name="Foto",Size=h(1,-bi*2,1,-bi*2),Position=g(bi,bi),BackgroundTransparency=1,Image=cv,ScaleType=Enum.ScaleType.Crop,})aq(bS(as,"Foto"),aU)end end local aM={}local function
cg()for _,f in I(aM)do f()end end local function R(ah,aK)C(aM,function()r(ah,{[aK]=s},0.35)end)ah[aK]=s return ah end local function bn(b)local e=D("UIScale",b,{Scale=1})p(b.InputBegan,function(q)if q.UserInputType==j.MouseButton1 or q.UserInputType==j.Touch then r(e,{Scale=0.92},0.08)end end)p(b.InputEnded,function()r(e,{Scale=1},0.3,"Back")end)return b end local T=Instance.new("ScreenGui")T.Name
="NiaHHub"T.ResetOnSpawn=false T.IgnoreGuiInset=true T.DisplayOrder=999 T.ZIndexBehavior=Enum.ZIndexBehavior.Sibling local cF=pcall(function()T.Parent=(gethui and gethui())or O(game,"CoreGui")end)if not cF or not T.Parent then T.Parent=bR(bk,"PlayerGui")end local aD,bl=520,318 local t=w(T,g(aD,bl),h(0.5,0,0.5,0),cf,14)t.AnchorPoint=Vector2 .new(0.5,0.5)t.ClipsDescendants=true t.Active=true local cz
=D("UIStroke",t,{Color=G,Thickness=1.5})local bP=D("UIGradient",cz,{Enabled=false})local ac=D("UIScale",t,{Scale=1})local function ab()local cN=bT.CurrentCamera.ViewportSize local dk=math.min((cN.X-24)/aD,(cN.Y-20)/bl)return L(math.min(bJ[visual.tamanho],dk),0.5,1.15)end local function P()r(ac,{Scale=ab()},0.35,"Back")end P()local aO=D("Frame",t,{Size=h(1,0,0,50),BackgroundTransparency=1,Active=true
,})local cB=R(w(aO,g(28,28),g(12,11),s,8),"BackgroundColor3")local cY=texto(cB,"N",h(1,0,1,0),g(0,0),true)cY.TextXAlignment=Enum.TextXAlignment.Center br(cB,7,1)local cM=texto(aO,"NiaH Hub",g(200,20),g(50,8),true)cM.TextSize=16 texto(aO,by,g(200,16),g(50,27),false,ai).TextSize=12 local bb=botao(aO,"Parar tudo",g(92,30),h(1,-186,0,10),aQ,8)bb.Name="parar_tudo"local cQ=botao(aO,"–",g(36,30),h(1,-88,
0,10),aQ,8)local aj=botao(aO,"×",g(36,30),h(1,-48,0,10),aQ,8)aj.TextSize=18 for _,b in I({bb,cQ,aj})do bn(b)end local function ck(as,tamanho,S,cJ)local l=R(D("ScrollingFrame",as,{Size=tamanho,Position=S,BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=s,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=h(),AutomaticCanvasSize=Enum.AutomaticSize.Y,}),"ScrollBarImageColor3")D("UIListLayout",l,{Padding=UDim.new(0,cJ),SortOrder=Enum.SortOrder.LayoutOrder})return l end local bH=w(t,g(118,33),g(12,54),aQ,9)local aV=R(w(bH,g(3,16),h(0,0,0.5,-8),s,2),"BackgroundColor3")local function df(E,q)if ad[visual.animacao]==0 then return end local e=ac.Scale local x,y=(q.Position.X-E.AbsolutePosition.X)/e,(q.Position.Y-E.AbsolutePosition.Y)/e local o=w(E,g(0,0),g(x,y),ae,400)o.AnchorPoint
=Vector2 .new(0.5,0.5)o.BackgroundTransparency=0.88 r(o,{Size=g(620,620),BackgroundTransparency=1},0.55)u(function()B(0.6)o:Destroy()end)end local bZ=ck(t,h(0,118,1,-100),g(12,54),3)bZ.ScrollBarThickness=0 local cn=w(t,h(1,-24,0,30),h(0,12,1,-40),bu,9)local bj=w(cn,g(8,8),h(0,12,0.5,-4),G,4)local be=texto(cn,"",h(1,-40,1,0),g(28,0),false,ai)be.TextSize=13 local al=0 local function co(ct)al+=1 local
dn=al local cw=bS(T,"Aviso")if cw then cw:Destroy()end local a=w(T,g(250,42),h(0.5,0,0,-50),bu,12)a.Name="Aviso"a.AnchorPoint=Vector2 .new(0.5,0)a.ZIndex=30 D("UIStroke",a,{Color=G,Thickness=1})w(a,g(8,8),h(0,14,0.5,-4),s,4)texto(a,ct,h(1,-44,1,0),g(32,0),true).TextSize=13 local bf=w(a,h(1,-24,0,2),h(0,12,1,-5),s,1)r(a,{Position=h(0.5,0,0,16)},0.45,"Back")pcall(function()O(game,"TweenService"):Create(
bf,TweenInfo.new(2.4,Enum.EasingStyle.Linear),{Size=h(0,0,0,2)}):Play()end)u(function()B(2.5)if dn==al and a.Parent then r(a,{Position=h(0.5,0,0,-50)},0.25)B(0.3)a:Destroy()end end)end local ao={}local pagina,bE local bF local aB={}local function bK(nome)local n=0 for _,c in I(aB)do if(not nome or c.aba==nome)and c.funcao and ligado[c.id]then n+=1 end end return n end local aJ=false local function
bz(nome)local U=ao[bF]local a=ao[nome]local dj=U and U.lugar>a.lugar and-1 or 1 local cU=bF~=nome bF=nome for cT,x in pairs(ao)do x.pagina.Visible=cT==nome end r(bH,{Position=g(12,54+(a.lugar-1)*36)},0.32)if cU then aV.Size=g(3,26)aV.Position=h(0,0,0.5,-13)r(aV,{Size=g(3,16),Position=h(0,0,0.5,-8)},0.45,"Back")a.pagina.Position=g(142,54+22*dj)r(a.pagina,{Position=g(142,54)},0.32)end end local function
V()for n,a in pairs(ao)do local aw=n==bF r(a.nome,{TextColor3=aw and ae or ai})local ap=bK(n)a.conta.Visible=ap>0 if a.numero.Text~=K(ap)then a.numero.Text=K(ap)a.pulo.Scale=0.5 r(a.pulo,{Scale=1},0.35,"Back")end end local ap=bK()r(bj,{BackgroundColor3=ap>0 and cS or G})aJ=ap>0 bb.Visible=ap>0 end local aA=0 local ay local function aba(nome)aA+=1 local b=botao(bZ,"",h(1,0,0,33),h(),aQ,9)b.Name="aba_"
..nome b.LayoutOrder=aA b.BackgroundTransparency=1 local n=texto(b,nome,h(1,-40,1,0),g(14,0),true,ai)n.TextSize=13 local conta=R(w(b,g(20,18),h(1,-26,0.5,-9),s,9),"BackgroundColor3")local am=texto(conta,"",h(1,0,1,0),h(),true)am.TextSize=11 local pulo=D("UIScale",conta,{Scale=1})am.TextXAlignment=Enum.TextXAlignment.Center pagina=ck(t,h(1,-154,1,-100),g(142,54),6)pagina.Visible=false bE=0 ay=nome ao[
nome]={botao=b,pagina=pagina,lugar=aA,pulo=pulo,nome=n,conta=conta,numero=am}p(b.Activated,function()bz(nome)V()end)end local function aH(nome,cK)bE+=1 local E=botao(pagina,"",h(1,-8,0,cK or 44),h(),aQ,10)E.LayoutOrder=bE E.ClipsDescendants=true p(E.InputBegan,function(q)if q.UserInputType==j.MouseButton1 or q.UserInputType==j.Touch then df(E,q)end end)texto(E,nome,h(1,-146,0,44),g(14,0))return E end
local cE={antiAfk=true,religar=true}local function bc(nome,id,bw)local E=aH(nome)E.Name="chave_"..id local av=w(E,g(44,24),h(1,-58,0.5,-12),G,12)local bO=w(av,g(18,18),g(3,3),ae,9)local function pintar()r(av,{BackgroundColor3=ligado[id]and s or G})bO.Size=g(18,18)r(bO,{Position=g(ligado[id]and 23 or 3,3)},0.32,"Back")end p(E.InputBegan,function(q)if q.UserInputType==j.Touch or q.UserInputType==j.MouseButton1
then r(bO,{Size=g(24,18),Position=g(ligado[id]and 17 or 3,3)},0.1)end end)p(E.InputEnded,function()pintar()end)C(aB,{id=id,aba=ay,funcao=not cE[id]and not bw,pintar=pintar})C(aM,pintar)p(E.Activated,function()ligado[id]=not ligado[id]pintar()V()aa()end)ligado[id]=bw==true local U if type(H.ligado)=="table"then U=H.ligado[id]end if type(U)=="boolean"and(visual.religar or bw or cb)then ligado[id]=U end
pintar()end p(bb.Activated,function()local n=bK()co(n==1 and"1 função desligada"or n.." funções desligadas")for _,c in I(aB)do if c.funcao then ligado[c.id]=false c.pintar()end end V()aa()end)local F=w(t,h(1,-24,1,-62),g(12,50),bu,12)F.Visible=false F.Active=true F.ZIndex=20 D("UIStroke",F,{Color=G,Thickness=1})local bA=texto(F,"",h(1,-110,0,44),g(16,0),true)local ar=botao(F,"Voltar",g(76,30),h(1,
-86,0,8),G,8)local N bn(ar)local ax=0 local function at()local bG=ax r(F,{Position=h(0,12,1,10)},0.22)u(function()Q(0.2)if bG==ax then F.Visible=false end end)end p(ar.Activated,at)local function ce(nome,bq,cl,ch)if N then N:Destroy()end bA.Text=nome N=ck(F,h(1,-20,1,-54),g(10,46),5)for i,v in I(bq)do local ca=v==cl local b=botao(N,"",h(1,-8,0,38),h(),ca and s or aQ,9)b.Name="op_"..v b.LayoutOrder
=i texto(b,v,h(1,-28,1,0),g(14,0),ca)b.Activated:Connect(function()at()ch(v)end)end ax+=1 F.Position=h(0,12,1,10)F.Visible=true r(F,{Position=g(12,50)},0.34)end local function aE(nome,bq,cZ,bg)local E=aH(nome)E.Name="escolha_"..nome local cA=w(E,g(126,30),h(1,-136,0,7),G,8)local J=texto(cA,cZ(),h(1,-30,1,0),g(10,0),true)J.TextSize=13 local dg=texto(cA,"›",g(16,28),h(1,-20,0,0),true,ai)dg.TextSize=
17 p(E.Activated,function()ce(nome,bq,cZ(),function(v)bg(v)J.Text=v aa()end)end)end local function bx(nome,id)aE(nome,az[id],function()return cfg[id]end,function(v)cfg[id]=v end)end local function numero(nome,id)local E=aH(nome,62)local l=Z[id]local J=texto(E,"",g(44,30),h(1,-90,0,7),true)J.TextXAlignment=Enum.TextXAlignment.Center local bL=D("TextButton",E,{Size=h(1,-28,0,22),Position=h(0,14,1,-24
),BackgroundTransparency=1,Text="",AutoButtonColor=false,})bL.Name="barra_"..id local av=w(bL,h(1,0,0,4),h(0,0,0.5,-2),G,2)local cX=R(w(av,h(0,0,1,0),h(),s,2),"BackgroundColor3")local bO=w(av,g(14,14),h(),ae,7)local function bg(v)v=l.min+math.floor((v-l.min)/l.passo+0.5)*l.passo cfg[id]=L(v,l.min,l.max)local bC=(cfg[id]-l.min)/(l.max-l.min)J.Text=K(cfg[id])cX.Size=h(bC,0,1,0)bO.Position=h(bC,-7,0.5
,-7)end for texto,x in pairs({["-"]=-122,["+"]=-42})do p(botao(E,texto,g(32,30),h(1,x,0,7),G,8).Activated,function()bg(cfg[id]+(texto=="+"and l.passo or-l.passo))aa()end)end local aI,aN=pagina,nil local function bN(q)local bC=(q.Position.X-bL.AbsolutePosition.X)/math.max(bL.AbsoluteSize.X,1)bg(l.min+L(bC,0,1)*(l.max-l.min))end p(bL.InputBegan,function(q)if q.UserInputType==j.MouseButton1 or q.UserInputType
==j.Touch then aN=q aI.ScrollingEnabled=false bN(q)end end)p(A.InputChanged,function(q)if aN and(q==aN or aN.UserInputType==j.MouseButton1 and q.UserInputType==j.MouseMovement)then bN(q)end end)p(A.InputEnded,function(q)if aN and q==aN then aN=nil aI.ScrollingEnabled=true aa()end end)bg(cfg[id])end local function cH(nome,bU,funcao,...)local de={...}local b=R(botao(aH(nome),bU,g(76,30),h(1,-86,0,7)
,s,8),"BackgroundColor3")bn(b)p(b.Activated,function()u(funcao,unpack(de))end)end local function bd(nome)pagina,bE,ay=ao[nome].pagina,100,nome end local function cm(nome)if not ao.Visual then aba("Visual")local cC={}for _,c in I({"Rosa","Roxo","Azul","Verde","Laranja"})do C(cC,c)end aE("Cor do painel",cC,function()return visual.cor end,function(v)visual.cor=v s=ci[v]cg()end)aE("Tamanho",{"Pequena"
,"Normal","Grande"},function()return visual.tamanho end,function(v)visual.tamanho=v P()end)aE("Animações",{"Completa","Rápida","Desligada"},function()return visual.animacao end,function(v)visual.animacao=v end)bc("Religar tudo ao abrir","religar")ligado.religar=visual.religar aB[#aB].pintar()p(bS(pagina,"chave_religar").Activated,function()visual.religar=ligado.religar aa()end)end bz(nome)V()end local
z=R(botao(T,"N",g(48,48),h(0,16,0.3,0),s,24),"BackgroundColor3")z.TextSize=20 z.Visible=false br(z,22,2)D("UIStroke",z,{Color=cf,Thickness=2})local ak=false local function aW(dc,cL)local aG,cs,M p(dc.InputBegan,function(q)if q.UserInputType==j.MouseButton1 or q.UserInputType==j.Touch then aG,cs,M=q,q.Position,cL.Position ak=false end end)p(A.InputChanged,function(q)if not aG then return end local cW
=aG.UserInputType==j.MouseButton1 and q.UserInputType==j.MouseMovement if q==aG or cW then local d=q.Position-cs ak=ak or d.Magnitude>8 cL.Position=h(M.X.Scale,M.X.Offset+d.X,M.Y.Scale,M.Y.Offset+d.Y)end end)p(A.InputEnded,function(q)if q==aG then aG=nil end end)end aW(aO,t)aW(z,z)local W=D("UIScale",z,{Scale=1})local cy=0 local af=t.Position local aw=true local function bs(aC)if aC==aw then return end
aw=aC cy+=1 local bG=cy if ad[visual.animacao]==0 then t.Visible,z.Visible=aC,not aC W.Scale=1 P()return end local b=z.Position local bW=h(b.X.Scale,b.X.Offset+24,b.Y.Scale,b.Y.Offset+24)if aC then r(W,{Scale=0.02},0.15)t.Position=bW ac.Scale=0.08 t.Visible=true r(ac,{Scale=ab()},0.4,"Back")r(t,{Position=af},0.36)u(function()Q(0.16)if bG==cy then z.Visible=false end end)else af=t.Position r(ac,{Scale
=0.08},0.28)r(t,{Position=bW},0.28)u(function()Q(0.2)if bG~=cy then return end t.Visible=false t.Position=af W.Scale=0.02 z.Visible=true r(W,{Scale=1},0.4,"Back")end)end end local function bQ()if ad[visual.animacao]==0 then return end local cj=w(t,h(1,0,1,0),h(),cf,14)cj.ZIndex=40 local n=w(cj,g(56,56),h(0.5,0,0.5,0),s,16)n.AnchorPoint=Vector2 .new(0.5,0.5)local bM=texto(n,"N",h(1,0,1,0),h(),true)
bM.TextXAlignment=Enum.TextXAlignment.Center bM.TextSize=28 br(n,14,2)t.Size=g(84,84)ac.Scale=0.02 r(ac,{Scale=ab()},0.45,"Back")u(function()Q(0.55)r(t,{Size=g(aD,bl)},0.5)Q(0.3)r(n,{Position=g(26,25),Size=g(28,28)},0.4)r(bM,{TextSize=14},0.4)Q(0.2)r(cj,{BackgroundTransparency=1},0.35)Q(0.36)t.Size=g(aD,bl)cj:Destroy()end)end u(bQ)u(function()local bh,U,bI=0,nil,nil while T.Parent do local aY=aJ and
ad[visual.animacao]>0 and t.Visible if aY~=U or s~=bI then U,bI=aY,s pcall(function()bP.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,G),ColorSequenceKeypoint.new(0.35,s),ColorSequenceKeypoint.new(0.65,s),ColorSequenceKeypoint.new(1,G),})end)bP.Enabled=aY cz.Color=aY and m(255,255,255)or G end if aY then bh=(bh+4)%360 bP.Rotation=bh bj.BackgroundTransparency=0.3+0.3*math.sin(math.rad(bh*2))
B(0.03)else bj.BackgroundTransparency=0 B(0.25)end end end)au.NiaHAviso,au.NiaHAbertura=co,bQ p(cQ.Activated,function()bs(false)end)p(z.Activated,function()if not ak then bs(true)end end)p(A.InputBegan,function(q)if q.KeyCode==Enum.KeyCode.RightControl then bs(not aw)end end)return T,t,aj,be,ao,aba,cm,bd,aH,bc,bx,numero,cH,D,texto,ae,s end local cD=O(game,"Players")local A=O(game,"UserInputService")local aL=O(game,"VirtualUser")local bk=cD.LocalPlayer local da=(getgenv and getgenv())or _G local cfg={estilo="Perfeito",variacao=20,erro=2,atraso=0,}local Z={variacao={min=0,max=60,passo=5},erro={min=0,max=20,passo=1},atraso={min=-80,max=80,passo=5},}local az={estilo={"Perfeito","Humano"}}local ligado={}local aF=true local aT={}local aZ="Carregando..."local function p(bj,funcao)local c=bj:Connect(
funcao)C(aT,c)return c end local bX=[==[
local origem = ...
local canal = type(origem) == "table" and origem or get_comm_channel(origem)
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local eu = Players.LocalPlayer
local cfg = {}
local ultimoSinal = os.clock()
local estado = "Procurando o jogo"
local jogo, campoAtual
local apertadas, perdidas = 0, 0
local planos = setmetatable({}, { __mode = "k" })
local seguras = {}
local conexoes = {}
local vivo = true
local function acharJogo()
for _, t in pairs(getgc(true)) do
if type(t) == "table" and type(rawget(t, "VSRG")) == "table" and rawget(t, "Configs") ~= nil then
return t
end
end
return nil
end
local function sozinho(partida)
local mapa = workspace:FindFirstChild("Map")
local palcos = mapa and mapa:FindFirstChild("Stages")
if not palcos then
return false, "Palco nao encontrado"
end
local meu
for _, palco in ipairs(palcos:GetChildren()) do
local lugares = palco:FindFirstChild("Workspaces")
if lugares and lugares:FindFirstChild(eu.Name, true) then
meu = lugares
break
end
end
if not meu then
return false, "Suba num palco"
end
for _, o in ipairs(meu:GetDescendants()) do
if o.Name ~= eu.Name and Players:FindFirstChild(o.Name) then
return false, "Tem adversario: agora e com voce"
end
end
local placar = partida.Scores and partida.Scores.Scores
if type(placar) == "table" then
for nome in pairs(placar) do
if tostring(nome) ~= eu.Name and Players:FindFirstChild(tostring(nome)) then
return false, "Tem adversario: agora e com voce"
end
end
end
return true
end
local function soltarTudo()
for faixa in pairs(seguras) do
if campoAtual then
pcall(campoAtual.HitLane, campoAtual, faixa, false, os.clock())
end
end
table.clear(seguras)
end
local function parar(motivo)
soltarTudo()
estado = motivo
end
local function planejar(nota)
local p = planos[nota]
if not p then
p = { desvio = 0 }
if cfg.estilo == "Humano" then
local soma = math.random() + math.random() + math.random() - 1.5
p.desvio = soma / 1.5 * cfg.variacao / 1000
p.pular = math.random() * 100 < cfg.erro
if p.pular then
perdidas += 1
end
end
planos[nota] = p
end
return p
end
local soloOk, soloMotivo, soloQuando = false, nil, 0
local function passo(dt)
if not cfg.ligado then
return parar("Desligado")
end
if not jogo then
return
end
local campo = jogo.VSRG.GameHandler and jogo.VSRG.GameHandler.Field
local partida = campo and campo.Game
if not partida or partida.Ending or not campo.Lanes then
soloQuando = 0
return parar("Esperando a musica")
end
if campo ~= campoAtual then
soltarTudo()
campoAtual = campo
apertadas, perdidas, soloQuando = 0, 0, 0
end
local relogio = os.clock()
if relogio - soloQuando > 0.25 then
soloOk, soloMotivo = sozinho(partida)
soloQuando = relogio
end
if not soloOk then
return parar(soloMotivo)
end
estado = "Tocando"
local ritmo = partida.AdjustedPlayback or 1
local amostra = partida.TimePositionSample
local base, quando = partida.TimePosition or 0, relogio
if type(amostra) == "table" and type(amostra.Clock) == "number" then
base, quando = amostra.Position or 0, amostra.Clock
end
local agora = base + math.clamp(relogio - quando, -0.25, 0.25) * ritmo
local function instante(tempo)
return quando + math.clamp((tempo - base) / ritmo, -0.249, 0.249)
end
local folga = math.min(dt, 0.05) * ritmo
for faixa, fim in pairs(seguras) do
if agora + folga >= fim then
campo:HitLane(faixa, false, instante(fim))
seguras[faixa] = nil
end
end
local ignorar = jogo.Configs.VSRG and jogo.Configs.VSRG.IgnoredNoteTypes or {}
for faixa, dados in pairs(campo.Lanes) do
local prontas = {}
for _, nota in pairs(type(dados.Notes) == "table" and dados.Notes or {}) do
local tipo = nota.NoteData and nota.NoteData.Type
local ruim = tipo and table.find(ignorar, tipo)
if type(nota.Time) == "number" and not nota.Hit and not nota.Cleaned and not ruim
and agora + 0.2 * ritmo >= nota.Time and agora - nota.Time < 0.15 * ritmo
then
local p = planejar(nota)
local alvo = nota.Time + (p.desvio + cfg.atraso / 1000) * ritmo
if not p.pular and not p.feita and agora + folga >= alvo then
p.feita, p.alvo = true, alvo
table.insert(prontas, nota)
end
end
end
table.sort(prontas, function(a, b)
return a.Time < b.Time
end)
for _, nota in ipairs(prontas) do
local alvo = planos[nota].alvo
if seguras[faixa] then
campo:HitLane(faixa, false, instante(alvo))
end
campo:HitLane(faixa, true, instante(alvo))
apertadas += 1
seguras[faixa] = math.max(nota.Time + (tonumber(nota.Length) or 0), alvo + 0.03 * ritmo)
end
end
end
table.insert(conexoes, canal.Event:Connect(function(tipo, dados)
if tipo == "cfg" then
cfg, ultimoSinal = dados, os.clock()
end
end))
table.insert(conexoes, RunService.RenderStepped:Connect(function(dt)
local ok, falha = pcall(passo, dt)
if not ok then
pcall(soltarTudo)
estado = "Erro: " .. tostring(falha)
end
end))
task.spawn(function()
while vivo do
if not jogo then
local ok, achou = pcall(acharJogo)
jogo = ok and achou or nil
if not jogo then
estado = ok and "Procurando o jogo" or "Executor sem getgc"
end
end
canal:Fire("estado", { texto = estado, apertadas = apertadas, perdidas = perdidas })
if os.clock() - ultimoSinal > 3 then
vivo = false
end
task.wait(0.25)
end
soltarTudo()
for _, c in ipairs(conexoes) do
c:Disconnect()
end
end)
]==]local aX local ba={apertadas=0,perdidas=0}local function bY(db,cx)if db=="estado"and aF then aZ=cx.texto ba=cx end end local function bv()local cd=bR(bk,"PlayerScripts",20)local cu=cd and bR(cd,"ClientActor",20)if cu and run_on_actor and create_comm_channel then local id id,aX=create_comm_channel()p(aX.Event,bY)run_on_actor(cu,bX,id)return end if cu then
aZ="Seu executor nao tem run_on_actor"return end local aR={}aX={Fire=function(_,...)for f in pairs(aR)do f(...)end end,}local bV={Fire=function(_,...)bY(...)end,Event={Connect=function(_,f)aR[f]=true return{Disconnect=function()aR[f]=nil end,}end,},}loadstring(bX)(bV)end u(function()local dl,cV=pcall(bv)if not dl then aZ="Nao iniciou: "..K(cV)end while aF and aX do aX:Fire("cfg",{ligado=ligado.tocar
==true,estilo=cfg.estilo,variacao=cfg.variacao,erro=cfg.erro,atraso=cfg.atraso,})B(0.3)end end)p(bk.Idled,function()if ligado.antiAfk then pcall(function()aL:CaptureController()aL:ClickButton2(Vector2 .new(0,0))end)end end)local T,t,aj,be,ao,aba,cm,bd,aH,bc,bx,numero,cH,D,texto,ae,s=cq("Funky Friday",p,ligado,cfg,az,Z)aba("Tocar")bc("Auto play (só no Solo)","tocar")bx("Estilo","estilo")bc("Anti-AFK"
,"antiAfk")aba("Ajustes")numero("Atraso (ms)","atraso")numero("Variação humana (ms)","variacao")numero("Notas perdidas (%)","erro")cm("Tocar")u(function()while aF do be.Text=aZ.."  |  Notas "..ba.apertadas..(ba.perdidas>0 and"  |  Puladas "..ba.perdidas or"")B(0.2)end end)local function cp()aF=false ag(ligado)for _,c in I(aT)do c:Disconnect()end ag(aT)T:Destroy()da.NiaHFechar=nil end da.NiaHFechar
=cp p(aj.Activated,cp)print("[NiaH Hub] carregado")

-- ModuleScript para uso no cliente. O contêiner deve ter proporção 1774:212.
local TweenService = game:GetService("TweenService")
local function montar(painel, ids, inicial)
    local function criar(tipo, nome, pai, camada)
        local item = Instance.new(tipo)
        item.Name = nome
        item.BackgroundTransparency = 1
        item.BorderSizePixel = 0
        item.Size = UDim2.fromScale(1,1)
        item.ZIndex = painel.ZIndex + camada
        item.Parent = pai
        return item
    end
    local raiz = criar("Frame","BarraXP",painel,0)
    local fundo = criar("Frame","Trilho",raiz,0)
    fundo.Position = UDim2.fromScale(0.128,0.35)
    fundo.Size = UDim2.fromScale(0.744,0.36)
    fundo.BackgroundColor3 = Color3.fromRGB(12,9,26)
    fundo.BackgroundTransparency = 0
    local janela = criar("Frame","Progresso",fundo,1)
    janela.BackgroundTransparency = 0
    janela.BackgroundColor3 = Color3.fromRGB(14,57,151)
    janela.ClipsDescendants = true
    local function tamanho(valor)
        return UDim2.fromScale(math.clamp(valor,0,1),1)
    end
    janela.Size = tamanho(inicial or 0)
    local function imagem(pai,nome,z)
        local item = criar("ImageLabel",nome,pai,z)
        item.Image = ids[nome]
        return item
    end
    local function onda(nome,z,tempo,de,ate,altura)
        local item = imagem(janela,nome,z)
        item.AnchorPoint = Vector2.new(0.5,0.5)
        item.Size = UDim2.fromScale(1.68,altura)
        item.Position = UDim2.fromScale(de,0.5)
        local movimento = TweenService:Create(item,
            TweenInfo.new(tempo,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),
            {Position=UDim2.fromScale(ate,0.5)})
        movimento:Play()
    end
    onda("Azul",2,3.7,0.34,0.66,2.05)
    onda("Ouro",3,5.2,0.65,0.35,1.2)
    imagem(raiz,"Moldura",4)
    local atual
    local function atualizar(fracao, imediato)
        if atual then atual:Cancel() end
        if imediato then
            janela.Size = tamanho(fracao)
            return
        end
        atual = TweenService:Create(janela,TweenInfo.new(0.32,Enum.EasingStyle.Quad,
            Enum.EasingDirection.Out),{Size=tamanho(fracao)})
        atual:Play()
    end
    return atualizar, function() raiz:Destroy() end
end
return montar

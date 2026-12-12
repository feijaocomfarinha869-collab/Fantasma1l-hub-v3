local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local virtualInputManager = game:GetService("VirtualInputManager")
local userInputService = game:GetService("UserInputService")
local textChatService = game:GetService("TextChatService")
local coreGui = game:GetService("CoreGui")
local tweenService = game:GetService("TweenService")
local starterGui = game:GetService("StarterGui")
local guiService = game:GetService("GuiService")
local teleportService = game:GetService("TeleportService")
local soundService = game:GetService("SoundService")
local lighting = game:GetService("Lighting")
local httpService = game:GetService("HttpService")

local function f1()
  local localPlayer, currentCamera, v26, v27, v30, v33, v34, v35, method, v37, v38, v39, v40,
    v41, v42, v43, v44, v45, count2, v46, v47, color, nightHubESPFolder, v48, getChild, v49,
    v50, v51, v52, v53, v54, v55, carrosSpawnados, v56, v57, v58, v59, v60, v61, flySpeed, v62,
    v63, v64, connect, options

  do
    localPlayer = players.LocalPlayer
    currentCamera = workspace.CurrentCamera
    v26 = workspace

    v27 = {}
    v27.kitk4tPropCache = {}
    v27.kitk4tLastPropCacheUpdate = 0
    v27.orbitPropConn = nil

    function v27.GetKitK4tMyProps()
      local v28 = tick()

      if v28 - v27.kitk4tLastPropCacheUpdate < 0.5 and #v27.kitk4tPropCache > 0 then
        return v27.kitk4tPropCache
      else
        v27.kitk4tPropCache = {}
        local workspaceCom = v26:FindFirstChild("WorkspaceCom")

        if not workspaceCom then
          return v27.kitk4tPropCache
        end

        for index2, value2 in ipairs(workspaceCom:GetChildren()) do
          for index3, value3 in ipairs(value2:GetChildren()) do
            if string.find(value3.Name, localPlayer.Name)
              and value3:FindFirstChild("SetCurrentCFrame") then
              table.insert(v27.kitk4tPropCache, value3)
            end
          end
        end

        v27.kitk4tLastPropCacheUpdate = v28
        return v27.kitk4tPropCache
      end
    end

    local playerGui = localPlayer:WaitForChild("PlayerGui")
    local nightHubRuntime = playerGui:FindFirstChild("NightHubRuntime")

    if not nightHubRuntime then
      nightHubRuntime = Instance.new("Folder")
      nightHubRuntime.Name = "NightHubRuntime"
      nightHubRuntime.Parent = playerGui
    end

    nightHubRuntime:SetAttribute("Active", true)
    nightHubRuntime:SetAttribute("Version", "Night Hub Normal")
  end

  do
    local v29 = {
      hola_jbs = true,
      lostsoul4044 = true,
      brasilapenas = true,
      kayojjp_o = true,
      kayojjp_0 = true,
      darkadm_ofc = true,
      nao_sounick = true,
      arthur2016e7 = true,
      wollthayfc = true,
      wollthay_official = true,
      ieidrjeisjrhru = true,
      scripterr77777 = true,
      emand368sa = true,
      bloodaideea5 = true,
      dddddmv8 = true,
      renegado6661l = true,
      jjwjsjskskks = true,
      can129229 = true,
      prime_n204 = true,
      Veitakou_Alt = true,
    }

    v30 = localPlayer
    v30 = localPlayer and v29[string.lower(localPlayer.Name)] == true

    task.spawn(function()
      local v31, v32 = pcall(function()
        loadstring(game:HttpGet("https://gist.githubusercontent.com/ShadowXxx666/a8e089b31f444594d1002cd9dec79538/raw/6b7834560f8611d0b240fd3a13a6dea02cc84ce7/Night"))()
      end)

      if not v31 then
        warn("[Night Hub] Não foi possível iniciar o painel Admin: " .. tostring(v32))
      end
    end)

    v33 = "NIGHT_HUB_" .. tostring(math.random(100000, 999999))
    v34 = true
    v35 = {}

    v27.Tasks = {}

    function v27.AddTask(p1, p2)
      v27.Tasks[p1] = p2
    end

    function v27.RemoveTask(p3)
      v27.Tasks[p3] = nil
    end

    local heartbeat = runService.Heartbeat

    table.insert(v35, heartbeat:Connect(function(p4)
      if not v34 then
        return
      end

      for key, value4 in pairs(v27.Tasks) do
        if not pcall(value4, p4) then
          v27.Tasks[key] = nil
        end
      end
    end))
  end

  function v27.ScanChunked(p5, fn, p6)
    local v36 = p6 or 400
    local count = 0

    for index4, value5 in ipairs(p5:GetDescendants()) do
      fn(value5)
      count = count + 1

      if count % v36 == 0 then
        task.wait()
      end
    end
  end

  method = "Prop"
  v37 = false
  v38 = false
  v39 = false
  v40 = false
  v41 = false
  v42 = false
  v43 = false
  v44 = false
  v45 = 10
  count2 = 0
  v46 = false
  v47 = false
  color = Color3.fromRGB(170, 0, 255)

  nightHubESPFolder = Instance.new("Folder")
  nightHubESPFolder.Name = "NightHub_ESP_Folder"

  pcall(function() nightHubESPFolder.Parent = coreGui end)
  v48 = "Babygirl"
  getChild = false
  v49 = false
  v50 = false
  v51 = false
  v52 = false
  v53 = false
  v54 = false
  v55 = "FloorCushion"
  carrosSpawnados = "..."
  v56 = false
  v57 = false
  v58 = {}
  v59 = ""
  v60 = 0
  v61 = false
  flySpeed = 50
  v62 = false
  v63 = false
  v64 = 1

  local function f2(text)
    task.spawn(function()
      local v65 = gethui and gethui() or coreGui
        or localPlayer:FindFirstChildOfClass("PlayerGui")

      local nightCustomAvisoGui = v65:FindFirstChild("NightCustomAvisoGui")

      if nightCustomAvisoGui then
        nightCustomAvisoGui:Destroy()
      end

      local nightCustomAvisoGui2 = Instance.new("ScreenGui")
      nightCustomAvisoGui2.Name = "NightCustomAvisoGui"
      nightCustomAvisoGui2.ResetOnSpawn = false
      nightCustomAvisoGui2:SetAttribute("NightID", v33)

      pcall(function() nightCustomAvisoGui2.Parent = v65 end)

      local frame = Instance.new("Frame")
      frame.Size = UDim2.new(0, 310, 0, 42)
      frame.Position = UDim2.new(0.5, -155, 0.12, 0)
      frame.BackgroundColor3 = Color3.fromRGB(20, 10, 30)
      frame.BorderSizePixel = 0
      frame.Parent = nightCustomAvisoGui2

      local uiStroke = Instance.new("UIStroke")
      uiStroke.Color = Color3.fromRGB(37, 122, 247)
      uiStroke.Thickness = 2
      uiStroke.Parent = frame

      local uiCorner = Instance.new("UICorner")
      uiCorner.CornerRadius = UDim.new(0, 8)
      uiCorner.Parent = frame

      local textLabel = Instance.new("TextLabel")
      textLabel.Size = UDim2.new(1, -20, 1, 0)
      textLabel.Position = UDim2.new(0, 10, 0, 0)
      textLabel.BackgroundTransparency = 1
      textLabel.Text = text
      textLabel.TextColor3 = Color3.fromRGB(240, 230, 255)
      textLabel.Font = Enum.Font.GothamBold
      textLabel.TextSize = 13
      textLabel.TextWrapped = true
      textLabel.Parent = frame

      task.wait(4)

      if nightCustomAvisoGui2 and nightCustomAvisoGui2.Parent then
        nightCustomAvisoGui2:Destroy()
      end
    end)
  end

  if not v30 then
    f2("O painel foi executado, mas você não tem acesso. Compre para ganhar acesso.")
  end

  function v27.ObterExecutor()
    if identifyexecutor then
      return identifyexecutor()
    end

    if getexecutorname then
      return getexecutorname()
    end

    return "Desconhecido"
  end

  function v27.RestaurarCamera()
    currentCamera.CameraType = Enum.CameraType.Custom

    if localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") then
      currentCamera.CameraSubject = localPlayer.Character:FindFirstChildOfClass("Humanoid")
    end
  end

  function v27.AtualizarESP()
    if not nightHubESPFolder then
      return
    end

    nightHubESPFolder:ClearAllChildren()

    if not v46 then
      return
    end

    for index5, value6 in ipairs(players:GetPlayers()) do
      if value6 ~= localPlayer and value6.Character then
        local character = value6.Character

        if character:FindFirstChild("HumanoidRootPart") then
          local highlight = Instance.new("Highlight")
          highlight.Name = value6.Name
          highlight.Adornee = character
          highlight.Parent = nightHubESPFolder
          highlight.FillTransparency = 0.5
          highlight.OutlineTransparency = 0

          if v47 then
            local v66 = tick() % 5 / 5
            highlight.FillColor = Color3.fromHSV(v66, 1, 1)
            highlight.OutlineColor = Color3.fromHSV(v66, 1, 1)
          else
            highlight.FillColor = color
            highlight.OutlineColor = color
          end
        end
      end
    end
  end

  task.spawn(function()
    while v34 do
      if v46 then
        pcall(v27.AtualizarESP)
      elseif nightHubESPFolder and #nightHubESPFolder:GetChildren() > 0 then
        nightHubESPFolder:ClearAllChildren()
      end

      task.wait(0.5)
    end
  end)

  local function f3()
    v34 = false
    count2 = count2 + 1
    v39 = false
    v38 = false
    v40 = false
    v41 = false
    v61 = false
    v57 = false
    v56 = false
    v44 = false

    if connect then
      connect:Disconnect()
    end

    v27.RestaurarCamera()

    for index6, value7 in ipairs(v35) do
      if value7 and typeof(value7) == "RBXScriptConnection" and value7.Connected then
        value7:Disconnect()
      end
    end

    table.clear(v35)
  end

  do
    do
      do
        do
          do
            do
              do
                do
                  do
                    do
                      do
                        do
                          do
                            do
                              do
                                do
                                  function v27.DesativarGuisDaTela()
                                    local v67 = {}
                                    local playerGui2 = localPlayer:FindFirstChildOfClass("PlayerGui")

                                    if playerGui2 then
                                      for index7, value8 in ipairs(playerGui2:GetChildren()) do
                                        if value8:IsA("ScreenGui") and value8.Enabled then
                                          table.insert(v67, {
                                            Gui = value8,
                                            Prop = "Enabled",
                                            Val = true,
                                          })

                                          value8.Enabled = false
                                        end
                                      end
                                    end

                                    pcall(function()
                                      if coreGui then
                                        for index8, value9 in ipairs(coreGui:GetChildren()) do
                                          if value9:IsA("ScreenGui") and value9.Enabled
                                            and not string.find(value9.Name, "Roblox")
                                            and not string.find(value9.Name, "NightCustomAvisoGui") then
                                            table.insert(v67, {
                                              Gui = value9,
                                              Prop = "Enabled",
                                              Val = true,
                                            })

                                            value9.Enabled = false
                                          end
                                        end
                                      end
                                    end)

                                    return function()
                                      for index9, value10 in ipairs(v67) do
                                        local v68 = value10

                                        if v68.Gui and v68.Gui.Parent then
                                          pcall(function() v68.Gui[v68.Prop] = v68.Val end)
                                        end
                                      end
                                    end
                                  end

                                  options = {
                                    "FloorCushion", "Couch", "Ball", "Babygirl", "Babyboy",
                                    "Bed", "Chair", "Table", "Desk", "Bat", "Skateboard",
                                    "Pizzabox", "Lawnmower", "Bicycle", "Scooter", "Lantern",
                                    "Umbrella", "Guitargreen", "Guitargold", "Guitarred",
                                    "Laptop", "Book", "Trophy", "Moneybag", "Medkit",
                                    "Telescope", "Painting", "Microphone",
                                  }

                                  local function f4(p7)
                                    local v69 = p7
                                    v69 = v69 or v55 or "FloorCushion"

                                    local character2 = localPlayer.Character
                                      or localPlayer.CharacterAdded:Wait()

                                    local findFirstChild = character2:FindFirstChild(v69)
                                      or localPlayer.Backpack:FindFirstChild(v69)

                                    local findFirstChild2

                                    if not findFirstChild then
                                      local re = replicatedStorage:FindFirstChild("RE")
                                      findFirstChild2 = re and re:FindFirstChild("1Too1l")

                                      if findFirstChild2 then
                                        pcall(function()
                                          findFirstChild2:InvokeServer("PickingTools", v69)
                                        end)

                                        task.wait(0.2)
                                      end
                                    end

                                    local findFirstChild3 = character2:FindFirstChild(v69)
                                      or localPlayer.Backpack:FindFirstChild(v69)

                                    if findFirstChild3 and findFirstChild3.Parent ~= character2 then
                                      local humanoid = character2:FindFirstChildOfClass("Humanoid")

                                      if humanoid then
                                        humanoid:EquipTool(findFirstChild3)
                                        task.wait(0.15)
                                      end
                                    end

                                    local re2 = replicatedStorage:FindFirstChild("RE")

                                    local findFirstChild4 = re2
                                      and re2:FindFirstChild("1Clea1rTool1s")

                                    if findFirstChild4 then
                                      pcall(function()
                                        findFirstChild4:FireServer(
                                          "RequestingPropFeatureName", v69, "Furniture"
                                        )
                                      end)

                                      task.wait(0.1)
                                    end
                                  end

                                  local function f5()
                                    local character3 = localPlayer.Character
                                      or localPlayer.CharacterAdded:Wait()

                                    local ball = character3:FindFirstChild("Ball")
                                      or localPlayer.Backpack:FindFirstChild("Ball")

                                    local findFirstChild5

                                    if not ball then
                                      local re3 = replicatedStorage:FindFirstChild("RE")
                                      findFirstChild5 = re3 and re3:FindFirstChild("1Too1l")

                                      if findFirstChild5 then
                                        pcall(function()
                                          findFirstChild5:InvokeServer("PickingTools", "Ball")
                                        end)

                                        task.wait(0.2)
                                      end
                                    end

                                    local ball2 = character3:FindFirstChild("Ball")
                                      or localPlayer.Backpack:FindFirstChild("Ball")

                                    if ball2 and ball2.Parent ~= character3 then
                                      local humanoid2 = character3:FindFirstChildOfClass("Humanoid")

                                      if humanoid2 then
                                        humanoid2:EquipTool(ball2)
                                        task.wait(0.15)
                                      end
                                    end

                                    return character3:FindFirstChild("Ball")
                                  end

                                  local function f6()
                                    local character4 = localPlayer.Character

                                    if character4 then
                                      local humanoid3 = character4:FindFirstChildOfClass("Humanoid")

                                      if humanoid3 then
                                        humanoid3:UnequipTools()
                                      end
                                    end
                                  end

                                  function v27.ObterListaDeCarrosSpawnados()
                                    local v70 = {}

                                    for index10, value11 in ipairs((workspace:FindFirstChild("WorkspaceCom")
                                      or workspace):GetDescendants()) do
                                      if value11:IsA("Model")
                                        and (string.find(string.lower(value11.Name), "car")
                                          or value11:FindFirstChild("VehicleSeat", true)
                                          or value11:FindFirstChild("Seat", true)) then
                                        if not table.find(v70, value11.Name) then
                                          table.insert(v70, value11.Name)
                                        end
                                      end
                                    end

                                    if #v70 == 0 then
                                      table.insert(v70, "Nenhum Carro Encontrado")
                                    end

                                    return v70
                                  end

                                  function v27.EncontrarModeloCarroPorNome(p8)
                                    for index11, value12 in ipairs((workspace:FindFirstChild("WorkspaceCom")
                                      or workspace):GetDescendants()) do
                                      if value12:IsA("Model") and value12.Name == p8 then
                                        local findFirstChild6 = value12:FindFirstChild(
                                          "VehicleSeat", true
                                        )

                                        local findFirstChild7 = findFirstChild6

                                        findFirstChild7 = findFirstChild6
                                          or value12:FindFirstChild("Seat", true)

                                        if findFirstChild7 then
                                          return value12, findFirstChild7
                                        end
                                      end
                                    end

                                    return nil, nil
                                  end

                                  local function f7()
                                    local v71 = {}

                                    for index12, value13 in ipairs(workspace:GetDescendants()) do
                                      if value13:IsA("VehicleSeat")
                                        or value13:IsA("Seat")
                                          and value13.Parent
                                          and string.find(
                                            string.lower(value13.Parent.Name), "car"
                                          ) then
                                        table.insert(v71, value13)
                                      end
                                    end

                                    return v71
                                  end

                                  local function f8()
                                    local v72 = {}

                                    local workspaceCom2 = workspace:FindFirstChild("WorkspaceCom")
                                      or workspace

                                    local v73 = string.lower(localPlayer.Name)

                                    for index13, value14 in ipairs(workspaceCom2:GetDescendants()) do
                                      local v74 = string.lower(value14.Name)

                                      if string.find(v74, v73) or string.find(v74, "prop")
                                        or string.find(v74, "couch") then
                                        local findFirstChild8 = value14:FindFirstChild(
                                          "SetCurrentCFrame", true
                                        )

                                        if findFirstChild8 then
                                          table.insert(v72, {
                                            Model = value14,
                                            Remote = findFirstChild8,
                                            LastCFrame = value14:IsA("BasePart")
                                                and value14.CFrame
                                              or value14.PrimaryPart
                                                and value14.PrimaryPart.CFrame
                                              or CFrame.new(),
                                          })
                                        end
                                      end
                                    end

                                    return v72
                                  end

                                  local function f9(p9)
                                    local v75 = workspace
                                    local v76 = {}

                                    local workspaceCom3 = v75:FindFirstChild("WorkspaceCom")
                                      or workspace

                                    local v77 = string.lower(localPlayer.Name)

                                    for index14, value15 in ipairs(workspaceCom3:GetDescendants()) do
                                      local v78 = string.lower(value15.Name)

                                      if string.find(v78, v77)
                                        or string.find(v78, string.lower(p9)) then
                                        local findFirstChild9 = value15:FindFirstChild(
                                          "SetCurrentCFrame", true
                                        )

                                        if findFirstChild9 then
                                          table.insert(v76, {
                                            Model = value15,
                                            Remote = findFirstChild9,
                                            LastCFrame = value15:IsA("BasePart")
                                                and value15.CFrame
                                              or value15.PrimaryPart
                                                and value15.PrimaryPart.CFrame
                                              or CFrame.new(),
                                          })
                                        end
                                      end
                                    end

                                    return v76
                                  end

                                  local function f10(p10)
                                    if not p10 then
                                      return false
                                    end

                                    for index15, value16 in ipairs(p10:GetDescendants()) do
                                      if value16:IsA("Seat")
                                        and value16:FindFirstChild("SeatWeld") then
                                        return true
                                      end
                                    end

                                    return false
                                  end

                                  local function f11(p11, p12)
                                    if not p11 or not p11.Remote then
                                      return
                                    end

                                    local lerp = p11.LastCFrame:Lerp(p12, 0.97)
                                    p11.LastCFrame = lerp

                                    task.spawn(function()
                                      pcall(function()
                                        if p11.Remote:IsA("RemoteFunction") then
                                          p11.Remote:InvokeServer(lerp)
                                        elseif p11.Remote:IsA("RemoteEvent") then
                                          p11.Remote:FireServer(lerp)
                                        end
                                      end)
                                    end)
                                  end

                                  local function f12(p13)
                                    if not p13 then
                                      return false
                                    else
                                      local humanoid4 = p13:FindFirstChildOfClass("Humanoid")

                                      if not humanoid4
                                        or not p13:FindFirstChild("HumanoidRootPart")
                                        or humanoid4.Health <= 0 then
                                        return false
                                      end

                                      return true
                                    end
                                  end

                                  local name

                                  local function f13()
                                    if not name or name == "..." or name == "" then
                                      f2("Selecione um jogador primeiro!")
                                      return
                                    end

                                    local findFirstChild10 = players:FindFirstChild(name)

                                    if not findFirstChild10
                                      or not f12(findFirstChild10.Character) then
                                      f2("Jogador inválido ou offline!")
                                      return
                                    end

                                    task.spawn(function()
                                      local character5 = localPlayer.Character

                                      local humanoidRootPart = character5
                                        and character5:FindFirstChild("HumanoidRootPart")

                                      if not humanoidRootPart then
                                        return
                                      else
                                        local v79 = v55
                                        local cframe = humanoidRootPart.CFrame
                                        local v80 = v79 or "FloorCushion"

                                        if not f4(v80) then
                                          f2("Não foi possível obter a ferramenta selecionada!")
                                          return
                                        else
                                          v41 = true
                                          local v81 = count2
                                          local total = 0
                                          local v82 = false

                                          while v34 and v81 == count2 do
                                            runService.Heartbeat:Wait()
                                            total = total + 0.1
                                            local character6 = findFirstChild10.Character

                                            local humanoidRootPart2 = character6

                                            humanoidRootPart2 = character6
                                              and character6:FindFirstChild("HumanoidRootPart")

                                            local head = character6

                                            head = character6
                                              and character6:FindFirstChild("Head")

                                            local humanoid5 = character6

                                            humanoid5 = character6
                                              and character6:FindFirstChildOfClass("Humanoid")

                                            if not humanoidRootPart2 or not head
                                              or not humanoid5 or humanoid5.Health <= 0 then
                                              break
                                            else
                                              local v83 = f9(v80)
                                              local v84 = false

                                              for index16, value17 in ipairs(v83) do
                                                if f10(value17.Model) then
                                                  v84 = true
                                                  break
                                                end
                                              end

                                              if v84 then
                                                v82 = true

                                                local cframe2 = CFrame.new(
                                                  humanoidRootPart2.Position.X, -1000,
                                                  humanoidRootPart2.Position.Z
                                                )

                                                for index17, value18 in ipairs(v83) do
                                                  f11(value18, cframe2)
                                                end

                                                task.wait(0.3)
                                                break
                                              else
                                                local v85 = head.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(
                                                  0, total * 25, math.sin(total * 10) * 2
                                                )

                                                for index18, value19 in ipairs(v83) do
                                                  f11(value19, v85)
                                                end
                                              end
                                            end
                                          end

                                          v41 = false
                                          f6()
                                          task.wait(0.1)

                                          if humanoidRootPart and v81 == count2 then
                                            humanoidRootPart.CFrame = cframe
                                          end

                                          if v82 then
                                            f2("Ferramenta entregue com sucesso!")
                                          else
                                            f2("Ação de Give Tool finalizada!")
                                          end

                                          return
                                        end
                                      end
                                    end)
                                  end

                                  local function f14(p14)
                                    task.spawn(function()
                                      local character7 = localPlayer.Character

                                      local humanoidRootPart3 = character7
                                        and character7:FindFirstChild("HumanoidRootPart")

                                      if not humanoidRootPart3 then
                                        return
                                      else
                                        local cframe3 = humanoidRootPart3.CFrame

                                        local v86, v87 = v27.EncontrarModeloCarroPorNome(p14
                                          or carrosSpawnados)

                                        if not v86 or not v87 then
                                          f2("Carro não encontrado ou sem assento!")
                                          return
                                        end

                                        humanoidRootPart3.CFrame = v87.CFrame
                                          * CFrame.new(0, 3, 0)

                                        task.wait(0.3)
                                        humanoidRootPart3.CFrame = cframe3
                                        f2("Bring Car executado com sucesso!")
                                        return
                                      end
                                    end)
                                  end

                                  local function f15(p15)
                                    task.spawn(function()
                                      local v88, v89 = v27.EncontrarModeloCarroPorNome(p15
                                        or carrosSpawnados)

                                      if not v88 then
                                        f2("Carro não encontrado!")
                                        return
                                      else
                                        local primaryPart = v88.PrimaryPart or v89
                                          or v88:FindFirstChildOfClass("BasePart")

                                        if primaryPart then
                                          primaryPart.CFrame = CFrame.new(
                                            primaryPart.Position.X, -1000,
                                            primaryPart.Position.Z
                                          )

                                          f2("Carro enviado para o void!")
                                        else
                                          f2("Não foi possível mover o carro!")
                                        end

                                        return
                                      end
                                    end)
                                  end

                                  local function f16(p16)
                                    task.spawn(function()
                                      local v90, v91 = v27.EncontrarModeloCarroPorNome(p16
                                        or carrosSpawnados)

                                      if not v90 then
                                        f2("Carro não encontrado!")
                                        return
                                      else
                                        local primaryPart2 = v90.PrimaryPart or v91
                                          or v90:FindFirstChildOfClass("BasePart")

                                        if primaryPart2 then
                                          local v92 = tick()

                                          while tick() - v92 < 1.5 and v34 do
                                            runService.Heartbeat:Wait()

                                            primaryPart2.AssemblyAngularVelocity = Vector3.new(
                                              0, 50000, 0
                                            )

                                            primaryPart2.AssemblyLinearVelocity = Vector3.new(
                                              0, 50000, 0
                                            )
                                          end

                                          f2("Fling Car aplicado!")
                                        end

                                        return
                                      end
                                    end)
                                  end

                                  local function f17()
                                    task.spawn(function()
                                      local humanoidRootPart4 = localPlayer.Character
                                        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                                      if not humanoidRootPart4 then
                                        return
                                      else
                                        local cframe4 = humanoidRootPart4.CFrame

                                        for index19, value20 in ipairs((f7())) do
                                          humanoidRootPart4.CFrame = value20.CFrame
                                            * CFrame.new(0, 3, 0)

                                          task.wait(0.1)
                                        end

                                        humanoidRootPart4.CFrame = cframe4
                                        f2("Bring All Cars executado!")
                                        return
                                      end
                                    end)
                                  end

                                  local function f18()
                                    task.spawn(function()
                                      for index20, value21 in ipairs(workspace:GetDescendants()) do
                                        if value21:IsA("Model")
                                          and (string.find(string.lower(value21.Name), "car")
                                            or value21:FindFirstChild("VehicleSeat", true)) then
                                          local primaryPart3 = value21.PrimaryPart

                                          local basePart = primaryPart3

                                          basePart = primaryPart3
                                            or value21:FindFirstChildOfClass("BasePart")

                                          if basePart then
                                            basePart.CFrame = CFrame.new(
                                              basePart.Position.X, -1000, basePart.Position.Z
                                            )
                                          end
                                        end
                                      end

                                      f2("Todos os carros foram enviados para o void!")
                                    end)
                                  end

                                  local function f19()
                                    task.spawn(function()
                                      for index21, value22 in ipairs(workspace:GetDescendants()) do
                                        if value22:IsA("Model")
                                          and value22:FindFirstChild("VehicleSeat", true) then
                                          local primaryPart4 = value22.PrimaryPart

                                          local basePart2 = primaryPart4

                                          basePart2 = primaryPart4
                                            or value22:FindFirstChildOfClass("BasePart")

                                          if basePart2 then
                                            basePart2.AssemblyAngularVelocity = Vector3.new(
                                              0, 50000, 0
                                            )

                                            basePart2.AssemblyLinearVelocity = Vector3.new(
                                              0, 50000, 0
                                            )
                                          end
                                        end
                                      end

                                      f2("Fling All Cars executado!")
                                    end)
                                  end

                                  local function f20(p17, p18)
                                    local v93 = p17 or name

                                    if not v93 or v93 == "..." or v93 == "" then
                                      f2("Selecione um jogador primeiro!")

                                      if p18 then
                                        p18(false)
                                      end

                                      return
                                    end

                                    local findFirstChild11 = players:FindFirstChild(v93)

                                    if not findFirstChild11 or not findFirstChild11.Character then
                                      f2("Jogador inválido ou offline!")

                                      if p18 then
                                        p18(false)
                                      end

                                      return
                                    end

                                    task.spawn(function()
                                      local character8 = localPlayer.Character

                                      local humanoid6 = character8
                                        and character8:FindFirstChildOfClass("Humanoid")

                                      local humanoidRootPart5 = character8
                                        and character8:FindFirstChild("HumanoidRootPart")

                                      local character9 = findFirstChild11.Character

                                      local humanoid7 = character9
                                        and character9:FindFirstChildOfClass("Humanoid")

                                      local humanoidRootPart6 = character9
                                        and character9:FindFirstChild("HumanoidRootPart")

                                      local v94 = not character8 or not humanoid6
                                        or not humanoidRootPart5 or not humanoid7
                                        or not humanoidRootPart6

                                      local v95, bringPosition, v96, findFirstChild12

                                      if v94 then
                                        f2("Não foi possível iniciar o Kill Couch.")

                                        if p18 then
                                          p18(false)
                                        end

                                        return
                                      else
                                        local cframe5 = humanoidRootPart5.CFrame
                                        local vector = Vector3.new(145.51, -350.09, 21.58)
                                        v95 = count2
                                        bringPosition = nil
                                        v96 = false

                                        local v97, v98 = pcall(function()
                                          local re4 = replicatedStorage:WaitForChild("RE")
                                          local findFirstChild13 = re4:FindFirstChild("1Clea1rTool1s")

                                          if findFirstChild13 then
                                            findFirstChild13:FireServer("ClearAllTools")
                                            task.wait(0.2)
                                          end

                                          local findFirstChild14 = re4:FindFirstChild("1Too1l")

                                          if not findFirstChild14 then
                                            error("Remote de ferramentas não encontrado")
                                          end

                                          findFirstChild14:InvokeServer("PickingTools", "Couch")
                                          task.wait(0.3)
                                          local couch = localPlayer.Backpack:FindFirstChild("Couch")

                                          if couch then
                                            couch.Parent = character8
                                          end

                                          task.wait(0.1)

                                          pcall(function()
                                            virtualInputManager:SendKeyEvent(
                                              true, Enum.KeyCode.F, false, game
                                            )

                                            task.wait(0.1)

                                            virtualInputManager:SendKeyEvent(
                                              false, Enum.KeyCode.F, false, game
                                            )
                                          end)

                                          humanoid6:SetStateEnabled(
                                            Enum.HumanoidStateType.Seated, false
                                          )

                                          humanoid6.PlatformStand = false

                                          currentCamera.CameraSubject = character9:FindFirstChild("Head")
                                            or humanoidRootPart6

                                          bringPosition = Instance.new("BodyPosition")
                                          bringPosition.Name = "BringPosition"

                                          bringPosition.MaxForce = Vector3.new(
                                            math.huge, math.huge, math.huge
                                          )

                                          bringPosition.D = 10
                                          bringPosition.P = 30000
                                          bringPosition.Position = humanoidRootPart5.Position
                                          bringPosition.Parent = humanoidRootPart6

                                          local v99 = tick()
                                          local total2 = 0

                                          while v34 and v95 == count2 and tick() - v99 < 5 do
                                            character9 = findFirstChild11.Character

                                            humanoid7 = character9
                                              and character9:FindFirstChildOfClass("Humanoid")

                                            humanoidRootPart6 = character9
                                              and character9:FindFirstChild("HumanoidRootPart")

                                            if not humanoid7 or not humanoidRootPart6
                                              or humanoid7.Health <= 0 then
                                              break
                                            end

                                            if humanoid7.Sit then
                                              v96 = true
                                              break
                                            end

                                            total2 = total2 + 50

                                            humanoidRootPart5.CFrame = CFrame.new(humanoidRootPart6.Position + humanoidRootPart6.AssemblyLinearVelocity / 1.5 + Vector3.new(
                                              0, 2, 0
                                            )) * CFrame.Angles(
                                              math.rad(total2), 0, 0
                                            )

                                            if bringPosition and bringPosition.Parent then
                                              bringPosition.Position = humanoidRootPart5.Position
                                                + Vector3.new(2, 0, 0)
                                            end

                                            task.wait()
                                          end
                                        end)

                                        if bringPosition and bringPosition.Parent then
                                          bringPosition:Destroy()
                                        end

                                        pcall(function()
                                          humanoid6:SetStateEnabled(
                                            Enum.HumanoidStateType.Seated, true
                                          )

                                          humanoid6.PlatformStand = false
                                          currentCamera.CameraSubject = humanoid6
                                        end)

                                        for index22, value23 in ipairs(character8:GetDescendants()) do
                                          if value23:IsA("BasePart") then
                                            value23.AssemblyLinearVelocity = Vector3.zero
                                            value23.AssemblyAngularVelocity = Vector3.zero
                                          end
                                        end

                                        if v95 == count2 and humanoidRootPart5
                                          and humanoidRootPart5.Parent then
                                          humanoidRootPart5.CFrame = CFrame.new(vector)
                                          task.wait(0.3)
                                          local couch2 = character8:FindFirstChild("Couch")

                                          if couch2 then
                                            couch2.Parent = localPlayer.Backpack
                                          end

                                          task.wait(0.01)
                                          local re5 = replicatedStorage:FindFirstChild("RE")

                                          findFirstChild12 = re5
                                            and re5:FindFirstChild("1Too1l")

                                          if findFirstChild12 then
                                            pcall(function()
                                              findFirstChild12:InvokeServer(
                                                "PickingTools", "Couch"
                                              )
                                            end)
                                          end

                                          task.wait(0.2)

                                          if humanoidRootPart5 and humanoidRootPart5.Parent then
                                            humanoidRootPart5.CFrame = cframe5
                                          end
                                        end

                                        if not v97 then
                                          warn("[Night Hub] Kill Couch: " .. tostring(v98))
                                          f2("Kill Couch foi interrompido por um erro.")
                                        elseif v96 then
                                          f2("Kill Couch finalizado: o alvo sentou.")
                                        else
                                          f2("Kill Couch finalizado.")
                                        end

                                        if p18 then
                                          pcall(function() p18(v96) end)
                                        end

                                        return
                                      end
                                    end)
                                  end

                                  local function f21()
                                    if not name or name == "..." or name == "" then
                                      f2("Selecione um jogador primeiro!")
                                      return
                                    end

                                    local findFirstChild15 = players:FindFirstChild(name)

                                    if not findFirstChild15
                                      or not f12(findFirstChild15.Character) then
                                      f2("Jogador inválido ou offline!")
                                      return
                                    end

                                    task.spawn(function()
                                      if not f5() then
                                        f2("Não foi possível obter a Ball!")
                                        return
                                      else
                                        local v100 = count2
                                        local total3 = 0

                                        while v34 and v100 == count2 do
                                          runService.Heartbeat:Wait()
                                          total3 = total3 + 0.3
                                          local character10 = findFirstChild15.Character

                                          local humanoidRootPart7 = character10
                                            and character10:FindFirstChild("HumanoidRootPart")

                                          local humanoid8 = character10

                                          humanoid8 = character10
                                            and character10:FindFirstChildOfClass("Humanoid")

                                          local v101 = not humanoidRootPart7
                                          local v102 = humanoid8

                                          if v101 or not v102 or v102.Health <= 0 then
                                            break
                                          else
                                            local v103 = total3 * 200

                                            for index23, value24 in ipairs((f9("Ball"))) do
                                              f11(value24, humanoidRootPart7.CFrame
                                                * CFrame.Angles(0, v103, 0))
                                            end
                                          end
                                        end

                                        f6()
                                        f2("Ball Fling aplicado com sucesso!")
                                        return
                                      end
                                    end)
                                  end

                                  local function f22(p19)
                                    if not name or name == "..." or name == "" then
                                      f2("Selecione um jogador primeiro!")
                                      return
                                    end

                                    local findFirstChild16 = players:FindFirstChild(name)

                                    if not findFirstChild16
                                      or not f12(findFirstChild16.Character) then
                                      f2("Jogador inválido ou offline!")
                                      return
                                    end

                                    f4("FloorCushion")

                                    task.spawn(function()
                                      local v104 = count2

                                      while v34 and v104 == count2 do
                                        runService.Heartbeat:Wait()

                                        pcall(function()
                                          local character11 = findFirstChild16.Character

                                          if not character11 then
                                            return
                                          else
                                            local humanoidRootPart8 = character11:FindFirstChild("HumanoidRootPart")

                                            if not humanoidRootPart8 then
                                              return
                                            end

                                            for index24, value25 in ipairs((f8())) do
                                              if f10(value25.Model) then
                                                f11(value25, CFrame.new(
                                                  humanoidRootPart8.Position.X, -1000,
                                                  humanoidRootPart8.Position.Z
                                                ))
                                              else
                                                f11(value25, humanoidRootPart8.CFrame)
                                              end
                                            end

                                            return
                                          end
                                        end)
                                      end
                                    end)
                                  end

                                  local v105, v106 = pcall(function()
                                    return game:HttpGet("https://raw.githubusercontent.com/minhdepzai-v/LibraryRobloc/refs/heads/main/RedzLibrary.lua")
                                  end)

                                  local v107 = v106

                                  local f23, f24, v108, color2, f25, f26, f27, f28, f29, f30,
                                    f31, f32, f33, f34, f35, color3, f36, f37, f38, f39,
                                    addDropdown, viewAddToggle, addDropdown2, playerAddTextBox,
                                    v109, bodyGyro, bodyVelocity, v110, v111, f40, f41, v112,
                                    window, v113, udim, udim2, addMinimizeButton, button,
                                    tweenInfo, tweenInfo2, tab, tab2, house, f42, f43, v114,
                                    f44, v115, v116, v117, f45, v118, v119, f46, f47, f48, v120,
                                    color4, color5, f49, f50, f51, f52, f53, f54, f55, f56, f57,
                                    f58, f59, f60, f61, f62, f63, v121, v122, v123,
                                    nightFloatingParticles, v124, f64, v125, tab3, v126, v127,
                                    v128, v129, v130, v131, v132, v133, f65, f66, f67, v134,
                                    callback, gsub, v135, escolherPlayerAddDropdown, wear,
                                    changeCharacterBody, v136, carrosSpawnadosAddDropdown,
                                    findFirstChild17, findFirstChild18, v137, v138, v139, v140,
                                    v141, v142, v143, v144, v145, f68, qualityLevel, v146, id,
                                    looped, nightHubLocalAudio, f69, f70, f71, connect2, f72,
                                    addDropdown3, v147, v148, connect3, connect4,
                                    spectarPlayerAddToggle, f73, v149, connect5

                                  if not v105 or type(v107) ~= "string" then
                                    warn("[Night Hub] Não foi possível baixar a redzLib.")
                                    return
                                  else
                                    function f41(p20, p21, p22)
                                      local v150 = {}
                                      local count3 = 0
                                      local v151 = 1

                                      while true do
                                        local v152, v153 = string.find(p20, p21, v151, true)

                                        if not v152 then
                                          break
                                        end

                                        v150[#v150 + 1] = string.sub(p20, v151, v152 - 1)
                                        v150[#v150 + 1] = p22

                                        v151 = v153 + 1
                                        count3 = count3 + 1
                                      end

                                      if count3 == 0 then
                                        return p20, 0
                                      end

                                      v150[#v150 + 1] = string.sub(p20, v151)
                                      return table.concat(v150), count3
                                    end

                                    local function f74(p23, p24, p25)
                                      local v154
                                      v107, v154 = f41(v107, p23, p24)

                                      if v154 < (p25 or 1) then
                                        warn("[Night Hub] Ajuste visual não encontrado na redzLib: "
                                          .. p23)
                                      end
                                    end

                                    f74([[
Name = "Hub"
	}), "Main")
	Make("Gradient", MainFrame, {]], [[
Name = "Hub"
	}), "Main")
	MainFrame.Image = "rbxassetid://85926249607055"
	MainFrame.ImageTransparency = 0
	MainFrame.ImageColor3 = Color3.fromRGB(200, 200, 200)
	MainFrame.ScaleType = Enum.ScaleType.Crop
	MainFrame.BackgroundTransparency = 1
	Make("Gradient", MainFrame, {]], 1)

                                    f74(
                                      "[\"Color Hub 2\"] = Color3.fromRGB(30, 30, 30),",
                                      "[\"Color Hub 2\"] = Color3.fromRGB(0, 0, 0),", 2
                                    )

                                    f74(
                                      "[\"Color Hub 2\"] = Color3.fromRGB(45, 45, 45),",
                                      "[\"Color Hub 2\"] = Color3.fromRGB(0, 0, 0),", 1
                                    )

                                    f74(
                                      "[\"Color Stroke\"] = Color3.fromRGB(40, 40, 40),",
                                      "[\"Color Stroke\"] = Color3.fromRGB(220, 25, 45),", 2
                                    )

                                    f74(
                                      "[\"Color Stroke\"] = Color3.fromRGB(65, 65, 65),",
                                      "[\"Color Stroke\"] = Color3.fromRGB(220, 25, 45),", 1
                                    )

                                    f74(
                                      "[\"Color Theme\"] = Color3.fromRGB(88, 101, 242),",
                                      "[\"Color Theme\"] = Color3.fromRGB(220, 25, 45),", 1
                                    )

                                    f74(
                                      "[\"Color Theme\"] = Color3.fromRGB(65, 150, 255),",
                                      "[\"Color Theme\"] = Color3.fromRGB(220, 25, 45),", 1
                                    )

                                    f74(
                                      "[\"Color Theme\"] = Color3.fromRGB(150, 0, 255),",
                                      "[\"Color Theme\"] = Color3.fromRGB(220, 25, 45),", 1
                                    )

                                    f74(
                                      "New.BackgroundTransparency = 0.4",
                                      "New.BackgroundTransparency = 0.22", 1
                                    )

                                    f74("local MainCorner = Make(\"Corner\", MainFrame)", [[
local MainCorner = Make("Corner", MainFrame, UDim.new(0, 16))
Make("Stroke", MainFrame, nil, Color3.fromRGB(220, 25, 45), 1.35)]], 1)

                                    f74("})Make(\"Corner\", Frame, UDim.new(0, 6))", [[
})Make("Corner", Frame, UDim.new(0, 14))
        Make("Stroke", Frame, nil, Color3.fromRGB(220, 25, 45), 1.05)]], 1)

                                    f74("})Make(\"Corner\", TabSelect)", [[
})Make("Corner", TabSelect, UDim.new(0, 15))
        Make("Stroke", TabSelect, nil, Color3.fromRGB(220, 25, 45), 1.15)]], 1)

                                    v112 = true

                                    local function f75(p26, p27, p28)
                                      local v155, v156 = string.find(v107, p26, 1, true)

                                      if not v155 then
                                        v112 = false

                                        warn("[Night Hub] Patch de dropdown nao encontrado: "
                                          .. tostring(p28))

                                        return false
                                      end

                                      v107 = string.sub(v107, 1, v155 - 1) .. p27
                                        .. string.sub(v107, v156 + 1)

                                      return true
                                    end

                                    f75("local Button, LabelFunc = ButtonFrame(Container, DName, DDesc, UDim2.new(1, -180))", [[
local Button, LabelFunc = ButtonFrame(Container, DName, DDesc, UDim2.new(1, -180))
            Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            Button.BackgroundTransparency = 0
            Button.ClipsDescendants = true
            local outerCorner = Button:FindFirstChildOfClass("UICorner")
            if outerCorner then outerCorner.CornerRadius = UDim.new(0, 14) end
            local outerStroke = Instance.new("UIStroke")
            outerStroke.Name = "NightDropdownOuterStroke"
            outerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            outerStroke.Thickness = 1.25
            outerStroke.Color = Color3.fromRGB(126, 48, 214)
            outerStroke.Parent = Button
            Button:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                if Button.BackgroundColor3 ~= Color3.fromRGB(0, 0, 0) then Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0) end
            end)
            Button:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
                if Button.BackgroundTransparency ~= 0 then Button.BackgroundTransparency = 0 end
            end)]], "outer Button do dropdown")

                                    f75(
                                      "local SelectedFrame = InsertTheme(Create(\"Frame\", Button, {",
                                      "local SelectedFrame = Create(\"Frame\", Button, {",
                                      "inicio SelectedFrame"
                                    )

                                    f75("}), \"Stroke\")Make(\"Corner\", SelectedFrame, UDim.new(0, 4))", [[
})Make("Corner", SelectedFrame, UDim.new(0, 14))
            SelectedFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            SelectedFrame.ClipsDescendants = false
            local selectedStroke = Instance.new("UIStroke")
            selectedStroke.Name = "NightDropdownSelectedStroke"
            selectedStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            selectedStroke.Thickness = 1.25
            selectedStroke.Color = Color3.fromRGB(126, 48, 214)
            selectedStroke.Parent = SelectedFrame]], "fim SelectedFrame")

                                    f75("local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -38))", [[
local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -38))
            Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            Button.BackgroundTransparency = 0
            local inputOuterCorner = Button:FindFirstChildOfClass("UICorner")
            if inputOuterCorner then inputOuterCorner.CornerRadius = UDim.new(0, 14) end
            local inputOuterStroke = Instance.new("UIStroke")
            inputOuterStroke.Name = "NightInputOuterStroke"
            inputOuterStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            inputOuterStroke.Thickness = 1.25
            inputOuterStroke.Color = Color3.fromRGB(126, 48, 214)
            inputOuterStroke.Parent = Button]], "outer do campo de texto")

                                    f75(
                                      "local SelectedFrame = InsertTheme(Create(\"Frame\", Button, {",
                                      "local SelectedFrame = Create(\"Frame\", Button, {",
                                      "inicio SelectedFrame do campo de texto"
                                    )

                                    f75("}), \"Stroke\")Make(\"Corner\", SelectedFrame, UDim.new(0, 4))", [[
})Make("Corner", SelectedFrame, UDim.new(0, 14))
            SelectedFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            SelectedFrame.ClipsDescendants = false
            local inputSelectedStroke = Instance.new("UIStroke")
            inputSelectedStroke.Name = "NightInputSelectedStroke"
            inputSelectedStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            inputSelectedStroke.Thickness = 1.25
            inputSelectedStroke.Color = Color3.fromRGB(126, 48, 214)
            inputSelectedStroke.Parent = SelectedFrame]], "fim SelectedFrame do campo de texto")

                                    f75("})Make(\"Corner\", DropFrame)Make(\"Stroke\", DropFrame)Make(\"Gradient\", DropFrame, {Rotation = 60})", [[
})Make("Corner", DropFrame, UDim.new(0, 14))
            DropFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            DropFrame.BackgroundTransparency = 0
            local dropStroke = Instance.new("UIStroke")
            dropStroke.Name = "NightDropdownOpenStroke"
            dropStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            dropStroke.Thickness = 1.25
            dropStroke.Color = Color3.fromRGB(126, 48, 214)
            dropStroke.Parent = DropFrame
            DropFrame:SetAttribute("NightDropdown", "Frame")]], "DropFrame")

                                    if not v112 then
                                      warn("[Night Hub] A redzLib mudou de estrutura; cancelando para evitar dropdown parcialmente estilizado.")
                                      return
                                    else
                                      local v157, v158 = loadstring(v107)

                                      if not v157 then
                                        warn("[Night Hub] Erro ao preparar a interface redzLib: "
                                          .. tostring(v158))

                                        return
                                      else
                                        local v159, v160 = pcall(v157)

                                        if not v159 or not v160 then
                                          warn("[Night Hub] Não foi possível iniciar a redzLib: "
                                            .. tostring(v160))

                                          return
                                        else
                                          window = v160:MakeWindow({
                                            Title = "「 Night Hub Brookhaven 」",
                                            SubTitle = "By Nick",
                                          })

                                          local function f76()
                                            local v161 = {}

                                            pcall(function()
                                              local v162 = game
                                              table.insert(v161, v162:GetService("CoreGui"))
                                            end)

                                            pcall(function()
                                              local localPlayer2 = players.LocalPlayer

                                              table.insert(
                                                v161,
                                                localPlayer2:FindFirstChildOfClass("PlayerGui")
                                              )
                                            end)

                                            pcall(function()
                                              if gethui then
                                                table.insert(v161, gethui())
                                              end
                                            end)

                                            for index25, value26 in ipairs(v161) do
                                              local v163 = value26

                                              pcall(function()
                                                for index26, value27 in ipairs(v163:GetDescendants()) do
                                                  if value27.Name == "Hub"
                                                    and (value27:IsA("ImageLabel")
                                                      or value27:IsA("ImageButton")) then
                                                    for index27, value28 in ipairs(value27:GetChildren()) do
                                                      if value28:IsA("UIGradient") then
                                                        value28.Enabled = false
                                                      end
                                                    end
                                                  end
                                                end
                                              end)
                                            end
                                          end

                                          f76()

                                          task.delay(1, f76)

                                          local function f77()
                                            local v164 = {}

                                            pcall(function()
                                              local v165 = game
                                              table.insert(v164, v165:GetService("CoreGui"))
                                            end)

                                            pcall(function()
                                              local localPlayer3 = players.LocalPlayer

                                              table.insert(
                                                v164,
                                                localPlayer3:FindFirstChildOfClass("PlayerGui")
                                              )
                                            end)

                                            pcall(function()
                                              if gethui then
                                                table.insert(v164, gethui())
                                              end
                                            end)

                                            for index28, value29 in ipairs(v164) do
                                              local v166 = value29

                                              pcall(function()
                                                for index29, value30 in ipairs(v166:GetDescendants()) do
                                                  if value30:IsA("TextLabel")
                                                    and value30.Text
                                                      == "「 Night Hub Brookhaven 」" then
                                                    value30.Font = Enum.Font.Arcade
                                                    value30.ClipsDescendants = false

                                                    if not value30:FindFirstChild("NightTitleIcon") then
                                                      local uiPadding = value30:FindFirstChildOfClass("UIPadding")

                                                      if not uiPadding then
                                                        uiPadding = Instance.new("UIPadding")
                                                        uiPadding.Parent = value30
                                                      end

                                                      uiPadding.PaddingLeft = UDim.new(0, 28)

                                                      local nightTitleIcon = Instance.new("ImageLabel")
                                                      nightTitleIcon.Name = "NightTitleIcon"
                                                      nightTitleIcon.BackgroundTransparency = 1
                                                      nightTitleIcon.Image = "rbxassetid://71244834454484"

                                                      nightTitleIcon.AnchorPoint = Vector2.new(
                                                        0, 0.5
                                                      )

                                                      nightTitleIcon.Position = UDim2.new(
                                                        0, -28, 0.5, 0
                                                      )

                                                      nightTitleIcon.Size = UDim2.fromOffset(
                                                        22, 22
                                                      )

                                                      nightTitleIcon.ScaleType = Enum.ScaleType.Fit
                                                      nightTitleIcon.ZIndex = value30.ZIndex + 1
                                                      nightTitleIcon.Parent = value30
                                                    end
                                                  end
                                                end
                                              end)
                                            end
                                          end

                                          f77()

                                          task.delay(0.5, f77)
                                          task.delay(1.5, f77)

                                          task.defer(function()
                                            task.wait(0.8)

                                            pcall(function()
                                              window:Dialog({
                                                Title = "Night Hub | Discord",
                                                Text = "Join the Discord server to get Admin panel!",
                                                Options = {
                                                  {
                                                    "Discord",
                                                    function()
                                                      if pcall(function()
                                                        if setclipboard then
                                                          setclipboard("https://discord.gg/HyhRbUtr2")
                                                        else
                                                          error("Clipboard indisponível neste executor")
                                                        end
                                                      end) then
                                                        f2("Link do Discord copiado!")
                                                      else
                                                        f2("Não foi possível copiar automaticamente: https://discord.gg/HyhRbUtr2")
                                                      end
                                                    end,
                                                  },
                                                  { "Close", function() end },
                                                },
                                              })
                                            end)
                                          end)

                                          v113 = 50
                                          udim = UDim2.fromOffset(v113, v113)
                                          udim2 = UDim2.fromOffset(v113 + 6, v113 + 6)

                                          addMinimizeButton = window:AddMinimizeButton({
                                            Button = {
                                              Image = "rbxassetid://95585565194370",
                                              BackgroundTransparency = 1,
                                              Size = UDim2.fromOffset(v113, v113),
                                            },
                                            Corner = { CornerRadius = UDim.new(1, 0) },
                                          })

                                          if addMinimizeButton and addMinimizeButton.Button then
                                            button = addMinimizeButton.Button
                                            udim = UDim2.fromOffset(v113, v113)
                                            udim2 = UDim2.fromOffset(v113 + 6, v113 + 6)

                                            tweenInfo = TweenInfo.new(
                                              0.12, Enum.EasingStyle.Quad,
                                              Enum.EasingDirection.Out
                                            )

                                            tweenInfo2 = TweenInfo.new(
                                              0.18, Enum.EasingStyle.Back,
                                              Enum.EasingDirection.Out
                                            )

                                            button.InputBegan:Connect(function(input)
                                              if input.UserInputType
                                                  == Enum.UserInputType.MouseButton1
                                                or input.UserInputType
                                                  == Enum.UserInputType.Touch then
                                                tweenService:Create(button, tweenInfo, {
                                                  Size = udim2,
                                                }):Play()
                                              end
                                            end)

                                            button.InputEnded:Connect(function(input2)
                                              if input2.UserInputType
                                                  == Enum.UserInputType.MouseButton1
                                                or input2.UserInputType
                                                  == Enum.UserInputType.Touch then
                                                tweenService:Create(button, tweenInfo2, {
                                                  Size = udim,
                                                }):Play()
                                              end
                                            end)

                                            local uiStroke2 = Instance.new("UIStroke")
                                            uiStroke2.Color = Color3.fromRGB(220, 35, 55)
                                            uiStroke2.Thickness = 1.2
                                            uiStroke2.Transparency = 0.12
                                            uiStroke2.Parent = button
                                          end

                                          function window.CloseBtn(p29)
                                            if not v34 then
                                              return
                                            end

                                            window:Dialog({
                                              Title = "Close",
                                              Text = "Deseja fechar o Night Hub?",
                                              Options = {
                                                {
                                                  "Confirmar",
                                                  function()
                                                    f3()
                                                    v46 = false

                                                    if nightHubESPFolder then
                                                      nightHubESPFolder:ClearAllChildren()
                                                    end

                                                    f6()
                                                  end,
                                                },
                                                { "Cancelar" },
                                              },
                                            })
                                          end

                                          local infoTab = window:MakeTab({
                                            Title = "Info",
                                            Icon = "rbxassetid://15309138473",
                                          })

                                          local tab4 = window:MakeTab({ "Principal", "home" })
                                          local tab5 = window:MakeTab({ "Give Tool", "hammer" })
                                          local tab6 = window:MakeTab({ "Vehicles", "bike" })
                                          local tab7 = window:MakeTab({ "House", "home" })
                                          local tab8 = window:MakeTab({ "RGB", "paintbrush" })
                                          local tab9 = window:MakeTab({ "Lag Server", "bomb" })
                                          local tab10 = window:MakeTab({ "Fun", "smile" })
                                          local tab11 = window:MakeTab({ "Player", "user" })

                                          local tab12 = window:MakeTab({
                                            "Protections", "shield",
                                          })

                                          tab = window:MakeTab({ "Avatar", "shirt" })
                                          local tab13 = window:MakeTab({ "Audio All", "music" })
                                          tab2 = window:MakeTab({ "Music", "radio" })
                                          local tab14 = window:MakeTab({ "Shaders", "file-text" })
                                          local tab15 = window:MakeTab({ "Servidor", "server" })
                                          v27.House = v27.House or {}

                                          house = v27.House
                                          house.rgbConnection = nil
                                          house.textRgbConnection = nil
                                          house.hackedConnection = nil
                                          house.loopGarage = false

                                          function f42(p30)
                                            pcall(function()
                                              if f2 then
                                                f2(tostring(p30))
                                              else
                                                starterGui:SetCore("SendNotification", {
                                                  Title = "Night Hub | House",
                                                  Text = tostring(p30),
                                                  Duration = 4,
                                                })
                                              end
                                            end)
                                          end

                                          function f43(p31, ...)
                                            local v167, v168 = pcall(function()
                                              replicatedStorage:WaitForChild("RE"):WaitForChild(p31):FireServer(...)
                                            end)

                                            if not v167 then
                                              warn("[Night Hub | House] " .. tostring(v168))
                                              f42("Não foi possível executar essa função.")
                                            end

                                            return v167
                                          end

                                          tab7:AddSection({ "Your House" })

                                          tab7:AddToggle({
                                            Name = "House - Rgb",
                                            Default = false,
                                            Callback = function(value31)
                                              local v169

                                              if value31 then
                                                if house.rgbConnection then
                                                  house.rgbConnection:Disconnect()
                                                end

                                                v169 = 0

                                                house.rgbConnection = runService.Heartbeat:Connect(function()
                                                  if tick() - v169 < 0.12 then
                                                    return
                                                  end

                                                  v169 = tick()

                                                  f43(
                                                    "1Player1sHous1e", "ColorPickHouse",
                                                    Color3.fromHSV(math.random(), 1, 1)
                                                  )
                                                end)
                                              elseif house.rgbConnection then
                                                house.rgbConnection:Disconnect()
                                                house.rgbConnection = nil
                                              end
                                            end,
                                          })

                                          tab7:AddToggle({
                                            Name = "Housetext - Rgb",
                                            Default = false,
                                            Callback = function(value32)
                                              local v170

                                              if value32 then
                                                if house.textRgbConnection then
                                                  house.textRgbConnection:Disconnect()
                                                end

                                                v170 = 0

                                                house.textRgbConnection = runService.Heartbeat:Connect(function()
                                                  if tick() - v170 < 0.12 then
                                                    return
                                                  end

                                                  v170 = tick()

                                                  f43(
                                                    "1RPHous1eEven1tColo1r",
                                                    "PickingBusinessNameColor",
                                                    Color3.fromHSV(math.random(), 1, 1)
                                                  )
                                                end)
                                              elseif house.textRgbConnection then
                                                house.textRgbConnection:Disconnect()
                                                house.textRgbConnection = nil
                                              end
                                            end,
                                          })

                                          tab7:AddSection({ "Hack3d Housetext" })

                                          v114 = {
                                            "Night Hub", "Night Hub On Top", "Brookhaven",
                                            "Night Hub Brookhaven", "Hello!", "Boom!!!",
                                          }

                                          tab7:AddToggle({
                                            Name = "Apply Hack3d Housetext",
                                            Default = false,
                                            Callback = function(value33)
                                              local v171, v172

                                              if value33 then
                                                if house.hackedConnection then
                                                  house.hackedConnection:Disconnect()
                                                end

                                                v171 = 0
                                                v172 = false

                                                house.hackedConnection = runService.Heartbeat:Connect(function()
                                                  if tick() - v171 < 0.4 then
                                                    return
                                                  else
                                                    v171 = tick()
                                                    v172 = not v172
                                                    local v173 = v172

                                                    local color6 = v173
                                                    color6 = v173 and Color3.new(0, 0, 0)

                                                    local color7 = color6
                                                    color7 = color6 or Color3.new(0, 1, 0)

                                                    f43(
                                                      "1RPHous1eEven1t", "BusinessName",
                                                      v114[math.random(1, #v114)]
                                                    )

                                                    f43(
                                                      "1RPHous1eEven1tColo1r",
                                                      "PickingBusinessNameColor", color7
                                                    )

                                                    return
                                                  end
                                                end)
                                              elseif house.hackedConnection then
                                                house.hackedConnection:Disconnect()
                                                house.hackedConnection = nil
                                              end
                                            end,
                                          })

                                          tab7:AddSection({ "Other Houses" })

                                          tab7:AddButton({
                                            Name = "Remover Ban de Todas as Casas",
                                            Description = "Remove os bloqueios BannedBlock visíveis para você.",
                                            Callback = function()
                                              local count4 = 0

                                              v27.ScanChunked(v26, function(p32)
                                                if p32.Name:match("^BannedBlock%d*$") then
                                                  if pcall(function() p32:Destroy() end) then
                                                    count4 = count4 + 1
                                                  end
                                                end
                                              end, 500)

                                              if count4 > 0 then
                                                f42("Bloqueios locais removidos: "
                                                  .. tostring(count4) .. ".")
                                              else
                                                f42("Nenhum BannedBlock encontrado para remover.")
                                              end
                                            end,
                                          })

                                          tab7:AddSection({ "Props" })

                                          tab7:AddToggle({
                                            Name = "Disable Prop Spawn",
                                            Default = false,
                                            Callback = function(value34)
                                              local v174, v175 = pcall(function()
                                                v26:WaitForChild("001_Lots"):WaitForChild(localPlayer.Name
                                                  .. "House"):WaitForChild("HousePickedByPlayer"):WaitForChild("HouseModel"):WaitForChild("Permissions:SetPropPlacementBlockedForOthers"):InvokeServer(value34)
                                              end)

                                              if not v174 then
                                                warn("[Night Hub | House] Não foi possível alterar o bloqueio de props: "
                                                  .. tostring(v175))

                                                f42("Não foi possível alterar o bloqueio de props da sua casa.")
                                              end
                                            end,
                                          })

                                          tab7:AddButton({
                                            Name = "Delete All Props",
                                            Callback = function()
                                              local v176, v177 = pcall(function()
                                                v26:WaitForChild("001_Lots"):WaitForChild(localPlayer.Name
                                                  .. "House"):WaitForChild("HousePickedByPlayer"):WaitForChild("HouseModel"):WaitForChild("Permissions:ClearProps"):InvokeServer()
                                              end)

                                              if not v176 then
                                                warn("[Night Hub | House] Não foi possível limpar os props: "
                                                  .. tostring(v177))

                                                f42("Não foi possível limpar os props da sua casa.")
                                              end
                                            end,
                                          })

                                          tab7:AddSection({ "Loop Scripts" })

                                          tab7:AddToggle({
                                            Name = "Loop Garage",
                                            Default = false,
                                            Callback = function(value35)
                                              house.loopGarage = value35

                                              if value35 then
                                                task.spawn(function()
                                                  while house.loopGarage do
                                                    f43("1Player1sHous1e", "GarageDoor")
                                                    task.wait(7)
                                                  end
                                                end)
                                              end
                                            end,
                                          })

                                          function f44(p33, p34, p35)
                                            return Color3.fromRGB(p33, p34, p35)
                                          end

                                          v115 = {
                                            ["Padrão"] = {
                                              accent = f44(150, 60, 255),
                                              dark = f44(62, 26, 108),
                                              image = true,
                                              background = "rbxassetid://85926249607055",
                                              button = "rbxassetid://95585565194370",
                                            },
                                          }

                                          v116 = { f44(220, 35, 55), f44(220, 25, 45) }
                                          v117 = { f44(95, 20, 30) }

                                          for index30, value36 in ipairs({ "Padrão" }) do
                                            table.insert(v116, v115[value36].accent)
                                            table.insert(v117, v115[value36].dark)
                                          end

                                          function f45(p36, p37)
                                            return math.abs(p36.R - p37.R) < 0.004
                                              and math.abs(p36.G - p37.G) < 0.004
                                              and math.abs(p36.B - p37.B) < 0.004
                                          end

                                          v118 = "Padrão"
                                          v119 = v115[v118]

                                          function f46(p38)
                                            for index31, value37 in ipairs(v116) do
                                              if f45(p38, value37) then
                                                if f45(p38, v119.accent) then
                                                  return nil
                                                end

                                                return v119.accent
                                              end
                                            end

                                            for index32, value38 in ipairs(v117) do
                                              if f45(p38, value38) then
                                                if f45(p38, v119.dark) then
                                                  return nil
                                                end

                                                return v119.dark
                                              end
                                            end

                                            return nil
                                          end

                                          function f47(p39)
                                            if p39:IsA("UIStroke") then
                                              return { "Color" }
                                            end

                                            if p39:IsA("TextLabel") or p39:IsA("TextButton")
                                              or p39:IsA("TextBox") then
                                              return { "BackgroundColor3", "TextColor3" }
                                            end

                                            if p39:IsA("ImageLabel") or p39:IsA("ImageButton") then
                                              return { "BackgroundColor3", "ImageColor3" }
                                            end

                                            if p39:IsA("GuiObject") then
                                              return { "BackgroundColor3" }
                                            end

                                            return nil
                                          end

                                          function f48(p40, p41)
                                            pcall(function()
                                              local v178 = p40[p41]

                                              if typeof(v178) == "Color3" then
                                                local v179 = f46(v178)

                                                if v179 then
                                                  p40[p41] = v179
                                                end
                                              end
                                            end)
                                          end

                                          v108 = setmetatable({}, { __mode = "k" })

                                          function f23(p42)
                                            local v180 = not p42 or not p42:IsA("GuiObject")
                                            local v181

                                            if v180 then
                                              return
                                            elseif addMinimizeButton
                                              and p42 == addMinimizeButton.Button then
                                              return
                                            else
                                              v181 = p42.Name == "TabSelect"

                                              if v181
                                                or p42:IsA("TextButton")
                                                or p42:IsA("ImageButton")
                                                or p42:IsA("Frame")
                                                  and string.find(
                                                    string.lower(p42.Name), "button"
                                                  ) ~= nil then
                                                pcall(function()
                                                  if v181 then
                                                    p42.BackgroundTransparency = 0.2
                                                  elseif p42.BackgroundTransparency < 1 then
                                                    p42.BackgroundTransparency = 0.18
                                                  end

                                                  if not p42:FindFirstChildOfClass("UICorner") then
                                                    local uiCorner2 = Instance.new("UICorner")
                                                    uiCorner2.CornerRadius = UDim.new(0, 14)
                                                    uiCorner2.Parent = p42
                                                  end
                                                end)
                                              end

                                              return
                                            end
                                          end

                                          v120 = setmetatable({}, { __mode = "k" })
                                          color4 = Color3.fromRGB(0, 0, 0)
                                          color5 = Color3.fromRGB(255, 255, 255)
                                          color2 = Color3.fromRGB(126, 48, 214)

                                          function f24(p43, p44, p45)
                                            if v120[p43] and v120[p43][p44] then
                                              return
                                            end

                                            v120[p43] = v120[p43] or {}
                                            v120[p43][p44] = true

                                            local f78

                                            function f78()
                                              pcall(function()
                                                if p43[p44] ~= p45 then
                                                  p43[p44] = p45
                                                end
                                              end)
                                            end

                                            f78()

                                            pcall(function()
                                              p43:GetPropertyChangedSignal(p44):Connect(f78)
                                            end)
                                          end

                                          function f49(p46)
                                            local parent = p46

                                            for k = 1, 10 do
                                              if not parent then
                                                return nil
                                              else
                                                local nightDropdown = parent:GetAttribute("NightDropdown")

                                                if nightDropdown then
                                                  return parent, nightDropdown
                                                end

                                                parent = parent.Parent
                                              end
                                            end

                                            return nil
                                          end

                                          function f50(p47, thickness)
                                            pcall(function()
                                              local uiStroke3 = p47:FindFirstChildOfClass("UIStroke")

                                              if not uiStroke3 then
                                                uiStroke3 = Instance.new("UIStroke")
                                                uiStroke3.Parent = p47
                                              end

                                              uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                              uiStroke3.Thickness = thickness
                                              uiStroke3.Color = color2
                                              uiStroke3.Transparency = 0
                                            end)
                                          end

                                          function f51(p48)
                                            pcall(function() p48.BackgroundTransparency = 0 end)
                                            f24(p48, "BackgroundColor3", color4)
                                          end

                                          function f52(p49, p50)
                                            pcall(function()
                                              local uiCorner3 = p49:FindFirstChildOfClass("UICorner")

                                              if not uiCorner3 then
                                                uiCorner3 = Instance.new("UICorner")
                                                uiCorner3.Parent = p49
                                              end

                                              uiCorner3.CornerRadius = UDim.new(0, p50 or 14)
                                            end)
                                          end

                                          function f53(p51)
                                            local absoluteSize = p51.AbsoluteSize
                                            local parent2 = p51.Parent
                                            local count5 = 0

                                            while true do
                                              count5 = 1 + count5

                                              if not (7 >= count5) then
                                                break
                                              end

                                              local v182 = not parent2
                                              local v183 = count5

                                              if v182 or not parent2:IsA("GuiObject") then
                                                break
                                              else
                                                local absoluteSize2 = parent2.AbsoluteSize

                                                local v184 = absoluteSize2.X
                                                    >= absoluteSize.X - 10
                                                  and absoluteSize2.X <= absoluteSize.X + 55

                                                local v185 = absoluteSize2.Y
                                                    >= absoluteSize.Y - 10
                                                  and absoluteSize2.Y <= absoluteSize.Y + 48

                                                if string.lower(parent2.Name) == "stroke"
                                                  or v183 <= 3 and v184 and v185 then
                                                  f51(parent2)
                                                  f52(parent2, 15)
                                                  f50(parent2, 1.25)

                                                  pcall(function()
                                                    parent2.ClipsDescendants = true
                                                  end)

                                                  for index33, value39 in ipairs(parent2:GetChildren()) do
                                                    if value39:IsA("UIGradient") then
                                                      value39.Enabled = false
                                                    end
                                                  end
                                                end

                                                parent2 = parent2.Parent
                                              end
                                            end
                                          end

                                          function f54(p52)
                                            for index34, value40 in ipairs(p52:GetDescendants()) do
                                              if value40:IsA("UIGradient") then
                                                value40.Enabled = false
                                              elseif value40:IsA("TextButton")
                                                or value40:IsA("TextBox")
                                                or value40:IsA("ImageButton") then
                                                f51(value40)
                                                f52(value40, 13)
                                                f50(value40, 1.15)
                                              elseif value40:IsA("Frame") then
                                                local absoluteSize3 = value40.AbsoluteSize
                                                local absoluteSize4 = p52.AbsoluteSize

                                                if absoluteSize3.X >= absoluteSize4.X * 0.18
                                                  and absoluteSize3.X <= absoluteSize4.X
                                                  and absoluteSize3.Y >= 16
                                                  and absoluteSize3.Y <= absoluteSize4.Y
                                                  and value40.BackgroundTransparency < 1 then
                                                  f51(value40)
                                                  f52(value40, 13)
                                                end
                                              end
                                            end
                                          end

                                          function f55(p53)
                                            local v186, v187 = f49(p53)

                                            if not v186 then
                                              return
                                            elseif p53 == v186 then
                                              f51(p53)
                                              f52(p53, 14)
                                              f50(p53, 1.35)
                                              pcall(function() p53.ClipsDescendants = true end)

                                              if v187 == "Selected" then
                                                f53(p53)
                                                f54(p53)
                                              end

                                              for index35, value41 in ipairs(p53:GetChildren()) do
                                                if value41:IsA("UIGradient") then
                                                  value41.Enabled = false
                                                end
                                              end

                                              return
                                            elseif v187 ~= "Frame" then
                                              return
                                            elseif p53:IsA("UIGradient") then
                                              p53.Enabled = false
                                              return
                                            elseif not p53:IsA("GuiObject") then
                                              return
                                            elseif p53:IsA("TextLabel")
                                              or p53:IsA("ImageLabel") then
                                              return
                                            elseif p53:IsA("ScrollingFrame") then
                                              f51(p53)
                                              f52(p53, 14)
                                              f50(p53, 1.15)

                                              pcall(function() p53.ClipsDescendants = true end)

                                              pcall(function()
                                                p53.ScrollBarImageColor3 = color2
                                              end)

                                              return
                                            elseif p53:IsA("TextBox") then
                                              f51(p53)
                                              f50(p53, 1)
                                              return
                                            else
                                              if p53.Parent and p53.Parent:IsA("ScrollingFrame")
                                                and (p53:IsA("TextButton") or p53:IsA("Frame")) then
                                                f51(p53)
                                                f52(p53, 10)
                                                f50(p53, 1)
                                              end

                                              return
                                            end
                                          end

                                          function f56(p54)
                                            local size = p54.Size

                                            if size.X.Scale == 0 and size.Y.Scale == 0 then
                                              return size.X.Offset, size.Y.Offset
                                            end

                                            return p54.AbsoluteSize.X, p54.AbsoluteSize.Y
                                          end

                                          function f57(p55, p56)
                                            if not (p55:IsA("Frame") or p55:IsA("ImageLabel")) then
                                              return false
                                            else
                                              local v188, v189 = f56(p55)

                                              return v188 >= 6 and v189 >= 6 and v188 <= p56
                                                and v189 <= p56 and math.abs(v188 - v189) <= 2
                                            end
                                          end

                                          function f58(p57)
                                            local v190, v191 = f56(p57)
                                            local v192 = {}

                                            for index36, value42 in ipairs(p57:GetDescendants()) do
                                              if value42:IsA("TextLabel")
                                                or value42:IsA("TextButton")
                                                or value42:IsA("TextBox") then
                                                return nil
                                              elseif f57(value42, v191) then
                                                table.insert(v192, value42)
                                              end
                                            end

                                            return v192
                                          end

                                          function f59(p58)
                                            if not p58 or not p58:IsA("Frame") then
                                              return false
                                            elseif p58:FindFirstAncestor("NightPalette") then
                                              return false
                                            else
                                              local size2 = p58.Size

                                              if size2.X.Scale ~= 0 or size2.Y.Scale ~= 0 then
                                                return false
                                              else
                                                local offset = size2.X.Offset
                                                local offset2 = size2.Y.Offset

                                                if offset < 28 or offset > 50 or offset2 < 12
                                                  or offset2 > 26 then
                                                  return false
                                                else
                                                  local v193 = offset / offset2

                                                  if v193 < 1.6 or v193 > 2.6 then
                                                    return false
                                                  elseif not p58:FindFirstChildOfClass("UICorner") then
                                                    return false
                                                  else
                                                    local v194 = f58(p58)
                                                    return v194 ~= nil and #v194 > 0
                                                  end
                                                end
                                              end
                                            end
                                          end

                                          function f60(p59)
                                            local v195 = f58(p59)

                                            if not v195 or #v195 == 0 then
                                              return
                                            end

                                            pcall(function() p59.BackgroundTransparency = 0 end)
                                            f24(p59, "BackgroundColor3", color4)

                                            pcall(function()
                                              local uiStroke4 = p59:FindFirstChildOfClass("UIStroke")

                                              if not uiStroke4 then
                                                uiStroke4 = Instance.new("UIStroke")
                                                uiStroke4.Parent = p59
                                              end

                                              uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                              uiStroke4.Thickness = 1.35
                                              uiStroke4.Color = color2
                                              uiStroke4.Transparency = 0
                                            end)

                                            for index37, value43 in ipairs(v195) do
                                              local v196 = value43

                                              pcall(function()
                                                v196.BackgroundTransparency = 0
                                              end)

                                              f24(v196, "BackgroundColor3", color5)

                                              if v196:IsA("ImageLabel") then
                                                f24(v196, "ImageColor3", color5)
                                              end

                                              pcall(function()
                                                local uiStroke5 = v196:FindFirstChildOfClass("UIStroke")

                                                if uiStroke5 then
                                                  uiStroke5:Destroy()
                                                end
                                              end)
                                            end
                                          end

                                          function f61(p60)
                                            if not p60 then
                                              return
                                            end

                                            f55(p60)

                                            if not p60:IsA("GuiObject") then
                                              return
                                            elseif p60:FindFirstAncestor("NightPalette") then
                                              return
                                            elseif f59(p60) then
                                              f60(p60)
                                              return
                                            else
                                              if f57(p60, 26) then
                                                local parent3 = p60.Parent
                                                local count6 = 0

                                                while true do
                                                  count6 = 1 + count6

                                                  if not (3 >= count6) then
                                                    break
                                                  end

                                                  if not parent3 or not parent3:IsA("GuiObject") then
                                                    break
                                                  end

                                                  if f59(parent3) then
                                                    f60(parent3)
                                                    return
                                                  end

                                                  parent3 = parent3.Parent
                                                end

                                                return
                                              end

                                              return
                                            end
                                          end

                                          function f62(p61)
                                            if not p61 then
                                              return
                                            end

                                            for index38, value44 in ipairs(p61:GetDescendants()) do
                                              f61(value44)
                                            end
                                          end

                                          function f63(p62)
                                            if p62.Name == "NightPalette"
                                              or p62:FindFirstAncestor("NightPalette") then
                                              return
                                            else
                                              f23(p62)
                                              local v197 = f47(p62)

                                              if not v197 then
                                                return
                                              end

                                              if v108[p62] then
                                                for index39, value45 in ipairs(v197) do
                                                  f48(p62, value45)
                                                end

                                                return
                                              end

                                              v108[p62] = true

                                              for index40, value46 in ipairs(v197) do
                                                local v198 = value46
                                                f48(p62, v198)

                                                pcall(function()
                                                  p62:GetPropertyChangedSignal(v198):Connect(function()
                                                    f48(p62, v198)
                                                  end)
                                                end)
                                              end

                                              return
                                            end
                                          end

                                          v121 = nil
                                          v122 = {}
                                          v123 = {}

                                          pcall(function()
                                            local v199 = game
                                            table.insert(v123, v199:GetService("CoreGui"))
                                          end)

                                          pcall(function()
                                            local localPlayer4 = players.LocalPlayer

                                            table.insert(
                                              v123,
                                              localPlayer4:FindFirstChildOfClass("PlayerGui")
                                            )
                                          end)

                                          pcall(function()
                                            if gethui then
                                              table.insert(v123, gethui())
                                            end
                                          end)

                                          for index41, value47 in ipairs(v123) do
                                            local v200 = value47

                                            if v121 then
                                              break
                                            end

                                            pcall(function()
                                              for index42, value48 in ipairs(v200:GetDescendants()) do
                                                if value48.Name == "Hub"
                                                  and (value48:IsA("ImageLabel")
                                                    or value48:IsA("ImageButton")) then
                                                  v121 = value48
                                                  break
                                                end
                                              end
                                            end)
                                          end

                                          local function f79(p63)
                                            local screenGui = p63
                                              and p63:FindFirstAncestorOfClass("ScreenGui")

                                            if screenGui and not table.find(v122, screenGui) then
                                              table.insert(v122, screenGui)
                                            end
                                          end

                                          f79(v121)

                                          if addMinimizeButton and addMinimizeButton.Button then
                                            f79(addMinimizeButton.Button)
                                          end

                                          if v121
                                            and not v121:FindFirstChild("NightFloatingParticles") then
                                            nightFloatingParticles = Instance.new("Frame")
                                            nightFloatingParticles.Name = "NightFloatingParticles"
                                            nightFloatingParticles.Size = UDim2.fromScale(1, 1)

                                            nightFloatingParticles.Position = UDim2.fromScale(
                                              0, 0
                                            )

                                            nightFloatingParticles.BackgroundTransparency = 1
                                            nightFloatingParticles.BorderSizePixel = 0
                                            nightFloatingParticles.ClipsDescendants = true
                                            nightFloatingParticles.Active = false
                                            nightFloatingParticles.Selectable = false
                                            nightFloatingParticles.ZIndex = v121.ZIndex + 1
                                            nightFloatingParticles.Parent = v121

                                            v124 = 0

                                            task.spawn(function()
                                              while nightFloatingParticles.Parent
                                                and v121.Parent do
                                                if v124 < 6 then
                                                  v124 = v124 + 1
                                                  local floatingWhiteDot = Instance.new("Frame")
                                                  local v201 = math.random(2, 4)

                                                  floatingWhiteDot.Name = "FloatingWhiteDot"

                                                  floatingWhiteDot.AnchorPoint = Vector2.new(
                                                    0.5, 0.5
                                                  )

                                                  floatingWhiteDot.Size = UDim2.fromOffset(
                                                    v201, v201
                                                  )

                                                  floatingWhiteDot.Position = UDim2.new(math.random(
                                                    3, 97
                                                  ) / 100, 0, 1.05, 0)

                                                  floatingWhiteDot.BackgroundColor3 = Color3.fromRGB(
                                                    255, 255, 255
                                                  )

                                                  floatingWhiteDot.BackgroundTransparency = math.random(
                                                    18, 38
                                                  ) / 100

                                                  floatingWhiteDot.BorderSizePixel = 0

                                                  floatingWhiteDot.ZIndex = nightFloatingParticles.ZIndex
                                                    + 1

                                                  floatingWhiteDot.Active = false
                                                  floatingWhiteDot.Parent = nightFloatingParticles

                                                  local uiCorner4 = Instance.new("UICorner")
                                                  uiCorner4.CornerRadius = UDim.new(1, 0)
                                                  uiCorner4.Parent = floatingWhiteDot

                                                  local v202 = math.random(45, 75)
                                                  local v203 = math.random(-8, 8)

                                                  local create = tweenService:Create(floatingWhiteDot, TweenInfo.new(v202
                                                    / 10, Enum.EasingStyle.Linear), {
                                                    Position = UDim2.new(math.clamp(floatingWhiteDot.Position.X.Scale
                                                      + v203 / 100, 0.02, 0.98), 0, -0.08, 0),
                                                    BackgroundTransparency = 1,
                                                  })

                                                  create:Play()

                                                  create.Completed:Connect(function()
                                                    if floatingWhiteDot then
                                                      floatingWhiteDot:Destroy()
                                                    end

                                                    v124 = math.max(0, v124 - 1)
                                                  end)
                                                end

                                                task.wait(0.8)
                                              end
                                            end)
                                          end

                                          for index43, value49 in ipairs(v122) do
                                            local v204 = value49

                                            pcall(function()
                                              v204.DescendantAdded:Connect(function(descendant)
                                                task.defer(function()
                                                  f63(descendant)

                                                  if v118 == "Padrão" then
                                                    f61(descendant)
                                                  end
                                                end)
                                              end)
                                            end)
                                          end

                                          function f64(p64, p65)
                                            local v205 = v115[p64]

                                            if not v205 then
                                              return
                                            end

                                            v119 = v205
                                            v118 = p64

                                            if v121 then
                                              pcall(function()
                                                local v206 = v121
                                                v206.Image = v205.background or v121.Image

                                                v121.ImageTransparency = v205.image and 0 or 1

                                                v121.BackgroundTransparency = v205.image and 1
                                                  or 0

                                                v121.BackgroundColor3 = Color3.new(0, 0, 0)

                                                for index44, value50 in ipairs(v121:GetChildren()) do
                                                  if value50:IsA("UIGradient") then
                                                    value50.Enabled = false
                                                  end
                                                end
                                              end)
                                            end

                                            if addMinimizeButton and addMinimizeButton.Button then
                                              pcall(function()
                                                addMinimizeButton.Button.Image = v205.button
                                              end)
                                            end

                                            for index45, value51 in ipairs(v122) do
                                              local v207 = value51

                                              pcall(function()
                                                for index46, value52 in ipairs(v207:GetDescendants()) do
                                                  f63(value52)
                                                end

                                                if p64 == "Padrão" then
                                                  f62(v207)
                                                end
                                              end)
                                            end

                                            pcall(function()
                                              if writefile then
                                                writefile("NightHub_Theme.txt", p64)
                                              end
                                            end)

                                            if not p65 then
                                              pcall(function()
                                                f2("Tema " .. p64 .. " ativado!")
                                              end)
                                            end
                                          end

                                          v125 = nil

                                          pcall(function()
                                            if isfile and readfile
                                              and isfile("NightHub_Theme.txt") then
                                              v125 = string.gsub(
                                                readfile("NightHub_Theme.txt"), "%s+$", ""
                                              )
                                            end
                                          end)

                                          if not (v125 and v115[v125]) then
                                            v125 = "Padrão"
                                          end

                                          local v208 = v125
                                          v119 = v115[v125]
                                          v118 = v208

                                          function f25(p66)
                                            local v209 = string.lower(p66)
                                            local v210 = {}

                                            pcall(function()
                                              local v211 = game
                                              table.insert(v210, v211:GetService("CoreGui"))
                                            end)

                                            pcall(function()
                                              local localPlayer5 = players.LocalPlayer

                                              table.insert(
                                                v210,
                                                localPlayer5:FindFirstChildOfClass("PlayerGui")
                                              )
                                            end)

                                            pcall(function()
                                              if gethui then
                                                table.insert(v210, gethui())
                                              end
                                            end)

                                            for index47, value53 in ipairs(v210) do
                                              local v212 = value53
                                              local v213

                                              pcall(function()
                                                for index48, value54 in ipairs(v212:GetDescendants()) do
                                                  if (value54:IsA("TextLabel")
                                                      or value54:IsA("TextButton"))
                                                    and value54.Visible ~= nil then
                                                    local v214 = string.lower(tostring(value54.Text))

                                                    if v214 == v209
                                                      or string.find(v214, v209, 1, true) then
                                                      v213 = value54
                                                      break
                                                    end
                                                  end
                                                end
                                              end)

                                              if v213 then
                                                return v213
                                              end
                                            end

                                            return nil
                                          end

                                          function f26(p67)
                                            local v215 = p67

                                            while v215 and v215.Parent do
                                              local parent4 = v215.Parent

                                              if parent4:IsA("ScrollingFrame") then
                                                return v215, parent4
                                              end

                                              if parent4 ~= p67.Parent
                                                and parent4:FindFirstChildOfClass("UIListLayout") then
                                                return v215, parent4
                                              end

                                              v215 = parent4
                                            end

                                            return nil, nil
                                          end

                                          function f27(p68, p69)
                                            for index49, value55 in ipairs(p68) do
                                              if f45(value55, p69) then
                                                return
                                              end
                                            end

                                            table.insert(p68, p69)
                                          end

                                          tab3 = window:MakeTab({ "Config", "settings" })
                                          v126 = f44(215, 175, 255)
                                          v127 = f44(150, 60, 255)

                                          function f28(p70)
                                            return p70:Lerp(Color3.new(0, 0, 0), 0.58)
                                          end

                                          v128 = f44(62, 8, 128)

                                          function f29()
                                            pcall(function()
                                              if writefile then
                                                local accent = v119.accent

                                                writefile("NightHub_Accent.txt", string.format("%d,%d,%d,%d", v129, math.floor(accent.R * 255
                                                  + 0.5), math.floor(accent.G * 255
                                                  + 0.5), math.floor(accent.B * 255
                                                  + 0.5)))
                                              end
                                            end)
                                          end

                                          function f30(p71)
                                            local v216 = math.clamp(
                                              (tonumber(p71) or 50) / 100, 0, 1
                                            )

                                            if v216 <= 0.5 then
                                              return v126:Lerp(v127, v216 / 0.5)
                                            end

                                            return v127:Lerp(v128, (v216 - 0.5) / 0.5)
                                          end

                                          v129 = 50
                                          v130 = false
                                          v131 = nil
                                          v132 = {}

                                          pcall(function()
                                            if isfile and readfile
                                              and isfile("NightHub_Accent.txt") then
                                              local v217, v218, v219, v220 = string.match(
                                                readfile("NightHub_Accent.txt"),
                                                "^(%d+),(%d+),(%d+),(%d+)"
                                              )

                                              if v217 then
                                                v129 = math.clamp(tonumber(v217), 0, 100)

                                                local v221 = f44(
                                                  tonumber(v218), tonumber(v219), tonumber(v220)
                                                )

                                                v119.accent = v221
                                                v119.dark = f28(v221)
                                              end
                                            end
                                          end)

                                          function f31()
                                            for index50, value56 in ipairs(v122) do
                                              local v222 = value56

                                              pcall(function()
                                                for index51, value57 in ipairs(v222:GetDescendants()) do
                                                  f63(value57)
                                                end

                                                if v118 == "Padrão" then
                                                  f62(v222)
                                                end
                                              end)
                                            end

                                            for index52, value58 in ipairs(v132) do
                                              local v223 = value58
                                              pcall(function() v223.Color = v119.accent end)
                                            end

                                            f29()
                                          end

                                          v133 = false

                                          function f65()
                                            if v133 then
                                              return
                                            end

                                            v133 = true

                                            task.delay(0.12, function()
                                              v133 = false
                                              f31()
                                            end)
                                          end

                                          function f66(p72)
                                            if f45(p72, v119.accent) then
                                              return
                                            end

                                            f27(v116, v119.accent)
                                            f27(v117, v119.dark)

                                            v119.accent = p72
                                            v119.dark = f28(p72)

                                            f65()
                                          end

                                          function f67(p73, p74)
                                            local function f80(p75, p76, parent5)
                                              local instance = Instance.new(p75)

                                              for key2, value59 in pairs(p76) do
                                                instance[key2] = value59
                                              end

                                              instance.Parent = parent5
                                              return instance
                                            end

                                            local function f81(p77, p78)
                                              return f80(
                                                "UICorner", { CornerRadius = UDim.new(0, p78) },
                                                p77
                                              )
                                            end

                                            local function f82(p79, p80)
                                              return NumberSequence.new({
                                                NumberSequenceKeypoint.new(0, p79),
                                                NumberSequenceKeypoint.new(1, p80),
                                              })
                                            end

                                            local function f83(p81)
                                              return p81.UserInputType
                                                  == Enum.UserInputType.MouseButton1
                                                or p81.UserInputType == Enum.UserInputType.Touch
                                            end

                                            local v224, v225, v226 = v119.accent:ToHSV()
                                            local v227 = v225
                                            local v228 = v226

                                            local function f84()
                                              return Color3.fromHSV(v224, v227, v228)
                                            end

                                            local function f85(p82)
                                              return string.format(
                                                "#%02X%02X%02X", math.floor(p82.R * 255 + 0.5),
                                                math.floor(p82.G * 255 + 0.5),
                                                math.floor(p82.B * 255 + 0.5)
                                              )
                                            end

                                            local v229 = f80("Frame", {
                                              Name = "NightPalette",
                                              Size = UDim2.new(1, 0, 0, 276),
                                              BackgroundColor3 = Color3.new(0, 0, 0),
                                              BackgroundTransparency = 0.18,
                                              BorderSizePixel = 0,
                                              LayoutOrder = p74 and p74.LayoutOrder + 1 or 0,
                                            }, p73)

                                            f81(v229, 14)

                                            table.insert(v132, f80("UIStroke", {
                                              Color = v119.accent,
                                              Thickness = 1.05,
                                            }, v229))

                                            local v230 = f80("Frame", {
                                              Name = "SV",
                                              Position = UDim2.fromOffset(12, 12),
                                              Size = UDim2.new(1, -24, 0, 140),
                                              BackgroundColor3 = Color3.fromHSV(v224, 1, 1),
                                              BorderSizePixel = 0,
                                            }, v229)

                                            f81(v230, 8)

                                            local v231 = f80("Frame", {
                                              Size = UDim2.fromScale(1, 1),
                                              BackgroundColor3 = Color3.new(1, 1, 1),
                                              BorderSizePixel = 0,
                                            }, v230)

                                            f81(v231, 8)

                                            f80(
                                              "UIGradient", { Transparency = f82(0, 1) }, v231
                                            )

                                            local v232 = f80("Frame", {
                                              Size = UDim2.fromScale(1, 1),
                                              BackgroundColor3 = Color3.new(0, 0, 0),
                                              BorderSizePixel = 0,
                                            }, v230)

                                            f81(v232, 8)

                                            f80(
                                              "UIGradient",
                                              { Rotation = 90, Transparency = f82(1, 0) }, v232
                                            )

                                            local v233 = f80("Frame", {
                                              Size = UDim2.fromScale(1, 1),
                                              BackgroundTransparency = 1,
                                              Active = true,
                                              ZIndex = 5,
                                            }, v230)

                                            local v234 = f80("Frame", {
                                              Size = UDim2.fromOffset(16, 16),
                                              AnchorPoint = Vector2.new(0.5, 0.5),
                                              BackgroundTransparency = 1,
                                              ZIndex = 6,
                                            }, v230)

                                            f81(v234, 8)

                                            f80(
                                              "UIStroke",
                                              { Color = Color3.new(1, 1, 1), Thickness = 2 },
                                              v234
                                            )

                                            local v235 = f80("Frame", {
                                              Name = "Hue",
                                              Position = UDim2.fromOffset(12, 162),
                                              Size = UDim2.new(1, -24, 0, 16),
                                              BackgroundColor3 = Color3.new(1, 1, 1),
                                              BorderSizePixel = 0,
                                            }, v229)

                                            f81(v235, 8)

                                            f80("UIGradient", {
                                              Color = ColorSequence.new({
                                                ColorSequenceKeypoint.new(0, f44(255, 0, 0)),
                                                ColorSequenceKeypoint.new(
                                                  0.16666666666667, f44(255, 255, 0)
                                                ),
                                                ColorSequenceKeypoint.new(
                                                  0.33333333333333, f44(0, 255, 0)
                                                ),
                                                ColorSequenceKeypoint.new(0.5, f44(0, 255, 255)),
                                                ColorSequenceKeypoint.new(
                                                  0.66666666666667, f44(0, 0, 255)
                                                ),
                                                ColorSequenceKeypoint.new(
                                                  0.83333333333333, f44(255, 0, 255)
                                                ),
                                                ColorSequenceKeypoint.new(1, f44(255, 0, 0)),
                                              }),
                                            }, v235)

                                            local v236 = f80("Frame", {
                                              Size = UDim2.fromScale(1, 1),
                                              BackgroundTransparency = 1,
                                              Active = true,
                                              ZIndex = 5,
                                            }, v235)

                                            local v237 = f80("Frame", {
                                              Size = UDim2.fromOffset(10, 24),
                                              AnchorPoint = Vector2.new(0.5, 0.5),
                                              BackgroundColor3 = Color3.new(1, 1, 1),
                                              BorderSizePixel = 0,
                                              ZIndex = 6,
                                            }, v235)

                                            f81(v237, 5)

                                            f80(
                                              "UIStroke",
                                              { Color = Color3.new(0, 0, 0), Thickness = 1 },
                                              v237
                                            )

                                            local v238 = f80("Frame", {
                                              Position = UDim2.fromOffset(12, 190),
                                              Size = UDim2.fromOffset(44, 30),
                                              BackgroundColor3 = f84(),
                                              BorderSizePixel = 0,
                                            }, v229)

                                            f81(v238, 8)

                                            f80("UIStroke", {
                                              Color = Color3.new(1, 1, 1),
                                              Thickness = 1,
                                              Transparency = 0.5,
                                            }, v238)

                                            local v239 = f80("TextBox", {
                                              Position = UDim2.fromOffset(64, 190),
                                              Size = UDim2.fromOffset(110, 30),
                                              BackgroundColor3 = f44(18, 18, 18),
                                              BorderSizePixel = 0,
                                              Font = Enum.Font.Code,
                                              TextSize = 14,
                                              TextColor3 = Color3.new(1, 1, 1),
                                              PlaceholderText = "#RRGGBB",
                                              ClearTextOnFocus = false,
                                              Text = f85(f84()),
                                            }, v229)

                                            f81(v239, 8)

                                            table.insert(v132, f80("UIStroke", {
                                              Color = v119.accent,
                                              Thickness = 1,
                                            }, v239))

                                            local v240 = f80("TextLabel", {
                                              AnchorPoint = Vector2.new(1, 0),
                                              Position = UDim2.new(1, -12, 0, 190),
                                              Size = UDim2.fromOffset(130, 30),
                                              BackgroundColor3 = f44(18, 18, 18),
                                              BorderSizePixel = 0,
                                              Active = true,
                                              Font = Enum.Font.GothamBold,
                                              TextSize = 12,
                                              TextColor3 = Color3.new(1, 1, 1),
                                              Text = "Voltar ao roxo",
                                            }, v229)

                                            f81(v240, 8)

                                            table.insert(v132, f80("UIStroke", {
                                              Color = v119.accent,
                                              Thickness = 1,
                                            }, v240))

                                            local v241 = f80("Frame", {
                                              Position = UDim2.fromOffset(12, 234),
                                              Size = UDim2.new(1, -24, 0, 28),
                                              BackgroundTransparency = 1,
                                            }, v229)

                                            f80("UIGridLayout", {
                                              CellSize = UDim2.new(0.1, -6, 1, 0),
                                              CellPadding = UDim2.fromOffset(6, 0),
                                              SortOrder = Enum.SortOrder.LayoutOrder,
                                            }, v241)

                                            local function f86()
                                              v230.BackgroundColor3 = Color3.fromHSV(v224, 1, 1)
                                              v234.Position = UDim2.new(v227, 0, 1 - v228, 0)
                                              v237.Position = UDim2.new(v224, 0, 0.5, 0)
                                              v238.BackgroundColor3 = f84()

                                              if not v239:IsFocused() then
                                                v239.Text = f85(f84())
                                              end
                                            end

                                            local function f87()
                                              f66(f84())
                                            end

                                            function v131(p83)
                                              local v242, v243
                                              v224, v242, v243 = p83:ToHSV()
                                              v227 = v242
                                              v228 = v243
                                              f86()
                                            end

                                            for index53, value60 in ipairs({
                                              "#9640FF", "#6D28D9", "#D946EF", "#FF4D8D",
                                              "#FF2D2D", "#FF8A00", "#FFD60A", "#2ECC71",
                                              "#00D1FF", "#3B82F6",
                                            }) do
                                              local v244, v245, v246 = string.match(
                                                value60, "#(%x%x)(%x%x)(%x%x)"
                                              )

                                              local v247 = f44(
                                                tonumber(v244, 16), tonumber(v245, 16),
                                                tonumber(v246, 16)
                                              )

                                              local v248 = f80("Frame", {
                                                Name = "Preset",
                                                LayoutOrder = index53,
                                                BackgroundColor3 = v247,
                                                BorderSizePixel = 0,
                                                Active = true,
                                              }, v241)

                                              f81(v248, 8)

                                              f80("UIStroke", {
                                                Color = Color3.new(1, 1, 1),
                                                Thickness = 1,
                                                Transparency = 0.6,
                                              }, v248)

                                              v248.InputBegan:Connect(function(input3)
                                                if f83(input3) then
                                                  v131(v247)
                                                  f66(v247)
                                                end
                                              end)
                                            end

                                            local scrollingFrame = p73:IsA("ScrollingFrame")

                                            local function f88(p84, p85)
                                              local screenGui2 = p84:FindFirstAncestorOfClass("ScreenGui")
                                              local vector2 = Vector2.new(0, 0)

                                              if screenGui2 and screenGui2.IgnoreGuiInset then
                                                vector2 = guiService:GetGuiInset()
                                              end

                                              local v249 = p84.AbsolutePosition - vector2
                                              local absoluteSize5 = p84.AbsoluteSize
                                              local v250 = math.max(absoluteSize5.X, 1)
                                              local v251 = math.max(absoluteSize5.Y, 1)

                                              return math.clamp(
                                                (p85.Position.X - v249.X) / v250, 0, 1
                                              ), math.clamp(
                                                (p85.Position.Y - v249.Y) / v251, 0, 1
                                              )
                                            end

                                            local v252

                                            local function f89(p86)
                                              if not v252 then
                                                return
                                              end

                                              if v252.kind == "sv" then
                                                local v253
                                                v227, v253 = f88(v233, p86)
                                                v228 = 1 - v253
                                              else
                                                local v254 = f88(v236, p86)
                                                v224 = math.min(v254, 0.999)
                                              end

                                              f86()
                                            end

                                            local function f90(kind, p87)
                                              if not f83(p87) then
                                                return
                                              end

                                              v252 = { kind = kind, input = p87 }

                                              if scrollingFrame then
                                                pcall(function() p73.ScrollingEnabled = false end)
                                              end

                                              f89(p87)
                                            end

                                            v233.InputBegan:Connect(function(input4)
                                              f90("sv", input4)
                                            end)

                                            v236.InputBegan:Connect(function(input5)
                                              f90("hue", input5)
                                            end)

                                            userInputService.InputChanged:Connect(function(input6)
                                              if not v252 then
                                                return
                                              end

                                              if input6.UserInputType
                                                  == Enum.UserInputType.MouseMovement
                                                or input6.UserInputType
                                                    == Enum.UserInputType.Touch
                                                  and input6 == v252.input then
                                                f89(input6)
                                              end
                                            end)

                                            userInputService.InputEnded:Connect(function(input7)
                                              if v252 and f83(input7) then
                                                v252 = nil

                                                if scrollingFrame then
                                                  pcall(function()
                                                    p73.ScrollingEnabled = true
                                                  end)
                                                end

                                                f87()
                                              end
                                            end)

                                            v239.FocusLost:Connect(function()
                                              local v255, v256, v257 = string.match(
                                                v239.Text, "^%s*#?(%x%x)(%x%x)(%x%x)%s*$"
                                              )

                                              if v255 then
                                                local v258 = f44(
                                                  tonumber(v255, 16), tonumber(v256, 16),
                                                  tonumber(v257, 16)
                                                )

                                                v131(v258)
                                                f66(v258)
                                              else
                                                f86()
                                              end
                                            end)

                                            v240.InputBegan:Connect(function(input8)
                                              if f83(input8) then
                                                local v259 = f30(v129)
                                                v131(v259)
                                                f66(v259)
                                              end
                                            end)

                                            f86()
                                          end

                                          v134 = nil

                                          function callback()
                                            local parent6 = v134 and v134.Parent
                                            local f91, nightPaletteGui, v260, v261, v262

                                            if parent6 then
                                              v134.Enabled = not v134.Enabled
                                              return
                                            else
                                              local function f92(p88, p89, parent7)
                                                local instance2 = Instance.new(p88)

                                                for key3, value61 in pairs(p89) do
                                                  instance2[key3] = value61
                                                end

                                                instance2.Parent = parent7
                                                return instance2
                                              end

                                              function f91(p90)
                                                return p90.UserInputType
                                                    == Enum.UserInputType.MouseButton1
                                                  or p90.UserInputType
                                                    == Enum.UserInputType.Touch
                                              end

                                              nightPaletteGui = Instance.new("ScreenGui")
                                              nightPaletteGui.Name = "NightPaletteGui"
                                              nightPaletteGui.ResetOnSpawn = false
                                              nightPaletteGui.IgnoreGuiInset = true
                                              nightPaletteGui.DisplayOrder = 999
                                              nightPaletteGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

                                              if not pcall(function()
                                                nightPaletteGui.Parent = gethui and gethui() or coreGui
                                              end) or not nightPaletteGui.Parent then
                                                nightPaletteGui.Parent = players.LocalPlayer:WaitForChild("PlayerGui")
                                              end

                                              v134 = nightPaletteGui

                                              v260 = f92("Frame", {
                                                Name = "NightPaletteWindow",
                                                Size = UDim2.fromOffset(340, 330),
                                                Position = UDim2.new(0.5, -170, 0.5, -165),
                                                BackgroundColor3 = Color3.new(0, 0, 0),
                                                BackgroundTransparency = 0.08,
                                                BorderSizePixel = 0,
                                              }, nightPaletteGui)

                                              f92(
                                                "UICorner", { CornerRadius = UDim.new(0, 16) },
                                                v260
                                              )

                                              table.insert(v132, f92("UIStroke", {
                                                Color = v119.accent,
                                                Thickness = 1.35,
                                              }, v260))

                                              local v263 = f92("Frame", {
                                                Size = UDim2.new(1, 0, 0, 40),
                                                BackgroundTransparency = 1,
                                                Active = true,
                                              }, v260)

                                              f92("TextLabel", {
                                                Position = UDim2.fromOffset(14, 0),
                                                Size = UDim2.new(1, -60, 1, 0),
                                                BackgroundTransparency = 1,
                                                Font = Enum.Font.Arcade,
                                                TextSize = 18,
                                                TextColor3 = Color3.new(1, 1, 1),
                                                TextXAlignment = Enum.TextXAlignment.Left,
                                                Text = "Paleta de cores",
                                              }, v263)

                                              local v264 = f92("TextLabel", {
                                                AnchorPoint = Vector2.new(1, 0.5),
                                                Position = UDim2.new(1, -10, 0.5, 0),
                                                Size = UDim2.fromOffset(28, 28),
                                                BackgroundColor3 = f44(18, 18, 18),
                                                BorderSizePixel = 0,
                                                Active = true,
                                                Font = Enum.Font.GothamBold,
                                                TextSize = 14,
                                                TextColor3 = Color3.new(1, 1, 1),
                                                Text = "X",
                                              }, v263)

                                              f92(
                                                "UICorner", { CornerRadius = UDim.new(0, 8) },
                                                v264
                                              )

                                              v264.InputBegan:Connect(function(input9)
                                                if f91(input9) then
                                                  nightPaletteGui.Enabled = false
                                                end
                                              end)

                                              v261 = nil

                                              v263.InputBegan:Connect(function(input10)
                                                if f91(input10) then
                                                  v261 = {
                                                    start = Vector2.new(
                                                      input10.Position.X, input10.Position.Y
                                                    ),
                                                    pos = v260.Position,
                                                    input = input10,
                                                  }
                                                end
                                              end)

                                              userInputService.InputChanged:Connect(function(input11)
                                                if v261
                                                  and (input11.UserInputType
                                                      == Enum.UserInputType.MouseMovement
                                                    or input11.UserInputType
                                                        == Enum.UserInputType.Touch
                                                      and input11 == v261.input) then
                                                  local v265 = Vector2.new(
                                                    input11.Position.X, input11.Position.Y
                                                  ) - v261.start

                                                  v260.Position = UDim2.new(v261.pos.X.Scale, v261.pos.X.Offset
                                                    + v265.X, v261.pos.Y.Scale, v261.pos.Y.Offset
                                                    + v265.Y)
                                                end
                                              end)

                                              userInputService.InputEnded:Connect(function(input12)
                                                if v261 and f91(input12) then
                                                  v261 = nil
                                                end
                                              end)

                                              local v266

                                              v266, v262 = pcall(f67, f92("Frame", {
                                                Position = UDim2.fromOffset(0, 44),
                                                Size = UDim2.new(1, 0, 0, 276),
                                                BackgroundTransparency = 1,
                                              }, v260), nil)

                                              if not v266 then
                                                warn("[Night Hub] Paleta de cores: "
                                                  .. tostring(v262))

                                                pcall(function()
                                                  f2("Paleta: " .. tostring(v262))
                                                end)
                                              end

                                              return
                                            end
                                          end

                                          tab3:AddSection({ "Botão minimizado" })

                                          tab3:AddSlider({
                                            Name = "Tamanho do botão minimizado",
                                            Min = 35,
                                            Max = 90,
                                            Default = 50,
                                            Increment = 1,
                                            Callback = function(value62)
                                              v113 = math.clamp(
                                                math.floor(tonumber(value62) or 50), 35, 90
                                              )

                                              udim = UDim2.fromOffset(v113, v113)
                                              udim2 = UDim2.fromOffset(v113 + 6, v113 + 6)

                                              if addMinimizeButton and addMinimizeButton.Button then
                                                pcall(function()
                                                  addMinimizeButton.Button.Size = UDim2.fromOffset(
                                                    v113, v113
                                                  )
                                                end)
                                              end
                                            end,
                                          })

                                          tab3:AddSlider({
                                            Name = "Tom de roxo",
                                            Min = 0,
                                            Max = 100,
                                            Default = v129,
                                            Increment = 1,
                                            Callback = function(value63)
                                              v129 = math.clamp(
                                                math.floor(tonumber(value63) or 50), 0, 100
                                              )

                                              if not v130 then
                                                return
                                              else
                                                local v267 = f30(v129)
                                                f66(v267)

                                                if v131 then
                                                  v131(v267)
                                                end

                                                return
                                              end
                                            end,
                                          })

                                          task.delay(1.5, function() v130 = true end)
                                          tab3:AddSection({ "Cores personalizadas" })

                                          task.spawn(function()
                                            local count7 = 0

                                            while true do
                                              count7 = 1 + count7

                                              if not (count7 <= 5) then
                                                break
                                              end

                                              local coresPersonalizadas = f25("Cores personalizadas")

                                              if coresPersonalizadas then
                                                local v268, v269 = f26(coresPersonalizadas)

                                                if v268 and v269 then
                                                  local v270, v271 = pcall(f67, v269, v268)

                                                  if v270 then
                                                    return
                                                  end

                                                  warn("[Night Hub] Paleta de cores: "
                                                    .. tostring(v271))

                                                  pcall(function()
                                                    local nightPalette = v269:FindFirstChild("NightPalette")

                                                    if nightPalette then
                                                      nightPalette:Destroy()
                                                    end
                                                  end)

                                                  break
                                                end
                                              end

                                              task.wait(0.3)
                                            end

                                            pcall(function()
                                              tab3:AddButton({
                                                Name = "Abrir paleta de cores",
                                                Callback = callback,
                                              })
                                            end)
                                          end)

                                          task.defer(function()
                                            task.wait(0.6)
                                            f64(v125, true)
                                            task.wait(1.2)
                                            f64(v125, true)
                                          end)

                                          gsub = ""

                                          tab15:AddSection({ "Compartilhar servidor" })

                                          tab15:AddButton({
                                            Name = "Copiar ID deste servidor",
                                            Callback = function()
                                              local v272 = tostring(game.JobId or "")

                                              if v272 == "" then
                                                f2("Não foi possível obter o ID desta instância.")
                                                return
                                              else
                                                local v273 = setclipboard or toclipboard

                                                if type(v273) == "function" then
                                                  if pcall(v273, v272) then
                                                    f2("ID do servidor copiado! Envie para quem vai entrar.")
                                                  else
                                                    f2("Não foi possível copiar. ID: " .. v272)
                                                  end
                                                else
                                                  f2("Copie este ID manualmente: " .. v272)
                                                end

                                                return
                                              end
                                            end,
                                          })

                                          tab15:AddTextBox({
                                            Name = "ID do servidor",
                                            PlaceholderText = "Cole o JobId recebido aqui",
                                            Default = "",
                                            ClearText = false,
                                            Callback = function(value64)
                                              gsub = tostring(value64 or ""):gsub("%s+", "")
                                            end,
                                          })

                                          tab15:AddButton({
                                            Name = "Entrar no servidor",
                                            Callback = function()
                                              local gsub2 = tostring(gsub or ""):gsub("%s+", "")

                                              if gsub2 == "" then
                                                f2("Cole primeiro o ID do servidor.")
                                                return
                                              elseif gsub2 == tostring(game.JobId) then
                                                f2("Você já está nesta instância.")
                                                return
                                              else
                                                local v274, v275 = pcall(function()
                                                  teleportService:TeleportToPlaceInstance(
                                                    game.PlaceId, gsub2, localPlayer
                                                  )
                                                end)

                                                if not v274 then
                                                  f2("Falha ao iniciar o teleporte: "
                                                    .. tostring(v275))
                                                else
                                                  f2("Solicitação de entrada enviada ao Roblox.")
                                                end

                                                return
                                              end
                                            end,
                                          })

                                          local connect6 = teleportService.TeleportInitFailed:Connect(function(p91, p92, p93)
                                            if p91 == localPlayer then
                                              f2("Não foi possível entrar: "
                                                .. tostring(p93 or p92))
                                            end
                                          end)

                                          table.insert(v35, connect6)
                                          v135 = nil
                                          escolherPlayerAddDropdown = nil
                                          local remotes = replicatedStorage:FindFirstChild("Remotes")
                                          wear = remotes and remotes:FindFirstChild("Wear")

                                          changeCharacterBody = remotes
                                            and remotes:FindFirstChild("ChangeCharacterBody")

                                          local changeBodyColor = remotes

                                          changeBodyColor = remotes
                                            and remotes:FindFirstChild("ChangeBodyColor")

                                          function f32(p94)
                                            local character12 = p94 and p94.Character

                                            if not character12 then
                                              return nil
                                            end

                                            return character12:FindFirstChildOfClass("Humanoid")
                                          end

                                          function f33()
                                            local v276 = {}

                                            for index54, value65 in ipairs(players:GetPlayers()) do
                                              if value65 ~= localPlayer then
                                                table.insert(v276, value65.Name)
                                              end
                                            end

                                            table.sort(v276)
                                            return v276
                                          end

                                          v136 = changeBodyColor

                                          function f34(p95)
                                            if not wear or not tonumber(p95) then
                                              f2("Remote de roupas indisponivel nesta versao do jogo.")
                                              return false
                                            else
                                              local v277, v278 = pcall(function()
                                                wear:InvokeServer(tonumber(p95))
                                              end)

                                              if not v277 then
                                                warn("Night Hub Avatar - Wear: "
                                                  .. tostring(v278))

                                                f2("Nao foi possivel aplicar esse item.")
                                                return false
                                              end

                                              return true
                                            end
                                          end

                                          tab:AddSection({ "Copy Outfit / Avatar" })

                                          escolherPlayerAddDropdown = tab:AddDropdown({
                                            Name = "Escolher Player",
                                            Options = f33(),
                                            Callback = function(value66) v135 = value66 end,
                                          })

                                          tab:AddButton({
                                            Name = "Atualizar Lista",
                                            Callback = function()
                                              if not escolherPlayerAddDropdown then
                                                return
                                              end

                                              local v279 = f33()

                                              pcall(function()
                                                escolherPlayerAddDropdown:Set(v279)
                                              end)

                                              if v135 and not players:FindFirstChild(v135) then
                                                v135 = nil

                                                pcall(function()
                                                  escolherPlayerAddDropdown:Set("")
                                                end)
                                              end

                                              f2("Lista de jogadores atualizada!")
                                            end,
                                          })

                                          tab:AddButton({
                                            Name = "Copiar Avatar",
                                            Callback = function()
                                              local findFirstChild19 = v135
                                                and players:FindFirstChild(v135)

                                              local v280 = f32(localPlayer)
                                              local v281 = f32(findFirstChild19)

                                              if not (v280 and v281 and findFirstChild19
                                                and findFirstChild19.Character) then
                                                f2("Escolha um jogador valido que esteja na partida.")
                                                return
                                              end

                                              if not (wear and changeCharacterBody) then
                                                f2("Os recursos de avatar do Brookhaven nao estao disponiveis.")
                                                return
                                              end

                                              task.spawn(function()
                                                local v282, v283 = pcall(function()
                                                  local getAppliedDescription = v280:GetAppliedDescription()
                                                  local getAppliedDescription2 = v281:GetAppliedDescription()

                                                  for index55, value67 in ipairs(getAppliedDescription:GetAccessories(true)) do
                                                    local assetId = value67.AssetId
                                                      and tonumber(value67.AssetId)

                                                    if assetId then
                                                      wear:InvokeServer(assetId)
                                                      task.wait(0.15)
                                                    end
                                                  end

                                                  for index56, value68 in ipairs({
                                                    getAppliedDescription.Shirt,
                                                    getAppliedDescription.Pants,
                                                    getAppliedDescription.Face,
                                                  }) do
                                                    local v284 = tonumber(value68)

                                                    if v284 and v284 > 0 then
                                                      wear:InvokeServer(v284)
                                                      task.wait(0.15)
                                                    end
                                                  end

                                                  changeCharacterBody:InvokeServer({
                                                    tonumber(getAppliedDescription2.Torso) or 0,
                                                    tonumber(getAppliedDescription2.RightArm)
                                                      or 0,
                                                    tonumber(getAppliedDescription2.LeftArm)
                                                      or 0,
                                                    tonumber(getAppliedDescription2.RightLeg)
                                                      or 0,
                                                    tonumber(getAppliedDescription2.LeftLeg)
                                                      or 0,
                                                    tonumber(getAppliedDescription2.Head) or 0,
                                                  })

                                                  task.wait(0.35)

                                                  for index57, value69 in ipairs({
                                                    getAppliedDescription2.Shirt,
                                                    getAppliedDescription2.Pants,
                                                    getAppliedDescription2.Face,
                                                  }) do
                                                    local v285 = tonumber(value69)

                                                    if v285 and v285 > 0 then
                                                      wear:InvokeServer(v285)
                                                      task.wait(0.2)
                                                    end
                                                  end

                                                  for index58, value70 in ipairs(getAppliedDescription2:GetAccessories(true)) do
                                                    local assetId2 = value70.AssetId
                                                      and tonumber(value70.AssetId)

                                                    if assetId2 then
                                                      wear:InvokeServer(assetId2)
                                                      task.wait(0.2)
                                                    end
                                                  end

                                                  local bodyColors = findFirstChild19.Character:FindFirstChild("Body Colors")

                                                  if bodyColors and v136 then
                                                    v136:FireServer(tostring(bodyColors.HeadColor))
                                                    task.wait(0.2)
                                                  end

                                                  local v286 = tonumber(getAppliedDescription2.IdleAnimation)

                                                  if v286 and v286 > 0 then
                                                    wear:InvokeServer(v286)
                                                  end
                                                end)

                                                if v282 then
                                                  f2("Copia de avatar enviada ao Brookhaven!")
                                                else
                                                  warn("Night Hub Avatar - Copy Avatar: "
                                                    .. tostring(v283))

                                                  f2("A copia falhou; o jogo pode ter alterado os remotes.")
                                                end
                                              end)
                                            end,
                                          })

                                          tab:AddSection({ "Skins Rápidas" })

                                          local function f93(name2, p96)
                                            tab:AddButton({
                                              Name = name2,
                                              Callback = function() f34(p96) end,
                                            })
                                          end

                                          f93("Sem Cabeça", 134082579)
                                          f93("Sem Perna 1", 115656762149030)
                                          f93("Sem Perna 2", 93177286821086)
                                          f93("Fada 1", 226189871)
                                          f93("Fada 2", 150381051)
                                          f93("Fada 3", 141742418)
                                          f93("Fada 4", 128217885)
                                          f93("Asa de Anjo", 192557913)
                                          f93("Abóbora", 132809431)
                                          f93("Chapéu", 305888394)
                                          f93("Pombo", 134936622364540)
                                          f93("Pé Gigante 1", 140311311736300)
                                          f93("Pé Gigante 2", 94880807456770)
                                          f93("Unhas Grandes", 135726095366567)
                                          f93("Mãos Grandes", 12725518393)

                                          local function f94(p97, p98)
                                            tab:AddButton({
                                              Name = p97,
                                              Callback = function()
                                                task.spawn(function()
                                                  local count8 = 0

                                                  for index59, value71 in ipairs(p98) do
                                                    if f34(value71) then
                                                      count8 = count8 + 1
                                                    end

                                                    task.wait(0.15)
                                                  end

                                                  f2(p97 .. ": " .. tostring(count8) .. "/"
                                                    .. tostring(#p98) .. " itens enviados.")
                                                end)
                                              end,
                                            })
                                          end

                                          tab:AddSection({ "Pacotes de Skins" })

                                          f94("Black Doctor", {
                                            134917317332600, 76104684961073, 113280776217720,
                                            12134501285, 88423188570127, 94604639662776,
                                            134022922877140, 100316015179750, 11743311601,
                                            80195816516327, 2510235063,
                                          })

                                          f94("Goner", {
                                            11274394350, 17822749561, 17812417356, 17812415139,
                                            17771175724, 17822722698, 17772174303, 17770317484,
                                            892268340, 892267099, 2510236649,
                                          })

                                          tab5:AddSection({ "Seleção de Item Tool" })

                                          tab5:AddDropdown({
                                            Name = "Ferramentas do Brookhaven",
                                            Options = options,
                                            Default = "FloorCushion",
                                            Callback = function(value72) v55 = value72 end,
                                          })

                                          tab5:AddSection({ "Executar Ação" })

                                          tab5:AddButton({
                                            Name = "Give Tool",
                                            Callback = function() f13() end,
                                          })

                                          carrosSpawnadosAddDropdown = nil
                                          tab6:AddSection({ "Seleção de Veículo" })

                                          carrosSpawnadosAddDropdown = tab6:AddDropdown({
                                            Name = "Carros Spawnados",
                                            Options = v27.ObterListaDeCarrosSpawnados(),
                                            Default = v27.ObterListaDeCarrosSpawnados()[1],
                                            Callback = function(value73)
                                              carrosSpawnados = value73
                                            end,
                                          })

                                          tab6:AddButton({
                                            Name = "Atualizar Lista de Carros",
                                            Callback = function()
                                              carrosSpawnadosAddDropdown:Set(v27.ObterListaDeCarrosSpawnados())
                                              f2("Lista de veículos atualizada!")
                                            end,
                                          })

                                          tab6:AddSection({ "Ações de Veículo Único" })

                                          tab6:AddButton({
                                            Name = "Bring Car",
                                            Callback = function() f14(carrosSpawnados) end,
                                          })

                                          tab6:AddButton({
                                            Name = "Delete Car",
                                            Callback = function() f15(carrosSpawnados) end,
                                          })

                                          tab6:AddButton({
                                            Name = "Fling Car",
                                            Callback = function() f16(carrosSpawnados) end,
                                          })

                                          tab6:AddSection({ "Ações em Massa (All)" })

                                          tab6:AddButton({
                                            Name = "Bring Car All",
                                            Callback = function() f17() end,
                                          })

                                          tab6:AddButton({
                                            Name = "Delete Car All",
                                            Callback = function() f18() end,
                                          })

                                          tab6:AddButton({
                                            Name = "Fling Car All",
                                            Callback = function() f19() end,
                                          })

                                          tab8:AddSection({ "RGB Nome + Bio (Spectra)" })

                                          findFirstChild17 = replicatedStorage:FindFirstChild("RE")
                                            and replicatedStorage.RE:FindFirstChild("1RPNam1eColo1r")

                                          findFirstChild18 = replicatedStorage:FindFirstChild("RE")
                                            and replicatedStorage.RE:FindFirstChild("1RPNam1eTex1t")

                                          v137 = false
                                          v138 = 0.25
                                          v139 = ""
                                          v140 = ""
                                          v141 = false
                                          v142 = false
                                          v143 = 30
                                          v144 = 30

                                          v145 = {
                                            Color3.fromRGB(255, 0, 4),
                                            Color3.fromRGB(255, 0, 69),
                                            Color3.fromRGB(255, 0, 110),
                                            Color3.fromRGB(255, 0, 147),
                                            Color3.fromRGB(247, 0, 255),
                                            Color3.fromRGB(176, 18, 255),
                                            Color3.fromRGB(112, 8, 255),
                                            Color3.fromRGB(0, 48, 255),
                                            Color3.fromRGB(0, 110, 255),
                                            Color3.fromRGB(10, 226, 255),
                                            Color3.fromRGB(33, 255, 224),
                                            Color3.fromRGB(28, 255, 171),
                                            Color3.fromRGB(18, 255, 120),
                                            Color3.fromRGB(76, 255, 20),
                                            Color3.fromRGB(161, 255, 13),
                                            Color3.fromRGB(247, 255, 0),
                                            Color3.fromRGB(255, 201, 0),
                                            Color3.fromRGB(255, 128, 0),
                                          }

                                          function f68()
                                            task.spawn(function()
                                              while v137 and v34 do
                                                for index60, value74 in ipairs(v145) do
                                                  local v287 = value74

                                                  if not v137 or not v34 then
                                                    break
                                                  elseif findFirstChild17 then
                                                    pcall(function()
                                                      findFirstChild17:FireServer(
                                                        "PickingRPNameColor", v287
                                                      )

                                                      findFirstChild17:FireServer(
                                                        "PickingRPBioColor", v287
                                                      )
                                                    end)

                                                    task.wait(v138)
                                                  else
                                                    f2("Remote RGB do Brookhaven indisponível.")
                                                    v137 = false
                                                    return
                                                  end
                                                end
                                              end
                                            end)
                                          end

                                          tab8:AddToggle({
                                            Name = "RGB Nome + Bio",
                                            Default = false,
                                            Callback = function(value75)
                                              v137 = value75

                                              if value75 then
                                                f68()
                                              end
                                            end,
                                          })

                                          tab8:AddSlider({
                                            Name = "Velocidade RGB",
                                            Min = 1,
                                            Max = 60,
                                            Default = 4,
                                            Callback = function(value76)
                                              v138 = math.clamp(1 / value76, 0.08, 1)
                                            end,
                                          })

                                          tab8:AddSection({ "RP Name / RP Bio animados" })

                                          tab8:AddTextBox({
                                            Name = "RP Name Texto",
                                            Placeholder = "Digite o RP Name (máx. 20 caracteres)",
                                            Callback = function(value77)
                                              local v288 = tostring
                                              v139 = string.sub(v288(value77 or ""), 1, 20)
                                            end,
                                          })

                                          tab8:AddSlider({
                                            Name = "Velocidade RP Name",
                                            Min = 1,
                                            Max = 60,
                                            Default = 30,
                                            Callback = function(value78) v143 = value78 end,
                                          })

                                          tab8:AddToggle({
                                            Name = "RP Name ON / OFF",
                                            Default = false,
                                            Callback = function(value79)
                                              v141 = value79

                                              if not value79 then
                                                return
                                              elseif not findFirstChild18 then
                                                v141 = false
                                                f2("Remote de RP Name indisponível.")
                                                return
                                              else
                                                if v139 == "" then
                                                  v141 = false
                                                  f2("Digite o RP Name antes de ativar.")
                                                  return
                                                end

                                                task.spawn(function()
                                                  while v141 and v34 do
                                                    local v289 = #v139
                                                    local count9 = 0

                                                    while true do
                                                      count9 = 1 + count9

                                                      if not (count9 <= v289) then
                                                        break
                                                      end

                                                      local v290 = count9

                                                      if not v141 or not v34 then
                                                        return
                                                      end

                                                      pcall(function()
                                                        findFirstChild18:FireServer("RolePlayName", string.sub(
                                                          v139, 1, v290
                                                        ))
                                                      end)

                                                      task.wait(math.clamp(0.02
                                                        + (60 - v143) * 0.003, 0.08, 0.2))
                                                    end

                                                    task.wait(0.5)
                                                    local v291 = #v139 - 1 - -1

                                                    while true do
                                                      v291 = -1 + v291

                                                      if not (0 <= v291 or false) then
                                                        break
                                                      end

                                                      local v292 = v291

                                                      if not v141 or not v34 then
                                                        return
                                                      end

                                                      pcall(function()
                                                        findFirstChild18:FireServer("RolePlayName", string.sub(
                                                          v139, 1, v292
                                                        ))
                                                      end)

                                                      task.wait(math.clamp(0.02
                                                        + (60 - v143) * 0.003, 0.08, 0.2))
                                                    end

                                                    task.wait(0.5)
                                                  end
                                                end)

                                                return
                                              end
                                            end,
                                          })

                                          tab8:AddTextBox({
                                            Name = "RP Bio Texto",
                                            Placeholder = "Digite a RP Bio (máx. 30 caracteres)",
                                            Callback = function(value80)
                                              v140 = string.sub(tostring(value80 or ""), 1, 30)
                                            end,
                                          })

                                          tab8:AddSlider({
                                            Name = "Velocidade RP Bio",
                                            Min = 1,
                                            Max = 60,
                                            Default = 30,
                                            Callback = function(value81) v144 = value81 end,
                                          })

                                          tab8:AddToggle({
                                            Name = "RP Bio ON / OFF",
                                            Default = false,
                                            Callback = function(value82)
                                              v142 = value82

                                              if not value82 then
                                                return
                                              elseif not findFirstChild18 then
                                                v142 = false
                                                f2("Remote de RP Bio indisponível.")
                                                return
                                              else
                                                if v140 == "" then
                                                  v142 = false
                                                  f2("Digite a RP Bio antes de ativar.")
                                                  return
                                                end

                                                task.spawn(function()
                                                  while v142 and v34 do
                                                    local v293 = #v140
                                                    local count10 = 0

                                                    while true do
                                                      count10 = 1 + count10

                                                      if not (v293 >= count10) then
                                                        break
                                                      end

                                                      local v294 = count10

                                                      if not v142 or not v34 then
                                                        return
                                                      end

                                                      pcall(function()
                                                        findFirstChild18:FireServer("RolePlayBio", string.sub(
                                                          v140, 1, v294
                                                        ))
                                                      end)

                                                      task.wait(math.clamp(0.02
                                                        + (60 - v144) * 0.003, 0.08, 0.2))
                                                    end

                                                    task.wait(0.5)

                                                    for m = #v140 - 1, 0, -1 do
                                                      local v295 = m

                                                      if not v142 or not v34 then
                                                        return
                                                      end

                                                      pcall(function()
                                                        findFirstChild18:FireServer("RolePlayBio", string.sub(
                                                          v140, 1, v295
                                                        ))
                                                      end)

                                                      task.wait(math.clamp(0.02
                                                        + (60 - v144) * 0.003, 0.08, 0.2))
                                                    end

                                                    task.wait(0.5)
                                                  end
                                                end)

                                                return
                                              end
                                            end,
                                          })

                                          tab9:AddSection({ "Desempenho local" })
                                          qualityLevel = nil

                                          tab9:AddToggle({
                                            Name = "Modo desempenho (local)",
                                            Default = false,
                                            Callback = function(value83)
                                              pcall(function()
                                                if value83 then
                                                  if not qualityLevel then
                                                    qualityLevel = settings().Rendering.QualityLevel
                                                  end

                                                  settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                                                  f2("Modo desempenho local ativado.")
                                                else
                                                  if qualityLevel then
                                                    settings().Rendering.QualityLevel = qualityLevel
                                                    qualityLevel = nil
                                                  end

                                                  f2("Qualidade gráfica restaurada.")
                                                end
                                              end)
                                            end,
                                          })

                                          tab9:AddButton({
                                            Name = "Restaurar qualidade gráfica",
                                            Callback = function()
                                              pcall(function()
                                                if qualityLevel then
                                                  settings().Rendering.QualityLevel = qualityLevel
                                                  qualityLevel = nil
                                                end

                                                f2("Qualidade gráfica restaurada.")
                                              end)
                                            end,
                                          })

                                          tab9:AddButton({
                                            Name = "Verificar desempenho local",
                                            Callback = function()
                                              local v296 = os.clock()
                                              local count11 = 0

                                              local connect7 = runService.RenderStepped:Connect(function()
                                                count11 = count11 + 1
                                              end)

                                              task.wait(1)

                                              if connect7 then
                                                connect7:Disconnect()
                                              end

                                              local v297 = os.clock()
                                              local v298 = math.max(v297 - v296, 0.1)

                                              f2("FPS local aproximado: "
                                                .. tostring((math.floor(count11 / v298))))
                                            end,
                                          })

                                          tab9:AddSection({ "Informações" })

                                          tab9:AddButton({
                                            Name = "Sobre esta aba",
                                            Callback = function()
                                              f2("Recursos locais de desempenho. Não força lag nem derruba o servidor.")
                                            end,
                                          })

                                          infoTab:AddDiscordInvite({
                                            Name = "Moon Community",
                                            Description = "Entre no nosso servidor do Discord!",
                                            Logo = "rbxassetid://81176038358663",
                                            Invite = "https://discord.gg/HyhRbUtr2",
                                          })

                                          color3 = Color3.fromRGB(140, 60, 255)

                                          function f35(p99)
                                            return p99.B > 0.35 and p99.B > p99.R * 1.25
                                              and p99.B > p99.G * 1.1
                                          end

                                          local function f95()
                                            local v299 = {}

                                            pcall(function()
                                              local v300 = game
                                              table.insert(v299, v300:GetService("CoreGui"))
                                            end)

                                            pcall(function()
                                              table.insert(
                                                v299,
                                                localPlayer:FindFirstChildOfClass("PlayerGui")
                                              )
                                            end)

                                            pcall(function()
                                              if gethui then
                                                table.insert(v299, gethui())
                                              end
                                            end)

                                            for index61, value84 in ipairs(v299) do
                                              local v301 = value84

                                              pcall(function()
                                                for index62, value85 in ipairs(v301:GetDescendants()) do
                                                  if value85:IsA("TextLabel")
                                                    and value85.Text == "Moon Community" then
                                                    local option = value85:FindFirstAncestor("Option")

                                                    local parent8 = option

                                                    parent8 = option
                                                      or value85.Parent
                                                        and value85.Parent.Parent
                                                      or value85.Parent

                                                    if parent8 then
                                                      for index63, value86 in ipairs(parent8:GetDescendants()) do
                                                        if value86:IsA("TextButton")
                                                          or value86:IsA("TextLabel")
                                                          or value86:IsA("TextBox") then
                                                          local v302 = string.lower(tostring(value86.Text))

                                                          if v302 == "join" then
                                                            local parent9 = value86

                                                            if value86.BackgroundTransparency
                                                                >= 1
                                                              and value86.Parent
                                                              and value86.Parent:IsA("GuiObject") then
                                                              parent9 = value86.Parent
                                                            end

                                                            parent9.BackgroundColor3 = color3
                                                            parent9.BackgroundTransparency = 0

                                                            for index64, value87 in ipairs(parent9:GetChildren()) do
                                                              if value87:IsA("UIStroke") then
                                                                value87.Color = color3
                                                              end
                                                            end
                                                          end

                                                          if string.find(
                                                            v302, "discord.gg", 1, true
                                                          ) or string.find(
                                                            v302, "rjsjxtds8", 1, true
                                                          ) or f35(value86.TextColor3) then
                                                            value86.TextColor3 = color3
                                                          end
                                                        end

                                                        if value86:IsA("UIStroke")
                                                          and f35(value86.Color) then
                                                          value86.Color = color3
                                                        end

                                                        if value86:IsA("Frame")
                                                          and value86.BackgroundTransparency < 1
                                                          and f35(value86.BackgroundColor3) then
                                                          value86.BackgroundColor3 = color3
                                                        end
                                                      end
                                                    end
                                                  end
                                                end
                                              end)
                                            end
                                          end

                                          f95()

                                          task.delay(0.5, f95)
                                          task.delay(1.5, f95)

                                          infoTab:AddSection({ "Desenvolvedores" })

                                          infoTab:AddButton({
                                            Name = "Nickz",
                                            Callback = function() end,
                                          })

                                          infoTab:AddButton({
                                            Name = "Sr_mysteryz",
                                            Callback = function() end,
                                          })

                                          infoTab:AddSection({ "Ajudantes" })

                                          infoTab:AddButton({
                                            Name = "Wota",
                                            Callback = function() end,
                                          })

                                          infoTab:AddSection({ "Criadores de conteúdo" })

                                          infoTab:AddButton({
                                            Name = "Th",
                                            Callback = function() end,
                                          })

                                          infoTab:AddButton({
                                            Name = "LostSoul4044",
                                            Callback = function() end,
                                          })

                                          infoTab:AddButton({
                                            Name = "souolimao",
                                            Callback = function() end,
                                          })

                                          infoTab:AddButton({
                                            Name = "Void",
                                            Callback = function() end,
                                          })

                                          infoTab:AddButton({
                                            Name = "Nao_souNICK",
                                            Callback = function() end,
                                          })

                                          infoTab:AddSection({ "Sistema" })

                                          infoTab:AddButton({
                                            Name = "Executor: " .. v27.ObterExecutor(),
                                            Callback = function() end,
                                          })

                                          infoTab:AddButton({
                                            Name = "Jogador: " .. localPlayer.Name,
                                            Callback = function() end,
                                          })

                                          v146 = {
                                            { Name = "Yamete Kudasai", ID = 108494476595030 },
                                            { Name = "Gritinho", ID = 5710016194 },
                                            {
                                              Name = "Jumpscare Horroroso",
                                              ID = 85435253347146,
                                            },
                                            { Name = "Áudio Alto", ID = 6855150757 },
                                            { Name = "Ruído", ID = 120034877160791 },
                                            { Name = "Jumpscare 2", ID = 110637995610530 },
                                            {
                                              Name = "Risada Da Bruxa Minecraft",
                                              ID = 116214940486090,
                                            },
                                            { Name = "The Boiled One", ID = 137177653817621 },
                                            {
                                              Name = "Deitei Um Ave Maria Doido",
                                              ID = 128669424001766,
                                            },
                                            { Name = "Mandrake Detected", ID = 9068077052 },
                                            { Name = "Aaaaaaaaa", ID = 80156405968805 },
                                            { Name = "AAAHHHH", ID = 9084006093 },
                                            { Name = "amongus", ID = 6651571134 },
                                            { Name = "Sus", ID = 6701126635 },
                                            { Name = "Gritao AAAAAAAAA", ID = 5853668794 },
                                            { Name = "UHHHHH COFFCOFF", ID = 7056720271 },
                                            { Name = "SUS", ID = 7153419575 },
                                            { Name = "Sonic.exe", ID = 2496367477 },
                                            { Name = "Tubers93 1", ID = 270145703 },
                                            { Name = "Tubers93 2", ID = 18131809532 },
                                            { Name = "John's Laugh", ID = 130759239 },
                                            { Name = "Nao sei KKKK", ID = 6549021381 },
                                            { Name = "Grito", ID = 80156405968805 },
                                            { Name = "audio estranho", ID = 7705506391 },
                                            { Name = "AAAH", ID = 7772283448 },
                                            { Name = "Gay, gay", ID = 18786647417 },
                                            { Name = "Bat Hit", ID = 7129073354 },
                                            { Name = "Nuclear Siren", ID = 675587093 },
                                            { Name = "Sem ideia de CHAOS KK", ID = 7520729342 },
                                            { Name = "Grito 2", ID = 91412024101709 },
                                            { Name = "Estora tímpano", ID = 268116333 },
                                            {
                                              Name = "[ Content Deleted ]",
                                              ID = 106835463235570,
                                            },
                                            { Name = "Toma Jack", ID = 132603645477540 },
                                            { Name = "Pede ifood pede", ID = 133843750864059 },
                                            { Name = "I Ghost The down", ID = 84663543883498 },
                                            {
                                              Name = "Compre OnLine Na shoope",
                                              ID = 8747441609,
                                            },
                                            { Name = "Uh Que Nojo", ID = 103440368630270 },
                                            {
                                              Name = "Sai dai Lava Prato",
                                              ID = 101232400175830,
                                            },
                                            {
                                              Name = "Seloko num compensa",
                                              ID = 78442476709262,
                                            },
                                            {
                                              Name = "(NEW) Chimpanzini Bananini Funk",
                                              ID = 137148228908680,
                                            },
                                            {
                                              Name = "(NEW) Candyland - Tobu",
                                              ID = 118939739460630,
                                            },
                                            {
                                              Name = "(NEW) Meme do Dom pollo What the hell",
                                              ID = 100656590080700,
                                            },
                                            {
                                              Name = "(NEW) não to entendendo nd meme estourado",
                                              ID = 7962533987,
                                            },
                                          }

                                          id = v146[1].ID
                                          looped = false

                                          nightHubLocalAudio = Instance.new("Sound")
                                          nightHubLocalAudio.Name = "NightHub_LocalAudio"
                                          nightHubLocalAudio.Volume = 0.7
                                          nightHubLocalAudio.Looped = false
                                          nightHubLocalAudio.Parent = soundService

                                          local v303 = {}

                                          for index65, value88 in ipairs(v146) do
                                            table.insert(v303, value88.Name)
                                          end

                                          tab13:AddSection({ "Biblioteca de áudios" })

                                          tab13:AddTextBox({
                                            Name = "Insira o ID do Áudio ou Música",
                                            Description = "Digite um ID válido do Roblox",
                                            PlaceholderText = "ID do áudio",
                                            Callback = function(value89)
                                              local v304 = tonumber(value89)

                                              if v304 and v304 > 0 then
                                                id = math.floor(v304)
                                              else
                                                f2("ID de áudio inválido!")
                                              end
                                            end,
                                          })

                                          tab13:AddDropdown({
                                            Name = "Selecione o Áudio",
                                            Description = "Escolha um áudio da lista do Chaos Hub",
                                            Options = v303,
                                            Default = v303[1],
                                            Callback = function(value90)
                                              for index66, value91 in ipairs(v146) do
                                                if value91.Name == value90 then
                                                  id = value91.ID
                                                  break
                                                end
                                              end
                                            end,
                                          })

                                          function f69()
                                            if not id then
                                              f2("Selecione ou informe um ID de áudio!")
                                              return
                                            end

                                            pcall(function()
                                              nightHubLocalAudio:Stop()

                                              nightHubLocalAudio.SoundId = "rbxassetid://"
                                                .. tostring(id)

                                              nightHubLocalAudio.TimePosition = 0
                                              nightHubLocalAudio.Looped = looped
                                              nightHubLocalAudio:Play()
                                            end)
                                          end

                                          tab13:AddSection({ "Reprodução" })

                                          tab13:AddButton({
                                            Name = "Tocar Áudio",
                                            Callback = function() f69() end,
                                          })

                                          tab13:AddButton({
                                            Name = "Parar Áudio",
                                            Callback = function()
                                              looped = false
                                              nightHubLocalAudio.Looped = false
                                              nightHubLocalAudio:Stop()
                                            end,
                                          })

                                          tab13:AddToggle({
                                            Name = "Loop de Áudio",
                                            Default = false,
                                            Callback = function(value92)
                                              looped = value92
                                              nightHubLocalAudio.Looped = value92

                                              if value92 and not nightHubLocalAudio.IsPlaying then
                                                f69()
                                              end
                                            end,
                                          })

                                          function f70(p100)
                                            local re6 = replicatedStorage:FindFirstChild("RE")

                                            if not re6 then
                                              f2("Sistema de música do Brookhaven indisponível.")
                                              return
                                            end

                                            local v305 = tostring(p100 or "")

                                            for index67, value93 in ipairs({
                                              {
                                                remote = "PlayerToolEvent",
                                                action = "ToolMusicText",
                                              },
                                              {
                                                remote = "1Player1sHous1e",
                                                action = "PickHouseMusicText",
                                              },
                                              {
                                                remote = "1Player1sCa1r",
                                                action = "PickingCarMusicText",
                                              },
                                              {
                                                remote = "1NoMoto1rVehicle1s",
                                                action = "PickingScooterMusicText",
                                              },
                                            }) do
                                              local v306 = value93
                                              local findFirstChild20 = re6:FindFirstChild(v306.remote)

                                              if findFirstChild20
                                                and findFirstChild20:IsA("RemoteEvent") then
                                                pcall(function()
                                                  findFirstChild20:FireServer(v306.action, v305)
                                                end)
                                              end
                                            end
                                          end

                                          tab2:AddSection({ "Música do Brookhaven" })

                                          tab2:AddTextBox({
                                            Name = "ID da música",
                                            Description = "Digite o ID para enviar ao rádio, casa, carro e scooter",
                                            PlaceholderText = "ID da música",
                                            Callback = function(value94)
                                              local v307 = tonumber(value94)

                                              if v307 and v307 > 0 then
                                                f70(tostring(math.floor(v307)))
                                              elseif value94 and value94 ~= "" then
                                                f2("ID de música inválido!")
                                              end
                                            end,
                                          })

                                          tab2:AddSection({ "Biblioteca" })

                                          local function f96(name3, p101, p102)
                                            local v308 = {}
                                            local v309 = {}

                                            for key4, value95 in pairs(p101) do
                                              for index68, value96 in ipairs(value95) do
                                                if value96.name ~= "" then
                                                  table.insert(v308, value96.name)

                                                  v309[value96.name] = {
                                                    id = value96.id,
                                                    category = key4,
                                                  }
                                                end
                                              end
                                            end

                                            local function f97(p103)
                                              f70(tostring(p103))
                                            end

                                            tab2:AddDropdown({
                                              Name = name3,
                                              Description = "all",
                                              Default = v308[1] or p102,
                                              Multi = false,
                                              Options = v308,
                                              Callback = function(value97)
                                                if not (value97 and v309[value97]) then
                                                  return
                                                end

                                                local id2 = v309[value97].id

                                                if id2 and id2 ~= "" and id2 ~= "4354908569" then
                                                  f97(id2)
                                                end
                                              end,
                                            })
                                          end

                                          f96("Forró", {
                                            forro = {
                                              {
                                                name = "forró ja cansou",
                                                id = "74812784884330",
                                              },
                                              {
                                                name = "lenbro ate hoje",
                                                id = "71531533552899",
                                              },
                                              { name = "escolha certa", id = "107088620814881" },
                                              {
                                                name = "forró da rezenha",
                                                id = "120973520531216",
                                              },
                                              { name = "forró dudu", id = "74404168179733" },
                                              {
                                                name = "forró sao joao",
                                                id = "106364874935196",
                                              },
                                              {
                                                name = "forró engraçado paia",
                                                id = "76524290482399",
                                              },
                                              {
                                                name = "100% forro vaquejada",
                                                id = "92295159623916",
                                              },
                                              {
                                                name = "PASTOR MIRIM E A LÍNGUA DOS ANJOS",
                                                id = "71153532555470",
                                              },
                                              {
                                                name = "PARA NÃO ESQUECER QUEM SOMOS",
                                                id = "88937498361674",
                                              },
                                              { name = "Uno zero", id = "112959083808887" },
                                              {
                                                name = "Iate do neymar",
                                                id = "135738534706063",
                                              },
                                              {
                                                name = "Batidao na aldeia",
                                                id = "79953696595578",
                                              },
                                              { name = "", id = "" }, { name = "", id = "" },
                                            },
                                          }, "Option 1")

                                          f96("Músicas e Memes Aleatório", {
                                            forro = {
                                              {
                                                name = "ANXIETY (Amapiano Re-fix)",
                                                id = "101483901475189",
                                              },
                                              {
                                                name = "Meu corpo, minhas regras",
                                                id = "127587901595282",
                                              },
                                              { name = "$$$$gg$$$$gg", id = "137471775091253" },
                                              {
                                                name = "Megalovania but its only the melodies",
                                                id = "104500091160463",
                                              },
                                              {
                                                name = "androphono strikes back",
                                                id = "78312089943968",
                                              },
                                              { name = "Bamm Bamm", id = "128730685516895" },
                                              { name = "chupa cabra", id = "132890273173295" },
                                              { name = "longe de mais", id = "124478512057763" },
                                              {
                                                name = "Garoto de Copacabana",
                                                id = "135648634110254",
                                              },
                                              { name = "CELL!", id = "117634275895085" },
                                              {
                                                name = "Boa vibe em Ubatuba",
                                                id = "139059061493558",
                                              },
                                              { name = "SLIP AWAY", id = "126152928520174" },
                                              {
                                                name = "Alone in Motion",
                                                id = "122379348696948",
                                              },
                                              { name = "Fade Away", id = "81002139735874" },
                                              {
                                                name = "Wounds & Wishes",
                                                id = "109347979566607",
                                              },
                                              {
                                                name = "Ascensão do Monarca",
                                                id = "101864243033211",
                                              },
                                              { name = "carro do ovo", id = "3148329638" },
                                              {
                                                name = "ingles bus (fling ou kill bus)",
                                                id = "123268013026823",
                                              },
                                              {
                                                name = "MIKU MIKU HATSUNE",
                                                id = "112783541496955",
                                              },
                                              {
                                                name = "Five Nights at Freddy's",
                                                id = "110733765539890",
                                              },
                                              { name = "Rat Dance", id = "133496635668044" },
                                              {
                                                name = "Escalando a Seleção Brasileira para a Copa",
                                                id = "116546457407236",
                                              },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" },
                                            },
                                          }, "Option 1")

                                          f96("Funk", {
                                            Funk = {
                                              {
                                                name = "fuga na viatura",
                                                id = "131891110268352",
                                              },
                                              {
                                                name = "funkphonk fumando verde",
                                                id = "112143944982807",
                                              },
                                              { name = "cauma xmara", id = "95664293972405" },
                                              {
                                                name = "que que sharke",
                                                id = "129546408528391",
                                              },
                                              {
                                                name = "Il Cacto Hipopotamo FUNK",
                                                id = "104491656009142",
                                              },
                                              {
                                                name = "Espressora Signora FUNK",
                                                id = "123394392737234",
                                              },
                                              {
                                                name = "trippi troop funk",
                                                id = "73049389767013",
                                              },
                                              {
                                                name = "bombini funkphonk",
                                                id = "88814770244609",
                                              },
                                              { name = "pre treino", id = "136869502216760" },
                                              { name = "CVRL", id = "124244582950595" },
                                              {
                                                name = "batida Brega Violino (Beat Brega Funk)",
                                                id = "99399643204701",
                                              },
                                              {
                                                name = "Dança do Canguru (Pke Gaz1nh)",
                                                id = "86876136192157",
                                              },
                                              {
                                                name = "espere 30segundos!! Ondas sonoras",
                                                id = "127757321382838",
                                              },
                                              {
                                                name = "MONTAGEM ARABIANA (Pke Gaz1nh)",
                                                id = "78076624091098",
                                              },
                                              {
                                                name = "Manda o papo (NGI)",
                                                id = "132642647937688",
                                              },
                                              { name = "Viver bem", id = "82805460494325" },
                                              {
                                                name = "Faixa estronda",
                                                id = "121187736532042",
                                              },
                                              { name = "Ritmo Pixelado", id = "93928823862203" },
                                              { name = "Viagem Sonora", id = "79349174602261" },
                                              {
                                                name = "Melodia Virtual",
                                                id = "139147474886402",
                                              },
                                              { name = "Melodia Serena", id = "97011217688307" },
                                              {
                                                name = "TUNG TUNG TUNG TUNG SAHUR PHONK BRASILEIRO",
                                                id = "120353876640055",
                                              },
                                              { name = "crazy-lol", id = "106958630419629" },
                                              { name = "V7", id = "80348640826643" },
                                              { name = "UIUAH", id = "82894376737849" },
                                              { name = "meta ritmo", id = "110091098283354" },
                                              {
                                                name = "CAPPUCCINO ASSASSINO (SPEDUP)",
                                                id = "132733033157915",
                                              },
                                              { name = "haha (NGI)", id = "122114766584918" },
                                              { name = "DO PO", id = "114207745067816" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                            },
                                          }, "Option 1")

                                          f96("Phonk", {
                                            phonk = {
                                              { name = "wyles", id = "85385155970460" },
                                              { name = "phonk kawai", id = "91502410121438" },
                                              { name = "tatiu wim", id = "122871512353520" },
                                              { name = "phonk1", id = "77501611905348" },
                                              { name = "phonk2", id = "126887144190812" },
                                              { name = "phonk osadia", id = "88033569921555" },
                                              {
                                                name = "relaionamento sem crush",
                                                id = "105832154444494",
                                              },
                                              { name = "phonk3", id = "90323407842935" },
                                              { name = "phonk4", id = "115016589376700" },
                                              { name = "phonk5", id = "118740708757685" },
                                              { name = "phonk6", id = "139435437308948" },
                                              {
                                                name = "phonk chapaquente",
                                                id = "109189438638906",
                                              },
                                              { name = "phonk rajada", id = "105126065014034" },
                                              { name = "rede globo", id = "138487820505005" },
                                              { name = "phonk indiano", id = "87968531262747" },
                                              { name = "vapo do vapo", id = "106317184644394" },
                                              { name = "tutatatutata", id = "112068892721408" },
                                              { name = "phonk slower", id = "122852029094656" },
                                              { name = "phonk9", id = "91760524161503" },
                                              { name = "phonk10", id = "73140398421340" },
                                              { name = "phonk11", id = "137962454483542" },
                                              { name = "phonk12", id = "84733736048142" },
                                              { name = "phonk13", id = "106322173003761" },
                                              { name = "phonk14", id = "94604796823780" },
                                              { name = "phonk15", id = "118063577904953" },
                                              { name = "phonk16", id = "115567432786512" },
                                              { name = "phonk toq", id = "71304501822029" },
                                              { name = "phonk hey", id = "132218979961283" },
                                              { name = "phonk17", id = "102708912256857" },
                                              { name = "phonk18", id = "140642559093189" },
                                              { name = "phonk neve", id = "13530439660" },
                                              { name = "phonk19", id = "87863924786534" },
                                              { name = "phonk20", id = "133135085604736" },
                                              { name = "phonk lento", id = "97258811783169" },
                                              { name = "phonk21", id = "92308400487695" },
                                              { name = "tipo wym", id = "88064647826500" },
                                              { name = "estouradassa1", id = "92175624643620" },
                                              { name = "estouradassa2", id = "108099943758978" },
                                              { name = "Naaaaa", id = "109784877184952" },
                                              { name = "trem", id = "114608169341947" },
                                              { name = "eoropa", id = "111346133543699" },
                                              { name = "atimosphekika", id = "77857496821844" },
                                              {
                                                name = "phonk ALL THE TIME",
                                                id = "123809083385992",
                                              },
                                              {
                                                name = "Lifelong Memory",
                                                id = "81929101024622",
                                              },
                                              {
                                                name = "Automotivo Blondie (Pke Gaz1nh)",
                                                id = "74564219749776",
                                              },
                                              {
                                                name = "สวัสดีคนไทย v2",
                                                id = "118225359190317",
                                              },
                                              {
                                                name = "MTG TU VAI SENTAR (Pke Gaz1nh)",
                                                id = "115317874112657",
                                              },
                                              { name = "Catuquanvan", id = "88038595663211" },
                                              {
                                                name = "F-D-1 (slowed)",
                                                id = "124958445624871",
                                              },
                                              { name = "Sucessagem", id = "88551699463723" },
                                              { name = "ILOVE phonksla", id = "82148953715595" },
                                              { name = "SPEED SLIDE", id = "118959437310311" },
                                              {
                                                name = "TOMA FUNK PHONK",
                                                id = "126291069838831",
                                              },
                                              {
                                                name = "PASSO BEM SOLTO X NEW JAZZ",
                                                id = "122706595087279",
                                              },
                                              {
                                                name = "MONTAGEM BIONICA DIAMANTE",
                                                id = "122338822665007",
                                              },
                                              { name = "BALA SELVAGEM!", id = "96180057167470" },
                                              { name = "Luz <3", id = "74281337525581" },
                                              { name = "COMO TU", id = "86928685812280" },
                                              {
                                                name = "MONTAGEM SOLAR TROPICANO (SPEED UP)",
                                                id = "116461681407294",
                                              },
                                              {
                                                name = "MONTAGEM SOLAR TROPICANO (SLOWED)",
                                                id = "109308273341422",
                                              },
                                              { name = "YO DE TI", id = "125181345407169" },
                                              {
                                                name = "Beauty, (Phonk), Super sped up",
                                                id = "71123357599630",
                                              },
                                              {
                                                name = "MONTAGEM BOOMBOX DO MALA FUNK",
                                                id = "86537505028256",
                                              },
                                              {
                                                name = "BRAZIL DO FUNK",
                                                id = "133498554139200",
                                              },
                                              {
                                                name = "BRR BRR PATAPIM FUNK",
                                                id = "117170901476451",
                                              },
                                              {
                                                name = "MONTAGEM TERRA BELA FUNK",
                                                id = "134770548505933",
                                              },
                                              {
                                                name = "FUNK DO RAVE 1.0",
                                                id = "137135395010424",
                                              },
                                              { name = " Portao Funk", id = "70900514961735" },
                                              { name = " Espaço Funk", id = "110519906029322" },
                                              { name = " FUTABA", id = "91834632690710" },
                                              {
                                                name = " Melódica Explosão De Melodia",
                                                id = "98371771055411",
                                              },
                                              { name = " RASGO", id = "98267810117949" },
                                              { name = " HIPNOTIZA", id = "117668905142866" },
                                              {
                                                name = "CRISTAL NOTURNO",
                                                id = "103695219371872",
                                              },
                                              { name = " SKY HIGH", id = "123517126955383" },
                                              { name = "MIKU top", id = "102771149931910" },
                                              {
                                                name = " ACABU SO FUNK",
                                                id = "127870227978818",
                                              },
                                              { name = "CREATIFE FUNK", id = "130525387712209" },
                                              { name = "GOTH FUNK", id = "97662362226511" },
                                              {
                                                name = "PORTUGESE FUNK",
                                                id = "125858109122379",
                                              },
                                              { name = "SUBURBANA", id = "139825057894568" },
                                              {
                                                name = "ESPERA LA NOCHE FUNK",
                                                id = "139768056738146",
                                              },
                                              {
                                                name = "SIN PERMISO FUNK",
                                                id = "92572896648274",
                                              },
                                              {
                                                name = "MONTAGEM DACE RAT",
                                                id = "98711199754623",
                                              },
                                              { name = " LOVELY FUNK", id = "130633105268814" },
                                              { name = "STORYMODECOOL", id = "87115976125426" },
                                              {
                                                name = "BLACK COFFEE FUNK",
                                                id = "82705137378395",
                                              },
                                              { name = "KOBALT", id = "79381341943021" },
                                              {
                                                name = " andante bacterial",
                                                id = "105882833374061",
                                              },
                                              {
                                                name = "ANGEL Speed Up",
                                                id = "139593870988593",
                                              },
                                              { name = "LUTA ÉPICA", id = "73966367524216" },
                                              { name = "MALDITA", id = "133814632960968" },
                                              {
                                                name = "DA ZONA NTJ VERSON",
                                                id = "105770593501071",
                                              },
                                              { name = "HIPNOTIZA", id = "132015050363205" },
                                              {
                                                name = "MIDZUKI speed up",
                                                id = "129151948619922",
                                              },
                                              {
                                                name = "movimenta funk",
                                                id = "114994598691121",
                                              },
                                              { name = "CRISTAL", id = "103445348511856" },
                                              {
                                                name = "Letero funkphonk",
                                                id = "99409598156364",
                                              },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" }, { name = "", id = "" },
                                              { name = "", id = "" },
                                            },
                                          }, "Option 1")

                                          tab2:AddButton({
                                            Name = "Stop",
                                            Description = "ALL music",
                                            Callback = function() f70("") end,
                                          })

                                          tab14:AddSection({ "Shaders realistas" })

                                          tab14:AddButton({
                                            Name = "Shaders realistas ULTRA FX",
                                            Description = "Ativar efeitos visuais",
                                            Callback = function()
                                              local v310, v311 = pcall(function()
                                                loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-BrookHaven-UltraFX-44718"))()
                                              end)

                                              if not v310 then
                                                warn("[Night Hub] Erro ao executar Ultra FX: "
                                                  .. tostring(v311))

                                                f2("Não foi possível executar os ULTRA shaders.")
                                              end
                                            end,
                                          })

                                          tab14:AddButton({
                                            Name = "Desativar Shaders",
                                            Description = "Desligar somente os efeitos do Ultra FX",
                                            Callback = function()
                                              local v312 = getgenv and getgenv() or _G
                                              local nightHubUltraFXState = v312.NightHubUltraFXState

                                              if not nightHubUltraFXState then
                                                f2("Shaders já estão desativados.")
                                                return
                                              end

                                              nightHubUltraFXState.Stop = true

                                              if nightHubUltraFXState.Heartbeat then
                                                pcall(function()
                                                  nightHubUltraFXState.Heartbeat:Disconnect()
                                                end)
                                              end

                                              if nightHubUltraFXState.ModelConnection then
                                                pcall(function()
                                                  nightHubUltraFXState.ModelConnection:Disconnect()
                                                end)
                                              end

                                              for key5, value98 in pairs(nightHubUltraFXState.Parts
                                                or {}) do
                                                local v313 = key5
                                                local v314 = value98

                                                if v313 and v313.Parent then
                                                  pcall(function()
                                                    v313.Material = v314.Material
                                                    v313.Reflectance = v314.Reflectance
                                                  end)
                                                end
                                              end

                                              for key6, value99 in pairs(nightHubUltraFXState.Lighting
                                                or {}) do
                                                local v315 = key6
                                                local v316 = value99
                                                pcall(function() lighting[v315] = v316 end)
                                              end

                                              for n = #(nightHubUltraFXState.Objects or {}), 1, -1 do
                                                local v317 = nightHubUltraFXState.Objects[n]

                                                if v317 then
                                                  pcall(function() v317:Destroy() end)
                                                end
                                              end

                                              v312.NightHubUltraFXState = nil
                                              f2("Shaders desativados.")
                                            end,
                                          })

                                          function f36(p104)
                                            local v318 = f71(p104)

                                            if v318 then
                                              name = v318.Name

                                              if v38 then
                                                local humanoid9 = v318.Character
                                                  and v318.Character:FindFirstChildOfClass("Humanoid")

                                                if humanoid9 then
                                                  currentCamera.CameraSubject = humanoid9
                                                end
                                              end
                                            else
                                              name = nil

                                              if v38 then
                                                v27.RestaurarCamera()
                                              end
                                            end
                                          end

                                          function f71(p105)
                                            if not p105 or p105 == "" then
                                              return nil
                                            else
                                              local v319 = string.lower(tostring(p105))

                                              for index69, value100 in ipairs(players:GetPlayers()) do
                                                if value100 ~= localPlayer
                                                  and string.lower(value100.Name) == v319 then
                                                  return value100
                                                end
                                              end

                                              for index70, value101 in ipairs(players:GetPlayers()) do
                                                if value101 ~= localPlayer and string.sub(
                                                  string.lower(value101.Name), 1, #v319
                                                ) == v319 then
                                                  return value101
                                                end
                                              end

                                              for index71, value102 in ipairs(players:GetPlayers()) do
                                                if value102 ~= localPlayer and string.find(
                                                  string.lower(value102.Name), v319, 1, true
                                                ) then
                                                  return value102
                                                end
                                              end

                                              return nil
                                            end
                                          end

                                          tab11:AddSection({ "Alvo" })

                                          playerAddTextBox = tab11:AddTextBox({
                                            Name = "Player",
                                            PlaceholderText = "ex: Nickz",
                                            Default = "",
                                            ClearText = false,
                                            Callback = function(value103) f36(value103) end,
                                          })

                                          tab11:AddSection({ "ESP & Visual" })

                                          tab11:AddToggle({
                                            Name = "ESP Players",
                                            Default = false,
                                            Callback = function(value104)
                                              local v320 = not value104
                                              v46 = value104

                                              if v320 and nightHubESPFolder then
                                                nightHubESPFolder:ClearAllChildren()
                                              end
                                            end,
                                          })

                                          tab11:AddDropdown({
                                            Name = "Cor do ESP",
                                            Options = {
                                              "Roxo", "Vermelho", "Azul", "Verde", "Amarelo",
                                              "Rosa", "Branco",
                                            },
                                            Default = "Roxo",
                                            Callback = function(value105)
                                              if value105 == "Roxo" then
                                                color = Color3.fromRGB(170, 0, 255)
                                              elseif value105 == "Vermelho" then
                                                color = Color3.fromRGB(255, 0, 0)
                                              elseif value105 == "Azul" then
                                                color = Color3.fromRGB(0, 100, 255)
                                              elseif value105 == "Verde" then
                                                color = Color3.fromRGB(0, 255, 0)
                                              elseif value105 == "Amarelo" then
                                                color = Color3.fromRGB(255, 255, 0)
                                              elseif value105 == "Rosa" then
                                                color = Color3.fromRGB(255, 105, 180)
                                              elseif value105 == "Branco" then
                                                color = Color3.fromRGB(255, 255, 255)
                                              end
                                            end,
                                          })

                                          tab11:AddToggle({
                                            Name = "Ativar ESP RGB",
                                            Default = false,
                                            Callback = function(value106) v47 = value106 end,
                                          })

                                          tab11:AddToggle({
                                            Name = "Head Sit",
                                            Default = false,
                                            Callback = function(value107)
                                              v39 = value107

                                              if not value107 then
                                                return
                                              end

                                              task.spawn(function()
                                                while v39 and v34 do
                                                  runService.Heartbeat:Wait()

                                                  pcall(function()
                                                    local v321 = f71(playerAddTextBox
                                                        and playerAddTextBox.Value
                                                      or name)

                                                    local character13 = localPlayer.Character
                                                    local character14 = v321 and v321.Character

                                                    local humanoidRootPart9 = character13
                                                      and character13:FindFirstChild("HumanoidRootPart")

                                                    local head2 = character14
                                                      and character14:FindFirstChild("Head")

                                                    local humanoid10 = character13
                                                      and character13:FindFirstChildOfClass("Humanoid")

                                                    if humanoidRootPart9 and head2
                                                      and humanoid10 and humanoid10.Health > 0 then
                                                      humanoid10.Sit = true

                                                      humanoidRootPart9.CFrame = head2.CFrame * CFrame.new(
                                                        0, 2.4, 0
                                                      )
                                                    end
                                                  end)
                                                end
                                              end)
                                            end,
                                          })

                                          tab11:AddToggle({
                                            Name = "View",
                                            Default = false,
                                            Callback = function(value108)
                                              v38 = value108

                                              if value108 then
                                                local v322 = f71(playerAddTextBox
                                                    and playerAddTextBox.Value
                                                  or name)

                                                local humanoid11 = v322 and v322.Character
                                                  and v322.Character:FindFirstChildOfClass("Humanoid")

                                                if humanoid11 then
                                                  currentCamera.CameraSubject = humanoid11
                                                else
                                                  v38 = false
                                                  f2("Selecione um jogador válido primeiro")
                                                end
                                              else
                                                v27.RestaurarCamera()
                                              end
                                            end,
                                          })

                                          tab11:AddSection({ "Movimentação & Spin" })

                                          tab11:AddSlider({
                                            Name = "Velocidade do Spin",
                                            Min = 1,
                                            Max = 100,
                                            Default = 10,
                                            Increment = 1,
                                            Callback = function(value109) v45 = value109 end,
                                          })

                                          tab11:AddToggle({
                                            Name = "Ativar Spin",
                                            Default = false,
                                            Callback = function(value110)
                                              v44 = value110

                                              if connect then
                                                connect:Disconnect()
                                                connect = nil
                                              end

                                              if value110 then
                                                connect = runService.Heartbeat:Connect(function()
                                                  if not v34 or not v44 then
                                                    return
                                                  end

                                                  pcall(function()
                                                    local character15 = localPlayer.Character

                                                    local humanoidRootPart10 = character15
                                                      and character15:FindFirstChild("HumanoidRootPart")

                                                    if humanoidRootPart10 then
                                                      humanoidRootPart10.CFrame = humanoidRootPart10.CFrame * CFrame.Angles(
                                                        0, math.rad(v45), 0
                                                      )
                                                    end
                                                  end)
                                                end)

                                                table.insert(v35, connect)
                                              end
                                            end,
                                          })

                                          tab11:AddSlider({
                                            Name = "Speed",
                                            Min = 16,
                                            Max = 200,
                                            Default = 16,
                                            Increment = 1,
                                            Callback = function(value111)
                                              local humanoid12 = localPlayer.Character
                                                and localPlayer.Character:FindFirstChildOfClass("Humanoid")

                                              if humanoid12 then
                                                humanoid12.WalkSpeed = value111
                                              end
                                            end,
                                          })

                                          tab11:AddSlider({
                                            Name = "Power Jump",
                                            Min = 50,
                                            Max = 300,
                                            Default = 50,
                                            Increment = 5,
                                            Callback = function(value112)
                                              local humanoid13 = localPlayer.Character
                                                and localPlayer.Character:FindFirstChildOfClass("Humanoid")

                                              if humanoid13 then
                                                humanoid13.JumpPower = value112
                                              end
                                            end,
                                          })

                                          tab11:AddSlider({
                                            Name = "Gravity",
                                            Min = 0,
                                            Max = 196.2,
                                            Default = 196.2,
                                            Increment = 5,
                                            Callback = function(value113)
                                              workspace.Gravity = value113
                                            end,
                                          })

                                          tab11:AddToggle({
                                            Name = "Infinite Jump",
                                            Default = false,
                                            Callback = function(value114) v40 = value114 end,
                                          })

                                          tab11:AddToggle({
                                            Name = "Noclip",
                                            Default = false,
                                            Callback = function(value115)
                                              v41 = value115

                                              if not value115 then
                                                local character16 = localPlayer.Character

                                                if character16 then
                                                  for index72, value116 in ipairs(character16:GetDescendants()) do
                                                    if value116:IsA("BasePart") then
                                                      value116.CanCollide = true
                                                    end
                                                  end
                                                end

                                                return
                                              end

                                              local v323 = nil
                                              local v324 = {}
                                              local v325 = 0

                                              v27.AddTask("noclip", function()
                                                if not v41 then
                                                  v27.RemoveTask("noclip")
                                                  return
                                                else
                                                  local character17 = localPlayer.Character

                                                  if not character17 then
                                                    return
                                                  else
                                                    local v326 = character17 ~= v323
                                                    local v327 = os.clock()

                                                    if v326 or v327 - v325 > 2 then
                                                      v323 = character17
                                                      local getDescendants = character17.GetDescendants
                                                      v325 = v327
                                                      v324 = {}

                                                      for index73, value117 in ipairs(getDescendants(character17)) do
                                                        if value117:IsA("BasePart") then
                                                          v324[#v324 + 1] = value117
                                                        end
                                                      end
                                                    end

                                                    local v328 = #v324
                                                    local count12 = 0

                                                    while true do
                                                      count12 = 1 + count12

                                                      if not (count12 <= v328) then
                                                        break
                                                      end

                                                      local v329 = v324[count12]

                                                      if v329.CanCollide then
                                                        v329.CanCollide = false
                                                      end
                                                    end

                                                    return
                                                  end
                                                end
                                              end)
                                            end,
                                          })

                                          function v27.GetOtherPlayerNames()
                                            local v330 = {}

                                            for index74, value118 in ipairs(players:GetPlayers()) do
                                              if value118 ~= localPlayer then
                                                table.insert(v330, value118.Name)
                                              end
                                            end

                                            return v330
                                          end

                                          function v27.DesativarToggleSeguro()
                                            if v43 or not v34 then
                                              return
                                            end

                                            v43 = true

                                            task.spawn(function()
                                              v37 = false
                                              task.wait(0.05)

                                              if viewAddToggle and viewAddToggle.Set then
                                                pcall(function()
                                                  viewAddToggle:Set(false, true)
                                                end)
                                              end

                                              v27.RestaurarCamera()
                                              v43 = false
                                            end)
                                          end

                                          function v27.AtualizarVisao()
                                            if v42 or not v34 then
                                              return
                                            end

                                            if not name or name == "..." or name == "" then
                                              if v37 then
                                                f2("Selecione um jogador primeiro")
                                                v27.DesativarToggleSeguro()
                                              end

                                              return
                                            else
                                              local findFirstChild21 = players:FindFirstChild(name)

                                              if not findFirstChild21 then
                                                name = nil
                                                v27.DesativarToggleSeguro()

                                                if addDropdown2 and addDropdown2.Set then
                                                  addDropdown2:Set(v27.GetOtherPlayerNames())
                                                end

                                                return
                                              end

                                              if v37 then
                                                if findFirstChild21.Character
                                                  and findFirstChild21.Character:FindFirstChildOfClass("Humanoid") then
                                                  currentCamera.CameraSubject = findFirstChild21.Character:FindFirstChildOfClass("Humanoid")
                                                else
                                                  v27.RestaurarCamera()
                                                end
                                              end

                                              return
                                            end
                                          end

                                          function v27.TeleportarParaJogador()
                                            if v42 or not v34 then
                                              return
                                            end

                                            if not name or name == "..." or name == "" then
                                              f2("Selecione um jogador primeiro")
                                              return
                                            else
                                              local findFirstChild22 = players:FindFirstChild(name)

                                              if findFirstChild22 and findFirstChild22.Character then
                                                local humanoidRootPart11 = localPlayer.Character
                                                  and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                                                local humanoidRootPart12 = findFirstChild22.Character:FindFirstChild("HumanoidRootPart")

                                                if humanoidRootPart11 and humanoidRootPart12 then
                                                  humanoidRootPart11.CFrame = humanoidRootPart12.CFrame * CFrame.new(
                                                    0, 0, 5
                                                  )
                                                end
                                              end

                                              return
                                            end
                                          end

                                          function v27.SendClonedMessage(p106)
                                            if not p106 or p106 == "" then
                                              return
                                            end

                                            if p106 == v59 and tick() - v60 < 0.5 then
                                              return
                                            end

                                            v59 = p106
                                            v60 = tick()

                                            local defaultChatSystemChatEvents, rbxGeneral,
                                              sayMessageRequest

                                            if textChatService.ChatVersion
                                              == Enum.ChatVersion.TextChatService then
                                              local textChannels = textChatService:FindFirstChild("TextChannels")

                                              rbxGeneral = textChannels
                                                and textChannels:FindFirstChild("RBXGeneral")

                                              if rbxGeneral then
                                                pcall(function() rbxGeneral:SendAsync(p106) end)
                                                return
                                              end

                                              defaultChatSystemChatEvents = replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

                                              sayMessageRequest = defaultChatSystemChatEvents
                                                and defaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")

                                              if sayMessageRequest then
                                                pcall(function()
                                                  sayMessageRequest:FireServer(p106, "All")
                                                end)
                                              end

                                              return
                                            end

                                            defaultChatSystemChatEvents = replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

                                            sayMessageRequest = defaultChatSystemChatEvents
                                              and defaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")

                                            if sayMessageRequest then
                                              pcall(function()
                                                sayMessageRequest:FireServer(p106, "All")
                                              end)
                                            end
                                          end

                                          function v27.HookLegacyChat(p107)
                                            p107.Chatted:Connect(function(message)
                                              if not v34 or not v56 or not name then
                                                return
                                              end

                                              if p107.Name == name then
                                                v27.SendClonedMessage(message)
                                              end
                                            end)
                                          end

                                          function v27.ClearClonedAnimations()
                                            for key7, value119 in pairs(v58) do
                                              local v331 = value119

                                              pcall(function()
                                                v331:Stop(0.1)
                                                v331:Destroy()
                                              end)
                                            end

                                            table.clear(v58)
                                          end

                                          function v27.SyncAnimations(p108, p109)
                                            local animator = p108:FindFirstChildOfClass("Animator")
                                            local v332 = not animator
                                            local animator2 = p109:FindFirstChildOfClass("Animator")

                                            if v332 or not animator2 then
                                              return
                                            else
                                              local v333 = {}

                                              for index75, value120 in ipairs(animator:GetPlayingAnimationTracks()) do
                                                local v334 = value120

                                                if v334.Animation
                                                  and v334.Animation.AnimationId ~= "" then
                                                  local animationId = v334.Animation.AnimationId
                                                  v333[animationId] = true

                                                  if not v58[animationId]
                                                    or not v58[animationId].IsPlaying then
                                                    local animation = Instance.new("Animation")
                                                    animation.AnimationId = animationId

                                                    local v335, v336 = pcall(function()
                                                      return animator2:LoadAnimation(animation)
                                                    end)

                                                    if v335 and v336 then
                                                      v336.Priority = Enum.AnimationPriority.Action4
                                                      v336.Looped = v334.Looped
                                                      v336:Play(0.1, 1, v334.Speed)

                                                      v58[animationId] = v336
                                                    end
                                                  else
                                                    pcall(function()
                                                      v58[animationId]:AdjustSpeed(v334.Speed)
                                                    end)
                                                  end
                                                end
                                              end

                                              for key8, value121 in pairs(v58) do
                                                local v337 = value121

                                                if not v333[key8] then
                                                  pcall(function() v337:Stop(0.1) end)
                                                  v58[key8] = nil
                                                end
                                              end

                                              return
                                            end
                                          end

                                          function v27.CalculateTargetCFrame(p110)
                                            local cframe6 = p110.CFrame

                                            local vector3 = Vector3.new(0, 0, 0)
                                            vector3 = cframe6.LookVector * 5

                                            local v338 = cframe6.Position + vector3

                                            return (CFrame.lookAt(v338, Vector3.new(
                                              cframe6.Position.X, v338.Y, cframe6.Position.Z
                                            )))
                                          end

                                          function v27.ExecuteSingleTeleport()
                                            if not name or name == "" then
                                              f2("Selecione um jogador primeiro!")
                                              return
                                            else
                                              local findFirstChild23 = players:FindFirstChild(name)

                                              if not findFirstChild23 then
                                                f2("O jogador não está no servidor")
                                                return
                                              else
                                                local character18 = localPlayer.Character

                                                if findFirstChild23.Character and character18 then
                                                  local humanoidRootPart13 = findFirstChild23.Character:FindFirstChild("HumanoidRootPart")
                                                  local humanoidRootPart14 = character18:FindFirstChild("HumanoidRootPart")

                                                  if humanoidRootPart13 and humanoidRootPart14 then
                                                    humanoidRootPart14.AssemblyLinearVelocity = Vector3.zero
                                                    humanoidRootPart14.CFrame = v27.CalculateTargetCFrame(humanoidRootPart13)
                                                  end
                                                end

                                                return
                                              end
                                            end
                                          end

                                          function v27.StopFly()
                                            if bodyGyro then
                                              bodyGyro:Destroy()
                                              bodyGyro = nil
                                            end

                                            if bodyVelocity then
                                              bodyVelocity:Destroy()
                                              bodyVelocity = nil
                                            end

                                            local character19 = localPlayer.Character

                                            local humanoid14 = character19

                                            humanoid14 = character19
                                              and character19:FindFirstChildOfClass("Humanoid")

                                            if humanoid14 then
                                              humanoid14.PlatformStand = false
                                            end
                                          end

                                          function v27.StartFly()
                                            v27.StopFly()
                                            local character20 = localPlayer.Character

                                            local humanoidRootPart15 = character20
                                              and character20:FindFirstChild("HumanoidRootPart")

                                            local humanoid15 = character20
                                              and character20:FindFirstChildOfClass("Humanoid")

                                            if not humanoidRootPart15 or not humanoid15 then
                                              return
                                            end

                                            humanoid15.PlatformStand = true

                                            bodyGyro = Instance.new("BodyGyro")
                                            bodyGyro.P = 90000

                                            bodyGyro.MaxTorque = Vector3.new(
                                              9000000000, 9000000000, 9000000000
                                            )

                                            bodyGyro.CFrame = humanoidRootPart15.CFrame
                                            bodyGyro.Parent = humanoidRootPart15

                                            bodyVelocity = Instance.new("BodyVelocity")
                                            bodyVelocity.Velocity = Vector3.zero

                                            bodyVelocity.MaxForce = Vector3.new(
                                              9000000000, 9000000000, 9000000000
                                            )

                                            bodyVelocity.Parent = humanoidRootPart15

                                            task.spawn(function()
                                              while v61 and v34 and humanoidRootPart15
                                                and humanoidRootPart15.Parent do
                                                runService.RenderStepped:Wait()
                                                local cframe7 = currentCamera.CFrame
                                                local zero = Vector3.zero

                                                if userInputService:IsKeyDown(Enum.KeyCode.W) then
                                                  zero = zero + cframe7.LookVector
                                                end

                                                if userInputService:IsKeyDown(Enum.KeyCode.S) then
                                                  zero = zero - cframe7.LookVector
                                                end

                                                if userInputService:IsKeyDown(Enum.KeyCode.A) then
                                                  zero = zero - cframe7.RightVector
                                                end

                                                if userInputService:IsKeyDown(Enum.KeyCode.D) then
                                                  zero = zero + cframe7.RightVector
                                                end

                                                if userInputService:IsKeyDown(Enum.KeyCode.Space) then
                                                  zero = zero + Vector3.new(0, 1, 0)
                                                end

                                                if userInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                                                  zero = zero - Vector3.new(0, 1, 0)
                                                end

                                                if humanoid15.MoveDirection.Magnitude > 0
                                                  and zero.Magnitude == 0 then
                                                  local dot = humanoid15.MoveDirection:Dot(Vector3.new(
                                                    cframe7.LookVector.X, 0,
                                                    cframe7.LookVector.Z
                                                  ).Unit)

                                                  local moveDirection = humanoid15.MoveDirection

                                                  zero = cframe7.LookVector * (dot > 0 and 1 or 0) + cframe7.RightVector * moveDirection:Dot(Vector3.new(
                                                    cframe7.RightVector.X, 0,
                                                    cframe7.RightVector.Z
                                                  ).Unit)
                                                end

                                                if zero.Magnitude > 0 then
                                                  bodyVelocity.Velocity = zero.Unit * flySpeed
                                                else
                                                  bodyVelocity.Velocity = Vector3.zero
                                                end

                                                bodyGyro.CFrame = cframe7
                                              end

                                              v27.StopFly()
                                            end)
                                          end

                                          function v27.HookRecoveredChat(p111)
                                            if p111 == localPlayer then
                                              return
                                            else
                                              local v339, v340 = pcall(function()
                                                return p111.Chatted:Connect(function(message2)
                                                  if not v34 or not v56 or not name then
                                                    return
                                                  end

                                                  if p111.Name == name then
                                                    v27.SendClonedMessage(message2)
                                                  end
                                                end)
                                              end)

                                              if v339 and v340 then
                                                table.insert(v35, v340)
                                              end

                                              return
                                            end
                                          end

                                          for index76, value122 in ipairs(players:GetPlayers()) do
                                            v27.HookRecoveredChat(value122)
                                          end

                                          local playerAdded = players.PlayerAdded

                                          table.insert(
                                            v35, playerAdded:Connect(v27.HookRecoveredChat)
                                          )

                                          connect2 = nil

                                          pcall(function()
                                            connect2 = textChatService.MessageReceived:Connect(function(p112)
                                              if not v34 or not v56 or not name then
                                                return
                                              end

                                              if p112.TextSource then
                                                local getPlayerByUserId = players:GetPlayerByUserId(p112.TextSource.UserId)

                                                if getPlayerByUserId
                                                  and getPlayerByUserId.Name == name then
                                                  v27.SendClonedMessage(p112.Text)
                                                end
                                              end
                                            end)
                                          end)

                                          if connect2 then
                                            table.insert(v35, connect2)
                                          end

                                          task.spawn(function()
                                            while v34 do
                                              runService.Heartbeat:Wait()

                                              if v57 then
                                                pcall(v27.ExecuteSingleTeleport)
                                              end

                                              if v56 and name then
                                                local findFirstChild24 = players:FindFirstChild(name)

                                                local humanoid16 = findFirstChild24
                                                  and findFirstChild24.Character
                                                  and findFirstChild24.Character:FindFirstChildOfClass("Humanoid")

                                                local humanoid17 = localPlayer.Character
                                                  and localPlayer.Character:FindFirstChildOfClass("Humanoid")

                                                if humanoid16 and humanoid17 then
                                                  pcall(
                                                    v27.SyncAnimations, humanoid16, humanoid17
                                                  )
                                                end
                                              end
                                            end

                                            v27.ClearClonedAnimations()
                                          end)

                                          function v27.Night_BringCouch()
                                            if not name then
                                              f2("Erro: Nenhum jogador selecionado!")
                                              return
                                            end

                                            local findFirstChild25 = players:FindFirstChild(name)

                                            if not findFirstChild25
                                              or not findFirstChild25.Character then
                                              f2("Erro: Jogador alvo não encontrado ou sem personagem!")
                                              return
                                            end

                                            local character21 = localPlayer.Character

                                            local humanoid18, humanoidRootPart16, position,
                                              bringPosition2

                                            if not character21 then
                                              return
                                            else
                                              humanoid18 = character21:FindFirstChildOfClass("Humanoid")
                                              humanoidRootPart16 = character21:FindFirstChild("HumanoidRootPart")
                                              local humanoidRootPart17 = findFirstChild25.Character:FindFirstChild("HumanoidRootPart")

                                              if not humanoid18 or not humanoidRootPart16
                                                or not humanoidRootPart17 then
                                                return
                                              else
                                                position = humanoidRootPart16.Position
                                                replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                                                task.wait(0.2)

                                                replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                                                  "PickingTools", "Couch"
                                                )

                                                task.wait(0.3)
                                                local couch3 = localPlayer.Backpack:FindFirstChild("Couch")

                                                if couch3 then
                                                  couch3.Parent = character21
                                                end

                                                task.wait(0.1)

                                                virtualInputManager:SendKeyEvent(
                                                  true, Enum.KeyCode.F, false, game
                                                )

                                                task.wait(0.1)

                                                humanoid18:SetStateEnabled(
                                                  Enum.HumanoidStateType.Seated, false
                                                )

                                                humanoid18.PlatformStand = false

                                                currentCamera.CameraSubject = findFirstChild25.Character:FindFirstChild("Head")
                                                  or humanoidRootPart17 or humanoid18

                                                bringPosition2 = Instance.new("BodyPosition")
                                                bringPosition2.Name = "BringPosition"

                                                bringPosition2.MaxForce = Vector3.new(
                                                  math.huge, math.huge, math.huge
                                                )

                                                bringPosition2.D = 10
                                                bringPosition2.P = 30000
                                                bringPosition2.Position = humanoidRootPart16.Position
                                                bringPosition2.Parent = humanoidRootPart17

                                                task.spawn(function()
                                                  local total4 = 0
                                                  local v341 = tick()

                                                  while tick() - v341 < 5 and findFirstChild25
                                                    and findFirstChild25.Character
                                                    and findFirstChild25.Character:FindFirstChildOfClass("Humanoid") do
                                                    local humanoid19 = findFirstChild25.Character:FindFirstChildOfClass("Humanoid")

                                                    if not humanoid19 or humanoid19.Sit then
                                                      break
                                                    else
                                                      local humanoidRootPart18 = findFirstChild25.Character:FindFirstChild("HumanoidRootPart")

                                                      if not humanoidRootPart18 then
                                                        break
                                                      end

                                                      total4 = total4 + 50

                                                      humanoidRootPart16.CFrame = CFrame.new(humanoidRootPart18.Position + humanoidRootPart18.Velocity / 1.5 + Vector3.new(
                                                        0, 2, 0
                                                      )) * CFrame.Angles(
                                                        math.rad(total4), 0, 0
                                                      )

                                                      bringPosition2.Position = humanoidRootPart16.Position + Vector3.new(
                                                        2, 0, 0
                                                      )

                                                      task.wait()
                                                    end
                                                  end

                                                  bringPosition2:Destroy()

                                                  humanoid18:SetStateEnabled(
                                                    Enum.HumanoidStateType.Seated, true
                                                  )

                                                  humanoid18.PlatformStand = false

                                                  currentCamera.CameraSubject = humanoid18

                                                  for key9, value123 in pairs(character21:GetDescendants()) do
                                                    if value123:IsA("BasePart") then
                                                      value123.Velocity = Vector3.zero
                                                      value123.RotVelocity = Vector3.zero
                                                    end
                                                  end

                                                  task.wait(0.1)

                                                  humanoidRootPart16.Anchored = true
                                                  humanoidRootPart16.CFrame = CFrame.new(position)

                                                  task.wait(0.001)
                                                  humanoidRootPart16.Anchored = false
                                                  task.wait(0.7)
                                                  local couch4 = character21:FindFirstChild("Couch")

                                                  if couch4 then
                                                    couch4.Parent = localPlayer.Backpack
                                                  end

                                                  task.wait(0.001)

                                                  replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
                                                    "PickingTools", "Couch"
                                                  )
                                                end)

                                                return
                                              end
                                            end
                                          end

                                          function v27.Night_FlingBoatAll()
                                            local character22 = localPlayer.Character

                                            local humanoid20 = character22
                                              and character22:FindFirstChildOfClass("Humanoid")

                                            local humanoidRootPart19 = character22
                                              and character22:FindFirstChild("HumanoidRootPart")

                                            local vehicles = v26:FindFirstChild("Vehicles")

                                            local v342 = not character22 or not humanoid20
                                              or not humanoidRootPart19 or not vehicles

                                            local v343, findFirstChild26

                                            if v342 then
                                              f2("Personagem ou pasta Vehicles não encontrada!")
                                              return
                                            else
                                              local cframe8 = humanoidRootPart19.CFrame
                                              local v344 = localPlayer.Name .. "Car"
                                              findFirstChild26 = vehicles:FindFirstChild(v344)

                                              if not findFirstChild26 then
                                                humanoidRootPart19.CFrame = CFrame.new(
                                                  1754, -2, 58
                                                )

                                                task.wait(0.5)

                                                pcall(function()
                                                  replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(
                                                    "PickingBoat", "MilitaryBoatFree"
                                                  )
                                                end)

                                                task.wait(0.7)
                                                findFirstChild26 = vehicles:FindFirstChild(v344)
                                              end

                                              if not findFirstChild26 then
                                                f2("Não foi possível spawnar o barco!")
                                                return
                                              else
                                                local vehicleSeat = findFirstChild26:FindFirstChild("Body")
                                                  and findFirstChild26.Body:FindFirstChild("VehicleSeat")

                                                if vehicleSeat and not humanoid20.Sit then
                                                  local v345 = tick() + 4

                                                  repeat
                                                    task.wait()

                                                    if humanoidRootPart19
                                                      and humanoidRootPart19.Parent
                                                      and vehicleSeat and vehicleSeat.Parent then
                                                      humanoidRootPart19.CFrame = vehicleSeat.CFrame * CFrame.new(0, math.random(
                                                        -1, 1
                                                      ), 0)
                                                    end

                                                    local sit = humanoid20.Sit

                                                    v343 = sit

                                                    v343 = sit or not findFirstChild26.Parent
                                                      or tick() > v345
                                                  until v343
                                                end

                                                local primaryPart5 = findFirstChild26.PrimaryPart
                                                  or findFirstChild26:FindFirstChild("Body")
                                                    and findFirstChild26.Body:FindFirstChildWhichIsA("BasePart")

                                                if not primaryPart5 then
                                                  return
                                                else
                                                  local bodyGyro2 = Instance.new("BodyGyro")

                                                  bodyGyro2.MaxTorque = Vector3.new(
                                                    10000000, 10000000, 10000000
                                                  )

                                                  bodyGyro2.P = 10000000

                                                  bodyGyro2.CFrame = primaryPart5.CFrame * CFrame.Angles(
                                                    0, math.rad(90), 0
                                                  )

                                                  bodyGyro2.Parent = primaryPart5

                                                  local function f98(p113)
                                                    local total5 = 0
                                                    local v346 = tick() + 1

                                                    while tick() < v346
                                                      and findFirstChild26.Parent
                                                      and p113.Parent do
                                                      total5 = total5 + 100
                                                      task.wait()

                                                      for index77, value124 in ipairs({
                                                        {
                                                          CFrame.new(0, 3, 0),
                                                          CFrame.Angles(math.rad(total5), 0, 0),
                                                        },
                                                        {
                                                          CFrame.new(0, -1.5, 2),
                                                          CFrame.Angles(math.rad(total5), 0, 0),
                                                        },
                                                        {
                                                          CFrame.new(2, 1.5, 2.25),
                                                          CFrame.Angles(math.rad(50), 0, 0),
                                                        },
                                                        {
                                                          CFrame.new(-2.25, -1.5, 2.25),
                                                          CFrame.Angles(math.rad(30), 0, 0),
                                                        },
                                                        {
                                                          CFrame.new(0, 1.5, 0),
                                                          CFrame.Angles(math.rad(total5), 0, 0),
                                                        },
                                                        {
                                                          CFrame.new(0, -1.5, 0),
                                                          CFrame.Angles(math.rad(total5), 0, 0),
                                                        },
                                                      }) do
                                                        if findFirstChild26.PrimaryPart then
                                                          findFirstChild26:SetPrimaryPartCFrame(CFrame.new(p113.Position)
                                                            * value124[1] * value124[2])
                                                        end
                                                      end
                                                    end
                                                  end

                                                  for index78, value125 in ipairs(players:GetPlayers()) do
                                                    if value125 ~= localPlayer
                                                      and value125.Character then
                                                      local humanoid21 = value125.Character:FindFirstChildOfClass("Humanoid")
                                                      local humanoidRootPart20 = value125.Character:FindFirstChild("HumanoidRootPart")

                                                      if humanoid21 and humanoidRootPart20 then
                                                        f98(humanoidRootPart20)
                                                      end
                                                    end
                                                  end

                                                  task.wait(0.4)

                                                  if findFirstChild26.PrimaryPart then
                                                    findFirstChild26:SetPrimaryPartCFrame(CFrame.new(
                                                      0, 0, 0
                                                    ))
                                                  end

                                                  task.wait(0.3)
                                                  humanoid20.Sit = false
                                                  task.wait(0.3)

                                                  if humanoidRootPart19
                                                    and humanoidRootPart19.Parent then
                                                    humanoidRootPart19.CFrame = cframe8
                                                  end

                                                  bodyGyro2:Destroy()
                                                  f2("Fling Boat All concluído!")
                                                  return
                                                end
                                              end
                                            end
                                          end

                                          function v27.Night_SetupBlackHole()
                                            local f99, v347, f100, f101

                                            if v62 then
                                              return
                                            elseif type(getgenv) ~= "function" then
                                              f2("Este executor não oferece suporte ao Black Hole.")
                                              return
                                            else
                                              v62 = true
                                              v26.FallenPartsDestroyHeight = -math.huge

                                              function f99()
                                                local humanoidRootPart21 = (localPlayer.Character
                                                  or localPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")

                                                local nightBlackHole = Instance.new(
                                                  "Folder", v26
                                                )

                                                nightBlackHole.Name = "NightBlackHole"

                                                local instance3 = Instance.new(
                                                  "Part", nightBlackHole
                                                )

                                                local instance4 = Instance.new(
                                                  "Attachment", instance3
                                                )

                                                instance3.Anchored = true
                                                instance3.CanCollide = false
                                                instance3.Transparency = 1

                                                return humanoidRootPart21, instance4
                                              end

                                              local v348
                                              v110, v348 = f99()
                                              v111 = v348
                                              v347 = getgenv()

                                              if not v347.Network then
                                                v347.Network = {
                                                  BaseParts = {},
                                                  Velocity = Vector3.new(
                                                    14.46262424, 14.46262424, 14.46262424
                                                  ),
                                                }

                                                function v347.Network.RetainPart(p114)
                                                  if typeof(p114) == "Instance"
                                                    and p114:IsA("BasePart")
                                                    and p114:IsDescendantOf(v26) then
                                                    table.insert(v347.Network.BaseParts, p114)

                                                    p114.CustomPhysicalProperties = PhysicalProperties.new(
                                                      0, 0, 0, 0, 0
                                                    )

                                                    p114.CanCollide = false
                                                  end
                                                end

                                                local function f102()
                                                  localPlayer.ReplicationFocus = v26

                                                  runService.Heartbeat:Connect(function()
                                                    pcall(function()
                                                      sethiddenproperty(
                                                        localPlayer, "SimulationRadius",
                                                        math.huge
                                                      )
                                                    end)

                                                    for key10, value126 in pairs(v347.Network.BaseParts) do
                                                      if value126 and value126.Parent
                                                        and value126:IsA("BasePart") then
                                                        value126.Velocity = v347.Network.Velocity
                                                      end
                                                    end
                                                  end)
                                                end

                                                f102()
                                              end

                                              function f100(p115)
                                                if p115:IsA("Part") and not p115.Anchored
                                                  and p115.Parent
                                                  and not p115.Parent:FindFirstChild("Humanoid")
                                                  and not p115.Parent:FindFirstChild("Head")
                                                  and p115.Name ~= "Handle" then
                                                  local v349, v350 = p115:GetChildren()

                                                  for key11, value127 in next, v349, v350 do
                                                    if value127:IsA("BodyAngularVelocity")
                                                      or value127:IsA("BodyForce")
                                                      or value127:IsA("BodyGyro")
                                                      or value127:IsA("BodyPosition")
                                                      or value127:IsA("BodyThrust")
                                                      or value127:IsA("BodyVelocity")
                                                      or value127:IsA("RocketPropulsion") then
                                                      value127:Destroy()
                                                    end
                                                  end

                                                  if p115:FindFirstChild("Attachment") then
                                                    p115:FindFirstChild("Attachment"):Destroy()
                                                  end

                                                  if p115:FindFirstChild("AlignPosition") then
                                                    p115:FindFirstChild("AlignPosition"):Destroy()
                                                  end

                                                  if p115:FindFirstChild("Torque") then
                                                    p115:FindFirstChild("Torque"):Destroy()
                                                  end

                                                  p115.CanCollide = false

                                                  local instance5 = Instance.new("Torque", p115)

                                                  instance5.Torque = Vector3.new(
                                                    1000000, 1000000, 1000000
                                                  )

                                                  local instance6 = Instance.new(
                                                    "AlignPosition", p115
                                                  )

                                                  local instance7 = Instance.new(
                                                    "Attachment", p115
                                                  )

                                                  instance5.Attachment0 = instance7

                                                  instance6.MaxForce = math.huge
                                                  instance6.MaxVelocity = math.huge
                                                  instance6.Responsiveness = 500
                                                  instance6.Attachment0 = instance7
                                                  instance6.Attachment1 = v111
                                                end
                                              end

                                              function f101()
                                                task.spawn(function()
                                                  while v63 and v111 and v110
                                                    and runService.RenderStepped:Wait() do
                                                    v64 = v64 + math.rad(2)
                                                    local v351 = math.cos(v64)
                                                    local v352 = math.sin(v64)

                                                    v111.WorldCFrame = v110.CFrame * CFrame.new(
                                                      v351 * 10, 0, v352 * 10
                                                    )
                                                  end
                                                end)
                                              end

                                              localPlayer.CharacterAdded:Connect(function()
                                                local v353
                                                v110, v353 = f99()
                                                v111 = v353

                                                if v63 then
                                                  local v354, v355 = v26:GetDescendants()

                                                  for key12, value128 in next, v354, v355 do
                                                    f100(value128)
                                                  end

                                                  f101()
                                                end
                                              end)

                                              v26.DescendantAdded:Connect(function(descendant2)
                                                if v63 then
                                                  f100(descendant2)
                                                end
                                              end)

                                              function f40(p116)
                                                v63 = p116

                                                if v63 then
                                                  local v356, v357 = v26:GetDescendants()

                                                  for key13, value129 in next, v356, v357 do
                                                    f100(value129)
                                                  end

                                                  f101()
                                                elseif v111 then
                                                  v111.WorldCFrame = CFrame.new(0, -1000, 0)
                                                end
                                              end

                                              return
                                            end
                                          end

                                          function v27.Night_BlackHole(p117)
                                            v27.Night_SetupBlackHole()

                                            if f40 then
                                              f40(p117)

                                              f2(p117 and "Black Hole ativado!"
                                                or "Black Hole desativado!")
                                            end
                                          end

                                          tab4:AddSection({ "Alvo e Método" })

                                          addDropdown2 = tab4:AddDropdown({
                                            Name = "Jogadores do Servidor",
                                            Options = v27.GetOtherPlayerNames(),
                                            Default = "...",
                                            Callback = function(value130)
                                              if v42 then
                                                return
                                              end

                                              if value130 ~= "..." and value130 ~= "" then
                                                name = value130

                                                if v37 then
                                                  v27.AtualizarVisao()
                                                end
                                              else
                                                name = nil

                                                if v37 then
                                                  v27.DesativarToggleSeguro()
                                                end
                                              end
                                            end,
                                          })

                                          tab4:AddButton({
                                            Name = "Atualizar Lista de Jogadores",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              v42 = true
                                              name = nil
                                              v27.DesativarToggleSeguro()
                                              addDropdown2:Set(v27.GetOtherPlayerNames())
                                              v42 = false
                                              f2("Lista atualizada!")
                                            end,
                                          })

                                          tab4:AddDropdown({
                                            Name = "Method",
                                            Options = { "Prop", "Couch", "Ball" },
                                            Default = "Prop",
                                            Callback = function(value131) method = value131 end,
                                          })

                                          tab4:AddSection({ "Ações Principais" })

                                          viewAddToggle = tab4:AddToggle({
                                            Name = "View",
                                            Default = false,
                                            Callback = function(value132)
                                              if not v34 then
                                                return
                                              end

                                              v37 = value132

                                              if value132 then
                                                v27.AtualizarVisao()
                                              else
                                                v27.RestaurarCamera()
                                              end
                                            end,
                                          })

                                          tab4:AddButton({
                                            Name = "Go to",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              v27.TeleportarParaJogador()
                                            end,
                                          })

                                          tab4:AddButton({
                                            Name = "Bring Couch",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              v27.Night_BringCouch()
                                            end,
                                          })

                                          tab4:AddButton({
                                            Name = "Kill",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              if method == "Couch" then
                                                f20()
                                              elseif method == "Ball" then
                                                f21()
                                              else
                                                f22(false)
                                              end
                                            end,
                                          })

                                          tab4:AddButton({
                                            Name = "Fling",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              if method == "Couch" then
                                                f20()
                                              elseif method == "Ball" then
                                                f21()
                                              else
                                                f22(true)
                                              end
                                            end,
                                          })

                                          tab4:AddSection({ "Prop" })

                                          tab4:AddToggle({
                                            Name = "Orbit Prop",
                                            Default = false,
                                            Callback = function(value133)
                                              if v27.orbitPropConn then
                                                v27.orbitPropConn:Disconnect()
                                                v27.orbitPropConn = nil
                                              end

                                              if not value133 or not v34 then
                                                return
                                              end

                                              local total6 = 0

                                              v27.orbitPropConn = runService.Heartbeat:Connect(function(delta)
                                                if not v34 then
                                                  if v27.orbitPropConn then
                                                    v27.orbitPropConn:Disconnect()
                                                    v27.orbitPropConn = nil
                                                  end

                                                  return
                                                else
                                                  local character23 = localPlayer.Character

                                                  if not character23 then
                                                    return
                                                  else
                                                    local humanoidRootPart22 = character23:FindFirstChild("HumanoidRootPart")

                                                    if not humanoidRootPart22 then
                                                      return
                                                    else
                                                      local v358 = v27.GetKitK4tMyProps()

                                                      if not v358 or #v358 == 0 then
                                                        return
                                                      else
                                                        total6 = total6 + delta * 2
                                                        local v359 = math.pi * 2 / #v358

                                                        for index79, value134 in ipairs(v358) do
                                                          if value134 and value134.Parent then
                                                            local v360 = total6 + index79 * v359
                                                            local v361 = math.cos(v360)
                                                            local v362 = math.sin(v360)

                                                            local vector4 = Vector3.new(
                                                              v361 * 6, -3, v362 * 6
                                                            )

                                                            local cframe9 = CFrame.lookAt(humanoidRootPart22.Position
                                                              + vector4, humanoidRootPart22.Position)

                                                            local setCurrentCFrame = value134:FindFirstChild("SetCurrentCFrame")

                                                            if setCurrentCFrame then
                                                              pcall(function()
                                                                setCurrentCFrame:InvokeServer(cframe9)
                                                              end)
                                                            end
                                                          end
                                                        end

                                                        return
                                                      end
                                                    end
                                                  end
                                                end
                                              end)
                                            end,
                                          })

                                          tab4:AddSection({ "Funções Premium" })

                                          tab4:AddToggle({
                                            Name = "Bring All Prop",
                                            Default = false,
                                            Callback = function(value135)
                                              v52 = value135

                                              task.spawn(function()
                                                while v52 and v34 do
                                                  runService.Heartbeat:Wait()

                                                  pcall(function()
                                                    local humanoidRootPart23 = localPlayer.Character
                                                      and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                                                    if not humanoidRootPart23 then
                                                      return
                                                    else
                                                      local v363 = f8()
                                                      local v364 = {}

                                                      for index80, value136 in ipairs(players:GetPlayers()) do
                                                        if value136 ~= localPlayer
                                                          and f12(value136.Character) then
                                                          table.insert(v364, value136)
                                                        end
                                                      end

                                                      for index81, value137 in ipairs(v363) do
                                                        local v365 = v364[(index81 - 1) % #v364 + 1]

                                                        if v365 and v365.Character then
                                                          local humanoidRootPart24 = v365.Character:FindFirstChild("HumanoidRootPart")

                                                          if humanoidRootPart24 then
                                                            if f10(value137.Model) then
                                                              f11(value137, humanoidRootPart23.CFrame
                                                                * CFrame.new(2, 0, 2))
                                                            else
                                                              f11(value137, humanoidRootPart24.CFrame
                                                                * CFrame.new(0, 2, 0))
                                                            end
                                                          end
                                                        end
                                                      end

                                                      return
                                                    end
                                                  end)
                                                end
                                              end)
                                            end,
                                          })

                                          tab4:AddToggle({
                                            Name = "Kill All Players Couch",
                                            Default = false,
                                            Callback = function(value138)
                                              v53 = value138

                                              if not value138 or v54 then
                                                return
                                              end

                                              v54 = true

                                              task.spawn(function()
                                                local v366 = {}

                                                for index82, value139 in ipairs(players:GetPlayers()) do
                                                  if value139 ~= localPlayer
                                                    and f12(value139.Character) then
                                                    table.insert(v366, value139)
                                                  end
                                                end

                                                local v367 = 1

                                                local function f103()
                                                  if not v53 or not v34 then
                                                    v54 = false
                                                    return
                                                  end

                                                  while v367 <= #v366
                                                    and not f12(v366[v367].Character) do
                                                    v367 = v367 + 1
                                                  end

                                                  if v367 > #v366 then
                                                    v54 = false
                                                    f2("Kill All Players Couch finalizado!")
                                                    return
                                                  else
                                                    local v368 = v366[v367]
                                                    v367 = v367 + 1

                                                    f20(v368.Name, function()
                                                      task.wait(0.1)
                                                      f103()
                                                    end)

                                                    return
                                                  end
                                                end

                                                f103()
                                              end)
                                            end,
                                          })

                                          tab11:AddToggle({
                                            Name = "Fly",
                                            Default = false,
                                            Callback = function(value140)
                                              v61 = value140

                                              if value140 then
                                                v27.StartFly()
                                              else
                                                v27.StopFly()
                                              end
                                            end,
                                          })

                                          tab11:AddSlider({
                                            Name = "Fly Speed",
                                            Min = 10,
                                            Max = 150,
                                            Default = 50,
                                            Increment = 5,
                                            Callback = function(value141)
                                              flySpeed = value141
                                            end,
                                          })

                                          tab4:AddSection({ "OP" })

                                          tab4:AddToggle({
                                            Name = "Kill All Prop",
                                            Default = false,
                                            Callback = function(value142)
                                              v51 = value142

                                              task.spawn(function()
                                                while v51 and v34 do
                                                  runService.Heartbeat:Wait()

                                                  pcall(function()
                                                    local v369 = {}
                                                    local v370 = f8()

                                                    for index83, value143 in ipairs(players:GetPlayers()) do
                                                      if value143 ~= localPlayer
                                                        and f12(value143.Character) then
                                                        table.insert(v369, value143)
                                                      end
                                                    end

                                                    for index84, value144 in ipairs(v370) do
                                                      local v371 = v369[(index84 - 1) % #v369 + 1]

                                                      if v371 and v371.Character then
                                                        local humanoidRootPart25 = v371.Character:FindFirstChild("HumanoidRootPart")

                                                        if humanoidRootPart25 then
                                                          if f10(value144.Model) then
                                                            f11(value144, CFrame.new(
                                                              humanoidRootPart25.Position.X,
                                                              -1000,
                                                              humanoidRootPart25.Position.Z
                                                            ))
                                                          else
                                                            f11(
                                                              value144,
                                                              humanoidRootPart25.CFrame
                                                            )
                                                          end
                                                        end
                                                      end
                                                    end
                                                  end)
                                                end
                                              end)
                                            end,
                                          })

                                          tab4:AddToggle({
                                            Name = "Black Hole",
                                            Default = false,
                                            Callback = function(value145)
                                              if not v34 then
                                                return
                                              end

                                              v27.Night_BlackHole(value145)
                                            end,
                                          })

                                          tab4:AddButton({
                                            Name = "Fling Boat All",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              v27.Night_FlingBoatAll()
                                            end,
                                          })

                                          function f72()
                                            local v372 = {}

                                            for index85, value146 in ipairs(players:GetPlayers()) do
                                              if value146 ~= localPlayer then
                                                table.insert(v372, value146.Name)
                                              end
                                            end

                                            return v372
                                          end

                                          addDropdown3 = nil
                                          v147 = false
                                          tab10:AddSection({ "Seleção de Alvo - Fun" })

                                          addDropdown3 = tab10:AddDropdown({
                                            Name = "Jogadores do Servidor",
                                            Options = f72(),
                                            Default = "...",
                                            Callback = function(value147)
                                              if value147 ~= "..." and value147 ~= "" then
                                                v109 = value147
                                              else
                                                v109 = nil
                                              end
                                            end,
                                          })

                                          tab10:AddButton({
                                            Name = "Atualizar Lista",
                                            Callback = function()
                                              if not v34 then
                                                return
                                              end

                                              v109 = nil
                                              addDropdown3:Set(f72())
                                            end,
                                          })

                                          tab10:AddSection({ "Câmera e Teleporte" })

                                          tab10:AddToggle({
                                            Name = "View",
                                            Default = false,
                                            Callback = function(value148)
                                              v147 = value148

                                              if value148 and v109 then
                                                local findFirstChild27 = players:FindFirstChild(v109)

                                                if findFirstChild27
                                                  and findFirstChild27.Character
                                                  and findFirstChild27.Character:FindFirstChildOfClass("Humanoid") then
                                                  currentCamera.CameraSubject = findFirstChild27.Character:FindFirstChildOfClass("Humanoid")
                                                end
                                              else
                                                v27.RestaurarCamera()
                                              end
                                            end,
                                          })

                                          tab10:AddButton({
                                            Name = "Go to",
                                            Callback = function()
                                              if v109 then
                                                local findFirstChild28 = players:FindFirstChild(v109)

                                                if findFirstChild28
                                                  and findFirstChild28.Character then
                                                  local humanoidRootPart26 = findFirstChild28.Character:FindFirstChild("HumanoidRootPart")

                                                  local humanoidRootPart27 = localPlayer.Character
                                                    and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                                                  if humanoidRootPart26 and humanoidRootPart27 then
                                                    humanoidRootPart27.CFrame = humanoidRootPart26.CFrame * CFrame.new(
                                                      0, 0, 5
                                                    )
                                                  end
                                                end
                                              end
                                            end,
                                          })

                                          tab10:AddSection({
                                            "Prop Perseguidor (Alvo Específico)",
                                          })

                                          tab10:AddToggle({
                                            Name = "Ativar Prop Perseguidor",
                                            Default = false,
                                            Callback = function(value149)
                                              v49 = value149

                                              task.spawn(function()
                                                while v49 and v34 do
                                                  runService.Heartbeat:Wait()

                                                  pcall(function()
                                                    if not v109 then
                                                      return
                                                    else
                                                      local findFirstChild29 = players:FindFirstChild(v109)

                                                      if not findFirstChild29
                                                        or not findFirstChild29.Character then
                                                        return
                                                      else
                                                        local humanoidRootPart28 = findFirstChild29.Character:FindFirstChild("HumanoidRootPart")

                                                        if not humanoidRootPart28 then
                                                          return
                                                        end

                                                        for index86, value150 in ipairs((f8())) do
                                                          if f10(value150.Model) then
                                                            f11(value150, CFrame.new(
                                                              humanoidRootPart28.Position.X,
                                                              -1000,
                                                              humanoidRootPart28.Position.Z
                                                            ))
                                                          else
                                                            f11(
                                                              value150,
                                                              humanoidRootPart28.CFrame
                                                            )
                                                          end
                                                        end

                                                        return
                                                      end
                                                    end
                                                  end)
                                                end
                                              end)
                                            end,
                                          })

                                          tab10:AddSection({ "Visual / Skybox Glitchada" })

                                          tab10:AddToggle({
                                            Name = "Ativar Skybox Glitch (Avatar Esticado)",
                                            Default = false,
                                            Callback = function(value151)
                                              v50 = value151

                                              task.spawn(function()
                                                while v50 and v34 do
                                                  runService.Heartbeat:Wait()

                                                  pcall(function()
                                                    local character24 = localPlayer.Character

                                                    if character24
                                                      and character24:FindFirstChild("HumanoidRootPart") then
                                                      for index87, value152 in ipairs(character24:GetChildren()) do
                                                        if value152:IsA("BasePart") then
                                                          value152.CustomPhysicalProperties = PhysicalProperties.new(
                                                            100, 0, 0, 100, 100
                                                          )
                                                        end
                                                      end
                                                    end
                                                  end)
                                                end
                                              end)
                                            end,
                                          })

                                          tab10:AddSection({ "Bonecos de Perseguição" })

                                          tab10:AddDropdown({
                                            Name = "Tipo de Boneco",
                                            Options = { "Babygirl", "Babyboy" },
                                            Default = "Babygirl",
                                            Callback = function(value153) v48 = value153 end,
                                          })

                                          tab10:AddToggle({
                                            Name = "Get child",
                                            Default = false,
                                            Callback = function(value154)
                                              getChild = value154

                                              task.spawn(function()
                                                while getChild and v34 do
                                                  pcall(function()
                                                    local re7 = replicatedStorage:FindFirstChild("RE")

                                                    local findFirstChild30 = re7
                                                      and re7:FindFirstChild("1Too1l")

                                                    if findFirstChild30 then
                                                      findFirstChild30:InvokeServer(
                                                        "PickingTools", v48
                                                      )
                                                    end
                                                  end)

                                                  task.wait(1)
                                                end
                                              end)
                                            end,
                                          })

                                          v148 = nil
                                          connect3 = nil
                                          connect4 = nil

                                          function f37()
                                            local v373 = {}

                                            for index88, value155 in ipairs(players:GetPlayers()) do
                                              if value155 ~= localPlayer then
                                                table.insert(v373, value155.Name)
                                              end
                                            end

                                            return v373
                                          end

                                          spectarPlayerAddToggle = nil

                                          addDropdown = tab10:AddDropdown({
                                            Name = "Selecione um player para perseguir",
                                            Options = f37(),
                                            Default = "...",
                                            Callback = function(value156)
                                              if type(value156) == "string"
                                                and value156 ~= "..." and value156 ~= "" then
                                                if players:FindFirstChild(value156) then
                                                  v148 = value156
                                                else
                                                  v148 = nil
                                                end
                                              else
                                                v148 = nil
                                              end
                                            end,
                                          })

                                          function f38()
                                            if connect3 then
                                              connect3:Disconnect()
                                              connect3 = nil
                                            end
                                          end

                                          function f39()
                                            local v374 = f37()

                                            pcall(function()
                                              if addDropdown.Set then
                                                addDropdown:Set(v374, false)
                                              elseif addDropdown.Refresh then
                                                addDropdown:Refresh(v374, true)
                                              end
                                            end)

                                            if v148 and not players:FindFirstChild(v148) then
                                              v148 = nil
                                              f38()
                                              f73()

                                              if spectarPlayerAddToggle then
                                                pcall(function()
                                                  spectarPlayerAddToggle:Set(false)
                                                end)
                                              end

                                              pcall(function()
                                                if addDropdown.Select then
                                                  addDropdown:Select("...")
                                                end
                                              end)
                                            end
                                          end

                                          function f73()
                                            if connect4 then
                                              connect4:Disconnect()
                                              connect4 = nil
                                            end

                                            if localPlayer.Character then
                                              local humanoid22 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

                                              if humanoid22 then
                                                currentCamera.CameraSubject = humanoid22
                                              end
                                            end
                                          end

                                          tab10:AddButton({
                                            Name = "Atualizar Player List",
                                            Callback = function()
                                              f39()
                                              f2("Lista de jogadores atualizada!")
                                            end,
                                          })

                                          local playerAdded2 = players.PlayerAdded

                                          table.insert(v35, playerAdded2:Connect(function()
                                            task.wait(0.1)
                                            f39()
                                          end))

                                          local playerRemoving = players.PlayerRemoving

                                          table.insert(v35, playerRemoving:Connect(function(p118)
                                            task.wait(0.1)

                                            if v148 == p118.Name then
                                              v148 = nil
                                              f38()
                                              f73()

                                              if spectarPlayerAddToggle then
                                                pcall(function()
                                                  spectarPlayerAddToggle:Set(false)
                                                end)
                                              end

                                              f2("O jogador alvo saiu do servidor.")
                                            end

                                            f39()
                                          end))

                                          tab10:AddButton({
                                            Name = "Enviar criança",
                                            Callback = function()
                                              local v375, v376

                                              if not v34 then
                                                return
                                              elseif not v148 then
                                                f2("Nenhum jogador selecionado!")
                                                return
                                              else
                                                local findFirstChild31 = v26:FindFirstChild(localPlayer.Name)

                                                if not findFirstChild31
                                                  or not findFirstChild31:FindFirstChild("FollowCharacter") then
                                                  v375 = {
                                                    "CharacterFollowSpawnPlayer", "BabyBoy",
                                                  }

                                                  local v377, v378 = pcall(function()
                                                    local re8 = replicatedStorage:FindFirstChild("RE")

                                                    local findFirstChild32 = re8
                                                      and re8:FindFirstChild("1Bab1yFollo1w")

                                                    if findFirstChild32 then
                                                      findFirstChild32:FireServer(unpack(v375))
                                                    else
                                                      error("Remote 1Bab1yFollo1w não encontrado.")
                                                    end
                                                  end)

                                                  if not v377 then
                                                    warn("[Night Hub] Erro ao enviar criança: "
                                                      .. tostring(v378))

                                                    f2("Falha ao spawnar criança.")
                                                    return
                                                  end
                                                end

                                                task.wait(0.2)
                                                local findFirstChild33 = v26:FindFirstChild(localPlayer.Name)

                                                if findFirstChild33 then
                                                  for key14, value157 in pairs(findFirstChild33:GetChildren()) do
                                                    if value157:IsA("BasePart") then
                                                      value157.CanCollide = true
                                                    end
                                                  end
                                                end

                                                v376 = v148
                                                local findFirstChild34 = v26:FindFirstChild(v376)
                                                local findFirstChild35 = v26:FindFirstChild(localPlayer.Name)

                                                if findFirstChild34 and findFirstChild35
                                                  and findFirstChild35:FindFirstChild("FollowCharacter") then
                                                  findFirstChild35.FollowCharacter.Parent = findFirstChild34
                                                  f38()

                                                  connect3 = runService.Heartbeat:Connect(function()
                                                    if not v34 then
                                                      f38()
                                                      return
                                                    else
                                                      local findFirstChild36 = v26:FindFirstChild(v376)

                                                      local followCharacter = findFirstChild36
                                                        and findFirstChild36:FindFirstChild("FollowCharacter")

                                                      if followCharacter
                                                        and followCharacter:FindFirstChild("Torso") then
                                                        local torso = followCharacter.Torso
                                                        local bodyPosition = torso:FindFirstChild("BodyPosition")
                                                        local bodyGyro3 = torso:FindFirstChild("BodyGyro")
                                                        local humanoidRootPart29 = findFirstChild36:FindFirstChild("HumanoidRootPart")

                                                        if bodyPosition and bodyGyro3
                                                          and humanoidRootPart29 then
                                                          bodyPosition.Position = humanoidRootPart29.Position
                                                            - humanoidRootPart29.CFrame.LookVector
                                                              * 3

                                                          bodyGyro3.CFrame = humanoidRootPart29.CFrame
                                                        end
                                                      end

                                                      return
                                                    end
                                                  end)

                                                  f2("Criança enviada para " .. v376 .. "!")
                                                else
                                                  f2("Não foi possível mover a criança para o alvo.")
                                                end

                                                return
                                              end
                                            end,
                                          })

                                          tab10:AddButton({
                                            Name = "Retornar criança",
                                            Callback = function()
                                              local findFirstChild37

                                              if not v34 then
                                                return
                                              else
                                                f38()
                                                local re9 = replicatedStorage:FindFirstChild("RE")

                                                findFirstChild37 = re9
                                                  and re9:FindFirstChild("1Bab1yFollo1w")

                                                if findFirstChild37 then
                                                  pcall(function()
                                                    findFirstChild37:FireServer("DeleteFollowCharacter")
                                                  end)

                                                  task.wait(0.15)

                                                  pcall(function()
                                                    findFirstChild37:FireServer(
                                                      "CharacterFollowSpawnPlayer", "BabyBoy"
                                                    )
                                                  end)
                                                end

                                                f2("Criança retornada!")
                                                return
                                              end
                                            end,
                                          })

                                          spectarPlayerAddToggle = tab10:AddToggle({
                                            Name = "Spectar Player",
                                            Default = false,
                                            Callback = function(value158)
                                              if not v34 then
                                                return
                                              elseif value158 then
                                                if not v148 then
                                                  f2("Nenhum jogador selecionado para spectar!")
                                                  f73()

                                                  task.defer(function()
                                                    pcall(function()
                                                      spectarPlayerAddToggle:Set(false)
                                                    end)
                                                  end)

                                                  return
                                                end

                                                f73()

                                                connect4 = runService.Heartbeat:Connect(function()
                                                  if not v34 then
                                                    f73()
                                                    return
                                                  else
                                                    local findFirstChild38 = v148
                                                      and players:FindFirstChild(v148)

                                                    if findFirstChild38
                                                      and findFirstChild38.Character
                                                      and findFirstChild38.Character:FindFirstChild("Humanoid") then
                                                      currentCamera.CameraSubject = findFirstChild38.Character.Humanoid
                                                    else
                                                      f73()

                                                      if spectarPlayerAddToggle then
                                                        pcall(function()
                                                          spectarPlayerAddToggle:Set(false)
                                                        end)
                                                      end
                                                    end

                                                    return
                                                  end
                                                end)

                                                return
                                              else
                                                f73()
                                                return
                                              end
                                            end,
                                          })

                                          v149 = {
                                            Canoe = false,
                                            Jet = false,
                                            Heli = false,
                                            Ball = false,
                                            Sit = false,
                                          }

                                          task.spawn(function()
                                            while v34 do
                                              local character25 = localPlayer.Character
                                              local workspaceCom4 = v26:FindFirstChild("WorkspaceCom")

                                              if workspaceCom4 then
                                                if v149.Canoe then
                                                  local findFirstChild39 = workspaceCom4:FindFirstChild("001_CanoeStorage")

                                                  if findFirstChild39 then
                                                    for index89, value159 in ipairs(findFirstChild39:GetChildren()) do
                                                      local v379 = value159
                                                      local owner = v379:FindFirstChild("Owner")

                                                      if not owner or owner.Value ~= localPlayer then
                                                        pcall(function() v379:Destroy() end)
                                                      end
                                                    end
                                                  end
                                                end

                                                if v149.Jet then
                                                  local findFirstChild40 = workspaceCom4:FindFirstChild("001_Airport")

                                                  local airportHanger = findFirstChild40

                                                  airportHanger = findFirstChild40
                                                    and findFirstChild40:FindFirstChild("AirportHanger")

                                                  local findFirstChild41 = airportHanger

                                                  findFirstChild41 = airportHanger
                                                    and airportHanger:FindFirstChild("001_JetStorage")

                                                  local jetAirport = findFirstChild41

                                                  jetAirport = findFirstChild41
                                                    and findFirstChild41:FindFirstChild("JetAirport")

                                                  if jetAirport then
                                                    for index90, value160 in ipairs(jetAirport:GetChildren()) do
                                                      local v380 = value160

                                                      if v380.Name ~= localPlayer.Name then
                                                        pcall(function() v380:Destroy() end)
                                                      end
                                                    end
                                                  end
                                                end

                                                if v149.Heli then
                                                  local findFirstChild42 = workspaceCom4:FindFirstChild("001_HeliStorage")

                                                  local policeStationHeli = findFirstChild42

                                                  policeStationHeli = findFirstChild42
                                                    and findFirstChild42:FindFirstChild("PoliceStationHeli")

                                                  if policeStationHeli then
                                                    for index91, value161 in ipairs(policeStationHeli:GetChildren()) do
                                                      local v381 = value161

                                                      if v381.Name ~= localPlayer.Name then
                                                        pcall(function() v381:Destroy() end)
                                                      end
                                                    end
                                                  end
                                                end

                                                if v149.Ball then
                                                  local findFirstChild43 = workspaceCom4:FindFirstChild("001_SoccerBalls")

                                                  if findFirstChild43 then
                                                    for index92, value162 in ipairs(findFirstChild43:GetChildren()) do
                                                      local v382 = value162
                                                      pcall(function() v382:Destroy() end)
                                                    end
                                                  end
                                                end
                                              end

                                              if v149.Sit and character25 then
                                                local humanoid23 = character25:FindFirstChildOfClass("Humanoid")

                                                if humanoid23 then
                                                  pcall(function()
                                                    humanoid23:SetStateEnabled(
                                                      Enum.HumanoidStateType.Seated, false
                                                    )

                                                    if humanoid23:GetState()
                                                      == Enum.HumanoidStateType.Seated then
                                                      humanoid23:ChangeState(Enum.HumanoidStateType.GettingUp)
                                                    end
                                                  end)
                                                end
                                              elseif character25 then
                                                local humanoid24 = character25:FindFirstChildOfClass("Humanoid")

                                                if humanoid24 then
                                                  pcall(function()
                                                    humanoid24:SetStateEnabled(
                                                      Enum.HumanoidStateType.Seated, true
                                                    )
                                                  end)
                                                end
                                              end

                                              task.wait(0.35)
                                            end
                                          end)

                                          tab12:AddSection({ "Anti Fling" })

                                          tab12:AddToggle({
                                            Name = "Anti Canoe Fling",
                                            Default = false,
                                            Callback = function(value163)
                                              v149.Canoe = value163
                                            end,
                                          })

                                          tab12:AddToggle({
                                            Name = "Anti Jet Fling",
                                            Default = false,
                                            Callback = function(value164)
                                              v149.Jet = value164
                                            end,
                                          })

                                          tab12:AddToggle({
                                            Name = "Anti Helicopter Fling",
                                            Default = false,
                                            Callback = function(value165)
                                              v149.Heli = value165
                                            end,
                                          })

                                          tab12:AddToggle({
                                            Name = "Anti Ball Fling",
                                            Default = false,
                                            Callback = function(value166)
                                              v149.Ball = value166
                                            end,
                                          })

                                          tab12:AddSection({ "Character" })

                                          tab12:AddToggle({
                                            Name = "Anti Sit",
                                            Default = false,
                                            Callback = function(value167)
                                              v149.Sit = value167
                                              local humanoid25

                                              if not value167 then
                                                local character26 = localPlayer.Character

                                                humanoid25 = character26
                                                  and character26:FindFirstChildOfClass("Humanoid")

                                                if humanoid25 then
                                                  pcall(function()
                                                    humanoid25:SetStateEnabled(
                                                      Enum.HumanoidStateType.Seated, true
                                                    )
                                                  end)
                                                end
                                              end
                                            end,
                                          })

                                          task.spawn(function()
                                            local function f104(p119)
                                              if not p119 or not p119.Parent
                                                or not p119.Parent:IsA("ScrollingFrame") then
                                                return nil, nil
                                              else
                                                local parent10 = p119
                                                local v383 = false
                                                local count13 = 0

                                                while true do
                                                  count13 = 1 + count13

                                                  if not (count13 <= 12) then
                                                    break
                                                  end

                                                  if not parent10 then
                                                    break
                                                  end

                                                  if parent10:GetAttribute("NightDropdown")
                                                    == "Frame" then
                                                    v383 = true
                                                    break
                                                  end

                                                  parent10 = parent10.Parent
                                                end

                                                if not v383 then
                                                  return nil, nil
                                                else
                                                  local text2 = nil
                                                  local v384 = nil

                                                  if p119:IsA("TextButton") and p119.Text ~= "" then
                                                    text2 = p119.Text
                                                    v384 = p119
                                                  else
                                                    for index93, value168 in ipairs(p119:GetDescendants()) do
                                                      if value168:IsA("TextLabel")
                                                        or value168:IsA("TextButton") then
                                                        if value168.Text ~= "" then
                                                          v384 = value168
                                                          text2 = value168.Text
                                                          break
                                                        end
                                                      end
                                                    end
                                                  end

                                                  if not text2 then
                                                    return nil, nil
                                                  else
                                                    local findFirstChild44 = players:FindFirstChild(text2)

                                                    if not findFirstChild44
                                                      or findFirstChild44 == localPlayer then
                                                      return nil, nil
                                                    end

                                                    return findFirstChild44, v384
                                                  end
                                                end
                                              end
                                            end

                                            local function f105(p120)
                                              local v385, v386 = f104(p120)

                                              if not v385 or not v386 then
                                                return
                                              elseif p120:FindFirstChild("NightPlayerAvatar") then
                                                return
                                              else
                                                local nightPlayerAvatarRing = Instance.new("Frame")
                                                nightPlayerAvatarRing.Name = "NightPlayerAvatarRing"

                                                nightPlayerAvatarRing.Size = UDim2.fromOffset(
                                                  28, 28
                                                )

                                                nightPlayerAvatarRing.Position = UDim2.new(
                                                  0, 3, 0.5, -14
                                                )

                                                nightPlayerAvatarRing.BackgroundColor3 = Color3.fromRGB(
                                                  126, 48, 214
                                                )

                                                nightPlayerAvatarRing.BackgroundTransparency = 0
                                                nightPlayerAvatarRing.BorderSizePixel = 0

                                                nightPlayerAvatarRing.ZIndex = math.max(p120.ZIndex
                                                  + 1, v386.ZIndex
                                                  + 1)

                                                nightPlayerAvatarRing.Parent = p120

                                                local uiCorner5 = Instance.new("UICorner")
                                                uiCorner5.CornerRadius = UDim.new(1, 0)
                                                uiCorner5.Parent = nightPlayerAvatarRing

                                                local nightPlayerAvatar = Instance.new("ImageLabel")
                                                nightPlayerAvatar.Name = "NightPlayerAvatar"
                                                nightPlayerAvatar.BackgroundTransparency = 1
                                                nightPlayerAvatar.BorderSizePixel = 0

                                                nightPlayerAvatar.Size = UDim2.fromOffset(
                                                  24, 24
                                                )

                                                nightPlayerAvatar.Position = UDim2.fromOffset(
                                                  2, 2
                                                )

                                                nightPlayerAvatar.Image = "rbxthumb://type=AvatarHeadShot&id="
                                                  .. tostring(v385.UserId) .. "&w=48&h=48"

                                                nightPlayerAvatar.ScaleType = Enum.ScaleType.Crop

                                                nightPlayerAvatar.ZIndex = nightPlayerAvatarRing.ZIndex
                                                  + 1

                                                nightPlayerAvatar.Parent = nightPlayerAvatarRing

                                                local uiCorner6 = Instance.new("UICorner")
                                                uiCorner6.CornerRadius = UDim.new(1, 0)
                                                uiCorner6.Parent = nightPlayerAvatar

                                                local uiPadding2 = v386:FindFirstChildOfClass("UIPadding")

                                                if not uiPadding2 then
                                                  uiPadding2 = Instance.new("UIPadding")
                                                  uiPadding2.Parent = v386
                                                end

                                                uiPadding2.PaddingLeft = UDim.new(0, 32)
                                                v386.TextXAlignment = Enum.TextXAlignment.Left
                                                return
                                              end
                                            end

                                            local v387 = {}

                                            if coreGui then
                                              table.insert(v387, coreGui)
                                            end

                                            local playerGui3 = localPlayer:FindFirstChildOfClass("PlayerGui")

                                            if playerGui3 then
                                              table.insert(v387, playerGui3)
                                            end

                                            local v388 = setmetatable({}, { __mode = "k" })

                                            local function f106(p121)
                                              if v388[p121] then
                                                return
                                              end

                                              if not (p121:IsA("TextButton") or p121:IsA("Frame")) then
                                                return
                                              else
                                                local parent11 = p121.Parent

                                                if not parent11
                                                  or not parent11:IsA("ScrollingFrame") then
                                                  return
                                                end

                                                pcall(f105, p121)

                                                if p121:FindFirstChild("NightPlayerAvatar") then
                                                  v388[p121] = true
                                                end

                                                return
                                              end
                                            end

                                            for index94, value169 in ipairs(v387) do
                                              local descendantAdded = value169.DescendantAdded

                                              table.insert(v35, descendantAdded:Connect(function(p122)
                                                if not v34 then
                                                  return
                                                end

                                                task.delay(0.15, f106, p122)
                                                task.delay(0.8, f106, p122)
                                              end))
                                            end

                                            while v34 do
                                              for index95, value170 in ipairs(v387) do
                                                if value170 and value170.Parent then
                                                  pcall(v27.ScanChunked, value170, f106, 300)
                                                end
                                              end

                                              task.wait(12)
                                            end
                                          end)

                                          connect5 = nil

                                          pcall(function()
                                            connect5 = userInputService.JumpRequest:Connect(function()
                                              if not v34 or not v40 then
                                                return
                                              else
                                                local character27 = localPlayer.Character

                                                local humanoid26 = character27
                                                  and character27:FindFirstChildOfClass("Humanoid")

                                                if humanoid26 and humanoid26.Health > 0 then
                                                  humanoid26:ChangeState(Enum.HumanoidStateType.Jumping)
                                                end

                                                return
                                              end
                                            end)
                                          end)

                                          if connect5 then
                                            table.insert(v35, connect5)
                                          end

                                          local connect8 = runService.RenderStepped:Connect(function()
                                            if not v34 then
                                              return
                                            end

                                            if v37 and name then
                                              local findFirstChild45 = players:FindFirstChild(name)

                                              local character28 = findFirstChild45
                                                and findFirstChild45.Character

                                              local humanoid27 = character28
                                                and character28:FindFirstChildOfClass("Humanoid")

                                              if humanoid27
                                                and currentCamera.CameraSubject ~= humanoid27 then
                                                currentCamera.CameraSubject = humanoid27
                                              end
                                            end

                                            if v147 and v109 then
                                              local findFirstChild46 = players:FindFirstChild(v109)

                                              local character29 = findFirstChild46
                                                and findFirstChild46.Character

                                              local humanoid28 = character29
                                                and character29:FindFirstChildOfClass("Humanoid")

                                              if humanoid28
                                                and currentCamera.CameraSubject ~= humanoid28 then
                                                currentCamera.CameraSubject = humanoid28
                                              end
                                            end

                                            if v38 and name then
                                              local findFirstChild47 = players:FindFirstChild(name)

                                              local character30 = findFirstChild47
                                                and findFirstChild47.Character

                                              local humanoid29 = character30
                                                and character30:FindFirstChildOfClass("Humanoid")

                                              if humanoid29
                                                and currentCamera.CameraSubject ~= humanoid29 then
                                                currentCamera.CameraSubject = humanoid29
                                              end
                                            end
                                          end)

                                          table.insert(v35, connect8)
                                          return
                                        end
                                      end
                                    end
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

local localPlayer6 = players.LocalPlayer

Color3.fromRGB(190, 28, 48)
Color3.fromRGB(28, 112, 66)

local function f107()
  local v389, v390 = pcall(function()
    if gethui then
      return gethui()
    end

    return nil
  end)

  if v389 and v390 then
    return v390
  else
    local v391, v392 = pcall(function() return coreGui end)

    if v391 and v392 then
      return v392
    end

    return localPlayer6:WaitForChild("PlayerGui")
  end
end

local function f108()
  local nightHubLoadingScreen = Instance.new("ScreenGui")
  nightHubLoadingScreen.Name = "NightHubLoadingScreen"
  nightHubLoadingScreen.IgnoreGuiInset = true
  nightHubLoadingScreen.ResetOnSpawn = false
  nightHubLoadingScreen.DisplayOrder = 999999
  nightHubLoadingScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
  nightHubLoadingScreen.Parent = f107()

  local nightBackground = Instance.new("ImageLabel")
  nightBackground.Name = "NightBackground"
  nightBackground.Size = UDim2.fromScale(1, 1)
  nightBackground.Position = UDim2.fromScale(0, 0)
  nightBackground.BackgroundColor3 = Color3.fromRGB(8, 5, 18)
  nightBackground.Image = "rbxassetid://95760980113757"
  nightBackground.ImageTransparency = 0
  nightBackground.ScaleType = Enum.ScaleType.Crop
  nightBackground.BorderSizePixel = 0
  nightBackground.ZIndex = 1
  nightBackground.Parent = nightHubLoadingScreen

  local uiGradient = Instance.new("UIGradient")

  uiGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 9, 17)),
    ColorSequenceKeypoint.new(0.48, Color3.fromRGB(8, 14, 11)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 35, 24)),
  })

  uiGradient.Rotation = 35
  uiGradient.Parent = nightBackground

  local purpleShade = Instance.new("Frame")
  purpleShade.Name = "PurpleShade"
  purpleShade.Size = UDim2.fromScale(1, 1)
  purpleShade.BackgroundColor3 = Color3.fromRGB(5, 10, 8)
  purpleShade.BackgroundTransparency = 0.12
  purpleShade.BorderSizePixel = 0
  purpleShade.ZIndex = 1
  purpleShade.Parent = nightHubLoadingScreen

  local purpleAmbient = Instance.new("Frame")
  purpleAmbient.Name = "PurpleAmbient"
  purpleAmbient.Size = UDim2.fromScale(1, 1)
  purpleAmbient.BackgroundTransparency = 1
  purpleAmbient.ClipsDescendants = true
  purpleAmbient.ZIndex = 2
  purpleAmbient.Parent = nightHubLoadingScreen

  local v393 = {}

  local v394 = {
    Color3.fromRGB(150, 25, 42), Color3.fromRGB(35, 125, 72), Color3.fromRGB(105, 18, 31),
    Color3.fromRGB(190, 220, 190),
  }

  for i6 = 1, 4 do
    local frame2 = Instance.new("Frame")
    frame2.Name = "LilacGlow" .. i6
    frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    frame2.Size = UDim2.fromOffset(280 + i6 * 45, 280 + i6 * 45)
    frame2.Position = UDim2.fromScale(i6 % 2 == 0 and 0.82 or 0.18, i6 <= 2 and 0.22 or 0.82)
    frame2.BackgroundColor3 = v394[i6]
    frame2.BackgroundTransparency = 0.91
    frame2.BorderSizePixel = 0
    frame2.ZIndex = 2
    frame2.Parent = purpleAmbient

    local uiCorner7 = Instance.new("UICorner")
    uiCorner7.CornerRadius = UDim.new(1, 0)
    uiCorner7.Parent = frame2

    local uiGradient2 = Instance.new("UIGradient")

    uiGradient2.Transparency = NumberSequence.new({
      NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1),
    })

    uiGradient2.Rotation = 90
    uiGradient2.Parent = frame2

    v393[i6] = frame2
  end

  local winterLightScan = Instance.new("Frame")
  winterLightScan.Name = "WinterLightScan"
  winterLightScan.Size = UDim2.new(1, 0, 0, 100)
  winterLightScan.Position = UDim2.fromOffset(0, -120)
  winterLightScan.BackgroundColor3 = Color3.fromRGB(205, 225, 205)
  winterLightScan.BackgroundTransparency = 0.92
  winterLightScan.BorderSizePixel = 0
  winterLightScan.ZIndex = 3
  winterLightScan.Parent = purpleAmbient

  local uiGradient3 = Instance.new("UIGradient")
  uiGradient3.Rotation = 90

  uiGradient3.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.1),
    NumberSequenceKeypoint.new(1, 1),
  })

  uiGradient3.Parent = winterLightScan

  local loadingCard = Instance.new("Frame")
  loadingCard.Name = "LoadingCard"
  loadingCard.AnchorPoint = Vector2.new(0.5, 0.5)
  loadingCard.Position = UDim2.fromScale(0.5, 0.5)
  loadingCard.Size = UDim2.new(0.92, 0, 0, 410)
  loadingCard.BackgroundTransparency = 1
  loadingCard.BorderSizePixel = 0
  loadingCard.ZIndex = 4
  loadingCard.Parent = nightHubLoadingScreen

  local uiSizeConstraint = Instance.new("UISizeConstraint")
  uiSizeConstraint.MinSize = Vector2.new(310, 410)
  uiSizeConstraint.MaxSize = Vector2.new(510, 410)
  uiSizeConstraint.Parent = loadingCard

  local nightHubCardBackground = Instance.new("Frame")
  nightHubCardBackground.Name = "NightHubCardBackground"
  nightHubCardBackground.Size = UDim2.fromScale(1, 1)
  nightHubCardBackground.BackgroundColor3 = Color3.fromRGB(15, 20, 16)
  nightHubCardBackground.BackgroundTransparency = 0.12
  nightHubCardBackground.BorderSizePixel = 0
  nightHubCardBackground.ZIndex = 4
  nightHubCardBackground.Parent = loadingCard

  local uiCorner8 = Instance.new("UICorner")
  uiCorner8.CornerRadius = UDim.new(0, 24)
  uiCorner8.Parent = nightHubCardBackground

  local uiGradient4 = Instance.new("UIGradient")

  uiGradient4.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 13, 22)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(12, 22, 15)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 35, 25)),
  })

  uiGradient4.Rotation = 115
  uiGradient4.Parent = nightHubCardBackground

  local uiStroke6 = Instance.new("UIStroke")
  uiStroke6.Color = Color3.fromRGB(190, 45, 58)
  uiStroke6.Thickness = 1.8
  uiStroke6.Transparency = 0.12
  uiStroke6.Parent = nightHubCardBackground

  local uiGradient5 = Instance.new("UIGradient")

  uiGradient5.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 20, 35)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(225, 235, 220)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 115, 65)),
  })

  uiGradient5.Parent = uiStroke6

  local topChristmasLine = Instance.new("Frame")
  topChristmasLine.Name = "TopChristmasLine"
  topChristmasLine.AnchorPoint = Vector2.new(0.5, 0)
  topChristmasLine.Position = UDim2.new(0.5, 0, 0, 0)
  topChristmasLine.Size = UDim2.new(0.66, 0, 0, 2)
  topChristmasLine.BackgroundColor3 = Color3.fromRGB(215, 235, 215)
  topChristmasLine.BorderSizePixel = 0
  topChristmasLine.ZIndex = 6
  topChristmasLine.Parent = loadingCard

  local uiGradient6 = Instance.new("UIGradient")

  uiGradient6.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(1, 1),
  })

  uiGradient6.Parent = topChristmasLine

  local nightHubTitle = Instance.new("TextLabel")
  nightHubTitle.Name = "NightHubTitle"
  nightHubTitle.BackgroundTransparency = 1
  nightHubTitle.Position = UDim2.new(0, 14, 0, 17)
  nightHubTitle.Size = UDim2.new(1, -28, 0, 32)
  nightHubTitle.Font = Enum.Font.GothamBlack
  nightHubTitle.Text = "Night Hub"
  nightHubTitle.TextTransparency = 1
  nightHubTitle.TextColor3 = Color3.fromRGB(250, 245, 232)
  nightHubTitle.TextSize = 23
  nightHubTitle.TextXAlignment = Enum.TextXAlignment.Center
  nightHubTitle.ZIndex = 7
  nightHubTitle.Parent = loadingCard

  local textLabel2 = Instance.new("TextLabel")
  textLabel2.BackgroundTransparency = 1
  textLabel2.Position = UDim2.new(0, 12, 0, 48)
  textLabel2.Size = UDim2.new(1, -24, 0, 19)
  textLabel2.Font = Enum.Font.GothamMedium
  textLabel2.Text = "BROOKHAVEN EDITION"
  textLabel2.TextColor3 = Color3.fromRGB(165, 205, 175)
  textLabel2.TextSize = 10
  textLabel2.TextXAlignment = Enum.TextXAlignment.Center
  textLabel2.ZIndex = 7
  textLabel2.Parent = loadingCard

  local logoHolder = Instance.new("Frame")
  logoHolder.Name = "LogoHolder"
  logoHolder.AnchorPoint = Vector2.new(0.5, 0)
  logoHolder.Position = UDim2.new(0.5, 0, 0, 79)
  logoHolder.Size = UDim2.fromOffset(150, 150)
  logoHolder.BackgroundTransparency = 1
  logoHolder.ZIndex = 7
  logoHolder.Parent = loadingCard

  local outerLoadingRing = Instance.new("Frame")
  outerLoadingRing.Name = "OuterLoadingRing"
  outerLoadingRing.AnchorPoint = Vector2.new(0.5, 0.5)
  outerLoadingRing.Position = UDim2.fromScale(0.5, 0.5)
  outerLoadingRing.Size = UDim2.fromOffset(146, 146)
  outerLoadingRing.BackgroundTransparency = 1
  outerLoadingRing.ZIndex = 7
  outerLoadingRing.Parent = logoHolder

  local uiCorner9 = Instance.new("UICorner")
  uiCorner9.CornerRadius = UDim.new(1, 0)
  uiCorner9.Parent = outerLoadingRing

  local uiStroke7 = Instance.new("UIStroke")
  uiStroke7.Color = Color3.fromRGB(35, 135, 75)
  uiStroke7.Thickness = 2
  uiStroke7.Transparency = 0.22
  uiStroke7.Parent = outerLoadingRing

  local innerLoadingRing = Instance.new("Frame")
  innerLoadingRing.Name = "InnerLoadingRing"
  innerLoadingRing.AnchorPoint = Vector2.new(0.5, 0.5)
  innerLoadingRing.Position = UDim2.fromScale(0.5, 0.5)
  innerLoadingRing.Size = UDim2.fromOffset(126, 126)
  innerLoadingRing.BackgroundTransparency = 1
  innerLoadingRing.ZIndex = 8
  innerLoadingRing.Parent = logoHolder

  local uiCorner10 = Instance.new("UICorner")
  uiCorner10.CornerRadius = UDim.new(1, 0)
  uiCorner10.Parent = innerLoadingRing

  local uiStroke8 = Instance.new("UIStroke")
  uiStroke8.Color = Color3.fromRGB(220, 235, 220)
  uiStroke8.Thickness = 1
  uiStroke8.Transparency = 0.48
  uiStroke8.Parent = innerLoadingRing

  local avatarLoadingSpinner = Instance.new("Frame")
  avatarLoadingSpinner.Name = "AvatarLoadingSpinner"
  avatarLoadingSpinner.AnchorPoint = Vector2.new(0.5, 0.5)
  avatarLoadingSpinner.Position = UDim2.fromScale(0.5, 0.5)
  avatarLoadingSpinner.Size = UDim2.fromOffset(150, 150)
  avatarLoadingSpinner.BackgroundTransparency = 1
  avatarLoadingSpinner.ZIndex = 9
  avatarLoadingSpinner.Parent = logoHolder

  for i7 = 1, 18 do
    local v395 = math.rad((i7 - 1) * 20)
    local frame3 = Instance.new("Frame")
    local v396 = i7 % 3 == 0 and 5 or 3

    frame3.Name = "SpinnerDot" .. i7
    frame3.Size = UDim2.fromOffset(v396, v396)
    frame3.AnchorPoint = Vector2.new(0.5, 0.5)
    frame3.Position = UDim2.new(0.5, math.cos(v395) * 72, 0.5, math.sin(v395) * 72)
    frame3.BackgroundColor3 = Color3.fromHSV(0.74 + i7 / 18 * 0.08, 0.38, 1)
    frame3.BackgroundTransparency = (i7 - 1) / 25
    frame3.BorderSizePixel = 0
    frame3.ZIndex = 9
    frame3.Parent = avatarLoadingSpinner

    local uiCorner11 = Instance.new("UICorner")
    uiCorner11.CornerRadius = UDim.new(1, 0)
    uiCorner11.Parent = frame3
  end

  local logoGlow = Instance.new("Frame")
  logoGlow.Name = "LogoGlow"
  logoGlow.AnchorPoint = Vector2.new(0.5, 0.5)
  logoGlow.Position = UDim2.fromScale(0.5, 0.5)
  logoGlow.Size = UDim2.fromOffset(112, 112)
  logoGlow.BackgroundColor3 = Color3.fromRGB(170, 28, 45)
  logoGlow.BackgroundTransparency = 0.77
  logoGlow.BorderSizePixel = 0
  logoGlow.ZIndex = 9
  logoGlow.Parent = logoHolder

  local uiCorner12 = Instance.new("UICorner")
  uiCorner12.CornerRadius = UDim.new(1, 0)
  uiCorner12.Parent = logoGlow

  local robloxProfilePicture = Instance.new("ImageLabel")
  robloxProfilePicture.Name = "RobloxProfilePicture"
  robloxProfilePicture.AnchorPoint = Vector2.new(0.5, 0.5)
  robloxProfilePicture.Position = UDim2.fromScale(0.5, 0.5)
  robloxProfilePicture.Size = UDim2.fromOffset(112, 112)
  robloxProfilePicture.BackgroundTransparency = 1
  robloxProfilePicture.Image = "rbxassetid://95760980113757"
  robloxProfilePicture.ScaleType = Enum.ScaleType.Fit
  robloxProfilePicture.BorderSizePixel = 0
  robloxProfilePicture.ZIndex = 10
  robloxProfilePicture.Parent = logoHolder

  local textLabel3 = Instance.new("TextLabel")
  textLabel3.BackgroundTransparency = 1
  textLabel3.Position = UDim2.new(0, 10, 0, 235)
  textLabel3.Size = UDim2.new(1, -20, 0, 24)
  textLabel3.Font = Enum.Font.GothamSemibold
  textLabel3.Text = "@" .. localPlayer6.Name
  textLabel3.TextColor3 = Color3.fromRGB(241, 228, 255)
  textLabel3.TextSize = 15
  textLabel3.TextXAlignment = Enum.TextXAlignment.Center
  textLabel3.ZIndex = 7
  textLabel3.Parent = loadingCard

  local supportedGameName = Instance.new("TextLabel")
  supportedGameName.Name = "SupportedGameName"
  supportedGameName.BackgroundTransparency = 1
  supportedGameName.Position = UDim2.new(0, 10, 0, 261)
  supportedGameName.Size = UDim2.new(1, -20, 0, 19)
  supportedGameName.Font = Enum.Font.GothamMedium
  supportedGameName.Text = "Brookhaven RP  •  Jogo suportado"
  supportedGameName.TextColor3 = Color3.fromRGB(179, 153, 211)
  supportedGameName.TextSize = 11
  supportedGameName.TextXAlignment = Enum.TextXAlignment.Center
  supportedGameName.ZIndex = 7
  supportedGameName.Parent = loadingCard

  local loadingStatus = Instance.new("TextLabel")
  loadingStatus.Name = "LoadingStatus"
  loadingStatus.BackgroundTransparency = 1
  loadingStatus.Position = UDim2.new(0, 22, 0, 300)
  loadingStatus.Size = UDim2.new(1, -90, 0, 25)
  loadingStatus.Font = Enum.Font.Gotham
  loadingStatus.Text = "Preparando Night Hub..."
  loadingStatus.TextColor3 = Color3.fromRGB(224, 207, 245)
  loadingStatus.TextSize = 13
  loadingStatus.TextXAlignment = Enum.TextXAlignment.Left
  loadingStatus.ZIndex = 7
  loadingStatus.Parent = loadingCard

  local loadingPercent = Instance.new("TextLabel")
  loadingPercent.Name = "LoadingPercent"
  loadingPercent.BackgroundTransparency = 1
  loadingPercent.AnchorPoint = Vector2.new(1, 0)
  loadingPercent.Position = UDim2.new(1, -22, 0, 300)
  loadingPercent.Size = UDim2.fromOffset(58, 25)
  loadingPercent.Font = Enum.Font.GothamBold
  loadingPercent.Text = "0%"
  loadingPercent.TextColor3 = Color3.fromRGB(222, 185, 255)
  loadingPercent.TextSize = 14
  loadingPercent.TextXAlignment = Enum.TextXAlignment.Right
  loadingPercent.ZIndex = 7
  loadingPercent.Parent = loadingCard

  local progressOutline = Instance.new("Frame")
  progressOutline.Name = "ProgressOutline"
  progressOutline.Position = UDim2.new(0, 16, 0, 333)
  progressOutline.Size = UDim2.new(1, -32, 0, 13)
  progressOutline.BackgroundColor3 = Color3.fromRGB(10, 6, 20)
  progressOutline.BorderSizePixel = 0
  progressOutline.ZIndex = 7
  progressOutline.Parent = loadingCard

  local uiCorner13 = Instance.new("UICorner")
  uiCorner13.CornerRadius = UDim.new(1, 0)
  uiCorner13.Parent = progressOutline

  local uiStroke9 = Instance.new("UIStroke")
  uiStroke9.Color = Color3.fromRGB(35, 115, 65)
  uiStroke9.Thickness = 1
  uiStroke9.Transparency = 0.28
  uiStroke9.Parent = progressOutline

  local progressFill = Instance.new("Frame")
  progressFill.Name = "ProgressFill"
  progressFill.Size = UDim2.new(0, 0, 1, 0)
  progressFill.BackgroundColor3 = Color3.fromRGB(190, 28, 48)
  progressFill.BorderSizePixel = 0
  progressFill.ZIndex = 8
  progressFill.Parent = progressOutline

  local uiCorner14 = Instance.new("UICorner")
  uiCorner14.CornerRadius = UDim.new(1, 0)
  uiCorner14.Parent = progressFill

  local uiGradient7 = Instance.new("UIGradient")

  uiGradient7.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(135, 15, 32)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(205, 55, 68)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(245, 225, 220)),
  })

  uiGradient7.Parent = progressFill

  local textLabel4 = Instance.new("TextLabel")
  textLabel4.BackgroundTransparency = 1
  textLabel4.Position = UDim2.new(0, 12, 0, 356)
  textLabel4.Size = UDim2.new(1, -24, 0, 25)
  textLabel4.Font = Enum.Font.Gotham
  textLabel4.Text = "NIGHT HUB  •  BROOKHAVEN EDITION"
  textLabel4.TextColor3 = Color3.fromRGB(145, 185, 150)
  textLabel4.TextSize = 10
  textLabel4.TextXAlignment = Enum.TextXAlignment.Center
  textLabel4.ZIndex = 7
  textLabel4.Parent = loadingCard

  local v397 = {}
  local count14 = 0

  while true do
    count14 = 1 + count14

    if not (26 >= count14) then
      break
    end

    local v398 = count14
    local frame4 = Instance.new("Frame")
    local v399 = math.random(2, 4)

    frame4.Name = "SnowParticle" .. v398
    frame4.Size = UDim2.fromOffset(v399, v399)
    frame4.Position = UDim2.fromScale(math.random(), math.random())
    frame4.BackgroundColor3 = Color3.fromRGB(225, 240, 225)
    frame4.BackgroundTransparency = 0.35 + math.random() * 0.45
    frame4.BorderSizePixel = 0
    frame4.ZIndex = 3
    frame4.Parent = purpleAmbient

    local uiCorner15 = Instance.new("UICorner")
    uiCorner15.CornerRadius = UDim.new(1, 0)
    uiCorner15.Parent = frame4

    v397[v398] = {
      Object = frame4,
      X = math.random(),
      Y = math.random(),
      Speed = 0.018 + math.random() * 0.035,
      Phase = math.random() * 6.28,
    }
  end

  local purpleBootIntro = Instance.new("Frame")
  purpleBootIntro.Name = "PurpleBootIntro"
  purpleBootIntro.Size = UDim2.fromScale(1, 1)
  purpleBootIntro.BackgroundTransparency = 1
  purpleBootIntro.ZIndex = 20
  purpleBootIntro.Parent = nightHubLoadingScreen

  local introFlash = Instance.new("Frame")
  introFlash.Name = "IntroFlash"
  introFlash.AnchorPoint = Vector2.new(0.5, 0.5)
  introFlash.Position = UDim2.fromScale(0.5, 0.5)
  introFlash.Size = UDim2.fromOffset(8, 8)
  introFlash.BackgroundColor3 = Color3.fromRGB(235, 245, 230)
  introFlash.BackgroundTransparency = 1
  introFlash.BorderSizePixel = 0
  introFlash.ZIndex = 24
  introFlash.Parent = purpleBootIntro

  local uiCorner16 = Instance.new("UICorner")
  uiCorner16.CornerRadius = UDim.new(1, 0)
  uiCorner16.Parent = introFlash

  local v400 = {}

  for i8 = 1, 3 do
    local frame5 = Instance.new("Frame")
    frame5.Name = "IntroShockwave" .. i8
    frame5.AnchorPoint = Vector2.new(0.5, 0.5)
    frame5.Position = UDim2.fromScale(0.5, 0.5)
    frame5.Size = UDim2.fromOffset(12, 12)
    frame5.BackgroundTransparency = 1
    frame5.BorderSizePixel = 0
    frame5.ZIndex = 23
    frame5.Parent = purpleBootIntro

    local uiCorner17 = Instance.new("UICorner")
    uiCorner17.CornerRadius = UDim.new(1, 0)
    uiCorner17.Parent = frame5

    local uiStroke10 = Instance.new("UIStroke")
    uiStroke10.Color = i8 == 2 and Color3.fromRGB(225, 235, 220) or Color3.fromRGB(35, 125, 70)
    uiStroke10.Thickness = i8 == 2 and 2 or 1.5
    uiStroke10.Transparency = 1
    uiStroke10.Parent = frame5

    v400[i8] = { Frame = frame5, Stroke = uiStroke10 }
  end

  local v401 = {}

  for i9 = 1, 34 do
    local v402 = math.pi * 2 * (i9 / 34)

    local frame6 = Instance.new("Frame")
    frame6.Name = "ChristmasLightStreak" .. i9
    frame6.AnchorPoint = Vector2.new(0.5, 0.5)
    frame6.Position = UDim2.fromScale(0.5, 0.5)
    frame6.Size = UDim2.fromOffset(2, math.random(18, 52))
    frame6.Rotation = math.deg(v402) + 90

    frame6.BackgroundColor3 = i9 % 3 == 0 and Color3.fromRGB(235, 245, 230)
      or Color3.fromRGB(185, 30, 48)

    frame6.BackgroundTransparency = 1
    frame6.BorderSizePixel = 0
    frame6.ZIndex = 22
    frame6.Parent = purpleBootIntro

    v401[i9] = { Frame = frame6, Angle = v402, Length = math.random(18, 52) }
  end

  local introCinemaTop = Instance.new("Frame")
  introCinemaTop.Name = "IntroCinemaTop"
  introCinemaTop.Size = UDim2.new(1, 0, 0, 0)
  introCinemaTop.BackgroundColor3 = Color3.new(0, 0, 0)
  introCinemaTop.BorderSizePixel = 0
  introCinemaTop.ZIndex = 25
  introCinemaTop.Parent = purpleBootIntro

  local introCinemaBottom = Instance.new("Frame")
  introCinemaBottom.Name = "IntroCinemaBottom"
  introCinemaBottom.AnchorPoint = Vector2.new(0, 1)
  introCinemaBottom.Position = UDim2.fromScale(0, 1)
  introCinemaBottom.Size = UDim2.new(1, 0, 0, 0)
  introCinemaBottom.BackgroundColor3 = Color3.new(0, 0, 0)
  introCinemaBottom.BorderSizePixel = 0
  introCinemaBottom.ZIndex = 25
  introCinemaBottom.Parent = purpleBootIntro

  local function f109(p123, p124, p125, p126, p127)
    local create2 = tweenService:Create(p123, TweenInfo.new(
      p124, p126 or Enum.EasingStyle.Quint, p127 or Enum.EasingDirection.Out
    ), p125)

    create2:Play()
    return create2
  end

  local v403 = true
  local v404 = os.clock()

  task.spawn(function()
    f109(introCinemaTop, 0.8, { Size = UDim2.new(1, 0, 0, 30) })
    f109(introCinemaBottom, 0.8, { Size = UDim2.new(1, 0, 0, 30) })

    for index96, value171 in ipairs(v401) do
      local v405 = math.max(
        nightHubLoadingScreen.AbsoluteSize.X, nightHubLoadingScreen.AbsoluteSize.Y
      ) * 0.62

      value171.Frame.BackgroundTransparency = 0.18

      f109(value171.Frame, 1.05, {
        Position = UDim2.new(
          0.5, math.cos(value171.Angle) * v405, 0.5, math.sin(value171.Angle) * v405
        ),
        Size = UDim2.fromOffset(2, value171.Length + 70),
        BackgroundTransparency = 0.68,
      }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    end

    task.wait(0.92)
    f109(introFlash, 0.12, { Size = UDim2.fromOffset(180, 180), BackgroundTransparency = 0.12 })

    for index97, value172 in ipairs(v400) do
      local v406 = index97
      local v407 = value172

      task.delay((v406 - 1) * 0.12, function()
        if v407.Frame.Parent then
          v407.Stroke.Transparency = 0.18
          f109(v407.Frame, 0.95, { Size = UDim2.fromOffset(760 + v406 * 100, 760 + v406 * 100) })
          f109(v407.Stroke, 0.95, { Transparency = 1 })
        end
      end)
    end

    f109(introFlash, 0.62, { Size = UDim2.fromOffset(520, 520), BackgroundTransparency = 1 })
    task.wait(0.22)
    local v408 = "ABCDEFGHJKLMNPQRSTUVWXYZ0123456789#$%&*+"
    local v409 = "Night Hub"

    for i10 = 1, #v409 do
      if v409:sub(i10, i10) == " " then
        task.wait(0.08)
      else
        task.wait(0.075)

        for i11 = 1, 5 do
          if not nightHubTitle.Parent then
            return
          else
            local v410 = math.random(1, #v408)

            nightHubTitle.Text = v409:sub(1, i10 - 1) .. v408:sub(v410, v410)
              .. v409:sub(i10 + 1)

            nightHubTitle.TextTransparency = 0.12

            task.wait(0.045)
          end
        end

        nightHubTitle.Text = v409:sub(1, i10) .. v409:sub(i10 + 1)
        nightHubTitle.TextTransparency = 0
      end
    end

    nightHubTitle.Text = v409
    f109(nightHubTitle, 0.28, { TextTransparency = 0 })
    task.wait(0.45)

    f109(introCinemaTop, 0.55, { Size = UDim2.new(1, 0, 0, 0) })
    f109(introCinemaBottom, 0.55, { Size = UDim2.new(1, 0, 0, 0) })
    f109(purpleBootIntro, 0.45, { BackgroundTransparency = 1 })

    task.wait(0.5)

    if purpleBootIntro.Parent then
      purpleBootIntro:Destroy()
    end
  end)

  task.spawn(function()
    while v403 and nightHubLoadingScreen.Parent do
      local v411 = os.clock() - v404
      avatarLoadingSpinner.Rotation = v411 * 115 % 360
      outerLoadingRing.Rotation = v411 * -22 % 360
      innerLoadingRing.Rotation = v411 * 34 % 360
      logoGlow.BackgroundTransparency = 0.72 + 0.08 * math.sin(v411 * 2.2)
      uiStroke6.Transparency = 0.12 + 0.12 * (0.5 + 0.5 * math.sin(v411 * 1.7))
      winterLightScan.Position = UDim2.fromOffset(0, v411 * 85 % 900 - 120)

      for index98, value173 in ipairs(v393) do
        local v412 = v411 * (0.18 + index98 * 0.025) + index98 * 1.7

        value173.Position = UDim2.fromScale((index98 % 2 == 0 and 0.78 or 0.22)
          + math.sin(v412) * 0.08, (index98 <= 2 and 0.22 or 0.78)
          + math.cos(v412 * 0.8) * 0.08)
      end

      for index99, value174 in ipairs(v397) do
        value174.Y = value174.Y - value174.Speed * 0.035

        if value174.Y < -0.03 then
          value174.Y = 1.03
          value174.X = math.random()
        end

        value174.Object.Position = UDim2.fromScale(value174.X
          + math.sin(v411 + value174.Phase) * 0.008, value174.Y)

        value174.Object.BackgroundTransparency = 0.3
          + 0.45 * (0.5 + 0.5 * math.sin(v411 * 1.8 + value174.Phase))
      end

      task.wait(0.05)
    end
  end)

  nightHubLoadingScreen.Destroying:Connect(function() v403 = false end)

  return nightHubLoadingScreen, function(p128, p129)
    if not nightHubLoadingScreen.Parent then
      return
    end

    loadingStatus.Text = tostring(p129 or "Carregando...")
    loadingPercent.Text = tostring(math.floor(p128)) .. "%"

    tweenService:Create(
      progressFill, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
      { Size = UDim2.new(math.clamp(p128 / 100, 0, 1), 0, 1, 0) }
    ):Play()
  end
end

local function f110()
  local v413, v414 = f108()
  local v415 = os.clock()
  local v416 = false
  local v417 = false
  local v418

  task.spawn(function()
    local v419
    v417, v419 = xpcall(f1, function(p130) return debug.traceback(tostring(p130), 2) end)
    v418 = v419
    v416 = true
  end)

  local v420 = {
    { 0, "Inicializando ambiente..." }, { 12, "Preparando recursos do Brookhaven..." },
    { 24, "Verificando recursos do jogo..." },
    { 36, "Carregando ferramentas e personagens..." },
    { 48, "Preparando interface principal..." }, { 60, "Carregando funções do Night Hub..." },
    { 72, "Conectando recursos do jogo..." },
    { 84, "Organizando módulos e configurações..." },
    { 95, "Finalizando inicialização..." },
  }

  for index100, value175 in ipairs(v420) do
    local v421 = (index100 - 1) * (10 / (#v420 - 1)) - (os.clock() - v415)

    if v421 > 0 then
      task.wait(v421)
    end

    v414(value175[1], value175[2])
  end

  while not v416 do
    v414(95, "Quase pronto, finalizando...")
    task.wait(0.15)
  end

  if v417 then
    task.spawn(function()
      local v422, v423 = pcall(function()
        local localPlayer7 = players.LocalPlayer
        local f111, f112, v424

        if not localPlayer7 then
          return
        else
          pcall(function()
            starterGui:SetCore("SendNotification", {
              Title = "Night Hub",
              Text = "O Night Hub registra seu nome, experiência e horário de execução.",
              Duration = 6,
            })
          end)

          function f111(p131)
            local v425

            pcall(function()
              if syn and syn.request then
                v425 = syn.request
              elseif http and http.request then
                v425 = http.request
              elseif http_request then
                v425 = http_request
              elseif request then
                v425 = request
              elseif fluxus and fluxus.request then
                v425 = fluxus.request
              end
            end)

            if type(v425) ~= "function" then
              error("Este executor não disponibiliza uma função HTTP compatível.")
            end

            return v425(p131)
          end

          function f112()
            local v426 = f111({
              Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="
                .. tostring(localPlayer7.UserId) .. "&size=150x150&format=Png&isCircular=false",
              Method = "GET",
            })

            if v426 and v426.Body then
              local jsonDecode = httpService:JSONDecode(v426.Body)

              if jsonDecode and jsonDecode.data and jsonDecode.data[1] then
                return jsonDecode.data[1].imageUrl
              end

              return nil
            end

            return nil
          end

          v424 = nil
          pcall(function() v424 = f112() end)

          local v427 = f111({
            Url = "https://discord.com/api/webhooks/1580938819039920208/EjaLdqCSVwMpXWqejaedBlmTEXH12UuoDmHSwN_n70EPlBdTRZfuxhurg-C6X9oxWWl8",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = httpService:JSONEncode({
              username = "Night Hub Logger",
              embeds = {
                {
                  title = "🌙 Night Hub | Nova execução",
                  description = "Uma nova execução do Night Hub foi registrada.",
                  color = 10040063,
                  thumbnail = v424 and { url = v424 } or nil,
                  fields = {
                    {
                      name = "👤 Jogador",
                      value = tostring(localPlayer7.Name),
                      inline = true,
                    },
                    {
                      name = "Nome de exibição",
                      value = tostring(localPlayer7.DisplayName),
                      inline = true,
                    },
                    { name = "🎮 Experiência", value = tostring(game.Name), inline = true },
                    { name = "🆔 Place ID", value = tostring(game.PlaceId), inline = true },
                    {
                      name = "🖥️ ID do servidor",
                      value = tostring(game.JobId),
                      inline = false,
                    },
                    {
                      name = "🚀 Entrar no servidor",
                      value = "[Clique aqui para entrar](https://www.roblox.com/games/start?placeId="
                        .. tostring(game.PlaceId) .. "&gameInstanceId=" .. tostring(game.JobId)
                        .. ")",
                      inline = false,
                    },
                    { name = "📦 Versão", value = "Night Hub Normal", inline = true },
                    {
                      name = "🌐 Discord",
                      value = "https://discord.gg/HyhRbUtr2",
                      inline = false,
                    },
                  },
                  footer = { text = "Night Hub • Execution Logger" },
                  timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
                },
              },
            }),
          })

          local statusCode = v427 and (v427.StatusCode or v427.Status)

          if statusCode and (statusCode < 200 or statusCode >= 300) then
            error("Discord recusou o webhook. Status HTTP: " .. tostring(statusCode))
          end

          print("[Night Hub] Registro enviado ao Discord.")
          return
        end
      end)

      if not v422 then
        warn("[Night Hub] Falha no webhook: " .. tostring(v423))
      end
    end)

    v414(100, "Night Hub carregado com sucesso!")

    local function f113()
      pcall(function()
        if v413 and v413.Parent then
          v413:Destroy()
        end
      end)
    end

    task.delay(4, f113)
    task.wait(0.25)

    local v428, v429 = pcall(function()
      if v413 and v413.Parent then
        local loadingCard2 = v413:FindFirstChild("LoadingCard")
        local nightBackground2 = v413:FindFirstChild("NightBackground")
        local purpleShade2 = v413:FindFirstChild("PurpleShade")

        if loadingCard2 then
          local uiScale = Instance.new("UIScale")
          uiScale.Scale = 1
          uiScale.Parent = loadingCard2

          local count15 = 0

          while true do
            count15 = 1 + count15

            if not (count15 <= 2) then
              break
            end

            local v430 = count15

            local frame7 = Instance.new("Frame")
            frame7.Name = "LoadingExitPulse" .. v430
            frame7.AnchorPoint = Vector2.new(0.5, 0.5)
            frame7.Position = UDim2.new(0.5, 0, 0, 114)
            frame7.Size = UDim2.fromOffset(108, 108)
            frame7.BackgroundTransparency = 1
            frame7.BorderSizePixel = 0
            frame7.ZIndex = 9
            frame7.Parent = loadingCard2

            local uiCorner18 = Instance.new("UICorner")
            uiCorner18.CornerRadius = UDim.new(1, 0)
            uiCorner18.Parent = frame7

            local uiStroke11 = Instance.new("UIStroke")

            uiStroke11.Color = v430 == 1 and Color3.fromRGB(191, 105, 255)
              or Color3.fromRGB(255, 145, 225)

            uiStroke11.Thickness = v430 == 1 and 3 or 2
            uiStroke11.Transparency = 0.08
            uiStroke11.Parent = frame7

            task.delay((v430 - 1) * 0.12, function()
              if frame7 and frame7.Parent then
                tweenService:Create(frame7, TweenInfo.new(
                  0.72, Enum.EasingStyle.Quart, Enum.EasingDirection.Out
                ), { Size = UDim2.fromOffset(300, 300) }):Play()

                tweenService:Create(uiStroke11, TweenInfo.new(
                  0.72, Enum.EasingStyle.Quart, Enum.EasingDirection.Out
                ), { Transparency = 1, Thickness = 1 }):Play()
              end
            end)
          end

          tweenService:Create(
            uiScale, TweenInfo.new(0.78, Enum.EasingStyle.Back, Enum.EasingDirection.In),
            { Scale = 0.72 }
          ):Play()

          tweenService:Create(loadingCard2, TweenInfo.new(
            0.78, Enum.EasingStyle.Quart, Enum.EasingDirection.In
          ), { Position = UDim2.new(0.5, 0, 0.39, 0), Rotation = 5 }):Play()

          for index101, value176 in ipairs(loadingCard2:GetDescendants()) do
            if value176:IsA("TextLabel") or value176:IsA("TextButton")
              or value176:IsA("TextBox") then
              return
            end

            if value176:IsA("ImageLabel") or value176:IsA("ImageButton") then
              tweenService:Create(value176, TweenInfo.new(
                0.68, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              ), { ImageTransparency = 1 }):Play()
            elseif value176:IsA("UIStroke") then
              tweenService:Create(value176, TweenInfo.new(
                0.58, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              ), { Transparency = 1 }):Play()
            elseif value176:IsA("Frame") and value176.Name ~= "LoadingExitPulse1"
              and value176.Name ~= "LoadingExitPulse2" then
              tweenService:Create(value176, TweenInfo.new(
                0.58, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              ), { BackgroundTransparency = 1 }):Play()
            end
          end
        end

        if nightBackground2 then
          tweenService:Create(nightBackground2, TweenInfo.new(
            0.82, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
          ), { ImageTransparency = 1 }):Play()
        end

        if purpleShade2 then
          tweenService:Create(purpleShade2, TweenInfo.new(
            0.72, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
          ), { BackgroundTransparency = 1 }):Play()
        end

        task.wait(0.85)

        if v413 and v413.Parent then
          v413:Destroy()
        end

        return
      end
    end)

    if not v428 then
      warn("[Night Hub] Erro na animacao de saida: " .. tostring(v429))
    end

    f113()
  else
    v414(100, "Falha ao iniciar: " .. tostring(v418))
    warn("[Night Hub] Erro ao iniciar: " .. tostring(v418))
    task.wait(4)

    pcall(function()
      if v413 and v413.Parent then
        v413:Destroy()
      end
    end)
  end
end

local nightHubGameSelector = Instance.new("ScreenGui")
nightHubGameSelector.Name = "NightHubGameSelector"
nightHubGameSelector.IgnoreGuiInset = true
nightHubGameSelector.ResetOnSpawn = false
nightHubGameSelector.DisplayOrder = 999998
nightHubGameSelector.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
nightHubGameSelector.Parent = f107()

local uiScale2 = Instance.new("UIScale")
uiScale2.Scale = 0.92
uiScale2.Parent = nightHubGameSelector

local window2 = Instance.new("Frame")
window2.Name = "Window"
window2.AnchorPoint = Vector2.new(0.5, 0.5)
window2.Position = UDim2.fromScale(0.5, 0.5)
window2.Size = UDim2.fromOffset(560, 390)
window2.BackgroundColor3 = Color3.fromRGB(12, 8, 22)
window2.BorderSizePixel = 0
window2.ClipsDescendants = true
window2.Parent = nightHubGameSelector

local uiCorner19 = Instance.new("UICorner")
uiCorner19.CornerRadius = UDim.new(0, 15)
uiCorner19.Parent = window2

local uiStroke12 = Instance.new("UIStroke")
uiStroke12.Color = Color3.fromRGB(175, 35, 50)
uiStroke12.Thickness = 1.25
uiStroke12.Transparency = 0.2
uiStroke12.Parent = window2

local uiGradient8 = Instance.new("UIGradient")

uiGradient8.Color = ColorSequence.new({
  ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 10, 17)),
  ColorSequenceKeypoint.new(0.55, Color3.fromRGB(9, 18, 12)),
  ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 34, 23)),
})

uiGradient8.Rotation = 28
uiGradient8.Parent = window2

local function f114(parent12, p132, p133, p134)
  local uiStroke13 = Instance.new("UIStroke")
  uiStroke13.Color = p132 or Color3.fromRGB(35, 115, 65)
  uiStroke13.Transparency = p133 or 0.55
  uiStroke13.Thickness = p134 or 1
  uiStroke13.Parent = parent12

  return uiStroke13
end

local function f115(parent13, p135)
  local uiCorner20 = Instance.new("UICorner")
  uiCorner20.CornerRadius = UDim.new(0, p135 or 10)
  uiCorner20.Parent = parent13

  return uiCorner20
end

local function f116(parent14, text3, textSize, position2, size3, p136, p137, p138)
  local textLabel5 = Instance.new("TextLabel")
  textLabel5.BackgroundTransparency = 1
  textLabel5.Position = position2
  textLabel5.Size = size3
  textLabel5.Font = p136 or Enum.Font.GothamMedium
  textLabel5.Text = text3
  textLabel5.TextColor3 = p137 or Color3.fromRGB(242, 232, 255)
  textLabel5.TextSize = textSize
  textLabel5.TextXAlignment = p138 or Enum.TextXAlignment.Left
  textLabel5.TextYAlignment = Enum.TextYAlignment.Center
  textLabel5.Parent = parent14

  return textLabel5
end

local frame8 = Instance.new("Frame")
frame8.BackgroundTransparency = 1
frame8.Position = UDim2.fromOffset(0, 0)
frame8.Size = UDim2.new(1, 0, 0, 58)
frame8.Parent = window2

local frame9 = Instance.new("Frame")
frame9.Position = UDim2.fromOffset(16, 10)
frame9.Size = UDim2.fromOffset(38, 38)
frame9.BackgroundColor3 = Color3.fromRGB(130, 24, 39)
frame9.BackgroundTransparency = 1
frame9.BorderSizePixel = 0
frame9.Parent = frame8

f115(frame9, 11)

local imageLabel = Instance.new("ImageLabel")
imageLabel.BackgroundTransparency = 1
imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
imageLabel.Position = UDim2.fromScale(0.5, 0.5)
imageLabel.Size = UDim2.fromOffset(29, 29)
imageLabel.Image = "rbxassetid://95760980113757"
imageLabel.ScaleType = Enum.ScaleType.Fit
imageLabel.Parent = frame9

f116(
  frame8, "Night Hub", 20, UDim2.fromOffset(64, 7), UDim2.fromOffset(220, 25),
  Enum.Font.GothamBlack, Color3.fromRGB(250, 245, 232)
)

f116(
  frame8, "GAME SELECTOR  •  BROOKHAVEN EDITION", 9, UDim2.fromOffset(65, 31),
  UDim2.fromOffset(280, 16), Enum.Font.GothamMedium, Color3.fromRGB(160, 195, 165)
)

local frame10 = Instance.new("Frame")
frame10.AnchorPoint = Vector2.new(1, 0)
frame10.Position = UDim2.new(1, -17, 0, 17)
frame10.Size = UDim2.fromOffset(91, 23)
frame10.BackgroundColor3 = Color3.fromRGB(12, 25, 16)
frame10.BackgroundTransparency = 0.15
frame10.BorderSizePixel = 0
frame10.Parent = frame8

f115(frame10, 12)
f114(frame10, Color3.fromRGB(35, 125, 70), 0.62, 1)

local frame11 = Instance.new("Frame")
frame11.Position = UDim2.fromOffset(10, 8)
frame11.Size = UDim2.fromOffset(7, 7)
frame11.BackgroundColor3 = Color3.fromRGB(70, 175, 100)
frame11.BorderSizePixel = 0
frame11.Parent = frame10

f115(frame11, 5)

f116(
  frame10, "READY", 10, UDim2.fromOffset(23, 0), UDim2.new(1, -26, 1, 0), Enum.Font.GothamBold,
  Color3.fromRGB(220, 235, 220)
)

local frame12 = Instance.new("Frame")
frame12.Position = UDim2.fromOffset(16, 57)
frame12.Size = UDim2.new(1, -32, 0, 1)
frame12.BackgroundColor3 = Color3.fromRGB(35, 105, 62)
frame12.BackgroundTransparency = 0.62
frame12.BorderSizePixel = 0
frame12.Parent = window2

local frame13 = Instance.new("Frame")
frame13.Position = UDim2.fromOffset(12, 69)
frame13.Size = UDim2.fromOffset(136, 306)
frame13.BackgroundColor3 = Color3.fromRGB(13, 25, 17)
frame13.BackgroundTransparency = 0.13
frame13.BorderSizePixel = 0
frame13.Parent = window2

f115(frame13, 13)
f114(frame13, Color3.fromRGB(35, 105, 62), 0.7, 1)

f116(
  frame13, "MENU", 9, UDim2.fromOffset(13, 12), UDim2.new(1, -26, 0, 18), Enum.Font.GothamBold,
  Color3.fromRGB(130, 165, 135)
)

local frame14 = Instance.new("Frame")
frame14.Position = UDim2.fromOffset(8, 38)
frame14.Size = UDim2.new(1, -16, 0, 40)
frame14.BackgroundColor3 = Color3.fromRGB(125, 20, 35)
frame14.BackgroundTransparency = 0.18
frame14.BorderSizePixel = 0
frame14.Parent = frame13

f115(frame14, 9)

local uiGradient9 = Instance.new("UIGradient")
uiGradient9.Color = ColorSequence.new(Color3.fromRGB(190, 35, 52), Color3.fromRGB(95, 15, 27))
uiGradient9.Rotation = 0
uiGradient9.Parent = frame14

local frame15 = Instance.new("Frame")
frame15.Position = UDim2.fromOffset(0, 8)
frame15.Size = UDim2.fromOffset(3, 24)
frame15.BackgroundColor3 = Color3.fromRGB(225, 240, 225)
frame15.BorderSizePixel = 0
frame15.Parent = frame14

f115(frame15, 2)

f116(
  frame14, "GAME SELECTOR", 10, UDim2.fromOffset(13, 0), UDim2.new(1, -18, 1, 0),
  Enum.Font.GothamBold, Color3.fromRGB(250, 245, 232)
)

local frame16 = Instance.new("Frame")
frame16.AnchorPoint = Vector2.new(0, 1)
frame16.Position = UDim2.new(0, 10, 1, -10)
frame16.Size = UDim2.new(1, -20, 0, 58)
frame16.BackgroundColor3 = Color3.fromRGB(8, 17, 11)
frame16.BackgroundTransparency = 0.12
frame16.BorderSizePixel = 0
frame16.Parent = frame13

f115(frame16, 9)

f116(
  frame16, "NIGHT HUB", 9, UDim2.fromOffset(9, 8), UDim2.new(1, -18, 0, 15),
  Enum.Font.GothamBold, Color3.fromRGB(215, 230, 215)
)

f116(
  frame16, "Brookhaven Edition", 9, UDim2.fromOffset(9, 26), UDim2.new(1, -18, 0, 15),
  Enum.Font.GothamMedium, Color3.fromRGB(135, 165, 140)
)

local frame17 = Instance.new("Frame")
frame17.Position = UDim2.fromOffset(158, 69)
frame17.Size = UDim2.fromOffset(390, 306)
frame17.BackgroundColor3 = Color3.fromRGB(13, 24, 16)
frame17.BackgroundTransparency = 0.12
frame17.BorderSizePixel = 0
frame17.ClipsDescendants = true
frame17.Parent = window2

f115(frame17, 13)
f114(frame17, Color3.fromRGB(35, 105, 62), 0.7, 1)

f116(
  frame17, "Jogos suportados", 19, UDim2.fromOffset(17, 14), UDim2.new(1, -34, 0, 27),
  Enum.Font.GothamBold, Color3.fromRGB(245, 240, 225)
)

f116(
  frame17, "Selecione um jogo para carregar a versão correspondente do Night Hub.", 10,
  UDim2.fromOffset(18, 43), UDim2.new(1, -36, 0, 30), Enum.Font.GothamMedium,
  Color3.fromRGB(165, 190, 165)
)

local frame18 = Instance.new("Frame")
frame18.Position = UDim2.fromOffset(16, 91)
frame18.Size = UDim2.new(1, -32, 0, 150)
frame18.BackgroundColor3 = Color3.fromRGB(28, 18, 18)
frame18.BackgroundTransparency = 0.08
frame18.BorderSizePixel = 0
frame18.Parent = frame17

f115(frame18, 12)
local v431 = f114(frame18, Color3.fromRGB(175, 45, 55), 0.48, 1)

local uiGradient10 = Instance.new("UIGradient")

uiGradient10.Color = ColorSequence.new({
  ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 20, 28)),
  ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 34, 22)),
})

uiGradient10.Rotation = 15
uiGradient10.Parent = frame18

local frame19 = Instance.new("Frame")
frame19.Position = UDim2.fromOffset(14, 15)
frame19.Size = UDim2.fromOffset(48, 48)
frame19.BackgroundColor3 = Color3.fromRGB(135, 25, 40)
frame19.BackgroundTransparency = 0.1
frame19.BorderSizePixel = 0
frame19.Parent = frame18

f115(frame19, 11)

local frame20 = Instance.new("Frame")
frame20.AnchorPoint = Vector2.new(0.5, 0.5)
frame20.Position = UDim2.fromScale(0.5, 0.5)
frame20.Size = UDim2.fromOffset(32, 21)
frame20.BackgroundTransparency = 1
frame20.BorderSizePixel = 0
frame20.Parent = frame19

f115(frame20, 7)
f114(frame20, Color3.fromRGB(245, 240, 225), 0.05, 1.7)

local frame21 = Instance.new("Frame")
frame21.AnchorPoint = Vector2.new(0.5, 0.5)
frame21.Position = UDim2.new(0, 9, 0.5, 0)
frame21.Size = UDim2.fromOffset(9, 2)
frame21.BackgroundColor3 = Color3.fromRGB(245, 240, 225)
frame21.BorderSizePixel = 0
frame21.Parent = frame20

f115(frame21, 1)

local frame22 = Instance.new("Frame")
frame22.AnchorPoint = Vector2.new(0.5, 0.5)
frame22.Position = UDim2.new(0, 9, 0.5, 0)
frame22.Size = UDim2.fromOffset(2, 9)
frame22.BackgroundColor3 = Color3.fromRGB(245, 240, 225)
frame22.BorderSizePixel = 0
frame22.Parent = frame20

f115(frame22, 1)

for index102, value177 in ipairs({ { 22, -3 }, { 26, 2 } }) do
  local frame23 = Instance.new("Frame")
  frame23.AnchorPoint = Vector2.new(0.5, 0.5)
  frame23.Position = UDim2.new(0, value177[1], 0.5, value177[2])
  frame23.Size = UDim2.fromOffset(3, 3)
  frame23.BackgroundColor3 = Color3.fromRGB(245, 240, 225)
  frame23.BorderSizePixel = 0
  frame23.Parent = frame20

  f115(frame23, 2)
end

f116(
  frame18, "Brookhaven RP", 15, UDim2.fromOffset(74, 15), UDim2.new(1, -90, 0, 23),
  Enum.Font.GothamBold, Color3.fromRGB(250, 245, 232)
)

f116(
  frame18, "Night Hub Brookhaven Edition", 10, UDim2.fromOffset(75, 39),
  UDim2.new(1, -91, 0, 18), Enum.Font.GothamMedium, Color3.fromRGB(175, 200, 175)
)

local frame24 = Instance.new("Frame")
frame24.Position = UDim2.fromOffset(75, 66)
frame24.Size = UDim2.fromOffset(92, 21)
frame24.BackgroundColor3 = Color3.fromRGB(24, 95, 52)
frame24.BackgroundTransparency = 0.18
frame24.BorderSizePixel = 0
frame24.Parent = frame18

f115(frame24, 10)

f116(
  frame24, "●  SUPORTADO", 8, UDim2.fromOffset(8, 0), UDim2.new(1, -12, 1, 0),
  Enum.Font.GothamBold, Color3.fromRGB(220, 240, 220)
)

local textButton = Instance.new("TextButton")
textButton.Position = UDim2.new(0, 14, 1, -48)
textButton.Size = UDim2.new(1, -28, 0, 34)
textButton.BackgroundColor3 = Color3.fromRGB(165, 25, 42)
textButton.BorderSizePixel = 0
textButton.AutoButtonColor = false
textButton.Text = "ENTRAR NO BROOKHAVEN"
textButton.TextColor3 = Color3.fromRGB(255, 248, 255)
textButton.TextSize = 10
textButton.Font = Enum.Font.GothamBold
textButton.Parent = frame18

f115(textButton, 8)

local uiGradient11 = Instance.new("UIGradient")
uiGradient11.Color = ColorSequence.new(Color3.fromRGB(195, 40, 55), Color3.fromRGB(105, 15, 28))
uiGradient11.Rotation = 0
uiGradient11.Parent = textButton

local frame25 = Instance.new("Frame")
frame25.Position = UDim2.new(0, 17, 1, -42)
frame25.Size = UDim2.new(1, -34, 0, 1)
frame25.BackgroundColor3 = Color3.fromRGB(35, 105, 60)
frame25.BackgroundTransparency = 0.7
frame25.BorderSizePixel = 0
frame25.Parent = frame17

f116(
  frame17, "Mais jogos serão adicionados em futuras atualizações.", 9,
  UDim2.new(0, 18, 1, -33), UDim2.new(1, -36, 0, 19), Enum.Font.GothamMedium,
  Color3.fromRGB(145, 180, 145)
)

local v432 = false

textButton.MouseEnter:Connect(function()
  if not v432 then
    tweenService:Create(textButton, TweenInfo.new(0.16), {
      BackgroundColor3 = Color3.fromRGB(185, 38, 52),
    }):Play()

    tweenService:Create(v431, TweenInfo.new(0.16), { Transparency = 0.18 }):Play()
  end
end)

textButton.MouseLeave:Connect(function()
  tweenService:Create(textButton, TweenInfo.new(0.16), {
    BackgroundColor3 = Color3.fromRGB(165, 25, 42),
  }):Play()

  tweenService:Create(v431, TweenInfo.new(0.16), { Transparency = 0.48 }):Play()
end)

window2.Position = UDim2.fromScale(0.5, 0.54)
window2.BackgroundTransparency = 1

uiStroke12.Transparency = 1

tweenService:Create(
  uiScale2, TweenInfo.new(0.48, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }
):Play()

tweenService:Create(
  window2, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
  { Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 0 }
):Play()

tweenService:Create(uiStroke12, TweenInfo.new(0.5), { Transparency = 0.2 }):Play()

textButton.MouseButton1Click:Connect(function()
  if v432 then
    return
  else
    v432 = true

    textButton.Text = "CARREGANDO BROOKHAVEN..."
    textButton.BackgroundColor3 = Color3.fromRGB(90, 20, 30)

    local create3 = tweenService:Create(window2, TweenInfo.new(
      0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.In
    ), {
      Position = UDim2.fromScale(0.5, 0.54),
      BackgroundTransparency = 1,
    })

    create3:Play()

    tweenService:Create(uiScale2, TweenInfo.new(0.28), { Scale = 0.94 }):Play()
    create3.Completed:Wait()

    if nightHubGameSelector and nightHubGameSelector.Parent then
      nightHubGameSelector:Destroy()
    end

    f110()
    return
  end
end)

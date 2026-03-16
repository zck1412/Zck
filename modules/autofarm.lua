local function GetClosestEnemy(root)

    local closest
    local dist = math.huge

    for _,npc in pairs(workspace.NPCs:GetChildren()) do

        for _,name in pairs(EnemyNames) do

            if npc.Name == name then

                local hum = npc:FindFirstChild("Humanoid")
                local r = npc:FindFirstChild("HumanoidRootPart")

                if hum and r and hum.Health > 0 then

                    local d = (root.Position - r.Position).Magnitude

                    if d < dist then
                        dist = d
                        closest = npc
                    end

                end

            end

        end

    end

    return closest
end

local HitRemote =
RS:WaitForChild("CombatSystem")
:WaitForChild("Remotes")
:WaitForChild("RequestHit")

while true do
    task.wait(0.1)

    if not AutoFarm then
        continue
    end

    local Character = GetCharacter()
    local Root = Character:WaitForChild("HumanoidRootPart")

    EquipCombat(Character)

    RS.RemoteEvents.QuestAccept:FireServer("QuestNPC1")

    local enemy = GetClosestEnemy(Root)

    if enemy then

        local eroot = enemy:FindFirstChild("HumanoidRootPart")

        if eroot then
            Root.CFrame = eroot.CFrame * CFrame.new(0,0,2)

            for i = 1,3 do
                HitRemote:FireServer()
            end
        end

    end

end
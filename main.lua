-- ==========================================
-- TRIGGERBOT (AUTO-SHOOT WITH WALL CHECK)
-- ==========================================
task.spawn(function()
    while task.wait(0.1) do
        if Flags.Triggerbot then
            local char = player.Character
            if not char then continue end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end

            local baddies = Workspace:FindFirstChild("Baddies")
            if baddies then
                local closestZombie = nil
                local shortestDist = 30 -- Радиус действия

                for _, zombie in ipairs(baddies:GetChildren()) do
                    if zombie:IsA("Model") then
                        local zHrp = zombie:FindFirstChild("HumanoidRootPart")
                        local zHum = zombie:FindFirstChildOfClass("Humanoid")
                        if zHrp and zHum and zHum.Health > 0 then
                            local dist = (zHrp.Position - hrp.Position).Magnitude
                            if dist < shortestDist then
                                -- ПРОВЕРКА НА СТЕНУ (RAYCAST)
                                local rayOrigin = hrp.Position
                                local rayDirection = (zHrp.Position - rayOrigin).Unit * dist
                                local raycastParams = RaycastParams.new()
                                raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
                                -- Игнорируем самого игрока и самого зомби при проверке
                                raycastParams.FilterDescendantsInstances = {char, zombie}

                                local rayResult = Workspace:Raycast(rayOrigin, rayDirection, raycastParams)
                                
                                -- Если луч ничего не встретил (нет стен) ИЛИ встретил часть самого зомби
                                if not rayResult or rayResult.Instance:IsDescendantOf(zombie) then
                                    shortestDist = dist
                                    closestZombie = zHrp
                                end
                            end
                        end
                    end
                end

                if closestZombie then
                    -- Наводим камеру на зомби
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, closestZombie.Position)
                    
                    -- Эмуляция клика (выстрела)
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                    task.wait(0.05)
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                end
            end
        end
    end
end)

-- POOL GAME SECURITY
-- Scanner de diagnostico
-- Somente leitura

local Players = game:GetService("Players")
local player = Players.LocalPlayer

print("===== POOL GAME SCANNER =====")
print("Jogador:", player.Name)
print("UserId:", player.UserId)

print("\n===== LEADERSTATS =====")

local leaderstats = player:FindFirstChild("leaderstats")

if leaderstats then
    for _, obj in ipairs(leaderstats:GetChildren()) do
        if obj:IsA("ValueBase") then
            print(obj.Name, obj.Value)
        end
    end
else
    print("Leaderstats nao encontrado")
end

print("\n===== INTERFACE =====")

local gui = player:FindFirstChild("PlayerGui")

if gui then
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("TextLabel") then
            print(obj:GetFullName(), obj.Text)
        end
    end
end

print("\n===== SCAN FINALIZADO =====")

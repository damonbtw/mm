for i,v in pairs(dx9) do _G[i] = v end
local game = GetDatamodel()
local Workspace = FindFirstChild(game,"Workspace")
local Players = GetChildren(FindFirstChild(game,"Players"))
local LocalPlayer = get_localplayer()
local EveryCharacter = {}
for i,v in pairs(Players) do
    local Char = FindFirstChild(Workspace, GetName(v))
    if Char then
        EveryCharacter[GetName(v)] = Char
    end
end
for i,v in pairs(Players) do
    local Backpack = FindFirstChild(v,"Backpack")
    if Backpack then
        local gun = FindFirstChild(Backpack, "Gun")
        if gun and gun > 0 then
            local Position = GetPosition(FindFirstChild(EveryCharacter[GetName(v)],"Head"))
            local WorldScreen = WorldToScreen({Position.x, Position.y, Position.z})
            DrawCircle({WorldScreen.x,WorldScreen.y},{0,0,255},15);
        end
        local Knife = FindFirstChild(Backpack,"Knife")
        if Knife and Knife > 0 then
            local Position = GetPosition(FindFirstChild(EveryCharacter[GetName(v)],"Head"))
            local WorldScreen = WorldToScreen({Position.x, Position.y, Position.z})
            DrawCircle({WorldScreen.x,WorldScreen.y},{255,0,0},15);
        end
    end
end
for i,v in pairs(EveryCharacter) do
    local gun = FindFirstChild(v,"Gun")
    if gun and gun > 0 then
        local Position = GetPosition(FindFirstChild(v,"Head"))
        local WorldScreen = WorldToScreen({Position.x , Position.y, Position.z})
        DrawCircle({WorldScreen.x,WorldScreen.y},{0,0,255},15);
    end
    local Knife = FindFirstChild(v,"Knife")
    if Knife and Knife > 0 then
        local Position = GetPosition(FindFirstChild(v,"Head"))
        local WorldScreen = WorldToScreen({Position.x , Position.y, Position.z})
        DrawCircle({WorldScreen.x,WorldScreen.y},{255,0,0},15);
    end
end

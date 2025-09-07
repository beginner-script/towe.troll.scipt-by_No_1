
local poss = {
    Vector3.new(-44.561519622802734, 129.0523681640625, 7.086499214172363),
    Vector3.new(-44.561519622802734, 129.0523681640625, 0.9072533845901489),
    Vector3.new(-44.561519622802734, 129.0523681640625, -5.272021293640137),
    Vector3.new(-44.561519622802734, 129.0523681640625, -11.451269149780273),
    Vector3.new(-44.561519622802734, 129.0523681640625, -17.630516052246094),

}

_G.Parts = {}

for _, part in ipairs(workspace:GetChildren()) do
    if part:IsA('BasePart') and table.find(poss, part.Position) then
        warn(part)
        table.insert(_G.Parts, part)
    end
end
print('done!!')
table.foreach(_G.Parts, print)


while task.wait(.1) do
for _, part in ipairs(_G.Parts) do
firetouchinterest(game.Players.LocalPlayer.Character.Head, part, 0)
task.wait(.1)
firetouchinterest(game.Players.LocalPlayer.Character.Head, part, 1)
end
end

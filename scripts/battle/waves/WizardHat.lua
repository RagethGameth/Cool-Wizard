local WizardHat, super = Class(Wave)

function WizardHat:onStart()
    -- Every 0.33 seconds...
    local arena = Game.battle.arena
    Wave:setArenaSize(300, 100)
    -- local hat = self:spawnBulletTo(arena, "WizardHat", arena.width / 2, -10, math.rad(0), -8)
    local hat = self:spawnBulletTo(arena, "WizardHat", arena.width / 2, -10, math.rad(0))
    self.time = 10
    hat.layer = 2
      local pause = 0
    self.timer:every(1 / 60, function()
            -- Spawn smallbullet going left with speed 8 (see scripts/battle/bullets/smallbullet.lua)
        pause = 1 + pause
        if pause < 0 then 
            local bullet = self:spawnBulletTo(arena, "smallbullet", hat.x, hat.y * 5, math.rad(90), 1)     
            bullet.layer = 1
            bullet.remove_offscreen = false
        elseif pause == 15 then
            pause = math.random(-80, -60)
        end
    end)
end
function WizardHat:update()
    -- Code here gets called every frame

    super.update(self)

end

return WizardHat

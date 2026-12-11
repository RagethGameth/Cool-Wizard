local WizardHat, super = Class(Wave)

function WizardHat:onStart()
    -- Every 0.33 seconds...
    -- self.timer:every(1 / 2), function()
        -- local x = SCREEN_WIDTH - 20
        -- local y = MathUtils.random(Game.battle.arena.top, Game.battle.arena.bottom)
        -- local bullet = self:spawnBullet("smallbullet", x, y, math.rad(180), 8)local arena = Game.battle.arena
    Wave:setArenaSize(300, 100)
    local arena = Game.battle.arena
    -- local hat = self:spawnBulletTo(arena, "WizardHat", arena.width / 2, -10, math.rad(0), -8)
    local hat = self:spawnBulletTo(arena, "WizardHat", arena.width / 2, -10, math.rad(0))
    self.time = 10
    hat.layer = 2
    --   local pause = 0
    local gapX = arena.width / 2
    local gapUpdated = false
    -- local gap = false
    self.timer:every(1 / 60, function()
            -- Spawn smallbullet going left with speed 8 (see scripts/battle/bullets/smallbullet.lua)
        -- pause = 1 + pause
        -- if pause < 0 then 
        --     local bullet = self:spawnBulletTo(arena, "smallbullet", hat.x, hat.y * 5, math.rad(90), 2)     
        --     bullet.layer = 1
        --     bullet.remove_offscreen = false
        -- elseif pause == 15 then
        --     pause = math.random(-70, -35)
        -- end
        if math.abs(hat.x - arena.width / 2) < 140 then
            gapUpdated = false
        elseif not gapUpdated then
            gapX = arena.width / 2 + math.random(-100, 100)
            gapUpdated = true
        end
        if math.abs(hat.x - gapX) > 30 then
            -- if gap then
            --     gap = false
            --     gapX = arena.width / 2 + math.random(-50, 50)
            -- end
            local bullet = self:spawnBulletTo(arena, "smallbullet", hat.x, hat.y * 5, math.rad(90), 4)
            bullet.layer = 1
            bullet.remove_offscreen = false
        -- elseif math.abs(hat.x - gapX) <=   30 then
        --     gap = true
        end
    end)
    self.timer:every(1 / 3, function()
        local x = SCREEN_WIDTH - SCREEN_WIDTH - 20
        -- Get a random Y position between the top and the bottom of the arena
        local y = MathUtils.random(Game.battle.arena.top, Game.battle.arena.bottom)

        -- Spawn smallbullet going left with speed 8 (see scripts/battle/bullets/smallbullet.lua)
        local bullet = self:spawnBullet("smallbullet", x, y, math.rad(180), -8)
    end)
end

function WizardHat:update()
    -- Code here gets called every frame

    super.update(self)

end

return WizardHat

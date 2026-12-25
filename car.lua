local car = {}
function car.draw(x, y)
    -- body
    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", x, 50 + 30, 160, 40, 10, 10)

    -- roof
    love.graphics.polygon("fill", x+30,y+30, x+55,y, x+110,y, x+135,y+30)

    -- windows
    love.graphics.setColor(0.6, 0.85, 1)
    love.graphics.polygon("fill", x+42,y+28, x+60,y+6, x+80,y+6, x+80,y+28)
    love.graphics.polygon("fill", x+86,y+28, x+86,y+6, x+106,y+6, x+124,y+28)

    -- headlight
    love.graphics.setColor(1, 1, 0)
    love.graphics.rectangle("fill", x+150, y+40, 10, 10)

end

    -- wheels: dark grey tyre, light centre
    -- for _, wheelX in ipairs({ x+35, x+125 }) do
    --     love.graphics.setColor(0.2, 0.2, 0.2)
    --     love.graphics.circle("fill", wheelX, y+70, 18)
    --     love.graphics.setColor(0.8, 0.8, 0.8)
    --     love.graphics.circle("fill", wheelX, y+70, 7)
    -- end

    love.graphics.setColor(1, 1, 1)


function love.draw()
    drawCar(300, 250)
end
return car

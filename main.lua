local ss = require("startscrean")
local es = require("endgame")
local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest")

function love.load()
  tfont = love.graphics.newFont(50)
  font = love.graphics.newFont(25)
  resetGame()
  start = "start"
end

function resetGame()
  lives = 3
  carpoints = {x=330,y=470,radius=50,width=50,height=80,speed=500}
end

function love.keypressed(key)
  print("you pressed: "..key)
  if (key=="return" or key == "kpenter") and start ~='play' then
    resetGame()
    love.graphics.setColor(1,1,1)
    start = 'play'
  end
end


function love.update(dt)

  if start~="play" then
    return
  end
  if love.keyboard.isDown("left") then carpoints.x = carpoints.x - carpoints.speed * dt end
  if love.keyboard.isDown("right") then carpoints.x = carpoints.x + carpoints.speed * dt end
  if love.keyboard.isDown("up") then carpoints.y = carpoints.y - carpoints.speed * dt end
  if love.keyboard.isDown("down") then carpoints.y = carpoints.y + carpoints.speed * dt end
  if carpoints.x>=690 then carpoints.x = 690 end
  if carpoints.y>=480 then carpoints.y = 480 end
  if carpoints.x<-10 then carpoints.x = -10 end
  if carpoints.y<-10 then carpoints.y = -10  end
  if lives==0 then
    start = "over"
    carpoints.x=375
    carpoints.y=510
  end

end


function love.draw()
  if start == "start" then
    ss.draw()
    return
  end

  -- love.graphics.rectangle("fill",carpoints.x,carpoints.y,carpoints.width,carpoints.height)
  love.graphics.print("Lives: "..lives,10,6,0,1.5)
  love.graphics.draw(sprite, carpoints.x, carpoints.y,0, 4, 4)
  love.graphics.line(200,0,200,600)
  love.graphics.line(400,0,400,600)
  love.graphics.line(600,0,600,600)
end



-- function love.keypressed(key)
--   if key == "escape" then
--     love.event.quit()
--   end
-- end

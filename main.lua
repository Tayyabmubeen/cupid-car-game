local ss = require("startscrean")
local es = require("endgame")
local song = love.audio.newSource("music/song.wav", "stream")
song:setLooping(true)
local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest")
local sprite2 = love.graphics.newImage("sprites/sprite-2.png")
sprite2:setFilter("nearest", "nearest")
local soundEffect = love.audio.newSource("sfx/sound-effect.wav", "static")
local soundEffect2 = love.audio.newSource("sfx/sound-effect-2.wav", "static")




function love.load()
  tfont = love.graphics.newFont(50)
  font = love.graphics.newFont(25)
  resetGame()
  start = "start"
end

function resetGame()
  song:play()
  lives = 3
  score = 0
  Fires = 0
  pscore = 0
  timer = 0
  firetimer = 0
  flag = false
  firepoints = {x=0,y=0,speed=600}
  carpoints = {x=330,y=470,radius=50,width=50,height=80,speed=500}
  hurdles = {}
  for i = 1,3 do
    local hurdle ={}
    resethurdle(hurdle)
    hurdle.y=-i*200
    table.insert(hurdles,hurdle)
  end
end

function resethurdle(hurdle)
  hurdle.width = love.math.random(70,120)
  hurdle.height = love.math.random(80,170)
  hurdle.speed = love.math.random(400,600)
  hurdle.x = love.math.random(0,3)*200+100-hurdle.width/2
  hurdle.y = -hurdle.height
end

function love.keypressed(key)
  print("you pressed: "..key)
  if (key=="return" or key == "kpenter") and start ~='play' then
    resetGame()
    love.graphics.setColor(1,1,1)
    start = 'play'
  end
  if key == "escape" then
    love.event.quit()
  end
  if key=="space" and Fires>0 then
    flag = true
end

function love.update(dt)
  if start~="play" then
    return
  end
  local w = sprite:getWidth()*4
  local h = sprite:getHeight()*4
  for i,hurdle in ipairs(hurdles) do
    hurdle.y = hurdle.y+hurdle.speed*dt
    local c = (hurdle.x<carpoints.x+w and hurdle.x+hurdle.width>carpoints.x) and (hurdle.y<carpoints.y+h and hurdle.y+hurdle.height > carpoints.y)
    local x = (hurdle.x<firepoints.x and hurdle.x+hurdle.width>firepoints.x) and (hurdle.y<firepoints.y and hurdle.y+hurdle.height > firepoints.y)
    if x then
        soundEffect2:clone():play()
        hurdle.y = 1000
        firepoints.y = 100000
    end
    if c then
      soundEffect:clone():play()
      lives = lives-1
      timer = 1
      resethurdle(hurdle)
    end
    if hurdle.y>600 then
        score = score+1
        pscore = pscore+1
        resethurdle(hurdle)
    end

  end
  if pscore>=8 then
      if Fires<2 then
        Fires = Fires+1
        pscore = 0
      end
  pscore = 0
  end
  if timer>0 then
    timer = timer-dt

  end
  if flag then
      Fires = Fires-1
      firepoints.x = carpoints.x+60
      firepoints.y = carpoints.y+30
      firetimer = 2
  end

  if firetimer>0 then
      firetimer = firetimer-dt
      firepoints.y = firepoints.y-firepoints.speed*dt
  end

  if love.keyboard.isDown("left") then carpoints.x = carpoints.x - carpoints.speed * dt end
  if love.keyboard.isDown("right") then carpoints.x = carpoints.x + carpoints.speed * dt end
  if love.keyboard.isDown("up") then carpoints.y = carpoints.y - carpoints.speed * dt end
  if love.keyboard.isDown("down") then carpoints.y = carpoints.y + carpoints.speed * dt end
  if carpoints.x>=690 then carpoints.x = 690 end
  if carpoints.y>=480 then carpoints.y = 480 end
  if carpoints.x<-10 then carpoints.x = -10 end
  if carpoints.y<-10 then carpoints.y = -10  end
  if lives<=0 then
    start = "over"
    love.audio.stop()
    carpoints.x=375
    carpoints.y=510
  end

end




function love.draw()
  if start == "start" then
    ss.draw()
    return
  end
  if start== "over" then
    es.draw()
    return
  end
  if timer<1 and timer >0 then
    love.graphics.draw(sprite2,carpoints.x,carpoints.y-50,0,5,5)
  end
  if firetimer>0 then
      love.graphics.setColor(1,0,.3)
      love.graphics.rectangle("fill",firepoints.x,firepoints.y-50,8,50)
      flag = false
  end

  love.graphics.setColor(.3,.5,.9)
  love.graphics.print("Score: "..score,200,10)
  love.graphics.setColor(1,1,1)

  for i,hurdle in ipairs(hurdles) do
    love.graphics.rectangle("fill",hurdle.x,hurdle.y,hurdle.width,hurdle.height)
  end
  love.graphics.print("Fire(s): "..Fires,380,10)
  love.graphics.print("Lives: "..lives,10,6,0,1.1)
  love.graphics.draw(sprite, carpoints.x, carpoints.y,0, 4, 4)
  love.graphics.line(200,0,200,600)
  love.graphics.line(400,0,400,600)
  love.graphics.line(600,0,600,600)
  end
end



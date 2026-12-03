local key = "nauvis-grace-minutes"
local function duration() return settings.global[key].value * 3600 end
local function update()
  local s = storage.grace
  local surface = game.surfaces["nauvis"]
  if not s or not surface or s.finished then return end
  local remaining = s.started + duration() - game.tick
  if remaining <= 0 then
    if s.active then surface.peaceful_mode = s.original end
    s.active = false
    s.finished = true
    game.print({"nauvis-grace.ended"})
    return
  end
  if not s.active then
    s.original = surface.peaceful_mode
    surface.peaceful_mode = true
    s.active = true
    game.print({"nauvis-grace.started", math.ceil(remaining/3600)})
  end
  if remaining <= 18000 and not s.warned then
    s.warned = true
    game.print({"nauvis-grace.warning"})
  end
end
script.on_init(function()
  storage.grace = {started=game.tick, active=false, finished=false}
  update()
end)
script.on_configuration_changed(function()
  if not storage.grace then storage.grace = {started=game.tick, active=false, finished=false} end
  update()
end)
script.on_nth_tick(60, update)
script.on_event(defines.events.on_runtime_mod_setting_changed, function(event)
  if event.setting ~= key then return end
  local s = storage.grace
  if s and not s.finished then
    s.warned = false
    update()
  end
end)
commands.add_command("nauvis-grace", "Show remaining grace time.", function(event)
  local s = storage.grace
  local msg
  if s and not s.finished then
    local seconds = math.max(0, math.ceil((s.started+duration()-game.tick)/60))
    msg = {"nauvis-grace.status", math.floor(seconds/3600), math.floor(seconds/60)%60, seconds%60}
  else msg = {"nauvis-grace.ended"} end
  if event.player_index then game.get_player(event.player_index).print(msg) else game.print(msg) end
end)

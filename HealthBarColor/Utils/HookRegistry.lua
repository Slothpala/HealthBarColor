local _, addonTable = ...
addonTable.hooks = {}
local HooksMixin = addonTable.hooks

local _G = _G
local hooksecurefunc = hooksecurefunc
local tostring = tostring
local next = next
local pairs = pairs

local hooked = {}
local callbacks = {}
local registry = {}

function HooksMixin:HookScript(frame, handler, callback)
  local func = type(callback) == "string" and self[callback] or callback
  local id = tostring(self) .. tostring(frame) .. tostring(handler)
  if not callbacks[frame] then
    callbacks[frame] = {}
  end
  if not callbacks[frame][handler] then
    callbacks[frame][handler] = {}
  end
  local handlerCallbacks = callbacks[frame][handler]
  handlerCallbacks[self] = func
  if not hooked[frame] or not hooked[frame][handler] then
    frame:HookScript(handler, function(...)
      for _, cb in next, handlerCallbacks do
        cb(...)
      end
    end)
    if not hooked[frame] then
      hooked[frame] = {}
    end
    hooked[frame][handler] = true
  end
  if not registry[self] then
    registry[self] = {}
  end
  registry[self][id] =
  {
    ["key1"] = frame,
    ["key2"] = handler,
  }
end

function HooksMixin:HookFunc(arg1, arg2, arg3)
  local obj, functionName, hookfunc = nil, nil, nil
  if type(arg1) == "table" then
    obj = arg1
    functionName = arg2
    hookfunc = arg3
  else
    obj = _G
    functionName = arg1
    hookfunc = arg2
  end
  local id = tostring(self) .. tostring(obj) .. tostring(functionName)
  hookfunc = type(hookfunc) == "string" and self[hookfunc] or hookfunc
  if not callbacks[obj] then
    callbacks[obj] = {}
  end
  if not callbacks[obj][functionName] then
    callbacks[obj][functionName] = {}
  end
  local funcCallbacks = callbacks[obj][functionName]
  funcCallbacks[self] = hookfunc
  if not hooked[obj] or not hooked[obj][functionName] then
    hooksecurefunc(obj, functionName, function(...)
      for _, cb in next, funcCallbacks do
        cb(...)
      end
    end)
    if not hooked[obj] then
      hooked[obj] = {}
    end
    hooked[obj][functionName] = true
  end
  if not registry[self] then
    registry[self] = {}
  end
  registry[self][id] =
  {
    ["key1"] = obj,
    ["key2"] = functionName,
  }
end

function HooksMixin:DisableHooks()
  if not registry[self] then
    return
  end
  for id, entry in pairs(registry[self]) do
    callbacks[entry.key1][entry.key2][self] = nil
    registry[self][id] = nil
  end
end

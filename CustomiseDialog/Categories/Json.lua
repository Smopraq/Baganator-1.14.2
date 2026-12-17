-- 1.14.2 port: this client has no C_EncodingUtil, which upstream uses for its
-- import and export texts. This reads and writes the JSON kind of those texts.
local ESCAPES = {
  ['"'] = '\\"',
  ["\\"] = "\\\\",
  ["\b"] = "\\b",
  ["\f"] = "\\f",
  ["\n"] = "\\n",
  ["\r"] = "\\r",
  ["\t"] = "\\t",
  -- A single | starts a colour or link code in text boxes
  ["|"] = "\\u007c",
}

local function EncodeString(text)
  return '"' .. text:gsub('[%c"\\|]', function(c)
    return ESCAPES[c] or ("\\u%04x"):format(c:byte())
  end) .. '"'
end

local function Encode(value)
  local valueType = type(value)
  if valueType == "string" then
    return EncodeString(value)
  elseif valueType == "number" then
    return value == math.floor(value) and ("%d"):format(value) or tostring(value)
  elseif valueType == "boolean" then
    return tostring(value)
  elseif valueType == "table" then
    local parts = {}
    if #value > 0 or next(value) == nil then
      for _, entry in ipairs(value) do
        table.insert(parts, Encode(entry))
      end
      return "[" .. table.concat(parts, ",") .. "]"
    end
    local keys = {}
    for key in pairs(value) do
      table.insert(keys, key)
    end
    table.sort(keys)
    for _, key in ipairs(keys) do
      table.insert(parts, EncodeString(key) .. ":" .. Encode(value[key]))
    end
    return "{" .. table.concat(parts, ",") .. "}"
  end
  error("Can't export a " .. valueType)
end

local UNESCAPES = {b = "\b", f = "\f", n = "\n", r = "\r", t = "\t", ['"'] = '"', ["\\"] = "\\", ["/"] = "/"}

local function ToUTF8(code)
  if code < 0x80 then
    return string.char(code)
  elseif code < 0x800 then
    return string.char(0xC0 + math.floor(code / 0x40), 0x80 + code % 0x40)
  elseif code < 0x10000 then
    return string.char(0xE0 + math.floor(code / 0x1000), 0x80 + math.floor(code / 0x40) % 0x40, 0x80 + code % 0x40)
  else
    return string.char(0xF0 + math.floor(code / 0x40000), 0x80 + math.floor(code / 0x1000) % 0x40, 0x80 + math.floor(code / 0x40) % 0x40, 0x80 + code % 0x40)
  end
end

local function SkipSpace(text, position)
  return text:find("[^ \t\r\n]", position) or #text + 1
end

local function DecodeString(text, position)
  local parts = {}
  position = position + 1
  while true do
    local stop = text:find('["\\]', position)
    if not stop then
      error("Unfinished string")
    end
    table.insert(parts, text:sub(position, stop - 1))
    if text:sub(stop, stop) == '"' then
      return table.concat(parts), stop + 1
    end
    local escape = text:sub(stop + 1, stop + 1)
    if escape == "u" then
      local code = tonumber(text:match("^%x%x%x%x", stop + 2) or error("Bad escape"), 16)
      position = stop + 6
      if code >= 0xD800 and code < 0xDC00 then -- First half of a pair
        local low = tonumber(text:match("^\\u(%x%x%x%x)", position) or error("Bad escape"), 16)
        code = 0x10000 + (code - 0xD800) * 0x400 + (low - 0xDC00)
        position = position + 6
      end
      table.insert(parts, ToUTF8(code))
    else
      table.insert(parts, UNESCAPES[escape] or error("Bad escape"))
      position = stop + 2
    end
  end
end

local LITERALS = {["true"] = true, ["false"] = false}

local Decode
function Decode(text, position, depth)
  if depth > 20 then
    error("Too many levels")
  end
  position = SkipSpace(text, position)
  local first = text:sub(position, position)
  if first == '"' then
    return DecodeString(text, position)
  elseif first == "{" or first == "[" then
    local result = {}
    local close = first == "{" and "}" or "]"
    position = SkipSpace(text, position + 1)
    if text:sub(position, position) == close then
      return result, position + 1
    end
    local index = 0
    while true do
      local key
      if first == "{" then
        position = SkipSpace(text, position)
        if text:sub(position, position) ~= '"' then
          error("Missing name")
        end
        key, position = DecodeString(text, position)
        position = SkipSpace(text, position)
        if text:sub(position, position) ~= ":" then
          error("Missing colon")
        end
        position = position + 1
      else
        index = index + 1
        key = index
      end
      result[key], position = Decode(text, position, depth + 1)
      position = SkipSpace(text, position)
      local separator = text:sub(position, position)
      position = position + 1
      if separator == close then
        return result, position
      elseif separator ~= "," then
        error("Missing comma")
      end
    end
  end

  local word = text:match("^%a+", position)
  if word == "null" then
    return nil, position + 4
  elseif word and LITERALS[word] ~= nil then
    return LITERALS[word], position + #word
  end
  local number = text:match("^-?%d[%d%.eE%+%-]*", position)
  return tonumber(number) or error("Unknown value"), position + #number
end

function Baganator.CustomiseDialog.EncodeJSON(value)
  return Encode(value)
end

-- Raises an error when the text isn't valid
function Baganator.CustomiseDialog.DecodeJSON(text)
  local result, position = Decode(text, 1, 1)
  if SkipSpace(text, position) <= #text then
    error("Text after the end")
  end
  return result
end

local stationName = "你的车站名"

-- 构造最严谨的结构
local entry = {
    instruction = {
        id = "create:destination",
        data = {
            text = stationName
        }
    },
    conditions = {
        { -- 第一组条件
            { -- 组内的第一个子条件
                id = "create:time_passed",
                data = {
                    value = 5,
                    time_unit = 0 -- 0=秒, 1=分
                }
            }
        }
    }
}

-- 组装成 Schedule
local schedule = {
    cyclic = true,
    entries = { [1] = entry } -- 强制指定索引为 1
}

-- 打印一下结构看看是否为空
if #schedule.entries == 0 then
    print("错误：Lua 无法识别 entries 数组")
else
    local success, err = pcall(function()
        station.setStationSchedule(schedule)
    end)
    
    if not success then
        print("写入失败: " .. tostring(err))
    else
        print("时刻表写入成功！")
    end
end
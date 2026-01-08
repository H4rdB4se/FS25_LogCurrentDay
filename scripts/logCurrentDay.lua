--[[
Script to log the current in-game day and period into an XML file, if running on a dedicated server.
This can be useful for external applications that need to track the game's progress.

Author:  H4rd_B4se
Version: 1.0

License (MIT):
Copyright 2025 H4rd_B4se

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
]]


LogCurrentDay = Mod:init()
LogCurrentDay.MOD_NAME = g_currentModName
LogCurrentDay.MOD_SETTINGS_DIR = g_currentModSettingsDirectory
LogCurrentDay.ROOT_NODE = "logCurrentDay"
LogCurrentDay.XML_FILENAME = Utils.getFilename("logCurrentDay.xml", LogCurrentDay.MOD_SETTINGS_DIR)

createFolder(LogCurrentDay.MOD_SETTINGS_DIR)

function LogCurrentDay:afterLoadMapFinished(filename)
    if self:getIsDedicatedServer() then
        writeToXML(g_currentMission.environment.currentDay, g_currentMission.environment.currentPeriod)
    end
end

function getXMLFile()
    local created = false
    local xmlFile = loadXMLFile("logCurrentDay", LogCurrentDay.XML_FILENAME)

    if xmlFile == 0 then
        print("No logCurrentDay.xml found. Creating new one.")
        xmlFile = createXMLFile("logCurrentDay", LogCurrentDay.XML_FILENAME, LogCurrentDay.ROOT_NODE)
        created = true
    end

    if xmlFile == 0 then
        if created then
            print("Failed to create logCurrentDay.xml. Please check your permissions.")
        else
            print("Failed to load logCurrentDay.xml. Please check your permissions.")
        end
    end

    return xmlFile
end

function writeToXML(currentDay, currentPeriod)
    local xmlFile = getXMLFile()

    if xmlFile == 0 then
        return
    end

    setXMLInt(xmlFile, LogCurrentDay.ROOT_NODE .. ".currentDay", currentDay)
    setXMLInt(xmlFile, LogCurrentDay.ROOT_NODE .. ".currentPeriod", currentPeriod)
    saveXMLFile(xmlFile)
end

function LogCurrentDay:onDayChanged() 
    if self:getIsDedicatedServer() then
        writeToXML(g_currentMission.environment.currentDay, g_currentMission.environment.currentPeriod)
    end
end

# FS25 Log Current Day

This is a simple mod for Farming Simulator 25 that saves the current in-game day to a XML file.

## Usage
1. Add the mod to your Farming Simulator 25 **dedicated server**
2. The file `logCurrentDay.xml` will be created in the modSettings folder: `modSettings\FS25_LogCurrentDay\logCurrentDay.xml`

### File content
Example: 
```
<logCurrentDay>
    <currentDay>191</currentDay>
    <currentPeriod>11</currentPeriod>
</logCurrentDay>
```
1. **_currentDay_** is the current in-game day (continuous counting from day 1)
2. **_currentPeriod_** is the current in-game month (0-11) where 1 is the first month when you started (usually March)

## Remarks
- This mod only works on dedicated servers. 
- The file is updated every time the day changes, even if the game is not saved. This means that if the server crashes or is shutdown without saving the file might not reflect the proper day.

## Motivation
My friends and I play asynchronously on a dedicated server and needed a way to coordinate when to advance to the next month.  
To solve this, I developed a Discord bot that creates a poll based on the current in-game day. If everyone agrees in the poll, any player can progress to the next month.

Unfortunately, the API from the dedicated server does **not** return the current day. And using the savegame files to retrieve the current day had some flaws,
because they get deleted and recreated every time the server saves. This lead to situations were the files were not properly mounted and updated inside the docker containers, where the bot was running.

So I wrote this small mod that saves the current day to a separate XML file every time the day changes. And the bot reads this file at a fixed time interval and checks if the day has changed.

## Credits
| User                             | Credit for                                             |
|----------------------------------|--------------------------------------------------------|
| w33zl (https://github.com/w33zl) | ModHelper (https://github.com/w33zl/FS25_WeezlsModLib) |

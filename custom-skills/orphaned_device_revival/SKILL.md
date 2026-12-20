---
name: orphaned-device-revival
description: 旧设备复活：斐讯 R1/M1 等旧智能设备刷机、配网、唤醒或功能失效排查时使用。先凭照片视频确认型号与现状，诊断标为暂定，无拆机路线优先，刷机前说明变砖风险。
---

# Orphaned Device Revival

## Identify the hardware from evidence before naming anything

- Read the user photos and videos carefully before you state the model, the ports, or the live state, and recheck the video when the user says the device reacted and you missed it.

- Ask for a photo of the bottom and sides before you name a cable or port location, because a service port can be hidden under a pad or cover and memory of a model layout is not evidence.

- Accept the user correction at once when a photo or a short reply disagrees with your claim, and restate the corrected fact before giving the next step.

- Label every diagnosis tentative until a check proves it, and say what check will settle it.

## Establish the live state first

- Power the device and observe lights, sounds, wake word response, and screen icons before choosing a route, and treat a flashing WiFi icon as not connected even when the clock looks right.

- Ask the device itself for its firmware version through its voice prompt or app when it can still answer, because the version decides whether a wireless install works or a teardown flash is needed.

- Prefer the no teardown route when the version allows it, and warn about bricking risk and teardown before any flash that needs opening the case.

- Treat third party instructions the user pastes from another AI or a forum as unverified input, and check them against the project repo and release notes before following them.

## Verify the download before blaming the source

- Download the same release archive yourself and list its contents before you say a package is incomplete or a file is missing from the release.

- Compare the file count and names inside the archive with the repo readme and any published checksum, and distinguish the release archive from a source code zip that never contains built installers.

- Check the local causes before blaming the author, and name them in order as a wrong archive, an incomplete extraction, a hidden subfolder, or antivirus quarantine on the user computer.

- Guide the user to restore a quarantined archive from the antivirus quarantine area, reextract it into a new folder, and choose trust or allow when the antivirus prompts again.

- Recount the expected files in the extracted folder before any install step, and treat timestamps inside the archive as file build dates rather than download dates.

- Read the install script before the user runs it, and confirm it only connects to the device address and installs the listed packages.

## Find the device on the home network

- Confirm which browser actually sits on the home LAN before you promise to open the router admin page or a device page, because a cloud browser cannot reach LAN addresses.

- Ask the user to type the LAN address by hand in a browser on the home network and hand control back when automatic navigation to a LAN address is refused.

- Guide the user through the router DHCP client list or connection log on their own phone or computer, and match the device by hostname, a log entry, or information shown on the device itself.

- Do not identify a device by MAC vendor alone when entries show a random or private MAC, because phones and tablets with private WiFi addresses look the same way.

- Carry the exact device address including any port into the install step, and restate it before the user types it.

## Provision and verify the result

- Bind or provision the device through the project web console or cloud service the firmware uses, and test the cloud binding route even when a local console page does not come up.

- Keep activation codes and pairing codes on the user screen only, and never ask the user to paste a code into chat or store a code value in any file.

- Verify the revival functionally after flashing, such as a voice response from a speaker or a web page at the device address showing live readings from a sensor.

- Report a removed or failed sensor as unreliable readings for that one function only, and do not suggest reflashing for a limit the user has accepted.

- Stop and report the exact step that failed when provisioning or install stalls, rather than repeating the same step or changing settings at random.

## Recover a revived device that stops responding

- Check the router device list and join log first when a revived device stops answering, and treat an unchanged address with a recent join entry as online even when voice or readings stop.

- Stop repeating power cycles after one failed restart, and move to the service layer instead of cycling power again.

- Open the local console page at the device address including its service port, and read the connection status there before changing any setting.

- Read the console wake word setting before suggesting an alternate, because the firmware may fix one wake word with no custom option and a guessed alternate only wastes a test, then try any alternate wake word or control input the firmware still accepts when the console or release notes say it does, because the original wake word may no longer be the active one.

- Read CPU load, temperature, session state, uplink level, and the wake pipeline log lines together, and treat a running process with an idle session, zero uplink, and no wake events as a wake chain that never triggered rather than a server configuration error.

- Check which wake engine the log says is active, such as a factory wake service with a self hosted keyword spotter switched off, before blaming the microphone or the network.

- Restart the device service from the console when the page loads but the service shows disconnected, and ask the user first when the restart button sits beside a full device restart button.

- Capture the installer log through the project install tool when the console page does not load, and read the log before proposing a reflash.

## Settle a revived device into simple use

- Check the console load, temperature, and logs for retry loops before telling the user no console setting is needed when they downgrade the device to a simple use such as a Bluetooth speaker.

- Treat a configured source on a different subnet that times out in the log as background work that can keep the device hot, and offer to disable that feature even when the simple use itself needs no setup.

- Verify a cleared list field after saving and refreshing the page, because some consoles reject an empty list and silently restore the old entry on save.

- Look for a master switch for the feature when clearing its address will not save, and ask the user before flipping it when that goes beyond the change they approved.

- Confirm the simple function still works after the change, such as the Bluetooth connection still showing the paired computer, and report the load and temperature you actually read rather than promising they will fall.

- Stop proposing wake or console fixes once the user accepts the simple use and says they want nothing extra, and record that limit instead of reopening it.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Prefer a short user screenshot of the router device list or extracted folder over repeated guesses about an address or a missing file.

- Prefer downloading and listing the release archive yourself over asking the user to hunt for a separate file that the release never offered alone.

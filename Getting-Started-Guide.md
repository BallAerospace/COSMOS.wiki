## Starting with the COSMOS Demo

Welcome to the COSMOS system... Let's get started!   This guide is a high level overview that will help with setting up your first COSMOS project.  

1. Get COSMOS Installed onto your computer by following the [[Installation Guide|Installation-Guide]].
    1. You should now have COSMOS installed and a Demo project available that we can make changes to.
2. Start the COSMOS Launcher in the Demo project
    1. On Windows, click the Launcher.bat file
    2. On other platforms, using a terminal change directories to the demo/tools folder and run: ruby Launcher
3. Accept the legal dialog, and then click the Command and Telemetry Server button in the launcher.
    1. The COSMOS Command and Telemetry Server will start up. This tool provides all the real-time functionality for the COSMOS System by connecting to each "target" in the system. Targets are external systems that receive commands and generate telemetry, often over ethernet or serial connections.  The Command and Telemetry Server is the hub through which commands are sent and telemetry is received.  It also logs all commands and telemetry and performs limits monitoring.
4. Experiment with launching other COSMOS tools.   
    1. Use Command Sender to send individual commands. 
    1. Use Limits Monitor to watch for telemetry limits violations
    1. Run some of the example scripts in Script Runner and Test Runner
    1. View individual Telemetry packets in Packet Viewer
    1. View detailed telemetry displays in Telemetry Viewer
    1. Graph some data in Telemetry Grapher
    1. View log type data in Data Viewer
    1. Process Log files with Telemetry Extractor and Command Extractor
    1. Create command and telemetry handbooks with Handbook Creator
    1. Edit binary files with Table Manager
    1. Replay logged telemetry with Replay (requires shutting down the Command and Telemetry Server first)

## Interfacing with Your Hardware

Playing with the COSMOS Demo is fun and all, but now you want to talk to your own real hardware?  Let's do it!

 1. The first step is to create a "target folder" for your new target.  At a minimum this folder will contain all the information defining the packets (command and telemetry) that are needed to communicate with your hardware.
    * Inside your demo area, create a folder for your target in config/targets/.  The folder name should be ALL CAPS and concise. Let's pretend we're going to interface with custom piece of software you wrote called BOB, so we'll call the folder config/targets/BOB.
 1. Next we need to define the commands and telemetry packets for our target.  The details on the command and telemetry definition file formats can be found here: [[Command and Telemetry Configuration|Command and Telemetry Configuration]]
    * Create the folder config/targets/BOB/cmd_tlm
    * Create a new text file called config/targets/BOB/cmd_tlm/bob_cmds.txt with the following contents:

        ```
        COMMAND BOB COLLECT BIG_ENDIAN "Collect temperatures"
          APPEND_ID_PARAMETER CMD_ID 8 UINT 1 1 1 "Command Id"
          APPEND_PARAMETER MODE 32 INT 0 1 0 "Temperature Collection Mode"
            STATE NORMAL 0
            STATE FAST 1
       ```
1. Dude
   * Woah, what did we just do!
1. Before we move on, now is a great time to look at the contents of some of the other target folders in config/target that come with COSMOS.  They provide good examples of what the configuration for other types of targets might look like and use a lot of the available keywords for the configuration files.
1. Yo

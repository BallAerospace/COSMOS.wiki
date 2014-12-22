# Telemetry Viewer Configuration

Please see XXX for instructions on configuring Telemetry Viewer.

* * *

# Launcher Configuration

Launcher configuration files define the icons and buttons presented in the Launcher and define how programs are launched. These files are expected to be placed in the config/tools/launcher directory and have a .txt extension. The default configuration file is named launcher.txt.

## Keywords:

### <span>TITLE</span>

The TITLE keyword changes the title of the COSMOS Launcher.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Title</td>
<td>Launcher title. Defaults to &quot;COSMOS Launcher&quot; without this keyword.</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
TITLE &quot;Program Launcher&quot;</pre>

### TOOL_FONT

The TOOL_FONT keyword sets the font used for tool buttons. It should only be used once as the last encountered setting will apply to all button labels. The default font if this keyword is not used is 12px Arial.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Font Family</td>
<td>The font family to use. Valid choices are &quot;Arial&quot;, &quot;Calibri&quot;, &quot;Cambria&quot;, &quot;Candara&quot;, &quot;Castellar&quot;, &quot;Centaur&quot;, &quot;Century&quot;, &quot;Chiller&quot;, &quot;Consolas&quot;, &quot;Constantia&quot;, &quot;Courier&quot;, &quot;Courier New&quot;, &quot;Dotum&quot;, &quot;Elephant&quot;, &quot;Euphemia&quot;, &quot;Fixedsys&quot;, &quot;Georgia&quot;, &quot;Impact&quot;, &quot;Lucida&quot;, &quot;Papyrus&quot;, &quot;Rockwell&quot;, &quot;Rod&quot;, &quot;System&quot;, &quot;Tahoma&quot;, &quot;Terminal&quot;, &quot;Times New Roman&quot;, &quot;Verdana&quot;, &quot;Wide Latin&quot;.</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Font Size</td>
<td colspan="1">The size of the font in standard points.</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
TOOL_FONT Courier 10</pre>

### LABEL_FONT

The LABEL_FONT keyword sets the font used for labels. It should only be used once as the last encountered setting will apply to all labels. The default font if this keyword is not used is 16px Tahoma.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Font Family</td>
<td>The font family to use. Valid choices are &quot;Arial&quot;, &quot;Calibri&quot;, &quot;Cambria&quot;, &quot;Candara&quot;, &quot;Castellar&quot;, &quot;Centaur&quot;, &quot;Century&quot;, &quot;Chiller&quot;, &quot;Consolas&quot;, &quot;Constantia&quot;, &quot;Courier&quot;, &quot;Courier New&quot;, &quot;Dotum&quot;, &quot;Elephant&quot;, &quot;Euphemia&quot;, &quot;Fixedsys&quot;, &quot;Georgia&quot;, &quot;Impact&quot;, &quot;Lucida&quot;, &quot;Papyrus&quot;, &quot;Rockwell&quot;, &quot;Rod&quot;, &quot;System&quot;, &quot;Tahoma&quot;, &quot;Terminal&quot;, &quot;Times New Roman&quot;, &quot;Verdana&quot;, &quot;Wide Latin&quot;.</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Font Size</td>
<td colspan="1">The size of the font in standard points.</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
LABEL_FONT Arial 20</pre>

### LABEL

The LABEL keyword creates a label of text in the current font style.&nbsp;

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Text</td>
<td>The text of the label.</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
LABEL &quot;Utilities&quot;</pre>

### DIVIDER

The DIVIDER keyword creates a horizontal line between tools. It takes no parameters and is purely for decoration.

### NUM_COLUMNS

The NUM_COLUMNS keyword specifies how launcher buttons should be created per row in the GUI. The default is 4.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Columns</td>
<td>The number of launcher buttons per row before Launcher automatically creates a new row of buttons.</td>
<td>Yes</td></tr></tbody></table>

### TOOL

The TOOL keyword specifies one tool that can be launched. The syntax varies if it is being used standalone or for a multi-tool.

Syntax when standalone:

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Button Text</td>
<td><span style="color: rgb(0,0,0);">Label that is put on the button that launches the tool</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Shell Command</td>
<td colspan="1">Command that is executed to launch the tool. (The same thing you would type at a command terminal)</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Icon Filename</td>
<td colspan="1">Filename of a an icon located in the data directory. Passing 'nil' or an empty string '' will result in Launcher using the default COSMOS icon.</td>
<td colspan="1">No</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Tool Parameters</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Tool parameters as you would type on the command line. Specifying parameters here rather than in &quot;Shell Command&quot; will cause a dialog box to appear which allows the user to edit parameters if desired. Expected to be in parameter name/parameter value pairs. i.e. &mdash;config filename.txt. NOTE: The full configuration option name must be used rather than the short name.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
TOOL &quot;Command and Telemetry Server&quot; &quot;RUBYW tools/CmdTlmServer&quot; &quot;cts.png&quot; --config cmd_tlm_server.txt
TOOL &quot;Script Runner&quot; &quot;RUBYW tools/ScriptRunner&quot; nil --width 600 --height 800</pre>

Syntax when used within the MULTITOOL keywords:

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Shell Command</td>
<td colspan="1">Command that is executed to launch the tool. (The same thing you would type at a command terminal)</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage: See MULTITOOL_START</pre>

### MULTITOOL_START

The MULTITOOL_START keyword starts the creation of a single icon/button that will launch multiple tools.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Button Text</td>
<td><span style="color: rgb(0,0,0);">Label that is put on the button that launches the tools</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1"><span>Icon Filename</span></td>
<td colspan="1"><span>Filename of a an icon located in the data directory. Passing 'nil' or an empty string '' will result in Launcher using the default COSMOS icon.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
MULTITOOL_START &quot;COSMOS&quot;
  TOOL &quot;RUBYW tools/CmdTlmServer -x 827 -y 2 -w 756 -t 475 -c cmd_tlm_server.txt&quot;
  DELAY 5
  TOOL &quot;RUBYW tools/TlmViewer -x 827 -y 517 -w 424 -t 111&quot;
MULTITOOL_END</pre>

### MULTITOOL_END

The MULTITOOL_END keyword ends the creation of a multi-tool button.

<pre>Example Usage: See MULTITOOL_START</pre>

### DELAY

The DELAY keyword inserts a delay between launching multiple tools. It is only valid within the MULTITOOL keywords.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Delay</td>
<td>Time to delay in seconds</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage: See MULTITOOL_START</pre>

## Example File

**Example File: &lt;Cosmos::USERPATH&gt;/config/tools/launcher/launcher.txt**

<pre>TITLE &quot;Demo Launcher&quot;
FONT tahoma 12
NUM_COLUMNS 4</pre>
<pre>MULTITOOL_START &quot;COSMOS&quot; NULL
 TOOL &quot;RUBYW tools/CmdTlmServer -x 827 -y 2 -w 756 -t 475 -c cmd_tlm_server.txt&quot;
 DELAY 5
 TOOL &quot;RUBYW tools/TlmViewer -x 827 -y 517 -w 424 -t 111&quot;
 TOOL &quot;RUBYW tools/PacketViewer -x 827 -y 669 -w 422 -t 450&quot;
 TOOL &quot;RUBYW tools/ScriptRunner -x 4 -y 2 -w 805 -t 545&quot;
 TOOL &quot;RUBYW tools/CmdSender -x 4 -y 586 -w 805 -t 533&quot;
MULTITOOL_END
TOOL &quot;Command and Telemetry Server&quot; &quot;RUBYW tools/CmdTlmServer&quot; &quot;cts.png&quot; --config cmd_tlm_server.txt
TOOL &quot;Limits Monitor&quot; &quot;RUBYW tools/LimitsMonitor&quot; &quot;limits_monitor.png&quot;</pre>
<pre>DIVIDER
LABEL &quot;Commanding and Scripting&quot;</pre>
<pre>TOOL &quot;Command Sender&quot; &quot;RUBYW tools/CmdSender&quot; &quot;cmd_sender.png&quot;
TOOL &quot;Script Runner&quot; &quot;RUBYW tools/ScriptRunner&quot; &quot;script_runner.png&quot;
TOOL &quot;Test Runner&quot; &quot;RUBYW tools/TestRunner&quot; &quot;test_runner.png&quot;</pre>
<pre>DIVIDER
LABEL Telemetry</pre>
<pre>TOOL &quot;Packet Viewer&quot; &quot;RUBYW tools/PacketViewer&quot; &quot;packet_viewer.png&quot;
TOOL &quot;Telemetry Viewer&quot; &quot;RUBYW tools/TlmViewer&quot; &quot;tlm_viewer.png&quot;
TOOL &quot;Telemetry Grapher&quot; &quot;RUBYW tools/TlmGrapher&quot; &quot;tlm_grapher.png&quot;
TOOL &quot;Data Viewer&quot; &quot;RUBYW tools/DataViewer&quot; &quot;data_viewer.png&quot;</pre>
<pre>DIVIDER
LABEL Utilities</pre>
<pre>TOOL &quot;Telemetry Extractor&quot; &quot;RUBYW tools/TlmExtractor&quot; &quot;tlm_extractor.png&quot;
TOOL &quot;Command Extractor&quot; &quot;RUBYW tools/CmdExtractor&quot; &quot;cmd_extractor.png&quot;
TOOL &quot;Handbook Creator&quot; &quot;RUBYW -Ku tools/HandbookCreator&quot; &quot;handbook_creator.png&quot;
TOOL &quot;Table Manager&quot; &quot;RUBYW tools/TableManager&quot; &quot;table_manager.png&quot;</pre>

* * *

&nbsp;

# Limits Monitor Configuration

Limits Monitor has the ability to ignore telemetry items and no longer monitor them for transition to the yellow and red state. This is useful for known telemetry item configuration problems. Note that while telemetry items may be ignored in Limits Monitor, their states are still being recorded by the Command and Telemetry Server.

## Keywords:

### IGNORE

The IGNORE keyword instructs Limits Monitor to ignore a particular telemetry item when reporting the overall system limits state.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Target Name</td>
<td>Name of the telemetry target</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Packet Name</td>
<td colspan="1">Name of the telemetry packet</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Item Name</td>
<td colspan="1">Name of the telemetry item</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
IGNORE INST HEALTH_STATUS TEMP1
IGNORE INST HEALTH_STATUS TEMP2&nbsp;</pre>

* * *

&nbsp;

# Script Runner Configuration

The Script Runner Configuration File affects both the Script Runner tool and the Test Runner tool. It defines where to look for procedures and other scripting settings. The configuration file is named script_runner.txt.

## Keywords:

### LINE_DELAY

The LINE_DELAY keyword specifies the amount of time in seconds before the next line of a script will be executed. This allows the user to easily watch as a script progresses.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Delay</td>
<td>Delay in seconds before the next line is executed. A value of 0 means to execute the scripts as fast as possible.</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
LINE_DELAY 1.0 # Delay for 1 second between lines&nbsp;</pre>

### MONITOR_LIMITS

The MONITOR_LIMITS keyword specifies that Script Runner should log limits events while a script is running. These limit evens will be printed in the script runner log file. Note that this has no effect of the Command and Telemetry Server which always logs limits events.

### PAUSE_ON_RED

The PAUSE_ON_RED keyword specifies that Script Runner should pause a running script if a red limit occurs

## Example File

**Example File: <strong>&lt;Cosmos::USERPATH&gt;/config/tools/script_runner/**script_runner.txt</strong>

<pre class="wiki">LINE_DELAY 0.1
MONITOR_LIMITS
PAUSE_ON_RED</pre>

* * *

# Telemetry Extractor Configuration

Telemetry Extractor configuration files define what telemetry points that telemetry extractor should pull out of a log file. These files are expected to be placed in the tools/config/tlm_extractor directory and have a .txt extension. The default configuration file is named tlm_extractor.txt.

## Keywords:

### DELIMITER

The DELIMITER keyword specifies an alternative column delimiter over the default of a tab character.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Delimiter</td>
<td>Character or string to use as a delimiter. For example ','.</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
DELIMITER ','&nbsp;</pre>

### FILL_DOWN

The FILL_DOWN keyword causes Telemetry Extractor it to insert a value into every row of the output. For example, if you have the following telemetry extractor configuration file:

<pre>ITEM INST HEALTH_STATUS PKTID
ITEM INST HEALTH_STATUS COLLECTS
ITEM INST ADCS POSX
ITEM INST ADCS POSX</pre>

Your normal output might look something like this:

<table><colgroup><col /> </colgroup>
<tbody>
<tr>
<td>TARGET</td>
<td>PACKET</td>
<td>PKTID</td>
<td>COLLECTS</td>
<td>POSX</td>
<td>POSX</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>-579296</td>
<td>-579296</td></tr>
<tr>
<td>INST</td>
<td>HEALTH_STATUS</td>
<td>1</td>
<td>0</td>
<td>&nbsp;</td>
<td>&nbsp;</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>-578683</td>
<td>-578683</td></tr></tbody></table>

with FILL_DOWN enabled it would like this this:

<table><colgroup><col /> </colgroup>
<tbody>
<tr>
<td>TARGET</td>
<td>PACKET</td>
<td>PKTID</td>
<td>COLLECTS</td>
<td>POSX</td>
<td>POSX</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>-579296</td>
<td>-579296</td></tr>
<tr>
<td>INST</td>
<td>HEALTH_STATUS</td>
<td>1</td>
<td>0</td>
<td>-579296</td>
<td>-579296</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>1</td>
<td>0</td>
<td>-578683</td>
<td>-578683</td></tr></tbody></table>

Note that in the second INST ADCS packet the PKTID and COLLECTS values are &quot;filled down&quot; even though they were not present in that packet. This makes it easier to graph multiple values across packets in Excel.

### DOWNSAMPLE_SECONDS

The DOWNSAMPLE_SECONDS keyward causes Telemetry Extractor to downsample data to only output a value every X seconds of time.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Seconds</td>
<td>Number of seconds to skip between values output</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
DOWNSAMPLE_SECONDS 5</pre>

### MATLAB_HEADER

The MATLAB_HEADER keyword cause Telemetry Extractor to prepend the Matlab comment symbol of '%' to the header lines in the output file.

### UNIQUE_ONLY

The UNIQUE_ONLY keyword causes Telemetry Extractor to only output a row if one of the extracted values has changed. This can be used to extract telemetry items over a large time period by only outputting those values where items have changed.

### UNIQUE_IGNORE

The UNIQUE_IGNORE keyword is used in conjunction with UNIQUE_ONLY to control which items should be checked for changing values. This list of telemetry items (not target names or packet names) always includes the COSMOS metadata items named RECEIVED_TIMEFORMATTED and RECEIVED_SECONDS. This is because these items will always change from packet to packet which would cause them to ALWAYS be printed if UNIQUE_ONLY was used. To avoid this, but still include time stamps in the output, UNIQUE_IGNORE includes these items. If you have a similar telemetry item that you want to display in the output, but not be used to determine uniqueness, use this keyword.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Item Name</td>
<td>Name of the item to exclude from the uniqueness criteria (see above). Note that all items with this name in all target packets are affected.</td>
<td>Yes</td></tr></tbody></table>

### SHARE_COLUMNS

The SHARE_COLUMNS keyword causes Telemetry Extractor to put telemetry items with the same name into the same column in the output. For example if you have the following configuration file:

<pre>ITEM INST HEALTH_STATUS PKTID
ITEM INST ADCS PKTID</pre>

Your normal output would look something like this:

<table><colgroup><col /> </colgroup>
<tbody>
<tr>
<td>TARGET</td>
<td>PACKET</td>
<td>PKTID</td>
<td>PKTID</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>&nbsp;</td>
<td>1</td></tr>
<tr>
<td>INST</td>
<td>HEALTH_STATUS</td>
<td>1</td>
<td>&nbsp;</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>&nbsp;</td>
<td>1</td></tr></tbody></table>

Note how both telemetry packets got their own unique PKTID column. With SHARE_COLUMNS enabled you would get something like this:

<table><colgroup><col /> </colgroup>
<tbody>
<tr>
<td>TARGET</td>
<td>PACKET</td>
<td>PKTID</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>1</td></tr>
<tr>
<td>INST</td>
<td>HEALTH_STATUS</td>
<td>1</td></tr>
<tr>
<td>INST</td>
<td>ADCS</td>
<td>1</td></tr></tbody></table>

Note how both packets share the one PKTID column. This applies to all telemetry items with identical names.

### DONT_OUTPUT_FILENAMES

The DONT_OUTPUT_FILENAMES keyword prevents Telemetry Extractor from outputing the list of input filenames at the top of each output file.

### TEXT

The TEXT keyword allows you to place arbitrary text in the Telemetry Extractor output. It also allows you to dynamically create Excel formulas using a special syntax.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Header</td>
<td colspan="1">The column header text</td>
<td colspan="1">Yes</td></tr>
<tr>
<td>Text</td>
<td>Text to put in the output file. The special character '%' will be translated to the current row of the output file. This is useful for Excel formulas which need a reference to a cell. Remember the first two columns are always the TARGET and PACKET and telemetry items start in column 'C' in Excel.</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
TEXT &quot;Calc&quot; &quot;=C%*D%&quot; # Excel will calculate the C column times the D column&nbsp;</pre>

### ITEM

The ITEM keyword specifies a telemetry item to extract.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Target Name</td>
<td colspan="1">Name of the telemetry target</td>
<td colspan="1">Yes</td></tr>
<tr>
<td>Packet Name</td>
<td>Name of the telemetry packet</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Item Name</td>
<td colspan="1">Name of the telemetry item</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Item Type</td>
<td colspan="1"><span style="color: rgb(0,0,0);">RAW, FORMATTED, or WITH_UNITS (CONVERTED is implied if the parameter is omitted)</span></td>
<td colspan="1">No</td></tr></tbody></table>

## Example File

**Example File: <strong>&lt;Cosmos::USERPATH&gt;/config/tools/tlm_extractor/**tlm_extractor.txt</strong>

<pre class="wiki">FILL_DOWN
MATLAB_HEADER
DELIMITER &quot;,&quot;
SHARE_COLUMNS
DOWNSAMPLE_SECONDS 5</pre>

DONT_OUTPUT_FILENAMES

<pre class="wiki">UNIQUE_ONLY
UNIQUE_IGNORE TEMP1
ITEM INST HEALTH_STATUS TIMEFORMATTED
ITEM INST HEALTH_STATUS TEMP1 RAW
ITEM INST HEALTH_STATUS TEMP2 FORMATTED
ITEM INST HEALTH_STATUS TEMP3 WITH_UNITS
ITEM INST HEALTH_STATUS TEMP4
TEXT &quot;Calc&quot; &quot;=D%*G%&quot;&nbsp;# Calculate TEMP1 (RAW) times TEMP4</pre>

&nbsp;

&nbsp;

&nbsp;

* * *

# Test Runner Configuration

Test Runner configuration files define what tests should be run with what options. These files are expected to be placed in the tools/config/test_runner directory and have a .txt extension. The default configuration file is named test_runner.txt.

## Keywords:

### REQUIRE_UTILITY

The REQUIRE_UTILITY keyword specifies a test procedure to run. This procedure will be found automatically in the procedures directory or can be given by a path relative to the COSMOS install directory or by an absolute path.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Filename</td>
<td>Name of the test file</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
REQUIRE_UTILITY example_test # .rb is optional
REQUIRE_UTILITY ../../example_test # Relative path from the base of the COSMOS configuration
REQUIRE_UTILITY C:/procedures/example_test&nbsp;# Absolute path (not cross platform)</pre>

### RESULTS_WRITER

The RESULTS_WRITER keyword allows you to specify a different Ruby file to interpret and print the Test Runner results. This file must define a class which implements the Cosmos::ResultsWriter API.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Filename</td>
<td>Name of the Ruby file which implements a results writer</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Class Parameters</td>
<td colspan="1">Parameters to pass to the constructor of the results writer</td>
<td colspan="1">Class specific</td></tr></tbody></table>
<pre>Example Usage:
RESULTS_WRITER my_results_writer.rb</pre>

### ALLOW_DEBUG

Whether to allow the user to enable the debug line where the user can enter arbitrary statements.

### PAUSE_ON_ERROR

The PAUSE_ON_ERROR keyword sets or clears the pause on error checkbox. If this is checked, Test Runner will pause if the test encounters an error. Otherwise the error will be logged but the script will continue.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>True or False</td>
<td>Whether to pause when the script encounters an error</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
PAUSE_ON_ERROR TRUE # default</pre>

### CONTINUE_TEST_CASE_AFTER_ERROR

The CONTINUE_TEST_CASE_AFTER_ERROR keyword sets or clears the continue test case after error checkbox. If this is checked, Test Runner will continue executing the current test case after encountering an error. Otherwise the test case will stop at the error and the next test case will execute.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>True or False</td>
<td>Whether to continue the test case when the script encounters an error</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
CONTINUE_TEST_CASE_AFTER_ERROR TRUE # default</pre>

### ABORT_TESTING_AFTER_ERROR

The ABORT_TESTING_AFTER_ERROR keyword sets or clears the abort testing after error checkbox. If this is checked, Test Runner will stop executing after the current test case completes (how it completes depends on CONTINUE_TEST_CASE_AFTER_ERROR). Otherwise the next test case will execute.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>True or False</td>
<td>Whether to continue to the next test case when the script encounters an error</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
ABORT_TESTING_AFTER_ERROR FALSE # default</pre>

### <span style="line-height: 1.5625;">MANUAL</span>

The MANUAL keyword sets the $manual global variable for all executing scripts. This variable can be checked during tests to allow for fully automated tests if it is not set, or for user input if it is set.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>True or False</td>
<td>Whether to set the $manual global to true</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
MANUAL TRUE # default</pre>

### LOOP_TESTING

The LOOP_TESTING&nbsp;keyword sets or clears the loop testing checkbox. If this is checked, Test Runner will continue to run whatever level of tests that were initially started. If either &quot;Abort Testing after Error&quot; or &quot;Break Loop after Error&quot; are checked, then the loop testing will stop if an error is encountered. The difference is that the &quot;Abort Testing after Error&quot; will stop testing immediately after the current test case completes. &quot;Break Loop after Error&quot; continues the current loop by executing the remaining suite or group before stopping. In the case of executing a single test case the options effectively do the same thing.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>True or False</td>
<td>Whether to loop the selected test level</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
LOOP_TESTING FALSE # default</pre>

### BREAK_LOOP_AFTER_ERROR

The BREAK_LOOP_AFTER_ERROR keyword sets or clears the break loop after error checkbox. If this is checked, Test Runner continues the current loop by executing the remaining suite or group before stopping.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>True or False</td>
<td>Whether to break the loop after encountering an error</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
BREAK_LOOP_AFTER_ERROR FALSE # default</pre>

### IGNORE_TEST

The IGNORE_TEST keyword ignores the given test class name when parsing the tests.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Test Class Name</td>
<td>The test class to ignore when building the list of available tests</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
IGNORE_TEST ExampleTest</pre>

### IGNORE_TEST_SUITE

The IGNORE_TEST_SUITE keyword ignores the given test suite name when parsing the tests.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Test Suite Name</td>
<td>The test suite to ignore when building the list of available test suites</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
IGNORE_TEST_SUITE ExampleTestSuite</pre>

### CREATE_DATA_PACKAGE

The CREATE_DATA_PACKAGE keyword creates a data package of every file created during the test.

Example Usage:

<pre>CREATE_DATA_PACKAGE</pre>

### AUTO_CYCLE_LOGS

The AUTO_CYCLE_LOGS automatically starts a new server message log and cmd/tlm logs at the beginning and end of each test. &nbsp;Very useful when coupled with the CREATE_DATA_PACKAGE keyword.

Example Usage:

<pre>AUTO_CYCLE_LOGS</pre>

### COLLECT_META_DATA

The COLLECT_META_DATA keyword tells TestRunner to prompt for Meta Data before starting tests.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Target Name</td>
<td colspan="1">Meta Data Target Name</td>
<td colspan="1">Yes</td></tr>
<tr>
<td>Packet Name</td>
<td>Meta Data Packet Name</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
COLLECT_META_DATA META DATA</pre>

### Script Runner Configuration Keywords

Test Runner also responds to all the keywords in the Script Runner Configuration.

### Example File

**Example File:&nbsp;<strong>&lt;Cosmos::USERPATH&gt;/config/tools/test_runner/test_runner.**txt</strong>

<pre class="wiki">REQUIRE_UTILITY example_test
ALLOW_DEBUG
PAUSE_ON_ERROR TRUE
CONTINUE_TEST_CASE_AFTER_ERROR TRUE
ABORT_TESTING_AFTER_ERROR FALSE
MANUAL TRUE
LOOP_TESTING TRUE
BREAK_LOOP_AFTER_ERROR TRUE
IGNORE_TEST ExampleTest
IGNORE_TEST_SUITE ExampleTestSuite</pre>
<pre>CREATE_DATA_PACKAGE
COLLECT_META_DATA META DATA</pre>
<pre class="wiki">LINE_DELAY 0
MONITOR_LIMITS
PAUSE_ON_RED&nbsp;</pre>

&nbsp;

* * *

# Table Manager Configuration

Table definition files define the binary table format so the Table Manager tool knows how to create, load, and display the binary data file. Table definition files are expected to be placed in the config/tools/table_manager directory and have a .txt extension.

## Keywords:

### TABLEFILE

The TABLEFILE keyword specifies another file to open and process for table definitions

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>File Name</td>
<td>Name of the file. The file will be looked for in the directory of the current definition file.</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
TABLEFILE &quot;MCConfigurationTable_def.txt&quot;</pre>

### TABLE

The TABLE keyword designates the start of a new table definition.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the table in double quotes. The name will appear on the GUI tab.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description of this table in double quotes. The description is used in mouseover popups and status line information.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Dimension</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Indicates the table is a ONE_DIMENSIONAL table which is a two column table consisting of unique rows, or a TWO_DIMENSIONAL table with multiple columns and identical rows with unique values.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Endianness</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Whether to packet the table data as BIG_ENDIAN or LITTLE_ENDIAN.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Identifier</td>
<td colspan="1"><span style="color: rgb(0,0,0);">A unique numerical Table ID.</span></td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
TABLE &quot;MC Configuration&quot; &quot;Memory Control Configuration Table&quot; ONE_DIMENSIONAL BIG_ENDIAN 9</pre>

### PARAMETER

The PARAMETER keyword defines a table parameter in the current table.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td>Name of this parameter in double quotes. Must be unique within this table.</td>
<td>Yes</td></tr>
<tr>
<td>Description</td>
<td>Description of this parameter in double quotes. The description is used in mouseover popups and status line information.</td>
<td>Yes</td></tr>
<tr>
<td>Data Type</td>
<td>Data Type of this parameter. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data (32 or 64 bit), STRING = ASCII string, BLOCK = Binary block of data</td>
<td>Yes</td></tr>
<tr>
<td>Bit Size</td>
<td>Bit size of this parameter. Must be greater than 0.</td>
<td>Yes</td></tr>
<tr>
<td>Display Type</td>
<td>Display Type of this parameter. Possible types: DEC = Decimal, HEX = Hex, STATE = States (must be given later), CHECK = Checkbox, STRING = Must be used for STRING data types, NONE = Must be used for BLOCK types. Appending a -U to the display type makes the field uneditable.</td>
<td>Yes</td></tr>
<tr>
<td>Minimum Value</td>
<td>Minimum allowed value for this parameter. For STRING data types this indicates the minimum number of characters.</td>
<td>Yes</td></tr>
<tr>
<td>Maximum Value</td>
<td>Maximum allowed value for this parameter. For STRING data types this indicates the maximum number of characters.</td>
<td>Yes</td></tr>
<tr>
<td>Default Value</td>
<td>Default value for this parameter</td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
PARAMETER &quot;Throttle&quot; &quot;Seconds to wait&quot; FLOAT 32 DEC 0 0x0FFFFFFFF 2 
PARAMETER &quot;Scrubbing&quot; &quot;Memory Scrubbing&quot; UINT 8 CHECK 0 1 1
PARAMETER &quot;Pad&quot; &quot;Pad&quot; UINT 16 HEX-U 0 0 0&nbsp;</pre>

### STATE

The STATE keyword defines a key/value pair for the current table parameter (the one most recently defined). For example, you might define states for ON = 1 and OFF = 0. This allows the word ON to be used rather than the number 1 when setting the table parameter and allows for much greater clarity and less chance for user error.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Key</td>
<td>The named state key. This can also be a string enclosed in double quotes.</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Value</td>
<td colspan="1">Value the key translates into</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
PARAMETER &quot;Scrubbing&quot; &quot;Memory Scrubbing&quot; UINT 8 STATE 0 1 1
  STATE DISABLE 0
  STATE ENABLE 1</pre>

### DEFAULT

The DEFAULT keyword defines the default values for a row in a TWO_DIMENSIONAL table. Therefore, the number of DEFAULT lines defines the number of rows in the table. If no values are given after the keyword, the default as defined in the PARAMETER(s) will apply.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Value1</td>
<td>The default value for the first defined PARAMETER in the TWO_DIMENSIONAL table.</td>
<td>No</td></tr>
<tr>
<td colspan="1">Value2</td>
<td colspan="1">The default value for the second defined PARAMETER in the TWO_DIMENSIONAL table.</td>
<td colspan="1">No</td></tr>
<tr>
<td colspan="1">ValueN</td>
<td colspan="1">The default value for the last defined PARAMETER in the TWO_DIMENSIONAL table.</td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
TABLE &quot;TLM Monitoring&quot; &quot;Telemetry Monitoring Table&quot; TWO_DIMENSIONAL BIG_ENDIAN 4
  PARAMETER &quot;Threshold&quot; &quot;Telemetry item threshold at which point persistance is incremented&quot; UINT 32 HEX 0 4294967295 0
  PARAMETER &quot;Offset&quot; &quot;Offset into the telemetry packet to monitor&quot; UINT 32 DEC 0 4294967295 0
  PARAMETER &quot;Data Size&quot; &quot;Amount of data to monitor (bytes)&quot; UINT 32 STATE 0 3 0 
    STATE BITS 0 
    STATE BYTE 1 
    STATE WORD 2

DEFAULT             # Defaults of 0, 0, 0(BITS) will be used
DEFAULT 0x2         # Override Threshold default of 0
DEFAULT 0x3 30 WORD # Note the use of STATE names</pre>

### POLY_WRITE_CONVERSION

The POLY_WRITE_CONVERSION keyword adds a polynomial conversion factor to the current table parameter (the one most recently defined). This conversion factor is applied to the value entered by the user before it is written into the binary table file. All parameters with a POLY_WRITE_CONVERSION must also have a POLY_READ_CONVERSION. This read conversion should be the inverse function of the write conversion or the value might be inadvertently changed every time it is loaded and saved.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>C0</td>
<td>Coefficient #0.</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Cx</td>
<td colspan="1">Coefficient #x. This is the final coefficient value for the conversion. Any order polynomial conversion may be used so the value of 'x' will vary with the order of the polynomial. Note that larger order polynomials take longer to process than shorter order polynomials, but are sometimes more accurate.</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
POLY_WRITE_CONVERSION 1 2&nbsp;# 2x + 1 when writing to the table binary
POLY_READ_CONVERSION -0.5 0.5 # 0.5x - 0.5 when reading from the table binary&nbsp;</pre>

### POLY_READ_CONVERSION

The POLY_READ_CONVERSION keyword adds a polynomial conversion factor to the current table parameter (the one most recently defined). This conversion factor is applied to a table parameter read from the binary table file before it is displayed. Read conversions can be applied independently to read-only table parameters. If a table parameter is writable it must have both a read and write conversion.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th colspan="1">Required</th></tr>
<tr>
<td>C0</td>
<td>Coefficient #0.</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Cx</td>
<td colspan="1">Coefficient #x. This is the final coefficient value for the conversion. Any order polynomial conversion may be used so the value of 'x' will vary with the order of the polynomial. Note that larger order polynomials take longer to process than shorter order polynomials, but are sometimes more accurate.</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
POLY_WRITE_CONVERSION -0.5 0.25 # 0.25x - 0.5 when writing to the table binary
POLY_READ_CONVERSION 2 4&nbsp;# 2x + 4 when reading from the table binary</pre>

### GENERIC_WRITE_CONVERSION_START / GENERIC_WRITE_CONVERSION_END

### GENERIC_READ_CONVERSION_START / GENERIC_READ_CONVERSION_END

The generic conversion keywords add generic conversion functions to the current table parameter (the one most recently defined). This conversion factor is applied to the value entered by the user before it is written into the binary table file (for WRITE) and after it is read from the binary (for READ). The conversion is specified as ruby code that receives two implied parameters: 'value' which is the raw table parameter, and 'myself' which is a reference to the TableManager class. The last line of ruby code given should return the converted value. The conversion END keywords specify that all lines of ruby code for the conversion have been given. If a generic write conversion is created a generic read conversion must also be created. This read conversion should be the inverse of the write conversion or the value might be inadvertently changed every time it is loaded and saved.

<pre>Example Usage:
GENERIC_WRITE_CONVERSION_START
  value / 2
GENERIC_WRITE_CONVERSION_END
GENERIC_READ_CONVERSION_START
  value * 2
GENERIC_READ_CONVERSION_END</pre>

### CONSTRAINT_START / CONSTRAINT_END

The constraint keyword allows the user to modify the current parameter's allowable value range, default value, and/or conversion based on the value of another parameter.

<pre class="wiki">Example Usage:
TABLE &quot;Mechanism Control&quot; &quot;Description&quot; ONE_DIMENSIONAL BIG_ENDIAN 1
  PARAMETER &quot;Total Steps&quot; &quot;Total number of steps&quot; UINT 16 HEX-U 0 2000 0
&nbsp; &nbsp; CONSTRAINT_START
      if myself.get_table(&quot;Mechanism Control&quot;).get_packet_item(&quot;Other Param&quot;) == &quot;OLD&quot;
        value.range = 0..1.0\n&quot;)                                                                
        value.default = 1.0
      end
    CONSTRAINT_END&nbsp;
  PARAMETER &quot;Other Param&quot; &quot;Yet another&quot; INT 32 STATE -100 100 10
    STATE &quot;OLD&quot; 0
    STATE &quot;NEW&quot; 1</pre>

## Example File

**Example File: &lt;COSMOSPATH&gt;/config/table_manager/metable_def.txt**

<pre class="wiki">TABLE &quot;Mechanism Control&quot; &quot;Mechanism Control Table&quot; ONE_DIMENSIONAL BIG_ENDIAN 1
  PARAMETER &quot;Total Steps&quot; &quot;Total number of steps&quot; UINT 16 HEX-U 0 2000 0
    CONSTRAINT_START
      if myself.get_table(&quot;Mechanism Control&quot;).get_packet_item(&quot;Other Param&quot;) == &quot;OLD&quot;
        value.range = 0..1.0\n&quot;)                                                                
        value.default = 1.0
      end
    CONSTRAINT_END
    POLY_READ_CONVERSION 1 2
    POLY_WRITE_CONVERSION 2 3
  PARAMETER &quot;My Param&quot; &quot;Description&quot; UINT 16 HEX-U 0 2000 0
    GENERIC_READ_CONVERSION_START
      value * 2
    GENERIC_READ_CONVERSION_END
    GENERIC_WRITE_CONVERSION_START
      value / 2
    GENERIC_WRITE_CONVERSION_END
  PARAMETER &quot;Other Param&quot; &quot;Yet another&quot; INT 32 STATE -100 100 10
    STATE &quot;OLD&quot; 0
    STATE &quot;NEW&quot; 1
  PARAMETER &quot;Next Param&quot; &quot;Another param&quot; FLOAT 64 STATE -Float::MAX Float::MAX 0.0
    STATE OFF 0.0
    STATE ON  1.0
  PARAMETER &quot;String Param&quot; &quot;This is a string&quot; STRING 32 STRING 2 4 &quot;TEST&quot;
  PARAMETER &quot;Block Param&quot; &quot;Raw data&quot; BLOCK 64 NONE 0 0 0xAAAA5555AAAA5555

TABLE &quot;Event Action&quot; &quot;Event Action Table&quot; TWO_DIMENSIONAL LITTLE_ENDIAN 2
  PARAMETER &quot;Event&quot; &quot;The event&quot; UINT 16 HEX 0 65535
  PARAMETER &quot;Action&quot; &quot;The action&quot; INT 32 STATE 1 2
    STATE OLD 1
    STATE NEW 2
  DEFAULT 0 OLD
  DEFAULT 0x100 2
  DEFAULT 1000 NEW
</pre>

&mdash;-
</ac:layout-cell><ac:layout-cell>

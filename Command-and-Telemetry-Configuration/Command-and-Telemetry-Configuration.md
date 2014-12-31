# Command Definition Files

Command definition files define the command packets that can be sent to COSMOS targets. One large file can be used to define the command packets, or multiple files can be used at the user's discretion. Command definition files are placed in the config/TARGET/cmd_tlm directory and are processed alphabetically. Therefore if you have some command files that depend on others, e.g. they override or extend existing commands, they must be named last. Due to the way the&nbsp;[ASCII Table](http://www.asciitable.com/) is structured, files beginning with capital letters are processed before lower case letters. To force a file to be processed last either prepend it with 'z' or '~'.

## **Command Keywords:**

### COMMAND[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#COMMAND "Link to this section")

The COMMAND keyword designates the start of a new command packet.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Target Name</td>
<td><span style="color: rgb(0,0,0);">Name of the target this command is associated with</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Command Name</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Name of this command. Also referred to as its mnemonic. Must be unique to commands to this target. Ideally will be as short and clear as possible.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">BIG_ENDIAN or LITTLE_ENDIAN</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Indicates if the data in this command is to be sent in Big Endian or Little Endian format.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Description</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description of this command. Must be enclosed with &quot;&quot;</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
COMMAND COSMOS START_LOGGING BIG_ENDIAN &quot;Starts logging&quot;</pre>

### SELECT_COMMAND[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#SELECT_COMMAND "Link to this section")

The SELECT_COMMAND keyword selects an existing command packet for editing.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Target Name</td>
<td><span style="color: rgb(0,0,0);">Name of the target this command is associated with</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Command Name</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Name of this command. Also referred to as its mnemonic.</span></td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
SELECT_COMMAND COSMOS START_LOGGING&nbsp;</pre>

### Command Modifiers

The following keywords modify a command and are only applicable after the COMMAND or SELECT_COMMAND keywords. They are typically indented within the definition file to show ownership to the previously defined command.

#### HAZARDOUS[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#HAZARDOUS "Link to this section")

Designates the current command as a hazardous command. This affects scripts and the Command Sender tool by popping up a dialog asking for confirmation before sending the command.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Description</td>
<td><span style="color: rgb(0,0,0);">Why the command is hazardous. Must be enclosed with &quot;&quot;.</span></td>
<td>No</td></tr></tbody></table>

#### PARAMETER

The PARAMETER keyword defines a command parameter in the current command.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the parameter. Must be unique within the command.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Bit Offset</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit offset into the command packet of the Most Significant Bit of this parameter. May be negative to indicate on offset from the end of the packet. Always use a bit offset of 0 for derived parameters.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Bit Size</td>
<td colspan="1"><span style="color: rgb(0,0,0);">it size of this parameter. Zero or Negative values may be used to indicate that a string fills the packet up to the offset from the end of the packet specified by this value. If Bit Offset = 0 and Bit Size = 0 then this is a derived parameter and the Data Type must be set to 'DERIVED'.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Data Type</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Data Type of this parameter. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data, STRING = Character string data, BLOCK = Non-Ascii Data Block<span style="color: rgb(0,0,0);">, DERIVED = Bit Offset and Bit Size of 0.</span></span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Minimum Value</td>
<td colspan="1">

<span style="color: rgb(0,0,0);">Minimum allowed value for this parameter (Not given if Data Type = STRING or BLOCK)</span>

The following special constants may be given for common values:

<table>
<tbody>
<tr>
<th>Constant</th>
<th>Value</th></tr>
<tr>
<td><span>MIN_INT8 </span></td>
<td><span>-128</span></td></tr>
<tr>
<td colspan="1"><span>MAX_INT8 </span></td>
<td colspan="1"><span>127</span></td></tr>
<tr>
<td colspan="1"><span>MIN_INT16</span></td>
<td colspan="1"><span>-32768</span></td></tr>
<tr>
<td colspan="1"><span>MAX_INT16</span></td>
<td colspan="1"><span>32767</span></td></tr>
<tr>
<td colspan="1"><span>MIN_INT32</span></td>
<td colspan="1"><span>-2147483648</span></td></tr>
<tr>
<td colspan="1"><span>MAX_INT32</span></td>
<td colspan="1"><span>2147483647</span></td></tr>
<tr>
<td colspan="1">MIN_INT64</td>
<td colspan="1">-9223372036854775808</td></tr>
<tr>
<td colspan="1">MAX_INT64</td>
<td colspan="1">9223372036854775807</td></tr>
<tr>
<td colspan="1"><span>MIN_UINT8</span></td>
<td colspan="1"><span>0</span></td></tr>
<tr>
<td colspan="1"><span>MAX_UINT8</span></td>
<td colspan="1"><span>255</span></td></tr>
<tr>
<td colspan="1"><span>MIN_UINT16</span></td>
<td colspan="1">0</td></tr>
<tr>
<td colspan="1"><span>MAX_UINT16</span></td>
<td colspan="1"><span>65535</span></td></tr>
<tr>
<td colspan="1"><span>MIN_UINT32</span></td>
<td colspan="1">0</td></tr>
<tr>
<td colspan="1"><span>MAX_UINT32</span></td>
<td colspan="1"><span>4294967295</span></td></tr>
<tr>
<td colspan="1">MIN_UINT64</td>
<td colspan="1">0</td></tr>
<tr>
<td colspan="1">MAX_UINT64</td>
<td colspan="1">18446744073709551615</td></tr>
<tr>
<td colspan="1"><span>MIN_FLOAT32</span></td>
<td colspan="1"><span>-3.402823e38</span></td></tr>
<tr>
<td colspan="1"><span>MAX_FLOAT32</span></td>
<td colspan="1"><span>3.402823e38</span></td></tr>
<tr>
<td colspan="1"><span>MIN_FLOAT64</span></td>
<td colspan="1">-1.7976931348623157e308</td></tr>
<tr>
<td colspan="1"><span>MAX_FLOAT64</span></td>
<td colspan="1"><span>1.7976931348623157e308</span></td></tr>
<tr>
<td colspan="1"><span>NEG_INFINITY</span></td>
<td colspan="1"><span>-Float::INFINITY</span></td></tr>
<tr>
<td colspan="1"><span>POS_INFINITY</span></td>
<td colspan="1"><span>Float::INFINITY</span></td></tr></tbody></table></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Maximum Value</td>
<td colspan="1">

<span style="color: rgb(0,0,0);">Maximum allowed value for this parameter (Not given if Data Type = STRING or BLOCK)</span>

<span style="color: rgb(0,0,0);">See PARAMETER#Minimum Value for a list of special constants like MIN_UINT16 that may be used for this field.</span>
</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Default Value</td>
<td colspan="1">

<span style="color: rgb(0,0,0);">Default value for this parameter. You must provide a default but if you mark the parameter&nbsp;REQUIRED then scripts will be forced to specify a value.</span>

<span style="color: rgb(0,0,0);"><span style="color: rgb(0,0,0);">See PARAMETER#Minimum Value for a list of special constants like MIN_UINT16 that may be used for this field.</span></span>
</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description for this parameter. Must be enclosed with &quot;&quot;.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
PARAMETER SYNC 0 32 UINT 0xDEADBEEF 0xDEADBEEF 0xDEADBEEF &quot;Sync pattern&quot;
PARAMETER VALUE 32 32 FLOAT 0 10.5 2.5
PARAMETER LABEL 64 0 STRING &quot;COSMOS&quot; &quot;The label to apply&quot;</pre>

#### APPEND_PARAMETER[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#APPEND_PARAMETER "Link to this section")

The APPEND_PARAMETER keyword appends a command parameter to the end of the current command. Parameter details are the same as for the PARAMETER keyword except Bit Offset is not used.&nbsp;This is the preferred way to declare parameters as it allows for adding and removing parameters without having to recalculate bit offsets for all other parameters.

<pre>Example Usage:
APPEND_PARAMETER SYNC 32 UINT 0xDEADBEEF 0xDEADBEEF 0xDEADBEEF &quot;Sync pattern&quot;
APPEND_PARAMETER VALUE 32 FLOAT 0 10.5 2.5
APPEND_PARAMETER LABEL 0 STRING &quot;COSMOS&quot; &quot;The label to apply&quot;<span style="color: rgb(112,112,112);">
</span></pre>

#### <span style="color: rgb(0,0,0);">ID_PARAMETER</span>

Much like the PARAMETER keyword, the ID_PARAMETER keyword defines a command parameter in the current command. In addition, ID_PARAMETER(s) are used to identify a command given a binary array of data. A command packet may have one or more ID_PARAMETERs, all of which must match the binary data for the command to be identified.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the parameter. Must be unique within the command.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Bit Offset</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit offset into the command packet of the Most Significant Bit of this parameter. May be negative to indicate on offset from the end of the packet. Always use a bit offset of 0 for derived parameters.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Bit Size</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit size of this parameter. Zero or Negative values may be used to indicate that a string fills the packet up to the offset from the end of the packet specified by this value. If Bit Offset = 0 and Bit Size = 0 then this is a derived parameter and the Data Type must be set to 'DERIVED'.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Data Type</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Data Type of this parameter. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data, STRING = Character string data, BLOCK = Non-Ascii Data Block<span style="color: rgb(0,0,0);">, DERIVED = Bit Offset and Bit Size of 0</span>.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Minimum Value</td>
<td colspan="1">

<span style="color: rgb(0,0,0);">Minimum allowed value for this parameter (Not given if Data Type = STRING or BLOCK)</span>

<span style="color: rgb(0,0,0);"><span style="color: rgb(0,0,0);">See PARAMETER#Minimum Value for a list of special constants like MIN_UINT16 that may be used for this field.</span></span>
</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Maximum Value</td>
<td colspan="1">

<span style="color: rgb(0,0,0);">Maximum allowed value for this parameter (Not given if Data Type = STRING or BLOCK)</span>

<span style="color: rgb(0,0,0);"><span style="color: rgb(0,0,0);">See PARAMETER#Minimum Value for a list of special constants like MIN_UINT16 that may be used for this field.</span></span>
</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">ID Value</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Identification value for this parameter. The binary data must match this value for the buffer to be identified as this packet.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description for this parameter. Must be enclosed with &quot;&quot;.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
ID_PARAMETER OPCODE 32 32 UINT 2 2 2 &quot;Opcode identifier&quot;</pre>

#### APPEND_ID_PARAMETER

The APPEND_ID_PARAMETER keyword appends an ID command parameter to the end of the current command. Parameter details are the same as for the ID_PARAMETER keyword except Bit Offset is not used.

<pre>Example Usage:
APPEND_ID_PARAMETER OPCODE 32 UINT 2 2 2 &quot;Opcode identifier&quot;&nbsp;</pre>

#### ARRAY_PARAMETER[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#ARRAY_PARAMETER "Link to this section")

The ARRAY_PARAMETER keyword defines a command parameter in the current command that is an array.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the parameter. Must be unique within the command.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Bit Offset</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit offset into the command packet of the Most Significant Bit of this parameter. May be negative to indicate on offset from the end of the packet. Always use a bit offset of 0 for derived parameters.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Bit Size of Each Item</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit size of each array item. Must be greater than or equal to 0.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Data Type of Each Item</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Data Type of each array item. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data, STRING = Character string data, BLOCK = Non-Ascii Data Block<span style="color: rgb(0,0,0);">, DERIVED = Bit Offset and Bit Size of 0</span>.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Total Bit Size of Array</td>
<td colspan="1">Total Bit Size of the Array. Zero or Negative values may be used to indicate the array fills the packet up to the offset from the end of the packet specified by this value.</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description for this parameter. Must be enclosed with &quot;&quot;.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
ARRAY_PARAMETER ARRAY 64 64 FLOAT 640 &quot;Array of 10 64bit floats&quot;</pre>

#### APPEND_ARRAY_PARAMETER[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#APPEND_ARRAY_PARAMETER "Link to this section")

The APPEND_ARRAY_PARAMETER keyword appends an array command parameter to the end of the current command. Parameter details are the same as for the ARRAY_PARAMETER keyword except Bit Offset is not used.

<pre>Example Usage:
APPEND_ARRAY_PARAMETER ARRAY 64 FLOAT 640 &quot;Array of 10 64bit floats&quot;</pre>

#### SELECT_PARAMETER[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#SELECT_PARAMETER "Link to this section")

The SELECT_PARAMETER keyword selects an existing command parameter for editing in the current command.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the parameter to select for modification</span></td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
SELECT_COMMAND COSMOS START_LOGGING
  SELECT_PARAMETER LABEL</pre>

#### MACRO_APPEND_START and MACRO_APPEND_END

The MACRO_APPEND_START keyword is used to create a list of command parameters which are appended to the current command. Each of these parameters will be repeated with a number appended to their names to form a list of command parameters with a unique mnemonic for each parameter.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>First Number in Range</td>
<td><span style="color: rgb(0,0,0);">First value that will be appended to the parameter mnemonic </span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Last Number in Range</td>
<td colspan="1">Last number that will be appended to the parameter mnemonic</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Format String</td>
<td colspan="1"><span style="color: rgb(0,0,0);">An optional format string that defaults to &quot;%s%d&quot;. Where the %s represents the constant portion of the items mnemonic and the %d represents the number in the range that is appended. For example, with a range of 1 to 2 and two items named VALUE and DATA, the format string &quot;%s_%d&quot; would create the mnemonics VALUE_1, DATA_1, VALUE_2, and DATA_2.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
MACRO_APPEND_START 1 2 &quot;%s_%d&quot;
  APPEND_PARAMETER VALUE 16 UINT 0 5 1 &quot;Value&quot;
  APPEND_PARAMETER DATA 16 UINT 0 5 2 &quot;Data&quot;
MACRO_APPEND_END</pre>

This results in a command with the following mnemonics: VALUE_1, DATA_1, VALUE_2, and DATA_2. All VALUE parameters will have the same default of 1 and all DATA parameters have the same default of 2. Note that due to the dynamic nature of this keyword you must use the APPEND variation of the PARAMETER keywords.

#### DISABLE_MESSAGES[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#HAZARDOUS "Link to this section")

Disable the COSMOS Command and Telemetry Server from printing cmd(...) messages for this command. &nbsp;Commands are still logged.

#### <span style="color: rgb(0,0,0);">META</span>

The META keyword stores metadata for the current command that can be used by custom tools for various purposes (For example to store additional information needed to generate FSW header files).

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Meta Name</td>
<td><span style="color: rgb(0,0,0);">Name of the metadata to store</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Meta Values</td>
<td colspan="1">One or more values to be stored for this Meta Name</td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
META FSW_TYPE &quot;struct command&quot;</pre>

#### Parameter Modifiers

The following keywords modify a parameter and are only applicable after the various PARAMETER keywords as defined above. They are typically indented within the definition file to show ownership to the previously defined parameter.

##### <span style="color: rgb(112,112,112);">REQUIRED</span>

Declares that when sending the command via Script Runner a value must always be given for the current command parameter. This prevents the user from relying on a default value. Note that this does not affect Command Sender which will still populate the field with the default value provided in the PARAMETER definition.

##### FORMAT_STRING[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#FORMAT_STRING "Link to this section")

The FORMAT_STRING keyword adds printf style formatting to a command parameter. This can be used to set how default command parameter values are displayed in Command Sender.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Format</td>
<td><span style="color: rgb(0,0,0);">How to format the command parameter. For example: &quot;0x%0X&quot; will display a parameter in hex.</span></td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
FORMAT_STRING &quot;0x%0X&quot;&nbsp;</pre>

##### UNITS

The UNITS keyword add units knowledge to a parameter.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Full Name</td>
<td>Full name of the units type. For example: Celcius</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Abbreviated Name</td>
<td colspan="1">Abbreviation for the units. For example: C</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
UNITS Celcius C
UNITS Kilometers KM&nbsp;</pre>

##### MINIMUM_VALUE, MAXIMUM_VALUE, DEFAULT_VALUE, DESCRIPTION[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#MINIMUM_VALUE "Link to this section")

These keywords allow you to override an existing value. This is useful for changing things in conjunction with SELECT_COMMAND and SELECT_PARAMETER.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Value</td>
<td><span style="color: rgb(0,0,0);">The new value to replace the previously defined value</span></td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
SELECT_COMMAND COSMOS START_LOGGING
  SELECT_PARAMETER OPCODE
    MINIMUM_VALUE 1
    MAXIMUM_VALUE 1
    DEFAULT_VALUE 1
    DESCRIPTION &quot;Opcode is the command identifier&quot;&nbsp;</pre>

##### <span style="color: rgb(112,112,112);">STATE</span>

<span style="color: rgb(51,51,51);">The STATE keyword defines a key/value pair for the current command parameter. For example, you might define states for ON = 1 and OFF = 0. This allows the word ON to be used rather than the number 1 when sending the command parameter and allows for much greater clarity and less chance for user error.</span>&nbsp;

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Key</td>
<td><span style="color: rgb(0,0,0);">The state name</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Value</td>
<td colspan="1">The state value</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">HAZARDOUS</td>
<td colspan="1">Keyword the indicates the state is hazardous. This will cause a popup to ask for user confirmation when sending this command.</td>
<td colspan="1">No</td></tr>
<tr>
<td colspan="1">Hazardous Description</td>
<td colspan="1">Description about why this state is hazardous.</td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
APPEND_PARAMETER ENABLE 32 UINT 0 1 0 &quot;Enable setting&quot;
  STATE FALSE 0
  STATE TRUE 1
APPEND_PARAMETER STRING 1024 STRING &quot;NOOP&quot; &quot;String parameter&quot;
  STATE &quot;NOOP&quot; &quot;NOOP&quot;
  STATE &quot;ARM LASER&quot; &quot;ARM LASER&quot; HAZARDOUS &quot;Arming the laser is an eye safety hazard&quot;
  STATE &quot;FIRE LASER&quot; &quot;FIRE LASER&quot; HAZARDOUS &quot;WARNING! Laser will be fired!&quot;</pre>

##### WRITE_CONVERSION[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#POLY_WRITE_CONVERSION "Link to this section")

The WRITE_CONVERSION keyword applies a conversion to the current command parameter. This conversion is implemented in a custom Ruby file which should be located in the target's lib folder and required by the target's target.txt file. See the documentation in <ac:link ac:anchor="TargetConfiguration"><ri:page ri:content-title="System Configuration" /></ac:link>. The class must require 'cosmos/conversions/conversion' and inherit from Conversion. It must implement the initialize method if it takes extra parameters and must always implement the call method. The conversion factor is applied to the value entered by the user before it is written into the binary command packet and sent.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Class file name</td>
<td><span style="color: rgb(0,0,0);">The file name which contains the Ruby class. The file name must be named after the class such that the class is a CamelCase version of the underscored file name. For example: 'the_great_conversion.rb' should contain 'class TheGreatConversion'.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Param X</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Parameter #x. Additional parameter values for the conversion which are passed to the class constructor.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
WRITE_CONVERSION the_great_conversion.rb 1000</pre>
<pre>the_great_conversion.rb:
require 'cosmos/conversions/conversion'
module Cosmos
  class TheGreatConversion &lt; Conversion
    def initialize(multiplier)
      super()
      @multiplier = multiplier
    end
    def call(value, packet, buffer)
      return value * multiplier
    end
  end
end&nbsp;</pre>

##### POLY_WRITE_CONVERSION[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#POLY_WRITE_CONVERSION "Link to this section")

The POLY_WRITE_CONVERSION keyword adds a polynomial conversion factor to the current command parameter. This conversion factor is applied to the value entered by the user before it is written into the binary command packet and sent.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>C0</td>
<td><span style="color: rgb(0,0,0);">Coefficient #0</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Cx</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Coefficient #x. Additional coefficient values for the conversion. Any order polynomial conversion may be used so the value of 'x' will vary with the order of the polynomial. Note that larger order polynomials take longer to process than shorter order polynomials, but are sometimes more accurate.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
POLY_WRITE_CONVERSION 10 0.5 0.25</pre>

##### <span style="line-height: 1.6666;">SEG_POLY_WRITE_CONVERSION</span>

The SEG_POLY_WRITE_CONVERSION keyword adds a segmented polynomial conversion factor to the current command parameter. This conversion factor is applied to the value entered by the user before it is written into the binary command packet and sent.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Lower Bound</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Defines the lower bound of the range of values that this segmented polynomial applies to. Is ignored for the segment with the smallest lower bound.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td>C0</td>
<td><span style="color: rgb(0,0,0);">Coefficient #0</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Cx</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Coefficient #x. Additional coefficient values for the conversion. Any order polynomial conversion may be used so the value of 'x' will vary with the order of the polynomial. Note that larger order polynomials take longer to process than shorter order polynomials, but are sometimes more accurate.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
SEG_POLY_WRITE_CONVERSION 0 10 0.5 0.25 # Apply the conversion to all values &lt; 50
SEG_POLY_WRITE_CONVERSION 50 11 0.5 0.275 # Apply the conversion to all values &gt;= 50 and &lt; 100
SEG_POLY_WRITE_CONVERSION 100 12 0.5 0.3 # Apply the conversion to all values &gt;= 100</pre>

##### GENERIC_WRITE_CONVERSION_START and&nbsp;GENERIC_WRITE_CONVERSION_END

**NOTE:&nbsp;Generic conversions are not a good long term solution.&nbsp; Consider creating a conversion class and using WRITE_CONVERSION instead.&nbsp;&nbsp;WRITE_CONVERSION is easier to debug and higher performance.&nbsp;**

The GENERIC_WRITE_CONVERSION_START keyword adds a generic conversion function to the current command parameter. This conversion factor is applied to the value entered by the user before it is written into the binary command packet and sent. The conversion is specified as ruby code that receives two implied parameters: 'value' which is the raw value being written, and 'packet' which is a reference to the command packet class (Note: referencing the packet as 'myself' is still supported for backwards compatibility). The last line of ruby code given should return the converted value. The GENERIC_WRITE_CONVERSION_END keyword specifies that all lines of ruby code for the conversion have been given.

<pre>Example Usage:
APPEND_PARAMETER ITEM1 32 UINT 0 0xFFFFFFFF 0
  GENERIC_WRITE_CONVERSION_START
    (value * 1.5).to_i # Convert the value by a scale factor
  GENERIC_WRITE_CONVERSION_END</pre>
<pre>&nbsp;</pre>

Note: If you need to apply a conversion that depends on another parameter being set then special code must be added to check the other parameter's value. COSMOS processes the parameters as a Hash and the order or processing is NOT guaranteed. For example:

<pre class="wiki">COMMAND INST SETPOINT BIG_ENDIAN &quot;Control Setpoint&quot;
  ..
  APPEND_PARAMETER ZONE 8 UINT 1 10 1 &quot;Heater zone&quot;
    STATE ONE 1
    STATE TWO 2
  APPEND_PARAMETER SETPOINT 32 FLOAT 0 1000 0 &quot;Setpoint&quot;
    GENERIC_WRITE_CONVERSION_START
      result = nil
      case myself.given_values['ZONE'] # Access the zone value
      when 'ONE'
        result = value * 1
      when 'TWO'
        result = value * 2
      end
      return result
    GENERIC_WRITE_CONVERSION_END</pre>

##### META

The META keyword stores metadata for the current command parameter that can be used by custom tools for various purposes (For example to store additional information needed to generate FSW header files).

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Meta Name</td>
<td><span style="color: rgb(0,0,0);">Name of the metadata to store</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Meta Values</td>
<td colspan="1">One or more values to be stored for this Meta Name</td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
META TEST &quot;This parameter is for test purposes only&quot;</pre>

### Example File[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#ExampleFile1 "Link to this section")

**Example File: &lt;COSMOSPATH&gt;/config/MY_TARGET/cmd_tlm/cmds.txt**

<pre class="wiki">COMMAND MY_TARGET COLLECT_DATA BIG_ENDIAN &quot;Commands my target to collect data&quot;
  PARAMETER CCSDSVER 0 3 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER VERSION NUMBER&quot;
  PARAMETER CCSDSTYPE 3 1 UINT 1 1 1 &quot;CCSDS PRIMARY HEADER PACKET TYPE&quot;
  PARAMETER CCSDSSHF 4 1 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER SECONDARY HEADER FLAG&quot;
  ID_PARAMETER CCSDSAPID 5 11 UINT 0 2047 100 &quot;CCSDS PRIMARY HEADER APPLICATION ID&quot;
  PARAMETER CCSDSSEQFLAGS 16 2 UINT 3 3 3 &quot;CCSDS PRIMARY HEADER SEQUENCE FLAGS&quot;
  PARAMETER CCSDSSEQCNT 18 14 UINT 0 16383 0 &quot;CCSDS PRIMARY HEADER SEQUENCE COUNT&quot;
  PARAMETER CCSDSLENGTH 32 16 UINT 4 4 4 &quot;CCSDS PRIMARY HEADER PACKET LENGTH&quot;
  PARAMETER ANGLE 48 32 FLOAT -180.0 180.0 0.0 &quot;ANGLE OF INSTRUMENT IN DEGREES&quot;
    POLY_WRITE_CONVERSION 0 0.01745 0 0
  PARAMETER MODE 80 8 UINT 0 1 0 &quot;DATA COLLECTION MODE&quot;
    STATE NORMAL 0
    STATE DIAG 1

COMMAND MY_TARGET NOOP BIG_ENDIAN &quot;Do Nothing&quot;
  PARAMETER CCSDSVER 0 3 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER VERSION NUMBER&quot;
  PARAMETER CCSDSTYPE 3 1 UINT 1 1 1 &quot;CCSDS PRIMARY HEADER PACKET TYPE&quot;
  PARAMETER CCSDSSHF 4 1 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER SECONDARY HEADER FLAG&quot;
  ID_PARAMETER CCSDSAPID 5 11 UINT 0 2047 101 &quot;CCSDS PRIMARY HEADER APPLICATION ID&quot;
  PARAMETER CCSDSSEQFLAGS 16 2 UINT 3 3 3 &quot;CCSDS PRIMARY HEADER SEQUENCE FLAGS&quot;
  PARAMETER CCSDSSEQCNT 18 14 UINT 0 16383 0 &quot;CCSDS PRIMARY HEADER SEQUENCE COUNT&quot;
  PARAMETER CCSDSLENGTH 32 16 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER PACKET LENGTH&quot;
  PARAMETER DUMMY 48 8 UINT 0 0 0 &quot;DUMMY PARAMETER BECAUSE CCSDS REQUIRES 1 BYTE OF DATA&quot;

COMMAND MY_TARGET SETTINGS BIG_ENDIAN &quot;Set the Settings&quot;
  PARAMETER CCSDSVER 0 3 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER VERSION NUMBER&quot;
  PARAMETER CCSDSTYPE 3 1 UINT 1 1 1 &quot;CCSDS PRIMARY HEADER PACKET TYPE&quot;
  PARAMETER CCSDSSHF 4 1 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER SECONDARY HEADER FLAG&quot;
  ID_PARAMETER CCSDSAPID 5 11 UINT 0 2047 102 &quot;CCSDS PRIMARY HEADER APPLICATION ID&quot;
  PARAMETER CCSDSSEQFLAGS 16 2 UINT 3 3 3 &quot;CCSDS PRIMARY HEADER SEQUENCE FLAGS&quot;
  PARAMETER CCSDSSEQCNT 18 14 UINT 0 16383 0 &quot;CCSDS PRIMARY HEADER SEQUENCE COUNT&quot;
  PARAMETER CCSDSLENGTH 32 16 UINT 0 0 0 &quot;CCSDS PRIMARY HEADER PACKET LENGTH&quot;
  MACRO_APPEND_START 1 5
    APPEND_PARAMETER SETTING 16 UINT 0 5 0 &quot;Setting #x&quot;
  MACRO_APPEND_END</pre>

# Telemetry Definition Files[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#TelemetryDefinitionFiles "Link to this section")

Telemetry definition files define the telemetry packets that can be received and processed from COSMOS targets. One large file can be used to define the telemetry packets, or multiple files can be used at the user's discretion.&nbsp;Telemetry definition files are placed in the config/TARGET/cmd_tlm directory and are processed alphabetically. Therefore if you have some telemetry files that depend on others, e.g. they override or extend existing telemetry, they must be named last. Due to the way the&nbsp;[ASCII Table](http://www.asciitable.com/)&nbsp;is structured, files beginning with capital letters are processed before lower case letters. To force a file to be processed last either prepend it with 'z' or '~'.

## **Telemetry Keywords:**

### TELEMETRY[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#COMMAND "Link to this section")

The TELEMETRY keyword designates the start of a new telemetry packet.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Target Name</td>
<td><span style="color: rgb(0,0,0);">Name of the target this command is associated with</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Packet Name</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Name of this telemetry packet. Also referred to as its mnemonic. Must be unique to telemetry packets in this target. Ideally will be as short and clear as possible.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">BIG_ENDIAN or LITTLE_ENDIAN</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Indicates if the data in this packet is in Big Endian or Little Endian format.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Description</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description of this telemetry packet. Must be enclosed with &quot;&quot;</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
TELEMETRY COSMOS VERSION BIG_ENDIAN &quot;Version information&quot;</pre>

### SELECT_TELEMETRY[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#SELECT_COMMAND "Link to this section")

The SELECT_TELEMETRY keyword selects an existing telemetry packet for editing.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Target Name</td>
<td><span style="color: rgb(0,0,0);">Name of the target this telemetry packet is associated with</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Packet Name</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Name of this telemetry packet</span></td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
SELECT_TELEMETRY COSMOS VERSION</pre>

### LIMITS_GROUP[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#LIMITS_GROUP "Link to this section")

The LIMITS_GROUP keyword defines a related group of limits that can be enabled and disabled together. It can be used to group related limits as a subsystem that can be enabled or disabled as that particular subsystem is powered (for example). To enable a group call the enable_limits_group(&quot;NAME&quot;) method in Script Runner. To disable a group call the disable_limits_group(&quot;NAME&quot;) in Script Runner. Items can belong to multiple groups but the last enabled or disabled group &quot;wins&quot;. For example, if an item belongs to GROUP1 and GROUP2 and you first enable GROUP1 and then disable GROUP2 the item will be disabled. If you then enable GROUP1 again it will be enabled.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Group Name</td>
<td><span style="color: rgb(0,0,0);">Name of the limits group</span></td>
<td>Yes</td></tr></tbody></table>

### LIMITS_GROUP_ITEM

The LIMITS_GROUP_ITEM keyword adds the specified telemetry item to the last defined LIMITS_GROUP.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Target Name</td>
<td><span style="color: rgb(0,0,0);">Name of the target</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Packet Name</td>
<td colspan="1">Name of the packet</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Item Name</td>
<td colspan="1">Name of the telemetry item to add to the group</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
LIMITS_GROUP SUBSYSTEM
  LIMITS_GROUP_ITEM INST HEALTH_STATUS TEMP1
  LIMITS_GROUP_ITEM INST HEALTH_STATUS TEMP2
  LIMITS_GROUP_ITEM INST HEALTH_STATUS TEMP3</pre>

This information is typically kept in a separate configuration file in the config/TARGET/cmd_tlm folder named limits_groups.txt. If you want to configure multiple target items in a particular group you should put this information in the config/SYSTEM/cmd_tlm/limits_groups.txt file. The SYSTEM target is processed last and contains information that crosses target boundaries.

### Telemetry Modifiers

The following keywords modify a telemetry packet and are only applicable after the TELEMETRY or SELECT_TELEMETRY keywords. They are typically indented within the definition file to show ownership to the previously defined telemetry packet.

#### <span style="color: rgb(51,51,51);line-height: 1.5;">ITEM</span>

The ITEM keyword defines a telemetry item in the current telemetry packet.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the telemetry item. Also referred to as its mnemonic. Must be unique within the packet.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Bit Offset</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit offset into the telemetry packet of the Most Significant Bit of this parameter. May be negative to indicate on offset from the end of the packet. Always use a bit offset of 0 for derived parameters.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Bit Size</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit size of this <span style="color: rgb(0,0,0);">telemetry item</span>. Zero or Negative values may be used to indicate that a string fills the packet up to the offset from the end of the packet specified by this value. If Bit Offset = 0 and Bit Size = 0 then this is a derived item and the Data Type must be set to 'DERIVED'.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Data Type</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Data Type of this <span style="color: rgb(0,0,0);">telemetry item</span>. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data, STRING = Character string data, BLOCK = Non-Ascii Data Block, DERIVED = Bit Offset and Bit Size of 0.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description for this <span style="color: rgb(0,0,0);">telemetry item</span>. Must be enclosed with &quot;&quot;.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
ITEM PKTID 112 16 UINT &quot;Packet ID&quot;</pre>

#### APPEND_ITEM[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#APPEND_ITEM "Link to this section")

The APPEND_ITEM keyword appends a new telemetry item to the end of the current telemetry packet. Parameter details are the same as the ITEM keyword except that Bit Offset is not used. This is the preferred way to declare items as it allows for adding and removing items without having to recalculate bit offsets for all other items.

<pre>Example Usage:
APPEND_ITEM PKTID 16 UINT &quot;Packet ID&quot;&nbsp;</pre>

#### ID_ITEM[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#ID_ITEM "Link to this section")

Much like the ITEM keyword, the ID_ITEM keyword defines a telemetry item in the current telemetry packet. However, ID_ITEMs are used to identify a telemetry packet from a binary array of data. The COSMOS Commmand and Telemetry Server identifies packets after they are received by an interface. A telemetry packet may have one or more ID_ITEMS, all of which must match the binary data for the telemetry packet to be identified.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the telemetry item. Also referred to as its mnemonic. Must be unique within the packet.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Bit Offset</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit offset into the telemetry packet of the Most Significant Bit of this parameter. May be negative to indicate on offset from the end of the packet. Always use a bit offset of 0 for derived parameters.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Bit Size</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit size of this telemetry item. Zero or Negative values may be used to indicate that a string fills the packet up to the offset from the end of the packet specified by this value. If Bit Offset = 0 and Bit Size = 0 then this is a derived item and the Data Type must be set to 'DERIVED'.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Data Type</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Data Type of this <span style="color: rgb(0,0,0);">telemetry item</span>. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data, STRING = Character string data, BLOCK = Non-Ascii Data Block, DERIVED = Bit Offset and Bit Size of 0.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">ID Value</td>
<td colspan="1">The value of this telemetry item that uniquely identifies this telemetry packet</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description for this <span style="color: rgb(0,0,0);">telemetry item</span>. Must be enclosed with &quot;&quot;.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
ID_ITEM PKTID 112 16 UINT 1 &quot;Packet ID which must be 1&quot;</pre>

#### APPEND_ID_ITEM[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#APPEND_ID_ITEM "Link to this section")

The APPEND_ID_ITEM keyword appends a new id telemetry item to the end of the current telemetry packet. Parameter details are the same as the ID_ITEM keyword except that Bit Offset is not used.

<pre>Example Usage:
APPEND_ID_ITEM PKTID 16 UINT 1 &quot;Packet ID which must be 1&quot;</pre>

#### ARRAY_ITEM[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#ARRAY_ITEM "Link to this section")

The ARRAY_ITEM keyword defines a telemetry item in the current telemetry packet that is an array.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the telemetry item. Also referred to as its mnemonic. Must be unique within the packet.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Bit Offset</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit offset into the telemetry packet of the Most Significant Bit of this parameter. May be negative to indicate on offset from the end of the packet. Always use a bit offset of 0 for derived parameters.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Bit Size of Each Item</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Bit size of each array item. Must be greater than or equal to 0. If Bit Offset = 0 and Bit Size = 0 then this is a derived parameter and the Data Type must be set to 'DERIVED'.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Data Type of Each Item</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Data Type of each array item. Possible types: INT = Integer, UINT = Unsigned Integer, FLOAT = IEEE Floating point data, STRING = Character string data, BLOCK = Non-Ascii Data Block, DERIVED = Bit Offset and Bit Size of 0.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Total Bit Size of Array</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Total Bit Size of the Array. Zero or Negative values may be used to indicate the array fills the packet up to the offset from the end of the packet specified by this value.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Description</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Description for this parameter. Must be enclosed with &quot;&quot;.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
ARRAY_ITEM 64 32 FLOAT 320 &quot;Array of 10 floats&quot;</pre>

#### APPEND_ARRAY_ITEM[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#APPEND_ARRAY_ITEM "Link to this section")

The APPEND_ARRAY_ITEM keyword appends a new array telemetry item to the end of the current telemetry packet. Parameter details are the same as the ARRAY_ITEM keyword except that Bit Offset is not used.

<pre>Example Usage:
APPEND_ARRAY_ITEM 32 FLOAT 320 &quot;Array of 10 floats&quot;</pre>

#### SELECT_ITEM[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#SELECT_PARAMETER "Link to this section")

The SELECT_ITEM keyword selects an existing telemetry item for editing in the current telemetry packet.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Name</td>
<td><span style="color: rgb(0,0,0);">Name of the telemetry item to select for modification</span></td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
SELECT_TELEMETRY COSMOS VERSION
  SELECT_ITEM RUBY</pre>

#### MACRO_APPEND_START and MACRO_APPEND_END

The MACRO_APPEND_START keyword is used to create a list of telemetry items which are appended to the current telemetry packet. Each of these items will be repeated with a number appended to their names to form a list of items with a unique mnemonic for each.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>First Number in Range</td>
<td><span style="color: rgb(0,0,0);">First value that will be appended to the telemetry item mnemonic </span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Last Number in Range</td>
<td colspan="1">Last number that will be appended to the <span style="color: rgb(0,0,0);">telemetry item </span>mnemonic</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Format String</td>
<td colspan="1"><span style="color: rgb(0,0,0);">An optional format string that defaults to &quot;%s%d&quot;. Where the %s represents the constant portion of the items mnemonic and the %d represents the number in the range that is appended. For example, with a range of 1 to 2 and two items named VALUE and DATA, the format string &quot;%s_%d&quot; would create the mnemonics VALUE_1, DATA_1, VALUE_2, and DATA_2.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
MACRO_APPEND_START 1 2 &quot;%s_%d&quot;
  APPEND_ITEM VALUE 16 UINT &quot;Value&quot;
  APPEND_ITEM DATA 16 UINT &quot;Data&quot;
MACRO_APPEND_END</pre>

This results in a telemtry packet with the following mnemonics: VALUE_1, DATA_1, VALUE_2, and DATA_2. Note that due to the dynamic nature of this keyword you must use the APPEND variation of the ITEM keywords.

#### <span style="color: rgb(0,0,0);">META</span>

The META keyword stores metadata for the current telemetry packet that can be used by custom tools for various purposes (For example to store additional information needed to generate FSW header files).

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Meta Name</td>
<td><span style="color: rgb(0,0,0);">Name of the metadata to store</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Meta Values</td>
<td colspan="1">One or more values to be stored for this Meta Name</td>
<td colspan="1">No</td></tr></tbody></table>

&nbsp;

<pre>Example Usage:
META FSW_TYPE &quot;struct tlm_packet&quot;</pre>

#### Item Modifiers

The following keywords modify a telemetry item and are only applicable after the various ITEM keywords as defined above. They are typically indented within the definition file to show ownership to the previously defined telemetry item.

##### FORMAT_STRING[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#FORMAT_STRING "Link to this section")

The FORMAT_STRING keyword adds printf style formatting to a telemetry item.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Format</td>
<td><span style="color: rgb(0,0,0);">How to format the command parameter. For example: &quot;0x%0X&quot; will display an item in hex.</span></td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
FORMAT_STRING &quot;0x%0X&quot;&nbsp;</pre>

##### UNITS

The UNITS keyword add units knowledge to a telemetry item.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Full Name</td>
<td>Full name of the units type. For example: Celcius</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Abbreviated Name</td>
<td colspan="1">Abbreviation for the units. For example: C</td>
<td colspan="1">Yes</td></tr></tbody></table>
<pre>Example Usage:
UNITS Celcius C
UNITS Kilometers KM&nbsp;</pre>

##### DESCRIPTION[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#MINIMUM_VALUE "Link to this section")

The DESCRIPTION keywords allow you to override an existing description. This is useful for changing things in conjunction with SELECT_TELEMETRY and SELECT_ITEM.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Description</td>
<td><span style="color: rgb(0,0,0);">The new description</span></td>
<td>Yes</td></tr></tbody></table>
<pre>Example Usage:
SELECT_TELEMETRY COSMOS VERSION
  SELECT_PARAMETER RUBY
    DESCRIPTION &quot;The Ruby version&quot;&nbsp;</pre>

##### <span>STATE</span>

<span>The STATE keyword defines a key/value pair for the current telemetry item. For example, you might define states for ON = 1 and OFF = 0. This allows the word ON to be used rather than the number 1 when checking the telemetry item and allows for much greater clarity and less chance for user error.</span>&nbsp;

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Key</td>
<td><span style="color: rgb(0,0,0);">The state name</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Value</td>
<td colspan="1">The state value</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Color</td>
<td colspan="1"><span style="color: rgb(0,0,0);">The color the state should be displayed as. Default is black. Choices are GREEN, YELLOW, RED.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
APPEND_ITEM ENABLE 32 UINT &quot;Enable setting&quot;
  STATE FALSE 0
  STATE TRUE 1
APPEND_ITEM STRING 1024 STRING &quot;String&quot;
  STATE &quot;NOOP&quot; &quot;NOOP&quot; GREEN
  STATE &quot;ARM LASER&quot; &quot;ARM LASER&quot; YELLOW
  STATE &quot;FIRE LASER&quot; &quot;FIRE LASER&quot; RED</pre>

##### READ_CONVERSION[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#POLY_WRITE_CONVERSION "Link to this section")

The READ_CONVERSION keyword applies a conversion to the current telemetry item. This conversion is implemented in a custom Ruby file which should be located in the target's lib folder and required by the target's target.txt file. See the documentation in&nbsp;<ac:link ac:anchor="TargetConfiguration"><ri:page ri:content-title="System Configuration" /></ac:link>. The class must require 'cosmos/conversions/conversion' and inherit from Conversion. It must implement the initialize method if it takes extra parameters and must always implement the call method.&nbsp;This conversion factor is applied to the raw value in the telemetry packet before it is displayed to the user. The user still has the ability to see the raw unconverted value in a details dialog.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Class file name</td>
<td><span style="color: rgb(0,0,0);">The file name which contains the Ruby class. The file name must be named after the class such that the class is a CamelCase version of the underscored file name. For example: 'the_great_conversion.rb' should contain 'class TheGreatConversion'.</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Param X</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Parameter #x. Additional parameter values for the conversion which are passed to the class constructor.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
WRITE_CONVERSION the_great_conversion.rb 1000</pre>
<pre>the_great_conversion.rb:
require 'cosmos/conversions/conversion'
module Cosmos
  class TheGreatConversion &lt; Conversion
    def initialize(multiplier)
      super()
      @multiplier = multiplier
    end
    def call(value, packet, buffer)
      return value * multiplier
    end
  end
end&nbsp;</pre>

##### POLY_READ_CONVERSION[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#POLY_WRITE_CONVERSION "Link to this section")

The POLY_READ_CONVERSION keyword adds a polynomial conversion factor to the current telemetry item. This conversion factor is applied to the raw value in the telemetry packet before it is displayed to the user. The user still has the ability to see the raw unconverted value in a details dialog.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>C0</td>
<td><span style="color: rgb(0,0,0);">Coefficient #0</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Cx</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Coefficient #x. Additional coefficient values for the conversion. Any order polynomial conversion may be used so the value of 'x' will vary with the order of the polynomial. Note that larger order polynomials take longer to process than shorter order polynomials, but are sometimes more accurate.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
POLY_READ_CONVERSION 10 0.5 0.25</pre>

##### <span>SEG_POLY_READ_CONVERSION</span>

The SEG_POLY_READ_CONVERSION keyword adds a segmented polynomial conversion factor to the current telemetry item.&nbsp;This conversion factor is applied to the raw value in the telemetry packet before it is displayed to the user. The user still has the ability to see the raw unconverted value in a details dialog.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Lower Bound</td>
<td colspan="1"><span style="color: rgb(0,0,0);">Defines the lower bound of the range of values that this segmented polynomial applies to. Is ignored for the segment with the smallest lower bound.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td>C0</td>
<td><span style="color: rgb(0,0,0);">Coefficient #0</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Cx</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">Coefficient #x. Additional coefficient values for the conversion. Any order polynomial conversion may be used so the value of 'x' will vary with the order of the polynomial. Note that larger order polynomials take longer to process than shorter order polynomials, but are sometimes more accurate.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
SEG_POLY_READ_CONVERSION 0 10 0.5 0.25 # Apply the conversion to all values &lt; 50
SEG_POLY_READ_CONVERSION 50 11 0.5 0.275 # Apply the conversion to all values &gt;= 50 and &lt; 100
SEG_POLY_READ_CONVERSION 100 12 0.5 0.3 # Apply the conversion to all values &gt;= 100</pre>

##### GENERIC_READ_CONVERSION_START and&nbsp;GENERIC_READ_CONVERSION_END

**NOTE: Generic conversions are not a good long term solution.&nbsp; Consider creating a conversion class and using READ_CONVERSION instead.&nbsp; READ_CONVERSION is easier to debug and higher performance. **

The GENERIC_READ_CONVERSION_START keyword adds a generic conversion function to the current telemetry item. This conversion factor is applied to the raw value in the telemetry packet before it is displayed to the user. The user still has the ability to see the raw unconverted value in a details dialog. The conversion is specified as ruby code that receives two implied parameters: 'value' which is the raw value being read, and 'myself' which is a reference to the telemetry packet class. The last line of ruby code given should return the converted value. The GENERIC_READ_CONVERSION_END keyword specifies that all lines of ruby code for the conversion have been given.

<pre>Example Usage:
APPEND_ITEM ITEM1 32 UINT
  GENERIC_READ_CONVERSION_START
    value * 1.5 &nbsp;# Convert the value by a scale factor</pre>
<pre>&nbsp;GENERIC_READ_CONVERSION_END&nbsp;</pre>

&nbsp;&nbsp;&nbsp;

&nbsp;You can also create a conversion that depends on another parameter For example:

<pre class="wiki">TELEMETRY INST HEALTH_STATUS BIG_ENDIAN &quot;Health and status&quot;
  ..
  APPEND_ITEM ZONE 8 UINT &quot;Heater zone&quot;
    STATE ONE 1
    STATE TWO 2
  ITEM ZONE_CONV 0 0 DERIVED
    GENERIC_READ_CONVERSION_START
      result = myself.read('ZONE', :RAW) # Access the raw zone value
      return result * 1.5
    GENERIC_READ_CONVERSION_END</pre>

##### LIMITS[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#LIMITS "Link to this section")

The LIMITS keywords defines a set of limits for a telemetry item. If limits are violated a message is printed in the Command and Telemetry Server to indicate an item went out of limits. Other tools also use this information to update displays with different colored telemetry items or other useful information. The concept of &quot;limits sets&quot; is defined to allow for different limits values in different environments. For example, you might want tighter or looser limits on telemetry if your environment changes such as during thermal vacuum testing.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Limits Set</td>
<td colspan="1">Name of the limits set. If you have no unique limits sets use the keyword DEFAULT.</td>
<td colspan="1">Yes</td></tr>
<tr>
<td>Persistence</td>
<td>Number of consecutive times the telemetry item must be within a different limits range before changing limits state.</td>
<td>Yes</td></tr>
<tr>
<td colspan="1">ENABLED or DISABLED</td>
<td colspan="1">Whether limits monitoring for this telemetry item is initially enabled or disabled.</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Red Low Limit</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">If the telemetry value is less than or equal to this value a Red Low condition will be detected.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Yellow Low Limit</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">If the telemetry value is less than or equal to this value, but greater than the Red Low Limit, a Yellow Low condition will be detected.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Yellow High Limit</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">If the telemetry value is greater than or equal to this value, but less than the Red High Limit, a Yellow High condition will be detected.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1"><span style="color: rgb(0,0,0);">Red High Limit</span></td>
<td colspan="1"><span style="color: rgb(0,0,0);">If the telemetry value is greater than or equal to this value a Red High condition will be detected.</span></td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Green Low Limit</td>
<td colspan="1">Setting the Green Low and Green High limits defines an &quot;operational limit&quot; which is colored blue by COSMOS. This allows for a distinct desired operational range which is narrower than the green safety limit. If the telemetry value is greater than or equal to this value, but less than the Green High Limit, a Blue operational condition will be detected.</td>
<td colspan="1">No</td></tr>
<tr>
<td colspan="1">Green High Limit</td>
<td colspan="1">See above. <span>If the telemetry value is less than or equal to this value, but greater than the Green Low Limit, a Blue operational condition will be detected.</span></td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
LIMITS DEFAULT 3 ENABLED -80.0 -70.0 60.0 80.0 -20.0 20.0
LIMITS TVAC 3 ENABLED -80.0 -30.0 30.0 80.0&nbsp;</pre>

##### LIMITS_RESPONSE[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#LIMITS_RESPONSE "Link to this section")

The LIMITS_RESPONSE keyword defines a response class that will be called when the limits state of the current item changes.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Response Class Filename</td>
<td colspan="1">Name of the Ruby file which implements the limits response. This file should be in the config/TARGET/lib directory so it can be found by COSMOS.</td>
<td colspan="1">Yes</td></tr>
<tr>
<td>Response Specific Options</td>
<td>Variable length number of options that will be passed to the class constructor.</td>
<td>Response Specific</td></tr></tbody></table>
<pre>Example Usage:
LIMITS_RESPONSE example_limits_response.rb 10</pre>

##### PROCESSOR[](https://sw-eng.aero.ball.com/projects/cosmos/wiki/ConfigurationGuide#LIMITS_RESPONSE "Link to this section")

The PROCESSOR keyword defines a processor class that execute code every time a packet is received.

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td colspan="1">Processor Name</td>
<td colspan="1">The name of the processor</td>
<td colspan="1">Yes</td></tr>
<tr>
<td colspan="1">Processor Class Filename</td>
<td colspan="1">Name of the Ruby file which implements the processor. This file should be in the config/TARGET/lib directory so it can be found by COSMOS.</td>
<td colspan="1">Yes</td></tr>
<tr>
<td>Processor Specific Options</td>
<td>Variable length number of options that will be passed to the class constructor.</td>
<td>Processor Specific</td></tr></tbody></table>
<pre>Example Usage:
PROCESSOR TEMP1HIGH watermark_processor.rb TEMP1</pre>

##### META

<span style="color: rgb(51,51,51);">The META keyword stores metadata for the current item that can be used by custom tools for various purposes (For example to store additional information needed to generate FSW header files).</span>&nbsp;

<table>
<tbody>
<tr>
<th>Parameter</th>
<th>Description</th>
<th>Required</th></tr>
<tr>
<td>Meta Name</td>
<td><span style="color: rgb(0,0,0);">Name of the metadata to store</span></td>
<td>Yes</td></tr>
<tr>
<td colspan="1">Meta Values</td>
<td colspan="1">One or more values to be stored for this Meta Name</td>
<td colspan="1">No</td></tr></tbody></table>
<pre>Example Usage:
META TEST &quot;This item is for test purposes only&quot;</pre>

### <span style="line-height: 1.5;">Example File</span>

**Example File: &lt;COSMOSPATH&gt;/config/MY_TARGET/cmd_tlm/tlm.txt**

<pre class="wiki">TELEMETRY MY_TARGET HS BIG_ENDIAN &quot;Health and Status for My Target&quot;
  ITEM CCSDSVER 0 3 UINT &quot;CCSDS PACKET VERSION NUMBER (SEE CCSDS 133.0-B-1)&quot;
  ITEM CCSDSTYPE 3 1 UINT &quot;CCSDS PACKET TYPE (COMMAND OR TELEMETRY)&quot;
    STATE TLM 0
    STATE CMD 1
  ITEM CCSDSSHF 4 1 UINT &quot;CCSDS SECONDARY HEADER FLAG&quot;
    STATE FALSE 0
    STATE TRUE 1
  ID_ITEM CCSDSAPID 5 11 UINT 102 &quot;CCSDS APPLICATION PROCESS ID&quot;
  ITEM CCSDSSEQFLAGS 16 2 UINT &quot;CCSDS SEQUENCE FLAGS&quot;
    STATE FIRST 0
    STATE CONT 1
    STATE LAST 2
    STATE NOGROUP 3
  ITEM CCSDSSEQCNT 18 14 UINT &quot;CCSDS PACKET SEQUENCE COUNT&quot;
  ITEM CCSDSLENGTH 32 16 UINT &quot;CCSDS PACKET DATA LENGTH&quot;
  ITEM CCSDSDAY 48 16 UINT &quot;DAYS SINCE EPOCH (JANUARY 1ST, 1958, MIDNIGHT)&quot;
  ITEM CCSDSMSOD 64 32 UINT &quot;MILLISECONDS OF DAY (0 - 86399999)&quot;
  ITEM CCSDSUSOMS 96 16 UINT &quot;MICROSECONDS OF MILLISECOND (0-999)&quot;
  ITEM ANGLEDEG 112 16 INT &quot;Instrument Angle in Degrees&quot;
    POLY_READ_CONVERSION 0 57.295
  ITEM MODE 128 8 UINT &quot;Instrument Mode&quot;
    STATE NORMAL 0 GREEN
    STATE DIAG 1 YELLOW
  MACRO_APPEND_START 1 5
    APPEND_ITEM SETTING 16 UINT &quot;SETTING #x&quot;
  MACRO_APPEND_END
  ITEM TIMESECONDS 0 0 FLOAT &quot;DERIVED TIME SINCE EPOCH IN SECONDS&quot;
    GENERIC_READ_CONVERSION_START
      ((myself.ccsdsday.to_f * 86400.0) + (myself.ccsdsmsod.to_f / 1000.0) + (myself.ccsdsusoms.to_f / 1000000.0))
    GENERIC_READ_CONVERSION_END
  ITEM TIMEFORMATTED 0 0 STRING &quot;DERIVED TIME SINCE EPOCH AS A FORMATTED STRING&quot;
    GENERIC_READ_CONVERSION_START
      require 'time_util'
      time = TimeUtil.cds_to_mdy(myself.ccsdsday, myself.ccsdsmsod, myself.ccsdsusoms)
      sprintf('%04u/%02u/%02u %02u:%02u:%02u.%06u', time[0], time[1], time[2], time[3], time[4], time[5], time[6])
    GENERIC_READ_CONVERSION_END</pre>
<div><span style="color: rgb(112,112,112);white-space: pre-wrap;">
</span></div></ac:layout-cell><ac:layout-cell>
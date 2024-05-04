# CS2820 Spring 2024 WARP Project

## Sprint 3
- Updated ChannelAnalysis.java with new method createTable to build the channelAnalysisTable. Created helper methods to assist the createTable method and keep code clean: mapData(), processEntry().
- Updated ChannelVisualization.java to implement new ChannelAnalysis code. Edited createHeader(), createFooter(), createVisualization(), createVisualizationData(), createColumnHeader(), createName().
- Created a main method to test the creation of visualization in WarpSystem.java
- We updated this README to show all of the tasks for the project and who will do them.<br>
- We updated the Design and Project Plan document which explains our plans for how we completed this Sprint.<br>
- We created new methods in ChannelAnalysis.<br>
- Refactored VisualizationObject, VisualizationImplementation, and ChannelVisualization.<br>
- We created JUnit tests for the new methods created.<br>
- The Plan document and Sequence Diagram are both in a folder named 'Sprint3'.<br>
- Everything was completed for this Sprint.<br>

## Program specifications

The program is designed to handle and optimize channel scheduling within a broadcast system, which is critical for ensuring effective and conflict-free communication across various channels. 
It integrates components that simulate, analyze, and visualize channel usage and conflicts based on predefined or dynamically generated workloads and scheduling algorithms.

Channel Analysis is a core component of the program, responsible for analyzing the scheduling of communication channels within the network. 
Its primary goal is to identify and report potential scheduling conflicts that might occur due to the overlapping use of channels at the same timeslots.

Channel Visualization serves as a visual representation tool within the program, designed to provide a clear and interactive view of channel usage and scheduling across different timeslots. 

### Anthony Tasks:
<ol>
<li>Design and Project Plan Document</li>
<li>JUnit Tests</li>
<li>Check style guide compliance</li>
</ol>

### Macayla Tasks:
<ol>
<li>Design and Project Plan Document</li>
<li>JavaDoc comments</li>
<li>Update README</li>
</ol>

### Ashfaaq Tasks:
<ol>
<li>Created new methods in ChannelAnalysis: createTable() and its helper methods mapData() and processEntry().
<li>UML Sequence Diagram updates including all classes involved with the program and new methods in ChannelVisualization</li>
<li>Created new methods for ChannelVisualization class implementing logic to fit new methods in ChannelAnalysis.java: including createHeader(), createFooter(), createVisualization(), createVisualizationData(), createColumnHeader(), createName()</li>
<li>Edited README, edited documentation, assisted in JUnit test creation</li>
</ol>

### Dylan Tasks:
<ol>
<li>UML Sequence Diagram</li>
<li>Create new methods for ChannelVisualization class</li>
</ol>

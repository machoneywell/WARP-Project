package edu.uiowa.cs.warp;

import edu.uiowa.cs.warp.WarpDSL;

/**
 * Analyzes channel scheduling for a broadcast program.
 * Focuses on identify and reporting scheduling conflicts using program
 * data. This mainly helps in managing the scheduling of channels.
 * 
 * @author sgoddard
 * @version 1.7
 *
 */

public class ChannelAnalysis {

    private Program program;
    private ProgramSchedule programTable;
    private Boolean conflictExists;

    /**
     * Constructs a ChannelAnalysis using a WarpInterface.
     * 
     * @param warp The WarpInterface from which to construct the channel analysis.
     */
    public ChannelAnalysis(WarpInterface warp) {
        this(warp.toProgram(), false);
    }

    /**
     * Constructs a ChannelAnalysis using a Program, optionally initializing conflict detection.
     * 
     * @param program The program from which to construct the channel analysis.
     * @param conflictExists Initial state of conflict detection (true if conflicts exist, false otherwise).
     */
    public ChannelAnalysis(Program program, boolean conflictExists) {
        this.program = program;
        this.programTable = program.getSchedule();
        this.conflictExists = conflictExists;
    }

    /**
     * Checks for the presence of channel conflicts.
     * 
     * @return true if a conflict exists, otherwise false.
     */
    public Boolean isChannelConflict() {
        return conflictExists;
    }

    /**
     * Creates and returns a table mapping the program's channels based on the schedule.
     * 
     * @return A ProgramSchedule object that represents the channel analysis.
     */
    public ProgramSchedule createTable() {
        int numChannels = program.getNumChannels();  // Retrieve total number of channels from the program
        int numRows = programTable.getNumRows();     // Retrieve the number of time slots available

        String[][] entryArray = mapData();  // Map the data to create a detailed input array for channel analysis
        
        // Initialize a new ProgramSchedule object to store the channel analysis table
        ProgramSchedule channelAnalysisTable = new ProgramSchedule(numChannels, numRows);
        
        // Populate the channel analysis table with mapped data
        for (int i = 0; i < numChannels; i++) {
            for (int j = 0; j < numRows; j++) {
                channelAnalysisTable.set(i, j, entryArray[i][j]);  // Populate the channel analysis table
            }
        }
        return channelAnalysisTable;
    }

    /**
     * Generates a 2D array mapping of the program schedule to facilitate channel analysis.
     * 
     * @return A 2D String array containing the channel and program data mappings.
     */
    public String[][] mapData() {
        Integer numRows = program.getNumChannels();	// Get the total number of rows (channels) in the program schedule
        Integer numColumns = programTable.getNumRows();	// Get the total number of columns (time slots) in the program schedule

        String[][] entryArray = new String[numRows][numColumns];  // Initialize the array for mapping
        
        // Iterate over each row and column in the program schedule
        for (int i = 0; i < programTable.getNumRows(); i++) {
            for (int j = 0; j < programTable.getNumColumns(); j++) {
                String entry = programTable.get(i, j);	// Get the entry at the current row and column
                
                // Check if the entry is not null and contains "push" or "pull" commands
                if (entry != null && (entry.contains("push") || entry.contains("pull"))) {
                    processEntry(entry, entryArray, i, j);  // Process each entry to populate the mapping array
                }
            }
        }
        return entryArray;
    }

    /**
     * Processes an entry from the program table to extract and organize relevant data into the input array.
     * 
     * @param entry The program table entry to process.
     * @param entryArray The array to populate with processed data.
     * @param row The current row being processed in the program table.
     * @param column The current column being processed in the program table.
     */
    public void processEntry(String entry, String[][] entryArray, int row, int column) {
        String[] parts = entry.split(";");  // Split the entry by semicolons for multiple commands
        for (String part : parts) {
            String[] details = part.trim().split("#");
            if (details.length < 2) continue;
            
            // Determine channel label based on column using alphabet
            String letter = column < 26 ? String.valueOf((char) ('A' + column)) : " ";  // Determine the channel label
            String[] actionDetails = details[0].split("\\(");
            if (actionDetails.length < 3) continue;
            
            // Split part to extract flow and node data
            String[] flowDetails = actionDetails[2].split(":");
            String[] nodes = flowDetails[1].split("->");
            if (nodes.length < 2) continue;

            String node1 = nodes[0].trim();
            String node2 = nodes[1].split(",")[0].trim();
            String input = "[" + letter + "]::" + flowDetails[0] + ":(" + node1 + ":" + node2 + ")";

            entryArray[Integer.parseInt(details[1].split("\\)")[0])][row] = input;  // Populate the input array with formatted data
        }
    }

    /**
     * Returns the number of rows (channels) in the program schedule.
     * 
     * @return The number of channels in the program schedule.
     */
    public int getNumRows() {
        return program.getNumChannels();
    }

    /**
     * Retrieves and returns the channel analysis table.
     * 
     * @return A ProgramSchedule object with the channel analysis data.
     */
    public ProgramSchedule getChannelAnalysisTable() {
        return createTable();
    }
}

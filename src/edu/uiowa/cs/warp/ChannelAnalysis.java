package edu.uiowa.cs.warp;

import java.util.HashSet;
import java.util.HashMap;
import java.util.Map;

/**
 * Provides analysis functionalities for checking channel conflicts within a given program schedule.
 * This class facilitates the evaluation of program schedules to determine if any channel conflicts exist.
 * It supports analyzing program schedules obtained from both a WarpInterface instance and directly from a Program instance.
 * 
 * @author sgoddard
 * @version 1.7
 */
public class ChannelAnalysis {

    private Program program;
    private ProgramSchedule programTable;
    private boolean conflictReport;
    private Map<Integer, HashSet<String>> conflictDetails;

    /**
     * Creates a ChannelAnalysis instance using a WarpInterface.
     * Initializes the program and programTable attributes based on the WarpInterface input by calling the second constructor.
     * 
     * @param warp The WarpInterface instance from which the program and its schedule are derived.
     */
    public ChannelAnalysis(WarpInterface warp) {
        this(warp.toProgram());
    }

    /**
     * Creates a ChannelAnalysis instance using a Program.
     * Initializes the program and programTable attributes from the provided Program instance.
     * 
     * @param program The Program instance to get the schedule.
     */
    public ChannelAnalysis(Program program) {
        this.program = program;
        this.programTable = program.getSchedule();
        this.conflictReport = false;
        this.conflictDetails = new HashMap<>();
        analyzeConflicts();
    }

    /**
     * Analyzes the channel schedule to detect any conflicts.
     */
    private void analyzeConflicts() {
        int numRows = programTable.getNumRows();
        int numColumns = programTable.getNumColumns();

        for (int col = 0; col < numColumns; col++) {
            HashSet<String> channelsUsed = new HashSet<>();
            for (int row = 0; row < numRows; row++) {
                String channel = programTable.get(row, col);
                if (channel != null) {
                    if (!channelsUsed.add(channel)) {
                        conflictReport = true;
                        conflictDetails.computeIfAbsent(col, k -> new HashSet<>()).add(channel);
                    }
                }
            }
        }
    }

    /**
     * Gets detailed conflict reports or the existence of any conflicts.
     * 
     * @return a Map where the key is the column (time slot) and the value is a set of channels that have conflicts.
     */
    public Map<Integer, HashSet<String>> getConflictDetails() {
        return conflictDetails;
    }

    /**
     * Checks if there is any conflict in the channel schedule.
     * 
     * @return Returns true if there is a conflict; otherwise, false.
     */
    public boolean hasConflicts() {
        return conflictReport;
    }

    /**
     * Gets the channel analysis table for the program.
     * 
     * @return The ProgramSchedule instance for the channel analysis.
     */
    public ProgramSchedule getChannelAnalysisTable() {
        return this.programTable;
    }
}


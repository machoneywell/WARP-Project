package edu.uiowa.cs.warp;

import java.util.HashSet;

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
  
  /**
   * The schedule of the program, extracted from the {@link #program} for conflict analysis.
   */
  private ProgramSchedule programTable;
  
  /**
   * Indicates whether a conflict exists in the channel schedule.
   */
  private Boolean conflictExists;

  /**
   * Creates a ChannelAnalysis instance using a WarpInterface.
   * Initializes the program and programTable attributes based on the WarpInterface input by calling the second constructor.
   * 
   * @param warp The WarpInterface instance from which the program and its schedule are derived.
   */
  ChannelAnalysis(WarpInterface warp) {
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
      this.conflictExists = false;
      analyzeConflicts();
  }

  /**
   * Analyzes the channel schedule to detect any conflicts.
   */
  private void analyzeConflicts() {
      int numRows = programTable.getNumRows();
      int numColumns = programTable.getNumColumns();
      // Use a set to track channel usage at each time slot
      for (int col = 0; col < numColumns; col++) {
          HashSet<String> channelsUsed = new HashSet<>();
          for (int row = 0; row < numRows; row++) {
              String channel = programTable.get(row, col);
              if (channel != null) {
                  if (!channelsUsed.add(channel)) {
                      // If the channel could not be added, it means it was already present, hence a conflict
                      conflictExists = true;
                      return;
                  }
              }
          }
      }
  }

  /**
   * Checks if there is any conflict in the channel schedule.
   * 
   * @return Returns true if there is a conflict; otherwise, false.
   */
  public Boolean isChannelConflict() {
      return conflictExists;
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

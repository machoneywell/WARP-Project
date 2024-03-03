package edu.uiowa.cs.warp;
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
   * Initializes the program and programTable attributes based on the WarpInterface input.
   * 
   * @param warp The WarpInterface instance from which the program and its schedule are derived.
   */
  ChannelAnalysis(WarpInterface warp) {
    this.program = warp.toProgram();
    this.programTable = program.getSchedule();
    conflictExists = false;
  }

  /**
   * Creates a ChannelAnalysis instance using a Program.
   * Initializes the program and programTable attributes from the provided Program instance.
   * 
   * @param program The Program instance to get the schedule.
   */
  ChannelAnalysis(Program program) {
    this.program = program;
    this.programTable = program.getSchedule();
    conflictExists = false;
  }
  
  /**
   * The Program instance for which the channel analysis is to be performed.
   */
// TODO implement this operation
public ProgramSchedule getChannelAnalysisTable() {
   // TODO implement this operation
   throw new UnsupportedOperationException("not implemented");
}

  /**
   * Checks if there is any conflict in the channel schedule
   * 
   * @return Returns true if there is a conflict; otherwise, false
   */
  public Boolean isChannelConflict() {
    return conflictExists;
  }
}

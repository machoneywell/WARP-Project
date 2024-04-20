/**
 * 
 */
package edu.uiowa.cs.warp;

import java.io.File;
import java.util.HashSet;
import java.util.Map;

/**
 * implements the visualization aspects of the WARP system
 * 
 * @author sgoddard
 * @version 1.5
 */
public class VisualizationImplementation implements Visualization {

  private Description visualization;
  private Description fileContent;
  private GuiVisualization window;
  private String fileName;
  private String inputFileName;
  private String fileNameTemplate;
  private FileManager fm = null;
  private WarpInterface warp = null;
  private WorkLoad workLoad = null;
  private VisualizationObject visualizationObject;

  /**
   * creates a VisualizationImplementation instance for visualizations based on user
   * choice. outputs to directory
   *
   * @param warp The WARP interface to visualize
   * @param outputDirectory The directory to output files 
   * @param choice The specific system choice
   */
  public VisualizationImplementation(WarpInterface warp, String outputDirectory,
      SystemChoices choice) {
    this.fm = new FileManager();
    this.warp = warp;
    inputFileName = warp.toWorkload().getInputFileName();
    this.fileNameTemplate = createFileNameTemplate(outputDirectory);
    visualizationObject = null;
    createVisualization(choice);
  }
  
  /**
   * creates a VisualizationImplementation instance for visualizations based on user
   * choice. outputs to directory
   *
   * @param workLoad The workload to visualize
   * @param outputDirectory The directory to output files 
   * @param choice The specific system choice
   */
  public VisualizationImplementation(WorkLoad workLoad, String outputDirectory,
      WorkLoadChoices choice) {
    this.fm = new FileManager();
    this.workLoad = workLoad;
    inputFileName = workLoad.getInputFileName();
    this.fileNameTemplate = createFileNameTemplate(outputDirectory);
    visualizationObject = null;
    createVisualization(choice);
  }

  //displays the visualization
  @Override
  public void toDisplay() {
    // System.out.println(displayContent.toString());
    window = visualizationObject.displayVisualization();
    if (window != null) {
      window.setVisible();
    }
  }

  //saves the visualization to a file
  @Override
  public void toFile() {
    fm.writeFile(fileName, fileContent.toString());
  }

  /**
   * returns a string version of the visualization
   *
   * @return A string version of the visualization
   */
  @Override
  public String toString() {
    return visualization.toString();
  }

  /**
   * Creates a visualization based on the choice
   *
   * @param choice the SystemChoice of visualization to create.
   */
  private void createVisualization(SystemChoices choice) {
    switch (choice) { // select the requested visualization
      case SOURCE:
        createVisualization(new ProgramVisualization(warp));
        break;

      case RELIABILITIES:
        // TODO Implement Reliability Analysis Visualization
        createVisualization(new ReliabilityVisualization(warp));
        break;

      case SIMULATOR_INPUT:
        // TODO Implement Simulator Input Visualization
        createVisualization(new NotImplentedVisualization("SimInputNotImplemented"));
        break;

      case LATENCY:
        // TODO Implement Latency Analysis Visualization
        createVisualization(new LatencyVisualization(warp));
        break;

      case CHANNEL:
    	    ChannelVisualization channelViz = new ChannelVisualization(fm, warp);
    	    channelViz.createVisualization();
    	    break;
        
      case CONFLICT_REPORT:
    	    ChannelAnalysis channelAnalysis = new ChannelAnalysis(warp);
    	    if (channelAnalysis.hasConflicts()) {
    	        Map<Integer, HashSet<String>> details = channelAnalysis.getConflictDetails();
    	        Description conflictDescription = new Description();
    	        conflictDescription.add("Conflict Details:");
    	        details.forEach((timeSlot, channels) -> {
    	            conflictDescription.add("Time Slot " + timeSlot + ": Conflicts in channels " + channels);
    	        });
    	        ReportVisualization conflictReport = new ReportVisualization(fm, warp, conflictDescription, "Channel Conflict");
    	        conflictReport.createVisualizationData();
    	    } else {
    	        Description noConflictDescription = new Description();
    	        noConflictDescription.add("No conflicts detected in the channel schedule.");
    	        ReportVisualization noConflictReport = new ReportVisualization(fm, warp, noConflictDescription, "Channel Conflict");
    	        noConflictReport.createVisualizationData();
    	    }
    	    break;
    	  

      case LATENCY_REPORT:
        createVisualization(new ReportVisualization(fm, warp,
            new LatencyAnalysis(warp).latencyReport(), "Latency"));
        break;

      case DEADLINE_REPORT:
        createVisualization(
            new ReportVisualization(fm, warp, warp.toProgram().deadlineMisses(), "DeadlineMisses"));
        break;

      default:
        createVisualization(new NotImplentedVisualization("UnexpectedChoice"));
        break;
    }
  }

  /**
   * Creates a visualization based on the choice
   *
   * @param choice the WorkLoadChoice of visualization to create.
   */
  private void createVisualization(WorkLoadChoices choice) {
    switch (choice) { // select the requested visualization
      case COMUNICATION_GRAPH:
        // createWarpVisualization();
        createVisualization(new CommunicationGraph(fm, workLoad));
        break;

      case GRAPHVIZ:
        createVisualization(new GraphViz(fm, workLoad.toString()));
        break;

      case INPUT_GRAPH:
        createVisualization(workLoad);
        break;

      default:
        createVisualization(new NotImplentedVisualization("UnexpectedChoice"));
        break;
    }
  }

  /**
   * Creates the visualization and file content and file name
   *
   * @param obj The object for which visualization to create
   */
  private <T extends VisualizationObject> void createVisualization(T obj) {
    visualization = obj.visualization();
    fileContent = obj.fileVisualization();
    /* display is file content printed to console */
    fileName = obj.createFile(fileNameTemplate); // in output directory
    visualizationObject = obj;
  }

  /**
   * creates a template for file names. and directory
   *
   * @param outputDirectory The directory to output files
   * @return The template string for file names
   */
  private String createFileNameTemplate(String outputDirectory) {
    String fileNameTemplate;
    var workingDirectory = fm.getBaseDirectory();
    var newDirectory = fm.createDirectory(workingDirectory, outputDirectory);
    // Now create the fileNameTemplate using full output path and input filename
    if (inputFileName.contains("/")) {
      var index = inputFileName.lastIndexOf("/") + 1;
      fileNameTemplate = newDirectory + File.separator + inputFileName.substring(index);
    } else {
      fileNameTemplate = newDirectory + File.separator + inputFileName;
    }
    return fileNameTemplate;
  }

}

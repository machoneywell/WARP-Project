/**
 * 
 */
package edu.uiowa.cs.warp;

import java.io.File;

/**
 * This class implements the Visualization interface, creating visualizations 
 * based on provided data.
 * 
 * @author sgoddard
 * @version 1.5
 */
public class VisualizationImplementation implements Visualization {

  // Description of the visualization
  private Description visualization;
  // Description of the file content
  private Description fileContent;
  // GUI visualization window
  private GuiVisualization window;
  // Name of the file
  private String fileName;
  // Name of the input file
  private String inputFileName;
  // Template for file names
  private String fileNameTemplate;
  // FileManager object for handling file operations
  private FileManager fm = null;
  // WarpInterface object for interacting with warp
  private WarpInterface warp = null;
  // WorkLoad object for interacting with workLoad.
  private WorkLoad workLoad = null;
  // Visualization object for interacting with visualization data.
  private VisualizationObject visualizationObject;

  
  /**
   * Initializes a new VisualizationImplementation object.
   * 
   * @param warp The WARP system to be visualized.
   * @param outputDirectory The directory where visualizations will be saved.
   * @param choice The type of visualization to be used.
   */
  public VisualizationImplementation(WarpInterface warp, String outputDirectory,
      SystemChoices choice) {
	// Initialize a FileManager to handle file opereations
    this.fm = new FileManager();
    // Store the provided WARP system for reference.
    this.warp = warp;
    // Extract the input file name from the WARP system's workLoad.
    inputFileName = warp.toWorkload().getInputFileName();
    // Create a template for creating visualization file names.
    this.fileNameTemplate = createFileNameTemplate(outputDirectory);
    visualizationObject = null;
    // Initiate the visualization creation process based on the specified choice.
    createVisualization(choice);
  }
  
  /**
   * Initializes a new VisualizationImplementation object which will visualize a workLoad 
   * based on a specified choice.
   * 
   * @param workLoad The workLoad to be visualized.
   * @param outputDirectory The directory where visualizations will be saved.
   * @param choice The type of visualization to be used.
   */
  public VisualizationImplementation(WorkLoad workLoad, String outputDirectory,
      WorkLoadChoices choice) {
	// Initialize a FileManager to handle file opereations.
    this.fm = new FileManager();
    // Store the workLoad for reference.
    this.workLoad = workLoad;
    // Extract the input file name from the workLoad.
    inputFileName = workLoad.getInputFileName();
    // Create a template for creating visualization file names.
    this.fileNameTemplate = createFileNameTemplate(outputDirectory);
    visualizationObject = null;
    // Initiate the visualization creation process based on the specified choice.
    createVisualization(choice);
  }
  
  /**
   * Displays the generated visualization.
   */
  @Override
  public void toDisplay() {
    // System.out.println(displayContent.toString());
	
	// Assign visualization display to the visualization object window.
    window = visualizationObject.displayVisualization();
    
    // If a window object is returned (indicating a visual display), make it visible.
    if (window != null) {
      window.setVisible();
    }
  }
  
  /**
   * Saves the content to a file.
   */
  @Override
  public void toFile() {
	// Convert the content to a String and write it to the file.
    fm.writeFile(fileName, fileContent.toString());
  }
  
  /**
   * Returns a String representation of the visualization object.
   * 
   * @return A String representation of the visualization object.
   */
  @Override
  public String toString() {
    return visualization.toString();
  }
  
  /**
   * Creates a visualization based on the given system choice.
   * 
   * @param choice The type of visualization to be used. 
   */
  private void createVisualization(SystemChoices choice) {
    switch (choice) { // select the requested visualization
      case SOURCE:
    	// Creates ProgramVisualization if source is selected.
        createVisualization(new ProgramVisualization(warp));
        break;

      case RELIABILITIES:
        // TODO Implement Reliability Analysis Visualization
    	// Creates a visualization for reliability analysis.
        createVisualization(new ReliabilityVisualization(warp));
        break;

      case SIMULATOR_INPUT:
        // TODO Implement Simulator Input Visualization
    	// Creates a visualization for simulator input.
        createVisualization(new NotImplentedVisualization("SimInputNotImplemented"));
        break;

      case LATENCY:
        // TODO Implement Latency Analysis Visualization
    	// Creates a visualization latency analysis.
        createVisualization(new LatencyVisualization(warp));
        break;

      case CHANNEL:
        // TODO Implement Channel Analysis Visualization
    	// Creates a visualization for Channel analysis.
        createVisualization(new ChannelVisualization(warp));
        break;

      case LATENCY_REPORT:
    	// Creates a report visualization for latency analysis.
        createVisualization(new ReportVisualization(fm, warp,
            new LatencyAnalysis(warp).latencyReport(), "Latency"));
        break;

      case DEADLINE_REPORT:
    	// Creates a report visualization for deadline misses.
        createVisualization(
            new ReportVisualization(fm, warp, warp.toProgram().deadlineMisses(), "DeadlineMisses"));
        break;

      default:
    	// Creates a default visualization if none of the previous choices were selected.
        createVisualization(new NotImplentedVisualization("UnexpectedChoice"));
        break;
    }
  }
  
  /**
   * Creates visualization based on the specified choice.
   * 
   * @param choice The type of visualization to be used. 
   */
  private void createVisualization(WorkLoadChoices choice) {
    switch (choice) { // select the requested visualization
      case COMUNICATION_GRAPH:
        // createWarpVisualization();
    	// Creates communication graph if selected.
        createVisualization(new CommunicationGraph(fm, workLoad));
        break;

      case GRAPHVIZ:
    	// Creates GraphViz if selected.
        createVisualization(new GraphViz(fm, workLoad.toString()));
        break;

      case INPUT_GRAPH:
    	// Uses the workLoad as the visualization if input graph is selected.
        createVisualization(workLoad);
        break;

      default:
    	// Creates a default visualization if none of the previous choices were selected.
        createVisualization(new NotImplentedVisualization("UnexpectedChoice"));
        break;
    }
  }
  
  /**
   * Initializes the visualization based on the provided VisualizationObject.
   * 
   * @param obj The VisualizationObject instance to create the visualization from.
   */
  private <T extends VisualizationObject> void createVisualization(T obj) {
    visualization = obj.visualization();
    fileContent = obj.fileVisualization();
    /* display is file content printed to console */
    fileName = obj.createFile(fileNameTemplate); // in output directory
    visualizationObject = obj;
  }

  /**
   * Creates a template for constructing visualization file names.
   * 
   * @param outputDirectory The directory where visualizations will be saved.
   * @return A String representing the path and file name for visualizations.
   */
  private String createFileNameTemplate(String outputDirectory) {
    String fileNameTemplate;
    // Get the base working directory from the FileManager.
    var workingDirectory = fm.getBaseDirectory();
    // Create a new directory within the working directory if it doesn't exist.
    var newDirectory = fm.createDirectory(workingDirectory, outputDirectory);
    // Now create the fileNameTemplate using full output path and input filename
    if (inputFileName.contains("/")) {
      // Extract the base file name if the input file path includes separators.
      var index = inputFileName.lastIndexOf("/") + 1;
      fileNameTemplate = newDirectory + File.separator + inputFileName.substring(index);
    } else {
      // Append the input file name if there are no path separators.
      fileNameTemplate = newDirectory + File.separator + inputFileName;
    }
    return fileNameTemplate;
  }

}

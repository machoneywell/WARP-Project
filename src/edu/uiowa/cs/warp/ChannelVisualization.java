package edu.uiowa.cs.warp;

import java.util.ArrayList;
import java.util.List;

/**
 * ChannelVisualization creates the visualizations for the channel analysis of
 * the WARP program.
 * <p>
 *
 * CS2820 Spring 2024 Project: Implement this class to create the file
 * visualization that is requested in Warp.
 *
 * @author sgoddard
 * @version 1.7
 *
 */
public class ChannelVisualization extends VisualizationObject {

    private static final String SOURCE_SUFFIX = ".ch";
    private static final String OBJECT_NAME = "Channel Analysis";
    private WarpInterface warp;
    private ChannelAnalysis ca;

    /**
     * Constructor initializes the ChannelVisualization with a specific WarpInterface.
     * It retrieves channel analysis data from the interface and prepares it for visualization.
     *
     * @param warp the WarpInterface instance providing the necessary data.
     */
    ChannelVisualization(WarpInterface warp) {
        super(new FileManager(), warp, SOURCE_SUFFIX);
        this.warp = warp;
        this.ca = warp.toChannelAnalysis();
        ca.createTable();
    }

    /**
     * Generates the visualization data matrix from channel analysis results.
     * This matrix includes row headers indicating channel numbers and data entries showing channel usage or conflicts.
     *
     * @return 2-dimensional array representing rows and columns of channel analysis data.
     */
    @Override
    protected String[][] createVisualizationData() {
        ProgramSchedule schedule = ca.getChannelAnalysisTable();
        int rowCount = schedule.getNumRows();  // Corresponds to channels
        int columnCount = schedule.getNumColumns();  // Corresponds to timeslots

        String[][] dataMatrix = new String[rowCount][columnCount + 1]; // +1 for channel row label
        for (int channel = 0; channel < rowCount; channel++) {
            dataMatrix[channel][0] = String.valueOf(channel); // Label row with channel number
            for (int timeslot = 0; timeslot < columnCount; timeslot++) {
                String entry = schedule.get(channel, timeslot);
                dataMatrix[channel][timeslot + 1] = (entry != null) ? entry : " - "; // Populate or denote empty
            }
        }
        return dataMatrix;
    }

    /**
     * Constructs the header information for the visualization output.
     * Includes metadata such as the scheduler name, fault counts, and network characteristics.
     *
     * @return A Description object containing formatted header information.
     */
    @Override
    protected Description createHeader() {
        Description headerInfo = new Description();
        headerInfo.add(createName());
        headerInfo.add("Scheduler Name: " + warp.getSchedulerName());
        headerInfo.add("numFaults: " + warp.getNumFaults());
        headerInfo.add("M: " + warp.getMinPacketReceptionRate());
        headerInfo.add("E2E: " + warp.getE2e());
        headerInfo.add("nChannels: " + warp.getNumChannels());
        return headerInfo;
    }

    /**
     * Creates a name for the visualization based on the warp instance's name.
     *
     * @return Name string.
     */
    private String createName() {
        return "Channel Analysis Graph for " + warp.getName();
    }

    /**
     * Creates column headers for the visualization data table.
     * Headers represent the time slots across which channel activities are analyzed.
     *
     * @return An array of strings representing column headers.
     */
    @Override
    protected String[] createColumnHeader() {
        int slotCount = ca.getChannelAnalysisTable().getNumColumns();
        List<String> headers = new ArrayList<>();
        headers.add("Channel/Time Slot"); // Initial header for channel/time slot column
        for (int slot = 0; slot < slotCount; slot++) {
            headers.add("TimeSlot " + slot); // Dynamically add time slot headers
        }
        return headers.toArray(new String[0]);
    }

    /**
     * Constructs footer information for the visualization, indicating the presence of channel conflicts.
     *
     * @return A Description object containing footer details.
     */
    @Override
    protected Description createFooter() {
        Description footerDetails = new Description();
        footerDetails.add(ca.isChannelConflict() ? "Channel conflict detected" : "No channel conflicts detected");
        return footerDetails;
    }

    /**
     * Displays the constructed visualization using GUI components.
     * This function combines title, headers, data, and footer into a visual format.
     *
     * @return A GuiVisualization object that can be rendered on a GUI.
     */
    @Override
    public GuiVisualization displayVisualization() {
        return new GuiVisualization(createName(), createColumnHeader(), createVisualizationData());
    }
}

package edu.uiowa.cs.warp;

/**
 * ChannelVisualization creates the visualizations for the channel analysis of the WARP program.
 * <p>
 * 
 * CS2820 Spring 2024 Project: Implement this class to create the file visualization that is requested
 * in Warp.
 * 
 * @author sgoddard
 * @version 1.7
 *
 */
public class ChannelVisualization extends VisualizationObject {

    private static final String SOURCE_SUFFIX = ".ch";
    private WarpInterface warp;
    private ChannelAnalysis ca;

    /**
     * Constructor initializes visualization with channel analysis data.
     * @param fm FileManager to handle file operations.
     * @param warp WarpInterface that provides data and analysis.
     */
    public ChannelVisualization(FileManager fm, WarpInterface warp) {
        super(fm, warp, SOURCE_SUFFIX);
        this.warp = warp;
        this.ca = new ChannelAnalysis(warp);
        this.visualizationData = createVisualizationData();
    }

    /**
     * Generates the full content for the visualization and writes it to a file.
     * The visualization includes header information, column headers, data rows, and a conflict status.
     */
    public void generateVisualization() {
        String baseFileName = "Channel-Visualization";
        String fileName = createFile(baseFileName);  // Use createFile from VisualizationObject
        String fullFilePath = getFileManager().getBaseDirectory() + "/" + fileName;

        Description fileContent = new Description();
        
        // Add header information
        fileContent.addAll(createHeader());

        // Add column headers
        String[] headers = createColumnHeader();
        fileContent.add(String.join("\t", headers));

        // Add data rows
        String[][] data = createVisualizationData();
        for (String[] row : data) {
            fileContent.add(String.join("\t", row));
        }

        // Add footer
        fileContent.addAll(createFooter());

        // Write the compiled content to a file
        getFileManager().writeFile(fullFilePath, fileContent.toString());
    }

    /**
     * Creates the header for the visualization file.
     * @return Description containing the header details.
     */
    @Override
    protected Description createHeader() {
        Description header = new Description();
        header.add("Channel Analysis for graph: " + warp.getName());
        header.add("Scheduler Name: " + warp.getSchedulerName());
        header.add("numFaults: " + warp.getNumFaults().toString());
        return header;
    }

    /**
     * Creates column headers for the visualization.
     * @return Array of Strings representing the column headers.
     */
    @Override
    protected String[] createColumnHeader() {
        int numSlots = ca.getChannelAnalysisTable().getNumColumns();
        String[] headers = new String[numSlots + 1]; // +1 for the "Channel/Time Slot" column
        headers[0] = "Channel/Time Slot";
        for (int i = 0; i < numSlots; i++) {
            headers[i + 1] = Integer.toString(i);
        }
        return headers;
    }

    /**
     * Generates visualization data for each channel and time slot.
     * @return 2D array of Strings containing the channel allocation data.
     */
    @Override
    protected String[][] createVisualizationData() {
        int numChannels = ca.getChannelAnalysisTable().getNumRows();
        int numSlots = ca.getChannelAnalysisTable().getNumColumns();
        String[][] data = new String[numChannels][numSlots + 1]; // +1 for the Channel column

        for (int channel = 0; channel < numChannels; channel++) {
            data[channel][0] = "Channel " + channel;
            for (int slot = 0; slot < numSlots; slot++) {
                String channelData = ca.getChannelAnalysisTable().get(channel, slot);
                data[channel][slot + 1] = (channelData == null ? "-" : channelData);
            }
        }
        return data;
    }

    /**
     * Creates a footer for the visualization indicating if there are any channel conflicts.
     * @return Description containing the footer details.
     */
    @Override
    protected Description createFooter() {
        Description footer = new Description();
        footer.add("Conflict Status: " + (ca.isChannelConflict() ? "Conflicts exist" : "No conflicts"));
        return footer;
    }
}

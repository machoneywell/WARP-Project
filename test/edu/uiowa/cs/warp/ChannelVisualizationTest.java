package edu.uiowa.cs.warp;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

class ChannelVisualizationTest {
    private ChannelVisualization visualization;
    private FileManager fileManager;
    private WarpInterface warp;

    /**
     * Setup for each test case.
     * Initializes dependencies and the object under test.
     */
    @BeforeEach
    void setUp() {
        fileManager = new FileManager(); // Stub or actual FileManager
        warp = new WarpInterface();  // A stubbed version of WarpInterface
        visualization = new ChannelVisualization(fileManager, warp);
    }

    /**
     * Test to ensure the header is created correctly and contains expected content
     */
    @Test
    void testCreateHeader() {
        List<String> header = visualization.createHeader();
        assertFalse(header.isEmpty(), "Header should not be empty");
        assertTrue(header.get(0).contains("Channel Analysis for graph: Test Graph Name"), "Header should contain graph name description");
    }

    /**
     * Tests header generation with varying input scenarios, such as different names and fault counts
     */
    @Test
    void testCreateHeaderWithDifferentInputs() {
        warp.setNumFaults(0);
        List<String> header = visualization.createHeader();
        assertTrue(header.contains("numFaults: 0"), "Header should correctly reflect zero faults");

        warp.setName("Alternate Graph");
        header = visualization.createHeader();
        assertTrue(header.contains("Channel Analysis for graph: Alternate Graph"), "Header should contain updated graph name");
    }

    /**
     * Test to verify that the column headers are generated correctly and include all expected columns.
     */
    @Test
    void testCreateColumnHeader() {
        String[] columnHeader = visualization.createColumnHeader();
        assertNotNull(columnHeader, "Column headers should not be null");
        assertTrue(columnHeader.length > 1, "Should have more than one column header");
        assertEquals("Channel/Time Slot", columnHeader[0], "First column should be 'Channel/Time Slot'");
    }

    /**
     * Tests column header generation when no columns are specified.
     */
    @Test
    void testCreateColumnHeaderWithNoColumns() {
        visualization.getChannelAnalysis().getChannelAnalysisTable().setNumColumns(0);
        String[] headers = visualization.createColumnHeader();
        assertEquals(1, headers.length, "Should only contain 'Channel/Time Slot' with no additional columns");
    }

    /**
     * Tests column header generation with a very high number of columns.
     */
    @Test
    void testCreateColumnHeaderWithManyColumns() {
        visualization.getChannelAnalysis().getChannelAnalysisTable().setNumColumns(100);
        String[] headers = visualization.createColumnHeader();
        assertEquals(101, headers.length, "Should include 100 columns plus 'Channel/Time Slot'");
    }

    /**
     * Test to ensure the visualization data array is constructed correctly.
     */
    @Test
    void testCreateVisualizationData() {
        String[][] data = visualization.createVisualizationData();
        assertNotNull(data, "Visualization data should not be null");
        assertTrue(data.length > 0, "Should have data rows");
        assertTrue(data[0].length > 1, "Each row should have more than one data point");
    }

    /**
     * Tests data generation when no channels are present.
     */
    @Test
    void testCreateVisualizationDataWithNoChannels() {
        visualization.getChannelAnalysis().getChannelAnalysisTable().setNumRows(0);
        String[][] data = visualization.createVisualizationData();
        assertEquals(0, data.length, "Should have no data rows");
    }

    /**
     * Tests data generation with special characters included in the data.
     */
    @Test
    void testCreateVisualizationDataWithSpecialCharacters() {
        visualization.getChannelAnalysis().getChannelAnalysisTable().set(0, 0, "Data&%$#@!");
        String[][] data = visualization.createVisualizationData();
        assertEquals("Data&%$#@!", data[0][1], "Data should contain special characters");
    }

    /**
     * Tests the display visualization functionality, ensuring it operates without throwing exceptions.
     */
    @Test
    void testDisplayVisualizationEffects() {
        assertDoesNotThrow(() -> visualization.displayVisualization(), "Display visualization should not throw exceptions");
        // Additional checks for output or side effects could be added here depending on what displayVisualization() does
    }
}

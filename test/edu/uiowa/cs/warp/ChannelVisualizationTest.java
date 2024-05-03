package edu.uiowa.cs.warp;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

class ChannelVisualizationTest {
    private ChannelVisualization visualization;
    private FileManager fileManager;

    @BeforeEach
    void setUp() {
        // Set up a new ChannelVisualization instance and FileManager before each test
        fileManager = new FileManager();
        visualization = new ChannelVisualization(fileManager, null); // Pass null for WarpInterface
    }

    @Test
    void testCreateHeader() {
        // Test to ensure the header is created correctly and contains expected content
        List<String> header = visualization.createHeader();
        assertFalse(header.isEmpty());
        assertTrue(header.get(0).contains("Channel Analysis for graph: Test Graph Name"));
    }

    @Test
    void testCreateHeaderWithDifferentInputs() {
        // Tests header generation with varying input scenarios, such as different names and fault counts
        visualization = new ChannelVisualization(fileManager, null); // Pass null for WarpInterface
        List<String> header = visualization.createHeader();
        assertTrue(header.contains("numFaults: 0"));

        visualization = new ChannelVisualization(fileManager, null); // Pass null for WarpInterface
        visualization.getChannelAnalysis().setName("Alternate Graph");
        header = visualization.createHeader();
        assertTrue(header.contains("Channel Analysis for graph: Alternate Graph"));
    }

    @Test
    void testCreateColumnHeader() {
        // Test to verify that the column headers are generated correctly and include all expected columns
        String[] columnHeader = visualization.createColumnHeader();
        assertNotNull(columnHeader);
        assertTrue(columnHeader.length > 1);
        assertEquals("Channel/Time Slot", columnHeader[0]);
    }

    @Test
    void testCreateColumnHeaderWithNoColumns() {
        // Tests column header generation with 0 columns
        visualization.getChannelAnalysis().getChannelAnalysisTable().setNumColumns(0);
        String[] headers = visualization.createColumnHeader();
        assertEquals(1, headers.length);
    }

    @Test
    void testCreateColumnHeaderWithManyColumns() {
        // Tests column header generation with a very high number of columns
        visualization.getChannelAnalysis().getChannelAnalysisTable().setNumColumns(8);
        String[] headers = visualization.createColumnHeader();
        assertEquals(9, headers.length);
    }

    @Test
    void testCreateVisualizationData() {
        // Test to ensure the visualization data is constructed correctly
        String[][] data = visualization.createVisualizationData();
        assertNotNull(data);
        assertTrue(data.length > 0);
        assertTrue(data[0].length > 1);
    }

    @Test
    void testCreateVisualizationDataWithNoChannels() {
        // Tests data generation with 0 channels
        visualization.getChannelAnalysis().getChannelAnalysisTable().setNumRows(0);
        String[][] data = visualization.createVisualizationData();
        assertEquals(0, data.length);
    }

    @Test
    void testDisplayVisualizationEffects() {
        // Tests the display visualization functionality, ensuring it operates without throwing exceptions
        assertDoesNotThrow(() -> visualization.displayVisualization());
    }
}

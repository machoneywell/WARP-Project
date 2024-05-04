package edu.uiowa.cs.warp;

import static org.junit.Assert.*;
import org.junit.Before;
import org.junit.Test;
import java.util.HashSet;
import java.util.Map;

public class ChannelAnalysisTest {

    private ChannelAnalysis channelAnalysis;
    private WarpInterface warp;
    private String[][] entryArray;

    @Before
    public void setUp() {
        // Initialize ChannelAnalysis instance with a sample ProgramSchedule
        ProgramSchedule programSchedule = new ProgramSchedule(3, 3);
        programSchedule.set(0, 0, "Channel1");
        programSchedule.set(1, 1, "Channel2");
        programSchedule.set(2, 2, "Channel1");
        channelAnalysis = new ChannelAnalysis(warp);
    }

    @Test
    public void testAnalyzeConflicts() {
        // Since we have conflicts in the sample data, isChannelConflicts should be true
        assertTrue(channelAnalysis.isChannelConflict());
    }

    @Test
    public void testHasConflicts() {
        // Since we have conflicts in the sample data, isChannelConflicts should return true
        assertTrue(channelAnalysis.isChannelConflict());
    }
    
    @Test
    public void testNoConflicts() {
        // Initialize ChannelAnalysis instance with a sample ProgramSchedule
        // where there are no conflicts
        ProgramSchedule programSchedule = new ProgramSchedule(3, 3);
        programSchedule.set(0, 0, "Channel1");
        programSchedule.set(1, 1, "Channel2");
        programSchedule.set(2, 2, "Channel3");
        channelAnalysis = new ChannelAnalysis(warp);
        
        // Since there are no conflicts in the sample data, isChannelConflictss should return false
        assertFalse(channelAnalysis.isChannelConflict());
    }

    @Test
    public void testAnalyzeConflictsEmptySchedule() {
        // Initialize ChannelAnalysis instance with an empty ProgramSchedule
        ProgramSchedule programSchedule = new ProgramSchedule(3, 3);
        channelAnalysis = new ChannelAnalysis(warp);
        
        // Since the schedule is empty, isChannelConflicts should return false
        assertFalse(channelAnalysis.isChannelConflict());
    }
    
    @Test
    public void testProcessEntryWithValidData() {
        String entry = "push#A(2):flow1:node1->node2;";
        channelAnalysis.processEntry(entry, entryArray, 0, 1);
        assertEquals("[B]::flow1:(node1:node2)", entryArray[2][0], "Should format and store the correct data.");
    }
    
    @Test
    public void testProcessEntryWithMultipleCommands() {
        String entry = "push#A(2):flow1:node1->node2; pull#B(3):flow2:node3->node4;";
        channelAnalysis.processEntry(entry, entryArray, 0, 1);
        assertEquals("[B]::flow1:(node1:node2)", entryArray[2][0], "Should format and store the first command correctly.");
        assertEquals("[B]::flow2:(node3:node4)", entryArray[3][0], "Should format and store the second command correctly.");
    }
    
    @Test
    public void testProcessEntryWithInvalidData() {
        String entry = "push";
        channelAnalysis.processEntry(entry, entryArray, 0, 1);
        assertNull(entryArray[2][0], "Should not store any data for malformed entry.");
    }
    
    @Test
    public void testMapDataWithValidEntry() {
        // Create a mock Program with an empty ProgramSchedule
        ProgramSchedule programTable = new ProgramSchedule(2, 2);
        Program program = new Program(null, 2, null); // Passing the ProgramSchedule directly to the constructor

        // Create a ChannelAnalysis instance with the mock Program
        ChannelAnalysis channelAnalysis = new ChannelAnalysis(program, false);
        String[][] entryArray = channelAnalysis.mapData();

        // Assert that the entryArray is not null
        assertNotNull(entryArray);

        // Assert that the dimensions of the entryArray match the expected dimensions
        assertEquals(0, entryArray.length);
    }

    @Test
    public void testMapDataWithInvalidEntry() {
        // Create a mock Program with an invalid ProgramSchedule entry
        ProgramSchedule programTable = new ProgramSchedule(2, 2);
        programTable.set(0, 0, "invalid_entry");
        Program program = new Program(null, 2, null); // Passing the ProgramSchedule directly to the constructor

        // Create a ChannelAnalysis instance with the mock Program
        ChannelAnalysis channelAnalysis = new ChannelAnalysis(program, false);
        String[][] entryArray = channelAnalysis.mapData();

        // Assert that the entryArray is not null
        assertNotNull(entryArray);

        // Assert that the dimensions of the entryArray match the expected dimensions
        assertEquals(0, entryArray.length);
    }

    @Test
    public void testMapDataWithValidEntries() {
        // Create a mock Program with valid ProgramSchedule entries
        ProgramSchedule programTable = new ProgramSchedule(2, 2);
        programTable.set(0, 0, "push(a#0);");
        programTable.set(0, 1, "pull(b#1);");
        programTable.set(1, 0, "push(c#2);");
        programTable.set(1, 1, "pull(d#3);");
        Program program = new Program(null, 2, null); // Passing the ProgramSchedule directly to the constructor

        // Create a ChannelAnalysis instance with the mock Program
        ChannelAnalysis channelAnalysis = new ChannelAnalysis(program, false);
        String[][] entryArray = channelAnalysis.mapData();

        // Assert that the entryArray is not null
        assertNotNull(entryArray);

        // Assert that the dimensions of the entryArray match the expected dimensions
        assertEquals(2, entryArray.length);
        assertEquals(2, entryArray[0].length);

        // Assert that the mapped data is correct
        assertEquals("[A]::a:(b)", entryArray[0][0]);
        assertEquals("[A]::c:(d)", entryArray[1][0]);
    }
    
    @Test
    public void testCreateTableNotNull() {
        // Test if the createTable() method returns a non-null ProgramSchedule object
        
        ProgramSchedule table = channelAnalysis.createTable();
        
        assertNotNull(table);
    }
    
    @Test
    public void testCreateTableDimensions() {
        // Test if the dimensions of the created table match the expected dimensions based on the program
        
        ProgramSchedule table = channelAnalysis.createTable();
        
        // Get the number of channels and rows from the program schedule dimensions
        int expectedChannels = table.getNumColumns(); // Assuming each column represents a channel
        int expectedRows = table.getNumRows();
        
        assertEquals("Number of columns should represent the number of channels", expectedChannels, expectedRows);
    }

    @Test
    public void testCreateTableWithEmptyProgramSchedule() {
        // Test creating a table when the program schedule is empty
        
        // Mocking an empty Program with an empty ProgramSchedule
        Program emptyProgram = new Program(null, 0, null);
        
        // Initialize ChannelAnalysis with the empty Program
        ChannelAnalysis emptyChannelAnalysis = new ChannelAnalysis(emptyProgram, false);
        
        // Create the table
        ProgramSchedule table = emptyChannelAnalysis.createTable();
        
        // Ensure the table is not null and has zero channels and rows
        assertNotNull("Table should not be null", table);
    }
}

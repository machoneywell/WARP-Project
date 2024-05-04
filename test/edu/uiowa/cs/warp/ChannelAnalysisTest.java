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
        // Since we have conflicts in the sample data, conflictReport should be true
        assertTrue(channelAnalysis.hasConflicts());
    }

    @Test
    public void testGetConflictDetails() {
        // We expect conflicts in columns 0 and 2 with channels "Channel1"
        Map<Integer, HashSet<String>> conflictDetails = channelAnalysis.getConflictDetails();
        assertTrue(conflictDetails.containsKey(0));
        assertTrue(conflictDetails.get(0).contains("Channel1"));
        assertTrue(conflictDetails.containsKey(2));
        assertTrue(conflictDetails.get(2).contains("Channel1"));
    }

    @Test
    public void testHasConflicts() {
        // Since we have conflicts in the sample data, hasConflicts should return true
        assertTrue(channelAnalysis.hasConflicts());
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
        
        // Since there are no conflicts in the sample data, hasConflicts should return false
        assertFalse(channelAnalysis.hasConflicts());
    }

    @Test
    public void testGetConflictDetailsEmpty() {
        // Initialize ChannelAnalysis instance with a sample ProgramSchedule
        // where there are no conflicts
        ProgramSchedule programSchedule = new ProgramSchedule(3, 3);
        programSchedule.set(0, 0, "Channel1");
        programSchedule.set(1, 1, "Channel2");
        programSchedule.set(2, 2, "Channel3");
        channelAnalysis = new ChannelAnalysis(warp);
        
        // Since there are no conflicts in the sample data, getConflictDetails should return an empty map
        Map<Integer, HashSet<String>> conflictDetails = channelAnalysis.getConflictDetails();
        assertTrue(conflictDetails.isEmpty());
    }

    @Test
    public void testAnalyzeConflictsEmptySchedule() {
        // Initialize ChannelAnalysis instance with an empty ProgramSchedule
        ProgramSchedule programSchedule = new ProgramSchedule(3, 3);
        channelAnalysis = new ChannelAnalysis(warp);
        
        // Since the schedule is empty, hasConflicts should return false
        assertFalse(channelAnalysis.hasConflicts());
    }
    
    @Test
    void testProcessEntryWithValidData() {
        String entry = "push#A(2):flow1:node1->node2;";
        channelAnalysis.processEntry(entry, entryArray, 0, 1);
        assertEquals("[B]::flow1:(node1:node2)", entryArray[2][0], "Should format and store the correct data.");
    }
    
    @Test
    void testProcessEntryWithMultipleCommands() {
        String entry = "push#A(2):flow1:node1->node2; pull#B(3):flow2:node3->node4;";
        channelAnalysis.processEntry(entry, entryArray, 0, 1);
        assertEquals("[B]::flow1:(node1:node2)", entryArray[2][0], "Should format and store the first command correctly.");
        assertEquals("[B]::flow2:(node3:node4)", entryArray[3][0], "Should format and store the second command correctly.");
    }
    
    @Test
    void testProcessEntryWithInvalidData() {
        String entry = "push";
        channelAnalysis.processEntry(entry, entryArray, 0, 1);
        assertNull(entryArray[2][0], "Should not store any data for malformed entry.");
    }
}

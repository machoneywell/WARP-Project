package edu.uiowa.cs.warp;
import static org.junit.jupiter.api.Assertions.*;
import java.util.ArrayList;
import java.util.*;
import org.junit.jupiter.api.Test;

class WorkLoadTest {
	@Test
	void testGetFlowNamesInPriorityOrder() {
	    WorkLoad w1 = new WorkLoad(0.9,0.99,"Test.txt");
	    //no flows
	    assertTrue(w1.getFlowNamesInPriorityOrder().isEmpty());
	    
	    w1.addFlow("Flow1");
        w1.setFlowPriority("Flow1", 1); 

        w1.addFlow("Flow2");
        w1.setFlowPriority("Flow2", 2); 

        w1.addFlow("Flow3");
        w1.setFlowPriority("Flow3", 3);
        
        ArrayList<String> exp = new ArrayList<>(Arrays.asList("Flow1", "Flow2", "Flow3"));
        w1.setFlowNamesInPriorityOrder(exp);
        
        assertEquals(exp, w1.getFlowNamesInPriorityOrder());
	}

	@Test
	void testGetMinPeriod() {
		WorkLoad w1 = new WorkLoad(0.9,0.99,"StressTest.txt");

		
		w1.addFlow("f1");
		w1.addFlow("f2");
		w1.addFlow("f3");
		w1.addFlow("f4");
		w1.addFlow("f5");
		
		//test with only one flow
		w1.setFlowPeriod("f1", 10);
		assertEquals(Integer.valueOf(10), w1.getMinPeriod());
		
		//all the same
		w1.setFlowPeriod("f4", 10);
		w1.setFlowPeriod("f5", 10);
		assertEquals(Integer.valueOf(10), w1.getMinPeriod());
		
		w1.setFlowPeriod("f2", 5);
		w1.setFlowPeriod("f3", 15);
		
		Integer minPeriod = w1.getMinPeriod();
		//standard test
		assertEquals(Integer.valueOf(5), minPeriod);	
	}

	@Test
	void testSetFlowNamesInOriginalOrder() {
	    WorkLoad w1 = new WorkLoad(0.9, 0.99, "Test.txt"); 

	    ArrayList<String> originalOrder = new ArrayList<>(Arrays.asList("FlowA", "FlowB", "FlowC"));
	    
	    w1.setFlowNamesInOriginalOrder(originalOrder);
	    assertEquals(originalOrder, w1.getFlowNamesInOriginalOrder());
	}

	@Test
	void testGetNodeChannel() {
		WorkLoad w1 = new WorkLoad(0.9,0.99,"Test.txt");
		
		String fName = "f1";
		String nName = "n1";
		Integer channel = 5;
		
		w1.addFlow(fName);
		w1.addNodeToFlow(fName, nName);
		w1.setNodeChannel(nName, channel);
		
		assertEquals(channel, w1.getNodeChannel(nName));
	}

	@Test
	void testGetFlowDeadline() {
		WorkLoad w1 = new WorkLoad(0.9,0.99,"Test.txt");
		String fName = "f1";
		Integer deadline = 50;
		
		w1.addFlow(fName);
		w1.setFlowDeadline(fName, deadline);
		
		Integer test = w1.getFlowDeadline(fName);
		
		assertEquals(deadline, test);
	}

	@Test
	void testSetFlowsInPriorityOrder() {
		WorkLoad w1 = new WorkLoad(0.9,0.99,"Test.txt");
		
		w1.addFlow("f1");
		w1.addFlow("f2");
		w1.addFlow("f3");
		
		w1.setFlowPriority("f1",3);
		w1.setFlowPriority("f2",1);
		w1.setFlowPriority("f3",2);
		
		w1.setFlowsInPriorityOrder();
		
		String[] res = w1.getFlowNames();
		
		assertEquals(res[0], "F0");
		assertEquals(res[1], "f1");
		assertEquals(res[2], "f2");
		assertEquals(res[3], "f3");
		
	}

	@Test
	void testSetFlowsInDMorder() {
		WorkLoad w1 = new WorkLoad(0.9, 0.99, "Test.txt"); 
		
		w1.addFlow("f1");
		w1.addFlow("f2");
		w1.addFlow("f3");
		w1.addFlow("f4");
		
		w1.setFlowDeadline("f1", 5);
		w1.setFlowPriority("f1", 1);
		
		w1.setFlowDeadline("f2", 3);
		w1.setFlowPriority("f2", 2);

		w1.setFlowDeadline("f3", 1);
		w1.setFlowPriority("f3", 3);

		w1.setFlowDeadline("f4", 3);
		w1.setFlowPriority("f4", 1);
		
		w1.setFlowsInDMorder();
		
		List<String> exp = Arrays.asList("F0","f3","f4","f2","f1");
		assertEquals(exp, w1.getFlowNamesInPriorityOrder());
	}

	@Test
	void testGetNodeNamesOrderedAlphabetically() {
		WorkLoad w1 = new WorkLoad(0.9, 0.99, "Test.txt"); 
	
		w1.addFlow("sampleFlow");
        
		w1.addNodeToFlow("sampleFlow", "bNode");
		w1.addNodeToFlow("sampleFlow", "cNode");
		w1.addNodeToFlow("sampleFlow", "aNode");
		
		String[] arr = w1.getNodeNamesOrderedAlphabetically();
		assertArrayEquals(new String[]{"B1","C1","aNode", "bNode", "cNode"}, arr);
		
	}

	@Test
	void testGetNodesInFlow() {
		WorkLoad w1 = new WorkLoad(0.9,0.99,"Test.txt");		

		w1.addFlow("SampleFlow");
		w1.addNodeToFlow("SampleFlow", "f1");
		w1.addNodeToFlow("SampleFlow", "f2");
		w1.addNodeToFlow("SampleFlow", "f3");
		
		String[] result = w1.getNodesInFlow("SampleFlow");
		String[] expected = {"f1", "f2", "f3"};
		assertArrayEquals(expected, result);
	}

	@Test
	void testMaxFlowLength() {
		WorkLoad w1 = new WorkLoad(0.9,0.99,"Test.txt");

		
		w1.addFlow("f1");
		w1.addNodeToFlow("f1", "B");
		w1.addNodeToFlow("f1", "C");
		w1.addNodeToFlow("f1", "D");
		
		
		w1.addFlow("f2");
		w1.addNodeToFlow("f2", "C");
		w1.addNodeToFlow("f2", "D");
		w1.addNodeToFlow("f2", "E");
		w1.addNodeToFlow("f2", "F");
		w1.addNodeToFlow("f2", "G");
		w1.addNodeToFlow("f2", "H");
		w1.addNodeToFlow("f2", "I");
		
		
		w1.addFlow("f3");
		w1.addNodeToFlow("f3", "C");
		w1.addNodeToFlow("f3", "D");
		w1.addNodeToFlow("f3", "E");
		w1.addNodeToFlow("f3", "J");
		w1.addNodeToFlow("f3", "K");
		w1.addNodeToFlow("f3", "L");
		
		Integer result = w1.maxFlowLength();
		assertEquals(7, result);
	}

}

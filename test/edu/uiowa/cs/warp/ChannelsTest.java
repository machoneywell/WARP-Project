package edu.uiowa.cs.warp;

import static org.junit.jupiter.api.Assertions.*;

import java.util.HashSet;
import java.util.Set;

import org.junit.jupiter.api.Test;

class ChannelsTest {

	@Test
	void testGetChannelSet() {
		Channels channels = new Channels(5, false);
		channels.addNewChannelSet();
		HashSet<String> expected = new HashSet<>(Set.of("0", "1", "2", "3", "4"));
		assertEquals(expected, channels.getChannelSet(0));
	}

	@Test
	void testAddNewChannelSet() {
		Channels channel1 = new Channels(5, false);
		channel1.addNewChannelSet();
		assertEquals(1, channel1.channelsAvailable.size());
		assertTrue(channel1.getChannelSet(0).contains("0"));
	}

	@Test
	void testIsEmpty() {
		Channels channels = new Channels(0, false);
		channels.addNewChannelSet();
		assertTrue(channels.isEmpty(0));
		assertTrue(channels.addChannel(0, "0"));
		assertFalse(channels.isEmpty(0));
		assertTrue(channels.removeChannel(0, "0"));
		assertTrue(channels.isEmpty(0));
	}

	@Test
	void testRemoveChannel() {
		Channels channels = new Channels(0, false);
		channels.addNewChannelSet();
		channels.addChannel(0, "0");
		assertTrue(channels.removeChannel(0, "0"));
		assertTrue(channels.isEmpty(0));
	}

	@Test
	void testAddChannel() {
		Channels channels = new Channels(0, false);
		channels.addNewChannelSet();
		assertTrue(channels.addChannel(0, "0"));
		assertFalse(channels.isEmpty(0));
		assertFalse(channels.addChannel(0, "0"));
	}

	@Test
	void testGetNumChannels() {
		Channels channels = new Channels(5, false);
		assertEquals(5, channels.getNumChannels());
	}

}

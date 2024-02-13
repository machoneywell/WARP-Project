package edu.uiowa.cs.warp;


import java.util.ArrayList;
import java.util.HashSet;

/**
 * Represents a set of channels available in different time slots.
 * It provides methods to manipulate and retrieve channel sets.
 *
 * @author sgoddard
 * @version 1.4
 *
 */
public class Channels {


  private class ChannelSet extends HashSet<String> {
    private static final long serialVersionUID = 6725256944325470867L;

    // default constructor
    private ChannelSet() {
      super();
    }

    /**
     * Constructs a new ChannelSet with the specified number of channels.
     * 
     * @param nChannels The number of channels to create in the set.
     */
    private ChannelSet(Integer nChannels) {
      super();
      for (int i = 0; i < nChannels; i++) { // ASSUMES channels range from 0 to nChannels-1
        this.add(String.valueOf(i));
      }
    }
  }


  Integer nChannels; // size of the full set of channels
  Boolean verbose;
  ArrayList<ChannelSet> channelsAvailable; // ArrayList to hold channels available in each time slot

  /**
   * Constructor for the Channels class.
   *
   * @param nChannels The size of the full set of channels.
   * @param verbose   A flag indicating whether verbose output is enabled.
   */
  Channels(Integer nChannels, Boolean verbose) {
    this.nChannels = nChannels;
    this.verbose = verbose;
    this.channelsAvailable = new ArrayList<ChannelSet>();
  }

  /**
   * Gets the channel set for the specified time slot.
   *
   * @param timeSlot The time slot for which to retrieve the channel set.
   * @return A string HashSet representing the channel set for the specified time slot.
   */
  public HashSet<String> getChannelSet(Integer timeSlot) {
    /* get the channel set for this timeSlot */
    HashSet<String> channelSet = new HashSet<String>(channelsAvailable.get(timeSlot));
    return channelSet;
  }

  /**
   * Adds a new ChannelSet to the list of available channels.
   */
  public void addNewChannelSet() {
    var channels = new ChannelSet(nChannels);
    channelsAvailable.add(channels);
  }

  /**
   * Checks if the channel set for the specified time slot is empty.
   *
   * @param timeSlot The time slot for which to check the channel set.
   * @return true if the channel set is empty, false otherwise.
   */
  public Boolean isEmpty(int timeSlot) {
    ChannelSet channelSet = channelsAvailable.get(timeSlot); // get the channel set for this
                                                             // timeSlot
    return channelSet.isEmpty(); // returns true channel set is empty and false if not
  }

  /**
   * Removes the specified channel from the channel set for the given time slot.
   *
   * @param timeSlot The time slot from which to remove the channel.
   * @param channel  The channel to be removed.
   * @return true if the removal is successful, false otherwise.
   */
  public Boolean removeChannel(int timeSlot, String channel) {
    Boolean result;
    ChannelSet channels = channelsAvailable.get(timeSlot);
    result = channels.remove(channel);
    return result;
  }

  /**
   * Adds the specified channel to the channel set for the given time slot.
   *
   * @param timeSlot The time slot to which the channel should be added.
   * @param channel  The channel to be added.
   * @return true if the addition is successful, false otherwise.
   */
  public Boolean addChannel(int timeSlot, String channel) {
    Boolean result;
    ChannelSet channels = channelsAvailable.get(timeSlot); // get a pointer to the channel set
    result = channels.add(channel); // remove the channel, returning the result
    return result;
  }

  /**
   * Retrieves the total number of channels in the full set.
   *
   * @return The total number of channels.
   */
  public Integer getNumChannels() {
    return nChannels;
  }

}

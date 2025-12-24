class ChannelMessagesChannel < ApplicationCable::Channel
  def subscribed
    @channel = Channel.find(params[:channel_id])
    workspace = @channel.workspace
    unless workspace.memberships.exists?(user_id: current_user.id)
      reject
      return
    end
    stream_for(@channel)
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
  end
end

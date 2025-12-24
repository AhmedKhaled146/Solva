module Workspaces
  class EmailInviter < BaseService
    attr_reader :errors

    def initialize(email, workspace)
      @email = email.to_s.strip
      @workspace = workspace
      @errors = []
    end

    def call
      return false if invalid_email?

      send_invitation
      true
    end

    private

    EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i

    def invalid_email?
      if @email.blank?
        @errors << "Email can't be blank"
        return true
      end

      unless @email.match?(EMAIL_REGEX)
        @errors << "Email format is invalid"
        return true
      end

      false
    end

    def send_invitation
      WorkspaceInviteMailer.invite_email(@email, @workspace).deliver_now
    end
  end
end

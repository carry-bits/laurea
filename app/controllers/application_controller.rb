class ApplicationController < ActionController::Base
  include Pagy::Backend
  helper MaterialDesign::ButtonHelper
  helper MaterialDesign::ChipHelper
  helper MaterialDesign::MenuHelper

  rescue_from StandardError, with: :handle_error

  private

  def handle_error(exception)
    if Rails.env.production?
      Net::HTTP.post URI("https://hooks.slack.com/services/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"),
                  { username: "laurea.io", icon_emoji: ":ghost:", text: format_exception(exception) }.to_json,
                  "Content-Type" => "application/json"
    end

    raise
  end

  def format_exception(exception)
    <<~ERROR
      🚨 A new *#{exception.class}* has been raised!
      Message: #{exception.message}
      User ID: #{current_user.id}
      Request UUID: #{request.uuid}
      Action: Investigate this error by running `$ kamal app logs -g '#{request.uuid}'`
      ```
      Backtrace:
      #{exception.backtrace.take(10).join("\n")}
      ```
    ERROR
  end
end

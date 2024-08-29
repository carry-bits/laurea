class ApplicationController < ActionController::Base
  include Pagy::Backend
  helper MaterialDesign::ButtonHelper
end

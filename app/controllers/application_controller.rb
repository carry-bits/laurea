class ApplicationController < ActionController::Base
  include Pagy::Backend
  helper MaterialDesign::ButtonHelper
  helper MaterialDesign::ChipHelper
  helper MaterialDesign::MenuHelper
end

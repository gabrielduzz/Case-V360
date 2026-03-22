# app/controllers/lists_controller.rb
class ListsController < ApplicationController
  before_action :authenticate_user!

  def index
    @lists = current_user.lists
  end

  def new
    @list = current_user.lists.build
  end

  def create
    @list = current_user.lists.build(list_params)

    if @list.save
      redirect_to lists_path
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def list_params
    params.require(:list).permit(:title)
  end
end

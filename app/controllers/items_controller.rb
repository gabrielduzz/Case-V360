# app/controllers/items_controller.rb
class ItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_list

  def create
    @item = @list.items.build(item_params)
    @item.save

    redirect_to list_path(@list)
  end

  def update
    @item = @list.items.find(params[:id])
    @item.update(completed: !@item.completed)

    redirect_to list_path(@list)
  end

  def destroy
    @item = @list.items.find(params[:id])
    @item.destroy

    redirect_to list_path(@list)
  end

  private

  def set_list
    @list = current_user.lists.find(params[:list_id])
  end

  def item_params
    params.require(:item).permit(:description, :completed)
  end
end

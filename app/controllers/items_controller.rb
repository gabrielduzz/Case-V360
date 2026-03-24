# app/controllers/items_controller.rb
class ItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_list

  def create
    @item = @list.items.build(item_params)

    respond_to do |format|
      if @item.save
        format.html { redirect_to list_path(@list) }
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.prepend(
              "items",
              partial: "items/item",
              locals: { item: @item }
            ),
            turbo_stream.replace(
              "new_item_form",
              partial: "items/form",
              locals: { list: @list, item: @list.items.build }
            )
          ]
        end
      else
        format.html do
          @items = @list.items.order(created_at: :desc)
          render "lists/show", status: :unprocessable_entity
        end
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "new_item_form",
            partial: "items/form",
            locals: { list: @list, item: @item }
          ), status: :unprocessable_entity
        end
      end
    end
  end

  def update
    @item = @list.items.find(params[:id])

    if params[:item].present? && params[:item].key?(:category)
      @item.update(item_params)
    else
      @item.update(completed: !@item.completed)
    end

    respond_to do |format|
      format.html { redirect_to list_path(@list) }
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          ActionView::RecordIdentifier.dom_id(@item),
          partial: "items/item",
          locals: { item: @item }
        )
      end
    end
  end

  def destroy
    @item = @list.items.find(params[:id])
    @item.destroy

    respond_to do |format|
      format.html { redirect_to list_path(@list) }
      format.turbo_stream do
        render turbo_stream: turbo_stream.remove(ActionView::RecordIdentifier.dom_id(@item))
      end
    end
  end

  private

  def set_list
    @list = current_user.lists.find(params[:list_id])
  end

  def item_params
    params.require(:item).permit(:description, :category, :completed)
  end
end

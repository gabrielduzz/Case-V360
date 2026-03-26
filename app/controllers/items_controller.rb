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
              locals: { list: @list, item: Item.new }
            )
          ]
        end
      else
        format.html do
          @items = @list.items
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
        streams = [
          turbo_stream.remove(ActionView::RecordIdentifier.dom_id(@item))
        ]

        streams <<
          if @item.completed?
            turbo_stream.append(
              "items",
              partial: "items/item",
              locals: { item: @item }
            )
          else
            turbo_stream.prepend(
              "items",
              partial: "items/item",
              locals: { item: @item }
            )
          end

        render turbo_stream: streams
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
    params.require(:item).permit(:title, :description, :category, :due_date, :completed)
  end
end

##
#
# Controlador responsável por exibir o cardápio do dia ou de um dia específico.
class MenusController < ApplicationController
  ##
  #
  # GET /menus
  #
  # GET /menus?weekday=0..6
  #
  # Mostra o cardápio do dia ou de um dia específico.
  def show
    @catalog = MenuCatalog.new
    @today = Time.current.wday
    @widget_menu = @catalog.widget_menu_at
    @selected_weekday = selected_weekday
    @weekday_name = @catalog.weekdays[@selected_weekday]
    @widget_weekday_name = @catalog.weekdays[@widget_menu[:weekday_index]]

    load_menus
  end

  private
  ##
  #
  # Retorna o índice do dia da semana selecionado, ou o dia atual se não houver
  # seleção válida.
  def selected_weekday
    value = params[:weekday]
    return @today unless value.present? && value.match?(/\A[0-6]\z/)

    value.to_i
  end
  ##
  #
  # Carrega os menus do dia selecionado ou do dia atual, dependendo de `params[:weekday]`.
  def load_menus
    if params[:weekday].present?
      @menus = @catalog.menus_for(@selected_weekday)
    else
      @current_meal_key = @catalog.current_meal_at
      @menus = @current_meal_key ? @catalog.menus_for(@selected_weekday).select { |menu| menu[:key] == @current_meal_key } : []
    end
  end
end

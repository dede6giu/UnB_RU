require "rails_helper"

RSpec.describe "Rotas administrativas de turnos", type: :routing do
  def rota_de_turnos(verb)
    Rails.application.routes.routes.find do |route|
      route.path.spec.to_s == "/admin/shifts(.:format)" && route.verb.split("|").include?(verb)
    end
  end

  it "mapeia GET /admin/shifts para a action show" do
    expect(rota_de_turnos("GET")&.defaults).to include(controller: "admin_shifts", action: "show")
  end

  it "mapeia PATCH /admin/shifts para a action update" do
    expect(rota_de_turnos("PATCH")&.defaults).to include(controller: "admin_shifts", action: "update")
  end
end

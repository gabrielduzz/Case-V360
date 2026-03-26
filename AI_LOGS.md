Atue como um Desenvolvedor Rails Sênior especialista em testes (TDD) e segurança. Estamos desenvolvendo uma aplicação de To-Do List usando Rails 8, PostgreSQL, RSpec e Devise. Quero implementar a Autenticação de Usuários.

Como sigo a metodologia TDD rigorosamente, escreva para mim um System Spec com RSpec que verifique dois cenários de Registro de Usuário :

O fluxo feliz (usuário preenche email e senhas válidas e é registrado com sucesso).

O fluxo triste (usuário tenta se registrar com senhas que não combinam ou email inválido e recebe um erro).

Regra estrita: Me dê APENAS o código do arquivo de teste RSpec e o caminho da pasta onde devo salvá-lo (ex: spec/system/...). NÃO me dê os comandos para instalar ou configurar o Devise ainda. Quero ver o teste falhar primeiro

`spec/system/user_registration_spec.rb`

```ruby
require "rails_helper"

RSpec.describe "User registration", type: :system do
  before do
    driven_by(:rack_test)
  end

  describe "sign up" do
    it "registers the user successfully with valid email and matching passwords" do
      visit new_user_registration_path

      fill_in "Email", with: "jane.doe@example.com"
      fill_in "Password", with: "SecurePass123!"
      fill_in "Password confirmation", with: "SecurePass123!"
      click_button "Sign up"

      expect(page).to have_current_path(root_path)
      expect(page).to have_content("Welcome! You have signed up successfully.")
      expect(page).to have_content("jane.doe@example.com")
    end

    it "shows validation errors when the email is invalid or the passwords do not match" do
      visit new_user_registration_path

      fill_in "Email", with: "invalid_email"
      fill_in "Password", with: "SecurePass123!"
      fill_in "Password confirmation", with: "DifferentPass123!"
      click_button "Sign up"

      expect(page).to have_current_path(user_registration_path)
      expect(page).to have_content("Email is invalid")
      expect(page).to have_content("Password confirmation doesn't match Password")
    end
  end
end
```

Atue como um Desenvolvedor Rails Sênior. Meu teste de sistema do Devise acabou de falhar na fase Green do TDD com o erro: NameError: undefined local variable or method 'root_path'. Sei que o Devise tenta redirecionar para o root_path após o cadastro com sucesso, mas ainda não criei essa rota.

Por favor, gere o código mínimo necessário para resolver isso:

Um HomeController com uma action index.

O código HTML simples para a view index.html.erb (usando algumas classes do Tailwind CSS para dar boas-vindas).

O código atualizado do config/routes.rb definindo o root.

Me entregue APENAS os blocos de código e o caminho exato de onde devo criar/salvar cada arquivo.

`app/controllers/home_controller.rb`

```ruby
class HomeController < ApplicationController
  def index; end
end
```

`app/views/home/index.html.erb`

```erb
<div class="mx-auto flex min-h-screen max-w-3xl items-center justify-center px-6">
  <div class="rounded-2xl bg-white p-10 shadow-lg ring-1 ring-slate-200">
    <h1 class="text-3xl font-bold tracking-tight text-slate-900">
      Bem-vindo a sua To-Do List
    </h1>

    <p class="mt-4 text-base text-slate-600">
      Sua autenticacao foi concluida com sucesso.
    </p>
  </div>
</div>
```

`config/routes.rb`

```ruby
Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "home#index"
end
```

Aprendizado: A IA muitas vezes perde o contexto de arquivos modificados por generators do Rails. Precisei debugar um erro de rotas porque a IA sobrescreveu o devise_for :users do meu routes.rb

A IA fez o teste esperando a flash message do Devise, mas não me instruiu a colocar o renderizador de flash messages no application.html.erb. Adicionei manualmente para o teste passar.

A IA gerou um teste que espera ver o e-mail do usuário logado na tela inicial. Pedi para ela atualizar a view do HomeController para refletir o estado de autenticação do Devise.

Atue como um Desenvolvedor Rails Sênior. Meu teste de sistema RSpec falhou na etapa final do 'caminho feliz' do registro do Devise com o erro: expected to find text "jane.doe@example.com". O teste espera que o e-mail do usuário logado apareça na tela inicial após o redirecionamento.

Por favor, me forneça o código atualizado para a view app/views/home/index.html.erb. Use a variável auxiliar current_user do Devise para exibir o e-mail do usuário caso ele esteja logado. Aproveite e já inclua um botão de 'Sair' (Logout) estilizado com Tailwind CSS. Mantenha o código simples e direto.

<div class="mx-auto flex min-h-screen max-w-3xl items-center justify-center px-6">
  <div class="w-full rounded-2xl bg-white p-10 shadow-lg ring-1 ring-slate-200">
    <h1 class="text-3xl font-bold tracking-tight text-slate-900">
      Bem-vindo a sua To-Do List
    </h1>

    <p class="mt-4 text-base text-slate-600">
      Sua autenticacao foi concluida com sucesso.
    </p>

    <% if current_user %>
      <div class="mt-6 rounded-xl bg-slate-50 p-4 ring-1 ring-slate-200">
        <p class="text-sm font-medium text-slate-700">Usuario logado:</p>
        <p class="mt-1 text-lg font-semibold text-slate-900"><%= current_user.email %></p>
      </div>

      <div class="mt-6">
        <%= button_to "Sair",
                      destroy_user_session_path,
                      method: :delete,
                      class: "inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-sm font-semibold text-white transition hover:bg-slate-700" %>
      </div>
    <% end %>
  </div>
</div>


Atue como um Desenvolvedor Rails Sênior guiado por TDD. Acabamos de modelar nosso banco de dados. Temos um User (já criado com Devise). Agora preciso criar o modelo List (Lista de tarefas).

De acordo com meu diagrama, a List deve pertencer a um User (associação belongs_to) e deve exigir que o campo title esteja presente (validação de presença).

Escreva para mim APENAS o código do teste de unidade (Model Spec) usando RSpec para o modelo List que valide esses dois cenários (a associação com usuário e a obrigatoriedade do título). Indique o caminho do arquivo onde devo salvá-lo (ex: spec/models/list_spec.rb). NÃO me dê o código da implementação ou o comando do generator do Rails ainda, quero ver o teste falhar na fase Red.

require "rails_helper"

RSpec.describe List, type: :model do
  describe "associations" do
    it "belongs to a user" do
      association = described_class.reflect_on_association(:user)

      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe "validations" do
    it "is valid with a title and a user" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = described_class.new(title: "Personal Tasks", user: user)

      expect(list).to be_valid
    end

    it "is invalid without a title" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = described_class.new(title: nil, user: user)

      expect(list).not_to be_valid
      expect(list.errors[:title]).to include("can't be blank")
    end
  end
end

Baseado nas nossas regras definidas na pasta .codex/rules/, vamos iniciar a Fase Red para o modelo Item (Tarefa).

Requisitos do banco de dados:

O Item pertence a uma List (associação belongs_to).

O campo description é obrigatório (validação de presença).

O modelo possui um campo booleano chamado completed.

Por favor, forneça APENAS o código do teste RSpec para o arquivo spec/models/item_spec.rb que valide a associação com List e a presença da description. Não escreva a implementação nem os comandos do gerador ainda.


# spec/models/item_spec.rb
require "rails_helper"

RSpec.describe Item, type: :model do
  describe "associations" do
    it "belongs to a list" do
      association = described_class.reflect_on_association(:list)

      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe "validations" do
    it "is valid with a description and a list" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.new(title: "Work Tasks", user: user)
      item = described_class.new(description: "Finish quarterly report", list: list, completed: false)

      expect(item).to be_valid
    end

    it "is invalid without a description" do
      user = User.new(
        email: "jane.doe@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.new(title: "Work Tasks", user: user)
      item = described_class.new(description: nil, list: list, completed: false)

      expect(item).not_to be_valid
      expect(item.errors[:description]).to include("can't be blank")
    end
  end
end

Baseado nas nossas regras modulares na pasta .codex/rules/ (foco em TDD e Segurança), vamos iniciar a Fase Red para o ListsController.

Preciso de um teste de requisição (Request Spec) para testar a segurança e o isolamento de dados na listagem das listas de tarefas.

Cenários de teste para a rota GET /lists (ação index):

Um usuário não autenticado deve ser redirecionado para a página de login (status 302).

Um usuário autenticado pode acessar a rota (status 200).

Segurança (Isolamento): Se o Usuário A tiver a 'Lista A' e o Usuário B tiver a 'Lista B', quando o Usuário A acessar o index, a resposta HTML deve conter a 'Lista A', mas NÃO deve conter a 'Lista B'.

Me forneça APENAS o código do teste RSpec para o arquivo spec/requests/lists_spec.rb. Lembre-se de não escrever a implementação ou as rotas ainda. Quero ver o teste falhar na Fase Red."

# spec/requests/lists_spec.rb
require "rails_helper"

RSpec.describe "Lists", type: :request do
  describe "GET /lists" do
    it "redirects unauthenticated users to the sign in page" do
      get lists_path

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "allows an authenticated user to access the index" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get lists_path

      expect(response).to have_http_status(:ok)
    end

    it "shows only the authenticated user's lists" do
      user_a = User.create!(
        email: "usera@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      user_b = User.create!(
        email: "userb@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list_a = List.create!(title: "Lista A", user: user_a)
      List.create!(title: "Lista B", user: user_b)

      sign_in user_a

      get lists_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(list_a.title)
      expect(response.body).not_to include("Lista B")
    end
  end
end

Durante a implementação do ListsController, o teste apontou que o método lists não existia no current_user. Identifiquei que a associação has_many estava ausente no modelo User e a adicionei com dependent: :destroy para garantir a integridade do banco de dados.

Baseado nas nossas regras (.codex/rules/), vamos expandir o ListsController.

Preciso adicionar ao nosso Request Spec (spec/requests/lists_spec.rb) os testes para a criação de listas (ações new e create).

Cenários de teste:

GET /lists/new: Deve renderizar o formulário de nova lista para usuários autenticados (status 200).

POST /lists:

Com parâmetros válidos (title preenchido): Deve criar a lista associada ao current_user e redirecionar para o index (status 302).

Com parâmetros inválidos (title vazio): NÃO deve criar a lista e deve re-renderizar o formulário (status 422 Unprocessable Entity).

Me forneça APENAS a atualização do arquivo de teste spec/requests/lists_spec.rb com esses novos blocos describe. Quero ver os testes falharem na Fase Red.

# spec/requests/lists_spec.rb
require "rails_helper"

RSpec.describe "Lists", type: :request do
  describe "GET /lists" do
    it "redirects unauthenticated users to the sign in page" do
      get lists_path

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "allows an authenticated user to access the index" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get lists_path

      expect(response).to have_http_status(:ok)
    end

    it "shows only the authenticated user's lists" do
      user_a = User.create!(
        email: "usera@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      user_b = User.create!(
        email: "userb@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list_a = List.create!(title: "Lista A", user: user_a)
      List.create!(title: "Lista B", user: user_b)

      sign_in user_a

      get lists_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(list_a.title)
      expect(response.body).not_to include("Lista B")
    end
  end

  describe "GET /lists/new" do
    it "renders the new list form for authenticated users" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get new_list_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /lists" do
    it "creates a list associated with the current_user and redirects to index with valid params" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      expect do
        post lists_path, params: { list: { title: "Nova Lista" } }
      end.to change(List, :count).by(1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
      expect(List.last.user).to eq(user)
      expect(List.last.title).to eq("Nova Lista")
    end

    it "does not create a list and re-renders the form with status unprocessable_entity for invalid params" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      expect do
        post lists_path, params: { list: { title: "" } }
      end.not_to change(List, :count)

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end

Os testes falharam com sucesso na Fase Red (faltam rotas, ações e a view).

Vamos para a Fase Green. Gere o código necessário para fazer os testes passarem, seguindo nossas regras de Segurança e Clean Code (.codex/rules/).

Requisitos rigorosos para o ListsController:

Adicione as actions new e create.

Na action create, a lista DEVE ser instanciada através do usuário logado: @list = current_user.lists.build(list_params).

Use Strong Parameters (crie o método privado list_params permitindo APENAS o :title).

Se a lista não salvar (invalidez), renderize a view :new com o status :unprocessable_entity.

Me forneça APENAS os seguintes códigos (comentando o caminho de cada um no topo):

Atualização do config/routes.rb (adicionando :new e :create ao resources).

O código atualizado do app/controllers/lists_controller.rb.

O código da view app/views/lists/new.html.erb usando form_with(model: @list), classes do Tailwind, e um bloco para exibir os erros de validação (se houverem).

```ruby
# config/routes.rb
Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  root "home#index"

  resources :lists, only: %i[index new create]
end
```

```ruby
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
      render :new, status: :unprocessable_entity
    end
  end

  private

  def list_params
    params.require(:list).permit(:title)
  end
end
```

```erb
<%# app/views/lists/new.html.erb %>
<div class="mx-auto max-w-2xl px-6 py-10">
  <div class="rounded-2xl bg-white p-8 shadow ring-1 ring-slate-200">
    <h1 class="text-2xl font-bold text-slate-900">Nova Lista</h1>

    <% if @list.errors.any? %>
      <div class="mt-6 rounded-xl border border-red-200 bg-red-50 p-4">
        <h2 class="text-sm font-semibold text-red-700">
          Nao foi possivel salvar a lista:
        </h2>

        <ul class="mt-2 space-y-1 text-sm text-red-600">
          <% @list.errors.full_messages.each do |message| %>
            <li><%= message %></li>
          <% end %>
        </ul>
      </div>
    <% end %>

    <%= form_with(model: @list, class: "mt-6 space-y-6") do |form| %>
      <div>
        <%= form.label :title, "Titulo", class: "mb-2 block text-sm font-medium text-slate-700" %>
        <%= form.text_field :title,
                            class: "block w-full rounded-lg border border-slate-300 px-4 py-2 text-slate-900 shadow-sm focus:border-slate-500 focus:outline-none focus:ring-2 focus:ring-slate-200" %>
      </div>

      <div class="flex items-center gap-3">
        <%= form.submit "Salvar Lista",
                        class: "inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-sm font-semibold text-white transition hover:bg-slate-700" %>
        <%= link_to "Voltar",
                    lists_path,
                    class: "text-sm font-medium text-slate-600 hover:text-slate-900" %>
      </div>
    <% end %>
  </div>
</div>
```

Preciso adicionar os testes para as ações edit, update e destroy no nosso spec/requests/lists_spec.rb.

Cenários de teste:

O Dono da Lista pode acessar o edit, atualizar a lista (update) e excluí-la (destroy).

Segurança (IDOR): Se um usuário (Hacker) tentar acessar o edit, update ou destroy de uma lista que pertence a OUTRO usuário, a aplicação DEVE lançar o erro ActiveRecord::RecordNotFound (status 404). O controller deve ser forçado a usar o escopo current_user.lists.find.

Me dê APENAS os novos blocos describe para o RSpec. Quero a Fase Red.

describe "GET /lists/:id/edit" do
  it "allows the owner to access the edit page" do
    user = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    list = List.create!(title: "Lista do Dono", user: user)

    sign_in user

    get edit_list_path(list)

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Lista do Dono")
  end

  it "raises ActiveRecord::RecordNotFound when a different user tries to access edit" do
    owner = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    hacker = User.create!(
      email: "hacker@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    list = List.create!(title: "Lista Privada", user: owner)

    sign_in hacker

    expect do
      get edit_list_path(list)
    end.to raise_error(ActiveRecord::RecordNotFound)
  end
end

describe "PATCH /lists/:id" do
  it "allows the owner to update the list" do
    user = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    list = List.create!(title: "Titulo Antigo", user: user)

    sign_in user

    patch list_path(list), params: { list: { title: "Titulo Atualizado" } }

    expect(response).to have_http_status(:found)
    expect(response).to redirect_to(lists_path)
    expect(list.reload.title).to eq("Titulo Atualizado")
  end

  it "raises ActiveRecord::RecordNotFound when a different user tries to update the list" do
    owner = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    hacker = User.create!(
      email: "hacker@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    list = List.create!(title: "Lista Privada", user: owner)

    sign_in hacker

    expect do
      patch list_path(list), params: { list: { title: "Tentativa de Invasao" } }
    end.to raise_error(ActiveRecord::RecordNotFound)
  end
end

describe "DELETE /lists/:id" do
  it "allows the owner to destroy the list" do
    user = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    list = List.create!(title: "Lista para Excluir", user: user)

    sign_in user

    expect do
      delete list_path(list)
    end.to change(List, :count).by(-1)

    expect(response).to have_http_status(:found)
    expect(response).to redirect_to(lists_path)
  end

  it "raises ActiveRecord::RecordNotFound when a different user tries to destroy the list" do
    owner = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    hacker = User.create!(
      email: "hacker@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )

    list = List.create!(title: "Lista Privada", user: owner)

    sign_in hacker

    expect do
      delete list_path(list)
    end.to raise_error(ActiveRecord::RecordNotFound)
  end
end

Os testes falharam com sucesso na Fase Red, reclamando que faltam as rotas edit_list_path e list_path.

Vamos para a Fase Green. Gere o código necessário para fazer os 12 testes passarem.

Requisitos rigorosos para o ListsController:

Atualize o config/routes.rb (você pode alterar para resources :lists completo agora, ou adicionar as actions faltantes).

Crie um método privado set_list e use-o como before_action para as actions edit, update e destroy.

Segurança (IDOR): O método set_list DEVE OBRIGATORIAMENTE buscar a lista usando @list = current_user.lists.find(params[:id]).

Implemente as actions edit, update (com strong parameters) e destroy.

Me forneça APENAS os seguintes códigos:

Atualização do config/routes.rb.

O código completo e atualizado do app/controllers/lists_controller.rb.

O código de uma view simples app/views/lists/edit.html.erb.

```ruby
# config/routes.rb
Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  root "home#index"

  resources :lists
end
```

```ruby
# app/controllers/lists_controller.rb
class ListsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_list, only: %i[edit update destroy]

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
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @list.update(list_params)
      redirect_to lists_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @list.destroy
    redirect_to lists_path
  end

  private

  def set_list
    @list = current_user.lists.find(params[:id])
  end

  def list_params
    params.require(:list).permit(:title)
  end
end
```

```erb
<%# app/views/lists/edit.html.erb %>
<div class="mx-auto max-w-2xl px-6 py-10">
  <div class="rounded-2xl bg-white p-8 shadow ring-1 ring-slate-200">
    <h1 class="text-2xl font-bold text-slate-900">Editar Lista</h1>

    <% if @list.errors.any? %>
      <div class="mt-6 rounded-xl border border-red-200 bg-red-50 p-4">
        <h2 class="text-sm font-semibold text-red-700">
          Nao foi possivel atualizar a lista:
        </h2>

        <ul class="mt-2 space-y-1 text-sm text-red-600">
          <% @list.errors.full_messages.each do |message| %>
            <li><%= message %></li>
          <% end %>
        </ul>
      </div>
    <% end %>

    <%= form_with(model: @list, class: "mt-6 space-y-6") do |form| %>
      <div>
        <%= form.label :title, "Titulo", class: "mb-2 block text-sm font-medium text-slate-700" %>
        <%= form.text_field :title,
                            class: "block w-full rounded-lg border border-slate-300 px-4 py-2 text-slate-900 shadow-sm focus:border-slate-500 focus:outline-none focus:ring-2 focus:ring-slate-200" %>
      </div>

      <div class="flex items-center gap-3">
        <%= form.submit "Atualizar Lista",
                        class: "inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-sm font-semibold text-white transition hover:bg-slate-700" %>
        <%= link_to "Voltar",
                    lists_path,
                    class: "text-sm font-medium text-slate-600 hover:text-slate-900" %>
      </div>
    <% end %>
  </div>
</div>
```

A IA gerou o teste de IDOR usando raise_error(ActiveRecord::RecordNotFound). Porém, identifiquei que o Rails 8 mapeia essa exceção nativamente para um status 404 (Not Found) no ambiente de Request Specs. Refatorei o teste manualmente para validar a resposta HTTP (expect(response).to have_http_status(:not_found)), tornando o teste mais fiel ao comportamento real de produção.


Preciso criar testes de requisição para o ItemsController, que será uma rota aninhada dentro de lists.

Forneça APENAS o código do arquivo spec/requests/items_spec.rb cobrindo estes cenários:

POST /lists/:list_id/items: Deve criar uma tarefa (Item) associada à lista e redirecionar de volta para a lista (status 302).

PATCH /lists/:list_id/items/:id: Deve alternar (toggle) o status booleano completed da tarefa e redirecionar de volta para a lista.

Segurança (IDOR): O usuário NÃO pode adicionar ou alterar um item se a lista não pertencer a ele (current_user). O controller deve lançar ActiveRecord::RecordNotFound (que o RSpec mapeia para o status not_found / 404). Lembre-se de validar o HTTP status 404 em vez de usar raise_error no teste!

Me dê APENAS o código do RSpec. Quero a Fase Red.

```ruby
# spec/requests/items_spec.rb
require "rails_helper"

RSpec.describe "Items", type: :request do
  describe "POST /lists/:list_id/items" do
    it "creates an item associated with the list and redirects back to the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      list = List.create!(title: "Work Tasks", user: user)

      sign_in user

      expect do
        post list_items_path(list), params: { item: { description: "Finish report", completed: false } }
      end.to change(Item, :count).by(1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(list_path(list))

      item = Item.last
      expect(item.list).to eq(list)
      expect(item.description).to eq("Finish report")
      expect(item.completed).to eq(false)
    end

    it "returns not_found when the user tries to add an item to another user's list" do
      owner = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      hacker = User.create!(
        email: "hacker@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      foreign_list = List.create!(title: "Private List", user: owner)

      sign_in hacker

      expect do
        post list_items_path(foreign_list), params: { item: { description: "Intrusion attempt", completed: false } }
      end.not_to change(Item, :count)

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "PATCH /lists/:list_id/items/:id" do
    it "toggles the item completed status and redirects back to the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      list = List.create!(title: "Work Tasks", user: user)
      item = Item.create!(description: "Finish report", completed: false, list: list)

      sign_in user

      patch list_item_path(list, item)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(list_path(list))
      expect(item.reload.completed).to eq(true)
    end

    it "returns not_found when the user tries to alter an item from another user's list" do
      owner = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      hacker = User.create!(
        email: "hacker@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )
      foreign_list = List.create!(title: "Private List", user: owner)
      foreign_item = Item.create!(description: "Top secret task", completed: false, list: foreign_list)

      sign_in hacker

      patch list_item_path(foreign_list, foreign_item)

      expect(response).to have_http_status(:not_found)
      expect(foreign_item.reload.completed).to eq(false)
    end
  end
end
```

Os testes falharam com sucesso na Fase Red. Faltam as rotas aninhadas e o controller.

Vamos para a Fase Green. Gere o código necessário para fazer os 4 testes passarem.

Requisitos rigorosos:

Atualize o config/routes.rb para aninhar resources :items, only: %i[create update destroy] dentro de resources :lists.

Crie o app/controllers/items_controller.rb.

No ItemsController, use um before_action :set_list que busque a lista OBRIGATORIAMENTE via current_user.lists.find(params[:list_id]) (isso garante a proteção IDOR).

Na action create, construa o item através da lista (@list.items.build(item_params)) e redirecione de volta para list_path(@list).

Na action update, encontre o item (@list.items.find(params[:id])), alterne o status booleano (ex: @item.update(completed: !@item.completed)) e redirecione de volta para a lista.

Me forneça APENAS:

O código atualizado do config/routes.rb.

O código completo do app/controllers/items_controller.rb.

```ruby
# config/routes.rb
Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  root "home#index"

  resources :lists do
    resources :items, only: %i[create update destroy]
  end
end
```

```ruby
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
```

Baseado nas nossas regras (.codex/prompts/), especialmente o novo arquivo ui_ux.md, vamos atacar o front-end.

Precisamos criar a página de detalhes da lista, onde o usuário verá as tarefas e poderá adicionar novas SEM recarregar a página.

Passo 1: Adicione a action show no ListsController (usando o set_list para garantir proteção IDOR contra acessos indevidos).
Passo 2: Crie a view app/views/lists/show.html.erb. Ela deve ter:

Um design moderno usando as cores da V360 em classes Tailwind (ex: Header em #391B54, botões em #FF5C13).

Uma listagem dos @list.items dentro de uma div com id "items".

Um formulário (usando form_with) no topo ou rodapé para adicionar um novo Item.
Passo 3: Crie uma partial app/views/items/_item.html.erb que renderiza uma única tarefa, com um checkbox ou botão para alternar o status (completed) e um botão de excluir.
Passo 4: Atualize a action create do ItemsController para responder a formatos Turbo Stream, inserindo a nova parcial de item na div "items" em caso de sucesso.

Forneça os códigos da view show, da partial _item, e as atualizações necessárias nos Controllers.

"O meu arquivo app/views/layouts/application.html.erb está quebrado (está carregando :app em vez de "application" ou "tailwind" no stylesheet_link_tag, deixando a página sem CSS).

Baseado nas nossas regras de UI/UX (.codex/prompts/ui_ux.md), vamos consertar isso e criar o Layout Global.

Reescreva o arquivo app/views/layouts/application.html.erb completo com os seguintes requisitos:

No <head>, use a tag correta para o CSS do Rails 8 com Tailwind (geralmente <%= stylesheet_link_tag "application", "data-turbo-track": "reload" %> e/ou "tailwind").

No <body>, adicione uma Navbar no topo (<header>). O fundo deve usar o roxo principal da V360 (bg-[#391B54]).

Na Navbar, se o usuário estiver logado (user_signed_in?), mostre:

Um link para 'Minhas Listas' (lists_path) com hover na cor #783DBC.

O e-mail do current_user em texto claro.

Um botão 'Sair' apontando para destroy_user_session_path usando data: { turbo_method: :delete }. Use o laranja da V360 (#FF5C13) para esse botão.

Se não estiver logado, mostre links para Login (new_user_session_path) e Registro (new_user_registration_path).

Envolva as mensagens de flash e o <%= yield %> em uma <main class="container mx-auto px-4 py-8">.

Forneça APENAS o código completo.

Acabei de rodar rails generate devise:views. Preciso transformar as telas de autenticação em um produto profissional, aplicando nossas regras de UI/UX (ui_ux.md).

Reescreva o código de dois arquivos usando Tailwind CSS:

app/views/devise/sessions/new.html.erb (Login)

app/views/devise/registrations/new.html.erb (Cadastro)

Requisitos de Design para ambos:

O formulário deve ficar centralizado na tela, dentro de um 'Card' branco (bg-white, shadow-xl, rounded-2xl, p-8, max-w-md, w-full).

O fundo da página (que vem do layout) já cuida do espaçamento, então foque no Card.

O título deve ser a cor roxa primária (text-[#391B54], font-bold, text-2xl, centralizado).

Os inputs de texto/email/senha devem ser modernos (bordas arredondadas, foco no roxo secundário focus:border-[#783DBC], focus:ring-[#783DBC]).

O botão principal de 'Entrar' ou 'Cadastrar' deve usar o laranja destaque (bg-[#FF5C13], hover:bg-[#e65311], text-white, w-full, rounded-lg, py-3, font-semibold).

Os links auxiliares ('Esqueceu a senha?', 'Criar conta') devem ficar sutis, usando texto cinza com hover no roxo secundário (hover:text-[#783DBC]).

Forneça apenas o código completo desses dois arquivos.

A Navbar que você gerou não está responsiva (quebra no celular) e o botão 'Sair' usando link_to com turbo_method: :delete está gerando erro de rota no Devise.

Refatore o arquivo app/views/layouts/application.html.erb inteiro:

Responsividade: Crie uma Navbar moderna com o logotipo/nome na esquerda e os links na direita. Em telas pequenas (< md), oculte os links e mostre um ícone de menu hambúrguer (pode usar Alpine.js se estiver configurado, ou apenas as classes de layout flexíveis do Tailwind para garantir que não quebre a tela).

Design V360: Reforce as cores oficiais. Fundo do header em #391B54. Botões de ação primária em laranja #FF5C13.

Correção Crítica (Botão Sair): Substitua o link_to de logout por um <%= button_to "Sair", destroy_user_session_path, method: :delete, class: "..." %>. O button_to é obrigatório para evitar falhas do Turbo.

Me forneça apenas o código atualizado do application.html.erb.

Aplicação construída baseada nos princípios de segurança da OWASP Top 10 e compliance com ISO 27001 (Isolamento de Dados/IDOR prevenido, criptografia de senhas via Devise, e sanitização de parâmetros).

Baseado nas nossas regras de design vamos transformar essa view em uma Landing Page profissional.

Reescreva o arquivo app/views/home/index.html.erb completo com as seguintes regras:

Se o usuário NÃO estiver logado (!user_signed_in?):

Crie uma seção 'Hero' (fundo roxo #391B54, texto branco).

Adicione um título chamativo de impacto (ex: 'Domine sua rotina com a V360 To-Do') e um subtítulo.

Coloque dois botões grandes centralizados: 'Começar Agora' (laranja #FF5C13 apontando para o registro) e 'Já tenho uma conta' (transparente com borda, apontando para o login).

Se o usuário ESTIVER logado (user_signed_in?):

Mantenha um visual limpo e centralizado.

Dê as boas-vindas pelo e-mail (current_user.email).

Substitua o botão de 'Sair' por um botão de Call to Action gigante (laranja #FF5C13): 'Acessar Meu Dashboard', que redireciona para o lists_path.

(Opcional, mas recomendado: Mover o botão de 'Sair' apenas para a Navbar que vamos/já arrumamos, limpando a Home).

Me forneça apenas o código HTML com as classes Tailwind.

Decidi implementar uma feature de Categorias para as tarefas (Item).

Mantendo a disciplina do TDD e Extreme Programming, vamos começar pela Fase Red.

Preciso que você atualize o nosso arquivo de testes spec/requests/items_spec.rb:

No cenário de 'creates an item associated with the list', adicione o campo category: "Trabalho" aos parâmetros do POST.

Adicione um expect para verificar se o Item.last.category é igual a 'Trabalho'.

Crie um cenário novo (ou atualize o do PATCH) para garantir que o usuário consiga atualizar a categoria de um item existente.

Me forneça APENAS o código do bloco describe "POST /lists/:list_id/items" e describe "PATCH /lists/:list_id/items/:id" atualizados. Quero rodar isso e ver o RSpec falhar por falta da coluna no banco

```ruby
describe "POST /lists/:list_id/items" do
  it "creates an item associated with the list and redirects back to the list" do
    user = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )
    list = List.create!(title: "Work Tasks", user: user)

    sign_in user

    expect do
      post list_items_path(list), params: { item: { description: "Finish report", category: "Trabalho", completed: false } }
    end.to change(Item, :count).by(1)

    expect(response).to have_http_status(:found)
    expect(response).to redirect_to(list_path(list))

    item = Item.last
    expect(item.list).to eq(list)
    expect(item.description).to eq("Finish report")
    expect(item.category).to eq("Trabalho")
    expect(item.completed).to eq(false)
  end

  it "returns not_found when the user tries to add an item to another user's list" do
    owner = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )
    hacker = User.create!(
      email: "hacker@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )
    foreign_list = List.create!(title: "Private List", user: owner)

    sign_in hacker

    expect do
      post list_items_path(foreign_list), params: { item: { description: "Intrusion attempt", category: "Trabalho", completed: false } }
    end.not_to change(Item, :count)

    expect(response).to have_http_status(:not_found)
  end
end

describe "PATCH /lists/:list_id/items/:id" do
  it "toggles the item completed status and updates the category, redirecting back to the list" do
    user = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )
    list = List.create!(title: "Work Tasks", user: user)
    item = Item.create!(description: "Finish report", category: "Pessoal", completed: false, list: list)

    sign_in user

    patch list_item_path(list, item), params: { item: { category: "Trabalho" } }

    expect(response).to have_http_status(:found)
    expect(response).to redirect_to(list_path(list))
    expect(item.reload.completed).to eq(true)
    expect(item.category).to eq("Trabalho")
  end

  it "returns not_found when the user tries to alter an item from another user's list" do
    owner = User.create!(
      email: "owner@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )
    hacker = User.create!(
      email: "hacker@example.com",
      password: "SecurePass123!",
      password_confirmation: "SecurePass123!"
    )
    foreign_list = List.create!(title: "Private List", user: owner)
    foreign_item = Item.create!(description: "Top secret task", category: "Privado", completed: false, list: foreign_list)

    sign_in hacker

    patch list_item_path(foreign_list, foreign_item), params: { item: { category: "Invasao" } }

    expect(response).to have_http_status(:not_found)
    expect(foreign_item.reload.completed).to eq(false)
    expect(foreign_item.category).to eq("Privado")
  end
end
```

O teste falhou por falta do atributo no banco. Acabei de rodar a migração AddCategoryToItems.

Vamos para a Fase Green e atualização da UI:

No app/controllers/items_controller.rb:

Adicione :category à lista permitida nos item_params.

Atualize a action update. Se o params[:item] estiver presente e contiver a chave :category, atualize o item com esses parâmetros (como o teste espera). Caso contrário, mantenha o comportamento original de apenas alternar o status completed: !@item.completed.

No app/views/items/_form.html.erb:

Adicione um novo campo (pode ser um text_field ou select simples) para a Categoria, mantendo o padrão de design Tailwind que já criamos.

No app/views/items/_item.html.erb:

Se o item.category estiver presente (.present?), renderize uma pequena 'badge' ou etiqueta ao lado da descrição da tarefa (ex: fundo roxo claro #783DBC, texto branco em tamanho pequeno text-xs, com px-2 py-1 rounded-full).

Me forneça APENAS o código atualizado do ItemsController e das duas partials (_form.html.erb e _item.html.erb).


```ruby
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
```

```erb
<%# app/views/items/_form.html.erb %>
<%= turbo_frame_tag "new_item_form" do %>
  <%= form_with(model: [list, item], class: "mt-6 space-y-4") do |form| %>
    <% if item.errors.any? %>
      <div class="rounded-2xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700">
        <ul class="space-y-1">
          <% item.errors.full_messages.each do |message| %>
            <li><%= message %></li>
          <% end %>
        </ul>
      </div>
    <% end %>

    <div>
      <%= form.label :description, "Descricao", class: "mb-2 block text-sm font-semibold text-[#391B54]" %>
      <%= form.text_field :description,
                          placeholder: "Ex: Revisar proposta comercial",
                          class: "block w-full rounded-2xl border border-[#783DBC]/20 bg-white px-4 py-3 text-slate-900 shadow-sm outline-none transition focus:border-[#783DBC] focus:ring-2 focus:ring-[#783DBC]/20" %>
    </div>

    <div>
      <%= form.label :category, "Categoria", class: "mb-2 block text-sm font-semibold text-[#391B54]" %>
      <%= form.text_field :category,
                          placeholder: "Ex: Trabalho, Estudos, Pessoal",
                          class: "block w-full rounded-2xl border border-[#783DBC]/20 bg-white px-4 py-3 text-slate-900 shadow-sm outline-none transition focus:border-[#783DBC] focus:ring-2 focus:ring-[#783DBC]/20" %>
    </div>

    <%= form.submit "Adicionar tarefa",
                    class: "inline-flex w-full items-center justify-center rounded-2xl bg-[#FF5C13] px-4 py-3 text-sm font-semibold text-white transition hover:bg-[#e65311]" %>
  <% end %>
<% end %>
```

```erb
<%# app/views/items/_item.html.erb %>
<div id="<%= dom_id(item) %>" class="flex items-center justify-between rounded-2xl border border-slate-200 bg-white p-4 shadow-sm">
  <div class="flex items-center gap-3">
    <%= button_to list_item_path(item.list, item),
                  method: :patch,
                  class: "inline-flex h-10 w-10 items-center justify-center rounded-full border transition #{item.completed? ? 'border-[#FF5C13] bg-[#FF5C13] text-white hover:bg-[#e65311]' : 'border-[#783DBC]/30 bg-[#f8f3fc] text-[#391B54] hover:border-[#783DBC]'}" do %>
      <span class="text-sm font-bold"><%= item.completed? ? "OK" : "?" %></span>
    <% end %>

    <div>
      <div class="flex flex-wrap items-center gap-2">
        <p class="text-base font-semibold <%= item.completed? ? 'text-slate-400 line-through' : 'text-slate-800' %>">
          <%= item.description %>
        </p>

        <% if item.category.present? %>
          <span class="rounded-full bg-[#783DBC] px-2 py-1 text-xs font-semibold text-white">
            <%= item.category %>
          </span>
        <% end %>
      </div>

      <p class="mt-1 text-xs font-medium uppercase tracking-wide <%= item.completed? ? 'text-emerald-600' : 'text-amber-600' %>">
        <%= item.completed? ? "Concluida" : "Pendente" %>
      </p>
    </div>
  </div>

  <%= button_to "Excluir",
                list_item_path(item.list, item),
                method: :delete,
                class: "inline-flex items-center rounded-xl bg-[#FF5C13] px-4 py-2 text-sm font-semibold text-white transition hover:bg-[#e65311]" %>
</div>
```

A feature de Categorias está funcionando e testada perfeitamente.

Agora, vamos implementar a funcionalidade de Exportação para CSV das tarefas de uma lista.

Me forneça os seguintes códigos atualizados:

Model (app/models/list.rb): >    - Adicione require 'csv' no topo do arquivo (ou dentro do método).

Crie um método de instância to_csv. Ele deve gerar um CSV com os cabeçalhos ['ID', 'Descrição', 'Categoria', 'Concluída?', 'Criada em'] e iterar sobre os items da lista para preencher as linhas.

Controller (app/controllers/lists_controller.rb): >    - Na action show, use um bloco respond_to para lidar com format.html (comportamento padrão) e format.csv.

No format.csv, use send_data @list.to_csv, filename: "lista-#{@list.id}-#{Date.today}.csv".

View (app/views/lists/show.html.erb): >    - No cabeçalho da página (onde fica o título da lista), adicione um botão elegante 'Exportar CSV' alinhado à direita. Use link_to "Exportar CSV", list_path(@list, format: :csv) com classes do Tailwind (fundo branco, borda no laranja #FF5C13, texto no laranja #FF5C13, hover com fundo laranja e texto branco).

Teste (spec/requests/lists_spec.rb): >    - Adicione um bloco it dentro do describe "GET /lists/:id" (ou crie esse describe se não existir) para testar se um usuário autenticado consegue baixar o CSV (get list_path(list, format: :csv)). O teste deve esperar status 200 e verificar se response.body inclui a descrição de uma tarefa que pertence à lista.

Me forneça apenas o código desses 4 arquivos.

```ruby
# app/models/list.rb
require "csv"

class List < ApplicationRecord
  belongs_to :user

  has_many :items, dependent: :destroy

  validates :title, presence: true

  def to_csv
    CSV.generate(headers: true) do |csv|
      csv << ["ID", "Descrição", "Categoria", "Concluída?", "Criada em"]

      items.find_each do |item|
        csv << [
          item.id,
          item.description,
          item.category,
          item.completed ? "Sim" : "Não",
          item.created_at
        ]
      end
    end
  end
end
```

```ruby
# app/controllers/lists_controller.rb
class ListsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_list, only: %i[show edit update destroy]

  def index
    @lists = current_user.lists
  end

  def show
    @item = @list.items.build
    @items = @list.items.order(created_at: :desc)

    respond_to do |format|
      format.html
      format.csv do
        send_data @list.to_csv,
                  filename: "lista-#{@list.id}-#{Date.today}.csv",
                  type: "text/csv"
      end
    end
  end

  def new
    @list = current_user.lists.build
  end

  def create
    @list = current_user.lists.build(list_params)

    if @list.save
      redirect_to lists_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @list.update(list_params)
      redirect_to lists_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @list.destroy
    redirect_to lists_path
  end

  private

  def set_list
    @list = current_user.lists.find(params[:id])
  end

  def list_params
    params.require(:list).permit(:title)
  end
end
```

```erb
<%# app/views/lists/show.html.erb %>
<div class="min-h-screen bg-gradient-to-br from-[#f6f1fb] via-white to-[#fff4ed]">
  <div class="mx-auto max-w-5xl px-6 py-10">
    <div class="overflow-hidden rounded-3xl shadow-xl ring-1 ring-black/5">
      <div class="bg-[#391B54] px-8 py-8 text-white">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
          <div>
            <p class="text-sm font-semibold uppercase tracking-[0.2em] text-[#DDD639]">V360 To-Do</p>
            <h1 class="mt-2 text-3xl font-bold"><%= @list.title %></h1>
            <p class="mt-2 text-sm text-white/80">
              Gerencie suas tarefas sem recarregar a pagina.
            </p>
          </div>

          <div class="flex flex-col gap-3 sm:flex-row">
            <%= link_to "Exportar CSV",
                        list_path(@list, format: :csv),
                        class: "inline-flex items-center justify-center rounded-xl border border-[#FF5C13] bg-white px-4 py-2 text-sm font-semibold text-[#FF5C13] transition hover:bg-[#FF5C13] hover:text-white" %>

            <%= link_to "Voltar para listas",
                        lists_path,
                        class: "inline-flex items-center justify-center rounded-xl border border-white/20 bg-white/10 px-4 py-2 text-sm font-semibold text-white transition hover:bg-white/20" %>
          </div>
        </div>
      </div>

      <div class="grid gap-8 bg-white px-8 py-8 lg:grid-cols-[1.1fr_0.9fr]">
        <section>
          <div class="mb-5 flex items-center justify-between">
            <h2 class="text-xl font-semibold text-[#391B54]">Tarefas</h2>
            <span class="rounded-full bg-[#391B54]/10 px-3 py-1 text-xs font-semibold uppercase tracking-wide text-[#391B54]">
              <%= pluralize(@items.count, "item") %>
            </span>
          </div>

          <div id="items" class="space-y-4">
            <% if @items.any? %>
              <%= render @items %>
            <% else %>
              <div class="rounded-2xl border border-dashed border-[#783DBC]/30 bg-[#f8f3fc] px-6 py-10 text-center">
                <p class="text-sm font-medium text-[#391B54]">Nenhuma tarefa cadastrada ainda.</p>
                <p class="mt-2 text-sm text-slate-500">Adicione a primeira tarefa usando o formulario ao lado.</p>
              </div>
            <% end %>
          </div>
        </section>

        <section>
          <div class="rounded-3xl bg-[#fff7f3] p-6 shadow-md ring-1 ring-[#FF5C13]/10">
            <h2 class="text-xl font-semibold text-[#391B54]">Nova tarefa</h2>
            <p class="mt-2 text-sm text-slate-600">Crie itens de forma rapida e acompanhe o progresso em tempo real.</p>

            <%= render "items/form", list: @list, item: @item %>
          </div>
        </section>
      </div>
    </div>
  </div>
</div>
```

```ruby
# spec/requests/lists_spec.rb
require "rails_helper"

RSpec.describe "Lists", type: :request do
  describe "GET /lists" do
    it "redirects unauthenticated users to the sign in page" do
      get lists_path

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "allows an authenticated user to access the index" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get lists_path

      expect(response).to have_http_status(:ok)
    end

    it "shows only the authenticated user's lists" do
      user_a = User.create!(
        email: "usera@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      user_b = User.create!(
        email: "userb@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list_a = List.create!(title: "Lista A", user: user_a)
      List.create!(title: "Lista B", user: user_b)

      sign_in user_a

      get lists_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(list_a.title)
      expect(response.body).not_to include("Lista B")
    end
  end

  describe "GET /lists/:id" do
    it "allows an authenticated user to download the list items as CSV" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista CSV", user: user)
      Item.create!(description: "Tarefa exportada", category: "Trabalho", completed: false, list: list)

      sign_in user

      get list_path(list, format: :csv)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Tarefa exportada")
    end
  end

  describe "GET /lists/new" do
    it "renders the new list form for authenticated users" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      get new_list_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /lists" do
    it "creates a list associated with the current_user and redirects to index with valid params" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      expect do
        post lists_path, params: { list: { title: "Nova Lista" } }
      end.to change(List, :count).by(1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
      expect(List.last.user).to eq(user)
      expect(List.last.title).to eq("Nova Lista")
    end

    it "does not create a list and re-renders the form with status unprocessable_entity for invalid params" do
      user = User.create!(
        email: "user@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      sign_in user

      expect do
        post lists_path, params: { list: { title: "" } }
      end.not_to change(List, :count)

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /lists/:id/edit" do
    it "allows the owner to access the edit page" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista do Dono", user: user)

      sign_in user

      get edit_list_path(list)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Lista do Dono")
    end

    it "raises ActiveRecord::RecordNotFound when a different user tries to access edit" do
      owner = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      hacker = User.create!(
        email: "hacker@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista Privada", user: owner)

      sign_in hacker

      expect do
        get edit_list_path(list)
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe "PATCH /lists/:id" do
    it "allows the owner to update the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Titulo Antigo", user: user)

      sign_in user

      patch list_path(list), params: { list: { title: "Titulo Atualizado" } }

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
      expect(list.reload.title).to eq("Titulo Atualizado")
    end

    it "raises ActiveRecord::RecordNotFound when a different user tries to update the list" do
      owner = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      hacker = User.create!(
        email: "hacker@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista Privada", user: owner)

      sign_in hacker

      expect do
        patch list_path(list), params: { list: { title: "Tentativa de Invasao" } }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe "DELETE /lists/:id" do
    it "allows the owner to destroy the list" do
      user = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista para Excluir", user: user)

      sign_in user

      expect do
        delete list_path(list)
      end.to change(List, :count).by(-1)

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(lists_path)
    end

    it "raises ActiveRecord::RecordNotFound when a different user tries to destroy the list" do
      owner = User.create!(
        email: "owner@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      hacker = User.create!(
        email: "hacker@example.com",
        password: "SecurePass123!",
        password_confirmation: "SecurePass123!"
      )

      list = List.create!(title: "Lista Privada", user: owner)

      sign_in hacker

      expect do
        delete list_path(list)
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end
end
```


Nosso código está finalizado. Atuando como um Tech Lead, reescreva completamente o arquivo README.md na raiz do projeto.

A documentação deve ser altamente profissional, focada para os avaliadores da V360, contendo:

Título e Descrição: Nome do projeto e um resumo impactante (To-Do List reativa e segura).

Stack Tecnológica: Ruby on Rails 8, PostgreSQL/SQLite, Tailwind CSS, Hotwire (Turbo/Stimulus), RSpec, Devise.

Arquitetura e Decisões de Negócio: Destaque o uso de Extreme Programming (TDD/Small Releases), desenvolvimento guiado por IA (AI-Assisted Coding), e a identidade visual baseada no Brand Book da V360.

Segurança (O Ponto Forte): Crie uma seção dedicada explicando como prevenimos vulnerabilidades do OWASP Top 10, especificamente a prevenção de IDOR (Insecure Direct Object Reference) nos controllers usando o escopo do current_user, garantindo o isolamento de dados entre clientes (mentalidade de compliance).

Features Extras: Destaque a reatividade como SPA (sem reload), as tags de categorias e a exportação nativa para CSV.

Instruções de Instalação e Testes: Como rodar o ./bin/dev e como rodar a suíte rspec.

Me forneça o Markdown completo e bem formatado


Recebemos feedback de UX para melhorar o Dashboard principal (app/views/lists/index.html.erb).
Preciso que você reescreva a iteração dos cards de lista (@lists.each) com as seguintes regras de UI/UX:

Card Inteiro Clicável: O card principal deve ter a classe relative. O link do título da lista (link_to list.title, list_path(list)) deve ganhar a classe after:absolute after:inset-0 para cobrir o card todo.

Z-Index nos Botões: Para que os botões de Editar e Excluir continuem funcionando, adicione neles as classes relative z-10.

Preview de Itens: Logo abaixo do título da lista, adicione uma div de preview. Faça um loop buscando no máximo 3 itens dessa lista (list.items.limit(3)). Exiba-os com texto pequeno (text-sm text-slate-500 truncate). Coloque uma bolinha sutil ao lado de cada um. Se a lista tiver mais de 3 itens, exiba um texto '+ X outras tarefas' embaixo.

Me forneça apenas o trecho de código atualizado do loop de @lists no index.html.erb.

O ícone de '?' para tarefas pendentes está confuso. Vamos refatorar o visual do botão de alternar status no arquivo app/views/items/_item.html.erb.

Altere o button_to do status da seguinte forma:

Remova o texto ? e OK.

Se a tarefa estiver concluída (item.completed?), mostre um ícone SVG de 'Check' (✓) simples e elegante dentro do botão (fundo laranja #FF5C13, texto branco).

Se a tarefa for pendente, o botão deve ser apenas um círculo vazio (fundo transparente, borda cinza ou roxa clara), sem texto ou ícone dentro.

Me forneça apenas o código atualizado do arquivo _item.html.erb


Temos dois problemas de fluidez de SPA nos formulários de Listas e Itens: recarregamentos visíveis e campos que continuam preenchidos quando o usuário clica em 'Voltar' no navegador (bfcache do Turbo).

Preciso que você aplique estas correções:

No arquivo app/views/items/_form.html.erb: Adicione autocomplete: "off" no campo de texto (description). Certifique-se de que o form está envelopado no turbo_frame_tag "new_item_form".

No arquivo app/views/lists/_form.html.erb e app/views/lists/new.html.erb: Adicione autocomplete: "off" no campo de título.

No arquivo app/controllers/items_controller.rb: Na action create, quando a tarefa for salva com sucesso (if @item.save), o bloco format.turbo_stream DEVE substituir o formulário atual por um form novo e vazio (Item.new), para limpar o input de texto sem recarregar a página. Verifique se o código já faz isso e corrija se necessário.

Me forneça os códigos ajustados dessas views e a action create do controller.

Tivemos dois efeitos colaterais com as últimas mudanças de UI na nossa To-Do List em Rails 8 com Tailwind:

Bug do Clique Interceptado: No arquivo app/views/lists/index.html.erb, o botão de 'Excluir' e o link de 'Editar' no card da Lista não são mais clicáveis (o clique abre a lista). O pseudo-elemento after:absolute do título está cobrindo eles. Para corrigir isso, adicione a classe relative z-10 na div que envolve esses botões de ação (ou use form_class: "relative z-10" diretamente no button_to de exclusão, e class: "relative z-10 ..." no link_to de edição).

Bug do Cache na Categoria: No formulário de nova tarefa (app/views/items/_form.html.erb), o campo de 'Categoria' continua sendo repreenchido ao usar o botão de voltar do navegador. Adicione autocomplete: "off" no input da categoria também.

Me forneça apenas os trechos corrigidos do app/views/lists/index.html.erb (focando nos botões de ação do card) e do app/views/items/_form.html.erb

Preciso expandir o modelo Item da nossa To-Do List em Rails 8. Atualmente ele só tem description e category. Quero adicionar title (string) e due_date (datetime).

Me dê o comando exato do rails generate migration para adicionar esses dois campos na tabela items.

Atualize o app/controllers/items_controller.rb para permitir esses novos campos no strong parameters (método item_params).

Atualize o arquivo app/views/items/_form.html.erb (que usa Tailwind CSS) para incluir os inputs de title (obrigatório), e due_date (campo de data/hora), além de manter a description como um text_area (opcional).

Adicione a validação de presença para o title no app/models/item.rb

Preciso melhorar a ordenação das tarefas. As tarefas concluídas (completed: true) devem sempre ir para o final da lista, enquanto as pendentes ficam no topo, ordenadas da mais nova para a mais antiga.

Modifique o controller ou o model List para garantir que list.items sempre venha ordenado dessa forma (ex: order(completed: :asc, created_at: :desc)).

Para manter a fluidez de SPA com o Turbo, quando eu marcar uma tarefa como concluída ou pendente no ItemsController (action update), o turbo_stream não deve apenas dar o 'replace' na tarefa, ele precisa reordenar visualmente a lista na tela. Me mostre como fazer o turbo_stream remover o item da posição atual e anexá-lo (append ou prepend) na lista usando o Hotwire para criar esse efeito de mover para baixo/cima.

Preciso aplicar limites de caracteres no back-end e front-end para as tarefas, além de melhorar o espaçamento visual entre os cards.

Back-end (app/models/item.rb): Adicione a validação de tamanho (length) com máximo de 15 caracteres para o title e 30 caracteres para a description.

Front-end (app/views/items/_form.html.erb): Adicione o atributo HTML maxlength nos campos de input do title (60) e description (255) para travar a digitação do usuário no limite correto.

Espaçamento (app/views/lists/show.html.erb): A div container que envolve a listagem das tarefas (geralmente <div id="items"> ou similar) precisa de um espaçamento vertical. Adicione as classes do Tailwind flex flex-col gap-4 ou space-y-4 nela para separar os cards.

Me forneça os trechos atualizados desses três arquivos.
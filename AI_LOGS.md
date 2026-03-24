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
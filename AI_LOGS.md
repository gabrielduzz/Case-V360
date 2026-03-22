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


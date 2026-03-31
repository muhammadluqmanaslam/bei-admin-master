  Rails.application.routes.draw do

    resources :employee_messages
    get '/employee_message_modal', to: 'employee_messages#employee_message_modal'
    get '/find_bei_employee_messages',to: 'employee_messages#find_bei_employees'
    get '/find_employee_messages_for_task',to: 'employee_messages#find_employee_messages_for_task'

  resources :tasks do
    member do
      get '/data_show', to: 'tasks#task_data_show', as: :data_show
    end
  end
  get '/track_history', to: 'tasks#track_history', as: :track_history
  get '/history_log', to: 'tasks#history_log', as: :history_log

  resources :blast_emails
  resources :employee_notes
  get '/employee_note_modal', to: 'employee_notes#employee_note_modal'
  get '/edit_employee_note', to: 'empoyee_notes#edit_employee_note'
  resources :project_tasks do
    member do
      get '/find', to: 'project_tasks#find_template_task_group', as: :project_task_group_find
      get '/find_master_task_group', to: 'project_tasks#find_master_template_task_group'
      get '/sort/:old/:new/', to: "project_tasks#sort", as: :project_task_sort
      get '/master_task_sort/:old/:new/', to: "project_tasks#master_task_sort", as: :master_task_sort
      get '/find_task', to: 'project_tasks#find_tasks'
      get '/find_workqueue', to: 'project_tasks#find_workqueue'
    end
  end
    get '/master_task_show/:id', to: 'project_tasks#master_task_show', as: :master_task_show
    get '/reports-workqueue', to: 'project_tasks#reports_workqueue'
    post '/confirmation_type', to: "project_tasks#confirmation_type"
    get '/dashboard', to: "project_tasks#master_template", as: :master_template
    get '/master_tasks',to: "project_tasks#master_task_index",as: :master_tasks
    get '/master_tasks/new',to: "project_tasks#master_task_new",as: :new_master_task
    post '/master_tasks',to: "project_tasks#create_master_task"
    get 'master_tasks/:id/edit',to: "project_tasks#master_task_edit",as: :edit_master_task
    patch 'master_tasks/:id',to: "project_tasks#master_task_update",as: :master_task
    delete 'master_tasks/:id',to: "project_tasks#master_task_destroy",as: :master_task_delete
    get 'master_task/:id/find_template_task_group',to: "project_tasks#find_task_group"

  resources :project_task_groups
    get '/project_task_group_sort/:old/:new', to: "project_task_groups#sort", as: :template_task_group_sort
    get '/master_task_group_sort/:old/:new', to: "project_task_groups#master_task_group_sort", as: :master_task_group_sort
    get '/master_task_groups',to: "project_task_groups#master_task_group_index",as: :master_task_groups
    get '/master_task_groups/new',to: "project_task_groups#master_task_group_new",as: :new_master_task_group
    post '/master_task_groups',to: "project_task_groups#master_task_group_create"
    get 'master_task_groups/:id/edit',to: "project_task_groups#master_task_group_edit",as: :edit_master_task_group
    patch 'master_task_groups/:id',to: "project_task_groups#master_task_group_update",as: :master_task_group
    delete 'master_task_groups/:id',to: "project_task_groups#master_task_group_destroy",as: :master_task_group_delete
    get '/master_task_group_show/:id',to: 'project_task_groups#master_task_group_show',as: :master_task_group_show


  resources :categories do
    member do
      get 'find_category_name', to: "sub_categories#find_category_name", as: :master_find_category_name
    end
  end

  resources :sub_categories do
    member do
      get '/selected_category',to: "sub_categories#find_selected_category"
    end
  end

  resources :plans
    get '/export_plans', to: 'plans#find_plans_for_export'

  resources :employee_notes
  resources :bei_contacts
    get '/export_contacts', to: 'bei_contacts#find_contacts_for_export'

  resources :bei_employees
  resources :clients
    get '/export_clients', to: 'clients#find_clients_for_export'

  resources :secure_files
  resources :project_templates
    get '/export_template', to: 'project_templates#find_templates_for_export'

  resources :projects do
    member do
      get '/project_find', to: 'projects#find_project_types', as: :project_find
      get '/project_task_show', to: 'projects#show_template_tasks', as: :show_template_task
      get '/project_task_sort/:old/:new', to: "projects#project_task_sort"
      get '/project_task_group_sort/:old/:new', to: "projects#project_task_group_sort"
      get '/project_template_task_group_sort/:old/:new', to: "projects#project_template_task_group_sort"
    end
  end
  get '/export_projects', to: 'projects#find_projects_for_export'
  get 'bulk_creation', to: 'projects#bulk_project'
  post 'bulk_creation', to: 'projects#bulk_project_creation'
  get 'bulk_mail', to: 'projects#bulk_mail'
  get 'bulk_mail_process', to: 'projects#bulk_mail_process'
  get 'projects_for_clients', to: 'projects#projects_for_clients'

  resources :tasks
    get '/find_client_tasks/:id',to: 'tasks#find_client_tasks'

  resources :documents

	resources :approvals
  resources :roles
  resources :rights

  devise_for :users
    get 'users/sign_in', to: 'user/sessions#destroy'
    get 'users/change_password', to: 'users#change_password'
    put 'users/update_password', to: 'users#update_password'

  authenticate :user do
    mount PgHero::Engine, at: '/pghero'
    mount Sidekiq::Web, at: '/sidekiq'
  end

  resources :users
    get '/get_users/:index',to: 'users#get_users',as: :get_users

  resources :distribution
  root to: 'home#index'
  get 'dashboard/:number', to: 'home#internal_dashboard'
  #get 'dashboard',to: 'dashboard#internal_dashboard'

  post 'import_file' => 'employees#import_store'

  resources :contact_numbers
  resources :generals
  resources :addresses
  resources :companies
  resources :principals
  resources :businesses
  resources :families
  resources :contacts
    get 'save_contact', to: 'contacts#is_completed'
    get 'view_requests',to: 'contacts#contact_change_request_index'

  resources :questionaire_answers
    get 'client_questions/:id/edit',to: 'questionaire_answers#edit_plan',as: :edit_client_plan
    patch 'client_questions/:id',to: 'questionaire_answers#update_plan',as: :plans_update
    get '5500/:id/edit',to: 'questionaire_answers#edit_5500',as: :edit_fifty_five_hundred
    patch '5500/:id',to: 'questionaire_answers#update_5500',as: :fifty_five_hundred_update

  	get 'client_questions_new',to: 'questionaire_answers#new'
    post 'plans_create',to: 'questionaire_answers#create_plan'
    get '5500_new',to: 'questionaire_answers#fifty_five_hundred_new',as: :fifty_five_hundred_new
    post '5500_create',to: 'questionaire_answers#create_fifty_five_hundred'

  resources :question_types
  resources :employees
    get 'save_employee', to: 'employees#save_employee'

  resources :notes
end

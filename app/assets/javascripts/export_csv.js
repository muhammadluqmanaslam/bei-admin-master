$('#export-client').on('click', function () {
  export_client_with_filter();
})

$('#export-plan').on('click', function () {
  export_plan_with_filter();
})

$('#export-template').on('click', function () {
  export_template_with_filter();
})

$('#export-project').on('click', function () {
  export_projects_with_filter();
})

$('#export-contact').on('click', function () {
  export_contacts_with_filter();
})

function export_projects_with_filter(){
  var project_filter = [];
  $('.search-bar').children('input').each(function () {
    project_filter.push(this.value);
  })
  debugger;
  $.ajax({
    url: '/export_projects',
    type: "GET",
    dataType: "json",
    data: {project_filter: project_filter },
    success: function (response) {
      var csv_header =  ["Project Id", "Project Name", "Project Template Id", "Project Template Name", "Client Id", "Client Name", "Plan Id", "Legal Plan Name", "Start Date", "End Date", "Project Type", "Ready For Client", "Created At", "Updated At"]
      var csv_string = csv_header.join(',') + '\n';
      var response_headers =  ["project_id", "project_name", "project_template_id", "project_template_name", "client_id", "client_name", "plan_id", "legal_plan_name", "start_date", "end_date", "project_type", "ready_for_client", "created_at", "updated_at"]
      csv_string = generate_csv_string(response_headers, csv_string, response)
      export_csv(csv_string, 'Projects.csv');
    }
  })
}

function export_contacts_with_filter(){
  var contact_filter = [];
  $('.search-bar').children('input').each(function () {
    contact_filter.push(this.value);
  })
  $.ajax({
    url: '/export_contacts',
    type: "GET",
    dataType: "json",
    data: { contact_filter: contact_filter },
    success: function (response) {
      var csv_header =  ["BEI Contact Id", "Client Id", "Client Name", "Prefix Id", "Prefix", "First Name", "Middle Initial", "Last Name", "Suffix Id", "Suffix", "Salutation", "Email", "Profession Id", "Profession", "Communication List", "Main Contact", "Created At", "Updated At"]
      var csv_string = csv_header.join(',') + '\n';
      var response_headers =  ["bei_contact_id", "client_id", "client_name", "prefix_id", "prefix_name", "first_name", "middle_initial", "last_name", "suffix_id", "suffix_name", "salutation", "email", "profession_id", "profession_name", "communication_list", "main_contact", "created_at", "updated_at"]
      csv_string = generate_csv_string(response_headers, csv_string, response)
      export_csv(csv_string, 'BEI_Contacts.csv');
    }
  })
}

function export_template_with_filter() {
  var template_filter = [];
  $('.search-bar').children('input').each(function () {
    template_filter.push(this.value);
  })
  template_filter.push($('#formfilter').val())
  $.ajax({
    url: '/export_template',
    type: "GET",
    dataType: "json",
    data: { template_filter: template_filter },
    success: function (response) {
      var csv_header =  ["Project Template ID", "Project Template Name", "Description", "Project Type Mappings", "Project Type Id", "Project Type Name", "Editable", "Include Census", "Data Collection Task Group", "Is Root", "Active", "Created At", "Updated At"]
      var csv_string = csv_header.join(',') + '\n';
      var response_headers = ["project_template_id", "project_template_name", "description", "project_type_mapping", "project_type_id", "project_type_name", "editable", "include_census", "data_collection_task_group", "is_root", "active", "created_at", "updated_at"]
      csv_string = generate_csv_string(response_headers, csv_string, response);
      export_csv(csv_string, 'Project Templates.csv');
    }
  })
}

function export_plan_with_filter() {
  var plan_filter = [];
  $('.search-bar').children('input').each(function () {
    plan_filter.push(this.value);
  })
  $.ajax({
    url: '/export_plans',
    type: "GET",
    dataType: "json",
    data: { plan_filter: plan_filter },
    success: function (response) {
      var csv_header =  ["Plan_Id", "Client Id", "Client Name", "Legal Plan Name", "Plan Type Id", "Plan Type", "Effective Date Of Service", "Plan End", "Admin Type Id", "Admin Type", "Irs Plan Number", "Software Plan Id", "Trust Id", "Investment Provider", "Plan Status Id", "Plan Status", "Created At", "Updated At"]
      var csv_string = csv_header.join(',') + '\n';
      var response_headers =  ["plan_id", "client_id", "client_name", "legal_plan_name", "plan_type_id", "plan_type", "effective_date_of_service", "plan_end", "admin_type_id", "admin_type", "irs_plan_number", "software_plan_id", "trust_id", "investment_provider", "plan_status_id", "plan_status", "created_at", "updated_at"]
      csv_string = generate_csv_string(response_headers, csv_string, response)
      export_csv(csv_string, 'Plans.csv');
    }
  })
}

function export_client_with_filter() {
  var client_filter = [];
  $('.search-bar').children('input').each(function () {
    client_filter.push(this.value);
  })
  $.ajax({
    url: '/export_clients',
    type: "GET",
    dataType: "json",
    data: { client_filter: client_filter },
    success: function (response) {
      var csv_header = ["Client Id", "Client Name", "Status Id", "Status Name", "Category Id", "Category Name", "Search Text", "Submitted On", "Email", "Created At", "Updated At"]
      var csv_string = csv_header.join(',') + '\n';
      var response_headers = ["client_id", "client_name", "status_id", "status", "category_id", "category_name", "search_text", "submitted_on", "email", "created_at", "updated_at"]
      csv_string = generate_csv_string(response_headers, csv_string, response)
      export_csv(csv_string, 'Clients.csv');
    }
  })
}

function generate_csv_string(response_headers, csv_string, response)
{
  for (var i = 0; i < response.length; i++) {
    counter = 0;
    for (var header of response_headers) {
      if (counter > 0)
        csv_string += ',';
      csv_string += response[i][header]
      counter++;
    }
    csv_string += '\n';
  }
  return csv_string;
}

function export_csv(csv, name) {
  var hiddenElement = document.createElement('a');
  hiddenElement.href = 'data:text/csv;charset=utf-8,' + encodeURIComponent(csv);
  hiddenElement.target = '_self';
  hiddenElement.download = name;
  document.body.appendChild(hiddenElement);
  hiddenElement.click();
}

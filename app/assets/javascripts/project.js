$("#project_project_type").change(function (event) {
	var a = $("#project_project_type").val();
	var id = parseInt(a)
	$.ajax({
		url: `/projects/${id}/project_find/`,
		type: "GET",
		dataType: "json",
		success: function (response) {
			$("#project_project_template_id").text('<option>-----------Select Project Type First-----------</option>');
			$("#project_project_template_id").append('<option>-- Select One --</option>')
			for (var i = 0; i < response.length; i++) {
				$("#project_project_template_id").append('<option value="' + response[i]["id"] + '">' + response[i]["name"] + '</option>');
			}
		}
	})
});

$("#project_task_project_template_id").change(function (event) {
	var a = $("#project_task_project_template_id").val();
	var id = parseInt(a)
	var flag = true;
	flag = window.location.pathname.substring(0, 8) == "/project"
	var task_url = "";
	if (flag)
		task_url = `/project_tasks/${id}/find`
	else
		task_url = `/project_tasks/${id}/find_master_task_group`
	$.ajax({
		url: task_url,
		type: "GET",
		dataType: "json",
		success: function (response) {
			$("#project_task_project_task_group_id").text('<option>-----------Select Project Type First-----------</option>');
			$("#project_task_project_task_group_id").append('<option>-- Select One --</option>')
			for (var i = 0; i < response.length; i++) {
				var option = $("#project_task_project_task_group_id");
				$("#project_task_project_task_group_id").append('<option value="' + response[i]["id"] + '">' + response[i]["name"] + '</option>');
			}
		}
	})
});

$(document).ready((function () {
	if ($(".task-sortable")[0]) {
		task_sorting()
	}
}));

$(document).ready((function () {
	if ($(".task-group-sortable")[0]) {
		task_group_sorting();
	}
}));

function task_sorting() {
	var id, e2;
	if (window.location.pathname == "/master_tasks") {
		id = -1;
		e2 = $('#master-task-sortable');
	}
	else {
		e2 = $('#project-project-task-sortable');
		id = window.location.pathname.match((/(\d+)/))[0]
	}
	if (e2) {
		var project_task_sortable = Sortable.create(e2[0], {
			onUpdate: function (/**Event*/ evt) {
				var url;
				url = `/projects/${id}/project_task_sort/${evt.oldIndex}/${evt.newIndex}`;
				$.ajax({
					url: url,
					type: "GET",
					success: function (response) { }
				})
			},
		});
	}
}

function task_group_sorting() {
	var id;
	var e2, task_url;
	var group_present = true
	if (window.location.pathname.includes("/projects")) {
		e2 = $('#project-project-task-group-sortable');
		id = window.location.pathname.replace(/^\D+/g, '')
		group_present = false
		task_url = '/projects/' + id + '/project_task_group_sort/'
	}
	else if (window.location.pathname.includes("/master_task_groups")) {
		e2 = $('#master_task_group_sortable');
		id = -1
		task_url = '/projects/' + id + '/project_task_group_sort/'
	}
	else {
		e2 = $('#project_template_project_task_group_sortable');
		id = window.location.pathname.replace(/^\D+/g, '')
		task_url = '/projects/' + id + '/project_template_task_group_sort/'
	}
	if (e2)
		var master_task_sortable = Sortable.create(e2[0], {
			onUpdate: function (/**Event*/ evt) {
				$.ajax({
					url: `${task_url}` + `${evt.oldIndex}/${evt.newIndex}`,
					type: "GET",
					data: { group_present: group_present },
				})
			},
		});
}

$('input[type="file"]').change(function (e) {
	var fileName = e.target.files[0].name;
	$('.custom-file-label').html(fileName);
});

function my_confirmation_function() {
	// ExportToTable();
	debugger;
	var project_type = $('#project_project_type').val();
	var project_template = $('#project_project_template_id').val();
	var start_date = $('#project_start_date').val();
	var end_date = $('#project_end_date').val();
	$.ajax({
		url: `/bulk_creation`,
		type: "GET",
		dataType: "json",
		data: { project_type: project_type, project_template: project_template },
		success: function (response) {
			debugger;
		}
	})
}

$('#project_project_type, #project_project_template_id, #project_file').on('change', function () {
	if (this.id == "project_file") {
		$('.custom-file-label').removeClass('border-danger');
	}
	else {
		$(this).removeClass('border-danger');
	}
})

function validation_function() {
	var fileUpload = $("#project_file")[0];
	var project_type = $("#project_project_type option:selected").val();
	var project_template = $("#project_project_template_id option:selected").val();
	var file_extension_check = ['xlsx', 'xls'].includes(fileUpload.value.toLocaleLowerCase().split('.')[1]);

	// custom form validations
	if (project_type == '') {
		$('#project_project_type').addClass('border-danger');
	}
	else {
		$('#project_project_type').removeClass('border-danger');
	}
	if (project_template == '' || project_template == '-- Select One --') {
		$('#project_project_template_id').addClass('border-danger')
	}
	else {
		$('#project_project_template_id').removeClass('border-danger');
	}
	if (!file_extension_check) {
		$('.custom-file-label').addClass('border-danger')
	}
	else {
		$('.custom-file-label').removeClass('border-danger');
	}
	// if all validation are clear
	if (file_extension_check && project_type != '' && !(project_template == '' || project_template == '-- Select One --')) {
		$('#bulkCreationModal').modal('show');
		ExportToTable();
	}

};

$('#validate-fields').on('click', function () {
	validation_function();
});

function ExportToTable() {
	var fileUpload = $("#project_file")[0];

	//Validate whether File is valid Excel file.
	file_extension_check = ['xlsx', 'xls'].includes(fileUpload.value.toLocaleLowerCase().split('.')[1]);
	if (file_extension_check) {
		if (typeof (FileReader) != "undefined") {
			var reader = new FileReader();

			//For Browsers other than IE.
			if (reader.readAsBinaryString) {
				reader.onload = function (e) {
					ProcessExcel(e.target.result);
					$.ajax({
						url: `/bulk_creation`,
						type: "GET",
						dataType: "json",
						data: { plan_ids: plan_ids },
						success: function (response) {
							var plans_count = response[0].plans_count;
							var not_plan_ids = response[0].not_plan_ids;
							$('.bulk-confirmation-count').text(plans_count + " projects will be created. Continue?");
							if (not_plan_ids != '') {
								$('.bulk-confirmation-plan').text("Plan not found on plan id/ids (" + not_plan_ids + ").");
							}
							else {
								$('.bulk-confirmation-plan').text("");
							}
						}
					})
				};
				reader.readAsBinaryString(fileUpload.files[0]);
			} else {
				//For IE Browser.
				reader.onload = function (e) {
					var data = "";
					var bytes = new Uint8Array(e.target.result);
					for (var i = 0; i < bytes.byteLength; i++) {
						data += String.fromCharCode(bytes[i]);
					}
					ProcessExcel(data);
				};
				reader.readAsArrayBuffer(fileUpload.files[0]);
			}
		} else {
			$('.bulk-confirmation-count').text("");
			$('.bulk-confirmation-plan').text("This browser does not support HTML5.");
		}
	} else {
		$('.bulk-confirmation-count').text("");
		$('.bulk-confirmation-plan').text("Please upload an Excel file.");
		reset_form_element($('#project_file'));
	}
}
var plan_ids = []
function reset_form_element(e) {
	e.wrap('<form>').parent('form').trigger('reset');
	e.unwrap();
	$('.custom-file-label').html('Choose file');
}
function ProcessExcel(data) {
	//Read the Excel File data.
	var workbook = XLSX.read(data, {
		type: 'binary'
	});

	//Fetch the name of First Sheet.
	var firstSheet = workbook.SheetNames[0];
	//Read all rows from First Sheet into an JSON array.
	var excelRows = XLSX.utils.sheet_to_row_object_array(workbook.Sheets[firstSheet]);


	//Add the data rows from Excel file.
	if (excelRows[0].Plan_Id == undefined) {
		$('.bulk-confirmation-count').text("");
		$('.bulk-confirmation-plan').text("Please upload a valid Excel file.");
		reset_form_element($('#project_file'));
		plan_ids = []
	}
	else {
		plan_ids = []
		for (var i = 0; i < excelRows.length; i++) {
			plan_ids.push(excelRows[i].Plan_Id);
		}
	}
};

$('#plan_year, .client_radios').on('change', function () {
	var plan_year = $('#plan_year option:selected').val();
	var client_ids = []
	$('.client_boxes').find('input[type=checkbox]').map((item, input) => {
		if (input.checked) {
			client_ids.push(input.id)
		}
	});
	if (client_ids.length > 0){
		$.ajax({
			url: `/projects_for_clients`,
			type: "GET",
			dataType: "json",
			data: { plan_year: plan_year, client_ids: client_ids},
			success: function (response) {
				if (response[0]["projects"].length > 0){
					$('.clients-message').addClass('d-none');
					$('.clients-projects').removeClass('d-none');
					$(".clients-projects-body tr").remove();
					for (var i = 0; i < response[0]["projects"].length; i++) {
						$('.clients-projects-body').append('<tr>' + '<td>'+ '<input type="radio" name="'+ response[0]["projects"][i]["client_name"]+'" data-id="'+ response[0]["projects"][i]["client_id"]+'" data-name="'+ response[0]["projects"][i]["project_name"]+'">' + '</td>' + '<td>' + response[0]["projects"][i]["client_name"] + '</td>' + '<td>' + response[0]["projects"][i]["legal_plan_name"] + '</td>' + '<td>' + response[0]["projects"][i]["plan_type"] + '</td>' + '<td>' + response[0]["projects"][i]["project_name"] + '</td>' + '<td>' + response[0]["projects"][i]["project_type"] + '</td>' + '<td>' + response[0]["projects"][i]["start_date"] + '</td>' + '<td>' + response[0]["projects"][i]["end_date"] + '</td>' + '<td> ' + response[0]["projects"][i]["created_at"] + '</td>' + '</tr>');
					}
				}
				else{
					$('.clients-message').removeClass('d-none');
					$('.clients-projects').addClass('d-none');
				}
			}
		})
	}
});
$('.submit-bulk-mail').on('click', function () {
	var projects_count = $('.clients-projects-body input[type=radio]:checked').length;
	var clients_count = $('.client_boxes input[type=checkbox]:checked').length;
	// var plan_year = $('#plan_year option:selected').val();
	var mail_subject = $('#mail_subject').val();
	var mail_info = $('#mail_info').val();
	var error_count = 0
	var error_messages = []

	if (mail_subject == ""){
		$('#mail_subject').addClass('border-danger');
		error_messages.push('Please enter mail subject');
		error_count += 1
	}
	else {
		$('#mail_subject').removeClass('border-danger');
	}
	if (mail_info == ""){
		$('#mail_info').addClass('border-danger');
		error_messages.push('Please enter mail info');
		error_count += 1
	}
	else {
		$('#mail_info').removeClass('border-danger');
	}
	if (clients_count == 0){
		error_messages.push('Please select at least one client');
		error_count += 1
	}
	if (projects_count != clients_count){
		error_messages.push('Please select project for every client');
		error_count += 1
	}
	if (error_count > 0 && error_messages.length > 0){
		$('#error_explanation').removeClass('d-none');
		$('.error-count').html(error_count + ' error/errors');
		$('.error-messages').html('');
		error_messages.map((item) => {
			$('.error-messages').append('<li class="ml-1">' + item + '</li>')
		})
	}
	else{
		$('#error_explanation').addClass('d-none');
		BulkProcessSubmit();
	}
})

function BulkProcessSubmit () {
	var project_names = $('.clients-projects-body input[type=radio]:checked').map( function () {
			return $(this).data('name')
	}).get();
	var client_ids = $('.clients-projects-body input[type=radio]:checked').map( function () {
			return $(this).data('id')
	}).get();
	var plan_year = $('#plan_year option:selected').val();
	var mail_subject = $('#mail_subject').val();
	var mail_info = $('#mail_info').val();
	debugger;
	$.ajax({
		url: `/bulk_mail_process`,
		type: "GET",
		dataType: "json",
		data: { project_names: project_names, plan_year: plan_year, client_ids: client_ids, mail_subject: mail_subject, mail_info: mail_info},
		success: function (response) {
			window.location = response.location;
		},
		error: function (response){
			window.location = response.location;
		}
	})
}

percent = $('<input type="text" onchange="savingFunction(event)" name="percent" placeholder="Percentage">');
checkbox = $('<input class="mb-3" type="checkbox" onchange="savingFunction(event)" name="checbox" id="checkbox" value="Confirmed"> <label class="ml-0" for="checkbox">Checkbox</label>');
yesNo = $('<input type="radio" onchange="savingFunction(event)" id="yes" name="yesNo" value="Yes"><label for="yes">Yes</label><input type="radio" onchange="savingFunction(event)" id="no" name="yesNo" value="No"><label for="no">No</label>');
passFail = $('<input type="radio" onchange="savingFunction(event)" id="pass" name="passFail" value="Pass"><label for="pass">Pass</label><input type="radio" onchange="savingFunction(event)" id="fail" name="passFail" value="Fail"><label for="fail">Fail</label>');
na = $('<input class="btn btn-warning" type="button" onclick="savingFunction(event)" name="nA" value="N/A"> ');
dateButton = $('<input class="btn btn-primary mx-0 col-3" type="button" onclick="savingFunction(event)" value="Confirm Task" name="confirm">');
resetField = $('<input class="btn btn-danger ml-auto" type="button" onclick="confirmFunction(event)" value="Reset" name="reset">')
peerReview = $('<input class="btn btn-primary mx-0 col-3" type="button" onclick="savingFunction(event)" value="Peer Review" name="review">');
confirmButton = $('<input class="btn btn-success ml-auto" type="button" onclick="confirmFunction(event)" value="Confirm" name="confirm">')

dateDesc = $('<p>By clicking Confirmation button below, the task will be marked as complete.</p>');
percentDesc = $('<p>Indicate the percent of the distribution funds below.</p>');
checkboxDesc = $('<p>The task confirmation requires two steps: 1) Checking the box confirms that email was sent to client, 2) Clicking the confirmation button indicates the completion of the task overall.</p>');
naDesc = $('<p>Alternatively, the N/A button renders this task as not applicable for the project.</p>');
passFailDesc = $('<p>Indicate Pass / Fail below.</p>');
yesNoDesc = $('<p>Indicate whether client was personally notified and confirmed the received on the notification.</p>');
peerReviewDesc = $('<p>The task confirmation requires two steps: 1) Confirmation of task completion by regular Operator, 2) Peer Review and confirmation. </p>')

$('#report_workqueue, #project_task_confirmation, #project_task_status').on('change', function (event) {
	workQueueDropdown();
});

$('#project_task_confirmation').on('change', function () {
	var table = $('#workqueue_table').DataTable();
	var map = { 0: 'Unconfirmed', 1: 'Confirmed'  };
	var val = '';
	if (this.value) {
		val = map[this.value]
		table
			.columns(6)
			.search("^" + val + "$", true, false, true)
			.draw();
	}
	else
	table
			.columns(6)
			.search("Confirmed")
			.draw();
});

$('#project_task_status').on('change', function () {
	var table = $('#workqueue_table').DataTable();
	var map = { 0: 'Inactive', 1: 'Active' };
	var val = '';
	if (this.value) {
		val = map[this.value]
		table
			.columns(5)
			.search("^" + val + "$", true, false, true)
			.draw();
	}
	else
	table
			.columns(5)
			.search("Active")
			.draw();
});

$('.search-bar-button').on('click', function () {
	$('.search-bar-dashboard').toggleClass('search-bar-show');
	$('.close-search-bar').toggleClass('d-none');
	$(this).addClass('d-none');
});

$('.close-search-bar').on('click', function () {
	$('.search-bar-dashboard').toggleClass('search-bar-show');
	$(this).toggleClass('d-none');
	$('.search-bar-button').removeClass('d-none');
});

$('.collapse-client-detail-button').on('click', function () {
	$('.collapse-client-detail').toggleClass('d-none')
	$(this).toggleClass('fa-caret-down')
	$(this).toggleClass('fa-caret-right')
})

$('.collapse-data-collection-detail-button').on('click', function () {
	$('.collapse-data-collection-detail-button').toggleClass('d-none')
	$(this).toggleClass('fa-caret-down')
	$(this).toggleClass('fa-caret-right')
})

function confirmFunction(event) {
	if (confirm('Are you sure?')) {
		savingFunction(event);
	} else {
		return false;
	}
}
function savingFunction(event) {
	var myType = $(event.target).attr('type')
	var myValue = $(event.target).val()
	var myId = $(event.target).parent().attr('task-id')
	var UTCDate = new Date()
	var wrongDate = UTCDate.toLocaleString('en-US', { timeZone: 'America/Los_Angeles' }).replace(',', '');
	var firstSplits = wrongDate.split(' ')
	var extractedDate = firstSplits[0].split('/')
	if (extractedDate[0].length != 2) { extractedDate[0] = '0' + extractedDate[0] }
	if (extractedDate[1].length != 2) { extractedDate[1] = '0' + extractedDate[1] }
	var format = extractedDate[0] + ('/') + extractedDate[1] + ('/') + extractedDate[2].slice(2)
	var strDateTime = format + (' ') + firstSplits[1] + (' ') + firstSplits[2]
	$.ajax({
		url: '/confirmation_type',
		type: 'POST',
		headers: {
			'X-CSRF-Token': $("meta[name=csrf-token]").attr("content")
		},
		data: { value: myValue, type: myType, id: myId, date: strDateTime },
		success: function (response) {
			if (myValue == 'Reset') {
				$('#modal').modal('hide');
			}
			if (!location.href.includes('workqueue')) {
				$('.dashboard-spinner').toggleClass('d-none');
				location.reload();
			}
			else {
				$('#modal').modal('hide');
				workQueueDropdown();
			}
		}
	})
}

$('.for-active-border').on('click', function () {
	$(".active-border").removeClass("active-border");
	if ($(this).attr('data-confirmation') != '') {
		$(this).addClass('active-border');
	}
})
function workQueueDropdown() {
	var id = $("#report_workqueue").val();
	var status_value = $("#project_task_status option:selected").val();
	var confirmation_value = $("#project_task_confirmation option:selected").val();
	if (id != "") {
		$.ajax({
			url: `/project_tasks/${id}/find_workqueue`,
			type: "GET",
			dataType: "json",
			data: {confirmation_value: confirmation_value, status_value: status_value},
			success: function (response) {
				var workqueue_table = $('#workqueue_table').DataTable();
				workqueue_table.clear().draw()
				var table = document.getElementById("workqueue");
				table.classList.add('tableWithPagination')
				for (var i = 0; i < response.plan.length; i++) {
					var project_end_date = response["project_task"][i].end_date
					if (project_end_date == null)
						project_end_date = ""
					var date = response["project_task"][i].completed_on;
					if (date != null) {
						var new_date = date.split('-')
						date = new_date[1] + "/" + new_date[2] + "/" + new_date[0].slice(-2);
					}
					else {
						date = ""
					}
					var status = "Inactive";
					if (response["project_task"][i].active == true) {
						status = "Active";
					}
					var confirmation_status = "Unconfirmed";
					if (response["project_task"][i].status == true) {
						confirmation_status = "Confirmed";
					}
					var row = $("<tr>").append('<td>' + response["client"][i] + '</td>','<td>' + response["plan"][i].legal_plan_name + '</td>', '<td>' + response["project"][i].name + '</td>','<td>' + response["project_task_groups"][i] + '</td>', '<td>' + response["project_task"][i].name + '</td>', '<td>' + status + '</td>', '<td>' + confirmation_status + '</td>', '<td>' + project_end_date + '</td>', '<td class="show-modal cursor-pointer" project-task-group=' + response["project_task"][i].project_task_group_id+' data-id=' + response["project_task"][i].id +" data-value='"+JSON.stringify(response["project_task"][i].value)+"'"+' data-confirmation="' + response["confirmation_type"][i] + '" data-description="' + response["project_task"][i].confirmation_message + '">' + date + '</td>');
					workqueue_table.row.add(row).draw()
					row = table.insertRow(i);
					var tag = document.createElement("script");
					tag.src = "assets/show_modal.js";
					row.appendChild(tag);
				}
			}
		})
	}
}

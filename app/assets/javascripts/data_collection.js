$(".submit-company").click(function(){
	$("#company_form").submit();
});

$(".submit-plan").click(function(){
	$("#plan_form").submit();
});

$(".submit-edit-5500").click(function(){
	$(".edit_questionaire_answer").submit();
});

$(".submit-edit-5500").click(function(){
  $('#employee_response_form').submit();
})

$(".select-client-task").change(function (event) {
	var id = $(".select-client-task").val()
	$.ajax({
		url: `/find_client_tasks/${id}`,
		type: "GET",
		dataType: "json",
		success: function (response) {
			$(".data-collection-tasks").text('<option>-----------Select Client First-----------</option>');
			$(".data-collection-tasks").append('<option>-- Select One --</option>')
			for (var i = 0; i < response.length; i++) {
				$(".data-collection-tasks").append('<option value="' + response[i]["id"] + '">' + response[i]["task_name"] + '</option>');
			}
		}
	})
})

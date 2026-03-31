$("#user_category_type").change(function (event) {
	var user_selected = $("#user_category_type").val();
	var index = event.currentTarget.selectedIndex;
	$.ajax({
		url: `/get_users/${index}`,
		type: "GET",
		dataType: "json",
		success: function (response) {
			$("#user_user_type").text('<option>-----------Select Category Type First-----------</option>');
			$("#user_user_type").append('<option>-- Select One --</option>')
			for (var i = 0; i < response.length; i++) {
				if (index == 2)
					$("#user_user_type").append('<option value="' + response[i]["id"] + '">' + response[i]["username"] + '</option>');
				else
					$("#user_user_type").append('<option value="' + response[i]["id"] + '">' + response[i]["name"] + '</option>');
			}
		}
	})
});

$('#category_name').change(function (event) {
	var category_name = $("#category_name option:selected").text();
	var id = $("#category_name").val();
	$.ajax({
		url: `/categories/${id}/find_category_name/`,
		type: "GET",
		dataType: "json",
		success: function (response) {
			$("#sub_categories tr").remove();
			for (var i = 0; i < response.length; i++) {
				var category_id = response[i].id;
				var url = `/sub_categories/${category_id}/edit`;
				var delete_url = `/sub_categories/${category_id}`;
				var a = "<a href=" + url + ">" + "<i class=\"" + "material-icons tableicons2" + "\">" + "edit" + "</i>" + "</a>" + "<a data-confirm=" + "\"Are you sure?\"" + "rel=" + "nofollow" + " + data-method=" + "delete" + " href=" + delete_url + ">" + "<i class=\"" + "material-icons tableicons2" + "\">" + "delete" + "</i>" + "</a>";
				$('#picklist_table tbody').append("<tr>" + "<td>" + response[i].name + "</td>" + "<td>" + response[i].active + "</td>" + "<td>" + (response[i].editable ? a : '') + "</td>" + "</tr>");
			}
		}
	})
});

$('#blast_email_from_type').on('change', function () {
	var value = $(this).find('option:selected').text();
	if (value == 'Static Email Address') {
		$('.option_text_field').removeClass('d-none');
		$('.option_dropdown_field').addClass('d-none');
	}
	if (value == 'Employee Plan Role') {
		$('.option_text_field').addClass('d-none');
		$('.option_dropdown_field').removeClass('d-none');
	}
});

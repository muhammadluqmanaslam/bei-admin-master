function notesResponseFunction(response) {
	if (response.length > 0) {
		var svg = '<svg xmlns="http://www.w3.org/2000/svg" class="edit-note edit-svg-icon ml-4 cursor-pointer" note_id="' + response[0].id + '" ref_id="' + response[0].ref_id + '" ref_obj="' + response[0].ref_obj + '" viewBox="0 0 24 24" fill="#408c84" width="24px" height="24px"><path d="M0 0h24v24H0z" fill="none"/><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>'
	}
	for (var index = 0; index < response.length; index++) {
		text_span = 'created: ' + displayTimeZone(response[index].created_at)
		if (index == 0) {
			if (response[index].created_at != response[index].updated_at) {
				text_span += '; ' + 'last modified: ' + displayTimeZone(response[index].updated_at);
			}
			text_span += svg
		}
		$('.Notes-Modal-Body').append($('<div>').addClass('d-flex mb-3 mr-3').html(response[index].username + '&nbsp;<span>' + text_span + '</span>')).append($('<div>').addClass('d-flex notes-text mb-3 mr-3').html(response[index].note)).append($('<hr>'));
	}
}
$('.show-notes-modal').on('click', function () {
	$('#modal').modal('hide');
	var ref_id = $(this).attr('ref_id');
	$('.new-note , .edit-note').attr('ref_id', ref_id);
	$('#notesModal').modal('show');
	$('.Notes-Modal-Body').html("");
	$.ajax({
		url: '/employee_note_modal',
		type: 'GET',
		data: { ref_id: ref_id },
		success: function (response) {
			notesResponseFunction(response);
		}
	})
});

$('.new-note').on('click', function () {
	var ref_id = $(this).attr('ref_id');
	$('.new-note-submit').attr('ref_id', ref_id);
	$('.new-note-submit').attr('ref_obj', 'Project Task');
	$('#NoteFormModal').modal('show');
	$('.trix-note-input').text('');
});

$('.new-note-submit').on('click', function () {
	var ref_id = $(this).attr('ref_id');
	var ref_obj = $(this).attr('ref_obj');
	var htmlNote = $('.trix-note-input').html();
	$('.dashboard-spinner').toggleClass('d-none');
	$('.Notes-Modal-Body').html("")
	$.ajax({
		url: '/employee_note_modal',
		type: 'GET',
		data: { note: htmlNote, ref_id: ref_id, ref_obj: ref_obj },
		success: function (response) {
			$('.dashboard-spinner').toggleClass('d-none');
			$('#NoteFormModal').modal('hide');
			notesResponseFunction(response);
		}
	})
});

$('.edit-note-submit').on('click', function () {
	var note_id = $(this).attr('note_id');
	var ref_id = $(this).attr('ref_id');
	var ref_obj = $(this).attr('ref_obj');
	var htmlNote = $('.trix-note-input-edit').html();
	$('.dashboard-spinner').toggleClass('d-none');
	$('.Notes-Modal-Body').html("")
	$.ajax({
		url: '/edit_employee_note',
		type: 'GET',
		headers: {
			'X-CSRF-Token': $("meta[name=csrf-token]").attr("content")
		},
		data: { note_id: note_id, note: htmlNote, ref_id: ref_id, ref_obj: ref_obj },
		success: function (response) {
			$('.dashboard-spinner').toggleClass('d-none');
			$('#NoteFormModal').modal('hide');
			notesResponseFunction(response);
		}
	})
});

$('body').delegate('.edit-note', 'click', function () {
	var note_id = $(this).attr('note_id');
	var ref_id = $(this).attr('ref_id');
	$('.edit-note-submit').attr('ref_id', ref_id);
	$('.edit-note-submit').attr('note_id', note_id);
	$('.edit-note-submit').attr('ref_obj', 'Project Task');
	$('#EditNoteFormModal').modal('show');
	note = $(this).parent().parent().parent().find('.notes-text').first().text();
	$('.trix-note-input-edit').text(note)
})

$('#notesModal,#messagesModal').on('hidden.bs.modal', function () {
	$('#modal').modal('show')
})

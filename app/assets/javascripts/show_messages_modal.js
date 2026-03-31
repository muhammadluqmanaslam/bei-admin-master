function messagesResponseFunction(response) {
  $('.message-table-body tr').remove();
  for (var i = 0; i < response.length; i++) {
    markup = "<tr><td> " + response[i].sender + "</td><td>" + response[i].message + "</td><td>" + response[i].receiver + " </td><td>" + response[i].ref_id + "</td><td>" + response[i].ref_obj + "</td><td>" + displayTimeZone(response[i].created_at) + "</td></tr>"
    $('.message-table-body').prepend($(markup));
  }
}
// opening modal for creating new message
$('.show-messages-modal').on('click', function () {
  $('#modal').modal('hide');
  var ref_id = $(this).attr('ref_id');
  $('.new-message').attr('ref_id', ref_id);
  $('#messagesModal').modal('show');
  $.ajax({
    url: '/find_employee_messages_for_task',
    type: 'GET',
    headers: {
      'X-CSRF-Token': $("meta[name=csrf-token]").attr("content")
    },
    data: { ref_id: ref_id },
    success: function (response) {
      messagesResponseFunction(response);
    }
  })
});

// open message editor
$('.new-message').on('click', function () {
  var ref_id = $(this).attr('ref_id');
  $('.new-message-submit').attr('ref_id', ref_id);
  $('#MessageFormModal').modal('show');
});

$('.new-message-submit').on('click', function () {
  var ref_id = $(this).attr('ref_id');
  var employee = $("#select_employees_for_messaging option:selected").val();
  //Getting message input
  var htmlMessage = $('.trix-new-message-input').html();
  $.ajax({
    url: '/employee_message_modal',
    type: 'GET',
    headers: {
      'X-CSRF-Token': $("meta[name=csrf-token]").attr("content")
    },
    data: { bei_employee: employee, message: htmlMessage, ref_id: ref_id },
    success: function (response) {
      $('#MessageFormModal').modal('hide');
      messagesResponseFunction(response);
    }
  })
});

$("#new_message_employee").click(function (event) {
  $('.trix-new-message-input').text('');
  $.ajax({
    url: `/find_bei_employee_messages`,
    type: "GET",
    dataType: "json",
    success: function (response) {
      $("#select_employees_for_messaging").text('<option>-----------Select Employee-----------</option>');
      $("#select_employees_for_messaging").append('<option>Select One</option>')
      for (var i = 0; i < response.length; i++) {
        $("#select_employees_for_messaging").append('<option value="' + response[i]["id"] + '">' + response[i]["username"] + '</option>');
      }
    }
  })
});

$("#select_employees_for_messaging").on('change', function () {
  if ($("#select_employees_for_messaging option:selected").val() == "Select One")
    $('.new-message-submit').attr('disabled', 'true')
  else
    $('.new-message-submit').removeAttr('disabled')
})

$(".new-message-submit").on('click', function () {
  $('.new-message-submit').attr('disabled', 'true')
})

$("#close_employee_message").on('change', function () {
  $(".new-message-submit").modal('hide')
  $('#messagesModal').modal('show');
})

function displayTimeZone(date) {
  var UTCDate = new Date(date)
  var wrongDate = UTCDate.toLocaleString('en-US', { timeZone: 'America/Los_Angeles' }).replace(',', '');
  var firstSplits = wrongDate.split(' ')
  var extractedDate = firstSplits[0].split('/')
  if (extractedDate[0].length != 2) { extractedDate[0] = '0' + extractedDate[0] }
  if (extractedDate[1].length != 2) { extractedDate[1] = '0' + extractedDate[1] }
  var format = extractedDate[0] + ('/') + extractedDate[1] + ('/') + extractedDate[2].slice(2)
  var strDateTime = format + (' ') + firstSplits[1] + (' ') + firstSplits[2]
  return strDateTime;
}


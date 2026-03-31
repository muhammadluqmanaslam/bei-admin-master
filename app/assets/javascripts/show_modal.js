$('.show-modal').on('click', function () {
  $(".ConfirmationTypeBody").html("");
  $(".ConfirmationTypeFooter").html("");
  var confirmation_id = $(this).attr('data-id');
  var confirmation_value = $(this).attr('data-value');
  var project_task_group =  $(this).attr('project-task-group');
  var confirmation_types = $(this).attr('data-confirmation').toLowerCase();

  $('.show-notes-modal').attr('ref_id', confirmation_id)
  $('.show-messages-modal').attr('ref_id', confirmation_id)

  if (confirmation_types.includes('+')){
    confirmation_types = confirmation_types.split('+')
  }
  else{
    confirmation_types = confirmation_types.split('-')
  }
  var confirmation_description = $(this).attr('data-description');
  $('#modal').modal('show');

  var confirmation_type_fields = {'checkbox': checkbox, 'date': dateButton, 'percent': percent, 'yes/no': yesNo,
  'pass/fail': passFail, 'n/a': na, 'peer review': peerReview }
//   var confirmation_type_descriptions = { 'checkbox + date': checkboxDesc, 'date': dateDesc, 'percent': percentDesc, 'yes/no': yesNoDesc,
  // 'pass/fail': passFailDesc, 'n/a': naDesc, 'date + peer review': peerReviewDesc }
    $('.ConfirmationTypeBody').append(confirmation_description);
  for (confirmation_type in confirmation_types){
    confirmation_type_field = confirmation_type_fields[confirmation_types[confirmation_type].toString().trim()]
    // confirmation_type_description = confirmation_type_descriptions[confirmation_types[confirmation_type].toString().trim()]

    if (confirmation_id != ''){
      if (window.location.pathname.includes("/master_task_show"))
        $('.project-task-link').attr('href', "/master_task_show/" + confirmation_id+"?master_task_group_show=true")
      else if(window.location.href.includes("template_present"))
        $('.project-task-link').attr('href', "/project_tasks/" + confirmation_id+"?template_present=true")
      else
        $('.project-task-link').attr('href', "/project_tasks/" + confirmation_id+"?project_task_group="+project_task_group)
    }
    if (!confirmation_value || confirmation_value == "null"){
      $('.ConfirmationTypeFooter').append(confirmation_type_field).attr("task-id", confirmation_id);
      $('input').prop("checked", false);
      $('.ConfirmationTypeFooter').append("<br/>");
    }
    // For Checkbox + Date fields
    else if ($(this).attr('data-confirmation') == 'Checkbox + Date'){
      if (!confirmation_value.includes('checkbox') && (confirmation_value.includes('confirm'))){
        $('.ConfirmationTypeFooter').html(checkbox).attr('task-id', confirmation_id)
        $('.ConfirmationTypeFooter').append("<br/>");
        if (confirmation_value.includes('=>')){
          short_confirmation_value = confirmation_value.split('=>"')[1].replace('"}', '')
        }
        else{
          short_confirmation_value = confirmation_value.split(':"')[1].replace('"}', '')
        }
        $('.ConfirmationTypeFooter').append(short_confirmation_value )
      }
      else if (!confirmation_value.includes('confirm') && (confirmation_value.includes('checkbox'))){
        if (confirmation_value.split(" - ")[1]){
          short_confirmation_value = confirmation_value.split(" - ")[1].replace('"}', "");
        }else{
          if (confirmation_value.includes('=>')){
            short_confirmation_value = confirmation_value.split('=>"')[1].replace('"}', '')
          }
          else{
            short_confirmation_value = confirmation_value.split(':"')[1].replace('"}', '')
          }
        }
        $('.ConfirmationTypeFooter').html(short_confirmation_value + "<br />")
        $('.ConfirmationTypeFooter').append(dateButton).attr('task-id', confirmation_id)
      }
      else{
        confirmation_values = confirmation_value.split(',');
        if (confirmation_values[0].includes('=>')){
          confirmation_value_one = confirmation_values[0].split('=>"')[1].replace('"', '');
        }
        else{
          confirmation_value_one = confirmation_values[0].split(':"')[1].replace('"', '');
        }
        if (confirmation_values[1].includes('=>')){
          confirmation_value_two = confirmation_values[1].split('=>"')[1].replace('"}', '');
        }
        else{
          confirmation_value_two = confirmation_values[1].split(':"')[1].replace('"}', '');
        }
        $('.ConfirmationTypeFooter').html(confirmation_value_one + "<br />")
        $('.ConfirmationTypeFooter').append(confirmation_value_two)
      }
      // $('.ConfirmationTypeBody').append(checkboxDesc)
      $('.ConfirmationTypeFooter').append(resetField).attr("task-id", confirmation_id)
    }
    // For Date + Peer Review fields
    else if ($(this).attr('data-confirmation') == 'Date + Peer Review'){
      if (!confirmation_value.includes('Peer Review') && confirmation_value.includes('Confirm Task')){
        if (confirmation_value.includes('=>')){
          short_confirmation_value = confirmation_value.split('=>"')[1].replace('"}', '')
        }
        else{
          short_confirmation_value = confirmation_value.split(':"')[1].replace('"}', '')
        }
        $('.ConfirmationTypeFooter').html(" " + short_confirmation_value + "<br />")
        $('.ConfirmationTypeFooter').append(peerReview)
      }
      else if(!confirmation_value.includes('Confirm Task') && confirmation_value.includes('Peer Review')) {
        $('.ConfirmationTypeFooter').html(dateButton)
        $('.ConfirmationTypeFooter').append("<br/>");
        if (confirmation_value.includes('=>')){
          short_confirmation_value = confirmation_value.split('=>"')[1].replace('"}', '')
        }
        else{
          short_confirmation_value = confirmation_value.split(':"')[1].replace('"}', '')
        }
        $('.ConfirmationTypeFooter').append(short_confirmation_value)
      }
      else{
        confirmation_values = confirmation_value.split(',')
        if (confirmation_values[0].includes('=>')){
          confirmation_value_one = confirmation_values[0].split('=>"')[1].replace('"', '')
        }else{
          confirmation_value_one = confirmation_values[0].split(':"')[1].replace('"', '')
        }
        if (confirmation_values[1].includes('=>')){
          confirmation_value_two = confirmation_value.split(',')[1].split('=>"')[1].replace('"}', '')
        }else{
          confirmation_value_two = confirmation_value.split(',')[1].split(':"')[1].replace('"}', '')
        }
        $('.ConfirmationTypeFooter').html(confirmation_value_one + "<br />")
        $('.ConfirmationTypeFooter').append(confirmation_value_two)
      }
      // $('.ConfirmationTypeBody').append(peerReviewDesc)
      $('.ConfirmationTypeFooter').append(resetField).attr("task-id", confirmation_id)
    }
    else {
      if (confirmation_value.includes('=>')){
        short_confirmation_value = confirmation_value.split('=>"')[1].replace('"}', '')
      }else{
        short_confirmation_value = confirmation_value.split(':"')[1].replace('"}', '')
      }
      $('.ConfirmationTypeFooter').html(short_confirmation_value)
      // $('.ConfirmationTypeFooter').append(" ( " +confirmation_user + " )")
      $('.ConfirmationTypeFooter').append(resetField).attr("task-id", confirmation_id)
    }
    join_confirmation_types = confirmation_types.join('+')
    // $('.ConfirmationTypeBody').append(confirmation_type_descriptions[join_confirmation_types])
  }
})

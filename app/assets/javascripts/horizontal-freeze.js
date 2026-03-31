function hideColumns(event) {
  shortString = jQuery.trim($(this).parent().parent().text().trim()).substring(0, 7).trim(this) + "..."
  $(this).removeClass('fa-minus')
  $(this).addClass('fa-plus')
  $(this).parent().parent().addClass('width-th-on-collapse');
  $(this).parent().parent().data('colspan', $(this).parent().parent().attr('colspan'))
  $(this).parent().parent().attr('colspan', '1');
  var colSkip = 0;

  var previousHeaders = $(this).parent().parent('th').prevAll();
  for (var previousHeader of previousHeaders) {
    colSkip += parseInt($(previousHeader).data('colspan'));
  }

  var headerArray = $(this).parents('thead').children('tr:last').children('th');

  for (var j = (colSkip + parseInt($(this).parent().parent().data('colspan')) - 1); j > colSkip; j--) {
    $(headerArray[j]).addClass('d-none');
    $("#scrollable_table tbody").children('tr').children('td:nth-child(' + (1 + j) + ')').addClass('d-none')
  }

  $(this).parent().html('<i class="fa fa-plus text-secondary cursor-pointer p-0 btn-expand mr-1" value="-"></i>' + shortString)
  $(this).val('+').addClass('p-0')
  $(this).toggleClass('btn-collapse btn-expand');
  $(this).off('click', hideColumns);
  $('.btn-expand').on('click', showColumns);
}

function showColumns(event) {
  $(this).removeClass('fa-plus')
  $(this).addClass('fa-minus')
  $(this).parent().parent().attr('colspan', $(this).parent().parent().data('colspan'));
  var colSkip = 0;

  var previousHeaders = $(this).parent().parent('th').prevAll();
  for (var previousHeader of previousHeaders) {
    colSkip += parseInt($(previousHeader).data('colspan'));
  }

  var headerArray = $(this).parents('thead').children('tr:last').children('th');

  for (var x = (colSkip + parseInt($(this).parent().parent().data('colspan')) - 1); x > colSkip; x--) {
    $(headerArray[x]).removeClass('d-none');
    $("#scrollable_table tbody").children('tr').children('td:nth-child(' + (1 + x) + ')').removeClass('d-none')
  }

  $(this).parent().html('<i class="fa fa-minus btn-collapse text-secondary cursor-pointer mr-1" value="-"></i>' + $(this).parent().parent().attr('title'))
  $(this).toggleClass('btn-expand btn-collapse');
  $(this).off('click', showColumns);
  $(this).val('-').removeClass('p-0')
  $('.btn-collapse').on('click', hideColumns);
}

$('.btn-collapse').click(hideColumns);

function scrollHandle(e) {
  var scrollTop = this.scrollTop;
  var target;
  if ($(this).attr('id') == 'scrollable_table')
    target = $("#frozen_table")[0];
  else
    target = $("#scrollable_table")[0];
  target.scrollTop = this.scrollTop;
}

$("#scrollable_table").on('scroll', scrollHandle);
$("#frozen_table").on('scroll', scrollHandle);

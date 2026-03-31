$("#dropdownMenuOpen").on("click", function () {
  $(".dropdown").slideToggle('fast');
});

$(document).on("click", function () {
  $(".dropdown").hide();
});

$("#dropdownMenuOpen").on("click", function (event) {
  event.stopPropagation();
});

$(".dropdownbtn").on('mouseover', function () {
  $('.setup-project-dropdown').show();
});

$(".dropdownbtn").on('mouseout', function () {
  $('.setup-project-dropdown').hide();
});

$(".setup-project-dropdown").on('mouseover', function () {
  $(".dropdownbtn").addClass('afterDrop');
  $('.setup-project-dropdown').show();
});

$(".setup-project-dropdown").on('mouseout', function () {
  $(".dropdownbtn").removeClass('afterDrop');
  $('.setup-project-dropdown').hide();
});

$('.templatedropdown').on('mouseover', function () {
  $('.task-group-dropdown').show();
});

$('.templatedropdown').on('mouseout', function () {
  $('.task-group-dropdown').hide();
});

$(".task-group-dropdown").on('mouseout', function () {
  $(".dropdownbtn").removeClass('afterDrop');
  $(".templatedropdown").removeClass('afterChildDrop');
  $('.setup-project-dropdown').hide();
  $('.task-group-dropdown').hide();
});

$(".task-group-dropdown").on('mouseover', function () {
  $(".dropdownbtn").addClass('afterDrop');
  $(".templatedropdown").addClass('afterChildDrop');
  $('.setup-project-dropdown').show();
  $('.task-group-dropdown').show();
});

$("#roles-right-dropdown").on('mouseover', function () {
  $('.roles-dropdown').show();
});

$("#roles-right-dropdown").on('mouseout', function () {
  $('.roles-dropdown').hide();
});

$(".roles-dropdown").on('mouseover', function () {
  $("#roles-right-dropdown").addClass('afterDrop');
  $('.roles-dropdown').show();
});

$(".roles-dropdown").on('mouseout', function () {
  $("#roles-right-dropdown").removeClass('afterDrop');
  $('.roles-dropdown').hide();
})

$("#reports-dropdown").on('mouseover', function () {
  $('.reports-dropdown').show();
});

$("#reports-dropdown").on('mouseout', function () {
  $('.reports-dropdown').hide();
});

$(".reports-dropdown").on('mouseover', function () {
  $("#reports-dropdown").addClass('afterDrop');
  $('.reports-dropdown').show();
});

$(".reports-dropdown").on('mouseout', function () {
  $("#reports-dropdown").removeClass('afterDrop');
  $('.reports-dropdown').hide();
});

$(".setuptemplate").on('mouseover', function () {
  $('.tools-dropdown').show();
});

$(".setuptemplate").on('mouseout', function () {
  $('.tools-dropdown').hide();
});

$("#setup-sub-dropdown").on('mouseover', function () {
  $('.setup-dropdown').show();
});

$("#setup-sub-dropdown").on('mouseout', function () {
  $('.setup-dropdown').hide();
});

$(".setup-dropdown").on('mouseover', function () {
  $(".setuptemplate").addClass('afterDrop');
  $('#setup-sub-dropdown').addClass('dropdown-content2');
  $('.setup-dropdown').show();
  $('.tools-dropdown').show();
});

$(".setup-dropdown").on('mouseout', function () {
  $(".setuptemplate").removeClass('afterDrop');
  $('#setup-sub-dropdown').removeClass('dropdown-content2');
  $('.setup-dropdown').hide();
  $('.tools-dropdown').hide();
});

$(".tools-dropdown").on('mouseover', function () {
  $(".setuptemplate").addClass('afterDrop');
  $('.tools-dropdown').show();
});

$(".tools-dropdown").on('mouseout', function () {
  $(".setuptemplate").removeClass('afterDrop');
  $('.tools-dropdown').hide();
});


$(".tasktable").on("click", function () {
  $(".tasktablebody").toggle();
  $("#collaspse-icon").toggleClass('fa-caret-down');
  $("#collaspse-icon").toggleClass('fa-caret-right')
});

$(".tasktable2").on("click", function () {
  $(".plantable").toggle();
  $("#collaspse-icon1").toggleClass('fa-caret-down');
  $("#collaspse-icon1").toggleClass('fa-caret-right');
});

$(".navnext").on("click", function () {
  $('.topbar, #navbar').toggleClass('d-none');
  $("#icon").toggleClass('fa-chevron-up fa-chevron-down');
  $('.navnext').toggleClass('for_toggle_button_top');
  $('.for_collapse').toggleClass('mt-7');
  $('.for_collapse').toggleClass('for_collapse_small_screen');
  $('.frozen_table').toggleClass('table-height-on-collapse');
  $('#frozen_table').toggleClass('table-height-on-collapse2 frozen_table2 table-height-on-collapse4 frozen_table-1280 ');
  $('#scrollable_table').toggleClass('table-height-on-collapse');
  $('.search-bar-button').toggleClass('search-bar-button-on-collapse');
  $('.for_sticky_bottom-1').toggleClass('for_sticky_bottom-1-collapse');
  $('.for_sticky_bottom-2').toggleClass('for_sticky_bottom-2-collapse');
  $('.for_sticky_bottom-3').toggleClass('for_sticky_bottom-3-collapse');
});

$('.sidebar-menu-item, .sidebar-submenu-2').on('click', function () {
  $(this).find('.sidebar-submenu').slideToggle();
  $(this).find('.icon-for-toggle').toggleClass('fa-plus-circle fa-minus-circle');
  });
  $('.sidebar-menu-item-tools').on('click', function () {
  $(this).parent().find('.sidebar-submenu').slideToggle();
  $(this).parent().find('.icon-for-toggle').toggleClass('fa-plus-circle fa-minus-circle');
  });
  
  $('.sidebar-submenu-2').on('click', function () {
  $(this).find('.sidebar-sub-submenu').toggleClass('d-none');
  $(this).find('.icon-for-toggle-2').toggleClass('fa-plus-circle fa-minus-circle');
  });
  
  $('.navbar-toggler-icon').on('click', function () {
  $("#default-drawer").toggleClass('d-none', 1000);
  });
  $('body').on('click', function () {
  $('#default-drawer').addClass('d-none');
  });
  $('.navbar-toggler-icon').on('click', function (event) {
  event.stopPropagation();
  });
  $('#default-drawer').on('click', function (event) {
  event.stopPropagation();
  });

$(".redirect_to_show").click(function (e) {
	if (e.target.tagName !== "I") {
		window.location = e.currentTarget.dataset.url;
	}
})

$(document).ready(function () {
	var table;
	if ($('#dataTable') && $('table#dataTable').length > 0) {
		$('#dataTable thead tr').clone(true).appendTo('#dataTable thead');
		table = $('#dataTable').DataTable({
			orderCellsTop: true,
			bPaginate: false,
			bInfo: false,
			fixedHeader: true,
			order: [],
			"columnDefs": [{
				"targets": -1,
				"orderable": false
			}],

		});
	}
	else if ($("#template-dataTable") && $('table#template-dataTable').length > 0) {
		$('#template-dataTable thead tr').clone(true).appendTo('#template-dataTable thead');
		table = $('#template-dataTable').DataTable({
			orderCellsTop: true,
			bPaginate: false,
			"dom": '<"top"i>rt<"bottom"flp><"clear">',
			bInfo: false,
			fixedHeader: true,
			order: [],
			"columnDefs": [{
				"targets": -1,
				"orderable": false
			}],
			initComplete: function () {
				this.api().columns(3).every(function () {
					var column = this;
					$('#dataTables-example .head .head_hide').html('');
					var select = $('<select id="formfilter" class="filterdropdown search-bar"><option value="">' + $(column.header()).text() + '</option></select>')
						.appendTo($(column.header()).empty())
						.on('change', function () {
							var val = $.fn.dataTable.util.escapeRegex(
								$(this).val()
							);
							column
								.search(val ? '^' + val + '$' : '', true, false)
								.draw();
						});

					column.data().unique().sort().each(function (d, j) {
						select.append('<option value="' + d + '">' + d + '</option>')
					});
				});
			}
		});
	}

	else if ($(".tableWithPagination") && $('table.tableWithPagination').length > 0) {
		$('.tableWithPagination thead tr').clone(true).appendTo('.tableWithPagination thead');
		table = $('.tableWithPagination').DataTable({
			orderCellsTop: true,
			bPaginate: true,
			"dom": '<"top"i>rt<"bottom"flp><"clear">',
			bInfo: false,
			fixedHeader: true,
			order: [],
			"columnDefs": [{
				"targets": -1,
				"orderable": false
			}]
		});
	}

	$('.tableWithPagination thead tr:eq(1) th, #template-dataTable thead tr:eq(1) th, #dataTable thead tr:eq(1) th').each(function (i) {
		let searchParams = new URLSearchParams(window.location.search)
		var title = $(this).text().toLowerCase();
		var title_search = searchParams.get(title)
		$(this).addClass('bg-light border-0');
		$('table.dataTable tfoot th').addClass('border-0')
		if (searchParams.has(title)) {
			$(this).html('<input type="text" placeholder="Search ' + title + '" value= "' + title_search + '" />');
		}
		else {
			if (!(title == 'status' && $('#template-dataTable').length != 0))
				$(this).html('<input type="text" placeholder="Search ' + $(this).text() + '" />');
		}
		if (title == 'actions') {
			$(this).addClass('d-none');
		}
		$('input', this).on('keyup change', function () {
			if (table.column(i).search() !== this.value) {
				table
					.column(i)
					.search(this.value)
					.draw();
			}
		});
	});
});
$("#dataTable tr td:last-child").addClass("minWidth");
$("#template-dataTable tr td:last-child").addClass("minWidth");

$(".modal-header").on("mousedown", function (mousedownEvt) {
	var $draggable = $(this);
	var x = mousedownEvt.pageX - $draggable.offset().left,
		y = mousedownEvt.pageY - $draggable.offset().top;
	$("body").on("mousemove.draggable", function (mousemoveEvt) {
		$draggable.closest(".modal-content").offset({
			"left": mousemoveEvt.pageX - x,
			"top": mousemoveEvt.pageY - y
		});
	});
	$("body").one("mouseup", function () {
		$("body").off("mousemove.draggable");
	});
	$draggable.closest(".modal").one("bs.modal.hide", function () {
		$("body").off("mousemove.draggable");
	});
});

// $('#select_all').on("click", function(){
//   var checkbox = $('input[type="checkbox"]:not(#select_all)');
// 	var value = checkbox.prop("checked");
//   checkbox.prop("checked", !value);
// });

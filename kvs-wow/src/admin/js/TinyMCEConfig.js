tinymce.init({
	menu: {},
	selector: "textarea.tinymce",
	theme: "modern",
	entity_encoding : "raw",
	relative_urls : false,
	width: "98%",
	forced_root_block: false,
	browser_spellcheck: true,
	plugins: 'code, textcolor, link, image, preview',
	toolbar: "undo redo removeformat | styleselect | bold italic | forecolor backcolor | alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | link image | preview code",
	setup: function(ed) {
		if (ed.getElement().readOnly) {
			ed.settings.readonly = true;
			return;
		}
		var parent = ed.getElement().parentNode;
		while (parent != null) {
			if (parent.tagName == 'TABLE' && parent.className.indexOf('de_readonly') >= 0) {
				if (ed.getElement().className.indexOf('preserve_editing') < 0) {
					ed.settings.readonly = true;
				}
				break;
			}
			parent = parent.parentNode;
		}
	}
});

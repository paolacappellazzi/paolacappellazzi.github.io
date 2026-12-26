/*
 * Research page: each topic button slides open its panel below the buttons.
 * One panel is open at a time; clicking the open topic again closes it.
 * Without JavaScript (no "js" class on <html>) every panel simply stays visible.
 */
(function () {

	var buttons = document.querySelectorAll('.topic-button');
	var panels = document.querySelectorAll('.topic-panel');

	if (!buttons.length || !panels.length)
		return;

	document.documentElement.classList.add('js');

	function setOpen(id, open) {

		[].forEach.call(panels, function (panel) {
			panel.classList.toggle('open', open && panel.id === id);
		});

		[].forEach.call(buttons, function (button) {
			button.setAttribute('aria-expanded',
				open && button.getAttribute('data-target') === id ? 'true' : 'false');
		});

	}

	[].forEach.call(buttons, function (button) {

		button.addEventListener('click', function () {

			var id = button.getAttribute('data-target');
			var open = button.getAttribute('aria-expanded') !== 'true';

			setOpen(id, open);

			if (open) {
				// once the panel has slid open, make sure it is in view
				setTimeout(function () {
					var panel = document.getElementById(id);
					if (panel)
						panel.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
				}, 380);
			}

		});

	});

})();

function onNoteCreation(e) e.noteSprite = 'game/notes/NOTE_assets_mack'; 
function onStrumCreation(e) e.sprite = 'game/notes/NOTE_assets_mack';
function onPostNoteCreation(event) {
	var splashes = event.note;
	splashes.splash = "gray";
}

function postCreate() {
	for (rating in comboRatings)
		rating.color = FlxColor.WHITE;
}
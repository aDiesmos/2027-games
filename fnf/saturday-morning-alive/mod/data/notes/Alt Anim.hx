function onNoteHit(event:NoteHitEvent) {
	if (event.noteType == "Alt Anim") {
		event.animSuffix = "-alt";
	}
}
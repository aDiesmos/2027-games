function onNoteHit(event:NoteHitEvent) {
	if (event.noteType == "No Anim") {
		event.animCancelled = true;
	}
}
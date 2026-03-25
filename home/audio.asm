; pokered-deaf: All audio entry points stubbed to free cycles and ROM.

PlayDefaultMusic::
PlayDefaultMusicFadeOutCurrent::
PlayDefaultMusicCommon::
	ret

UpdateMusic6Times::
	ret

CompareMapMusicBankWithCurrentBank::
; Returns carry clear (banks are same) so callers take the no-change path.
	and a
	ret

PlayMusic::
PlaySound::
	push hl
	push de
	push bc
	xor a
	ld [wNewSoundID], a
	pop bc
	pop de
	pop hl
	ret

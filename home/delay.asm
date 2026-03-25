DelayFrames::
; wait c frames
	call DelayFrame
	dec c
	jr nz, DelayFrames
	ret

PlaySoundWaitForCurrent::
	push af
	call WaitForSoundToFinish
	pop af
	jp PlaySound

; pokered-deaf: no audio engine running, return immediately to avoid infinite loop.
WaitForSoundToFinish::
	ret

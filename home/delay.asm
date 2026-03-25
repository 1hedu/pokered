DelayFrames::
; wait c frames
	call DelayFrame
	dec c
	jr nz, DelayFrames
	ret

; pokered-deaf: audio wait stubs
PlaySoundWaitForCurrent::
WaitForSoundToFinish::
	ret

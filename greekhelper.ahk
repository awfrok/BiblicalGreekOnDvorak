; # win
; ! alt
; ^ ctrl
; + shift
; > right
; < left

;@Ahk2Exe-SetMainIcon sigma.ico
;@Ahk2Exe-AddResource sigma-gr.ico, 206

#Requires AutoHotkey >=2.0 64-bit
#SingleInstance force
#MaxThreadsPerHotkey 5

SendMode "Input"

Suspend True ; initially suspended

#SuspendExempt
;~ >^Space:: ; RCtrl Space in IMEHelper turns on Greek helper
^!F7:: ; turn on Greek helper
{
	Suspend False
	onTooltipGreek()
}


^!F8:: ; turn off greek helper
{
	Suspend True
}

;~ ^+!F12::exitapp
#SuspendExempt False


onTooltipGreek() {
	ToolTip "GRK"
	Sleep 500
	ToolTip
}


;----Alpha
:*?C:A::{U+0391}
:*?C:a::{U+03B1}

;----Beta
:*?C:B::{U+0392}
:*?C:b::{U+03B2}

;----Gamma
:*?C:G::{U+0393}
:*?C:g::{U+03B3}

;----Delta
:*?C:D::{U+0394}
:*?C:d::{U+03B4}

;----Epsilon
:*?C:E::{U+0395}
:*?C:e::{U+03B5}

;----Zeta
:*?C:Z::{U+0396}
:*?C:z::{U+03B6}

;----Ετα
:*?C:H::{U+0397}
:*?C:h::{U+03B7}

;----Theta
:*?C:J::{U+0398}
:*?C:j::{U+03B8}

;----Iota
:*?C:I::{U+0399}
:*?C:i::{U+03B9}

;----Kappa
:*?C:K::{U+039A}
:*?C:k::{U+03BA}

;----Lambda
:*?C:L::{U+039B}
:*?C:l::{U+03BB}

;----Mü
:*?C:M::{U+039C}
:*?C:m::{U+03BC}

;----Nü
:*?C:N::{U+039D}
:*?C:n::{U+03BD}

;----Xi
:*?C:X::{U+039E}
:*?C:x::{U+03BE}

;----Omicron/Omega
:*?C:O::{U+039F}
:*?C:o::{U+03BF}

;----Pi
:*?C:P::{U+03A0}
:*?C:p::{U+03C0}

;----Rho
:*?C:R::{U+03A1}
:*?C:r::{U+03C1}

;----Sigma
:*?C:S::{U+03A3}
:*?C:s::{U+03C3}

;:*?C:sQ::{U+03C2}{U+0387}
;:*?C:sq::{U+03C2},


;----small sigma and final Sigma
;~ +s::Send '{U+03A3}' ;
;~ s::
;~ {
	;~ Send '{U+03C3}'
	;~ Static InputHookObj := InputHook('L1') ;
	;~ ;Static InputHookObj := InputHook('L1',,'{Space}{Tab}{Enter}{BS}.;:qQ')
	;~ InputHookObj.Start(), InputHookObj.Wait()
	;~ Switch InputHookObj.Input {
		;~ Case 'Q':Send '`b{U+03C2}{U+0387}switch' ; middle dot
		;~ Default:SendInput InputHookObj.Input ;
		;~ ;	keyname := GetKeyName(InputHookObj.Input)
		;~ ;	Switch keyname {
		;~ ;		Case 'Space':Send '`b{U+03C2}{Space}'
		;~ ;		Case 'Tab':Send '`b{U+03C2}{Tab}'
		;~ ;		Case 'Enter':Send '`b{U+03C2}{Enter}'
		;~ ;		Default:SendInput InputHookObj.Input ;
		;~ ;	}
	;~ }
;~ }

#HOTIF A_Priorkey = "s"
{
	;~ ToolTip A_PriorKey
	;~ Sleep 1000
	;~ ToolTip
	Space::Send '`b{U+03C2}`s'
	Tab::Send '`b{U+03C2}`t'
	Enter::Send '`b{U+03C2}`n'
	.::Send '`b{U+03C2}{.}' ; period
	q::Send '`b{U+03C2}{,}' ; comma
	;~ +q::Send '`b{U+03C2}{U+0387}hi' ; middle dot
	`;::Send '`b{U+03C2}{U+037E}' ; question mark
	;~ +::Send '`b{U+03C2}{+}'
}
#HOTIF

;----Tau/Theta
:*?C:T::{U+03A4}
:*?C:t::{U+03C4}

;----Upsilon
:*?C:U::{U+03A5}
:*?C:u::{U+03C5}

;----Phi
:*?C:F::{U+03A6}
:*?C:f::{U+03C6}

;----Chi
:*?C:C::{U+03A7}
:*?C:c::{U+03C7}

;----Psi
:*?C:V::{U+03A8}
:*?C:v::{U+03C8}

;----Omega
:*?C:W::{U+03A9}
:*?C:w::{U+03C9}

;----iot subscript combination, YPOGEGRAMMENI
:*?C:y::{U+0345}


;----rough breathing mark (psili) combination
:*?C:'::{U+0314} ; ̔

;----smooth breathing mark (koronis)combination
:*?C:,::{U+0313} ; ̓

;----grave combination, Varia
:*?C:"::{U+0300} ; ̀

;----acute combination, Oxia
:*?C:<::{U+0301} ;  ́

;----circumflex combination
:*?C:>::{U+0342} ; ͂

;---- DIAERESIS combination
:*?C:``::{U+0308} ; ̈
;~ :*?C:Y::{U+0308} ; ̈


;----comma
:*?C:q::{,} ; comma

;----Apostrophe for wovel elision
:*?C:Q::{U+02BC} ; ':' is remapped to ʼ modifier letter apostrophe for elision.

;----middle dot; ANO TELEIA
:*?C:`:::{U+0387} ; · ANO TELEIA

;----Question mark
:*?C:`;::{U+037E} ; ';' is remapped to question mark.


;---- Place holder
:*?C:Y::{U+25CC} ; ◌ place holder


; greek, additional
;~ :*?:`/i..::{U+03CA} ; ϊ
;~ :*?:`/I..::{U+03AA} ; Ϊ
;~ ; :*?:`/i.gr::{U+1FD2} ; ῒ
;~ ; :*?:`/i.ac::{U+1FD3} ; ΐ
;~ ; :*?:`/i.ci::{U+1FD7} ; ῗ
;~ ; :*?:`/u.gr::{U+1FE2} ; ῢ
;~ ; :*?:`/u.ac::{U+1FE3} ; ΰ
;~ ; :*?:`/u.ci::{U+1FE7} ; ῧ

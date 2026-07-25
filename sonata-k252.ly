%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in E♭ major"
  opus   = "K.252"
  source = "https://s9.imslp.org/files/imglnks/usimg/b/b4/IMSLP914685-PMLP507337-E4465_48-50-Scarlatti_-_Keyboard_Sonatas,_L.146-160.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((-0.3 . 0) (-0.3 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeB = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (-0.5 . -0.2) (-0.5 . -0.2)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (-0.3 . -0.7) (-0.3 . -0.7)) \etc
slurShapeE = \shape #'((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . -0.5)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . -0.5)) \etc
slurShapeG = \shape #'((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . -1)) \etc

%
% Music
%

global = {
  \time 3/4
  \key ef \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r4 bf''8( af g f |
    ef4-.) f8( ef d c |
    bf4-.) c8( bf af g |
    f4-.) bf8( af g f |
    ef4-.) r r |
    r4 \slashedGrace { bf''8-\slurShapeA ( } <f af)>2~ |
    % r4 \acciaccatura { bf''8 } <f af>2~ |
    q4 <ef g>2~ |
    q4 <d f>2( |
    
    \barNumberCheck 9
    g8 ef bf g bf ef |
    g,4-.) \afterGrace 15/16 af2(\trill { g16 af } |
    bf2.) |
    bf4-. c4.(\trill bf16 c |
    d8 bf c d ef c |
    d8 ef) ef4.(\trill d16 ef) |
    \appoggiatura { ef8 } f2. |
    r4 bf8( gf ef c |
    
    \barNumberCheck 17
    a8 f ef d a f) |
    r4 c''( <f, f'>) |
    \appoggiatura { ef'16 } df4.(\prall c8 bf4) |
    r4 bf'8( g e df |
    bf8 g e c bf g) |
    r4 g''( <c, c'>) |
    \appoggiatura { bf'16 } af4.(\prall g8 f4) |
    <af c>2.->~ |
    
    \barNumberCheck 25
    q4 <g bf>2~ |
    q4 g( <c, c'>) |
    \appoggiatura { bf'16 } af4.(\prall g8 f4) |
    s2. |
    \voiceOne f2. |
    f2. |
    f2. |
    \appoggiatura { <c ef>8 } d2.~ |
    
    \barNumberCheck 33
    d8 ef( f c b c) |
    \acciaccatura { c8 } d2.~ |
    d8 ef( f c b c |
    d8[ ef]) \oneVoice f( g af f |
    e8 f g df c <bf df>) |
    \voiceOne \appoggiatura { q8 } c2.~ |
    c8 df( ef bf a bf) |
    \acciaccatura { bf8 } c2.~ |
    
    \barNumberCheck 41
    c8 df( ef bf a bf |
    c8[ df]) \oneVoice ef( f gf bf, |
    a8 bf c df ef gf, |
    f8 g! a bf c ef, |
    \voiceOne df bf' a f e bf') |
    \oneVoice \grace { bf8( } <c, f) a>2. |
    r8 d'!16( bf f8-.) f'4->( <c ef>8) |
    r8 d16( bf f8-.) f'4->( <c ef>8) |
    
    \barNumberCheck 49
    <bf d>2 <a c>4( |
    <bf d>2) <a c>4 |
    r8 f'16( ef  d8) c-. bf-. af!-. |
    g8( <ef' g>) <d f>-. <c ef>-. <bf d>-. <a c>-. |
    <bf d>2 <a c>4( |
    <bf d>2) <a c>4( |
    <bf d>4) r r |
    r8 <ef g>( <d f>-.) <c ef>-. <bf d>-. <a c>-. |
    
    \barNumberCheck 57
    <bf d>2 r4 |
    r8 <ef g>( <d f>-.) <c ef>-. <bf d>-. <a c>-. |
    <bf d>8-. f'( d) g,-. \appoggiatura { bf16 } af!4(\trill |
    g8-.) g'4( f a,8 |
    bf8-.) f'( d) bf-. \appoggiatura { bf16 } af!4(\trill |
    g8-.) g'(  ef)\noBeam c4\prall \acciaccatura { c8 } bf16-\slurShapeB ( a) |
    \appoggiatura { a4 } bf2. |
  }
  \repeat volta 2 {
    r8 f'( bf, c d ef
    
    \barNumberCheck 65
    \voiceOne f4) f2~ |
    f8 f( ef d c d |
    ef2.)~ |
    ef8 ef( d c bf c |
    d2.)~ |
    d8 ef( d c bf af |
    \oneVoice g8 f) ef4.(\trill d16 ef) |
    \appoggiatura { ef4 } f2. |
    
    \barNumberCheck 73
    s2. |
    \voiceOne bf2. |
    bf2. |
    \appoggiatura { <f af>8 } g2.~ |
    g8 af( bf f e f) |
    \appoggiatura { f8 } g2.~ |
    g8 af( bf f e f |
    \oneVoice g8) <af f'>-. q4( <g e'>) |
    
    \barNumberCheck 81
    r8 <df' bf'>-. q4( <c a'>) |
    r8 <gf ef'> q4( <f d'!>) |
    r8 <cf' af'>-. q4( <bf g'!>) |
    r8 cf( af' gf f ef |
    d!8 ef) ef4.(\trill d16 ef |
    d8 ef) ef4.(\trill d16 ef |
    d8 ef) ef4.(\trill d16 ef) |
    \appoggiatura { ef8 } f2. |
    
    \barNumberCheck 89
    r8 bf16( g ef8-.) bf'4( <f af>8) |
    r8 bf16( g ef8-.) bf'4( <f af>8) |
    <ef g>2 <d f>4( |
    <ef g>2) <d f>4 |
    r8 bf'16( af g8-.) f-. ef-. d-. |
    c8( <af' c>) <g bf>-. <f af>-. <ef g>-. <d f>-. |
    <ef g>2 <d f>4( |
    <ef g>2) <d f>4( |
    
    \barNumberCheck 97
    <ef g>2) r4 |
    r8 <c af'>( <bf g'>-.) <af f'>-. <g ef'>-. <f d'!>-. |
    <g ef'>2 r4 |
    r8 <c af'>( <bf g'>-.) <af f'>-. <g ef'>-. <f d'!>-. |
    \override Parentheses.font-size = #-3
    <\parenthesize g ef'>8-. bf'( g) c,-. \appoggiatura { ef16 } df4(\trill |
    c8-.) \osp #'(-1 . 0) d!16( ef  d8-.) c-. bf-. af-. |
    g8-. \osp #'(1 . 0) af16( bf  af8-.) g-. f-. ef-. |
    \osp #'(1 . 0) ef16( f g af ef4-.) d-. |
    
    \barNumberCheck 105
    \appoggiatura { d4-> } ef2. |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2.*24 |
    
    \barNumberCheck 25
    s2.*3 |
    r8 c'''-. \acciaccatura { bf } af_( g f ef |
    \voiceFour d8 c b c d ef |
    d8 c b c d ef |
    d8 c b c d ef) |
    \acciaccatura { \hideNoteHead c8 } b2( g4->)~ |
    
    \barNumberCheck 33
    g2 f4 |
    r4 r g->~ |
    g2 f4 |
    f4 s2 |
    s2. |
    \acciaccatura { \hideNoteHead bf8 } a2 f4->~ |
    f2 ef4 |
    r4 r f->~ |
    
    \barNumberCheck 41
    f2 ef4 |
    ef4 s2 |
    s2.*2 |
    s4 c2 |
    s2.*3 |
    
    \barNumberCheck 49
    s2.*8 |
    
    \barNumberCheck 57
    s2.*7 |
  }
  \repeat volta 2 {
    s2. |
    
    \barNumberCheck 65
    \voiceFour f'8 bf,( af g f g |
    af2.)~ |
    af8 af( g f ef f |
    g2.)~ |
    g8 g( f ef d ef |
    f4) s2 |
    s2.*2 |
    
    \barNumberCheck 73
    \oneVoice r8 f'-._( \acciaccatura { ef } df c bf af! |
    \voiceTwo g8 f e f g af |
    g8 f e f g af) |
    \acciaccatura { \hideNoteHead f8 } e2 c4~ |
    c2 bf4 |
    r4 r c~ |
    c2 bf4 |
    s2. |
    
    \barNumberCheck 81
    s2.*24 |
    
    \barNumberCheck 105
    s2. |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s2.*48 |
    
    \barNumberCheck 49
    s8 \voiceThree d'16( bf f8) f'4->( ef8) |
    s8 d16( bf f8) f'4->( ef8) |
    s2.*2 |
    s8 d,16( bf f8) f'4->( ef8) |
    s8 d16( bf f8) f'4->( ef8) |
    s2.*2 |
    
    \barNumberCheck 57
    s2.*7 |
  }
  \repeat volta 2 {
    s2. |
    
    \barNumberCheck 65
    s2.*6 |
    bf'2( a4 |
    \hideNoteHead bf2.) |
    
    \barNumberCheck 73
    s2.*16 |
    
    \barNumberCheck 89
    s2.*2 |
    \clef treble s8 g'16( ef bf8) bf'4( af8) |
    s8 g16( ef bf8) bf'4( af8) |
    s2.*2 |
    \clef bass s8 g,16( ef bf8) bf'4( af8) |
    s8 g16( ef bf8) bf'4( af8) |
    
    \barNumberCheck 97
    s2.*8 |
    
    \barNumberCheck 105
    s2. |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    <ef, ef'>4 r r |
    R2.*3 |
    r4 \clef treble bf'''8( af g f |
    ef4-.) f8( ef d c |
    bf4-.) \clef bass c8( bf af g |
    f4-.) bf8( af g f |
    
    \barNumberCheck 9
    ef2) r4 |
    ef'4-. f( bf, |
    g'8 ef bf g bf ef |
    g,4-.) af( f |
    bf4 af g |
    f4) g( ef |
    bf'4 bf,) r |
    ef2.-> |
    
    \barNumberCheck 17
    f,2.-> |
    f2.-> |
    <bf bf'>2.-> |
    df2.-> |
    c,2.-> |
    c2.-> |
    f2.-> |
    r4 \clef treble  f'''8( df bf g |
    
    \barNumberCheck 25
    \clef bass e8 d bf g e c |
    c,2. |
    f2.) |
    <f f'>2. |
    r4 \clef treble <f'' af>2~ |
    q4 q2~ |
    q4 q2 |
    \clef bass r8 g( d ef b c |
    
    \barNumberCheck 33
    af2.) |
    r8 g'( d ef b c |
    af2. |
    g2) r4 |
    R2. |
    r8 f'( c df a bf |
    gf2.) |
    r8 f'( c df a bf |
    
    \barNumberCheck 41
    gf2. |
    f2.) |
    \osp #'(0 . 2.5) f2.( |
    f,2.) |
    f2. |
    f2. |
    bf'2 f4( |
    bf2) f4 |
    
    \barNumberCheck 49
    r8 s \voiceTwo f2 |
    \oneVoice r8 s \voiceTwo f2 |
    \oneVoice d'2 bf4-. |
    ef4( f-.) f,-. |
    r8 s \voiceTwo f,2 | 
    \oneVoice r8 s \voiceTwo f2 |
    \oneVoice r8 bf'16( f bf,8-.) bf'-. af!-. f-. |
    ef4( f-.) f,-. |
    
    \barNumberCheck 57
    r8 bf'16( f bf,8-.) bf'-. af!-. f-. |
    \osp #'(-1 . 0) ef4( f-.) f,-. |
    bf2 \osp #'(-0.5 . 0) d4( |
    ef4-.) \osp #'(0 . 2.5) f( f, |
    bf2) \osp #'(-0.5 . 0) d4( |
    ef4-.) \osp #'(0 . 2.5) f( f,) |
    <bf bf'>2. |
  }
  \repeat volta 2 {
    bf2. |
    
    \barNumberCheck 65
    bf2. |
    bf2. |
    bf2. |
    bf2. |
    bf2. |
    bf4. af'8_( g f |
    \voiceTwo ef d c2 |
    \oneVoice <bf bf'>2.) |
    
    \barNumberCheck 73
    q2.-> |
    r4 <bf' df>2~ |
    q4 q2 |
    r8 c( g af e f |
    df2.) |
    r8 c'-\slurShapeC ( g af e f |
    df2. |
    <c) c'-\slurShapeD (>4. bf'8 af g |
    
    \barNumberCheck 81
    <f) f'-\slurShapeE (>4. ef'8 df c) |
    <bf, bf'>4.-\slurShapeF ( af'8 gf f |
    <ef) ef'-\slurShapeG (>4. df'8 cf bf) |
    <af, af'>2 q4_( |
    <bf af'>) <cf af'> q_( |
    <bf af'>) <cf af'> q_( |
    <bf af'>) <cf af'>( <cf a'>) |
    \osp #'(0 . 2.5) bf'4( bf,) r |
    
    \barNumberCheck 89
    ef'2 bf4( |
    ef2) bf4 |
    \clef treble r8 s \voiceTwo bf2 |
    \oneVoice r8 s \voiceTwo bf2 |
    \oneVoice g'2 ef4 |
    \clef bass \osp #'(-1 . 0) af,4( bf-.) bf,-. |
    r8 s \voiceTwo bf2 |
    \oneVoice r8 s \voiceTwo bf2 |
    
    \barNumberCheck 97
    \oneVoice r8 ef'16( bf  ef,8-.) ef'-. df-. bf-. |
    \osp #'(-1 . 0) af4( bf-.) bf,-. |
    r8 ef'16( bf  ef,8-.) ef'-. df-. bf-. |
    \osp #'(-1 . 0) af4( bf-.) bf,-. |
    ef2 \osp #'(-1 . 0) g4( |
    af4-.) bf-. bf,-. |
    ef2 \osp #'(-1 . 0) g4( |
    af4-.)\sostenutoOn bf-. bf,-. |
    
    \barNumberCheck 105
    <ef, ef'>2.-> |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.-\tweak Y-offset #0 \f |
    s2.*3 |
    s4 s2-\tweak Y-offset #0 \p |
    s4 s2\cresc |
    s2.*2 |
    
    \barNumberCheck 9
    s2.-\tweak Y-offset #-2 \f |
    s2.*2 |
    s4\sf s2-\tweak Y-offset #-1.5 \p-\tweak Y-offset #-1 \cresc |
    s2.*2 |
    \grace { s8-\tweak Y-offset #0.5 \mf } s2. |
    s2.\f |
    
    \barNumberCheck 17
    s2.*3 |
    s2.\mf |
    s2.*3 |
    s2.\f |
    
    \barNumberCheck 25
    s2.*3 |
    s2.\mf |
    s2.*4 |
    
    \barNumberCheck 33
    s2.*8 |
    
    \barNumberCheck 41
    s2.*6 |
    s2.-\tweak Y-offset #-5 \p |
    s2. |
    
    \barNumberCheck 49
    s2.*4 |
    s2.-\tweak Y-offset #-5.5 \f |
    s2.*3 |
    
    \barNumberCheck 57
    s4. s-\tweak Y-offset #0.5 \p |
    s2. |
    s8 s-\tweak extra-offset #'(0 . -0.5) \f s2 |
    s2.*4 |
  }
  \repeat volta 2 {
    s2.\p |
    
    \barNumberCheck 65
    s2.*8 |
    
    \barNumberCheck 73
    s2.-\tweak Y-offset #-5.5 \mf |
    s2.*6 |
    s8 s-\tweak Y-offset #-1.5 \p s2 |
    
    \barNumberCheck 81
    s8 s\f s2 |
    s8 s-\tweak Y-offset #-1.5 \p s2 |
    s8 s\f s2 |
    s8 s-\tweak Y-offset #-1.5 \p s2 |
    s2. |
    s2.\cresc |
    s2. |
    \grace { s8\f } s2. |
    
    \barNumberCheck 89
    s2.\p |
    s2. |
    s2.\cresc |
    s2.*3 |
    s2.\f |
    s2. |
    
    \barNumberCheck 97
    s2. |
    s8 s\> s2\! |
    s4. s-\tweak Y-offset #1 \p |
    s8 s-\tweak Y-offset #0.5 \> s2\! |
    s8 s\f s2 |
    s2.*3 |
    
    \barNumberCheck 105
    \grace { s4\> } s2.\! |
  }
}

tempi = {
  \repeat volta 2 {
    % Tempo 2. = 84 in the source, but this is much too fast
    \tempo "Allegro" 2. = 72
    s2.*56 |
    
    \barNumberCheck 57
    s2.*5 |
    \set Score.tempoHideNote = ##t
    \tempo 2. = 66 s4 \tempo 2. = 60 s \tempo 2. = 56 s |
    \tempo 2. = 52 s2. |
  }
  \repeat volta 2 {
    \tempo 2. = 72
    s2. |
    
    \barNumberCheck 65
    s2.*32 |
    
    \barNumberCheck 97
    s2.*7 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 2. = 66 s4 \tempo 2. = 60 s \tempo 2. = 56 s |
          
          \barNumberCheck 105
          \tempo 2. = 52 s2. |
        }
        {
          \tempo 2. = 63 s4 \tempo 2. = 56 s \tempo 2. = 50 s |
          
          \barNumberCheck 105
          \tempo 2. = 44 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*7 \break
  s2.*8 \break
  s2.*8 \break
  s2.*7 \pageBreak
  
  % page 2
  s2.*6 \break
  s2.*7 \break
  s2.*7 \break
  s2.*7 \break
  s2.*7 \pageBreak
  
  % page 3
  s2.*7 \break
  \grace { s8 } s2.*7 \break
  s2.*7 \break
  s2.*7 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}

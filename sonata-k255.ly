%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.255"
  source = "https://ks15.imslp.org/files/imglnks/usimg/e/e3/IMSLP914851-PMLP481789-E4550_11-14-Scarlatti_-_Keyboard_Sonatas,_L.436-450.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1.5) (0 . 2.5))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeE = \shape #'((0 . 1) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -0.5))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key c \major

}

rightHandUpper = \relative { 
  \repeat volta 2 {
    g''4.( |
    a4. |
    d,4.~ |
    d16 g f e d c |
    b8-.) c-. d-. |
    e16( g f e d c |
    d16 f e d c b) |
    \appoggiatura { b8 } c4. |
    
    \barNumberCheck 9
    r8 \voiceOne e( c') |
    \oneVoice r8 \voiceOne f,( d') |
    \oneVoice r8 \voiceOne e,( c'~ |
    \oneVoice c8 b16 a g8-.) |
    r8 \voiceOne e( c') |
    \oneVoice r8 \voiceOne d,( b') |
    \oneVoice r8 \voiceOne c,( a') |
    \oneVoice r8 \voiceOne b,( g') |
    
    \barNumberCheck 17
    \oneVoice r8 \voiceOne e( g,) |
    \oneVoice r8 \voiceOne d'( f,) |
    \oneVoice r8 \voiceOne e'( g,) |
    \oneVoice r8 \voiceOne d'( f,) |
    \oneVoice r8 \voiceOne d'( a) |
    \oneVoice r8 \voiceOne d( g,) |
    \oneVoice r8 \voiceOne d'( a) |
    \oneVoice r8 \voiceOne d( g,) |
    
    \barNumberCheck 25
    \oneVoice r8 \voiceOne g'( e) |
    \oneVoice r8 \voiceOne g( d) |
    \oneVoice r8 \voiceOne g( c,) |
    \oneVoice r8 \voiceOne g'( b,) |
    \oneVoice r8 \voiceOne g'( e) |
    \oneVoice r8 \voiceOne g( d) |
    \oneVoice r8 \voiceOne g( c,) |
    \oneVoice r8 \voiceOne g'( b,) |
    
    \barNumberCheck 33
    \oneVoice <g b>8( <a c> <b d>) |
    <b d>8( <c e> <b d>~ |
    q8 <a c> <g b>~ |
    \voiceOne b8 a16 g a8)\prall |
    \oneVoice r8 \voiceOne d4 |
    \oneVoice r8 \voiceOne d4 |
    \oneVoice r8 <b! d>( <c ef>) |
    r8 <b d>( <c ef>) |
    
    \barNumberCheck 41
    r8 <d f>( <c ef>) |
    r8 <d f>( <c ef>) |
    r8 <c ef fs> ( <bf d g>) |
    r8 <c ef fs> ( <bf d g>) |
    r8 \voiceOne <fs' a>( <g bf>) |
    \oneVoice r8 \voiceOne <fs a>( <g bf>) |
    \oneVoice r8 <ef a c>( <d g bf>) |
    \appoggiatura { <d bf'>8 } <c a'>4 <bf g'>8-. |
    
    \barNumberCheck 49
    <c a'>8-. <bf g'>-. <a fs'>-. |
    \appoggiatura { q8 } <g g'>4. |
    \oneVoice r8 \voiceOne d'4 |
    \oneVoice r8 \voiceOne d4 |
    \oneVoice r8 <b! d>( <c ef>) |
    r8 <b d>( <c ef>) |
    r8 <d f>( <c ef>) |
    r8 <d f>( <c ef>) |
    
    \barNumberCheck 57
    r8 <c ef fs> ( <bf d g>) |
    r8 <c ef fs> ( <bf d g>) |
    r8 \voiceOne <fs' a>( <g bf>) |
    \oneVoice r8 \voiceOne <fs a>( <g bf>) |
    \oneVoice r8 <ef a c>( <d g bf>) |
    \appoggiatura { <d bf'>8 } <c a'>4 <bf g'>8-. |
    <c a'>8-. <bf g'>-. <a fs'>-. |
    \appoggiatura { q8 } <g g'>4. |
    
    \barNumberCheck 65
    r8 \voiceOne fs'16( g d8) |
    \oneVoice R4. |
    r8 \voiceOne fs16( g d8) |
    \oneVoice R4. |
    r8 \voiceOne fs16( g d8)~ |
    \oneVoice d8 c-. b-. |
    a-.\prall g-. fs-. |
    g4 r8 |
    
    \barNumberCheck 73
    r8 \voiceOne fs'16( g d8) |
    \oneVoice R4. |
    r8 \voiceOne fs16( g d8) |
    \oneVoice R4. |
    r8 \voiceOne fs16( g d8)~ |
    \oneVoice d8 c-. b-. |
    a-.\prall g-. fs-. |
    \appoggiatura { fs8 } g4 r8 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    \osp #'(1 . 1) g8( g' d |
    \appoggiatura { c16 } b4 c8 |
    d8 g,) e'-. |
    \appoggiatura { g8 } f!4 e8-. |
    \appoggiatura { e8 } d4 c8-. |
    b8 c8.(\trill b32 c) |
    \appoggiatura { d8 } d4. |
    r8 \voiceOne g( e) |
    
    \barNumberCheck 89
    \oneVoice r8 \voiceOne g( d) |
    \oneVoice r8 \voiceOne g( cs,) |
    \oneVoice \appoggiatura { g'32 } f8.(\prall e16 d8) |
    r8 \voiceOne a'( f) |
    \oneVoice r8 \voiceOne a( e) |
    \oneVoice r8 \voiceOne a( ds,) |
    \oneVoice \appoggiatura { a'16 } gs8.(\prall fs16 e8) |
    r8 \voiceOne d( b') |
    
    \barNumberCheck 97
    \oneVoice r8 \voiceOne e,( c') |
    \oneVoice r8 \voiceOne d,( b') |
    \oneVoice r8 \voiceOne e,( c') |
    \oneVoice r8 \voiceOne c,( a') |
    \oneVoice r8 \voiceOne a,( f') |
    \oneVoice r8 \voiceOne f,( d') |
    \oneVoice r8 <e, gs b d>( c') |
    c8( b) a-. |
    
    \barNumberCheck 105
    b8-. a-. gs-. |
    a8-. <cs e>( <d f>) |
    r8 <a cs e g>( <d f>) |
    r8 <a cs e g>( f') |
    f8( e) d-. |
    e8-. d-. cs-. |
    d8( a') f-. |
    d8-. b!-. f-. |
    
    \barNumberCheck 113
    e8( g') e-. |
    c8-. bf8.(\trill a32 bf |
    a8 bf) c-. |
    d8( f,) e'-. |
    f8( c) g'-. |
    a8( c,) \grace { b'!32(-\slurShapeE \( } \afterGrace 15/16 b8)\trill
      { a32 b } |
    c8 c,\) g'-. |
    a8( f) \grace { b32(\( } \afterGrace 15/16 b8)\trill { a32 b\) } |
    
    \barNumberCheck 121
    \appoggiatura { b8*1/4 } c4. |
    r8 \voiceOne bf( af) |
    \oneVoice r8 \voiceOne bf( af) |
    \oneVoice r8 <b,! af'>( <c g'>) |
    r8 <b af'>( <c g'>) |
    r8 <d f>( <c ef>) |
    r8 <d f>( <c ef>) |
    r8 <g b d f>( ef') |
    ef8( d) c-. |
    d8-. c-. b-. |
    \appoggiatura { b8 } c4. |
    r8 \voiceOne c4 |
    \oneVoice r8 \voiceOne c4 |
    \oneVoice r8 <af b>( <g c>) |
    r8 <af b>( <g c>) |
    r8 <g b d>( <c ef>) |
    
    \barNumberCheck 137
    r8 <g b d>( <c ef>) |
    r8 <g b d f>( ef') |
    ef8( d) c-. |
    d8-. c-. b-. |
    \appoggiatura { b8 } c4. |
    r8 \voiceOne b'16( c g8) |
    \oneVoice R4. |
    r8 \voiceOne b16( c g8) |
    
    \barNumberCheck 145
    \oneVoice R4. |
    r8 \voiceOne b16( c g8)~ |
    \oneVoice g8 f-. e-. |
    d8-.\prall c-. b-. |
    \appoggiatura { b8 } c4. |
    r8 \voiceOne g'4 |
    \oneVoice R4. |
    r8 \voiceOne g4 |
    
    \barNumberCheck 153
    \oneVoice R4. |
    r8 \voiceOne g4 |
    \oneVoice <e g>8-. <d f>-. <c e>-. |
    \tuplet 3/2 { f16([ e d] } <c e>8-.) <b d>-. |
    \appoggiatura { q8 } c4. |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*8 |
    
    \barNumberCheck 9
    s8 \voiceFour c''4 |
    s8 d4 |
    s8 c4 |
    s4. |
    s8 c4 |
    s8 b4 |
    s8 a4 |
    s8 g4 |
    
    \barNumberCheck 17
    s8 e4 |
    s8 d4 |
    s8 e4 |
    s8 d4 |
    s8 d4 |
    s8 d4 |
    s8 d4 |
    s8 d4 |
    
    \barNumberCheck 25
    s8 g4 |
    s8 g4 |
    s8 g4 |
    s8 g4 |
    s8 g4 |
    s8 g4 |
    s8 g4 |
    s8 g4 |
    
    \barNumberCheck 33
    s4.*2 |
    s4 \hideNoteHead g8~ |
    g4 fs8 |
    s8 <a c>( bf) |
    s8 <a c>( bf) |
    s4.*2 |
    
    \barNumberCheck 41
    s4.*4 |
    s8 d4 |
    s8 d4 |
    s4.*2 |
    
    \barNumberCheck 49
    s4.*2
    s8 <a c>( bf) |
    s8 <a c>( bf) |
    s4.*4 |
    
    \barNumberCheck 57
    s4.*2 |
    s8 d4 |
    s8 d4 |
    s4.*4 |
    
    \barNumberCheck 65
    s8 g,4 |
    s4. |
    s8 g4 |
    s4. |
    s8 g4 |
    s4.*3 |
    
    \barNumberCheck 73
    s8 g4 |
    s4. |
    s8 g4 |
    s4. |
    s8 g4 |
    s4.*3 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s4.*7 |
    s8 g4 |
    
    \barNumberCheck 89
    s8 g4 |
    s8 g4 |
    s4. |
    s8 a4 |
    s8 a4 |
    s8 a4 |
    s4. |
    s8 b4 |
    
    \barNumberCheck 97
    s8 c4 |
    s8 b4 |
    s8 c4 |
    s8 a4 |
    s8 f4 |
    s8 d4 |
    s4.*2 |
    
    \barNumberCheck 105
    s4.*16 |
    
    \barNumberCheck 121
    s4. |
    s8 c'4 |
    s8 c4 |
    s4.*5 |
    
    \barNumberCheck 129
    s4.*3 |
    s8 <g bf>( af) |
    s8 <g bf>( af) |
    s4.*3 |
    
    \barNumberCheck 137
    s4.*5 |
    s8 c4 |
    s4. |
    s8 c4 |
    
    \barNumberCheck 145
    s4. |
    s8 c4 |
    s4.*3 |
    s8 b16( c g8) |
    s4. |
    s8 b16( c g8) |
    
    \barNumberCheck 153
    s4. |
    s8 \osp #'(0 . 1) b16( c g8 |
    \hideNoteHead e'8) s4 |
    s4.*2 |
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
    s4.*8 |
    
    \barNumberCheck 9
    s4.*4 |
    \voiceThree e'4.( |
    d4. |
    c4. |
    \override Parentheses.font-size = #-3
    \parenthesize b4.) |
    
    \barNumberCheck 17
    s4.*24 |
    
    \barNumberCheck 41
    s4.*4 |
    d4. |
    d4. |
    s4.*2 |
    
    \barNumberCheck 49
    s4.*8 |
    
    \barNumberCheck 57
    s4.*2 |
    d4. |
    d4. |
    s4.*4 |
    
    \barNumberCheck 65
    s4.*16 |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s4. |
    g,8( g' d |
    b4) c8-. |
    \osp #'(-1.5 . 0) d4( c8 |
    b4 c8 |
    d8-.) e( c) |
    s4.*2 |
    
    \barNumberCheck 89
    s4.*64 |
    
    \barNumberCheck 153
    s4.*5 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    c'8-\slurShapeA ( d e |
    f8 g a |
    b, c d |
    g,4.~ |
    g16 b a c b d |
    c4. |
    f,8-.) g4-\slurShapeB ( |
    c,4.) |
    
    \barNumberCheck 9
    c'4.( |
    <d f>4 b8 |
    c4 a8 |
    g4.) |
    \voiceTwo c4( a8 |
    b4 g8 |
    a4 fs8 |
    g4.) |
    
    \barNumberCheck 17
    \oneVoice <c, g'>4._( |
    <b g'>4. |
    <c g'>4. |
    <b g'>4.) |
    <fs' c'>4._( |
    <g b>4. |
    <fs c'>4. |
    <g b>4.) |
    
    \barNumberCheck 25
    <c e>4.( |
    <b d>4. |
    <a c>4. |
    <g d'>4.) |
    <c e>4.( |
    <b d>4. |
    <a c>4. |
    <g d'>4.) |
    
    \barNumberCheck 33
    g4.-\slurShapeC ( |
    b,4. |
    c4 cs8-.) |
    \osp #'(0 . 2.5) d4( d,8-.) |
    \clef treble fs''4( g8) |
    fs4( g8) |
    <d f!>4( <c ef>8) |
    <d f>4( <c ef>8) |
    
    \barNumberCheck 41
    \override DynamicTextSpanner.style = #'none
    <b f'>4(^\cresc <c g'>8) |
    <b f'>4( <c g'>8) |
    \clef bass <a c>4( <bf d>8) |
    <a c>4( <bf d>8) |
    \voiceTwo fs4(\! g8) |
    fs4( g8) |
    \oneVoice fs4( g8 |
    d4) ef8-. |
    
    \barNumberCheck 49
    c8-. d-. d,-. |
    <g g'>4 r8 |
    \clef treble fs''4( g8) |
    fs4( g8) |
    <d f!>4( <c ef>8) |
    <d f>4( <c ef>8) |
    <b f'>4(^\cresc <c g'>8) |
    <b f'>4( <c g'>8) |
    
    \barNumberCheck 57
    \clef bass <a c>4( <bf d>8) |
    <a c>4( <bf d>8) |
    \voiceTwo fs4(\! g8) |
    fs4( g8) |
    \oneVoice fs4( g8 |
    d4) ef8-. |
    c8-. d-. d,-. |
    g'8( a b! |
    
    \barNumberCheck 65
    c8 d fs, |
    g8 a b |
    c8 d fs, |
    g8 a b |
    c8 d fs, |
    \addStaccato {
      g8) a b |
      c d d, |
    }
    g8( a b |
    
    \barNumberCheck 73
    c8 d fs, |
    g8 a b |
    c8 d fs, |
    g8 a b |
    c8 d fs, |
    \addStaccato {
      g8) a b |
      c d d, |
    }
    g8( g,) r |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    R4. |
    \voiceTwo g'4. |
    g4.|
    g4.|
    g4.|
    g4.|
    \oneVoice g8( g,) r |
    <c' e>4.( |
    
    \barNumberCheck 89
    <bf d>4. |
    <a e'>4.) |
    <d, d'>4. |
    <d' f>4.( |
    <c e>4. |
    <b fs'>4.) |
    <e, e'>4. |
    <e' gs>4.( |
    
    \barNumberCheck 97
    a4. |
    <e gs>4. |
    a4.) |
    f4.-\slurShapeD ( |
    d4. |
    b4. |
    gs4 a8 |
    e4) f8-. |
    
    \barNumberCheck 105
    d8-. e-. e,-. |
    a4 d'8-. |
    cs4( d8) |
    cs4( d8 |
    a4) bf8-. |
    g8-. a-. a,-. |
    d8( e f |
    g8 a b |
    
    \barNumberCheck 113
    c4) c,8-. |
    d8-. e( c |
    f8 g) a-. |
    bf4 g8-. |
    a4 e8-. |
    f4 d8-. |
    e4 c8-. |
    f4 d8-. |
    
    \barNumberCheck 121
    c4. |
    <e' g>4( f8) |
    <e g>4( f8) |
    <d f>4( <ef g>8) |
    <d f>4( <ef g>8) |
    b4( c8) |
    % \after avoids decrescendo/crescendo conflict
    \after 1024 ^\cresc b4( c8) |
    b4( c8 |
    
    \barNumberCheck 129
    g4) af8-. |
    f8-.\! g-. g,-. |
    c4. |
    e'4( f8) |
    e4( f8) |
    \after 1024 ^\cresc <d f>4( ef8) |
    <d f>4( ef8) |
    <b d>4( c8) |
    
    \barNumberCheck 137
    <b d>4( c8) |
    b4(\! c8 |
    g4) af8-. |
    f8-. g-. g,-. |
    c'8-\slurShapeF ( d e! |
    f8 g g, |
    c8 d e |
    f8 g g, |
    
    \barNumberCheck 145
    c8 d e |
    f8 g g, |
    c8-.) d-. e-. |
    f8-. g-. g,-. |
    c,8( d e |
    \stemDown f8 g g, |
    c8 d e |
    f8 g g, |
    
    \barNumberCheck 153
    c8 d e |
    f8 g g, |
    c8-.) d-. f-. |
    f8( g-.) g,-. |
    \oneVoice \stemNeutral <c, c'>4. |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\p |
    s4.*3 |
    s4\< s16 s\! |
    s4.\mf |
    s4. |
    \grace { s8\> } s4.\! |
    
    \barNumberCheck 9
    s4.\p |
    s4. |
    s8 s\< s\! |
    s4\> s8\! |
    s4.-\tweak Y-offset #0.5 \p |
    s4.*3 |
    
    \barNumberCheck 17
    s4.\mf |
    s4.*3 |
    s4.\p |
    s4.*3 |
    
    \barNumberCheck 25
    s4.-\tweak Y-offset #0.5 \mf |
    s4.*3 |
    s4.\p |
    s4.*3 |
    
    \barNumberCheck 33
    s4\< s8\! |
    s4.\mf |
    s4.*2 |
    s8\p s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    
    \barNumberCheck 41
    s8 s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    s8\f s-\tweak Y-offset #-1 \> s\! |
    s8 s-\tweak Y-offset #-1 \> s\! |
    s8 s-\tweak Y-offset #-1 \> s\! |
    \grace { s8-\tweak Y-offset #-1 \> } s4.\! |
    
    \barNumberCheck 49
    s4. |
    \grace { s8-\tweak Y-offset #-1 \> } s4.\! |
    s8\p s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    
    \barNumberCheck 57
    s8 s-\tweak Y-offset #1 \> s\! |
    s8 s-\tweak Y-offset #1 \> s\! |
    s8-\tweak Y-offset #1 \f s\> s\! |
    s8 s\> s\! |
    s8 s\> s\! |
    \grace { s8\> } s4.\! |
    s4. |
    \grace { s8\> } s4.\! |
    
    \barNumberCheck 65
    s4.\p |
    s4.\cresc |
    s4.*4 |
    s4.\f |
    s4\> s8\! |
    
    \barNumberCheck 73
    s4.\p |
    s4.*6 |
    \grace { s8\> } s4.\! |
  }
  \repeat volta 2 {
    \barNumberCheck 81
    s4.-\tweak Y-offset #-2 \p |
    s4. |
    s4 s8\< |
    s4.\mf |
    s4.*2 |
    s8-\tweak Y-offset #-1 \> s4\! |
    s4.\p |
    
    \barNumberCheck 89
    s4.*2 |
    s4.-\tweak Y-offset #-2 \mf |
    s4.\p |
    s4.*2 |
    s4.-\tweak Y-offset #-2 \f |
    s4.\p |
    
    \barNumberCheck 97
    s4.*3 |
    s4.\p |
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 105
    s4.\f |
    s8 s\> s\! |
    s4\f\> s8\! |
    s4\> s8\! |
    s4.*4 |
    
    \barNumberCheck 113
    s4.*8 |
    
    \barNumberCheck 121
    \grace { s8-\tweak Y-offset #-1.5 \> } s4.\! |
    s4\p\> s8\! |
    s4\> s8\! |
    s4\mf\> s8\! |
    s4\> s8\! |
    s4\p\> s8\! |
    s4\> s8\! |
    s4-\tweak Y-offset #-0.5 \> s8\! |
    
    \barNumberCheck 129
    s4. |
    s4.-\tweak Y-offset #-1 \f |
    s4. |
    s4\p\> s8\! |
    s4\> s8\! |
    s4-\tweak Y-offset #1 \> s8\! |
    s4\> s8\! |
    s4-\tweak Y-offset #-1 \> s8\! |
    
    \barNumberCheck 137
    s4-\tweak Y-offset #-1 \> s8\! |
    s4-\tweak Y-offset #-2 \f-\tweak Y-offset #-1.5 \> s8\! |
    s4.*2 |
    s4-\tweak Y-offset #-0.5 \> s8\! |
    s4.\p |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 145
    s4.*3 |
    s4.\f |
    s4-\tweak Y-offset #-1.5 \> s8\! |
    s4.\p |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 153
    s4.*2 |
    s4.\f |
    s4. |
    \grace { s8\> } s4.\! |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Aleggro" 4. = 88
    s4.*72 |
    
    \barNumberCheck 73
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    \tempo 4. = 60 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 88
    \barNumberCheck 81
    s4.*72 |
    
    \barNumberCheck 153
    s4.*3 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          \tempo 4. = 60 s4. |
        }
        {
          \tempo 4. = 76 s8 \tempo 4. = 66 s \tempo 4. = 58 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  \grace { s8 } s4.*9 \break
  s4.*9 \break
  s4.*9 \break
  s4.*8 \break
  s4.*8 \pageBreak
  
  % page 2
  s4.*9 \break
  s4.*10 \break
  s4.*11 \break
  s4.*9 \break
  s4.*9 \break
  s4.*9 \pageBreak
  
  % page 3
  s4.*9 \break
  s4.*8 \break
  s4.*9 \break
  s4.*8 \break
  s4.*8 \break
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

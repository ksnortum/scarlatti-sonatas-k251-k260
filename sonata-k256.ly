%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in F major"
  opus   = "K.256"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/6/6b/IMSLP914769-PMLP508210-E4485_33-37-Scarlatti_-_Keyboard_Sonatas,_L.221-232.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -2)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -2)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 2) (0 . -2)) \etc
slurShapeE = \shape #'((0 . 0) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeG = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'((0 . 0) (0 . -0.5) (0 . 0.5) (0 . -0.5)) \etc
slurShapeI = \shape #'((0 . 0) (0 . -0.5) (0 . 0.5) (0 . -0.5)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -3))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . -2) (4 . 2) (4 . -2.5)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -3) (0 . -1) (0 . 1))
                      ) \etc
slurShapeM = \shape #'((0 . 0) (0 . 0) (0 . 2) (0 . 0.5)) \etc
slurShapeN = \shape #'(
                        ((0 . 2) (0 . 1) (0 . 1) (0 . 0.5))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . 2))
                      ) \etc
slurShapeO = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeP = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/4
  \key f \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    f'16.(\prall e32 f16. g32  <f a>8) <d bf'>( <e c'> <c bf'>) |
    \voiceOne a'16.-\slurShapeB ( g32 a16. bf32 \oneVoice <a c>8)
      <bf d>-\slurShapeA ( <a c> <g bf> |
    <f a>8 <c g'> <a f'> <c g'> <f a> <c g'> |
    <f a>4.) r8 g( e |
    f2) \grace { f32( } f8)-\slurShapeE (\trill f32 e f g |
    a8) c-. \grace { f32( } f8.)(\trill e32 d  c8) c-. |
    \grace { f32( } f8.)-\slurShapeD (\trill e32 d  c16. d32 c16. bf32
      a16. bf32 a16. g32 |
    f16.) g'32( f16. e32)  e16.( d32) d16.( c32) \grace { bf32( }
      bf8.)-\slurShapeG (\trill a32 bf) |
    
    \barNumberCheck 9
    \appoggiatura { bf8 } a2 r4 |
    r4 f16.(\prall e32 f16. d32  e16.\prall d32 e16. fs32) |
    \appoggiatura { fs8 } g4 g16.(\prall f32 g16. e32
      f16.\prall e32 f16. gs32) |
    \appoggiatura { gs8 } a4 a16.(\prall ^\trillNatural g32 a16. f32
      g16.\prall f32 g16. a32) |
    \grace { bf!32( c } d8.)( c32 bf)  \grace { a32( bf } c8.)( bf32 a)
      \grace { g32( a bf c } \stemDown bf8.)( a16) |
    \voiceOne \osp #'(3 . 2.5) a8( b4 c16 a g4) |
    \oneVoice c16.(\prall ^\aTempo b32 c16. d32  <c e>8) <a f'>( <b g'> <g f'> | \break % TOOD remove
    <c e>4.) r8 d( b |
    
    \barNumberCheck 17
    c8) g'-. \grace { c32( } c8.)(\trill b32 a  g8) g-. |
    \grace { c32( } c8.)(\trill b32 a  g16. a32 g16. f32  e16. f32 e16. d32 |
    c16. d32 c16. b32  a16.) a'32( f16. d32  c8 b |
    c8) d\( e f g gs~ |
    gs16 a a,8~  a16 b c d  \grace { c32( d e } d8.)\trill c32 d |
    c16\)-\slurShapeK _( e c g  e c g e) r4 |
    c''16.(\prall b32 c16. d32  e8) e \voiceOne e4->~ |
    e8[ g( cs, d)]  d16.-\slurShapeL (\prall cs32 d16. e32 |
    
    \barNumberCheck 25
    f16. g32 a16. bf32  d,8) a16( d)  \appoggiatura { d16 } cs8 g16( cs) |
    \appoggiatura { cs16 } d8. \osp #'(1 . 1) d16(  f,16 d' e, cs'! d8)
      \oneVoice r |
    d16.(\prall cs32 d16. e32  f8) f \voiceOne f4->~ |
    f8[ a( ds, e)]  e16.-\slurShapeM (\prall ^\trillSharp ds32 e16. fs32 |
    g16. a32 b16. c32 e,8) b16( e) \appoggiatura { e16 } ds8 a16( ds) |
    \appoggiatura { ds16 } e8. e16( \oneVoice gs,16. b32 a16. c32)
      \appoggiatura { c8 } b4 |
    gs16.(\prall fs32 gs16. a32  b8 c d e) |
    b16.(\prall a32 b16. c32  d8 c b a) |
    
    \barNumberCheck 33
    gs16.(\prall fs32 gs16. a32  b8 c d e) |
    b16.(\prall a32 b16. c32  d8 c b c) |
    % First beat, d and c are sixteenth notes in the source
    \grace { c32( d } e8.)( d32 c  b8) <gs f'>( <a e'> <b d>) |
    \appoggiatura { d16 } c8( b16 a) <e a>4 \afterGrace 15/16 <d gs>(\trill
      { fs 32 gs } |
    \override Parentheses.font-size = #-3
    <\parenthesize c, a'>4) r8 <g'! a>^(~ <f a> <e gs>
    a4) c,8 \osp #'(1 . 0) a'( b,[ gs'] |
    <\parenthesize a, a'>8)\noBeam e''( a g! f <gs, e'>~ |
    \voiceOne e'16 d c b \appoggiatura { d16 } c8 b16 a \appoggiatura { c16 }
      b8 a16 gs) |
    
    \barNumberCheck 41
    \osp #'(0 . -0.5) gs8.( a16  c,16. a'32 b,16. gs'32
      <\parenthesize a, a'>4) |
  }
  \repeat volta 2 {
    \oneVoice cs'16.(\prall ^\aTempo b32 cs16. d32  e8 f g a) |
    e16.(\prall d32 e16. f32  g8 f e d) |
    cs16.(\prall b32 cs16. d32  e8 f g a) |
    e16.(\prall d32 e16. f32  g8 f e f) |
    \grace { f32( g } a4.)( g16 f e4) |
    d16.(\prall cs32 d16. e32  <d f>8) <a e'>( <f d'> <a e'> |
    <d f>4) r r8 a'-. |
    
    \barNumberCheck 49
    \grace { d32( } d8.)(\trill c32 bf  a8) a-.  \grace { d32( }
      d8.)(\trill c32 bf |
    a16. bf32 a16. g32  a16. g32 f16. e32  f16. e32 d16. cs32 |
    d16. g32 f16. e32)  e16( f e d)  s8. \voiceOne a'16( |
    \grace { g8 } fs4) s c16( bf) bf( g' |
    \grace { f!8 } e4) s \oneVoice bf16( a f'8~ |
    f16. e32 d16. c32  d16. c32 bf16. a32  g16. a32 g16. f32) |
    \voiceOne \osp #'(2.5 . 2.5) a8( b4 c16 a g8) \oneVoice r |
    f'16.(\prall ^\aTempo e32 f16. g32  <f a>8) <d bf'!>( <e c'> <c bf'> |
    
    \barNumberCheck 57
    <f a>4) r r8 c'-. |
    \grace { f,32( } f8.)(\trill e32 d  c8) c'-.  \grace { f,32( }
      f8.)(\trill e32 d |
    c8) a'16.( bf32  c16. bf32 a16. g32  f16. e32 d16. c32) |
    \appoggiatura { c16 } bf8-\slurShapeO ( a16 g  f g32 f e f g16)
      \appoggiatura { a16 } g4(\trill |
    f8) f'( <f g> <ef a> <d bf'> <c c'> |
    <d d'>8) d( <d e!> <c f> <bf g'> <a a'>) |
    \acciaccatura { c8 } bf8-\slurShapeQ ( g  e16) bf'( a g  \stemUp a bf b c |
    cs16 d bf! g  f g32 f e f g16) \appoggiatura { a16 } g4(\trill |
    
    \barNumberCheck 65
    \stemNeutral f8) f'( <f g> <ef a> <d bf'> <c c'> |
    <d d'>8) d( <d e!> <c f> <bf g'> <a a'>) |
    \acciaccatura { c8 } bf8( g  e16) bf'( a g  \stemUp a bf b c |
    cs16 d bf! g  f g32 f e f g16) \appoggiatura { a16 } g4(\trill |
    \stemNeutral f8) <a f'>16( <bf g'> \voiceOne f'8)
      \osp #'(0 . -0.5) c4( bf8 |
    \oneVoice <f a>8) <a f'>16( <bf g'> \voiceOne f'8) c4( bf8) |
    \set subdivideBeams = ##t
    \omit TupletBracket
    \oneVoice \tuplet 3/2 8 { a16( bf c  bf a g } \set subdivideBeams = ##f
      f g32 f e f g16)  g8.(\trill f32 g |
    f8) <a f'>16( <bf g'> \voiceOne f'8) \osp #'(0 . -0.5) c4( bf8 |
    
    \barNumberCheck 73
    \oneVoice <f a>8) <a f'>16( <bf g'> \voiceOne f'8) c4( bf8) |
    \set subdivideBeams = ##t
    \oneVoice \tupletOff \tuplet 3/2 8 { a16( bf c  bf a g }
      \set subdivideBeams = ##f f g32 f e f g16)  g8.(\trill f32 g |
    f8) <f f'>4 <g g'>8( <a a'> <bf bf'> |
    <a a'>8) <f f'>4 \osp #'(-1 . 0) g16( g'  a, a' bf, bf') |
    b16( c cs d  f, g32 f e f g16-.) \grace { f32( g a } g8.)(\trill f32 g |
    f4) r r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2. |
    \voiceFour \osp #'(0 . 0.5) f'8..( g32 \hideNoteHead a8) s4. |
    s2.*6 |
    
    \barNumberCheck 9
    s2.*5 |
    f2( e4) |
    s2.*2 |
    
    \barNumberCheck 17
    s2.*6 |
    s2 g16.(\prall f32 g16. a32 |
    bf!2) r4 |
    
    \barNumberCheck 25
    a4 r8 a r g |
    f4 f8( e d)\noBeam s |
    s2 a'16.(\prall _\trillNatural gs32 a16. b32 |
    c2) r4 |
    b4 r8 b r a |
    g4 s2 |
    s2.*2 |
    
    \barNumberCheck 33
    s2.*4 |
    s4. \hideNotes g8-\slurShapeN ( f e~ |
    \unHideNotes e16 d c b \hideNoteHead c8) s4. |
    s2 s8 \hideNoteHead gs'( |
    a4) e d~ |
    
    \barNumberCheck 41
    d4 s2 |
  }
  \repeat volta 2 {
    s2.*7 |
    
    \barNumberCheck 49
    s2.*2 |
    s2 d'16^( e d) c!(~ |
    c8 ef4-> d16 c) s8 bf8(~ |
    bf8 d4 c16 bf) s4 |
    s2. |
    f4 f( e8) s |
    s2. |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s2.*4 |
    s4 a8 f( c4 |
    \hideNoteHead f8) s a f( c4) |
    s2. |
    s4 a'8 f( c4 |
    
    \barNumberCheck 73
    \hideNoteHead f8) s a f( c4) |
    s2.*5 |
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
    s2.*4 |
    \voiceThree a16.-\slurShapeC ( g32 a16. bf32 \hideNoteHead c8) s4. |
    s2.*3 |
    
    \barNumberCheck 9
    s2.*16 |
    
    \barNumberCheck 25
    s2.*6 |
    b16.(\prall a32 b16. c32  d8 c b a) |
    gs16.(\prall fs32 gs16. a32  b8 c d c) |
    
    \barNumberCheck 33
    b16.(\prall a32 b16. c32  d8 c b a) |
    gs16.(\prall fs32 gs16. a32  b8 c b a) |
    \override Parentheses.font-size = #-1
    \voiceTwo \parenLeft \parenthesize <a c>4^( \once \omit Flag
      \parenRight \parenthesize <gs b>8) s4. |
    \voiceThree s4 c( b) |
    s2.*4 |
    
    \barNumberCheck 41
    s2. |
  }
  \repeat volta 2 {
    e16.(\prall d32 e16. f32  g8 f e d) |
    cs16.(\prall b32 cs16. d32  e8 f g f) |
    e16.(\prall d32 e16. f32  g8 f e d) |
    cs16.(\prall b32 cs16. d32  e8 f g f) |
    <d f>4( <cs e>2) |
    s2.*2 |
    
    \barNumberCheck 49
    s2.*24 |
    
    \barNumberCheck 73
    s2.*6 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R2.*3 |
    f16.(\prall e32 f16. g32  <f a>8) <d bf'>( <e c'> <c bf'>) |
    \voiceTwo \osp #'(0 . 0.5) f8..( g32 \oneVoice <a c>8)
      <bf d>-\slurShapeF ( <a c> <g bf> |
    <f a>8 <c g'> <a f'> <c g'> <f a> <c g'> |
    <f a>8 <c g'> <a f'> <c g'> <f a> <g bf> |
    <a c>8 <g bf> <a c> <f a> g[ c,] |
    
    \barNumberCheck 9
    f4 f,) r |
    f'16.-\slurShapeH (\prall e32 f16. g32  a8 b c[ c,]) |
    g'16.-\slurShapeI (\prall fs32 g16. a32  bf!8 cs d[ d,]) |
    % Second beat, straight eighths according to an urtext
    a'16.-\slurShapeJ (\prall ^\trillNatural gs32 a16. b32  c!8 d e[ c] |
    d8 e f[ a,] bf8. b16 |
    c4 c, c,) |
    R2. |
    c''16.(\prall b32 c16. d32  <c e>8) <a f'>( <b g'> <g f'> |
    
    \barNumberCheck 17
    <c e>8) <g d'>( <e c'> <g d'> <c e> <g d'> |
    <e c'>8 <g d'> <c e> <d f> <e g> <f a> |
    <e g>8 c f[ f,] g4 |
    <c, c'>4) r r |
    f4( g g, |
    <c, c'>4) r c8 r |
    R2. |
    g'2( bf4 |
    
    \barNumberCheck 25
    <a d f>2) <a e'>4( |
    <d, d'>2) r4 |
    R2. |
    a'2( c4 |
    <b e g>2) <b fs'>4( |
    <e, e'>2) r4 |
    \voiceTwo e'2. |
    d2. |
    
    \barNumberCheck 33
    e2. |
    d2(~ d8 ds) |
    \voiceTwo e4~ e8\noBeam \oneVoice <d! b'>( <c a'> <b g'> |
    <c a'>8 <d b'>) \voiceTwo e2 |
    \oneVoice a,16.(\prall ^\trillNatural gs32 a16. b32  c8) cs( d e |
    f8 e16 d e4 e,) |
    a16.(\prall ^\trillNatural gs32 a16. b32  c8) cs( d e |
    f8 e16 d e4 e, |
    
    \barNumberCheck 41
    a2.) |
  }
  \repeat volta 2 {
    \voiceTwo a'2. |
    g2. |
    a2. |
    g2(~ g8 gs) |
    a2. |
    \oneVoice R2. |
    d16.(\prall cs32 d16. e32  <d f>8) <a e'>( <f d'> <a e'> |
    
    \barNumberCheck 49
    <d f>8 <a e'> <f d'> <a e'> <d f>8 <a e'> |
    <d f>8 <e g> <f a> <e g> <d f>) a( |
    bf8 g a4 a, |
    d4) d( g |
    c,4) c( f |
    bf4) bf( b |
    c4 c, c,) |
    R2. |
    
    \barNumberCheck 57
    \clef treble f''16.(\prall e32 f16. g32  <f a>8) <d bf'>( <e c'> <c bf'> |
    <f a>8) <c g'>( <a f'> <c g'> <f a> <c g'> |
    <f a>4) \clef bass <f, a>8( <g bf> <a c>) <f a>( |
    bf8 d c4 c, |
    f2) f,4( |
    bf2) bf4-\slurShapeP ( |
    c2 f4 |
    bf4 c c, |
    
    \barNumberCheck 65
    f2) f,4( |
    bf2) bf4( |
    c2 f4 |
    bf4 c c, |
    <f, f'>4) f'( e |
    <f, f'>4) f'( e |
    f8 bf, c4 c, |
    f4) f'( e |
    
    \barNumberCheck 73
    <f, f'>4) f'( e |
    f8 bf, c4 c,) |
    f'8 <a c>16( <bf d>  <a c>8) <g bf>( <f a> <e g> |
    f8) <a c>16( <bf d>  <a c>8) <g bf>( <f a> <e g> |
    f8 bf,! <c f a>4) <c e bf'>\sd |
    <f, f'>4\su r r |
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
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\mf s\p |
    s4.-\tweak Y-offset #-2 \mf s\p |
    s2. |
    s4.\mf s\p |
    s4.-\tweak Y-offset #0.5 \mf s\p\< |
    s8 s\p s2 |
    s2. |
    s16. s32-\tweak Y-offset #-1.5 \mf s8 s2 |
    
    \barNumberCheck 9
    \grace { s8\> } s4 s2\! |
    s4\mf s4...\p\< s32\! |
    s4\mf s4...\p\< s32\! |
    s4-\tweak X-offset #-2.5 -\tweak extra-offset #'(0 . 0.7) \mf
      s4...\p\< s32\! |
    s2.\mf |
    s2.^\pocoRit |
    s4.-\tweak Y-offset #-2 \mf s-\tweak Y-offset #-2 \p |
    s4.\mf s\p |
    
    \barNumberCheck 17
    s8 s\mf s2 |
    s2.*2 |
    s8 s\p\< s4. s8\! |
    s2.\mf |
    s2. |
    s2\p s8..-\tweak Y-offset #-1.5 \< s32\! |
    s2\mf s8..\< s32\! |
    
    \barNumberCheck 25
    s4-\tag midi \ff s2\p\cresc |
    s4\mf s-\tweak Y-offset #-1 \> s\! |
    s2\p s32 s8.-\tweak Y-offset #-1 \< s32\! |
    s2\mf s8..\< s32\! |
    s4.\tag midi \ff s\p\cresc |
    s2\mf \grace { s8\> } s4\! |
    s2.\mf |
    s4 s4.\> s8\! |
    
    \barNumberCheck 33
    s2.\p |
    s2. |
    s4.\mf s\p |
    s4\< s\mf \afterGrace 15/16 s\> { s32 s\! } |
    s4.-\tweak Y-offset #0.5 \p s4-\tweak Y-offset #-1 \> s8\! |
    s2. |
    s8 s\mf s2 |
    s2. |
    
    \barNumberCheck 41
    s2\dimERall s4\p |
  }
  \repeat volta 2 {
    s2.\mf |
    s4 s4.\> s8\! |
    s2.\p |
    s2. |
    s2\mf\> s4\! |
    s4.-\tweak Y-offset #-3 \mf s-\tweak Y-offset #-3 \p |
    s4.\mf s4\p s8\mf |
    
    \barNumberCheck 49
    s2.*2 |
    s4 s4.-\tweak Y-offset #1 \> s8\! |
    s4.\mf s\p |
    s4.\mf s8\p s\< s\! |
    s2. |
    s2.^\pocoRit |
    s4.\mf s\p |
    
    \barNumberCheck 57
    s4.\mf s4\p s8\mf |
    s2.*3 |
    s8 s\p\< s4. s8\! |
    s8\mf s\p\< s4. s8\! |
    s2.-\tweak Y-offset #1 \mf |
    s2. |
    
    \barNumberCheck 65
    s8 s\p\< s4. s8\! |
    s8\mf s\p\< s4. s8\! |
    s2.\mf |
    s2. |
    s8 s\mf s2 |
    s8 s\p s2 |
    s2.-\tweak Y-offset #1 \cresc |
    s8\f s\mf s2 |
    
    \barNumberCheck 73
    s8 s\p s2 |
    s2.-\tweak Y-offset #1.5 \cresc |
    s8\f s\mf s2 |
    s4. s\< |
    s2.\f |
    s2. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante" 4 = 84
    s2.*8 |
    
    \barNumberCheck 9
    s2.*5 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 76 s4 \tempo 4 = 69 s \tempo 4 = 63 s |
    \tempo 4 = 84
    s2.*2 |
    
    \barNumberCheck 17
    s2.*24 |
    
    \barNumberCheck 41
    \tempo 4 = 76 s4 \tempo 4 = 69 s \tempo 4 = 63 s |
  }
  \repeat volta 2 {
    \tempo 4 = 84
    s2.*7 |
    
    \barNumberCheck 49
    s2.*6 |
    \tempo 4 = 76 s4 \tempo 4 = 69 s \tempo 4 = 63 s |
    \tempo 4 = 84
    s2. |
    
    \barNumberCheck 57
    s2.*16 |
    
    \barNumberCheck 73
    s2.*4 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 80 s4 \tempo 4 = 76 s \tempo 4 = 72 s |
          \tempo 4 = 69 s2. |
        }
        {
          \tempo 4 = 76 s4 \tempo 4 = 69 s \tempo 4 = 63 s |
          \tempo 4 = 40 s4 \tempo 4 = 84 s2 |
          }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*3 \break
  s2.*3 \break
  \grace { s32 } s2.*3 \break
  s2.*3 \break
  \grace { s16 } s2.*3 \pageBreak
  
  % page 2
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 3
  s2.*3 \break
  s2.*4 \break
  s2.*4 \break
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 4
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  \grace { s16 } s2.*3 \pageBreak
  
  % page 5
  \grace { s8 } s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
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

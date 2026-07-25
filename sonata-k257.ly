%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in F major"
  opus   = "K.257"
  source = "https://s9.imslp.org/files/imglnks/usimg/8/8e/IMSLP915046-PMLP508380-E4466_32-34-Scarlatti_-_Keyboard_Sonatas,_L.161-175.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -0.5) (0 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeB = \shape #'((0 . -1.5) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeC = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                        ((0 . 0) (0 . 0) (0 . 0.5) (0 . 1))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 1))
                      ) \etc
slurShapeF = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 1) (0 . 2) (0 . -3))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . -2))
                      ) \etc
slurShapeH = \shape #'((0 . 0) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . 0.5)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -1) (0 . 1) (0 . 0))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . -1) (0 . 1) (0 . 0)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeM = \shape #'((0 . 0) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeN = \shape #'(
                        ((0 . -0.5) (0 . 0.5) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . 1.5)) \etc
slurShapeQ = \shape #'(
                        ((0 . -0.2) (0 . -0.2) (0 . -0.2) (0 . -0.2))
                        ((0 . -0.2) (0 . -0.2) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/4
  \key f \major
  \beamEighths.24
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    f'8-. f'-. \afterGrace 15/16 e,4->(\trill { d32 e } |
    f16)( g a bf  c e g bf,) |
    a4(\prall g8) r |
    r16 c( bf c  d e f c |
    bf16) bf( a bf  c d e bf |
    a16) c-\slurShapeB ( b d  c e d c |
    f16 e d c  b a g f |
    c'8-.) c'-. \afterGrace 15/16 b,4-\slurShapeC (\trill { a32 b } |
    
    \barNumberCheck 9
    c16 d e f  g b d f,) |
    e4(\prall d8) r |
    r16 g16( f g  a f g e |
    f16) f( e f  g e f d |
    e16) g( f e  a d, c g' |
    b,16 f' e d  g c, b f' |
    e8.) g16( f8-.) e-. |
    d8.( e32 f e8-.) d-. |
    
    \barNumberCheck 17
    c8.( d32 e d8-.) c-. |
    b16-. f'( e d  e c d b |
    c16) g'-\slurShapeF ( f ef  af d, c g' |
    b,16 f' ef d  g c, b f' |
    ef16) g( f ef  af d, c g' |
    b,16 f' ef d  g c, b f' |
    ef8) g( f-.) ef-. |
    d8-. c-. b-. c-. |
    
    \barNumberCheck 25
    d8.->( g16 f8-.) e-. |
    d8.( e32 f e8-.) d-. |
    c8.( d32 e d8-.) c-. |
    b16-. f'( e d e c d b |
    c8.) g'16( a8-.) g-. |
    \grace { f32( } f8.)(\trill e32 d g8-.) f-. |
    \grace { e32( } e8.)(\trill d32 c f8-.) e-. |
    d16-. d( e f  e d c b |
    
    \barNumberCheck 33
    c16) g'-\slurShapeH ( f g  a f b g |
    c16 g a f  e d c b |
    c16) g-\slurShapeI ( f g  a f b g |
    c16 g a f  e d c b |
    c4) r |
  }
  \repeat volta 2 {
    c8.-. c'16( bf!8-.) a-. |
    g8-. f-. e-. f-. |
    g8.( c16 bf8-.) a-. |
    
    \barNumberCheck 41
    g8.( a32 bf a8-.) g-. |
    f16-. c'_( bf a  d g, f c' |
    e,16 bf' a g  c f, e bf' |
    a16) a'( g f  bf e, d a' |
    cs,16 g' f e  a d, cs g' |
    f16) a( g f  bf e, d a' |
    cs,16 g' f e  a d, cs g' |
    f8.) a16( g8-.) f-. |
    
    \barNumberCheck 49
    e8.( f32 g f8-.) e-. |
    d8.( e32 f e8-.) d-. |
    cs16-. g'( f e  f8-.) \grace { g32( } \afterGrace 15/16 g8)(\trill
      { f16 g } |
    a4.) g8( |
    fs8-.) ef-. d-. c-. |
    b8( af'-.) g-. f-. |
    e!8-. df-. c-. bf-. |
    a!8( gf'-.) f-. ef-. |
    
    \barNumberCheck 57
    df8-. c-. bf-. af-. |
    g8( af) g-. f-. |
    e8( f) e( f) |
    g16-. c'-\slurShapeM ( bf af  df g, f c' |
    e,16 bf' af g  c f, e bf' |
    af16) c-\slurShapeN ( bf af  df g, f c' |
    e,16 bf' af g  c f, e bf' |
    af8-.) c( bf-.) af-. |
    
    \barNumberCheck 65
    g8-. f-. e!-. f-. |
    g8. e16( f8-.) e-. |
    d8.( e32 f e8-.) d-. |
    c8.( d32 e d8-.) c->-\slurShapeP (~ |
    c16 bf a g  a f g e |
    f8.) c'16( d8-.) c-. |
    \grace { bf32( } bf8.)_(\trill a32 g c8-.) bf-. |
    \grace { a32( } a8.)(\trill g32 f bf8-.) a->-\slurShapeQ _(~ |
    
    \barNumberCheck 73
    a16 g a bf  a f g e |
    f8.) f'16(  d f c f |
    bf,8.) f'16(  c f bf, f' |
    a,8.) \osp #'(0 . 2.5) f'16( bf,8-.) a(~ |
    a16 g a bf  a g f e |
    f16) c'( bf c  d bf e c |
    f16 g a bf  a g f e |
    f16) \osp #'(-0.5 . 1) c( bf c  d bf e c |
    
    \barNumberCheck 81
    f16 f, bf g  <f a>8-.) <e g>-. |
    f4-> r |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R2 |
    f8-. f'-. \afterGrace 15/16 e,4->-\slurShapeA (\trill { d32 e } |
    f16 g a bf  c e g bf, |
    a4)
    << 
      { 
        \voiceTwo bf8( a |
        g4 a8 g |
      } 
      \new Voice {
        \voiceThree f'4(~ |
        f8 e f4) |
      } 
    >>
    \oneVoice f,8) f'( e c |
    d4 g, |
    <c, c'>4-.) r |
    
    \barNumberCheck 9
    \clef treble c'8-. c'-. \afterGrace 15/16 b,4(\trill { a32 b } |
    c16 d e f  g b d f, |
    e4)
    << 
      { 
        \voiceTwo f8-\slurShapeE ( e |
        d4 e8 d |
      } 
      \new Voice {
        \voiceThree c'4-\slurShapeD (~ |
        c8 b c4) |
      } 
    >>
    \oneVoice c,4) f8-. e-. |
    <d f>4 <e g>8-. <d f>-. |
    c16( g' f e \clef bass a, a' g, g' |
    f,16) f'( e d  g, g' f, f' |
    
    \barNumberCheck 17
    e,16) e'( d c  f, f' e, e' |
    d8-.) c-. g4->( |
    c4) \clef treble f8-. ef-. |
    <d f>4 <ef g>8-. <d f>-. |
    <c g'>4 f8-. ef-. |
    <d f>4 <ef g>8-. <d f>-. |
    c16( c' bf,! bf'!  af, af' g, g' |
    \clef bass f,16 f' ef, ef'  d, d' c, c' |
    
    \barNumberCheck 25
    g16) g'( f e!  a, a' g, g' |
    f,16) f'( e d  g, g' f, f' |
    e,16) e'( d c  f, f' e, e' |
    d8-.) c-. g4-> |
    c,,16-. e'( d c  f, f' e, e' |
    d,16) d'( c b  e, e' d, d' |
    c,16) c'-\slurShapeG _( b a  d, d' c, c' |
    f,4 g |
    
    \barNumberCheck 33
    c8) \osp #'(0 . -0.5) e( f d |
    \stemDown e8 f g g, |
    c8) e( f d |
    e8 f g-.) g,-. |
    \stemNeutral <c, c'>4-> r |
  }
  \repeat volta 2 {
    c'16-. c'( bf! a  d, d' c, c' |
    bf,16 bf' a, a'  \stemDown g, g' f, f' |
    c16) c'( bf a  d, d' c, c' |
    
    \barNumberCheck 41
    bf,16) bf'( a g  c, c' bf, bf' |
    \stemNeutral a,4) <bf' d>8-. <a c>-. |
    <g bf>4 <a c>8-. <g bf>-. |
    <f c'>4 <g bf>8-. <f a>-. |
    <e g>4 <f a>8-. <e g>-. |
    <d a'>4 <f a>8-. <e g>-. |
    <e g>4 <f a>8-. < e g>-. |
    d16-. a''( g f  bf, bf' a, a' |
    
    \barNumberCheck 49
    g,16) g'( f e  a, a' g, g' |
    f,16) f'( e d  g, g' f, f' |
    e8-.) cs( d) bf-. |
    a16 a'-\slurShapeJ ( g a  fs a ef g |
    d a' c, a'  bf, g' af, f'! |
    g,16) g'-\slurShapeK ( f g  ef g df f |
    c16 g' bf, g'  af, f' gf, ef' |
    f,16) f'-\slurShapeL ( ef f  df f c ef |
    
    \barNumberCheck 57
    bf16 df af c  g bf f af |
    e!16 g f af  c, c' df, bf' |
    c,16 c' df, bf'  c, c' df, bf' |
    c,4) \clef treble <bf'' df>8-. <af c>-. |
    <g bf>4 <af c>8-. <g bf>-. |
    <f c'>4 <bf df>8-. <af c>-. |
    <g bf>4 <af c>8-. <g bf>-. |
    \stemUp f16( f' ef, ef'  df, df' c, c' |
    
    \barNumberCheck 65
    bf,16 bf' af, af' \clef bass \stemNeutral g, g' f, f' |
    c,16-.) c'( bf a!  d, d' c, c' |
    bf,16) bf'-\slurShapeO ( a g  c, c' bf, bf' |
    a,16) a'( g f  bf, bf' a, a' |
    g8-.) f-. c4->( |
    \stemDown f,16) a'( g f  bf, bf' a, a' |
    g,16) g'( f e  a, a' g, g' |
    f,16) f'( e d  g, g' f, f' |
    
    \barNumberCheck 73
    \stemNeutral bf,4 c |
    \stemDown f,16) a'( g f  bf, bf' a, a' |
    g,16) g'( f e  a, a' g, g' |
    f,16) f'( e d  g, g' f, f' |
    \stemNeutral c,4) c'->( |
    f8) a( bf g |
    a8 bf c c, |
    f8) a,( bf g |
    
    \barNumberCheck 81
    a8 bf c-.) c,-. |
    <f f'>4-> r |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2-\tweak Y-offset #-2.5 \f |
    s2 |
    s4\> s\p |
    s2-\tweak Y-offset #-1 \cresc |
    s2*3 |
    s2-\tweak Y-offset #0.5 \f |
    
    \barNumberCheck 9
    s2 |
    s4\> s\p |
    s2\cresc |
    s2*3 |
    s2\f |
    s2 |
    
    \barNumberCheck 17
    s2*2 |
    s16 s4..\p |
    s2\cresc |
    s2*2 |
    s2\f |
    s2 |
    
    \barNumberCheck 25
    s2*8 |
    
    \barNumberCheck 33
    s2*5 |
  }
  \repeat volta 2 {
    s2-\tweak Y-offset #-1 \f |
    s2*2 |
    
    \barNumberCheck 41
    s2 |
    s16 s4..\p |
    s2\cresc |
    s2*4 |
    s2\f |
    
    \barNumberCheck 49
    s2*3 |
    s4 s8 s\f\> |
    s8 s4.\p |
    s8\f\> s4.\p |
    s2 |
    s8\f\> s4.\p |
    
    \barNumberCheck 57
    s2\cresc |
    s2*2 |
    s2\f |
    s2 |
    s16 s4..\p |
    s2 |
    s2\cresc |
    
    \barNumberCheck 65
    s2 |
    s2\f |
    s2*6 |
    
    \barNumberCheck 73
    s2*8 |
    
    \barNumberCheck 81
    s2*2 |
  }
}
tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 116
    s2*32 |
    
    \barNumberCheck 33
    s2*3 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4 = 108 s \tempo 4 = 100 s \tempo 4 = 92 s |
    \tempo 4 = 84 s2 |
  }
  \repeat volta 2 {
    \tempo 4 = 116
    s2*3 |
    
    \barNumberCheck 41
    s2*40 |
    
    \barNumberCheck 81
    \tag layout { s2*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4 = 108 s \tempo 4 = 100 s \tempo 4 = 92 s |
          \tempo 4 = 84 s2 |
        }
        {
          s8 \tempo 4 = 104 s \tempo 4 = 92 s \tempo 4 = 80 s |
          \tempo 4 = 40 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2*5 \break
  s2*6 \break
  s2*5 \break
  s2*5 \break
  s2*5 \pageBreak
  
  % page 2
  s2*5 \break
  s2*6 \break
  s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*5 \pageBreak
  
  % page 3
  s2*5 \break
  s2*5 \break
  s2*5 \break
  s2*5 \break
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

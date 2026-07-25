%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C minor"
  opus   = "K.254"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/d/de/IMSLP914850-PMLP475888-E4484_50-52-Scarlatti_-_Keyboard_Sonatas,_L.206-220.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.7 . 0) (0.7 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0.7 . 0) (0.7 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . -0.7) (0 . 0) (0 . 1) (0 . 1.2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeE = \shape #'((0.3 . 0) (0.3 . 0.5) (0 . 0) (0 . -1)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.2))
                        ((0 . 0.5) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 3) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -2))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 1) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -0.5))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -0.7))
                      ) \etc
slurShapeJ = \shape #'((0.7 . -0.2) (0.7 . -0.2) (0 . 0.5) (0 . 0)) \etc
slurShapeK = \shape #'((0.8 . -1) (0.8 . -1) (0 . 0.5) (0 . 0)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -0.5))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 2.5) (0 . 2) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeN = \shape #'(
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . 2.5))
                      ) \etc
slurShapeO = \shape #'((0 . -2) (0 . 0) (0 . 2) (0.5 . -0.5)) \etc
slurShapeP = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeQ = \shape #'((0 . -1) (0 . 1) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key c \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \grace { ef''8( } ef4.)-\slurShapeA \(\trill d16 ef  f4 b, |
    \grace { c8( } c4.)-\insideSlur \trill b16 c  d4 g, |
    c2. d4 |
    ef2. f4 |
    g4 f8 ef d4 c |
    b4\) g'( b, c) |
    \appoggiatura { c8 } d2.( ef8 f |
    ef4) g( b, c) |
    
    \barNumberCheck 9
    \appoggiatura { c8 } d2.( ef8 f |
    ef4) e( f g |
    af4 g f ef! |
    d4 c bf af |
    g4) g-\slurShapeC ( af bf |
    c4) c( d ef |
    d4) d( ef f |
    g4 f g a) |
    
    \barNumberCheck 17
    \appoggiatura { a4 } bf2. bf4 |
    bf4( af! g f |
    e4) df2->( c4~ |
    c4 bf2 af8 g |
    af4.-\insideSlur -\tag layout \prallprall -\tag midi \prall g8 f4) c'' |
    c4( bf a g |
    fs4) ef2->-\slurShapeD ( d4~ |
    d4 c2 bf8 a |
    
    \barNumberCheck 25
    bf4) d4( fs, g |
    a2. bf8 c |
    bf4) d4( fs, g |
    a2. bf8 c |
    bf4) b( c d |
    ef4 e f g |
    a4 bf c d) |
    \appoggiatura { c8 } bf4( a8 g \appoggiatura { bf } a4 g8 fs |
    
    \barNumberCheck 33
    g2)-\slurShapeE (~ g8 f! ef4~ |
    ef8 d c4~  c8 bf a4~ |
    a8 g fs4)~  fs8 fs-\slurShapeF ( g4~ |
    g8 a bf4~  bf8 b c4~ |
    c8 d ef4~  ef8 e fs4~ |
    fs8 g a4~  a8 bf c a |
    \appoggiatura { c8 } bf4 a8 g \appoggiatura { bf } a4 g8 fs |
    g2)-\slurShapeE (~ g8 f! ef4~ |
    
    \barNumberCheck 41
    ef8 d c4~  c8 bf a4~ |
    a8 g fs4)~  fs8 fs-\slurShapeG ( g4~ |
    g8 a bf4~  bf8 b c4~ |
    c8 d ef4~  ef8 e fs4~ |
    fs8 g a4~  a8 bf c a |
    \appoggiatura { c8 } bf4 a8 g \appoggiatura { bf } a4 g8 fs |
    g8)-\slurShapeI ( f! ef2 d8 c |
    g'8 f ef2 d8 c |
    
    \barNumberCheck 49
    bf4 a8 bf \appoggiatura { d } c4 bf8 a |
    bf4 a8 bf  c4 bf8 a |
    g2.) r4 |
  }
  \repeat volta 2 {
    \grace { d'8( } d4.)-\slurShapeJ \(\trill c16 d  ef4 f |
    \grace { g8( } g4.)-\insideSlur \trill f16 g af!4\) c,( |
    b2 c4 d |
    b2. c4 |
    d2. ef8 f |
    
    \barNumberCheck 57
    ef4) df( c bf) |
    \appoggiatura { bf8 } \osp #'(1 . 1) af2.( bf8 c |
    df4 c bf af) |
    \appoggiatura { af8 } \osp #'(0 . -1) g2.( af8 bf |
    c4) c( df ef |
    f4) f( g af |
    bf4) ef,-. df4.(\trill c16 df |
    c4) ef-. df4.(\trill c16 df |
    
    \barNumberCheck 65
    c4) af'-. bf,4.( c16 df |
    c4) af'-. bf,4.( c16 df |
    c4) c( df ef |
    f4 ef df c) |
    \appoggiatura { c8 } bf2. ef4 |
    \osp #'(0 . 2.5) ef4( df c bf |
    a4) gf2->-\slurShapeM ( f4~ |
    f4 ef'2 df8 c |
    
    \barNumberCheck 73
    df4.-\insideSlur -\tag layout \prallprall -\tag midi \prall c8 bf4) f' |
    f4( ef d! c |
    b4) \osp #'(1 . 0) af2->( g4~ |
    g4 f'2 ef8 d |
    ef4) g( b, c |
    d2. ef8 f |
    ef4) g( b, c |
    d2. ef8 f |
    
    \barNumberCheck 81
    ef4) e( f g |
    af4 a b c |
    d4) f,2( ef8 d |
    \appoggiatura { f8 } ef4 d8 c \appoggiatura { ef8 } d4 c8 b |
    c2)-\slurShapeO (~ c8 bf! af4~ |
    af8 g f4~  f8 c' d4~ |
    d8 c b4~  b8 f' g4~ |
    g8 f ef d  c b' c c,) |
    
    \barNumberCheck 89
    c4-. b-.\prall c2-\slurShapeO (~ |
    c8 bf! af4~  af8 g f4~ |
    f8 c' d4~   d8 c b4~ |
    b8 f' g4~   g8 f ef d |
    c8 b' c c,)  c4-. b-.\prall |
    c4-. <g ef'>( <af f'>) r |
    r4 <b g'>( <c af'>) r |
    r4 <d b'>( <ef c'>) r |
    
    \barNumberCheck 97
    r4 g( c bf! |
    af g8 f  ef d c b) |
    af'4( g8 f  ef d c b) |
    af'4( g8 f  ef d c b) |
    \appoggiatura { b4 } c2. r4 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \grace { s8 } R1*2 |
    \grace { ef'8( } ef4.)-\slurShapeB \(\trill d16 ef  f4 b, |
    \grace { c8( } c4.)\trill b16 c  d4 g, |
    ef' f g af |
    g4\) g( f ef |
    d4 c b g |
    c4) g'( f ef |
    
    \barNumberCheck 9
    d4 c b g |
    c4. bf!8 af4. g8 |
    f4. g8 af4. a8 |
    bf4. c8 d4. bf8 |
    ef4. d8 c4. bf8 |
    af4. g8 f4. ef8 |
    bf'4. af8 g4. f8 |
    ef4. d8 c2 |
    
    \barNumberCheck 17
    bf2) r |
    r2 r4 \clef treble bf'' |
    bf4_( af g f |
    e4 d c e |
    f4 c f,) r |
    r2 r4 c'' |
    \osp #'(0 . 2.5) c4( bf a g |
    fs4 e d fs |
    
    \barNumberCheck 25
    g4) \clef bass d( c bf |
    a4 g fs d |
    g4) d'( c bf |
    a4 g fs d |
    g4. f!8 ef4. d8 |
    c4. bf8 a4. g8 |
    fs4. e8 d2 |
    g4 bf c d |
    
    \barNumberCheck 33
    g4) \clef treble g'( c4. bf8 |
    a4. g8 fs4. ef8 |
    d4. \clef bass c8 bf4. a8 |
    g4. f8 ef4. d8 |
    c4. bf8 a4. g8 |
    fs4. e8 d2 |
    g4 bf c d |
    g4) \clef treble g'-\slurShapeH ( c4. bf8 |
    
    \barNumberCheck 41
    a4. g8 fs4. ef8 |
    d4. \clef bass c8 bf4. a8 |
    g4. f8 ef4. d8 |
    c4. bf8 a4. g8 |
    fs4. e8 d2 |
    g4 bf c d) |
    r4 g( fs d) |
    r4 g( fs d |
    
    \barNumberCheck 49
    g4 ef c d |
    g4 ef c d |
    <g, g'>2.) r4 |
  }
  \repeat volta 2 {
    \grace { s8 } R1*2 |
    \grace { d''8( } d4.)-\slurShapeK \(\trill c16 d  ef4 f |
    \grace { g8 ( } g4.)-\insideSlur \trill f16 g  af4\) c,-\slurShapeL ( |
    b4 a g b |
    
    \barNumberCheck 57
    c2. df8 ef |
    f4 ef df c |
    bf2. c8 df |
    ef4 df c bf |
    af4. g8 f4. ef8 |
    df4. c8 bf4. af8 |
    ef2) r4 \clef treble g''4( |
    af2) r4 <g bf>( |
    
    \barNumberCheck 65
    af2) r4 <g bf>( |
    af2) r4 <g bf>( |
    \osp #'(2.5 . 0) a4.)( g8 f4. ef8 |
    df4. \clef bass c8 bf4. af8 |
    ef2) r |
    r2 r4 ef' |
    ef4( df c bf |
    a4 g f a |
    
    \barNumberCheck 73
    bf4 f bf,2) |
    r2 r4 f'' |
    f4( ef d c |
    b4 a g b |
    c4) g'( f ef |
    d4 c b g |
    c4) g'( f ef |
    d4 c b g |
    
    \barNumberCheck 81
    c4.)-\slurShapeN ( bf!8 af4. g8 |
    f4. ef8 d4. c8 |
    g2 b4 g |
    c4 ef f g |
    c,4) c'-\slurShapeP ( f4. ef8 |
    d4. c8 b4. af8 |
    g4. f8 ef4. d8 |
    c4. bf8 af4 f |
    
    \barNumberCheck 89
    g4-.) g'-. c,-. c'-\slurShapeQ ( |
    f4. ef8 d4. c8 |
    b4. af8 g4. f8 |
    ef4. d8 c4. bf8 |
    af4 f g-.) g'-. |
    c,2 r4 <g' ef'>( |
    <af f'>4) r r \clef treble <b g'>( |
    <c af'>4) r r <d b'>( |
    
    \barNumberCheck 97
    <ef c'>2) r4 \clef bass c( |
    f4-.) f,-. g'-. g,-. |
    r4 <f f'>4-. <g g'>2 |
    r4 f( g-.) g,-. |
    <c, c'>2.-> r4 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \grace { s8 } s1\mf |
    s1*6 |
    s4 s2.\p |
    
    \barNumberCheck 9
    s1 |
    s2.\< s4\! |
    s2.\> s4\! |
    s1 |
    s4.s8-\tweak Y-offset #-1 \cresc s2 |
    s1*3 |
    
    \barNumberCheck 17
    s2.\f s4\p |
    s1*3 |
    s2.\mf\> s4\p |
    s1*3 |
    
    \barNumberCheck 25
    s4 s2.\mf |
    s1 | 
    s4 s2.\p |
    s1 |
    s4 s2.\cresc |
    s1*3 |
    
    \barNumberCheck 33
    s4\f s2.\mf |
    s1\dim |
    s1 |
    s1\cresc |
    s1 |
    s2 s\f |
    s1 |
    s4 s2.\p |
    
    \barNumberCheck 41
    s1*2 |
    s1\cresc |
    s1 |
    s2 s-\tweak Y-offset #0.5 \mf |
    s1 |
    s1\mf |
    s1\p |
    
    \barNumberCheck 49
    s1\cresc |
    s1 |
    s1\f |
  }
  \repeat volta 2 {
    \grace { s8 } s1\mf |
    s1*4 |
    
    \barNumberCheck 57
    s1*4 |
    s1\cresc |
    s1 |
    s1-\tweak Y-offset #-1 \f |
    s1 |
    
    \barNumberCheck 65
    s1*4 |
    s2. s4\p |
    s1*3 |
    
    \barNumberCheck 73
    s2.\mf\> s4\p |
    s1*3 |
    s4 s2.-\tweak Y-offset #1 \mf |
    s1 |
    s4 s2.-\tweak Y-offset #0 \p |
    s1 |
    
    \barNumberCheck 81
    s4 s2.\cresc |
    s1 |
    s1\f |
    s1 |
    s4 s2.\mf |
    s1*3 |
    
    \barNumberCheck 89
    s2. s4\p |
    s1 |
    s1\cresc |
    s1\f |
    s1 |
    s4 s2.\p |
    s4 s2.\cresc |
    s1 |
    
    \barNumberCheck 97
    s4 s2.\f |
    s1 |
    s1\p |
    s1\f |
    s1 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 108
    \grace { s8 } s1*48 |
    
    \barNumberCheck 49
    s1 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 2 = 100 s \tempo 2 = 92 s \tempo 2 = 84 s |
    \tempo 2 = 76 s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 108
    \grace { s8 } s1*5 |
    
    \barNumberCheck 57
    s1*40 |
    
    \barNumberCheck 97
    s1*3 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 100 s \tempo 2 = 92 s \tempo 2 = 84 s |
          \tempo 2 = 76 s1 |
        }
        {
          s4 \tempo 2 = 96 s \tempo 2 = 84 s \tempo 2 = 72 s |
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \grace { s8 } s1*6 \break
  \grace { s8 } s1*7 \break
  s1*7 \break
  s1*6 \break
  s1*6 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*6 \break
  \grace { s8 } s1*6 \break
  \grace { s8 } s1*6 \break
  s1*6 \pageBreak
  
  % page 3
  s1*6 \break
  s1*6 \break
  \grace { s8 } s1*5 \break
  s1*6 \break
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

% Can't use articluate.ly because of the initial grace note bug
% \include "articulate.ly"

\score {
  \keepWithTag midi
  \unfoldRepeats <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}

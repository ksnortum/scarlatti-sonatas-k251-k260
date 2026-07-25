%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in E♭ major"
  opus   = "K.253"
  source = "https://ks15.imslp.org/files/imglnks/usimg/b/b5/IMSLP914767-PMLP507597-E4524_17-19-Scarlatti_-_Keyboard_Sonatas,_L.316-330.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 2) (2 . 0) (0 . 9) (0 . 3)) \etc
slurShapeB = \shape #'((0 . 1.5) (2 . 0) (0 . 9) (0 . 3)) \etc
slurShapeC = \shape #'((0 . 1.5) (2 . 0) (0 . 9) (0 . 3)) \etc
slurShapeD = \shape #'((0 . 2) (2 . 0) (0 . 9) (0 . 3)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1.5) (0 . -2.5))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1.5) (0 . 2.2))
                      ) \etc

tieShapeA = \shape #'((0 . 3.3) (0 . 3.5) (1.5 . 3.5) (1.5 . 3.3)) \etc

%
% Music
%

global = {
  \time 12/8
  \key ef \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \time 12/8 % Needed by MIDI playback in Frescobaldi
    r8 g''( f  ef bf' af  g4.~ g4 f8) |
    bf,8( c d  ef f g  af4. g) |
    bf,8( c d  ef f g  af bf c  f, g af |
    g8 af bf  ef, f g  f af g  f ef d |
    ef8) bf'4\prall  r8 bf4\prall  r8 bf4\prall  r8 bf4\prall |
    r8 a4\prall  r8 g4\prall r8 f4\prall r8 ef4\prall |
    r8 d4\prall r8 c4\prall  r8 bf4\prall  r8 bf8.( c16 |
    <bf d>8 <c ef> <d f>)  q( <c ef> <bf d>)  r16 \voiceOne q( <a c>4)~
      q16 <bf d>( <a c>4~ |
    
    \barNumberCheck 9
    q16) <bf d>16( <a c>4)~  q16 <bf d>( <a c>4)~ q4. \oneVoice d8( ef f |
    g8 ef d)  d( c bf  a) f'4\prall  r8 f4\prall |
    r8 f4\prall  r8 f4\prall  r8 f( ef  d c bf |
    c8 d ef) \acciaccatura { f } ef( d c)  r16 \stemUp <g ef'>( <f d'>4)~
      q16 <g ef'>( <f d'>4)~ |
    q16 <g ef'>( <f d'>4)~  q16 <g ef'>( <f d'>4)~ \stemNeutral <f d'>8 f'( ef
      d c bf |
    c8 d ef) \acciaccatura { f } ef( d c  \voiceOne bf) f'-. f-.
      \osp #'(0 . 1) f( ef c |
    d4. c) \oneVoice r8 \voiceOne <f, f'>-. q-.  f'( ef c |
    \oneVoice d4. c)  r8 f( ef  d c bf |
    
    \barNumberCheck 17
    c8 ef d c bf a  \voiceOne bf) f'-. f-.  \osp #'(0 . 1) f8( ef c |
    d4. c) \oneVoice r8 \voiceOne <f, f'>-. q-.  \osp #'(0 . -1.5) f'( ef c |
    \oneVoice d4. c)  r8 f( ef  d c bf |
    c8 ef d c bf a)  bf'( f d  bf f d |
    \time 6/8
    \alternative {
      { bf8)_\fermata r r r4 r8 | }
      {
        \time 6/8
        bf2.-\tieShapeA ^\repeatTie \fermata | 
      }
    }
  }
  \repeat volta 2 {
    \time 12/8
    r8 f''( d  af f af  d f d  af f af |
    f' d af  \stemDown f af ef'  d f, d') \acciaccatura { d } c( b c |
    
    \barNumberCheck 25
    b8 f d'  b d g,  d' g, f'  g, e' g, |
    d'8 g, e'  f g, e'  d g, e'  f g, e' |
    d8 f, d') \acciaccatura { d } c( b c  b a b) \acciaccatura { b }
      \stemNeutral a( gs a) |
    a8( gs b  e, b' gs  d' b e  gs, b e, |
    c'8 e, a  ds, fs ds  a' fs c'  a ds a |
    e'8 c a  e a c  e c a  e a c |
    e8 b a  e a b  e b a  e a b |
    e8 b g  e g b  e b g  e g d') |
    
    \barNumberCheck 33
    \acciaccatura { d8 } cs( g e  g cs g  e g cs  g e a |
    d8 bf g  d g bf  d bf g  d g bf |
    d8 a g  d g a  d a g  d g a |
    d8 a f  a d a  f a d  g, cs e |
    f8 d a  f a d  f d a  f a d |
    f8 d a  f a d  f d b  f b g |
    af8 c f  c af f  af c f  c af f |
    g8 b d  f d b  g b d  f b, g |
    
    \barNumberCheck 41
    ef'8 c g  ef g c  ef c g  ef g c |
    ef8 c g  ef g c  ef c g  ef a f |
    ef'8 bf gf  bf ef bf  gf bf ef  bf gf ef' |
    bf8)( c d  ef f g!  af4. g) |
    bf,8( c d  ef f g  af4. g) |
    c,8( d ef~  ef f d \voiceOne ef) bf'-. bf-.  \osp #'(0 . 1) bf( af f |
    g4. f) \oneVoice r8 <bf, bf'>-. q-. \voiceOne \osp #'(0 . -1) bf'( af f |
    \oneVoice g4. f)  r8 \osp #'(-2 . 1) ef( d ef f g |
    
    \barNumberCheck 49
    c,8 \acciaccatura { bf' } af g  f ef d \voiceOne ef) bf'-. bf-.
      bf-\slurShapeG ( af f |
    g4. f) \oneVoice r8 <bf, bf'>-. q-. \voiceOne \osp #'(0 . -1) bf'( af f |
    \oneVoice g4. f)  r8 ef( d  ef f g |
    c,8 \acciaccatura { bf' } af g  f ef d  ef f g)  bf,( ef d |
    c8 bf af  g af f  ef4.) r4 r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1.*7 |
    s2. s8 \voiceFour f'4 r8 f4 |
    
    \barNumberCheck 9
    r8 f4 r8 f4~  f4. s |
    s1.*4 |
    s2. bf8 f-. f-. f4.-> |
    s2. s4. f-> |
    s1. |
    
    \barNumberCheck 17
    s2. bf8 f-. f-. f4.-> |
    s2. s4. f-> |
    s1.*2 |
    \time 6/8
    \alternative {
      { s2. | }
      { s2. | }
    }
  }
  \repeat volta 2 {
    \time 12/8
    s1.*2 |
    
    \barNumberCheck 25
    s1.*16 |
    
    \barNumberCheck 41
    s1.*5 |
    s2. ef'8 bf-. bf-. bf4.-> |
    s2. s4. bf-> |
    s1. |
    
    \barNumberCheck 49
    s2. ef8 bf-. bf-. bf4.-> |
    s2. s4. bf-> |
    s1.*3 |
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
    s1.*8 |
    
    \barNumberCheck 9
    s1.*6 |
    \voiceUp r8 \csBracket f'-.\arpeggio f-.  f-\slurShapeA ( ef c
      \voiceDown d4. c) |
    f,,8 f'-. f-.  f( ef c \oneVoice d4. bf |
    
    \barNumberCheck 17
    ef4. f <bf, bf'>4) r8 r4 r8 |
    \voiceUp r8 \csBracket f''-.\arpeggio f-.  f-\slurShapeB ( ef c
      \voiceDown d4. c) |
    f,,8 f'-. f-.  f( ef c \oneVoice d4. bf |
    ef4. f <bf, bf'>4) r8 r4 r8 |
    \time 6/8
    \alternative {
      { \voiceThree r8\fermata c'( bf  af! g f) | }
      { s2. | }
    }
  }
  \repeat volta 2 {
    \time 12/8
    s1.*2 |
    
    \barNumberCheck 25
    s1.*16 |
    
    \barNumberCheck 41
    s1.*6 |
    \voiceUp r8 \csBracket bf'-.\arpeggio bf-.  bf-\slurShapeC ( af f
      \voiceDown g4. f) |
    bf,,8 bf'-. bf-.  bf( af f \oneVoice g4. ef |
    
    \barNumberCheck 49
    af4. bf ef,4) r8 r4 r8 |
    \voiceUp r8 \csBracket bf''-.\arpeggio bf-.  bf-\slurShapeD ( af f
      \voiceDown g4. f) |
    bf,,8 bf'-. bf-.  \osp #'(0 . -1) bf( af f \oneVoice g4. ef |
    af4. bf ef,) s |
    s1. |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \override Parentheses.font-size = #-3
    \parenthesize ef4. r4 r8  r \clef treble g'( f  ef bf' af |
    g2.) bf,8-\slurShapeE _( c d  ef f g |
    af4. g f d |
    ef4. \clef bass g, af bf |
    ef,4.) \clef treble <d'' f>-\slurShapeF ( <ef g> <d f> |
    <c ef>4. <bf d> <a c> <g bf> |
    <f a>4. <ef g> <d f> <c ef> |
    <bf \parenthesize d>4.) \clef bass ef, f\prall f\prall |
    
    \barNumberCheck 9
    f4.\prall f\prall  f8( g a bf4. |
    ef,4. e f) <a c>( |
    <bf d>4. <a c> <bf d>) <bf, bf'> |
    <ef bf' c>4._( <f c'>) bf\prall bf\prall |
    bf\prall bf\prall bf\prall <d, bf'>( |
    <ef bf' c>4.) <f c'>(  <bf, bf'>4) r8 r4 r8 |
    r8 \csBracket f'-.\arpeggio f-.4.-> \voiceTwo f2.-> |
    f,4. f-> s2. |
    
    \barNumberCheck 17
    s1. |
    \oneVoice r8 \csBracket f'-.\arpeggio f-.4.-> \voiceTwo f2.-> |
    f,4. f-> s2. |
    s1. |
    \time 6/8
    \alternative {
      { bf4.\fermata r4 r8 | }
      { \oneVoice bf2._\fermata | }
    }
  }
  \repeat volta 2 {
    \time 12/8
    <bf af'>4. q q q |
    <af f' af>4. q <af f'> q |
    
    \barNumberCheck 25
    <g f'>4. q q q |
    <f' b d>4. q q q |
    <f a b d>4. q q q |
    <e, e'>4. q q q |
    q4. q q q |
    q4. q q q |
    q4. q q q |
    q4. q q q |
    
    \barNumberCheck 33
    q4. q q q |
    <d d'>4. q q q |
    q4. q q q |
    q4. q q q |
    q4. q q q |
    q4. q q q |
    <c c'>4. q q q |
    q4. q q q |
    
    \barNumberCheck 41
    q4. q q q |
    q4. q q q |
    <bf bf'>4. q q q |
    q4 r8 r4 r8 \clef treble bf''8( c d  ef f g |
    af4. g) \clef bass bf,,8( c d  ef f g |
    af4. bf ef,4) r8 r4 r8 |
    r8 \csBracket bf'-.\arpeggio bf-. bf4.-> \voiceTwo bf2.-> |
    bf,4. bf-> s2. |
    
    \barNumberCheck 49
    s1. |
    \oneVoice r8 \csBracket bf'-.\arpeggio bf-. bf4.-> \voiceTwo bf2.-> |
    bf,4. bf-> s2. |
    s2. s4. \oneVoice g( |
    af4. bf <ef, ef'>) r4 r8 |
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
    s1.\p |
    s4.\< s4 s8\!  s4.\> s4 s8\! |
    s1.\cresc |
    s1. |
    s4.\mf s\p\cresc s2. |
    s1.\mf |
    s8 s4\> s4. s8 s4\! s4. |
    s4\< s8\! s4.\>  s16 s\p s4 s4.\cresc |
    
    \barNumberCheck 9
    s2. s4. s\mf |
    s2. s8 s4\f s4. |
    s1. |
    s2. s16 s-\tweak extra-offset #'(0 . 1.5) \p s4
      s4.-\tweak extra-offset #'(0 . 1) \cresc |
    s2. s8 s4-\tweak extra-offset #'(0 . 1) \mf s4. |
    s2. s8 s4-\tweak Y-offset #1 -\tweak extra-offset #'(0 . -1) \f s4. |
    s1.*2 |
    
    \barNumberCheck 17
    s2. s8 s4-\tweak extra-offset #'(0 . 2) \p s4. |
    s2. s-\tweak Y-offset #6 \tweak extra-offset #'(0 . -1) \cresc |
    s1. |
    s2. s-\tweak Y-offset #0.5 \f |
    \time 6/8
    \alternative {
      { s8 s4-\tweak Y-offset #2 \> s4 s8\! | }
      { s2.-\tweak Y-offset #-1 \f | }
    }
  }
  \repeat volta 2 {
    \time 12/8
    s1.\p |
    s2. s4. s\mf |
    
    \barNumberCheck 25
    s1.\p |
    s4\< s8\!  s4\> s8\!  s4\< s8\!  s4\> s8\! |
    s4. s\mf s2. |
    s4.\> s\p s2. |
    s1.\cresc
    s1.\mf |
    s1.*2 |
    
    \barNumberCheck 33
    s4.\f\> s\p s2. |
    s1.*2 |
    s2. s4. s4\< s8\! |
    s1. |
    s1.\dim |
    s1.\p |
    s1.\cresc
    
    \barNumberCheck 41
    s1.\mf |
    s1.\dim |
    s1. |
    s2.\p\< s\cresc |
    s2.\< s\! |
    s2. s8 s4-\tweak Y-offset #3 -\tweak extra-offset #'(0 . -1.5) \f s4. |
    s1.*2 |
    
    \barNumberCheck 49
    s2. s8 s4-\tweak extra-offset #'(0 . 2) \p s4. |
    s2. s-\tweak Y-offset #5.5 \cresc |
    s1. |
    s2. s4. s-\tweak extra-offset #'(0 . 3) \f |
    s1. |
  }
}

pedal = {
  \repeat volta 2 {
    s1.*16 |
    
    \barNumberCheck 17
    s1.*4 |
    \time 6/8
    \alternative {
      { s2. | }
      { s2. | }
    }
  }
  \repeat volta 2 {
    \time 12/8
    s1.\sd |
    s2. s\su |
    
    \barNumberCheck 25
    s1.\sd |
    s1.-\tag layout \sd -\tag midi \sud |
    s4.-\tag layout \sd -\tag midi \sud s2.\su s4.\sd |
    s4.\su s\sd s2. |
    s4.-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud s2. |
    s1.-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 33
    s4.\su s\sd s2. |
    s1.-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud s4. s-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    s2. s-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 41
    s1.-\tag layout \sd -\tag midi \sud |
    s2. s4. s-\tag layout \sd -\tag midi \sud |
    s1.-\tag layout \sd -\tag midi \sud |
    s1.\su |
    s1.*4 |
    
    \barNumberCheck 49
    s1.*5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 108
    s1.*16 |
    
    \barNumberCheck 17
    s1.*4 |
    \set Score.tempoHideNote = ##t
    \time 6/8
    \alternative {
      { \tempo 4. = 20 s8 \tempo 4. = 108 s4 s4. | }
      { \tempo 4. = 60 s2. | }
    }
  }
  \repeat volta 2 {
    \tempo 4. = 108
    \time 12/8
    s1.*2 |
    
    \barNumberCheck 25
    s1.*24 |
    
    \barNumberCheck 49
    s1.*3 |
    \tag layout { s1.*2 | }
    \tag midi {
      \alternative {
        {
          s1. |
          \tempo 4. = 100 s4. \tempo 4. = 92 s \tempo 4. = 84 s2. |
        }
        {
          s2. s4. \tempo 4. = 100 s |
          \tempo 4. = 92 s4. \tempo 4. = 84 s \tempo 4. = 40 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1.*3 \break
  s1.*4 \break
  s1.*4 \break
  s1.*4 \break
  s1.*4 \pageBreak
  
  % page 2
  s1. s2. s2. s1. \break
  s1.*3 \break
  s1.*3 \break
  s1.*3 \break
  \grace { s8 } s1.*3 \pageBreak
  
  % page 3
  s1.*3 \break
  s1.*3 \break
  s1.*4 \break
  s1.*4 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
         (padding . 1))
    connectArpeggios = ##t
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}

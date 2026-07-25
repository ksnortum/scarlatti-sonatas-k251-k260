%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.259"
  source = "https://ks15.imslp.org/files/imglnks/usimg/8/80/IMSLP914406-PMLP508843-E4462_8-11-Scarlatti_-_Keyboard_Sonatas,_L.101-117.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . 1)) \etc
slurShapeC = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 1) (0 . 0) (0 . -0.5) (0 . -1))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . -0.5) (0 . 1))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (-0.3 . 0) (-0.3 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . -1) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeK = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 2.5) (0 . 2) (0 . 0) (0 . 0))
                        ((0.3 . 1.2) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (3 . 0) (3 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 2.5) (0.5 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeP = \shape #'((0 . -0.5) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc

%
% Music
%

global = {
  \time 3/4
  \key g \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \acciaccatura { a''8 } g16( fs g a  d,4.) \osp #'(-1 . -0.5) ds8( |
    \acciaccatura { fs8 } e16 ds e fs  a,4.) \osp #'(-1.5 . -0.5) b8( |
    \acciaccatura { d!8 } c16 b c d g,8) fs( g a |
    \stemDown b16 g c a  d b c a \stemNeutral g4)-\tag layout \prallprall
      -\tag midi \prall |
    d'4.( c8 b a |
    g4.) fs8( g a |
    d,4 d'8) e( d c |
    \stemDown b16 g c a  d b c a \stemNeutral g4)-\tag layout \prallprall
      -\tag midi \prall |
    
    \barNumberCheck 9
    \voiceOne d'8( e f4 e8 d~ |
    \oneVoice <e, d'>8) <gs b>( <a c> <f d'> <e e'>) <gs b>( |
    <a c>8 <f d'> <e e'>) <gs b>( <a c> <fs ds'> |
    \override Parentheses.font-size = #-3
    <\parenthesize e e'>16)-\slurShapeC ( b' c a  b gs a fs e4)
      -\tag layout \prallprall -\tag midi \prall |
    \voiceOne e'8( fs g!4 fs8 e~ |
    \oneVoice <fs, e'>8) <as cs>( <b d> <g e'> <fs fs'>) <as cs>( |
    <b d>8 <g e'> <fs fs'>) <as cs>( <b d> <gs es'> |
    <\parenthesize fs fs'>16)( cs' d b  cs as b gs fs4)
      -\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 17
    r16 d'( cs d  e ds fs e  g fs a g |
    b16) b,( as b  cs b ds cs  e ds fs e |
    g16) g,-\slurShapeE ( fs g  a gs b a  cs b d cs |
    e16) \osp #'(0 . -1) e,( ds e  fs e  gs fs  a gs b a |
    cs16) a( b cs  d e fs g  a fs e d) |
    e16(\prall d e fs  e d cs b  a g fs e |
    \staffDown \hideNoteHead d)\noBeam \staffUp fs'-\slurShapeF ( e d
      a fs' e d  b fs' e d |
    a16 fs' e d  a fs' e d  b fs' e d |
    
    \barNumberCheck 25
    a16 fs' e d  a fs' e d  b fs' e d |
    a16 fs' e d  g, fs' e d  fs, fs' e d |
    b16 g' fs e  fs g a g  fs e d cs |
    d2)-\slurShapeG ( e4 |
    fs4 g  fs16 e d cs |
    b16 g' fs e  fs g a g  fs e d cs |
    d2)-\slurShapeI ( e4 |
    fs4 g  fs16 e d cs |
    
    \barNumberCheck 33
    b16 g' fs e  fs g a g  fs e d cs) |
    \osp #'(0 . -1) fs,16( d a' fs  d' a fs' d  a' fs d' a) |
    a16( b) b( g)  g( fs) fs( e)  e( d) d( cs) |
    fs,16-\slurShapeJ ( d a' fs  d' a fs' d  a' fs d' a) |
    a16( b) b( g)  g( fs) fs( e)  e( d) d( cs) |
    \appoggiatura { cs4 } d2. |
  }
  \repeat volta 2 {
    \voiceOne a'8( bf c!4 bf8 a |
    g8 f ef\noBeam d4 c8 |
    
    \barNumberCheck 41
    \oneVoice <d, bf'>8) <fs! a>( <g bf> <ef c'> <d d'>) <fs a>( |
    <g bf>8 <ef c'> <d d'>) <fs a>( <g bf> <e cs'> |
    <\parenthesize d d'>16)-\slurShapeK ( a' bf g  a fs g e d4)
      -\tag layout \prallprall -\tag midi \prall |
    \voiceOne \osp #'(0 . -0.5) f'8( g af4 g8 f~ |
    \oneVoice <g, f'>8) <b d>( <c ef> <af f'> <g g'>) <b d>( |
    <c ef>8 <af f'> <g g'>) <b d>( <c ef> <a fs'> |
    <\parenthesize g g'>16) \osp #'(0 . 2.5) d'( ef c  d b c a g4)
      -\tag layout \prallprall -\tag midi \prall |
    r16 \stemDown b( as b  cs b ds cs  e ds fs e |
    
    \barNumberCheck 49
    \stemUp g16) g,-\slurShapeL ( fs g  a gs b a  \stemNeutral c! b d! c |
    e16) \osp #'(1 . 0) e,( ds e  fs e gs fs  a gs b a |
    c16) c,( b c  d cs e d  fs e g fs |
    a16 d, e fs  g a b c  d b a g) |
    a16(\prall g a b  a g fs e d4) |
    r16 b''-\slurShapeN ( a g  d b' a g  e b' a g |
    d16 b' a g  d b' a g  e b' a g |
    d16 b' a g  d b' a g  e b' a g |
    
    \barNumberCheck 57
    d16 b' a g  c, b' a g  b, b' a g |
    e16 c' b a  b c d c  b a g fs |
    g2)-\slurShapeO ( a4 |
    b4 c  b16 a g fs |
    e16 fs g a  b, g'fs g  a, g' a, fs' |
    g,2)-\slurShapeP ( a4 |
    b4 c  b16 a g fs |
    e16 c' b a  b c d c  b a g fs |
    
    \barNumberCheck 65
    g16)( d b' g  d' b g' d  b' g) g( d) |
    d16( e) e( c)  c( b) b( a)  a( g) g( fs |
    g16)( d b' g  d' b g' d  b' g) g( d) |
    d16( e) e( c)  c( b) b( a)  a( g) g( fs) |
    \appoggiatura { fs4 } g2. |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \grace { s8 } s2.*8 |
    
    \barNumberCheck 9
    \voiceFour d''8-\slurShapeB ( c b a gs f |
    \hideNoteHead e8) s s2 |
    s2.*2 |
    e'8( d cs b as g! |
    \hideNoteHead fs8) s s2 |
    s2.*2 |
    
    \barNumberCheck 17
    s2.*6 |
    \oneVoice r16 s8. s2 |
    s2. |
    
    \barNumberCheck 25
    s2.*8 |
    
    \barNumberCheck 33
    s2.*6 |
  }
  \repeat volta 2 {
    \voiceFour \osp #'(0 . 1) a'8( g fs! ef d c |
    bf8 a g f ef4 |
    
    \barNumberCheck 41
    \hideNoteHead d8) s s2 |
    s2.*2 |
    f'8( ef d c b! af |
    \hideNoteHead g8) s s2 |
    s2.*3 |
    
    \barNumberCheck 49
    s2.*16 |
    
    \barNumberCheck 65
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

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \grace { s8 } r4 r8 \clef treble g'( a b |
    c4) a8( b a g |
    fs8 e d c b a |
    g4) r r |
    \acciaccatura { a'8 } g16-\slurShapeA ( fs g a  d,4.)
      \osp #'(0 . -2.5) ds8_( |
    \acciaccatura { fs8 } e16 ds e fs  \clef bass a,4. c8) |
    \acciaccatura { c8 } b16( a b c  d8 c g fs |
    g4) r r |
    
    \barNumberCheck 9
    R2. |
    \addTenuto {
      e,4 e e |
      e4 e e |
      e4 r r |
      R2. |
      fs4 fs fs |
      fs4 fs fs |
      fs4 r r |
    }
    
    \barNumberCheck 17
    \clef treble b''4.-\slurShapeD _( a8 g fs |
    g4. fs8 e ds |
    e4. \clef bass d!8 cs b |
    cs4. b8 a gs |
    a4) \osp #'(0 . 2.5) fs( d |
    a2.) |
    d'2( g4 |
    fs2 g4 |
    
    \barNumberCheck 25
    fs2 g4 |
    fs4 e d |
    g,4 a a,) |
    r16 fs''-\slurShapeH ( e d  a-. fs' e d  g,-. fs' e d |
    fs,16-. fs' e d  e,-. fs' e d d,4) |
    g4( a a,) |
    r16 fs''-\slurShapeH ( e d  a-. fs' e d  g,-. fs' e d |
    fs,16-. fs' e d  e,-. fs' e d d,4) |
    
    \barNumberCheck 33
    g4( a a,) |
    d2 fs4( |
    g4 a a, |
    d2) fs4( |
    g4 a a, |
    <d, d'>2.) |
  }
  \repeat volta 2 {
    R2.*2 |
    
    \barNumberCheck 41
    \addTenuto {
      d4 d d |
      d4 d d |
      d4 r r |
      R2. |
      g4 g g |
      g4 g g |
      g4 r r |
    }
    g''4.( fs8 e ds |
    
    \barNumberCheck 49
    e4. d!8 c! b |
    c4. b8 a gs |
    a4. g!8 fs e |
    d4) b-\slurShapeM ( g |
    d'2~ d16 c' b a |
    g2) \clef treble c'4( |
    b2 c4 |
    b2 c4 |
    
    \barNumberCheck 57
    b4 a g |
    \clef bass c, d d,) |
    \clef treble r16 b''( a g  d-. b' a g  c,-. b' a g |
    b,16-. b' a g  a,-. b' a g g,4-.) |
    \clef bass c4( d d,) |
    r16 b'( a g  d-. b' a g  c,-. b' a g |
    b,16-. b' a g  a,-. b' a g g,4) |
    c4_( d d, |
    
    \barNumberCheck 65
    g2) b'4( |
    c4 d d, |
    g,2) b4_( |
    c4 d d, |
    g2.) |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \grace { s8\p } s2. |
    s2.*7 |
    
    \barNumberCheck 9
    s4.\mf\< s8\! s4\> |
    s8\! s\dim s2 |
    s2. |
    s2.-\tweak Y-offset #0 \p |
    s4.\mf\< s8\! s4\> |
    s8\! s\dim s2 |
    s2. |
    s2.\p |
    
    \barNumberCheck 17
    s2.\p\cresc |
    s2.*3 |
    s2.-\tweak Y-offset #-1 \f |
    s4 s4..\> s16\! |
    s2.\p |
    s2.\cresc |
    
    \barNumberCheck 25
    s2 s4\dim |
    s2. |
    s2.-\tweak Y-offset #-2 \p |
    s16 s8.\cresc s2 |
    s2 s4-\tweak Y-offset #-2 \mf |
    s2. |
    s2.\p\cresc |
    s2 s4\mf |
    
    \barNumberCheck 33
    s2. |
    s2.\f |
    s2. |
    s2.\p |
    s2.*2 |
  }
  \repeat volta 2 {
    s2.\mf |
    s2. |
    
    \barNumberCheck 41
    s2.\dim |
    s2. |
    s2.\p |
    s2.\mf |
    s2.\dim |
    s2. |
    s2.-\tweak Y-offset #-2 \p |
    s2.\p\cresc |
    
    \barNumberCheck 49
    s2.*3 |
    s2.\f |
    s2 s8.\> s16\! |
    s2.\p |
    s2.\cresc
    s2 s4\dim |
    
    \barNumberCheck 57
    s2. |
    s2.\p |
    s2.\cresc |
    s2 s4\mf |
    s2. |
    s16 s8.\p\cresc s2 |
    s2 s4\mf |
    s2. |
    
    \barNumberCheck 65
    s2.\f |
    s2. |
    s2.\p |
    s2.*2 |
  }
}

pedal = {
  \repeat volta 2 {
    \grace { s8 } s2. |
    s4 s\sd s\su |
    s2.*6 |
    
    \barNumberCheck 9
    s2. |
    s4\sd s-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #1 \su |
    s2. |
    s4\sd s-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #1 \su |
    
    \barNumberCheck 17
    s2.*6 |
    s2\sd s4-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s4-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 25
    s2-\tag layout \sd -\tag midi \sud s4-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s4 s\sd s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud s\su |
    s2. |
    s4 s\sd s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud s\su |
    
    \barNumberCheck 33
    s2. |
    s2.\sd |
    s2.\su |
    s2.-\tweak Y-offset #-0.5 \sd |
    s2.\su |
    s2.|
  }
  \repeat volta 2 {
    s2.*2 |
    
    \barNumberCheck 41
    s4 s\sd s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s2-\tweak Y-offset #-1.5 -\tag layout \sd -\tag midi \sud
      s4-\tweak Y-offset #0.5 \su |
    s2. |
    s4\sd s-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s2-\tag layout \sd -\tag midi \sud s4-\tweak Y-offset #1 \su |
    s2. |
    
    \barNumberCheck 49
    s2.*5 |
    s2-\tweak Y-offset #1 \sd s4-\tag layout \sd -\tag midi \sud  |
    s2-\tag layout \sd -\tag midi \sud s4-\tag layout \sd -\tag midi \sud |
    s2-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud
      s4-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 57
    s4-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s2.\su |
    s4 s-\tweak Y-offset #2 \sd s-\tweak Y-offset #1 -\tag layout \sd
      -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud s\su |
    s2. |
    s4 s\sd s-\tag layout \sd -\tag midi \sud |
    s4-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud
      s-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud s\su |
    s2. |
    
    \barNumberCheck 65
    s2.-\tweak Y-offset #-0.5 \sd |
    s2.\su |
    s2.\sd |
    s2.-\tweak Y-offset #-1.5 \su |
    s2. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante" 4 = 92
    \grace { s8 } s2.*32 |
    
    \barNumberCheck 33
    s2.*4 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 88 s4 \tempo 4 = 84 s \tempo 4 = 76 s |
    \tempo 4 = 72 s2. ||
  }
  \repeat volta 2 {
    \tempo 4 = 92
    s2.*2 |
    
    \barNumberCheck 41
    s2.*24 |
    
    \barNumberCheck 65
    s2.*3 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 88 s4 \tempo 4 = 84 s \tempo 4 = 76 s |
          \tempo 4 = 72 s2. |
        }
        {
          \tempo 4 = 84 s4 \tempo 4 = 76 s \tempo 4 = 69 s |
          \tempo 4 = 63 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \grace { s8 } s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*3 \pageBreak
  
  % page 2
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 3
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 4
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*4 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

% Can't use articulate.ly because of the initial grace note bug
% \include "articulate.ly"

\score {
  \keepWithTag midi
  \unfoldRepeats <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}

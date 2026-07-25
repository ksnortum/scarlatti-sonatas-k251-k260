%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.258"
  source = "https://ks15.imslp.org/files/imglnks/usimg/d/d9/IMSLP915002-PMLP508531-E4467_11-15-Scarlatti_-_Keyboard_Sonatas,_L.176-190.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . -1) (0 . 0.5) (0 . 0.5) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . -1.5) (0 . 1.3) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1.5))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . -1.5))
                      ) \etc
slurShapeI = \shape #'(
                        ((0.4 . 0) (0.4 . 0) (0 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (-0.2 . -0.2) (-0.2 . -0.2)) \etc
slurShapeK = \shape #'((0 . -0.7) (0 . -0.7) (0 . 0.5) (0 . 0)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0) (0 . -0.5) (0 . -1)) \etc
slurShapeM = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeN = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeO = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 1) (0 . 0))
                        ((0.3 . 0.2) (0.3 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeQ = \shape #'((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeR = \shape #'(
                        ((0 . -1) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (-2 . -1) (0 . 1))
                      ) \etc
slurShapeT = \shape #'((0 . 0) (0 . -1) (0 . -1) (0 . 1.5)) \etc
slurShapeU = \shape #'((0 . -1.5) (-1 . 1) (0 . 0) (0 . -0.5)) \etc
slurShapeW = \shape #'((0 . -1.5) (0 . 1) (0 . 1) (0 . -0.5)) \etc
slurShapeX = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 1) (0 . -1.5))
                      ) \etc

%
% Music
%

global = {
  \time 3/4
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    d''8([ a fs d)] fs'(\prall e16 d) |
    e,2. |
    e'8([ cs g e]) g'(\prall fs16 e) |
    fs,2. |
    fs'8[( d a fs]) a'(\prall g16 fs) |
    g,2. |
    g'8[( e b g]) \osp #'(0 . -0.5) b'(\prall a16 g |
    a8 cs,  d e16 fs  \appoggiatura { a16 } g8 fs16 e |
    
    \barNumberCheck 9
    fs4)( a, d~ |
    d8[ e] \voiceOne cs d e fs |
    \oneVoice g8)-\slurShapeA ( e cs d e4~ |
    e8[ fs] \voiceOne d8 e fs g |
    \oneVoice \osp #'(0 . -0.5) a8)( fs d e fs4~ |
    fs8[ g] \voiceOne e fs g a |
    \oneVoice b8-.) g4( fs8 e d) |
    d8( cs) a'4.( g8 |
    
    \barNumberCheck 17
    fs8 e d cs b4 |
    a8 d \afterGrace 15/16 g,2-\insideSlur \trill { a16 g } |
    fs8 d') <g, cs>4-\tag layout _\prallprall -\tag midi \prall fs8( d') |
    <g, cs>4-\tag layout _\prallprall -\tag midi \prall <fs d'>8-.( q-.)
      \stemUp <gs d'>4-\tag layout _\prallprall -\tag midi \prall |
    \voiceOne cs8( e) \oneVoice \stemUp <gs, d'>4-\tag layout _\prallprall
      -\tag midi \prall \voiceOne cs8( d) |
    \stemNeutral <as e'>4-\tag layout _\prallprall -\tag midi \prall
      \voiceOne d8( fs) \oneVoice <as, e'>4-\tag layout _\prallprall
      -\tag midi \prall |
    \voiceOne d8( fs) \oneVoice <cs g'>4-\tag layout _\prallprall
      -\tag midi \prall \voiceOne fs8( a) |
    \oneVoice <cs, g'>4-\tag layout _\prallprall -\tag midi \prall
      \voiceOne fs8-.( fs-.) \oneVoice <d gs>4-\tag layout _\prallprall
      -\tag midi \prall |
    
    \barNumberCheck 25
    \voiceOne a'8-.( a-.) \oneVoice <d, gs>4-\tag layout _\prallprall
      -\tag midi \prall <cs a'>16( gs' fs e |
    d16 cs b a  gs fs e d  cs d e d) |
    R2. |
    r16 e( fs e  fs a gs a  gs b a b |
    a16 cs b cs  b d cs d)  cs8(\prall b16 a |
    e'4 d b |
    cs4 b)  e8(\prall d16 cs) |
    r16 b( c ds \voiceOne e8) d-\slurShapeB ( \oneVoice <a c>4)~ |
    
    \barNumberCheck 33
    q16 b( c ds \voiceOne e8) d( \oneVoice <a c>4)~ |
    q16 b( c ds  e) e-\slurShapeC ( f gs  a a, c e |
    f16 gs, b ds  e c d b  c a b gs |
    a16 b c ds \voiceOne e8) d( \oneVoice <a c>4)~ |
    q16 b( c ds \voiceOne e8) d( \oneVoice <a c>4)~ |
    q16 b( c ds  e) e-\slurShapeE ( f gs  a a, c e |
    f16 gs, b ds  e c d b  c a b gs |
    a8) a'16( gs  a e fs! d  e cs! d b |
    
    \barNumberCheck 41
    cs4. d8 e fs |
    e8) a16-\slurShapeF ( gs  a e fs d  e cs d b |
    cs4. d8 e fs |
    e8 d cs b a gs  |
    a16 b cs d  cs d e d  cs b a gs |
    a8) a'16( gs  a e fs d  e cs d b |
    cs16 a b gs  a e fs d  cs a' b, gs') |
    \appoggiatura { gs8 } a4 r r |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    r16 a( cs d  \stemDown e e, g! a bf4) |
    r16 a( cs d  e e, g a bf4) |
    r16 a( cs d  e f g e)  f8-\slurShapeH (\prall e16 d |
    a'16 a, e' f  g g, d' e  f f, c' d |
    \stemNeutral e16 e, bf' c  d d, a' bf  c c, g' a |
    bf16 d c bf  c d e f  g bf, a g |
    a16 g f e  f e f g  a g a b! |
    c4) c-.( c-. |
    
    \barNumberCheck 57
    c4-. c-. c-.) |
    r16 c( bf a  g fs! g a  bf c d ef |
    d4) d-.( d-. |
    d4-. d-. d-.) |
    r16 d( c b!  a gs a b  c d e f |
    e4) e-.( e-. |
    e4-. e-. e-.) |
    r16 b( c ds  e8 d  c16) e-\slurShapeJ ( f gs |
    
    \barNumberCheck 65
    a8 g! f4) s |
    \voiceOne e4( d16)-\slurShapeK _( c bf a  g f e d |
    \voiceFour cs! bf a g f4) s |
    \oneVoice r16 e''-\slurShapeL ( f gs \voiceOne a8) g-\slurShapeM (
      \oneVoice <d f>4)~ |
    q16 e( f gs \voiceOne a8) g-\slurShapeN ( \oneVoice <d f>4)~ |
    q16 e( f gs  a) a-\slurShapeO ( bf cs!  d d, f a |
    bf16 cs,! e gs  a f g e  f d e cs |
    d16 e f gs \voiceOne a8) g-\slurShapeP ( \oneVoice <d f>4)~ |
    
    \barNumberCheck 73
    q16 e( f gs \voiceOne a8) g-\slurShapeQ ( \oneVoice <d f>4)~ |
    q16 e( f gs  a) a-\slurShapeR ( bf cs!  d d, f a |
    bf16 cs,! e gs  a f g e  f d e cs |
    d8) d'16( cs  d a b! g  a fs! g e |
    fs4. g8 a b |
    a8) d16( cs  d a b g  a fs g e |
    fs4. g8 a b |
    a8 g fs e d cs |
    
    \barNumberCheck 81
    d16 e fs g  fs g a g  fs e d cs |
    d8) d'16-\slurShapeX ( cs  d a b g  a fs g e |
    fs16 d e cs  d a b g  fs d' e, cs' |
    d8) d16-\slurShapeW ( cs  d a b g  a fs g e |
    fs16 d e cs  \clef bass d a b g  fs d' e, cs') |
    \appoggiatura { cs8 } d4 r r \clef treble |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s2. |
    s4 \voiceFour g'2 |
    s2. |
    s4 a2 |
    s2. |
    s4 b2 |
    s2.*2 |
    
    \barNumberCheck 17
    s2.*4 |
    a4 s a |
    s4 b s |
    b4 s d |
    s4 d s |
    
    \barNumberCheck 25
    cs4 s2 |
    s2.*6 |
    s4 e16( e, f gs \hideNoteHead a4) |
    
    \barNumberCheck 33
    s4 e'16( e, f gs \hideNoteHead a4) |
    s2.*2 |
    s4 e'16( e, f gs \hideNoteHead a4) |
    s4 e'16( e, f gs \hideNoteHead a4) |
    s2.*3 |
    
    \barNumberCheck 41
    s2.*8 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    s2.*16 |
    
    \barNumberCheck 65
    s4 \voiceOne d'16-\slurShapeI _( c bf a  \voiceFour g f e d |
    cs! bf a g f4) s |
    \voiceOne \osp #'(2 . 0) e4( d16 c bf a g4) |
    s4 \voiceFour a''16( a, bf cs! \hideNoteHead d4) |
    s4 \voiceFour a'16( a, bf cs! \hideNoteHead d4) |
    s2.*2 |
    s4 \voiceFour a'16( a, bf cs! \hideNoteHead d4) |
    
    \barNumberCheck 73
    s4 \voiceFour a'16( a, bf cs! \hideNoteHead d4) |
    s2.*7 |
    
    \barNumberCheck 81
    s2.*6 |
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
    d,2 d''4~ |
    d8 d( cs\prall b cs d) |
    a,2 e''4~ |
    e8 e( d\prall cs d e) |
    d,2 fs'4~ |
    fs8 fs( e\prall ds e fs) |
    e,2 g'4(~ |
    g8 fs16 e  fs8 e16 d  e8 d16 cs |
    
    \barNumberCheck 9
    d8)([ a fs d])  fs'(\prall e16 d) |
    e,,2. |
    e''8[( cs g e])  g'(\prall fs16 e) |
    fs,,2. |
    fs''8[( d a fs])  a'(\prall g16 fs) |
    g,,2. |
    g''8[( e b g])  b'(\prall a16 g) |
    a,,4. g''8( fs e |
    
    \barNumberCheck 17
    d8[ e fs d]  g fs16 e |
    fs4 e a, |
    d8 d,) a'([ a,)] d'( d,) |
    a'8( a,) d'[( d,]) e'( e,) |
    a8( a,) e''[( e,]) a( a,) |
    fs'8( fs,) b'[( b,]) fs'( fs,) |
    b'8( b,) a'[( a,]) d'( d,) |
    a'8( a,) d'[( d,]) e'( e,) |
    
    \barNumberCheck 25
    a8( a,) e''[( e,]) a4 |
    R2. |
    cs16( b a gs  fs e d cs  b a gs fs |
    e4) r e'( |
    fs4 gs a) |
    r16 e( fs e  fs a gs a  gs b a b |
    a16 cs b cs  b d cs d)  cs8(\prall b16 a |
    e'4) r r16 a,( c ds |
    
    \barNumberCheck 33
    e4) r r16 a,( c ds |
    e4. d!8 c4 |
    d4 e e, |
    a,4) r r16 a'( c ds |
    e4) r r16 a,-\slurShapeD ( c ds |
    e4. d!8 c4 |
    d4 e e, |
    a4) a'( gs) |
    
    \barNumberCheck 41
    r8 a16( gs  a e fs d  e cs d b |
    cs4) a'( gs) |
    r8 a16( gs  a e fs d  e cs d b |
    cs16 a b gs  a e fs d  e cs d b |
    cs8 d e4 e, |
    a4) a'( gs |
    a4 d, e |
    <a, a'>4) r r |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    << 
      { 
        a'2( \voiceTwo g!4) |
        s4 a( g) |
        a2
      } 
      \new Voice {
        s2 \voiceThree g16-\slurShapeG ( cs d e |
        \oneVoice <d f>4) s \voiceThree g,16( cs d e |
        <d f>4 <e g>)
      } 
    >>
    \oneVoice <a, d f>4( |
    <a e'>4 <bf d> <a c> |
    <g bf>4 <f a> <e g> |
    <d f>4 <e g> <c e> |
    <f a>4 <e g> <d f>) |
    r16 c( d c  d f e f  e g f g |
    
    \barNumberCheck 57
    f16 a g a  g bf a bf)  a8(\prall g16 f |
    c'4) \osp #'(2.5 . 0) c,( ef) |
    r16 d( e! d  e g fs! g  fs a g a |
    g16 bf a bf  a c bf c)  bf8(\prall a16 g |
    d'4) d,( f) |
    r16 e( fs! e  fs a gs a  gs b a b |
    a16 c b c  b d c d)  c8(\prall b16 a |
    e'4) \clef treble r16 e( f gs a4~ |
    
    \barNumberCheck 65
    a16) a( bf cs!  d4 g, |
    a4-.) \clef bass d,( g, |
    a4-.)  d, <bf, bf'> |
    <a a'>4 r \clef treble r16 d''( f gs |
    a4) r r16 d,( f gs |
    a4. g!8 f4 |
    g4 a a, |
    d4) r r16 d( f gs |
    
    \barNumberCheck 73
    a4) r r16 d,-\slurShapeS ( f gs |
    a4. g!8 f4 |
    g4 a a, |
    d4) d'( cs) |
    r8 d16-\slurShapeT ( cs  d a b g  a fs g e |
    fs4) d'( cs) |
    r8 d16-\slurShapeU ( cs  d a b g  a fs g e |
    fs16 d e cs \clef bass d a b g  a fs g e |
    
    \barNumberCheck 81
    fs8 g a4 a, |
    d4) d'( cs |
    d4 g, a) |
    d,,4 \osp #'(-2 . 0) d'_( cs |
    d g, a |
    <d, d'>4) r r |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2\p s4-\tweak Y-offset #0.5 \mf |
    s2. |
    s2\p s4-\tweak Y-offset #1 \mf |
    s2. |
    s2\p s4-\tweak Y-offset #1 \mf |
    s2. |
    s2\p s4-\tweak Y-offset #1 \mf |
    s2 s8.\> s16\! |
    
    \barNumberCheck 9
    s2\p s4-\tweak Y-offset #1 \mf |
    s8\> s\! s2\p |
    s2 s4-\tweak Y-offset #1 \mf |
    s8\> s\! s2\p |
    s2 s4-\tweak Y-offset #1 \mf |
    s8\> s\! s4.\p\< s8\! |
    s2.-\tweak Y-offset #0.5 \mf |
    s2. |
    
    \barNumberCheck 17
    s2.\dim |
    s2. |
    s2.\p |
    s2.*3 |
    s2.\pocoCresc
    s2. |
    
    \barNumberCheck 25
    s2 s4\mf |
    s2. |
    s2.\dim |
    s2\p s4\cresc |
    s2 s4\mf |
    s16 s8.\p s2\cresc |
    s2 s4\mf |
    s16 s4..\p s16 s8.\mf |
    
    \barNumberCheck 33
    s16 s4..-\tweak Y-offset #-2 \p s16 s8.-\tweak Y-offset #-2 \mf |
    s16 s4.\p\< s16\! s s8.\mf |
    s4 s2-\tweak Y-offset #-1 \dim |
    s2-\tweak Y-offset #-2 \p s4-\tweak Y-offset #-2 \mf |
    s16 s4..-\tweak Y-offset #-2 \p s16 s8.\mf |
    s16 s4.\p\< s16\! s s8.\mf |
    s4 s2\dim |
    s8 s\f s2 |
    
    \barNumberCheck 41
    s2. |
    s8 s-\tweak Y-offset #-2 \p s2 |
    s2. |
    s2.\cresc |
    s2. |
    s8 s\f s2 |
    s2.\dim |
    s2.\p |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    s4-\tweak Y-offset #-1 \p s8.-\tweak Y-offset #-1 \< s16\!
      s8.-\tweak Y-offset #1 \> s16\! |
    s4 s8.-\tweak Y-offset #-1 \< s16\! s8.-\tweak Y-offset #1 \> s16\! |
    s16 s8.-\tweak Y-offset #1 \< s8 s\! s4\mf |
    s4 s2\dim |
    s2. |
    s4 s8.\< s16\! s8.\> s16\! |
    s2. |
    s4\p s2\cresc |
    
    \barNumberCheck 57
    s2. |
    s16 s8.-\tweak Y-offset #-1.5 \mf s2 |
    s16 s8.\p s2\cresc |
    s2. |
    s16 s8.-\tweak Y-offset #-1 \mf s2 |
    s16 s8.\p s2\cresc |
    s2. |
    s16 s\mf s8\p s2\cresc |
    
    \barNumberCheck 65
    s4 s2-\tweak Y-offset #1 \f |
    s4 s2\dim |
    s2 s4\p |
    s2\p s16 s8.\mf |
    s16 s4..\p s16 s8.\mf |
    s2 s16 s8.\mf |
    s4 s2\dim |
    s2\p s16 s8.\mf |
    
    \barNumberCheck 73
    s16 s4..\p s16 s8.\mf |
    s16 s4..\p s16 s8.\mf |
    s4 s2\dim |
    s8\p s\f s2 |
    s2. |
    s8 s\p s2 |
    s2. |
    s2.\cresc |
    
    \barNumberCheck 81
    s2. |
    s2.-\tweak Y-offset #-2 \f |
    s2. |
    s8 s\p s2 |
    s4 s2^\rall |
    s2. |
  }
}

pedal = {
  \repeat volta 2 {
    s2-\tweak Y-offset #-1.5 \sd s4\su |
    s2. |
    s2\sd s4\su |
    s2. |
    s2-\tweak Y-offset #-0.5 \sd s4\su |
    s2. |
    s2\sd s4\su |
    s2. |
    
    \barNumberCheck 9
    s2\sd s4-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.\su |
    
    \barNumberCheck 17
    s2.*2 |
    s4\sd s-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud
      s-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 25
    s4-\tag layout \sd -\tag midi \sud s-\tag layout \sd -\tag midi \sud s\su |
    s2.*7 |
    
    \barNumberCheck 33
    s2.*16 |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    s2.*32 |
    
    \barNumberCheck 81
    s2.*6 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante" 4 = 92
    s2.*40 |
    
    \barNumberCheck 41
    s2.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 88 s4 \tempo 4 = 84 s \tempo 4 = 76 s |
    \tempo 4 = 72 s2. |
  }
  \repeat volta 2 {
    \barNumberCheck 49
    \tempo 4 = 92
    s2.*32 |
    
    \barNumberCheck 81
    s2.*4 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 88 s4 \tempo 4 = 84 s \tempo 4 = 76 s |
          \tempo 4 = 72 s2. |
        }
        {
          \tempo 4 = 84 s4 \tempo 4 = 76 s \tempo 4 = 69 s |
          \tempo 4 = 40 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*6 \break
  s2.*5 \pageBreak
  
  % page 2
  s2.*3 \break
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
  s2.*3 \break
  s2.*3 \pageBreak
  
  % page 4
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*4 \break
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

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}

%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.260"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/b/b9/IMSLP914431-PMLP509097-E4463_22-28-Scarlatti_-_Keyboard_Sonatas,_L.118-132.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . -0.2))
                        ((0 . 0.2) (0 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . -0.2))
                        ((0 . 0.2) (0 . 0.2) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 4.5) (0 . 4.5) (0 . 4.5) (0 . 4.5))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . 2.5))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0.5) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                        ((0 . -0.5) (0 . 0.5) (0 . 1) (0 . 0))
                      ) \etc
slurShapeP = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeQ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 2) (0 . -2))
                      ) \etc
slurShapeR = \shape #'(
                        ((0 . -1) (0 . 0.75) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (-0.4 . 0) (-0.4 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (-0.3 . 0) (-0.3 . 0))
                      ) \etc
slurShapeT = \shape #'((0.3 . 0) (0.3 . 0.5) (-1 . 0.7) (0 . -5)) \etc
slurShapeU = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeV = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . -0.7)) \etc
slurShapeW = \shape #'((0 . -1) (0 . 0.5) (0 . 1) (0 . -1.5)) \etc

%
% Music
%

global = {
  \time 3/4
  \key g \major
  \set Staff.printKeyCancellation = ##f
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g'8-\slurShapeA ( b d g b d |
    g,2.~ |
    g8) a( d, b c4~ |
    c8 e c a b d |
    b8 g a c e, fs |
    g2) b'4-\slurShapeB (~ |
    b8 a d, c b a) |
    \appoggiatura { a8 } b2 b'4(~ |
    
    \barNumberCheck 9
    b8 a d, c b a) |
    \appoggiatura { a8 } b2 b'4(~ |
    b8 g fs e) d( cs) |
    \appoggiatura { cs8 } d2 a'4-\slurShapeC (~ |
    a8 e a, g' fs e) |
    \appoggiatura { e8 } fs2 a4->~ |
    a8 a( d b a gs) |
    \appoggiatura { gs8 } a2.(~ |
    
    \barNumberCheck 17
    a8 b d, e fs gs |
    a8 e cs d e a,~ |
    a8 b d, e fs gs |
    a8)( a, a' a, a' a, |
    a'8 a, a' a, a' a,) |
    \bar "||"
    \key bf \major
    a''8( a, a' a,) a'-\slurShapeD ( bf |
    c8 bf a gf f ef |
    df8 c bf af gf f |
    
    \barNumberCheck 25
    ef8)_( ef' ef, ef' ef, ef' |
    ef,8 ef' ef, ef' ef, ef' |
    ef,8 ef' ef, ef' ef, ef' |
    f,8) f'-\slurShapeE ( f, f' f, f' |
    f, f' f, f' f, f' |
    gf,8)( f' gf, f' gf, f' |
    gf,8 ef' gf, ef' af, ef' |
    bf8)-\slurShapeF ( ef gf, ef' bf ef |
    
    \barNumberCheck 33
    gf,8 ef' bf ef gf, ef' |
    f,8)( ef' c ef f, ef' |
    c8 ef f, ef' c ef |
    f,8)( d' g, d' f, d' |
    g,8 d' f, d' g, d' |
    e,8)( d' g, d' e, d' |
    e,8 c' g c e, c' |
    \bar "||"
    \key g \major
    e,8)-\slurShapeG ( e' a, e' g, e' |
    
    \barNumberCheck 41
    e,8 e' a, e' g, e' |
    fs,) e'-\slurShapeH ( d cs d e |
    fs8 e d cs b a |
    b8 cs d cs b a |
    g8 fs e d cs d |
    cs_\prall b a4) r |
    r8 d( a fs' d a' |
    fs8 d' a fs' d a |
    
    \barNumberCheck 49
    b4-.) cs4.-\slurShapeJ (\trill b16 cs |
    d4-.) r r |
    R2. |
    b4-. cs4.(\trill b16 cs |
    d8) fs,( g gs a as |
    b8 cs d e fs g! |
    gs8 a g fs e d |
    e8-.) fs16-\slurShapeK ( g  fs8 e d cs |
    
    \barNumberCheck 57
    d8) fs,( g gs a as |
    b8 cs d e fs g! |
    gs8 a g fs e d |
    e8-.) fs16( g  fs8 e d cs) |
    \bar "||"
    \key bf \major
    d'8( d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    
    \barNumberCheck 65
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 d, d' d, d' d, |
    d'8 e, d' e, d' e,) |
    \bar "||"
    \key g \major
    \appoggiatura { d'8 } c8-\slurShapeM ( b a gs a b |
    
    \barNumberCheck 73
    gs8 f e d cs b |
    cs8 d e g, f e |
    f8 g a c, bf a |
    bf8 a' g f e d |
    cs_\prall b a4-.) r |
    R2. |
    r8 fs'( g gs a as |
    b8 cs d fs g gs |
    
    \barNumberCheck 81
    a8 as b cs d d,) |
    \grace { d16( e fs } e2)-\slurShapeN (-\tweak X-offset #1 \trill d8 cs |
    d4) r r |
    r8 fs,( g gs a as |
    b8 cs d fs g gs |
    a8 as b cs d d,) |
    \grace { d16( e fs } e2)(-\tweak X-offset #1 \trill d8 cs |
    d8) a'( g fs g a |
    
    \barNumberCheck 89
    as8 b a g fs g |
    gs8 a g fs e d |
    e8-.) fs16( g  fs8 e d cs |
    d8) a( g fs g a |
    as8 b a g fs g |
    gs8 a g fs e d |
    % Third beat, source has c natural, but cs according to an urtext
    e8-.) fs16( g  fs8 e d cs |
    d4) r r |
  }
  \repeat volta 2 {
    \barNumberCheck 97
    d2 r4 |
    a''8( fs d a fs d |
    c'!2.) |
    a'8( fs c a fs c |
    d'2.) |
    b'8( g d b g d |
    c'2.) |
    a'8( fs c a fs c |
    
    \barNumberCheck 105
    b'2.) |
    r8 d( g, a b c |
    d8 g, b g d' g, |
    \stemUp f' g, d' g, b g |
    f' g, d' g, b g |
    c8)^( g e' g, c g |
    g' g, e' g, c g |
    g' g, e' g, c g |
    
    \barNumberCheck 113
    bf8)^( g g' g, e' g, |
    bf8 g g' g, e' g, |
    g'8 g, bf g c g |
    \bar "||"
    \key bf \major
    df'8)( f, bf f c' f, |
    df'8 f, bf f c' f, |
    df'8 f, c' f, df' f, |
    \stemNeutral g'8)( bf, df bf g' bf, |
    df8 bf g' bf, df bf |
    
    \barNumberCheck 121
    g'8 bf, df bf g' bf, |
    af'8)( ef c af c ef |
    af8 ef c af c ef |
    af8 c, df c g' c, |
    f8 c df c bf c |
    e8 c df c bf c |
    e8 c df c f bf, |
    e8)( bf g' g, bf g |
    
    \barNumberCheck 129
    df'8 g, g' g, bf g |
    df'8 g, g' g, df' g, |
    g'8)-\slurShapeO ( bf, cs bf e bf |
    g'8 bf, cs bf e bf |
    g'8 bf, bf' bf, a' bf, |
    a'8 bf, g' bf, f' bf, |
    \acciaccatura { g'8 } f bf, e bf d bf |
    cs8 a) a'-\slurShapeP ( g f e |
    
    \barNumberCheck 137
    fs8 g a c, bf a |
    bf8 c d f,! ef! d |
    ef8 d' c bf a g |
    fs8-\insideSlur \prall e d4-.) r |
    \bar "||"
    \key g \major
    r8 b( g d' b g' |
    d8 b' g d' b d, |
    e4-.) fs4.(\trill e16 fs |
    g2.) |
    
    \barNumberCheck 145
    R2. |
    e4-. fs4.(\trill e16 fs |
    g8) d-\slurShapeQ ( ef e f fs |
    g8 a bf b c cs |
    \stemUp d8 c! b a g b |
    a8 c b a g fs |
    \stemNeutral g8) d'-\slurShapeR ( ef e f fs |
    g8 a bf b c cs |
    
    \barNumberCheck 153
    d8 c! b a g b |
    a8 c b a g fs |
    \bar "||"
    \key bf \major
    g8)( g, g' g, g' g, |
    g'8 g, g' g, g' g, |
    g'8 g, g' g, g' g, |
    g'8 g, g' g, g' g, |
    g'8)-\slurShapeS ( af, g' af, g' af, |
    f'8 af, f' af, f' af, |
    
    \barNumberCheck 161
    f'8 af, g' b, af' c, |
    g'8)( g, b g d' g, |
    g'8 g, b g d' g, |
    g'8 g, c g ef' g, |
    g'8 g, c g ef' g, |
    g'8)( c, af' c, g' c, |
    f8 c e df f c |
    e8 df f c e df |
    
    \barNumberCheck 169
    f8 c gf' c, f c |
    ef8)( c fs c a'! c, |
    c'8 c, ef c fs c |
    c'8 c, ef c fs c |
    c'8 d, fs c a' d, |
    c'8 d, fs c a' d, |
    bf'8 d, g d cs' e, |
    d'8 d, a' d, c'! d, |
    
    \barNumberCheck 177
    bf'8 d, g d cs' d, |
    d'8)-\slurShapeT ( a fs d a fs |
    d8 a fs 
    << 
      { 
        \voiceDown d[ a fs] |
        d4_.)_\fermata
      } 
      \new Voice { 
        \oneVoice d'''8\rest d4\rest |
        r4\fermata
      } 
    >>
    \staffUp \oneVoice \bar "!!" \key g \major r4 r |
    R2. |
    r8 b,( c cs d ds |
    e8 fs g b c cs |
    d8 ds e fs g g,) |
    
    \barNumberCheck 185
    \grace { g16( a b } a2)(\trill g8 fs |
    g4) r r |
    r8 b,-\slurShapeU ( c cs d ds |
    e8 fs g b c cs |
    d8 ds e fs g g,) |
    \grace { g16( a b } a2)(\trill g8 fs |
    g8) d'-\slurShapeV ( c b c d |
    ds8 e d c b c |
    
    \barNumberCheck 193
    cs8 d c b a g |
    a8 e \afterGrace 15/16 fs2-\insideSlur \trill { e16 fs } |
    g8)( b a g a b |
    c8) c( b a g a |
    b8) b-\slurShapeW ( a g fs g |
    a8 e \afterGrace 15/16 fs2-\insideSlur \trill { e16 fs } |
    g8) d'( c b c d |
    e4-.) fs4.(\trill e16 fs |
    
    \barNumberCheck 201
    g8 d b d g, b |
    e,4-.) fs4.(\trill e16 fs |
    g4) r r |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R2. |
    \clef treble g8( b d g b d) |
    \clef bass d,,2(~ d8 fs |
    g2) g,4( |
    c4-.) d-. d,-. |
    \clef treble g'8( b d g b d) |
    \clef bass d,,2. |
    \clef treble g8( b d g b d) |
    
    \barNumberCheck 9
    \clef bass d,,2. |
    \clef treble g8( b d g b d) |
    \clef bass e,,2. |
    \clef treble fs8( a d fs a d) |
    \clef bass a,,2. |
    d8( fs a d fs a) |
    b,,2. |
    cs8( e a cs e a) |
    
    \barNumberCheck 17
    e,,2.( |
    a2. |
    e2. |
    a2.) |
    g'!2.(\prall |
    \key bf \major
    f2.) |
    f2. |
    f2. |
    
    \barNumberCheck 25
    <f gf bf>2. |
    <f af cf>2. |
    <ef af cf>2. |
    <d f bf>2. |
    <df f bf>2. |
    <cf ef bf'>2. |
    <cf ef af>2. |
    <bf ef gf>2. |
    
    \barNumberCheck 33
    q2. |
    <a! f' a!>2. |
    q2. |
    <b f' g>2. |
    q2. |
    <c g' c>2. |
    q2. |
    \key g \major
    <cs e a>2. |
    
    \barNumberCheck 41
    q2. |
    d2.-\slurShapeI ( |
    d'2. |
    g,2. |
    g,2. |
    a4.) \osp #'(-0.5 . 0) g'8( fs e |
    d2. |
    fs2. |
    
    \barNumberCheck 49
    g4-.) a2 |
    r8 d,( a fs' d a' |
    fs8 d' a fs' d fs, |
    g4-.) a( a, |
    d2. |
    g2. |
    fs2. |
    g4-.) a-\slurShapeL ( a, |
    
    \barNumberCheck 57
    d2. |
    g2. |
    fs2. |
    g4-.) \osp #'(0 . 2.5) a( a,) |
    \key bf \major
    \clef treble d'2._( |
    c2.-\tag layout \prallprall -\tag midi \prall |
    << 
      { 
        \voiceTwo bf2.) |
        s2. |
      } 
      \new Voice {
        \voiceThree bf8( c d ef f g |
        <bf, af'>2.) |
      } 
    >>
    
    \barNumberCheck 65
    \oneVoice <b f' af>2. |
    q2. |
    <c f af>2. |
    q2. |
    <d f af b>2. |
    q2. |
    <e gs b>2. |
    \key g \major
    \grace { s8 } <e a c>2. |
    
    \barNumberCheck 73
    <e gs b>2. |
    << 
      { \voiceTwo a,2.( } 
      \new Voice { \voiceThree a'4 b\rest b\rest } 
    >>
    \clef bass \oneVoice d,,2. |
    g,2) g'4( |
    a4 a,-.) r8 fs'!( |
    g8 gs a as b cs |
    d2. |
    g,2. |
    
    \barNumberCheck 81
    fs2.) |
    g4( a a,) |
    r8 fs'( g a b cs |
    d2. |
    g,2. |
    fs2.) |
    g4( a a, |
    d2.) |
    
    \barNumberCheck 89
    <g d' g>2. |
    <fs a d>2.( |
    g4-.) a( a, |
    d2. |
    g2. |
    fs2. |
    g4-.) \osp #'(0 . 3) a( a,) |
    <d, d'>4 r r |
  }
  \repeat volta 2 {
    \barNumberCheck 97
    d'8( fs a d fs a) |
    d,,2. |
    c!8( fs a c fs a) |
    c,,2. |
    b8( d g b d g) |
    b,,2. |
    a8( c fs a c fs) |
    a,,2. |
    
    \barNumberCheck 105
    g8( b d g b d) |
    g,,2. |
    <g' d' f>2. |
    q2. |
    q2. |
    <g c e>2. |
    q2. |
    q2. |
    
    \barNumberCheck 113
    <g bf c e>2. |
    q2. |
    q2. |
    \key bf \major
    <f bf df>2. |
    q2. |
    q2. |
    q2. |
    q2. |
    
    \barNumberCheck 121
    <ef bf' df>2. |
    <ef af c>2. |
    q2. |
    <df f c'>2. |
    <df f bf>2. |
    q2. |
    q2. |
    <c g' bf>2. |
    
    \barNumberCheck 129
    q2. |
    q2. |
    % d natural according to an urtext, df in source
    <bf d g>2. |
    q2. |
    q2. |
    q2. |
    q2. |
    <a e' a>2. |
    
    \barNumberCheck 137
    d2.( |
    g2. |
    c,2. |
    d4.) c'8( b a |
    \key g \major
    g2.) |
    b,2.( |
    c4-.) d2 |
    r8 d( b g' d b' |
    
    \barNumberCheck 145
    g8 d' b g' d b |
    c4-.) d2( |
    g,2. |
    c2. |
    b2. |
    c4) d( d, |
    g2. |
    c2. |
    
    \barNumberCheck 153
    b2. |
    c4-.) d( d, |
    \key bf \major
    g2.) |
    <g f'>2. |
    <g ef'>2. |
    <g c ef>2. |
    <f c' ef>2. |
    <f d' f>2. |
    
    \barNumberCheck 161
    <f c' d f>2. |
    <f b d>2. |
    q2. |
    <ef g d'>2. |
    <ef g c>2. |
    <df f c'>2. |
    <df f bf>2. |
    q2. |
    
    \barNumberCheck 169
    <c ef bf'>2. |
    <c ef a>2. |
    <c ef fs a>2. |
    <c ef fs a c>2. |
    <d fs a c>2. |
    q2. |
    <d g bf>2. |
    <d a' c d>2. |
    
    \barNumberCheck 177
    <d g bf>2. |
    d2. |
    d4 r8 s4. |
    s4 \key g \major r4 r8 b_( |
    c8 cs d ds e fs |
    g2. |
    c,2. |
    b2.) |
    
    \barNumberCheck 185
    c4_( d d,) |
    r8 \stemUp b'_( c d e fs |
    \stemNeutral g2. |
    c,2. |
    b2.) |
    c4_( d d,) |
    <g' b d>2. |
    <g c e>2. |
    
    \barNumberCheck 193
    <g b d>2. |
    <c, c'>4 <d a' c>2 |
    << 
      { 
        \voiceThree g8( d' c b c d |
        e8) e( d c b c |
        d8) d( c b a b |
      } 
      \new Voice {
        \voiceTwo g2. |
        g2. |
        g2. |
      } 
    >>
    \oneVoice <c, c'>4-.) <d a' c>2( |
    <g b>2.) |
    <c, c'>4-. <d a' c>2( |
    
    \barNumberCheck 201
    <g b>2.) |
    c,4-. \osp #'(0 . 0.5) d_( d, |
    g4) r r |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\f |
    s2.*4 |
    s2.\p |
    s2.*2 |
    
    \barNumberCheck 9
    s2. |
    s2.\cresc
    s2.*5 |
    s2.\f |
    
    \barNumberCheck 17
    s2.*3 |
    s2-\tweak Y-offset #-1 \> s8 s\! |
    s2. |
    % key bf major
    s2\p s8\< s\! |
    s2.\> |
    s2 s8 s\! |
    
    \barNumberCheck 25
    s2.-\tweak Y-offset #0.5 \p |
    s2. |
    s2.\< |
    s2. |
    s2 s8 s\! |
    s2.\> |
    s8\! s\< s4. s8\! |
    s2. |
    
    \barNumberCheck 33
    s2\> s8 s\! |
    s2.\p |
    s2.\cresc |
    s2.*4 |
    % key g major
    s2.\f |
    
    \barNumberCheck 41
    s2. |
    s4. s4\< s8\! |
    s2.*3 |
    s4. s\p |
    s2.\cresc |
    s2. |
    
    \barNumberCheck 49
    s2.\f |
    s8 s\p s2\cresc |
    s2. |
    s2.\f |
    s8 s\p s2\cresc |
    s2.*2 |
    s2.\f |
    
    \barNumberCheck 57
    s4\p s2\cresc |
    s2.*2 |
    s2.\f |
    % key bf major
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 65
    s2.*7 |
    % key g major
    s2. |
    
    \barNumberCheck 73
    s2.*4 |
    s2 s8 s\f |
    s2.*3 |
    
    \barNumberCheck 81
    s2.*2 |
    s8 s\p s2 |
    s2.*3 |
    \grace { s8.\< } s2 s8 s\! |
    s2.\f |
    
    \barNumberCheck 89
    s2.*3 |
    s8 s\p s2\cresc |
    s2.*3 |
    s2.\f |
  }
  \repeat volta 2 {
    \barNumberCheck 97
    s2.\p |
    s2. |
    s2.\cresc |
    s2.*5 |
    
    \barNumberCheck 105
    s2.-\tweak Y-offset #-2 \f |
    s2. |
    s8\f s\p s2 |
    s2.*5 |
    
    \barNumberCheck 113
    s2.*2 |
    s8 s\< s2 |
    % key bf major
    s2.\! |
    s2. |
    s4 s4.\< s8\! |
    s2.\cresc |
    s2. |
    
    \barNumberCheck 121
    s2. |
    s2.\f |
    s2.*6 |
    
    \barNumberCheck 129
    s2.*8 |
    
    \barNumberCheck 137
    s2.*3 |
    s4. s\p |
    % key g major
    s8 s-\tweak Y-offset #-2.5 \cresc s2 |
    s2. |
    s2.-\tweak Y-offset #-2 \f |
    s8 s\p s2\cresc |
    
    \barNumberCheck 145
    s2. |
    s2.\f |
    s8\f s\p s2 |
    s2.*2 |
    s2.\f |
    s8 s\p s2\cresc |
    s2. |
    
    \barNumberCheck 153
    s2.*2 |
    % key bf major
    s2\f\> s8 s\! |
    s2.\p |
    s2. |
    s2\< s8 s\! |
    s2.*2 |
    
    \barNumberCheck 161
    s2\< s8 s\! |
    s2.*3 |
    s2\< s8 s\! |
    s2. |
    s2.\cresc |
    s2. |
    
    \barNumberCheck 169
    s2.*2 |
    s2.\f |
    s2.*5 |
    
    \barNumberCheck 177
    s2.*3 |
    s4 %{ key g major %} s4. s8\f |
    s2.*4 |
    
    \barNumberCheck 185
    s2. |
    s8 s\p s2 |
    s2.*3 |
    s2\< s8 s\! |
    s2.\f |
    s2. |
    
    \barNumberCheck 193
    s2.*2 |
    s2.-\tweak Y-offset #1 \p |
    s2.\cresc |
    s2.*2 |
    s2.-\tweak Y-offset #-3 \f |
    s2. |
    
    \barNumberCheck 201
    s2.*3 |
  }
}

pedal = {
  \repeat volta 2 {
    s2. |
    s2.\sd |
    s2.-\tweak Y-offset #2 \su |
    s2.*2 |
    s2.\sd |
    s2.\su |
    s2.-\tweak Y-offset #-2 \sd |
    
    \barNumberCheck 9
    s2.\su |
    s2.-\tweak Y-offset #-2 \sd |
    s2.\su |
    s2.-\tweak Y-offset #-2 \sd |
    s2.-\tweak Y-offset #1 \su |
    s2.\sd |
    s2.-\tweak Y-offset #1 \su |
    s2.\sd |
    
    \barNumberCheck 17
    s2.\su |
    s2.*4 |
    % key bf major
    s2.*3 |
    
    \barNumberCheck 25
    s2.\sd |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 33
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    % key g major
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 41
    s2. |
    s2.\su |
    s2.*6 |
    
    \barNumberCheck 49
    s2.*8 |
    
    \barNumberCheck 57
    s2.*4 |
    % key bf major
    s2.\sd |
    s2. |
    s2.-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 65
    s2.-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tweak Y-offset #-1 -\tag layout \sd -\tag midi \sud |
    % key g major
    s2.\su |
    
    \barNumberCheck 73
    s2.*24 |
  }
  \repeat volta 2 {
    \barNumberCheck 97
    s2.\sd |
    s2.-\tweak Y-offset #1 \su |
    s2.\sd |
    s2.-\tweak Y-offset #1 \su |
    s2.\sd |
    s2.-\tweak Y-offset #1 \su |
    s2.\sd |
    s2.\su |
    
    \barNumberCheck 105
    s2.-\tweak Y-offset #-2 \sd |
    s2.\su |
    s2.\sd |
    s2.*2 |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.*2 |
    
    \barNumberCheck 113
    s2.-\tag layout \sd -\tag midi \sud |
    s2.*2 |
    % key bf major
    s2.-\tag layout \sd -\tag midi \sud |
    s2.*2 |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    
    \barNumberCheck 121
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 129
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.\su |
    
    \barNumberCheck 137
    s2.*4 |
    % key g major
    s2.\sd |
    s2.\su |
    s2.*2 |
    
    \barNumberCheck 145
    s2.*8 |
    
    \barNumberCheck 153
    s2.*2 |
    % key bf major
    s2.\sd |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 161
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 169
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.*2 |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    
    \barNumberCheck 177
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tag layout \sd -\tag midi \sud |
    s2. |
    s4-\tweak Y-offset #-3 \su %{ key g major %} s2 |
    s2.*4 |
    
    \barNumberCheck 185
    s2.*16 |
    
    \barNumberCheck 201
    s2.*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2. = 76
    s2.*88 |
    
    \barNumberCheck 89
    s2.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 2. = 69 s4 \tempo 2. = 63 s \tempo 2. = 58 s |
    \tempo 2. = 54 s2. |
  }
  \repeat volta 2 {
    \tempo 2. = 76
    \barNumberCheck 97
    s2.*80
    
    \barNumberCheck 177
    s2.*3 |
    \tempo 4 = 40 s4 \tempo 2. = 76 s2 |
    s2.*4 |
    
    \barNumberCheck 185
    s2.*16 |
    
    \barNumberCheck 201
    s2. |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 2. = 69 s4 \tempo 2. = 63 s \tempo 2. = 58 s |
          \tempo 2. = 54 s2. |
        }
        {
          \tempo 2. = 66 s4 \tempo 2. = 58 s \tempo 2. = 52 s |
          \tempo 4 = 40 s4 \tempo 2. = 76 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 2
  s2.*6 \break
  s2.*6 \break
  s2.*7 \break
  s2.*7 \break
  s2.*7 \pageBreak
  
  % page 3
  s2.*7 \break
  s2.*6 \break
  s2.*6 \break
  s2.*7 \break
  s2.*7 \pageBreak
  
  % page 4
  s2.*7 \break
  s2.*7 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \pageBreak
  
  % page 5
  s2.*6 \break
  \grace { s8 } s2.*6 \break
  s2.*7 \break
  s2.*6 \break
  s2.*7 \break
  s2.*7 \pageBreak
  
  % page 6
  s2.*7 \break
  s2.*7 \break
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

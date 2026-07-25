%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in C major"
  opus   = "K.251"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/4/46/IMSLP914834-PMLP506982-E4523_21-23-Scarlatti_-_Keyboard_Sonatas,_L.301-315.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0.5) (0 . 0) (0 . -1) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 1) (0 . -0.5))
                      ) \etc

beamPositionsA = \once \override Beam.positions = #'(1 . 3.5)

%
% Music
%

global = {
  \time 3/8
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \addStaccato {
      \stemDown c''8 g c |
      e c e |
    }
    a16( f g e f d |
    e4 g8) |
    c,4( g'8) |
    f8( e d |
    c8-.)\prall b-. c-. |
    a16( a' c,8-.) b-. |
    
    \barNumberCheck 9
    \appoggiatura { b8 } c4. |
    r16 c( d c e f |
    a4 g8) |
    r16 c,( d c e fs) |
    \appoggiatura { fs16 } g4. |
    r16 c,( d c e fs) |
    \appoggiatura { fs16 } g4. |
    r16 \stemNeutral g,( fs g a b |
    
    \barNumberCheck 17
    c16 a gs a b c |
    d16 b a b c d |
    e16 d c d e fs |
    g4 d8) |
    \addStaccato {
      e8 c e |
      fs8 e fs |
    }
    g8-. e-. \osp #'(-0.5 . 0) c->(~ |
    c8 b16 d g fs |
    
    \barNumberCheck 25
    e16 d c b a g |
    fs16 e d8-.) r |
    r16 g( fs g g'8-.)\noBeam |
    r16 g,( fs g g'8-.)\noBeam |
    r16 g,( fs g g'8-.)\noBeam |
    r16 g,( fs g g'8-.)\noBeam |
    r16 g,( fs g g'[ fs]) |
    fs16( e) e( d) d( c |
    
    \barNumberCheck 33
    b16 g fs g g'8-.)\noBeam |
    r16 g,( fs g g'8-.)\noBeam |
    r16 g,( fs g g'8-.)\noBeam |
    r16 g,( fs g g'8-.)\noBeam |
    r16 g,( fs g g'[ fs]) |
    fs16( e) e( d) d( c |
    b16 b' g d b d) |
    d16( e) \appoggiatura { d8 } c4(-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 41
    b16)-\slurShapeA ( g' d b g b) |
    b16( c) \appoggiatura { b8 } a4(-\tag layout \prallprall -\tag midi \prall |
    g16) b'( g d b d) |
    d16( e) \appoggiatura { d8 } c4(-\tag layout \prallprall -\tag midi \prall |
    b16)-\slurShapeA ( g' d b g b) |
    b16( c) \appoggiatura { b8 } a4(-\tag layout \prallprall -\tag midi \prall |
    g4.) |
  }
  \repeat volta 2 {
    r16 b( g b d e) |
    
    \barNumberCheck 49
    e4( ds8) |
    r16 b( g a b g') |
    g4( fs8) |
    r16 b,( g a b e) |
    e4( d!8) |
    r16 d( b c d gs) |
    gs4( a8) |
    r16 e( cs d e a) |
    
    \barNumberCheck 57
    a4( g!8) |
    r16 g( e f g cs) |
    cs4( d8) |
    r16 d,( bf c d d') |
    d4( c8) |
    r16 bf,( g a bf bf') |
    bf4( a8) |
    r16 g,( ef f g g') |
    
    \barNumberCheck 65
    g4( f8) |
    r16 ef,( c d ef ef') |
    ef4( d8) |
    r16 \beamPositionsA c,( af bf c c') |
    c4( bf8) |
    r16 af,( f g af af') |
    af8( g) r |
    r16 f( e! f g bf) |
    
    \barNumberCheck 73
    <g bf>8( <f a!>4) |
    r16 g-\slurShapeB ( fs g a c |
    b!16 g fs g a b |
    c16 g fs g b c |
    d16 g, fs g c d |
    e16 g, fs g d' e |
    f!16 g, fs g e' f! |
    g16 g,fs g f'! g |
    
    \barNumberCheck 81
    a16 g f e d c |
    b16 a g8-.) r |
    r16 c( b c c'8-.) |
    r16 c,( b c c'8-.) |
    r16 c,( b c c'8-.) |
    r16 c,( b c c'8-.) |
    r16 c,( b c c' b) |
    b16( a) a( g) g( f |
    
    \barNumberCheck 89
    e16 c b c c'8-.) |
    r16 c,( b c c'8-.) |
    r16 c,( b c c'8-.) |
    r16 c,( b c c'8-.) |
    r16 c,( b c c' b) |
    b16( a) a( g) g( f |
    e16 c' g e c g |
    d16 g') \appoggiatura { g8 } f4(-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 97
    e16) g( e c g e |
    d16 e') \appoggiatura { e8 } d4(-\tag layout \prallprall -\tag midi \prall |
    c16) c'( g e c g |
    d16 g') \appoggiatura { g8 } f4(-\tag layout \prallprall -\tag midi \prall |
    e16) g( e c g e |
    d16 c') \afterGrace 15/16 d,4(\trill { c32 d } |
    c4.->) |
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s4.*7 |
    \voiceThree f'8( e-.) d-. |
    
    \barNumberCheck 9
    s4. |
    c8( e g) |
    b,8( d g) |
    c,8( e g) |
    b,8( d g) |
    c,8( e g) |
    b,8( d g) |
    s4. |
    
    \barNumberCheck 17
    s4.*8 |
    
    \barNumberCheck 25
    s4.*7 |
    \osp #'(0.5 . 1) g,4( fs8 |
    
    \barNumberCheck 33
    \hideNoteHead g8) s4 |
    s4.*4 |
    \osp #'(0.5 . 1) g4( fs8 |
    \hideNoteHead g4) s8 |
    s4. |
    
    \barNumberCheck 41
    g4. |
    g4( fs8 |
    \hideNoteHead g4) s8 |
    s4. |
    g4. |
    g4( fs8 |
    \hideNoteHead g4.) |
  }
  \repeat volta 2 {
    g8( b e) |
    
    \barNumberCheck 49
    fs,8( a b) |
    e,8( g b) |
    b,8( fs' b) |
    g8( b e) |
    f,8( a d) |
    e,8( b' e) |
    a,,8( e' a) |
    a8( e' a) |
    
    \barNumberCheck 57
    bf,8( d g!) |
    a,8( e' a) |
    d,,8( a' d) |
    bf8( d f) |
    a,8( c f) |
    g,8( bf d) |
    f,8( a d) |
    ef,8( g bf) |
    
    \barNumberCheck 65
    d,8( f bf) |
    c,8( ef g) |
    bf,8( d g) |
    af,8( c ef) |
    g,8( bf ef) |
    f,8( af c) |
    s4.*2 |
    
    \barNumberCheck 73
    s4.*3 |
    e'8( d c |
    b8 a g) |
    c8( b c |
    d8 c d |
    e8 d e) |
    
    \barNumberCheck 81
    \osp #'(0 . -2) f,8( f' f, |
    \hideNoteHead g8.) s |
    s4.*5 |
    c4( b8 |
    
    \barNumberCheck 89
    \hideNoteHead c8) s4 |
    s4.*4 |
    c4( b8 |
    c4.) |
    s4. |
    
    \barNumberCheck 97
    s4.*7 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R4.*3 |
    \addStaccato {
      c'8 g c |
      e c e |
    }
    a16( f g e f d |
    e8-.) d-. e-. |
    \voiceTwo f,8 g4 |
    
    \barNumberCheck 9
    \oneVoice c8( c,) r |
    \voiceTwo c'4. |
    b4. |
    c4. |
    b4. |
    c4. |
    b4. |
    \oneVoice g4.( |
    
    \barNumberCheck 17
    a4. |
    b4. |
    c4 a8) |
    r16 g( fs g a b |
    c16 a gs a b c |
    d16 b a b c d |
    e16 d c d e fs |
    g8-.) g,-. b-. |
    
    \barNumberCheck 25
    c4( c,8 |
    d8.) c'16( b a |
    g8) r16 g16( fs g |
    g'16-.) r r e,( ds e |
    g'16-.) r r c,,( b c |
    g''16-.) r r b,,( a b |
    g''16-.) r r8 <b,, g'>-. |
    \voiceTwo \osp #'(-1 . 0) c8( d4 |
    
    \barNumberCheck 33
    \oneVoice <g, g'>8) r16 g'16( fs g |
    g'16-.) r r e,( ds e |
    g'16-.) r r c,,( b c |
    g''16-.) r r b,,( a b |
    g''16-.) r r8 <b,, g'>-. |
    \voiceTwo c8( d4 |
    \oneVoice <g, g'>4) <b g'>8-. |
    <a g'>4 <a fs'>8-. |
    
    \barNumberCheck 41
    \voiceTwo g( a b |
    c8-.) \osp #'(-2.5 . 0) d4->( |
    \oneVoice <g, g'>4) <b g'>8-. |
    <a g'>4 <a fs'>8-. |
    \voiceTwo g( a b |
    c8-.) \osp #'(-2.5 . 0) d4->( |
    \oneVoice <g, g'>4.) |
  }
  \repeat volta 2 {
    \voiceTwo g'4. |
    
    \barNumberCheck 49
    fs4. |
    e4. |
    b4. |
    g'4. |
    f!4. |
    e4. |
    a,4. |
    a'4. |
    
    \barNumberCheck 57
    bf4. |
    a4. |
    d,4. |
    bf'4. |
    a4. |
    g4. |
    f4. |
    ef4. |
    
    \barNumberCheck 65
    d4. |
    c4. |
    bf4. |
    af4. |
    g4. |
    f4. |
    \oneVoice ef8( ef') df-. |
    <c, c'>4. |
    
    \barNumberCheck 73
    f8( f') ef-. |
    <d, d'>4. |
    <g g'>4 <g' f'!>8-. |
    \voiceTwo g4. |
    g4. |
    g4. |
    g4. |
    g4. |
    
    \barNumberCheck 81
    f4. |
    \oneVoice g8. f'16( e d |
    c8) r16 c( b c |
    \clef treble c'16-.) r r \clef bass a,( gs a |
    \clef treble c'16-.) r r \clef bass f,,( e f |
    \clef treble c''16-.) r r \clef bass e,,( d e |
    \clef treble c''16-.) r r8 \clef bass <e,, c'>8-. |
    \voiceTwo \osp #'(-1.5 . -1.5) f8( g4 |
    
    \barNumberCheck 89
    \oneVoice <c, c'>8-.) r16 c'( b c |
    \clef treble c'16-.) r r \clef bass a,( gs a |
    \clef treble c'16-.) r r \clef bass f,,( e f |
    \clef treble c''16-.) r r \clef bass e,,( d e |
    \clef treble c''16-.) r r8 \clef bass <e,, c'>8-. |
    \voiceTwo f8( g4 |
    c,8)( d e |
    \oneVoice \stemDown f8 g g, |
    
    \barNumberCheck 97
    c8 d e |
    f8 g g, |
    c8 d e |
    f8 g g, |
    c8 d e |
    f8 g-.) g,-. |
    \stemNeutral c4.-> |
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
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 9
    s4. |
    s4.\p |
    s4\> s8\! |
    s4. |
    \grace { s16\> } s4.\! |
    s4. |
    \grace { s16-\tweak Y-offset #1.5 \> } s4.\! |
    s4.\p\cresc |
    
    \barNumberCheck 17
    s4.*3 |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 25
    s4.*2 |
    s16 s\p s4 |
    s16 s\cresc s4 |
    s4.*2 |
    s4 s8-\tweak Y-offset #-2 \f |
    s4. |
    
    \barNumberCheck 33
    s8\> s4\p\cresc |
    s4.*3 |
    s4 s8\f |
    s4.*3 |
    
    \barNumberCheck 41
    s4.*7 |
  }
  \repeat volta 2 {
    s4.\p |
    
    \barNumberCheck 49
    s4\> s8\! |
    s4. |
    s4\> s8\! |
    s4.\p |
    s4\> s8\! |
    s4. |
    s4\> s8\! |
    s4.\cresc |
    
    \barNumberCheck 57
    s4\> s8\! |
    s4. |
    s4\> s8\! |
    s4. |
    s4\f\> s8\! |
    s4. |
    s4\> s8\! |
    s4.-\tweak Y-offset #-1.5 \dim |
    
    \barNumberCheck 65
    s4\> s8\! |
    s4. |
    s4\> s8\! |
    s4.\p |
    \override DynamicLineSpanner.Y-offset = #-5
    s4\> s8\! |
    s4. |
    s8\> s4\! |
    s16 s4\< s16\! |
    
    \barNumberCheck 73
    s8\> s4\! |
    s16 s\p\cresc s4 |
    s4.*6 |
    
    \barNumberCheck 81
    s4.-\tweak Y-offset #1 \f |
    s8. s\> |
    s16 s\p s4 |
    s4.\cresc |
    s4.*2 |
    s4 s8-\tweak Y-offset #-1.5 \f |
    s4. |
    
    \barNumberCheck 89
    s8\> s4\p |
    s4.\cresc |
    s4.*2 |
    s4 s8\f |
    s4.*3 |
    
    \barNumberCheck 97
    s4.*7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 96
    s4.*40 |
    
    \barNumberCheck 41
    s4.*5 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 88 s8 \tempo 4. = 80 s \tempo 4. = 72 s |
    \tempo 4. = 66 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 96
    s4. |
    
    \barNumberCheck 49
    s4.*48 |
    
    \barNumberCheck 97
    s4.*5 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 88 s8 \tempo 4. = 80 s \tempo 4. = 72 s |
          \tempo 4. = 66 s4. |
        }
        {
          \tempo 4. = 84 s8 \tempo 4. = 72 s \tempo 4. = 63 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  \grace { s16 } s4.*7 \break
  s4.*7 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*8 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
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

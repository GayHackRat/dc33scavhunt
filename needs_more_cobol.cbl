IDENTIFICATION DIVISION.
       PROGRAM-ID. STUDIO-RECORDER.
       AUTHOR. BRUCE-DICKINSON.
       DATE-WRITTEN. 08/09/2025.
       
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-370.
       OBJECT-COMPUTER. IBM-370.
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-STUDIO-VARIABLES.
           05  WS-SONG-TITLE           PIC X(30) VALUE 'DONT FEAR THE REAPER'.
           05  WS-BAND-NAME            PIC X(20) VALUE 'BLUE OYSTER CULT'.
           05  WS-PRODUCER-NAME        PIC X(15) VALUE 'BRUCE DICKINSON'.
           05  WS-COWBELL-LEVEL        PIC 9(3) VALUE 5.
           05  WS-DESIRED-LEVEL        PIC 9(3) VALUE 11.
           05  WS-FEVER-STATUS         PIC X(10) VALUE 'HIGH'.
           05  WS-SESSION-COMPLETE     PIC X VALUE 'N'.
           05  WS-TAKE-NUMBER          PIC 9(2) VALUE 1.
           05  WS-RESPONSE             PIC X.
       
       01  WS-INSTRUMENTS.
           05  WS-GUITAR-VOLUME        PIC 9(2) VALUE 7.
           05  WS-BASS-VOLUME          PIC 9(2) VALUE 6.
           05  WS-DRUMS-VOLUME         PIC 9(2) VALUE 8.
           05  WS-COWBELL-VOLUME       PIC 9(2) VALUE 5.
       
       01  WS-DISPLAY-FIELDS.
           05  WS-LEVEL-DISPLAY        PIC Z9.
           05  WS-TAKE-DISPLAY         PIC Z9.
       
       PROCEDURE DIVISION.
       MAIN-PROGRAM.
           PERFORM STUDIO-SETUP
           PERFORM RECORDING-SESSION UNTIL WS-SESSION-COMPLETE = 'Y'
           PERFORM WRAP-UP-SESSION
           STOP RUN.
       
       STUDIO-SETUP.
           DISPLAY '================================='
           DISPLAY 'WELCOME TO THE RECORDING STUDIO!'
           DISPLAY 'BAND: ' WS-BAND-NAME
           DISPLAY 'SONG: ' WS-SONG-TITLE  
           DISPLAY 'PRODUCER: ' WS-PRODUCER-NAME
           DISPLAY '================================='
           DISPLAY ' '
           DISPLAY 'ALRIGHT GUYS, LETS LAY DOWN THIS TRACK!'
           DISPLAY ' '.
       
       RECORDING-SESSION.
           PERFORM SHOW-CURRENT-LEVELS
           PERFORM PRODUCER-FEEDBACK
           PERFORM ADJUST-COWBELL
           PERFORM CHECK-SESSION-STATUS.
       
       SHOW-CURRENT-LEVELS.
           MOVE WS-TAKE-NUMBER TO WS-TAKE-DISPLAY
           DISPLAY 'TAKE #' WS-TAKE-DISPLAY ':'
           DISPLAY '  GUITAR VOLUME: ' WS-GUITAR-VOLUME
           DISPLAY '  BASS VOLUME: ' WS-BASS-VOLUME  
           DISPLAY '  DRUMS VOLUME: ' WS-DRUMS-VOLUME
           MOVE WS-COWBELL-VOLUME TO WS-LEVEL-DISPLAY
           DISPLAY '  COWBELL VOLUME: ' WS-LEVEL-DISPLAY
           DISPLAY ' '.
       
       PRODUCER-FEEDBACK.
           IF WS-COWBELL-VOLUME < WS-DESIRED-LEVEL
               DISPLAY 'PRODUCER: "I GOT A FEVER..."'
               DISPLAY 'PRODUCER: "AND THE ONLY PRESCRIPTION..."'
               DISPLAY 'PRODUCER: "IS MORE COWBELL!"'
               DISPLAY ' '
               DISPLAY 'PRODUCER: "REALLY EXPLORE THE STUDIO SPACE!"'
           ELSE
               DISPLAY 'PRODUCER: "PERFECT! THATS THE SOUND WE NEED!"'
               MOVE 'Y' TO WS-SESSION-COMPLETE
           END-IF
           DISPLAY ' '.
       
       ADJUST-COWBELL.
           IF WS-COWBELL-VOLUME < WS-DESIRED-LEVEL
               ADD 2 TO WS-COWBELL-VOLUME
               DISPLAY 'COWBELL PLAYER: *PLAYS MORE INTENSELY*'
               IF WS-COWBELL-VOLUME > 10
                   MOVE 10 TO WS-COWBELL-VOLUME
                   DISPLAY 'COWBELL PLAYER: "I PUT MY PANTS ON JUST'
                   DISPLAY '                 LIKE THE REST OF YOU!"'
               END-IF
           END-IF
           DISPLAY ' '.
       
       CHECK-SESSION-STATUS.
           ADD 1 TO WS-TAKE-NUMBER
           IF WS-TAKE-NUMBER > 15
               DISPLAY 'BAND: "MAYBE WE SHOULD TRY A DIFFERENT SONG?"'
               MOVE 'Y' TO WS-SESSION-COMPLETE
           END-IF.
       
       WRAP-UP-SESSION.
           DISPLAY '================================='
           DISPLAY 'SESSION COMPLETE!'
           DISPLAY ' '
           IF WS-COWBELL-VOLUME >= WS-DESIRED-LEVEL
               DISPLAY 'PRODUCER: "BABIES, BEFORE WE ARE DONE HERE,'
               DISPLAY '           WERE GONNA GET A GOOD SOUND ON"'
               DISPLAY '           "EVERYTHING! THANK YOU!"'
               DISPLAY ' '
               DISPLAY 'RESULT: CLASSIC ROCK GOLD ACHIEVED!'
           ELSE
               DISPLAY 'RESULT: NEEDS MORE WORK IN POST-PRODUCTION'
           END-IF
           DISPLAY '================================='.
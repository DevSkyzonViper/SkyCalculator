import QtQuick;
import QtQuick.Controls;

Window
{
    //Eigenschaften des Hauptfenster
    id: main_calc
    width: 320
    height: 397
    visible: true
    title: qsTr("Calculator")

    //Variablendeklaration
    property string sAnzeige: "0"; //Anzeige auf dem Display
    property string sAnzeigeBuffer: ""; //Buffer des Display der ein Schritt zurück anzeigt
    property double dSumme: 0; //Ergebnis der Rechnung
    property double dNumber: 0; //Eingegebene Nummer zur weiter Rechnung
    property bool bOperator: false; //Anzeige ob ein Operator gerade erst benutzt wurde
    property int iOperator: 0; //Eingegebener Operator zur weiter Rechnung
    property bool bKomma: false; //Anzeige ob ein Operator gerade erst benutzt wurde
    property int iKommaAnzahl: 1; //Eingegebener Operator zur weiter Rechnung

        //Allgemeine Eigenschaften von Buttons
        property int iButtonHeight: 72; //Höhe der Knöpfe
        property int iButtonWidth: 72; //Breite der Knöpfe
        property bool bButtonBold: false //Boldness der Knöpfe
        property int iButtonTextSize: 28 //Textgröße der Knöpfe
        property string sButtonTextColor: "white" //Textfarbe der Knöpfe


    //Debug Ausgabe der globalen Variablen
    function outputLog(type)
    {
        console.log("----" + type + "----");
        console.log("sAnzeige:\t" + sAnzeige);
        console.log("sAnzeigeBuffer:\t" + sAnzeigeBuffer);
        console.log("dSumme:\t" + dSumme);
        console.log("dNumber:\t" + dNumber);
        console.log("bOperator:\t" + bOperator);
        console.log("iOperator:\t" + iOperator);
        console.log("bKomma:\t" + bKomma);
        console.log("iKommaAnzahl:\t" + iKommaAnzahl);
        console.log("");
    }

    //Ausgabe der berechneten Summe
    function calculateSum()
    {
        switch(iOperator)
        {
            case 0:
                dSumme = dSumme + dNumber;
                break;
            case 1:
                dSumme = dSumme - dNumber;
                break;
            case 2:
                dSumme = dSumme * dNumber;
                break;
            case 3:
                if(dNumber !== 0)
                {
                    dSumme = dSumme / dNumber;
                }
                break;
        }
    }
    function numberButton(zahl)
    {
        if(bKomma == true)
        {
            dNumber = dNumber + (zahl / (10 ** iKommaAnzahl));
            iKommaAnzahl = iKommaAnzahl + 1;
            sAnzeige = sAnzeige + String (zahl);
        }
        else if(dSumme == 0 && dNumber == 0)
        {
            dNumber = dNumber + zahl;
            sAnzeige = dNumber;
        }
        else
        {
            dNumber = dNumber * 10;
            dNumber = dNumber + zahl;
            sAnzeige = sAnzeigeBuffer + dNumber;
        }
        answerBox.text = sAnzeige;
        bOperator = false
    }


    //Hauptfenster des Taschenrechners
    Rectangle
    {
        //Eigenschaften der Steuerung des Taschenrechner
        anchors.fill: parent
        color: "#202020"

        //Steuerung im Hauptfenster
        Rectangle
        {
            //Eigenschaften des angezeigten Fenster
            anchors.fill: parent
            color: "#202020"

            //Die Tasten des Taschenrechner
            Column
            {
                //Eigenschaften des Tastenfelds
                x: 8.5
                y: 8.5
                height: parent.height - (y * 2)
                width: parent.width - (x * 2)
                spacing: 5 //Abstände der Knöpfe


                //Die Tasten "AC, sqrt, squared, cut" nebeneinander
                Row
                {
                    //Eigenschaften der Reihe
                    spacing: 5 //Abstände der Knöpfe

                    Button
                    {
                        //Eigenschaften des Buttons
                        id: ac

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "AC"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: ac.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            //Setzt alle Werte zurück
                            sAnzeige = "0"; //Anzeige auf dem Display
                            sAnzeigeBuffer = ""
                            dSumme = 0; //Ergebnis der Rechnung
                            dNumber = 0; //Eingegebene Nummer zur weiter Rechnung
                            answerBox.text = "0";
                            bOperator = false; //Anzeige ob ein Operator gerade erst benutzt wurde
                            iOperator = 0; //Eingegebener Operator zur weiter Rechnung
                            bKomma = false; //Anzeige ob ein Operator gerade erst benutzt wurde
                            iKommaAnzahl = 1; //Eingegebener Operator zur weiter Rechnung
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: sqrt

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "\u221A"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: sqrt.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Sqrt");

                            if(bOperator == false)
                            {
                                if(dNumber == 0)
                                {
                                    dSumme = Math.sqrt(dSumme);
                                    sAnzeige = dSumme;
                                }
                                else
                                {
                                    dNumber = Math.sqrt(dNumber);
                                    sAnzeige = sAnzeigeBuffer + dNumber;
                                }
                            }
                            answerBox.text = sAnzeige;
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: squared

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "x\u00B2"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: squared.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Squared");

                            if(bOperator == false)
                            {
                                if(dNumber == 0)
                                {
                                    dSumme = dSumme * dSumme;
                                    sAnzeige = dSumme;
                                }
                                else
                                {
                                    dNumber = dNumber * dNumber;
                                    sAnzeige = sAnzeigeBuffer + dNumber;
                                }
                            }
                            answerBox.text = sAnzeige;
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: cut

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "\u00F7"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize * 1.3
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: cut.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Cut");

                            if(bOperator == false)
                            {
                                calculateSum();
                                bKomma = false;
                                iKommaAnzahl = 1;
                            }
                            dNumber = 0;
                            bOperator = true;
                            iOperator = 3;
                            sAnzeige = dSumme + " / ";
                            sAnzeigeBuffer = sAnzeige;
                            answerBox.text = sAnzeige;
                        }
                    }
                }

                //Die Tasten "7, 8, 9, times" nebeneinander
                Row
                {
                    //Eigenschaften der Reihe
                    spacing: 5 //Abstände der Knöpfe

                    Button
                    {
                        //Eigenschaften des Buttons
                        id: seven

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "7"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: seven.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Seven");
                            numberButton(7);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: eight

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "8"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: eight.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Eight");
                            numberButton(8);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: nine

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "9"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: nine.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Nine");
                            numberButton(9);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: times

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "x"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: times.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Times");

                            if(bOperator == false)
                            {
                                calculateSum();
                                bKomma = false;
                                iKommaAnzahl = 1;
                            }
                            dNumber = 0;
                            bOperator = true;
                            iOperator = 2;
                            sAnzeige = dSumme + " * ";
                            sAnzeigeBuffer = sAnzeige;
                            answerBox.text = sAnzeige;
                        }
                    }
                }

                //Die Tasten "4, 5, 6, minus" nebeneinander
                Row
                {
                    //Eigenschaften der Reihe
                    spacing: 5 //Abstände der Knöpfe

                    Button
                    {
                        //Eigenschaften des Buttons
                        id: four

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "4"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: four.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Four");
                            numberButton(4);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: five

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "5"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: five.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Five");
                            numberButton(5);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: six

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "6"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: six.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Six");
                            numberButton(6);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: minus

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "-"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: minus.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Minus");

                            if(bOperator == false)
                            {
                                calculateSum();
                                bKomma = false;
                                iKommaAnzahl = 1;
                            }
                            dNumber = 0;
                            bOperator = true;
                            iOperator = 1;
                            sAnzeige = dSumme + " - ";
                            sAnzeigeBuffer = sAnzeige;
                            answerBox.text = sAnzeige;
                        }
                    }
                }


                //Die Tasten "4, 5, 6, minus" nebeneinander
                Row
                {
                    //Eigenschaften der Reihe
                    spacing: 5 //Abstände der Knöpfe

                    Button
                    {
                        //Eigenschaften des Buttons
                        id: one

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "1"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: one.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("One");
                            numberButton(1);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: two

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "2"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: two.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Two");
                            numberButton(2);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: three

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "3"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: three.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Three");
                            numberButton(3);
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: plus

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "+"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: plus.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Plus");

                            if(bOperator == false)
                            {
                                calculateSum();
                                bKomma = false;
                                iKommaAnzahl = 1;
                            }
                            dNumber = 0;
                            bOperator = true;
                            iOperator = 0;
                            sAnzeige = dSumme + " + ";
                            sAnzeigeBuffer = sAnzeige;
                            answerBox.text = sAnzeige;
                        }
                    }
                }

                //Die Tasten ",, 0, procent, equal" nebeneinander
                Row
                {
                    //Eigenschaften der Reihe
                    spacing: 5 //Abstände der Knöpfe

                    Button
                    {
                        //Eigenschaften des Buttons
                        id: comma

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "."
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: one.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Comma");

                            if(bKomma == false && dSumme % 1 == 0)
                            {
                                bKomma = true;
                                iKommaAnzahl = 1;
                                sAnzeige = sAnzeige + ".";
                            }
                            answerBox.text = sAnzeige;
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: zero

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "0"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: zero.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Zero");

                            if(bKomma == true)
                            {
                                iKommaAnzahl = iKommaAnzahl + 1;
                                sAnzeige = sAnzeige + "0";
                            }
                            else if(dSumme !== 0 || dNumber !== 0)
                            {
                                dNumber = dNumber * 10;
                                sAnzeige = sAnzeige + "0";
                            }
                            answerBox.text = sAnzeige;
                            bOperator = false
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: procent

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "%"
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: three.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Procent");

                            if(bOperator == false)
                            {
                                if(dNumber == 0)
                                {
                                    sAnzeige = dSumme + "%";
                                    dSumme = dSumme / 100;
                                }
                                else
                                {
                                    sAnzeige = sAnzeige + "%"
                                    dNumber = dNumber / 100;
                                }
                            }
                            answerBox.text = sAnzeige;
                        }
                    }
                    Button
                    {
                        //Eigenschaften des Buttons
                        id: equals

                        //Allgemeine Eigenschaften von Buttons
                        height: iButtonHeight
                        width: iButtonWidth

                        Text
                        {
                            anchors.centerIn: parent
                            text: "="
                            color: sButtonTextColor
                            font.pixelSize: iButtonTextSize
                            font.bold: bButtonBold

                        }
                        background: Rectangle
                        {
                            color: equals.down ? "#252525" : "#1A1A1A"
                            radius: 45

                        }
                        onClicked:
                        {
                            outputLog("Equals");

                            if(bOperator == false)
                            {
                                calculateSum();
                                bKomma = false;
                                iKommaAnzahl = 1;
                            }
                            dNumber = 0;
                            bOperator = false;
                            iOperator = 4;
                            sAnzeige = dSumme;
                            sAnzeigeBuffer = sAnzeige;
                            answerBox.text = sAnzeige;
                        }
                    }
                }
            }
        }
    }

    //Nebenfenster des Taschenrechners
    Window
    {
        //Eigenschaften des Nebenfensters
        id: answer
        width: 300
        height: 60
        visible: true
        title: qsTr("Answer")


        //Hauptfenster des Taschenrechners
        Rectangle
        {
            anchors.fill: parent
            color: "#cf9553"

            //Hauptfenster des Taschenrechners
            Rectangle
            {
                //Eigenschaften des Nebenfenster
                x: 8
                y: 8
                height: parent.height - (y * 2)
                width: parent.width - (x * 2)
                color: parent.color

                FontLoader { id: webFont; source: "https://st.1001fonts.net/download/font/digital-7.regular.ttf" }

                Text
                {
                    id: answerBox
                    text: "0"
                    font.pixelSize: 35
                    font.family: webFont.font.family

                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                }
            }
        }
    }
}

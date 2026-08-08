import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Modules.DesktopWidgets
import qs.Widgets

DraggableDesktopWidget {
  id: root
  showBackground: false
  roundedCorners: false
  
  property var pluginApi: null
  readonly property var now: Time.now

  // DateTime Colour
  readonly property bool colourChoice: widgetData?.colourChoice ?? true

    readonly property color dayColour: colourChoice
      ? Color.resolveColorKey(widgetData?.dayColourChoice ?? "secondary")
      : (widgetData?.dayColourPicker ?? "black")

    readonly property color dateColour: colourChoice
      ? Color.resolveColorKey(widgetData?.dateColourChoice ?? "secondary")
      : (widgetData?.dateColourPicker ?? "black")

    readonly property color timeColour: colourChoice
      ? Color.resolveColorKey(widgetData?.timeColourChoice ?? "secondary")
      : (widgetData?.timeColourPicker ?? "black")

  // Font
  readonly property string customDayFont: widgetData?.customDayFont ?? root.customFont ?? Style.fontFamily
  readonly property string customDateFont: widgetData?.customDateFont ?? root.customFont ?? Style.fontFamily
  readonly property string customTimeFont: widgetData?.customTimeFont ?? root.customFont ?? Style.fontFamily
        ?? root.customFont
  readonly property real dayFontSize: widgetData?.dayFontSize ?? 1.0
  readonly property real dateFontSize: widgetData?.dateFontSize ?? 1.0
  readonly property real timeFontSize: widgetData?.timeFontSize ?? 1.0

  readonly property real textOpacity: widgetData?.textOpacity ?? 1.0
  readonly property bool use24Hour: widgetData?.use24Hour
                                  ?? pluginApi?.manifest?.metadata?.defaultSettings?.use24Hour
                                  ?? true
  readonly property string timeText: "- " + timeNowFormat(use24Hour ? "HH:mm" : "h:mm AP") + " -"
  readonly property real extraHorizontalPadding: widgetData?.extraHorizontalPadding ?? 0
  readonly property real contentPadding: Math.round(Style.marginL * widgetScale)
  readonly property real contentHorizontalPadding: contentPadding + Math.round(extraHorizontalPadding * widgetScale)
  readonly property real contentSpacing: Math.round(Style.marginS * widgetScale)

  // Measure rendered text instead of estimating from character counts. This keeps
  // independently scaled lines from being clipped by their containing widget.
  implicitWidth: Math.ceil(Math.max(dayMetrics.width, dateMetrics.width, timeMetrics.width)
                            + (contentHorizontalPadding * 2))

  implicitHeight: Math.ceil(dayMetrics.height + dateMetrics.height + timeMetrics.height
                            + (contentSpacing * 2) + (contentPadding * 2))

  TextMetrics {
    id: dayMetrics
    text: timeNowFormat("dddd").toUpperCase()
    font.family: root.customDayFont
    font.pointSize: (Style.fontSizeXXL * root.dayFontSize) * root.widgetScale
  }

  TextMetrics {
    id: dateMetrics
    text: timeNowFormat("dd MMM yyyy").toUpperCase()
    font.family: root.customDateFont
    font.pointSize: (Style.fontSizeM * root.dateFontSize) * root.widgetScale
  }

  TextMetrics {
    id: timeMetrics
    text: root.timeText
    font.family: root.customTimeFont
    font.pointSize: (Style.fontSizeM * root.timeFontSize) * root.widgetScale
  }

  ColumnLayout {
    anchors.fill: parent
    anchors.leftMargin: contentHorizontalPadding
    anchors.rightMargin: contentHorizontalPadding
    anchors.topMargin: contentPadding
    anchors.bottomMargin: contentPadding
    spacing: contentSpacing

    NText {
        opacity: textOpacity
        text: timeNowFormat("dddd").toUpperCase()
        font.pointSize: (Style.fontSizeXXL * dayFontSize) * widgetScale
        minimumPointSize: Style.fontSizeM * widgetScale
        color: dayColour
        wrapMode: Text.NoWrap
        Layout.alignment: Qt.AlignHCenter
        family: root.customDayFont ?? root.customFont
      }

      NText {
        opacity: textOpacity
        text: timeNowFormat("dd MMM yyyy").toUpperCase()
        font.pointSize: (Style.fontSizeM * dateFontSize) * widgetScale
        minimumPointSize: Style.fontSizeM * widgetScale
        color: dateColour
        wrapMode: Text.NoWrap
        Layout.alignment: Qt.AlignHCenter
        family: root.customDateFont ?? root.customFont
      }

      NText {
        opacity: textOpacity
        text: root.timeText
        font.pointSize: (Style.fontSizeM * timeFontSize) * widgetScale
        minimumPointSize: Style.fontSizeM * widgetScale
        color: timeColour
        wrapMode: Text.NoWrap
        Layout.alignment: Qt.AlignHCenter
        family: root.customTimeFont ?? root.customFont
      }
  }

  function timeNowFormat(format) {
    var currentTimeString = "";
    var timeStrings = I18n.locale.toString(root.now, format).split(" ");

    timeStrings.forEach((element, index) => {
      if (index === timeStrings.length - 1) {
        currentTimeString += element;
      }
      else {
        currentTimeString += element + " ";
      }
    
    });
    return currentTimeString;
  }
}

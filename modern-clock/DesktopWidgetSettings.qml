import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Services.System
import qs.Widgets

ColumnLayout {
    id: root

    property var pluginApi: null
    property var widgetSettings: null
    property bool valueShowBackground: false

    property var defaults: pluginApi?.manifest?.metadata?.defaultSettings || ({})
    property string pluginName: "Modern Clock"

    property bool valueColourChoice: widgetSettings?.data?.colourChoice ?? defaults.colourChoice
    property bool valueUse24Hour: widgetSettings?.data?.use24Hour ?? defaults.use24Hour ?? true
    property real valueTextOpacity: widgetSettings?.data?.textOpacity ?? defaults.textOpacity
    property real valueExtraHorizontalPadding: widgetSettings?.data?.extraHorizontalPadding ?? defaults.extraHorizontalPadding ?? 0

    // Day
    property string valueCustomDayFont: widgetSettings?.data?.customDayFont ?? defaults.customDayFont
    property string valueDayColourChoice: widgetSettings?.data?.dayColourChoice ?? defaults.dayColourChoice
    property string valueDayColourPicker: widgetSettings?.data?.dayColourPicker ?? defaults.dayColourPicker
    property real valueDayFontSize: widgetSettings?.data?.dayFontSize ?? 1.0

    // Date
    property string valueCustomDateFont: widgetSettings?.data?.customDateFont ?? defaults.customDateFont
    property string valueDateColourChoice: widgetSettings?.data?.dateColourChoice ?? defaults.dateColourChoice
    property string valueDateColourPicker: widgetSettings?.data?.dateColourPicker ?? defaults.dateColourPicker
    property real valueDateFontSize: widgetSettings?.data?.dateFontSize ?? 1.0

    // Time
    property string valueCustomTimeFont: widgetSettings?.data?.customTimeFont ?? defaults.customTimeFont
    property string valueTimeColourChoice: widgetSettings?.data?.timeColourChoice ?? defaults.timeColourChoice
    property string valueTimeColourPicker: widgetSettings?.data?.timeColourPicker ?? defaults.timeColourPicker
    property real valueTimeFontSize: widgetSettings?.data?.timeFontSize ?? 1.0

    function saveSettings() {
        if (!widgetSettings || !widgetSettings.data) {
            Logger.e(pluginName, "Cannot save settings: widgetSettings is null");
            return;
        }
        
        widgetSettings.data.dayColourPicker = root.valueDayColourPicker.toUpperCase();
        widgetSettings.data.dateColourPicker = root.valueDateColourPicker.toUpperCase();
        widgetSettings.data.timeColourPicker = root.valueTimeColourPicker.toUpperCase();
        widgetSettings.data.dayColourChoice = root.valueDayColourChoice;
        widgetSettings.data.dateColourChoice = root.valueDateColourChoice;
        widgetSettings.data.timeColourChoice = root.valueTimeColourChoice;
        widgetSettings.data.colourChoice = root.valueColourChoice;
        widgetSettings.data.use24Hour = root.valueUse24Hour;
        widgetSettings.data.customDayFont = root.valueCustomDayFont;
        widgetSettings.data.customDateFont = root.valueCustomDateFont;
        widgetSettings.data.customTimeFont = root.valueCustomTimeFont;
        widgetSettings.data.dayFontSize = root.valueDayFontSize;
        widgetSettings.data.dateFontSize = root.valueDateFontSize;
        widgetSettings.data.timeFontSize = root.valueTimeFontSize;
        widgetSettings.data.textOpacity = root.valueTextOpacity;
        widgetSettings.data.extraHorizontalPadding = root.valueExtraHorizontalPadding;

        widgetSettings.save();

        Logger.i(pluginName, "WidgetSettings saved successfully");
    }

    spacing: Style.marginM
    width: 700

    Component.onCompleted: {
        Logger.i(pluginName, "Settings UI loaded");
    }

    ColumnLayout {
        Layout.fillWidth: true
        spacing: Style.marginM

        // General Settings
        NHeader {
            label: "Widget Settings"
            visible: true
        }
        NToggle {
            checked: valueColourChoice
            defaultValue: valueColourChoice
            description: "Toggle between Colour Picker or Colour Choice."
            label: "Colour Selection Method"

            onToggled: checked => {
                valueColourChoice = checked;
                saveSettings();
            }
        }
        NToggle {
            checked: valueUse24Hour
            defaultValue: defaults.use24Hour ?? true
            description: "Show 18:00 instead of 6:00 PM."
            label: "24-hour clock"

            onToggled: checked => {
                valueUse24Hour = checked;
                saveSettings();
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS

            NLabel {
                label: "Font Opacity"
            }
            NValueSlider {
                from: 0
                to: 1
                value: valueTextOpacity

                onMoved: function (value) {
                    valueTextOpacity = value;
                    saveSettings();
                }
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS

            NLabel {
                label: "Extra Horizontal Padding"
                description: "Adds space to both sides of the clock."
            }
            NValueSlider {
                from: 0
                to: 200
                value: valueExtraHorizontalPadding
                stepSize: 1

                onMoved: function (value) {
                    valueExtraHorizontalPadding = value;
                    saveSettings();
                }
            }
        }

        // End General Settings

        NDivider {
            Layout.fillWidth: true
            visible: true
        }

        // Day Settings
        NHeader {
            label: "Day Settings"
            visible: true
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS
            visible: !valueColourChoice

            NLabel {
                description: "Sets day colour."
                label: "Day Colour"
            }
            NColorPicker {
                Layout.preferredHeight: Style.baseWidgetSize
                Layout.preferredWidth: Style.sliderWidth
                selectedColor: valueDayColourPicker

                onColorSelected: function (color) {
                    valueDayColourPicker = color;
                    saveSettings();
                }
            }
        }
        NColorChoice {
            currentKey: valueDayColourChoice
            defaultValue: widgetSettings?.data?.dayColourChoice
            description: "Sets day colour."
            label: "Day Colour"
            visible: valueColourChoice

            onSelected: function (color) {
                valueDayColourChoice = color;
                saveSettings();
            }
        }
        NSearchableComboBox {
            Layout.fillWidth: true
            currentKey: valueCustomDayFont
            description: "Select a custom font for the clock display."
            label: "Custom font"
            minimumWidth: 300
            model: FontService.availableFonts
            placeholder: "Select custom font..."
            popupHeight: 420
            searchPlaceholder: "Search fonts..."
            visible: true

            onSelected: function (key) {
                valueCustomDayFont = key;
                saveSettings();
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS

            NLabel {
                label: "Font scale: " + valueDayFontSize.toFixed(1)
            }
            NValueSlider {
                from: 0.1
                to: 10
                value: valueDayFontSize
                stepSize: 0.1

                onMoved: function (value) {
                    valueDayFontSize = value;
                    saveSettings();
                }
            }
        }

        // End Day Settings

        NDivider {
            Layout.fillWidth: true
            visible: true
        }

        // Date Settings
        NHeader {
            label: "Date Settings"
            visible: true
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS
            visible: !valueColourChoice

            NLabel {
                description: "Sets date colour."
                label: "Date Colour"
            }
            NColorPicker {
                Layout.preferredHeight: Style.baseWidgetSize
                Layout.preferredWidth: Style.sliderWidth
                selectedColor: valueDateColourPicker

                onColorSelected: function (color) {
                    valueDateColourPicker = color;
                    saveSettings();
                }
            }
        }
        NColorChoice {
            currentKey: valueDateColourChoice
            defaultValue: widgetSettings?.data?.dateColourChoice
            description: "Sets date colour."
            label: "Date Colour"
            visible: valueColourChoice

            onSelected: function (color) {
                valueDateColourChoice = color;
                saveSettings();
            }
        }
        NSearchableComboBox {
            Layout.fillWidth: true
            currentKey: valueCustomDateFont
            description: "Select a custom font for the clock display."
            label: "Custom font"
            minimumWidth: 300
            model: FontService.availableFonts
            placeholder: "Select custom font..."
            popupHeight: 420
            searchPlaceholder: "Search fonts..."
            visible: true

            onSelected: function (key) {
                valueCustomDateFont = key;
                saveSettings();
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS

            NLabel {
                label: "Font scale: " + valueDateFontSize.toFixed(1)
            }
            NValueSlider {
                from: 0.1
                to: 10
                value: valueDateFontSize
                stepSize: 0.1

                onMoved: function (value) {
                    valueDateFontSize = value;
                    saveSettings();
                }
            }
        }

        // End Date Settings

        NDivider {
            Layout.fillWidth: true
            visible: true
        }

        // Time Settings
        NHeader {
            label: "Time Settings"
            visible: true
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS
            visible: !valueColourChoice

            NLabel {
                description: "Sets time colour."
                label: "Time Colour"
            }
            NColorPicker {
                Layout.preferredHeight: Style.baseWidgetSize
                Layout.preferredWidth: Style.sliderWidth
                selectedColor: valueTimeColourPicker

                onColorSelected: function (color) {
                    valueTimeColourPicker = color;
                    saveSettings();
                }
            }
        }
        NColorChoice {
            currentKey: valueTimeColourChoice
            defaultValue: widgetSettings?.data?.timeColourChoice
            description: "Sets time colour."
            label: "Time Colour"
            visible: valueColourChoice

            onSelected: function (color) {
                valueTimeColourChoice = color;
                saveSettings();
            }
        }
        NSearchableComboBox {
            Layout.fillWidth: true
            currentKey: valueCustomTimeFont
            description: "Select a custom font for the clock display."
            label: "Custom font"
            minimumWidth: 300
            model: FontService.availableFonts
            placeholder: "Select custom font..."
            popupHeight: 420
            searchPlaceholder: "Search fonts..."
            visible: true

            onSelected: function (key) {
                valueCustomTimeFont = key;
                saveSettings();
            }
        }
        RowLayout {
            Layout.fillWidth: true
            spacing: Style.marginS

            NLabel {
                label: "Font scale: " + valueTimeFontSize.toFixed(1)
            }
            NValueSlider {
                from: 0.1
                to: 10
                value: valueTimeFontSize
                stepSize: 0.1

                onMoved: function (value) {
                    valueTimeFontSize = value;
                    saveSettings();
                }
            }
        }

        // End Time Settings
    }
}

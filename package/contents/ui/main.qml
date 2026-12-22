// SPDX-FileCopyrightText: 2026 ARVV-source
// SPDX-License-Identifier: GPL-3.0-or-later
// Note that saves itself shortly after you stop typing.
import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PC
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root

    Plasmoid.backgroundHints: PlasmaCore.Types.StandardBackground
    preferredRepresentation: fullRepresentation

    fullRepresentation: PC.ScrollView {
        id: view
        Layout.minimumWidth: Kirigami.Units.gridUnit * 8
        Layout.minimumHeight: Kirigami.Units.gridUnit * 5
        Layout.preferredWidth: Kirigami.Units.gridUnit * 16
        Layout.preferredHeight: Kirigami.Units.gridUnit * 14
        PC.ScrollBar.horizontal.policy: PC.ScrollBar.AlwaysOff

        function save() {
            saveTimer.stop();
            if (Plasmoid.configuration.noteText === note.text) return;
            Plasmoid.configuration.noteText = note.text;
            Plasmoid.configuration.writeConfig(); // to disk now, in case the power goes out
        }
        Timer { id: saveTimer; interval: 800; onTriggered: view.save() }

        QQC.TextArea {
            id: note
            background: null
            padding: 0
            wrapMode: TextEdit.Wrap
            textFormat: TextEdit.PlainText
            color: Kirigami.Theme.textColor
            selectionColor: Kirigami.Theme.highlightColor
            selectedTextColor: Kirigami.Theme.highlightedTextColor
            placeholderText: i18n("Write here...")
            placeholderTextColor: Qt.alpha(Kirigami.Theme.textColor, 0.4)
            font: Kirigami.Theme.defaultFont
            Accessible.name: i18n("Notes")
            Component.onCompleted: text = Plasmoid.configuration.noteText
            onTextChanged: saveTimer.restart()
            onActiveFocusChanged: if (!activeFocus) view.save()
            Keys.onEscapePressed: focus = false
        }
    }
}

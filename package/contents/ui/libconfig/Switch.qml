// Version 1

import QtQuick
import QtQuick.Controls as QQC2

QQC2.Switch {
	id: configSwitch

	property string configKey: ''
	property bool inverted: false
	checked: inverted ? !plasmoid.configuration[configKey] : plasmoid.configuration[configKey]
	onToggled: plasmoid.configuration[configKey] = inverted ? !checked : checked
}

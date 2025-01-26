import { Platform } from "react-native";

export function showAlert(title, message) {
    if (Platform.OS === 'web') {
        window.alert(`${title}\n\n${message}`);
    } else {
        Alert.alert(title, message, [{ text: "OK" }]);
    }
}
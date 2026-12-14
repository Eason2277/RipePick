import { StyleSheet, Text, View } from 'react-native';



export function SeasonalDiscovery() {
    return (
        <View style={styles.section}>
            <Text style={styles.sectionLabel}>
                DISCOVER
            </Text>

            <Text style={styles.title} accessibilityRole="header">
                现在正当季
            </Text>

        </View>






    )
}



const styles = StyleSheet.create({
    section: {
        marginTop: 32,
    },
    sectionLabel: {
        color: '#722E3D',
        fontSize: 9,
        fontWeight: '800',
        letterSpacing: 1.25,

    },
    title: {
        marginTop: 8,
        color: '#382125',
        fontSize: 22,
        fontWeight: '800',
    }
})
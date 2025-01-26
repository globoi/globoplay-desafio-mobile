// MovieCard.js
import React from 'react';
import { TouchableOpacity, View, Image } from 'react-native';

export default function MovieCard({ item, onPress, styles, styleCard, checkPlaceholder }) {
    return (
        <TouchableOpacity style={styleCard} onPress={() => onPress(item.id)}>
            <View style={styles.movieCard}>
                {checkPlaceholder ? (
                    item.placeholder ? null : (
                        <Image
                            source={{ uri: `https://image.tmdb.org/t/p/w500${item.poster_path}` }}
                            style={styles.image}
                        />
                    )) :
                    (<Image
                        source={{ uri: `https://image.tmdb.org/t/p/w500${item.poster_path}` }}
                        style={styles.image}
                    />)
                }
            </View>
        </TouchableOpacity>
    );
}

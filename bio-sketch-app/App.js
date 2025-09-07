import React from 'react';
import { View, Text, Image, StyleSheet } from 'react-native';

export default function UserProfile() {
  return (
    <View style={styles.container}>
      {/* Displaying a brief introduction about the user and the course */}
      <Text style={styles.titleText}>
        WELCOME TO THE UNIVERSITY OF THE CUMBERLANDS{'\n'}
        Course ID: MSCS 533
      </Text>
      <View style={styles.bioContainer}>
        <Text style={styles.bioText}>
          Hello, I'm Pushya Mithra Kotakonda, a student at the University of the Cumberlands. I'm currently pursuing a degree in Software Engineering and Multiplatform App Development. Feel free to reach out to me via email: pkotakonda34297@ucumberlands.edu.
        </Text>
        <Image source={require('/assets/myprofile.jpeg')} style={styles.profileImage} />
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#e60026', // Red background for the main view
    alignItems: 'center',
    justifyContent: 'center',
    padding: 20,
  },
  titleText: {
    fontSize: 18,
    color: '#ffffff', // White color for the title text
    textAlign: 'center',
    marginBottom: 20,
  },
  bioContainer: {
    backgroundColor: '#ffffff', // White background for the bio section
    padding: 15,
    borderRadius: 10,
    alignItems: 'center', // Center the content inside the bio section
  },
  bioText: {
    fontSize: 16,
    color: '#000000', // Black color for the bio text
    textAlign: 'center',
    marginBottom: 10,
  },
  profileImage: {
    width: 150,
    height: 150,
    borderRadius: 75, // Circular image with rounded corners
    marginTop: 10,
  },
});

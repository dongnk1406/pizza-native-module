import { FC, useState } from "react"
import { Alert, Platform, Image, StyleSheet, FlatList } from "react-native"
import { NitroLibraryHybridObject, CameraNitroView } from "react-native-nitro-library"
import { TurboLibrary } from "react-native-turbo-library"

import { Button } from "@/components/Button"
import { Screen } from "@/components/Screen"
import { DemoTabScreenProps } from "@/navigators/navigationTypes"

const isAndroid = Platform.OS === "android"

export const DemoShowroomScreen: FC<DemoTabScreenProps<"DemoShowroom">> = (_props) => {
  const [images, setImages] = useState<string[] | null>()

  return (
    <Screen
      preset="scroll"
      safeAreaEdges={["top"]}
      contentContainerStyle={styles.container}
      {...(isAndroid ? { KeyboardAvoidingViewProps: { behavior: undefined } } : {})}
    >
      <Button
        text="[Turbo module] Multiply"
        onPress={() => {
          console.log(TurboLibrary.multiply(10, 20))
        }}
      />
      <Button
        text="[Turbo module] Get Permission Status"
        onPress={() => {
          console.log(TurboLibrary.getPermissionStatus())
        }}
      />
      <Button
        text="[Turbo module] Request Permission"
        onPress={() => {
          const status = TurboLibrary.getPermissionStatus()
          if (status === "Authorized") {
            Alert.alert("Permission already granted")
          } else {
            TurboLibrary.requestPermission().then((newStatus) => {
              Alert.alert(`Permission status: ${newStatus}`)
            })
          }
        }}
      />
      <Button
        text="[Turbo module] Pick Image"
        onPress={() => {
          TurboLibrary.pickImage(
            (uri) => {
              console.log("Pick Image", uri)
            },
            () => {
              console.log("Pick Image cancelled")
            },
          )
        }}
      />
      <Button
        text="[Nitro module] Multiply"
        onPress={() => {
          console.log(NitroLibraryHybridObject.multiply(10, 20))
        }}
      />
      <Button
        text="[Nitro module] Get Permission Status"
        onPress={() => {
          console.log(NitroLibraryHybridObject.getPermissionStatus())
        }}
      />
      <Button
        text="[Nitro module] Request Permission"
        onPress={() => {
          const status = NitroLibraryHybridObject.getPermissionStatus()
          if (status === "Authorized") {
            Alert.alert("Permission already granted")
          } else {
            NitroLibraryHybridObject.requestPermission().then((newStatus) => {
              Alert.alert(`Permission status: ${newStatus}`)
            })
          }
        }}
      />
      <Button
        text="[Nitro module] Pick Image"
        onPress={() => {
          NitroLibraryHybridObject.pickImage({ limit: 6 })
            .then((uri) => {
              if (uri) {
                setImages(uri)
              } else {
                console.log("Pick Image cancelled")
              }
            })
            .catch((e) => {
              console.log("Pick Image error", e)
            })
        }}
      />
      {images && (
        <FlatList
          data={images}
          keyExtractor={(item, index) => item + index}
          renderItem={({ item }) => <Image source={{ uri: item }} style={styles.image} />}
          horizontal
          showsHorizontalScrollIndicator={false}
          contentContainerStyle={styles.imageView}
        />
      )}

      <CameraNitroView color="#eba7a2" style={styles.nitroView} />
    </Screen>
  )
}

const styles = StyleSheet.create({
  container: { flexGrow: 1 },
  image: { borderRadius: 4, height: 80, width: 80 },
  imageView: {
    gap: 16,
    padding: 16,
  },
  nitroView: {
    height: 100,
    marginTop: 20,
    width: 100,
  },
})

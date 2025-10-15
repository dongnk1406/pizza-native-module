import { FC } from "react"
import { Alert, Platform } from "react-native"
import NitroLibraryHybridObject from "react-native-nitro-library"
import TurboLibrary from "react-native-turbo-library"

import { Button } from "@/components/Button"
import { Screen } from "@/components/Screen"
import { DemoTabScreenProps } from "@/navigators/navigationTypes"
import { $styles } from "@/theme/styles"

const isAndroid = Platform.OS === "android"

export const DemoShowroomScreen: FC<DemoTabScreenProps<"DemoShowroom">> = (_props) => {
  return (
    <Screen
      preset="scroll"
      safeAreaEdges={["top"]}
      contentContainerStyle={$styles.flex1}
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
    </Screen>
  )
}

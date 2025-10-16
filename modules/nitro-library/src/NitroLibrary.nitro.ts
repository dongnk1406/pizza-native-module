import type { HybridObject } from "react-native-nitro-modules"

type PickImageProps = {
  limit: number
}
export interface NitroLibrary extends HybridObject<{ ios: "swift"; android: "kotlin" }> {
  multiply(a: number, b: number): number
  getPermissionStatus(): string
  requestPermission(): Promise<string>
  pickImage(props: PickImageProps): Promise<Array<string> | null>
}

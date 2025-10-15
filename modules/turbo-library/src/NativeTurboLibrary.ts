import { TurboModuleRegistry, type TurboModule } from "react-native"

export interface Spec extends TurboModule {
  multiply(a: number, b: number): number
  getPermissionStatus(): string
  requestPermission(): Promise<string>
  pickImage(onSuccess: (uri: string) => void, onError: () => void): void
}

export default TurboModuleRegistry.getEnforcing<Spec>("TurboLibrary")

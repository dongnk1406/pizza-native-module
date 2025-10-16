import type { HybridView, HybridViewMethods, HybridViewProps } from "react-native-nitro-modules"

export interface CameraNitroViewProps extends HybridViewProps {
  color: string
}
export interface CameraNitroViewMethods extends HybridViewMethods {}

export type CameraNitroView = HybridView<CameraNitroViewProps, CameraNitroViewMethods>

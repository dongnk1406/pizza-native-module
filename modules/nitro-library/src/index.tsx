import { NitroModules, getHostComponent } from "react-native-nitro-modules"

import type { CameraNitroViewMethods, CameraNitroViewProps } from "./CameraNitroView.nitro"
import type { NitroLibrary } from "./NitroLibrary.nitro"
import CameraNitroViewConfig from "../nitrogen/generated/shared/json/CameraNitroViewConfig.json"

const NitroLibraryHybridObject = NitroModules.createHybridObject<NitroLibrary>("NitroLibrary")

const CameraNitroView = getHostComponent<CameraNitroViewProps, CameraNitroViewMethods>(
  "CameraNitroView",
  () => CameraNitroViewConfig,
)

export { NitroLibraryHybridObject, CameraNitroView }

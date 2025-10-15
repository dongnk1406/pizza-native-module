import { NitroModules } from "react-native-nitro-modules"

import type { NitroLibrary } from "./NitroLibrary.nitro"

const NitroLibraryHybridObject = NitroModules.createHybridObject<NitroLibrary>("NitroLibrary")

export default NitroLibraryHybridObject

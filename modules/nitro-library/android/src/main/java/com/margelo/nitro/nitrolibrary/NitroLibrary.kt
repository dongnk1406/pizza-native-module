package com.margelo.nitro.nitrolibrary
  
import com.facebook.proguard.annotations.DoNotStrip

@DoNotStrip
class NitroLibrary : HybridNitroLibrarySpec() {
  override fun multiply(a: Double, b: Double): Double {
    return a * b
  }
}

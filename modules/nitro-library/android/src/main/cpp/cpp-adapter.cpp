#include <jni.h>
#include "nitrolibraryOnLoad.hpp"

JNIEXPORT jint JNICALL JNI_OnLoad(JavaVM* vm, void*) {
  return margelo::nitro::nitrolibrary::initialize(vm);
}

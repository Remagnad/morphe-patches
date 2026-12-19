package androidx.media;

import t3.a;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesImplBaseParcelizer {
    public static AudioAttributesImplBase read(a aVar) {
        AudioAttributesImplBase audioAttributesImplBase = new AudioAttributesImplBase();
        audioAttributesImplBase.f2290a = aVar.f(audioAttributesImplBase.f2290a, 1);
        audioAttributesImplBase.f2291b = aVar.f(audioAttributesImplBase.f2291b, 2);
        audioAttributesImplBase.f2292c = aVar.f(audioAttributesImplBase.f2292c, 3);
        audioAttributesImplBase.f2293d = aVar.f(audioAttributesImplBase.f2293d, 4);
        return audioAttributesImplBase;
    }

    public static void write(AudioAttributesImplBase audioAttributesImplBase, a aVar) {
        aVar.getClass();
        aVar.i(audioAttributesImplBase.f2290a, 1);
        aVar.i(audioAttributesImplBase.f2291b, 2);
        aVar.i(audioAttributesImplBase.f2292c, 3);
        aVar.i(audioAttributesImplBase.f2293d, 4);
    }
}

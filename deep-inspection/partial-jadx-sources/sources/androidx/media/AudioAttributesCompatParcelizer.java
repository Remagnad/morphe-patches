package androidx.media;

import t3.a;
import t3.c;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesCompatParcelizer {
    public static AudioAttributesCompat read(a aVar) {
        AudioAttributesCompat audioAttributesCompat = new AudioAttributesCompat();
        c cVarG = audioAttributesCompat.f2287a;
        if (aVar.e(1)) {
            cVarG = aVar.g();
        }
        audioAttributesCompat.f2287a = (AudioAttributesImpl) cVarG;
        return audioAttributesCompat;
    }

    public static void write(AudioAttributesCompat audioAttributesCompat, a aVar) {
        aVar.getClass();
        AudioAttributesImpl audioAttributesImpl = audioAttributesCompat.f2287a;
        aVar.h(1);
        aVar.j(audioAttributesImpl);
    }
}

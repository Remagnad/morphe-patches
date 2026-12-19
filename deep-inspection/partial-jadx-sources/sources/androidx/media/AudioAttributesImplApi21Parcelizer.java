package androidx.media;

import android.media.AudioAttributes;
import android.os.Parcelable;
import t3.a;
import t3.b;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesImplApi21Parcelizer {
    public static AudioAttributesImplApi21 read(a aVar) {
        AudioAttributesImplApi21 audioAttributesImplApi21 = new AudioAttributesImplApi21();
        Parcelable parcelable = audioAttributesImplApi21.f2288a;
        if (aVar.e(1)) {
            parcelable = ((b) aVar).f22735e.readParcelable(b.class.getClassLoader());
        }
        audioAttributesImplApi21.f2288a = (AudioAttributes) parcelable;
        audioAttributesImplApi21.f2289b = aVar.f(audioAttributesImplApi21.f2289b, 2);
        return audioAttributesImplApi21;
    }

    public static void write(AudioAttributesImplApi21 audioAttributesImplApi21, a aVar) {
        aVar.getClass();
        AudioAttributes audioAttributes = audioAttributesImplApi21.f2288a;
        aVar.h(1);
        ((b) aVar).f22735e.writeParcelable(audioAttributes, 0);
        aVar.i(audioAttributesImplApi21.f2289b, 2);
    }
}

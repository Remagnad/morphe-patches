package xh;

import android.util.Log;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import i4.e;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {
    static {
        HashMap map = new HashMap();
        map.put(b.ENGLISH, 1);
        map.put(b.FRENCH, 11);
        map.put(b.GERMAN, 13);
        map.put(b.ITALIAN, 18);
        map.put(b.SPANISH, 26);
        map.put(b.KOREAN, 40);
        map.put(b.CHINESE, 60);
        map.put(b.PORTUGUESE, 24);
        map.put(b.AUTO, Integer.valueOf(PluginSubScreen.BIOMETRIC_TYPE_FACE));
    }

    public static boolean a() {
        boolean z2;
        int i6 = ng.a.f18214a;
        if (i6 == 1) {
            Log.i("ng.a", "OCR Unsupported");
            z2 = false;
        } else {
            Log.i("ng.a", "OCR Supported :".concat(e.A(i6)));
            z2 = true;
        }
        if (z2) {
            return true;
        }
        Log.e("MOCRecgonzier", "MOCR does not supported!");
        return false;
    }
}

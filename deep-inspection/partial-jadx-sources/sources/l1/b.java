package l1;

import android.widget.EditText;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static b f16643d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f16644a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f16645b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f16646c;

    public b(int i6) {
        if (i6 == 3) {
            this.f16646c = new b[256];
            this.f16644a = 0;
            this.f16645b = 0;
            return;
        }
        HashMap map = new HashMap();
        this.f16646c = map;
        this.f16644a = 360;
        this.f16645b = 360;
        map.clear();
        map.put("zodiac", new yj.a(585, 320));
        map.put("winner", new yj.a(585, 320));
        map.put("f2q", new yj.a(673, 320));
        map.put("victory", new yj.a(673, 320));
        map.put("gts6", new yj.a(609, 360));
        map.put("gts7l", new yj.a(673, 360));
        map.put("gts7xl", new yj.a(737, 360));
        map.put("gtactive3", new yj.a(533, 360));
        map.put("gtactive5", new yj.a(ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, 360));
        map.put("gta4xl", new yj.a(685, 360));
        map.put("gts4lv", new yj.a(609, 360));
        map.put("gta7lite", new yj.a(533, 360));
        map.put("wisdom", new yj.a(533, 360));
        map.put("gta4l", new yj.a(800, 360));
        map.put("gta4s", new yj.a(640, 360));
        map.put("gta3xl", new yj.a(800, 360));
        map.put("gtactivexl", new yj.a(800, 360));
        map.put("gto", new yj.a(533, 360));
        map.put("q2", new yj.a(673, 320));
        map.put("v2q", new yj.a(673, 320));
        map.put("gts7fe", new yj.a(752, 360));
        map.put("gts8", new yj.a(673, 360));
        map.put("gts8p", new yj.a(737, 360));
        map.put("gts8u", new yj.a(910, 360));
        map.put("gta8", new yj.a(800, 360));
        map.put("gta9", new yj.a(ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, 360));
        map.put("gta9p", new yj.a(800, 360));
        map.put("gthh", new yj.a(ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, 360));
        map.put("q4q", new yj.a(690, 344));
        map.put("v4q", new yj.a(690, 344));
        map.put("gtact4pro", new yj.a(800, 360));
        map.put("birdie", new yj.a(677, 360));
        map.put("gts9", new yj.a(752, 360));
        map.put("gts9u", new yj.a(910, 360));
        map.put("gts9p", new yj.a(824, 360));
        map.put("gts9fe", new yj.a(752, 360));
        map.put("q5q", new yj.a(690, 344));
        map.put("v5q", new yj.a(690, 344));
        String str = xj.b.f25739a;
        String strN = hi.a.n("ro.product.vendor.device");
        String lowerCase = (strN != null ? strN.toLowerCase() : "").toLowerCase();
        yj.a aVar = (yj.a) map.get(lowerCase);
        if (aVar == null) {
            int length = Integer.MAX_VALUE;
            for (Map.Entry entry : map.entrySet()) {
                if (lowerCase.contains((CharSequence) entry.getKey()) && lowerCase.length() - ((String) entry.getKey()).length() < length) {
                    length = lowerCase.length() - ((String) entry.getKey()).length();
                    aVar = (yj.a) entry.getValue();
                }
            }
        }
        if (aVar != null) {
            this.f16644a = aVar.f26147a;
            this.f16645b = aVar.f26148b;
        } else {
            this.f16644a = 360;
            this.f16645b = 360;
        }
    }

    public static b a() {
        if (f16643d == null) {
            f16643d = new b(2);
        }
        return f16643d;
    }

    public b(EditText editText) {
        this.f16644a = Integer.MAX_VALUE;
        this.f16645b = 0;
        if (editText != null) {
            this.f16646c = new a(editText);
            return;
        }
        throw new NullPointerException("editText cannot be null");
    }

    public b(int i6, int i10) {
        this.f16646c = null;
        this.f16644a = i6;
        int i11 = i10 & 7;
        this.f16645b = i11 == 0 ? 8 : i11;
    }
}

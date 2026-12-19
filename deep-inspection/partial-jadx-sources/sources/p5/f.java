package p5;

import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ConcurrentHashMap {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final f f19713h = new f();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f19714e;

    public f() {
        super(GestureMotionDetector.DEGREE_180, 0.8f, 4);
        this.f19714e = new Object();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final String a(String str) {
        String str2 = (String) get(str);
        if (str2 != null) {
            return str2;
        }
        if (size() >= 180) {
            synchronized (this.f19714e) {
                if (size() >= 180) {
                    clear();
                }
            }
        }
        String strIntern = str.intern();
        put(strIntern, strIntern);
        return strIntern;
    }
}

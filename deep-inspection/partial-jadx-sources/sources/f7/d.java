package f7;

import android.os.BaseBundle;
import android.os.PersistableBundle;
import android.util.ArrayMap;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j7.a f10389a = new j7.a("PersistableBundles", 0);

    public static void a(PersistableBundle persistableBundle) {
        if (persistableBundle == null) {
            throw new NullPointerException("PersistableBundle cannot be null!");
        }
        for (String str : persistableBundle.keySet()) {
            Object obj = persistableBundle.get(str);
            s.e(String.format("Unknown/unsupported data type [%s] for key %s", obj, str), b(obj));
        }
    }

    public static boolean b(Object obj) {
        return (obj instanceof Integer) || (obj instanceof Long) || (obj instanceof Double) || (obj instanceof Float) || (obj instanceof String) || (obj instanceof Boolean);
    }

    public static ArrayMap c(BaseBundle baseBundle) {
        if (baseBundle == null || baseBundle.isEmpty()) {
            return new ArrayMap(0);
        }
        ArrayMap arrayMap = new ArrayMap(baseBundle.size());
        for (String str : baseBundle.keySet()) {
            Object obj = baseBundle.get(str);
            if (b(obj)) {
                arrayMap.put(str, baseBundle.get(str));
            } else {
                f10389a.c(String.format("Unknown/unsupported data type [%s] for key %s", obj, str));
            }
        }
        return arrayMap;
    }
}

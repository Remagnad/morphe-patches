package y0;

import android.util.Log;
import android.view.View;
import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes.dex */
public abstract class n1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Field f25876a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Field f25877b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Field f25878c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final boolean f25879d;

    static {
        try {
            Field declaredField = View.class.getDeclaredField("mAttachInfo");
            f25876a = declaredField;
            declaredField.setAccessible(true);
            Class<?> cls = Class.forName("android.view.View$AttachInfo");
            Field declaredField2 = cls.getDeclaredField("mStableInsets");
            f25877b = declaredField2;
            declaredField2.setAccessible(true);
            Field declaredField3 = cls.getDeclaredField("mContentInsets");
            f25878c = declaredField3;
            declaredField3.setAccessible(true);
            f25879d = true;
        } catch (ReflectiveOperationException e3) {
            Log.w("WindowInsetsCompat", "Failed to get visible insets from AttachInfo " + e3.getMessage(), e3);
        }
    }
}

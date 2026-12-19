package h8;

import android.graphics.Bitmap;
import android.graphics.Rect;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.view.SemWindowManager;
import java.lang.reflect.Method;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class l3 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final l3 f12850e = new l3();

    public final Bitmap a(int i6, int i10, boolean z2, Rect rect, int i11, int i12, boolean z3, int i13, boolean z9) throws k3 {
        try {
            Class cls = Integer.TYPE;
            gi.k.l(cls, "TYPE");
            Class cls2 = Boolean.TYPE;
            gi.k.l(cls2, "TYPE");
            Method declaredMethod = Class.forName("com.samsung.android.view.SemWindowManager").getDeclaredMethod("screenshot", (Class[]) Arrays.copyOf(new Class[]{cls, cls, cls2, Rect.class, cls, cls, cls2, cls, cls2}, 9));
            gi.k.l(declaredMethod, "forName(CLASS_NAME)\n    …screenshot\", *paramTypes)");
            declaredMethod.setAccessible(true);
            Object objInvoke = declaredMethod.invoke(SemWindowManager.getInstance(), Integer.valueOf(i6), Integer.valueOf(i10), Boolean.valueOf(z2), rect, Integer.valueOf(i11), Integer.valueOf(i12), Boolean.valueOf(z3), Integer.valueOf(i13), Boolean.valueOf(z9));
            if (objInvoke instanceof Bitmap) {
                return (Bitmap) objInvoke;
            }
            return null;
        } catch (Exception e3) {
            if (e3 instanceof ReflectiveOperationException ? true : e3 instanceof SecurityException) {
                LogTagBuildersKt.info(this, "Failed takeScreenShot> " + e3);
            } else {
                LogTagBuildersKt.info(this, "Unexpected exception is occurred> " + e3);
            }
            throw new k3();
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SemWindowManagerReflection";
    }
}

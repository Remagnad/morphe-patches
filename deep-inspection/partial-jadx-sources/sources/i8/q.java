package i8;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.reflection.AbstractBaseReflection;

/* JADX INFO: loaded from: classes.dex */
public final class q extends AbstractBaseReflection implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f14180e = "RefSemWallpaperProperties";

    public final Object a(Context context, int i6, int i10) {
        Class<?> cls = Integer.TYPE;
        return createInstance(new Class[]{Context.class, cls, cls}, context, Integer.valueOf(i6), Integer.valueOf(i10));
    }

    public final boolean b(Object obj) {
        Object objInvokeNormalMethod = invokeNormalMethod(obj, "isStaticImageTypeWallpaper");
        Boolean bool = objInvokeNormalMethod instanceof Boolean ? (Boolean) objInvokeNormalMethod : null;
        if (bool != null) {
            return bool.booleanValue();
        }
        return false;
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        return "com.samsung.android.wallpaper.utils.SemWallpaperProperties";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14180e;
    }
}

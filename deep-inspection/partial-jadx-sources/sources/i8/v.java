package i8;

import android.app.WallpaperManager;
import android.content.Context;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.reflection.AbstractBaseReflection;

/* JADX INFO: loaded from: classes.dex */
public final class v extends AbstractBaseReflection implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final v f14201e = new v();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f14202h = "WallpaperManagerReflection";

    public static Bundle a(Context context, int i6) {
        WallpaperManager wallpaperManager = WallpaperManager.getInstance(context);
        if (wallpaperManager != null) {
            Class<?> cls = Integer.TYPE;
            Object objInvokeNormalMethod = f14201e.invokeNormalMethod(wallpaperManager, "getWallpaperExtras", new Class[]{cls, cls}, Integer.valueOf(i6), Integer.valueOf(UserHandle.semGetMyUserId()));
            if (objInvokeNormalMethod instanceof Bundle) {
                return (Bundle) objInvokeNormalMethod;
            }
        }
        return null;
    }

    public static ParcelFileDescriptor b(Context context, int i6) {
        WallpaperManager wallpaperManager = WallpaperManager.getInstance(context);
        if (wallpaperManager != null) {
            Object objInvokeNormalMethod = f14201e.invokeNormalMethod(wallpaperManager, "getWallpaperFile", new Class[]{Integer.TYPE, Boolean.TYPE}, Integer.valueOf(i6), Boolean.FALSE);
            if (objInvokeNormalMethod instanceof ParcelFileDescriptor) {
                return (ParcelFileDescriptor) objInvokeNormalMethod;
            }
        }
        return null;
    }

    @Override // com.honeyspace.common.reflection.AbstractBaseReflection
    public final String getBaseClassName() {
        return "android.app.WallpaperManager";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return f14202h;
    }
}

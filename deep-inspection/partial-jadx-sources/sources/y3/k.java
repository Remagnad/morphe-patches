package y3;

import android.content.Context;
import android.content.pm.PackageManager;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final k f25931a = new k();

    public final u a(Context context) {
        u uVar = u.f25963d;
        gi.k.m(context, "context");
        try {
            PackageManager.Property property = context.getPackageManager().getProperty("android.window.PROPERTY_ACTIVITY_EMBEDDING_SPLITS_ENABLED", context.getPackageName());
            gi.k.l(property, "try {\n                co…OT_DECLARED\n            }");
            if (property.isBoolean()) {
                return property.getBoolean() ? u.f25961b : u.f25962c;
            }
            return uVar;
        } catch (PackageManager.NameNotFoundException | Exception unused) {
            return uVar;
        }
    }
}

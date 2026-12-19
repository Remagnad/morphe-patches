package f9;

import android.content.Context;
import android.os.UserHandle;
import android.util.Log;
import com.samsung.android.app.SemExecutableManager;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class s1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10704a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SemExecutableManager f10705b;

    public s1(Context context) {
        gi.k.m(context, "context");
        this.f10704a = "SemExecutableManagerWrapper";
        Object systemService = context.getApplicationContext().getSystemService("execute");
        gi.k.k(systemService, "null cannot be cast to non-null type com.samsung.android.app.SemExecutableManager");
        this.f10705b = (SemExecutableManager) systemService;
    }

    public final List a(androidx.recyclerview.widget.y0 y0Var, UserHandle userHandle) {
        try {
            Object objInvoke = SemExecutableManager.class.getDeclaredMethod("getShortcuts", y0Var.a().getClass(), UserHandle.class).invoke(this.f10705b, y0Var.a(), userHandle);
            gi.k.k(objInvoke, "null cannot be cast to non-null type kotlin.collections.List<android.content.pm.ShortcutInfo?>");
            return (List) objInvoke;
        } catch (Exception e3) {
            Log.d(this.f10704a, "setPackage: " + e3);
            return null;
        }
    }
}

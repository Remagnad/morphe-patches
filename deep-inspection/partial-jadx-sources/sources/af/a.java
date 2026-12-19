package af;

import android.content.Context;
import android.content.res.Resources;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f408a;

    @Inject
    public a(Context context, boolean z2) {
        k.m(context, "context");
        this.f408a = new b(context, Resources.getSystem().getDisplayMetrics().widthPixels, Resources.getSystem().getDisplayMetrics().heightPixels, z2);
    }
}

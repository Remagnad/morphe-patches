package vb;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.os.Looper;
import android.os.RemoteException;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import gi.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends c6.b implements LogTag {
    public final String w;

    static {
        new ComponentName("com.google.android.googlequicksearchbox", "com.google.android.googlequicksearchbox.SearchWidgetProvider");
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a(Context context, b bVar, c6.a aVar) {
        k.m(context, "context");
        Context homeContext = ContextExtensionKt.getHomeContext(context);
        k.k(homeContext, "null cannot be cast to non-null type android.app.Activity");
        super((Activity) homeContext, bVar, aVar, Looper.myLooper());
        this.w = "DiscoverClient";
    }

    @Override // c6.b
    public final void d() {
        Object objN;
        try {
            super.d();
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(this, "Error while onStop : " + thA);
        }
    }

    @Override // c6.b
    public final void e() {
        Object objN;
        try {
            super.e();
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(this, "Error while onStop : " + thA);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.w;
    }

    public final void k() {
        Object objN;
        try {
            if (!this.f4122q) {
                int i6 = this.f4121p | 2;
                this.f4121p = i6;
                b6.c cVar = this.f4120o;
                if (cVar != null && this.f4125t != null) {
                    try {
                        if (c6.b.f4111v < 4) {
                            b6.a aVar = (b6.a) cVar;
                            aVar.Z(aVar.Y(), 8);
                        } else {
                            ((b6.a) cVar).a0(i6);
                        }
                    } catch (RemoteException unused) {
                    }
                }
                this.f4115j.b(this.f4121p, "stateChanged ");
            }
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(this, "Error while onResume : " + thA);
        }
    }

    public final void l() {
        Object objN;
        try {
            if (!this.f4122q) {
                this.f4118m.f4130i = false;
                g();
                int i6 = this.f4121p | 1;
                this.f4121p = i6;
                b6.c cVar = this.f4120o;
                if (cVar != null && this.f4125t != null) {
                    try {
                        ((b6.a) cVar).a0(i6);
                    } catch (RemoteException unused) {
                    }
                }
                this.f4115j.b(this.f4121p, "stateChanged ");
            }
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(this, "Error while onStart : " + thA);
        }
    }
}

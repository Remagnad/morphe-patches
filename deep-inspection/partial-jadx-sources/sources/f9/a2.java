package f9;

import android.os.Binder;
import android.os.Bundle;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import java.lang.ref.WeakReference;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a2 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public WeakReference f10436c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ b2 f10437d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Binder f10435b = new Binder();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final android.support.v4.media.q f10434a = new android.support.v4.media.q(this);

    public a2(b2 b2Var) {
        this.f10437d = b2Var;
    }

    public final void a(String str, List list) {
        gi.k.m(str, "parentId");
        gi.k.m(list, "children");
        b2 b2Var = this.f10437d;
        Log.i(b2Var.f10442d, "onChildrenLoaded()");
        b2.a(b2Var, str, list);
    }

    public final void b(String str, List list, Bundle bundle) {
        gi.k.m(str, "parentId");
        gi.k.m(list, "children");
        gi.k.m(bundle, ParserConstants.ATTR_OPTIONS);
        Log.i(this.f10437d.f10442d, "onChildrenLoaded2()");
        a(str, list);
    }

    public final void c(String str) {
        gi.k.m(str, "parentId");
        b2 b2Var = this.f10437d;
        Log.i(b2Var.f10442d, "onError()");
        b2.a(b2Var, str, nm.o.f18313e);
    }
}

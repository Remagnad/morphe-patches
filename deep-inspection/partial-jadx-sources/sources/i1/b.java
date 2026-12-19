package i1;

import android.content.Context;
import bn.o;
import com.android.systemui.flags.FlagManager;
import g1.k0;
import g1.y;
import gi.k;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b implements xm.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f13999a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final um.c f14000b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CoroutineScope f14001c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f14002d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile j1.c f14003e;

    public b(String str, um.c cVar, CoroutineScope coroutineScope) {
        k.m(str, FlagManager.EXTRA_NAME);
        this.f13999a = str;
        this.f14000b = cVar;
        this.f14001c = coroutineScope;
        this.f14002d = new Object();
    }

    @Override // xm.c
    public final Object getValue(Object obj, o oVar) {
        j1.c cVar;
        Context context = (Context) obj;
        k.m(context, "thisRef");
        k.m(oVar, "property");
        j1.c cVar2 = this.f14003e;
        if (cVar2 != null) {
            return cVar2;
        }
        synchronized (this.f14002d) {
            if (this.f14003e == null) {
                Context applicationContext = context.getApplicationContext();
                um.c cVar3 = this.f14000b;
                k.l(applicationContext, "applicationContext");
                List list = (List) cVar3.invoke(applicationContext);
                CoroutineScope coroutineScope = this.f14001c;
                a aVar = new a(0, applicationContext, this);
                k.m(list, "migrations");
                k.m(coroutineScope, "scope");
                this.f14003e = new j1.c(new k0(new y(1, aVar), uh.a.O(new g1.d(list, null)), new qh.a(), coroutineScope));
            }
            cVar = this.f14003e;
            k.j(cVar);
        }
        return cVar;
    }
}

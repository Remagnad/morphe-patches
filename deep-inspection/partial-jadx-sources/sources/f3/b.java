package f3;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import c9.w0;
import com.honeyspace.common.log.SALogging;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10147e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f10148h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f10149i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f10150j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f10151k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c9.i0 i0Var, c9.a aVar, s9.i0 i0Var2, w0 w0Var, int i6) {
        super(1);
        this.f10148h = i0Var;
        this.f10149i = aVar;
        this.f10150j = i0Var2;
        this.f10151k = w0Var;
        this.f10147e = i6;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        View view = (View) obj;
        gi.k.m(view, "v");
        c9.i0 i0Var = (c9.i0) this.f10148h;
        Intent intent = ((c9.a) this.f10149i).f4174d;
        Context context = view.getContext();
        gi.k.l(context, "v.context");
        uh.a.N(i0Var, intent, context, ((s9.i0) this.f10150j).f22182i);
        HashMap map = new HashMap();
        map.put("det", ((w0) this.f10151k).f4268a);
        map.put("contact", this.f10147e == 0 ? "call" : "message");
        i9.c.f14208e.b(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, map);
        return mm.n.f17980a;
    }
}

package hc;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class u0 extends kotlin.jvm.internal.j implements um.c {
    public u0(Object obj) {
        super(1, obj, q1.class, "shortcutConfigActivityStarter", "shortcutConfigActivityStarter(Landroid/content/Intent;)V");
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        Intent intent = (Intent) obj;
        gi.k.m(intent, "p0");
        Context context = ((q1) this.receiver).getContext();
        gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
        ((Activity) context).startActivityForResult(intent, 3);
        return mm.n.f17980a;
    }
}

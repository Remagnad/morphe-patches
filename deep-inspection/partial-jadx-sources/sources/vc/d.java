package vc;

import android.content.Context;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24445e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f24446h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(i iVar, int i6) {
        super(1);
        this.f24445e = i6;
        this.f24446h = iVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f24445e;
        i iVar = this.f24446h;
        switch (i6) {
            case 0:
                iVar.c().e(iVar.getContext());
                return n.f17980a;
            default:
                iVar.f24465r = ((Number) obj).intValue();
                iVar.c().f7085z.setValue(Boolean.FALSE);
                Context context = iVar.getContext();
                gi.k.m(context, "context");
                tf.d dVar = new tf.d(context);
                tf.a aVar = new tf.a();
                aVar.f23049a = "Close handoff cue";
                tf.d.a(dVar, aVar);
                return Boolean.TRUE;
        }
    }
}

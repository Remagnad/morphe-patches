package eb;

import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9397e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ hb.i0 f9398h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f9399i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(o0 o0Var, hb.i0 i0Var, boolean z2) {
        super(1);
        this.f9397e = o0Var;
        this.f9398h = i0Var;
        this.f9399i = z2;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        String str = "itemChanged refreshData loaded: " + zBooleanValue + " " + this.f9398h.d0();
        o0 o0Var = this.f9397e;
        LogTagBuildersKt.info(o0Var, str);
        if (zBooleanValue) {
            o0Var.v(this.f9399i);
        }
        return mm.n.f17980a;
    }
}

package se;

import android.graphics.PointF;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22508e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f22509h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(n nVar, int i6) {
        super(0);
        this.f22508e = i6;
        this.f22509h = nVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f22508e;
        n nVar = this.f22509h;
        switch (i6) {
            case 0:
                return Float.valueOf(((Number) nVar.f22519v.getLaunchScale().f17966e).floatValue() / ((Number) nVar.f22519v.getLaunchScale().f17967h).floatValue());
            default:
                return new PointF(((Number) nVar.f22519v.getLaunchScale().f17966e).floatValue(), ((Number) nVar.f22519v.getLaunchScale().f17967h).floatValue());
        }
    }
}

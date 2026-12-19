package se;

import android.graphics.PointF;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22478e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f22479h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(j jVar, int i6) {
        super(0);
        this.f22478e = i6;
        this.f22479h = jVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        int i6 = this.f22478e;
        j jVar = this.f22479h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return Float.valueOf(((Number) jVar.f22502x.getLaunchScale().f17966e).floatValue() / ((Number) jVar.f22502x.getLaunchScale().f17967h).floatValue());
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final PointF mo181invoke() {
        int i6 = this.f22478e;
        j jVar = this.f22479h;
        switch (i6) {
            case 1:
                break;
            default:
                break;
        }
        return new PointF(((Number) jVar.f22502x.getLaunchScale().f17966e).floatValue(), ((Number) jVar.f22502x.getLaunchScale().f17967h).floatValue());
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f22478e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                return mo181invoke();
            default:
                return mo181invoke();
        }
    }
}

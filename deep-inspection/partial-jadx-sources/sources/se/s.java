package se;

import android.graphics.PointF;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22532e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ w f22533h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s(w wVar, int i6) {
        super(0);
        this.f22532e = i6;
        this.f22533h = wVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Float mo181invoke() {
        int i6 = this.f22532e;
        w wVar = this.f22533h;
        switch (i6) {
            case 0:
                break;
            default:
                break;
        }
        return Float.valueOf(((Number) wVar.w.getLaunchScale().f17966e).floatValue() / ((Number) wVar.w.getLaunchScale().f17967h).floatValue());
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final PointF mo181invoke() {
        int i6 = this.f22532e;
        w wVar = this.f22533h;
        switch (i6) {
            case 1:
                break;
            default:
                break;
        }
        return new PointF(((Number) wVar.w.getLaunchScale().f17966e).floatValue(), ((Number) wVar.w.getLaunchScale().f17967h).floatValue());
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        switch (this.f22532e) {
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

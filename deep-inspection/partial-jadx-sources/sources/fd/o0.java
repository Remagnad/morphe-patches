package fd;

import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends w3.k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f11107a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f11108b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ bd.e f11109c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ y f11110d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ v0 f11111e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ h f11112f;

    public o0(bd.e eVar, y yVar, v0 v0Var, h hVar) {
        this.f11109c = eVar;
        this.f11110d = yVar;
        this.f11111e = v0Var;
        this.f11112f = hVar;
    }

    @Override // w3.k
    public final void a(int i6) {
        boolean z2 = false;
        this.f11108b = false;
        if (i6 == 1 || i6 == 2) {
            this.f11107a = this.f11109c.f3765j.getCurrentItem();
            if (this.f11110d.c() && this.f11111e.e().f0) {
                z2 = true;
            }
            this.f11108b = z2;
        }
    }

    @Override // w3.k
    public final void b(int i6, float f10, int i10) {
        bd.e eVar = this.f11109c;
        eVar.f3764i.invalidate();
        int scrollState = eVar.f3765j.getScrollState();
        if (scrollState == 1 || scrollState == 2) {
            y yVar = this.f11110d;
            yVar.a();
            yVar.b();
            Job job = yVar.f11170r;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            yVar.f11170r = null;
            yVar.f11170r = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new t(yVar, null), 3, null);
        }
    }

    @Override // w3.k
    public final void c(int i6) {
        bd.e eVar = this.f11109c;
        eVar.f3764i.invalidate();
        if (this.f11108b && this.f11111e.e().f0) {
            this.f11112f.c(this.f11107a, eVar.f3765j.getCurrentItem());
        }
    }
}

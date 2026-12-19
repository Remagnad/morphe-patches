package of;

import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class o2 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19211e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19212h;

    public /* synthetic */ o2(b5 b5Var, int i6) {
        this.f19211e = i6;
        this.f19212h = b5Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f19211e;
        b5 b5Var = this.f19212h;
        switch (i6) {
            case 0:
                gi.k.m(b5Var, "this$0");
                BuildersKt__Builders_commonKt.launch$default(b5Var.getHoneyPotScope(), null, null, new n3(b5Var, null), 3, null);
                break;
            default:
                gi.k.m(b5Var, "this$0");
                b5Var.G.startListening();
                break;
        }
    }
}

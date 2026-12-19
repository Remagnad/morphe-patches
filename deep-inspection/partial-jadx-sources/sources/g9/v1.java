package g9;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class v1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ w1 f12018a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f12019b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ v f12020c;

    public v1(w1 w1Var, kotlin.jvm.internal.z zVar, v vVar) {
        this.f12018a = w1Var;
        this.f12019b = zVar;
        this.f12020c = vVar;
    }

    public final void a(fm.l lVar) {
        gi.k.m(lVar, "error");
        w1 w1Var = this.f12018a;
        w1Var.getClass();
        StringBuilder sb2 = new StringBuilder("BranchSearch Error : ");
        sb2.append(lVar.f11301b);
        sb2.append(", Code from server: ");
        int i6 = lVar.f11300a;
        sb2.append(com.honeyspace.ui.common.parser.a.y(i6));
        Log.i("SearchEngineBranch", sb2.toString());
        if (10 == i6) {
            f9.k2 k2Var = new f9.k2(this.f12020c.f12006a);
            k2Var.f10608a.getSharedPreferences("pref_default", 0).edit().putBoolean("branch_key_feature_disabled_state", true).commit();
            k2Var.b(false);
        }
        w1Var.f12030l.countDown();
    }
}

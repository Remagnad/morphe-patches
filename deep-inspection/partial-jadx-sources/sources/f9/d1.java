package f9;

import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public final class d1 extends TimerTask {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p1 f10491e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f10492h;

    public d1(p1 p1Var, String str) {
        this.f10491e = p1Var;
        this.f10492h = str;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        p1 p1Var = this.f10491e;
        String str = this.f10492h;
        p1.access$addDynamicSearchable(p1Var, str);
        p1Var.a(str);
    }
}

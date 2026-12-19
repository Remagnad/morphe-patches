package w8;

import com.honeyspace.sdk.database.entity.SpaceData;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24844a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ SpaceData f24845b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h0 f24846c;

    public /* synthetic */ f0(h0 h0Var, SpaceData spaceData, int i6) {
        this.f24844a = i6;
        this.f24846c = h0Var;
        this.f24845b = spaceData;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24844a;
        SpaceData spaceData = this.f24845b;
        h0 h0Var = this.f24846c;
        switch (i6) {
            case 0:
                ((f3.d0) h0Var.f24860a).c();
                try {
                    ((f3.m) h0Var.f24861b).k(spaceData);
                    ((f3.d0) h0Var.f24860a).p();
                    return nVar;
                } finally {
                    ((f3.d0) h0Var.f24860a).l();
                }
            case 1:
                ((f3.d0) h0Var.f24860a).c();
                try {
                    ((f3.m) h0Var.f24862c).j(spaceData);
                    ((f3.d0) h0Var.f24860a).p();
                    return nVar;
                } finally {
                    ((f3.d0) h0Var.f24860a).l();
                }
            default:
                ((f3.d0) h0Var.f24860a).c();
                try {
                    ((f3.m) h0Var.f24863d).j(spaceData);
                    ((f3.d0) h0Var.f24860a).p();
                    return nVar;
                } finally {
                    ((f3.d0) h0Var.f24860a).l();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24844a;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 0:
                a();
                break;
            case 1:
                a();
                break;
            default:
                a();
                break;
        }
        return nVar;
    }
}

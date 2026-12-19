package zk;

import android.view.MotionEvent;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends b {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f26422k;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(g gVar) {
        this(gVar, 0);
        this.f26422k = 0;
    }

    @Override // zk.b
    public final boolean h() {
        switch (this.f26422k) {
            case 0:
                return this.f26420i == 1;
            default:
                return this.f26420i == 2;
        }
    }

    public final void i(MotionEvent motionEvent) {
        switch (this.f26422k) {
            case 0:
                c(motionEvent.getRawX(), motionEvent.getRawY());
                break;
            default:
                c(motionEvent.getRawX(), motionEvent.getRawY());
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(g gVar, int i6) {
        super(gVar);
        this.f26422k = i6;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(g gVar, Object obj) {
        this(gVar, 1);
        this.f26422k = 1;
    }
}

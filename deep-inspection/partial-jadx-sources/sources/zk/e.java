package zk;

import android.view.MotionEvent;
import com.samsung.android.util.SemLog;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends w0.h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f26424i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(g gVar) {
        super(gVar);
        this.f26424i = gVar;
    }

    @Override // w0.h
    public final int h(MotionEvent motionEvent) {
        g gVar = this.f26424i;
        if (gVar.f26430b == 9) {
            return 9;
        }
        c cVar = gVar.f26435g;
        gVar.f26434f.OnProgressRevolving((cVar.f26412a - cVar.f26413b) / cVar.f26421j.f26429a);
        return 1;
    }

    @Override // w0.h
    public final int i(MotionEvent motionEvent) {
        g gVar = this.f26424i;
        if (gVar.f26430b == 9) {
            return 9;
        }
        float fE = gVar.f26435g.e() / gVar.f26435g.g();
        if (gVar.f26437i) {
            if (!g.g(gVar, fE) && g.f(gVar, gVar.f26436h, fE)) {
                gVar.f26434f.OnRevolvingCanceled();
            } else {
                gVar.f26434f.OnRevolving(gVar.f26436h);
            }
            gVar.f26430b = 2;
            return 2;
        }
        if (Math.abs(fE) <= 0.5f) {
            gVar.f26434f.OnRevolvingCanceled();
            return 1;
        }
        gVar.f26434f.OnRevolving(fE < 0.0f);
        SemLog.i("Edge.CocktailBarGestureDetector", gVar.f26435g.d(motionEvent));
        gVar.f26430b = 2;
        return 2;
    }

    public final void n(MotionEvent motionEvent) {
        if (motionEvent != null) {
            this.f26424i.f26435g.i(motionEvent);
        }
    }
}

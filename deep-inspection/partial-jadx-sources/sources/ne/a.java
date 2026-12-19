package ne;

import androidx.dynamicanimation.animation.q;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RecyclerView f18173e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TaskListViewModel f18174h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c6.a f18175i;

    public a(RecyclerView recyclerView) {
        k.m(recyclerView, "view");
        this.f18173e = recyclerView;
        this.f18175i = new c6.a(recyclerView.getContext().getApplicationContext());
    }

    public void a() {
        c6.a aVar = this.f18175i;
        if (aVar.a()) {
            int i6 = ((f) aVar.f4108c).f18188b;
            int i10 = ((f) aVar.f4109d).f18188b;
            RecyclerView recyclerView = this.f18173e;
            recyclerView.scrollBy(i6 - recyclerView.computeHorizontalScrollOffset(), i10 - recyclerView.computeVerticalScrollOffset());
            d();
        }
    }

    public abstract boolean b(int i6, int i10);

    public int c(float f10, int i6) {
        if (Float.isNaN(f10)) {
            return 0;
        }
        int iM0 = tm.a.m0(f10);
        if (Math.abs(i6) < 1800) {
            return iM0;
        }
        int iAbs = ((Math.abs(i6) - 1800) / 2000) + 1;
        if (i6 <= 0) {
            iAbs = -iAbs;
        }
        return iM0 + iAbs;
    }

    public void d() {
    }

    public final void e() {
        c6.a aVar = this.f18175i;
        if (aVar.c()) {
            return;
        }
        Object obj = aVar.f4108c;
        q qVar = ((f) obj).f18208v;
        if (qVar != null && qVar.f1930f) {
            qVar.c();
        }
        Object obj2 = aVar.f4109d;
        q qVar2 = ((f) obj2).f18208v;
        if (qVar2 != null && qVar2.f1930f) {
            qVar2.c();
        }
        ((f) obj2).f18197k = true;
        ((f) obj).f18197k = true;
    }
}

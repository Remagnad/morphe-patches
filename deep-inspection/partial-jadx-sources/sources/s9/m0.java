package s9;

import android.os.Handler;
import android.util.Log;
import android.view.View;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m0 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t9.b f22221e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p0 f22222h;

    public m0(p0 p0Var) {
        this.f22222h = p0Var;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p0 p0Var = this.f22222h;
        EnterAnimateRecyclerView enterAnimateRecyclerView = p0Var.f22248g;
        boolean z2 = true;
        boolean z3 = (enterAnimateRecyclerView != null ? !enterAnimateRecyclerView.canScrollVertically(p0Var.f22243b) : true) | p0Var.f22247f;
        Handler handler = p0Var.f22244c;
        handler.removeCallbacks(this);
        t9.b bVar = this.f22221e;
        if (bVar == null) {
            gi.k.Z("adapter");
            throw null;
        }
        List list = p0Var.f22246e;
        CoroutineScope coroutineScope = p0Var.f22252k;
        gi.k.m(list, "list");
        gi.k.m(coroutineScope, "cardListScope");
        Log.i(bVar.f22902e, "setCards: ".concat(nm.m.M0(list, null, null, null, j8.j0.K, 31)));
        bVar.f22903h = coroutineScope;
        List listW0 = nm.m.W0(list);
        List list2 = bVar.f22904i;
        if (list2.size() <= 0 || listW0.size() <= 0 || !gi.k.d(((t9.a) listW0.get(0)).f22877a, ((t9.a) list2.get(0)).f22877a)) {
            list2.clear();
            list2.addAll(listW0);
            bVar.notifyDataSetChanged();
        } else {
            androidx.recyclerview.widget.t tVarG = k9.a.g(new t1.e(list2, listW0, 1));
            list2.clear();
            list2.addAll(listW0);
            tVarG.a(new androidx.recyclerview.widget.y0(bVar));
        }
        t9.b bVar2 = this.f22221e;
        if (bVar2 == null) {
            gi.k.Z("adapter");
            throw null;
        }
        List list3 = bVar2.f22904i;
        if (!(list3 instanceof Collection) || !list3.isEmpty()) {
            Iterator it = list3.iterator();
            while (it.hasNext()) {
                if (!gi.k.d(((t9.a) it.next()).f22877a, "DUMMY")) {
                    z2 = false;
                    break;
                }
            }
        }
        if (z2) {
            View view = p0Var.f22249h;
            if (view != null) {
                view.setVisibility(0);
            }
            EnterAnimateRecyclerView enterAnimateRecyclerView2 = p0Var.f22248g;
            if (enterAnimateRecyclerView2 != null) {
                enterAnimateRecyclerView2.setVisibility(8);
            }
        } else {
            View view2 = p0Var.f22249h;
            if (view2 != null) {
                view2.setVisibility(8);
            }
            EnterAnimateRecyclerView enterAnimateRecyclerView3 = p0Var.f22248g;
            if (enterAnimateRecyclerView3 != null) {
                enterAnimateRecyclerView3.setVisibility(0);
            }
        }
        if (z3) {
            handler.post(new androidx.activity.b(21, p0Var));
            p0Var.f22247f = false;
        }
    }
}

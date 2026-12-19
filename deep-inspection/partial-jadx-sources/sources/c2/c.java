package c2;

import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.u1;
import com.sec.android.app.launcher.R;
import e2.g;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import t1.h;

/* JADX INFO: loaded from: classes.dex */
public final class c extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f3955a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3956b;

    public c(Context context) {
        k.m(context, "context");
        this.f3955a = context;
        this.f3956b = context.getResources().getDimensionPixelOffset(R.dimen.picker_app_list_category_margin_left);
    }

    @Override // androidx.recyclerview.widget.u1
    public final void f(Rect rect, View view, RecyclerView recyclerView, p2 p2Var) {
        k.m(rect, "outRect");
        k.m(view, "view");
        k.m(recyclerView, "parent");
        k.m(p2Var, "state");
        k1 adapter = recyclerView.getAdapter();
        h hVar = adapter instanceof h ? (h) adapter : null;
        if (hVar == null) {
            return;
        }
        t2 childViewHolder = recyclerView.getChildViewHolder(view);
        if (childViewHolder instanceof v1.b) {
            g gVar = ((v1.b) childViewHolder).f24190i;
            boolean z2 = true;
            if (qh.a.x(gVar, e2.h.f9207o) || qh.a.x(gVar, e2.h.f9204l)) {
                return;
            }
            ArrayList arrayList = hVar.f22714e.f22700h;
            k.l(arrayList, "getDataSetFiltered(...)");
            if (!arrayList.isEmpty()) {
                Iterator it = arrayList.iterator();
                do {
                    if (!it.hasNext()) {
                        z2 = false;
                        break;
                    }
                } while (!(((p2.h) it.next()) instanceof p2.e));
            } else {
                z2 = false;
                break;
            }
            if (!z2) {
                rect.set(0, 0, 0, 0);
                return;
            }
            boolean zX = tm.a.X(this.f3955a);
            int i6 = this.f3956b;
            if (zX) {
                rect.set(0, 0, i6, 0);
            } else {
                rect.set(i6, 0, 0, 0);
            }
        }
    }
}

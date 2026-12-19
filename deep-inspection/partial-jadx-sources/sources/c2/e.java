package c2;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.util.TypedValue;
import android.view.View;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.t2;
import androidx.recyclerview.widget.u1;
import com.google.android.material.datepicker.MaterialCalendar;
import com.google.android.material.datepicker.r;
import com.google.android.material.datepicker.u;
import com.sec.android.app.launcher.R;
import gi.k;
import t1.h;

/* JADX INFO: loaded from: classes.dex */
public final class e extends u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3959a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f3960b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f3961c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f3962d;

    public e(Context context, k1 k1Var) {
        this.f3959a = 0;
        k.m(context, "context");
        this.f3960b = k1Var;
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.roundedCornerColor, typedValue, true);
        i.b bVar = new i.b(context, false);
        Resources resources = context.getResources();
        k.l(resources, "context.resources");
        j(bVar, resources, typedValue.resourceId);
        this.f3961c = bVar;
        i.c cVar = new i.c(context);
        Resources resources2 = context.getResources();
        k.l(resources2, "context.resources");
        j(cVar, resources2, typedValue.resourceId);
        this.f3962d = cVar;
    }

    public static void j(i.b bVar, Resources resources, int i6) {
        bVar.d(15);
        if (i6 > 0) {
            bVar.c(15, resources.getColor(i6, null));
        }
    }

    @Override // androidx.recyclerview.widget.u1
    public final void g(Canvas canvas, RecyclerView recyclerView) {
        switch (this.f3959a) {
            case 1:
                if ((recyclerView.getAdapter() instanceof u) && (recyclerView.getLayoutManager() instanceof GridLayoutManager)) {
                    MaterialCalendar materialCalendar = (MaterialCalendar) this.f3962d;
                    int i6 = MaterialCalendar.f5120q;
                    materialCalendar.getClass();
                    throw null;
                }
                return;
            default:
                return;
        }
    }

    @Override // androidx.recyclerview.widget.u1
    public final void i(Canvas canvas, RecyclerView recyclerView, p2 p2Var) {
        switch (this.f3959a) {
            case 0:
                k.m(canvas, "c");
                k.m(recyclerView, "parent");
                k.m(p2Var, "state");
                for (View view : k9.a.B(recyclerView)) {
                    t2 childViewHolder = recyclerView.getChildViewHolder(view);
                    boolean z2 = childViewHolder instanceof v1.k;
                    Object obj = this.f3962d;
                    if (z2) {
                        i.c cVar = (i.c) obj;
                        cVar.d(15);
                        cVar.a(view, canvas);
                    } else {
                        k1 k1Var = (k1) this.f3960b;
                        h hVar = k1Var instanceof h ? (h) k1Var : null;
                        if (hVar != null) {
                            int iB = hVar.b();
                            int iA = hVar.a();
                            int i6 = iB - 1;
                            int itemCount = hVar.getItemCount() - iA;
                            if (iB > 0 && k.d(childViewHolder, recyclerView.findViewHolderForAdapterPosition(i6))) {
                                i.c cVar2 = (i.c) obj;
                                cVar2.d(3);
                                cVar2.a(view, canvas);
                            } else if (iA <= 0 || !k.d(childViewHolder, recyclerView.findViewHolderForAdapterPosition(itemCount))) {
                                i.b bVar = (i.b) this.f3961c;
                                bVar.d(0);
                                bVar.a(view, canvas);
                            } else {
                                i.c cVar3 = (i.c) obj;
                                cVar3.d(12);
                                cVar3.a(view, canvas);
                            }
                        }
                    }
                }
                break;
        }
    }

    public e(MaterialCalendar materialCalendar) {
        this.f3959a = 1;
        this.f3962d = materialCalendar;
        this.f3960b = r.c(null);
        this.f3961c = r.c(null);
    }
}

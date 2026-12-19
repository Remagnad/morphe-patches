package le;

import android.graphics.Canvas;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.l0;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import gi.k;
import gl.t;
import ie.f0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.j;
import se.r;
import sf.g;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends l0 implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RecyclerView f16879j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final um.c f16880k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final um.c f16881l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f16882m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16883n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public t2 f16884o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j f16885p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final g f16886q;

    public c(RecyclerView recyclerView, f0 f0Var, f0 f0Var2) {
        k.m(recyclerView, "rv");
        this.f16879j = recyclerView;
        this.f16880k = f0Var;
        this.f16881l = f0Var2;
        this.f16882m = "VerticalItemTouchHelperCallback";
        this.f16883n = -1;
        this.f16885p = k.G(new hc.c(24, this));
        Object obj = EntryPoints.get(recyclerView.getContext().getApplicationContext(), re.c.class);
        k.l(obj, "get(\n            rv.cont…int::class.java\n        )");
        this.f16886q = (g) ((t) ((re.c) obj)).S0.get();
    }

    @Override // androidx.recyclerview.widget.l0
    public final void a(RecyclerView recyclerView, t2 t2Var) {
        k.m(recyclerView, "recyclerView");
        k.m(t2Var, "viewHolder");
        super.a(recyclerView, t2Var);
        this.f16883n = -1;
        this.f16884o = null;
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this.f16879j), null, null, new a(this, null), 3, null);
    }

    @Override // androidx.recyclerview.widget.l0
    public final int b(RecyclerView recyclerView, t2 t2Var) {
        k.m(recyclerView, "recyclerView");
        k.m(t2Var, "viewHolder");
        return 3084;
    }

    @Override // androidx.recyclerview.widget.l0
    public final float c(t2 t2Var) {
        return ((Boolean) this.f16881l.invoke(Integer.valueOf(t2Var.getBindingAdapterPosition()))).booleanValue() ? Float.MAX_VALUE : 0.5f;
    }

    @Override // androidx.recyclerview.widget.l0
    public final float d(float f10) {
        boolean zBooleanValue;
        t2 t2Var = this.f16884o;
        if (t2Var == null) {
            zBooleanValue = false;
        } else {
            zBooleanValue = ((Boolean) this.f16881l.invoke(Integer.valueOf(t2Var.getBindingAdapterPosition()))).booleanValue();
        }
        if (zBooleanValue) {
            return 0.0f;
        }
        return f10;
    }

    @Override // androidx.recyclerview.widget.l0
    public final boolean f() {
        return !((Boolean) this.f16886q.getValue()).booleanValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16882m;
    }

    @Override // androidx.recyclerview.widget.l0
    public final void h(Canvas canvas, RecyclerView recyclerView, t2 t2Var, float f10) {
        int iMin;
        k.m(canvas, "c");
        k.m(recyclerView, "recyclerView");
        k.m(t2Var, "viewHolder");
        View view = t2Var.itemView;
        k.l(view, "viewHolder.itemView");
        int childAdapterPosition = recyclerView.getChildAdapterPosition(view);
        if (childAdapterPosition != -1) {
            float interpolation = je.b.f15508k.getInterpolation(Math.min(Math.abs(f10 / view.getWidth()), 1.0f));
            int height = view.getHeight() + view.getContext().getResources().getDimensionPixelSize(R.dimen.vertical_list_page_spacing);
            int iMin2 = Math.min((int) (height * interpolation), height);
            k1 adapter = recyclerView.getAdapter();
            k.j(adapter);
            int itemCount = adapter.getItemCount() - 1;
            boolean z2 = this.f16883n + 1 == itemCount && childAdapterPosition == itemCount;
            boolean zCanScrollVertically = this.f16879j.canScrollVertically(1);
            if ((z2 || childAdapterPosition <= this.f16883n) && zCanScrollVertically) {
                int i6 = iMin2 * (-1);
                for (int i10 = 0; i10 < childAdapterPosition; i10++) {
                    t2 t2VarFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i10);
                    r rVar = t2VarFindViewHolderForAdapterPosition instanceof r ? (r) t2VarFindViewHolderForAdapterPosition : null;
                    if (rVar != null) {
                        rVar.itemView.setTranslationY(i6);
                        rVar.q(rVar.t());
                    }
                }
            } else if (childAdapterPosition != itemCount && ((childAdapterPosition != 0 || this.f16883n != 0 || !zCanScrollVertically) && (iMin = Math.min(childAdapterPosition + 1, itemCount)) <= itemCount)) {
                while (true) {
                    t2 t2VarFindViewHolderForAdapterPosition2 = recyclerView.findViewHolderForAdapterPosition(iMin);
                    r rVar2 = t2VarFindViewHolderForAdapterPosition2 instanceof r ? (r) t2VarFindViewHolderForAdapterPosition2 : null;
                    if (rVar2 != null) {
                        rVar2.itemView.setTranslationY(iMin2);
                        rVar2.q(rVar2.t());
                    }
                    if (iMin == itemCount) {
                        break;
                    } else {
                        iMin++;
                    }
                }
            }
        }
        t2Var.itemView.setAlpha(1 - Math.min(Math.abs(f10 / t2Var.itemView.getWidth()), 1.0f));
    }

    @Override // androidx.recyclerview.widget.l0
    public final void i(RecyclerView recyclerView, t2 t2Var, t2 t2Var2) {
        k.m(recyclerView, "recyclerView");
        k.m(t2Var, "viewHolder");
    }

    @Override // androidx.recyclerview.widget.l0
    public final void j(t2 t2Var, int i6) {
        int i10 = this.f16883n;
        RecyclerView recyclerView = this.f16879j;
        if (i10 == -1) {
            int bottom = recyclerView.getBottom();
            ViewGroup.LayoutParams layoutParams = recyclerView.getLayoutParams();
            ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
            int i11 = bottom - (marginLayoutParams != null ? marginLayoutParams.bottomMargin : 0);
            View childAt = recyclerView.getChildAt(0);
            int i12 = Integer.MAX_VALUE;
            for (View view : k9.a.B(recyclerView)) {
                int dimensionPixelSize = i11 - (recyclerView.getContext().getResources().getDimensionPixelSize(R.dimen.vertical_list_page_spacing) + view.getBottom());
                if (1 <= dimensionPixelSize && dimensionPixelSize < i12) {
                    childAt = view;
                    i12 = dimensionPixelSize;
                }
            }
            this.f16883n = (Math.min(((RecentStyler) this.f16885p.getValue()).getRecent().getValue().getBottomTaskCount(), recyclerView.getChildCount()) + recyclerView.getChildAdapterPosition(childAt)) - 1;
        }
        this.f16884o = t2Var;
        if (i6 == 1) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(recyclerView), null, null, new b(this, null), 3, null);
        }
    }

    @Override // androidx.recyclerview.widget.l0
    public final void k(t2 t2Var) {
        View view;
        k.m(t2Var, "viewHolder");
        this.f16880k.invoke(Integer.valueOf(t2Var.getBindingAdapterPosition()));
        RecyclerView recyclerView = this.f16879j;
        k1 adapter = recyclerView.getAdapter();
        Integer numValueOf = adapter != null ? Integer.valueOf(adapter.getItemCount()) : null;
        k.j(numValueOf);
        int iIntValue = numValueOf.intValue() - 1;
        if (iIntValue < 0) {
            return;
        }
        int i6 = 0;
        while (true) {
            t2 t2VarFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(i6);
            if (t2VarFindViewHolderForAdapterPosition != null && (view = t2VarFindViewHolderForAdapterPosition.itemView) != null) {
                view.setAlpha(1.0f);
                view.setTranslationY(0.0f);
            }
            if (i6 == iIntValue) {
                return;
            } else {
                i6++;
            }
        }
    }
}

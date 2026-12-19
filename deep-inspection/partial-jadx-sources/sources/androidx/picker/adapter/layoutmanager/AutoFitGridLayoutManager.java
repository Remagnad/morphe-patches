package androidx.picker.adapter.layoutmanager;

import android.content.Context;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.f2;
import androidx.recyclerview.widget.p2;
import com.sec.android.app.launcher.R;
import gi.k;
import i4.e;
import java.util.WeakHashMap;
import x1.a;
import x1.b;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class AutoFitGridLayoutManager extends GridLayoutManager implements a {
    public final String T;
    public int U;
    public final int V;
    public final int W;
    public boolean X;
    public boolean Y;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AutoFitGridLayoutManager(Context context) {
        super(1);
        k.m(context, "context");
        this.T = "AutoFitGridLayoutManager";
        this.V = context.getResources().getDimensionPixelOffset(R.dimen.picker_app_grid_item_view_item_width_land);
        this.W = context.getResources().getDimensionPixelOffset(R.dimen.picker_app_selected_layout_horizontal_interval);
        this.Y = true;
    }

    @Override // x1.a
    public final String getLogTag() {
        return this.T;
    }

    @Override // androidx.recyclerview.widget.GridLayoutManager, androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final void j0(f2 f2Var, p2 p2Var) {
        int iF;
        int iE;
        if (!this.X) {
            int i6 = this.U;
            int i10 = this.f3516t;
            int i11 = this.V;
            if (i6 != i10 || (this.Y && i11 > 0)) {
                RecyclerView recyclerView = this.f3504h;
                if (recyclerView != null) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    iF = l0.f(recyclerView);
                } else {
                    iF = 0;
                }
                int i12 = i10 - iF;
                RecyclerView recyclerView2 = this.f3504h;
                if (recyclerView2 != null) {
                    WeakHashMap weakHashMap2 = y0.f25901a;
                    iE = l0.e(recyclerView2);
                } else {
                    iE = 0;
                }
                int i13 = i12 - iE;
                int i14 = this.W;
                int i15 = (i13 + i14) / (i11 + i14);
                if (1 >= i15) {
                    i15 = 1;
                }
                StringBuilder sb2 = new StringBuilder("onLayoutChildren ");
                e.u(sb2, this.M, " -> ", i15, ", availableWidth=");
                sb2.append(i13);
                b.a(this, sb2.toString());
                w1(i15);
                this.Y = false;
                this.U = this.f3516t;
            }
        }
        super.j0(f2Var, p2Var);
    }
}

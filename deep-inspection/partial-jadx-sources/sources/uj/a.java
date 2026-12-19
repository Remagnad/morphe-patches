package uj;

import android.content.Context;
import android.graphics.Canvas;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.l0;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.cocktailsettings.ReorderPanels;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import gi.k;
import hk.y;
import qj.l;
import tj.d;
import tj.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends l0 {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final d f24133j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f24134k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Context f24135l;

    public a(Context context, d dVar) {
        this.f24133j = dVar;
        this.f24135l = context;
        this.f24134k = (int) (((double) context.getResources().getDimensionPixelSize(R.dimen.settings_wide_panel_reorder_list_start_margin)) * 1.5d);
    }

    @Override // androidx.recyclerview.widget.l0
    public final int b(RecyclerView recyclerView, t2 t2Var) {
        return 3145776;
    }

    @Override // androidx.recyclerview.widget.l0
    public final void g(Canvas canvas, RecyclerView recyclerView, t2 t2Var, float f10, float f11, int i6, boolean z2) {
        boolean z3 = true;
        int i10 = y.m(this.f24135l) ? -1 : 1;
        t2 t2VarFindViewHolderForAdapterPosition = recyclerView.findViewHolderForAdapterPosition(t2Var.getBindingAdapterPosition() - i10);
        t2 t2VarFindViewHolderForAdapterPosition2 = recyclerView.findViewHolderForAdapterPosition(t2Var.getBindingAdapterPosition() + i10);
        boolean z9 = f10 < 0.0f;
        boolean z10 = f10 > 0.0f;
        if ((!z9 || t2VarFindViewHolderForAdapterPosition != null) && (!z10 || t2VarFindViewHolderForAdapterPosition2 != null)) {
            z3 = false;
        }
        if (z3) {
            float fAbs = Math.abs(f10);
            int i11 = this.f24134k;
            if (fAbs > i11) {
                f10 = z9 ? -i11 : i11;
            }
        }
        super.g(canvas, recyclerView, t2Var, f10, f11, i6, z2);
    }

    @Override // androidx.recyclerview.widget.l0
    public final void i(RecyclerView recyclerView, t2 t2Var, t2 t2Var2) {
        d dVar = this.f24133j;
        if (dVar != null) {
            int adapterPosition = t2Var.getAdapterPosition();
            int adapterPosition2 = t2Var2.getAdapterPosition();
            dVar.a(adapterPosition, adapterPosition2);
            dVar.notifyItemMoved(adapterPosition, adapterPosition2);
        }
    }

    @Override // androidx.recyclerview.widget.l0
    public final void j(t2 t2Var, int i6) {
        d dVar = this.f24133j;
        if (dVar == null) {
            return;
        }
        if (i6 != 0) {
            if (i6 == 2 && (t2Var instanceof e)) {
                e eVar = (e) t2Var;
                eVar.f23252j.setVisibility(0);
                eVar.f23253k.setVisibility(0);
                return;
            }
            return;
        }
        for (e eVar2 : dVar.f23248l) {
            if (eVar2 != null) {
                eVar2.f23252j.setVisibility(8);
                eVar2.f23253k.setVisibility(8);
            }
        }
        ReorderPanels reorderPanels = ((l) dVar.f23246j).f20957a;
        reorderPanels.f7916i.sendEmptyMessage(1);
        k.O(reorderPanels.getBaseContext(), SALoggingId.EdgePanelsReorder.SCREEN_ID, SALoggingId.EdgePanelsReorder.REORDER);
    }

    @Override // androidx.recyclerview.widget.l0
    public final void k(t2 t2Var) {
    }
}

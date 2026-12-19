package androidx.picker.widget;

import android.content.Context;
import android.util.AttributeSet;
import androidx.picker.adapter.layoutmanager.AutoFitGridLayoutManager;
import androidx.recyclerview.widget.GridLayoutManager;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class SeslAppPickerGridView extends u {
    public SeslAppPickerGridView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    @Override // androidx.picker.widget.u
    public final t1.c f() {
        t1.f fVar = new t1.f(this.f2770h);
        fVar.setHasStableIds(true);
        return fVar;
    }

    @Override // androidx.picker.widget.u
    public final androidx.recyclerview.widget.x1 g() {
        AutoFitGridLayoutManager autoFitGridLayoutManager = new AutoFitGridLayoutManager(this.f2770h);
        autoFitGridLayoutManager.R = new c(this, autoFitGridLayoutManager, 0);
        return autoFitGridLayoutManager;
    }

    @Override // androidx.picker.widget.u, x1.a
    public String getLogTag() {
        return "SeslAppPickerGridView";
    }

    @Override // androidx.picker.widget.u
    public final void i(int i6, t1.h hVar) {
        while (true) {
            int i10 = 0;
            if (getItemDecorationCount() <= 0) {
                addItemDecoration(new c2.d(this.f2770h, this.f2771i));
                addItemDecoration(new c2.a(getContext().getResources().getDimensionPixelOffset(R.dimen.picker_app_grid_item_interval_spacing), i10));
                return;
            }
            removeItemDecorationAt(0);
        }
    }

    public void setGridSpanCount(int i6) {
        androidx.recyclerview.widget.x1 layoutManager = getLayoutManager();
        if (layoutManager instanceof GridLayoutManager) {
            GridLayoutManager gridLayoutManager = (GridLayoutManager) layoutManager;
            if (gridLayoutManager.M == i6) {
                return;
            }
            int i10 = 1;
            if (layoutManager instanceof AutoFitGridLayoutManager) {
                AutoFitGridLayoutManager autoFitGridLayoutManager = (AutoFitGridLayoutManager) layoutManager;
                x1.b.a(autoFitGridLayoutManager, "setSpanCount " + autoFitGridLayoutManager.M + " -> " + i6);
                autoFitGridLayoutManager.X = true;
                autoFitGridLayoutManager.w1(i6);
            } else {
                gridLayoutManager.w1(i6);
            }
            gridLayoutManager.R = new c(this, gridLayoutManager, i10);
            t1.h hVar = this.f2769e;
            if (hVar != null) {
                hVar.notifyDataSetChanged();
            }
        }
    }

    public SeslAppPickerGridView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet);
        int dimensionPixelOffset = getContext().getResources().getDimensionPixelOffset(R.dimen.picker_app_grid_item_interval_spacing) / 2;
        setPadding(0, dimensionPixelOffset, 0, dimensionPixelOffset);
        setClipToPadding(false);
        this.f2774l = 1;
        h();
    }
}

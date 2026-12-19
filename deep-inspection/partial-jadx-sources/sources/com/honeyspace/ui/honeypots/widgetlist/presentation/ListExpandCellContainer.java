package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import gf.f;
import gi.k;
import java.util.ArrayList;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ListExpandCellContainer extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f7392e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ListExpandCellContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    private final void setSize(Drawable drawable) {
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.widget_cell_shortcut_size);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, Bitmap.Config.ARGB_8888);
        drawable.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
        drawable.draw(new Canvas(bitmapCreateBitmap));
    }

    public final void a(ShortcutData shortcutData, f fVar, a aVar, WidgetListViewModel widgetListViewModel, WidgetExpandViewModel widgetExpandViewModel) {
        k.m(fVar, "bindingPool");
        k.m(aVar, "addButtonSupplier");
        this.f7392e++;
        ef.k kVarB = b(fVar);
        kVarB.f(widgetListViewModel);
        kVarB.e(widgetExpandViewModel);
        kVarB.d(shortcutData);
        Drawable drawable = shortcutData.getDrawable();
        if (drawable != null) {
            setSize(drawable);
        }
        ListExpandCell listExpandCell = kVarB.f9783e;
        listExpandCell.setAddButtonSupplier(aVar);
        listExpandCell.a(shortcutData, true);
    }

    public final ef.k b(f fVar) {
        ef.k kVar;
        if (fVar != null) {
            int i6 = fVar.f12152e;
            ArrayList arrayList = fVar.f12151d;
            if (i6 < arrayList.size()) {
                int i10 = fVar.f12152e;
                fVar.f12152e = i10 + 1;
                Object obj = arrayList.get(i10);
                k.l(obj, "pool[getSize++]");
                kVar = (ef.k) obj;
            } else {
                int size = arrayList.size();
                LayoutInflater layoutInflater = fVar.f12149b;
                int i11 = fVar.f12148a;
                if (size < i11) {
                    int i12 = ef.k.f9782p;
                    ef.k kVar2 = (ef.k) ViewDataBinding.inflateInternal(layoutInflater, R.layout.list_expand_cell, null, false, DataBindingUtil.getDefaultComponent());
                    k.l(kVar2, "inflate(inflate, null, false)");
                    if (arrayList.size() < i11) {
                        arrayList.add(kVar2);
                    }
                    int i13 = fVar.f12152e;
                    fVar.f12152e = i13 + 1;
                    Object obj2 = arrayList.get(i13);
                    k.l(obj2, "pool[getSize++]");
                    kVar = (ef.k) obj2;
                } else {
                    int i14 = ef.k.f9782p;
                    kVar = (ef.k) ViewDataBinding.inflateInternal(layoutInflater, R.layout.list_expand_cell, null, false, DataBindingUtil.getDefaultComponent());
                    k.l(kVar, "inflate(inflate, null, false)");
                }
            }
        } else {
            LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
            int i15 = ef.k.f9782p;
            kVar = (ef.k) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.list_expand_cell, null, false, DataBindingUtil.getDefaultComponent());
            k.l(kVar, "inflate(\n            Lay…          false\n        )");
        }
        View view = kVar.f9783e;
        k.l(view, "binding.expandCell");
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1);
        layoutParams.weight = 1.0f;
        addView(view, layoutParams);
        return kVar;
    }

    public final int getRowCount() {
        return this.f7392e;
    }

    public final void setRowCount(int i6) {
        this.f7392e = i6;
    }
}

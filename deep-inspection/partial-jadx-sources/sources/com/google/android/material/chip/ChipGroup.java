package com.google.android.material.chip;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.recyclerview.widget.y0;
import com.sec.android.app.launcher.R;
import j4.c;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;
import m6.g;
import m6.h;
import m6.i;
import r6.a;
import r6.f;
import y0.k0;

/* JADX INFO: loaded from: classes.dex */
public class ChipGroup extends f {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5097k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f5098l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public h f5099m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final a f5100n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f5101o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final i f5102p;

    public ChipGroup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    private int getVisibleChipCount() {
        int i6 = 0;
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            if (getChildAt(i10) instanceof Chip) {
                if (getChildAt(i10).getVisibility() == 0) {
                    i6++;
                }
            }
        }
        return i6;
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return super.checkLayoutParams(layoutParams) && (layoutParams instanceof m6.f);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new m6.f();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new m6.f(getContext(), attributeSet);
    }

    public int getCheckedChipId() {
        return this.f5100n.c();
    }

    public List<Integer> getCheckedChipIds() {
        return this.f5100n.b(this);
    }

    public int getChipSpacingHorizontal() {
        return this.f5097k;
    }

    public int getChipSpacingVertical() {
        return this.f5098l;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        int i6 = this.f5101o;
        if (i6 != -1) {
            a aVar = this.f5100n;
            r6.i iVar = (r6.i) aVar.f21237a.get(Integer.valueOf(i6));
            if (iVar != null && aVar.a(iVar)) {
                aVar.d();
            }
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) y0.b(getRowCount(), this.f21288i ? getVisibleChipCount() : -1, this.f5100n.f21240d ? 1 : 2).f3551e);
    }

    public void setChipSpacing(int i6) {
        setChipSpacingHorizontal(i6);
        setChipSpacingVertical(i6);
    }

    public void setChipSpacingHorizontal(int i6) {
        if (this.f5097k != i6) {
            this.f5097k = i6;
            setItemSpacing(i6);
            requestLayout();
        }
    }

    public void setChipSpacingHorizontalResource(int i6) {
        setChipSpacingHorizontal(getResources().getDimensionPixelOffset(i6));
    }

    public void setChipSpacingResource(int i6) {
        setChipSpacing(getResources().getDimensionPixelOffset(i6));
    }

    public void setChipSpacingVertical(int i6) {
        if (this.f5098l != i6) {
            this.f5098l = i6;
            setLineSpacing(i6);
            requestLayout();
        }
    }

    public void setChipSpacingVerticalResource(int i6) {
        setChipSpacingVertical(getResources().getDimensionPixelOffset(i6));
    }

    @Deprecated
    public void setDividerDrawableHorizontal(Drawable drawable) {
        throw new UnsupportedOperationException("Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @Deprecated
    public void setDividerDrawableVertical(Drawable drawable) {
        throw new UnsupportedOperationException("Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @Deprecated
    public void setFlexWrap(int i6) {
        throw new UnsupportedOperationException("Changing flex wrap not allowed. ChipGroup exposes a singleLine attribute instead.");
    }

    @Deprecated
    public void setOnCheckedChangeListener(g gVar) {
        if (gVar == null) {
            setOnCheckedStateChangeListener(null);
        } else {
            setOnCheckedStateChangeListener(new n(this, gVar, 19));
        }
    }

    public void setOnCheckedStateChangeListener(h hVar) {
        this.f5099m = hVar;
    }

    @Override // android.view.ViewGroup
    public void setOnHierarchyChangeListener(ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener) {
        this.f5102p.f17514a = onHierarchyChangeListener;
    }

    public void setSelectionRequired(boolean z2) {
        this.f5100n.f21241e = z2;
    }

    @Deprecated
    public void setShowDividerHorizontal(int i6) {
        throw new UnsupportedOperationException("Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @Deprecated
    public void setShowDividerVertical(int i6) {
        throw new UnsupportedOperationException("Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing.");
    }

    @Override // r6.f
    public void setSingleLine(boolean z2) {
        super.setSingleLine(z2);
    }

    public void setSingleSelection(boolean z2) {
        a aVar = this.f5100n;
        if (aVar.f21240d != z2) {
            aVar.f21240d = z2;
            boolean z3 = !aVar.f21238b.isEmpty();
            Iterator it = aVar.f21237a.values().iterator();
            while (it.hasNext()) {
                aVar.e((r6.i) it.next(), false);
            }
            if (z3) {
                aVar.d();
            }
        }
    }

    public ChipGroup(Context context, AttributeSet attributeSet, int i6) {
        super(k9.a.x0(context, attributeSet, R.attr.chipGroupStyle, 2132018620), attributeSet);
        a aVar = new a();
        this.f5100n = aVar;
        i iVar = new i(this);
        this.f5102p = iVar;
        TypedArray typedArrayC0 = tm.a.c0(getContext(), attributeSet, d6.a.f8340f, R.attr.chipGroupStyle, 2132018620, new int[0]);
        int dimensionPixelOffset = typedArrayC0.getDimensionPixelOffset(1, 0);
        setChipSpacingHorizontal(typedArrayC0.getDimensionPixelOffset(2, dimensionPixelOffset));
        setChipSpacingVertical(typedArrayC0.getDimensionPixelOffset(3, dimensionPixelOffset));
        setSingleLine(typedArrayC0.getBoolean(5, false));
        setSingleSelection(typedArrayC0.getBoolean(6, false));
        setSelectionRequired(typedArrayC0.getBoolean(4, false));
        this.f5101o = typedArrayC0.getResourceId(0, -1);
        typedArrayC0.recycle();
        aVar.f21239c = new c(27, this);
        super.setOnHierarchyChangeListener(iVar);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        k0.s(this, 1);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new m6.f(layoutParams);
    }

    public void setSingleLine(int i6) {
        setSingleLine(getResources().getBoolean(i6));
    }

    public void setSingleSelection(int i6) {
        setSingleSelection(getResources().getBoolean(i6));
    }
}

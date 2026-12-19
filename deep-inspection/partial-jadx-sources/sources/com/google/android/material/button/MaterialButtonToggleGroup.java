package com.google.android.material.button;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;
import com.google.android.material.timepicker.t;
import com.sec.android.app.launcher.R;
import e0.g;
import f.u0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.WeakHashMap;
import k6.d;
import k6.e;
import k9.a;
import s2.a0;
import w6.k;
import y0.j;
import y0.k0;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class MaterialButtonToggleGroup extends LinearLayout {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f5071q = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f5072e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final u0 f5073h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinkedHashSet f5074i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final g f5075j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer[] f5076k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f5077l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f5078m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f5079n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f5080o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public HashSet f5081p;

    public MaterialButtonToggleGroup(Context context, AttributeSet attributeSet) {
        super(a.x0(context, attributeSet, R.attr.materialButtonToggleGroupStyle, 2132018634), attributeSet, R.attr.materialButtonToggleGroupStyle);
        this.f5072e = new ArrayList();
        this.f5073h = new u0(this);
        this.f5074i = new LinkedHashSet();
        this.f5075j = new g(3, this);
        this.f5077l = false;
        this.f5081p = new HashSet();
        TypedArray typedArrayC0 = tm.a.c0(getContext(), attributeSet, d6.a.f8352r, R.attr.materialButtonToggleGroupStyle, 2132018634, new int[0]);
        setSingleSelection(typedArrayC0.getBoolean(2, false));
        this.f5080o = typedArrayC0.getResourceId(0, -1);
        this.f5079n = typedArrayC0.getBoolean(1, false);
        setChildrenDrawingOrderEnabled(true);
        typedArrayC0.recycle();
        WeakHashMap weakHashMap = y0.f25901a;
        k0.s(this, 1);
    }

    private int getFirstVisibleChildIndex() {
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            if (d(i6)) {
                return i6;
            }
        }
        return -1;
    }

    private int getLastVisibleChildIndex() {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            if (d(childCount)) {
                return childCount;
            }
        }
        return -1;
    }

    private int getVisibleButtonCount() {
        int i6 = 0;
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            if ((getChildAt(i10) instanceof MaterialButton) && d(i10)) {
                i6++;
            }
        }
        return i6;
    }

    private void setGeneratedIdIfNeeded(MaterialButton materialButton) {
        if (materialButton.getId() == -1) {
            WeakHashMap weakHashMap = y0.f25901a;
            materialButton.setId(l0.a());
        }
    }

    private void setupButtonChild(MaterialButton materialButton) {
        materialButton.setMaxLines(1);
        materialButton.setEllipsize(TextUtils.TruncateAt.END);
        materialButton.setCheckable(true);
        materialButton.setOnPressedChangeListenerInternal(this.f5073h);
        materialButton.setShouldDrawSurfaceColorStroke(true);
    }

    public final void a() {
        int firstVisibleChildIndex = getFirstVisibleChildIndex();
        if (firstVisibleChildIndex == -1) {
            return;
        }
        for (int i6 = firstVisibleChildIndex + 1; i6 < getChildCount(); i6++) {
            MaterialButton materialButtonC = c(i6);
            int iMin = Math.min(materialButtonC.getStrokeWidth(), c(i6 - 1).getStrokeWidth());
            ViewGroup.LayoutParams layoutParams = materialButtonC.getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = layoutParams instanceof LinearLayout.LayoutParams ? (LinearLayout.LayoutParams) layoutParams : new LinearLayout.LayoutParams(layoutParams.width, layoutParams.height);
            if (getOrientation() == 0) {
                j.g(layoutParams2, 0);
                j.h(layoutParams2, -iMin);
                layoutParams2.topMargin = 0;
            } else {
                layoutParams2.bottomMargin = 0;
                layoutParams2.topMargin = -iMin;
                j.h(layoutParams2, 0);
            }
            materialButtonC.setLayoutParams(layoutParams2);
        }
        if (getChildCount() == 0 || firstVisibleChildIndex == -1) {
            return;
        }
        LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) c(firstVisibleChildIndex).getLayoutParams();
        if (getOrientation() == 1) {
            layoutParams3.topMargin = 0;
            layoutParams3.bottomMargin = 0;
        } else {
            j.g(layoutParams3, 0);
            j.h(layoutParams3, 0);
            layoutParams3.leftMargin = 0;
            layoutParams3.rightMargin = 0;
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        if (!(view instanceof MaterialButton)) {
            Log.e("MaterialButtonToggleGroup", "Child views must be of type MaterialButton.");
            return;
        }
        super.addView(view, i6, layoutParams);
        MaterialButton materialButton = (MaterialButton) view;
        setGeneratedIdIfNeeded(materialButton);
        setupButtonChild(materialButton);
        b(materialButton.getId(), materialButton.isChecked());
        k shapeAppearanceModel = materialButton.getShapeAppearanceModel();
        this.f5072e.add(new d(shapeAppearanceModel.f24730e, shapeAppearanceModel.f24733h, shapeAppearanceModel.f24731f, shapeAppearanceModel.f24732g));
        y0.j(materialButton, new a0(3, this));
    }

    public final void b(int i6, boolean z2) {
        if (i6 == -1) {
            Log.e("MaterialButtonToggleGroup", "Button ID is not valid: " + i6);
            return;
        }
        HashSet hashSet = new HashSet(this.f5081p);
        if (z2 && !hashSet.contains(Integer.valueOf(i6))) {
            if (this.f5078m && !hashSet.isEmpty()) {
                hashSet.clear();
            }
            hashSet.add(Integer.valueOf(i6));
        } else {
            if (z2 || !hashSet.contains(Integer.valueOf(i6))) {
                return;
            }
            if (!this.f5079n || hashSet.size() > 1) {
                hashSet.remove(Integer.valueOf(i6));
            }
        }
        e(hashSet);
    }

    public final MaterialButton c(int i6) {
        return (MaterialButton) getChildAt(i6);
    }

    public final boolean d(int i6) {
        return getChildAt(i6).getVisibility() != 8;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        TreeMap treeMap = new TreeMap(this.f5075j);
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            treeMap.put(c(i6), Integer.valueOf(i6));
        }
        this.f5076k = (Integer[]) treeMap.values().toArray(new Integer[0]);
        super.dispatchDraw(canvas);
    }

    public final void e(Set set) {
        HashSet hashSet = this.f5081p;
        this.f5081p = new HashSet(set);
        for (int i6 = 0; i6 < getChildCount(); i6++) {
            int id2 = c(i6).getId();
            boolean zContains = set.contains(Integer.valueOf(id2));
            View viewFindViewById = findViewById(id2);
            if (viewFindViewById instanceof MaterialButton) {
                this.f5077l = true;
                ((MaterialButton) viewFindViewById).setChecked(zContains);
                this.f5077l = false;
            }
            if (hashSet.contains(Integer.valueOf(id2)) != set.contains(Integer.valueOf(id2))) {
                boolean zContains2 = set.contains(Integer.valueOf(id2));
                Iterator it = this.f5074i.iterator();
                while (it.hasNext()) {
                    ((t) ((e) it.next())).a(id2, zContains2);
                }
            }
        }
        invalidate();
    }

    public final void f() {
        d dVar;
        int childCount = getChildCount();
        int firstVisibleChildIndex = getFirstVisibleChildIndex();
        int lastVisibleChildIndex = getLastVisibleChildIndex();
        for (int i6 = 0; i6 < childCount; i6++) {
            MaterialButton materialButtonC = c(i6);
            if (materialButtonC.getVisibility() != 8) {
                k shapeAppearanceModel = materialButtonC.getShapeAppearanceModel();
                shapeAppearanceModel.getClass();
                w8.d dVar2 = new w8.d(shapeAppearanceModel);
                d dVar3 = (d) this.f5072e.get(i6);
                if (firstVisibleChildIndex != lastVisibleChildIndex) {
                    boolean z2 = getOrientation() == 0;
                    w6.a aVar = d.f16159e;
                    if (i6 == firstVisibleChildIndex) {
                        dVar = z2 ? a.Y(this) ? new d(aVar, aVar, dVar3.f16161b, dVar3.f16162c) : new d(dVar3.f16160a, dVar3.f16163d, aVar, aVar) : new d(dVar3.f16160a, aVar, dVar3.f16161b, aVar);
                    } else if (i6 != lastVisibleChildIndex) {
                        dVar3 = null;
                    } else if (z2) {
                        dVar = a.Y(this) ? new d(dVar3.f16160a, dVar3.f16163d, aVar, aVar) : new d(aVar, aVar, dVar3.f16161b, dVar3.f16162c);
                    } else {
                        dVar = new d(aVar, dVar3.f16163d, aVar, dVar3.f16162c);
                    }
                    dVar3 = dVar;
                }
                if (dVar3 == null) {
                    dVar2.f24830e = new w6.a(0.0f);
                    dVar2.f24831f = new w6.a(0.0f);
                    dVar2.f24832g = new w6.a(0.0f);
                    dVar2.f24833h = new w6.a(0.0f);
                } else {
                    dVar2.f24830e = dVar3.f16160a;
                    dVar2.f24833h = dVar3.f16163d;
                    dVar2.f24831f = dVar3.f16161b;
                    dVar2.f24832g = dVar3.f16162c;
                }
                materialButtonC.setShapeAppearanceModel(new k(dVar2));
            }
        }
    }

    public int getCheckedButtonId() {
        if (!this.f5078m || this.f5081p.isEmpty()) {
            return -1;
        }
        return ((Integer) this.f5081p.iterator().next()).intValue();
    }

    public List<Integer> getCheckedButtonIds() {
        ArrayList arrayList = new ArrayList();
        for (int i6 = 0; i6 < getChildCount(); i6++) {
            int id2 = c(i6).getId();
            if (this.f5081p.contains(Integer.valueOf(id2))) {
                arrayList.add(Integer.valueOf(id2));
            }
        }
        return arrayList;
    }

    @Override // android.view.ViewGroup
    public final int getChildDrawingOrder(int i6, int i10) {
        Integer[] numArr = this.f5076k;
        if (numArr != null && i10 < numArr.length) {
            return numArr[i10].intValue();
        }
        Log.w("MaterialButtonToggleGroup", "Child order wasn't updated");
        return i10;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        int i6 = this.f5080o;
        if (i6 != -1) {
            e(Collections.singleton(Integer.valueOf(i6)));
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) androidx.recyclerview.widget.y0.b(1, getVisibleButtonCount(), this.f5078m ? 1 : 2).f3551e);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        f();
        a();
        super.onMeasure(i6, i10);
    }

    @Override // android.view.ViewGroup
    public final void onViewRemoved(View view) {
        super.onViewRemoved(view);
        if (view instanceof MaterialButton) {
            ((MaterialButton) view).setOnPressedChangeListenerInternal(null);
        }
        int iIndexOfChild = indexOfChild(view);
        if (iIndexOfChild >= 0) {
            this.f5072e.remove(iIndexOfChild);
        }
        f();
        a();
    }

    public void setSelectionRequired(boolean z2) {
        this.f5079n = z2;
    }

    public void setSingleSelection(boolean z2) {
        if (this.f5078m != z2) {
            this.f5078m = z2;
            e(new HashSet());
        }
    }

    public void setSingleSelection(int i6) {
        setSingleSelection(getResources().getBoolean(i6));
    }
}

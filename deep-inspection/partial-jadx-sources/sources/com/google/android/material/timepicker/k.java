package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.sec.android.app.launcher.R;
import java.util.HashMap;
import java.util.WeakHashMap;
import y0.k0;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class k extends ConstraintLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f5396e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5397h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public w6.h f5398i;

    /* JADX WARN: Type inference failed for: r7v2, types: [com.google.android.material.timepicker.j] */
    public k(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.materialClockStyle);
        LayoutInflater.from(context).inflate(R.layout.material_radial_view_group, this);
        w6.h hVar = new w6.h();
        this.f5398i = hVar;
        w6.i iVar = new w6.i(0.5f);
        w6.k kVar = hVar.f24705e.f24684a;
        kVar.getClass();
        w8.d dVar = new w8.d(kVar);
        dVar.f24830e = iVar;
        dVar.f24831f = iVar;
        dVar.f24832g = iVar;
        dVar.f24833h = iVar;
        hVar.setShapeAppearanceModel(new w6.k(dVar));
        this.f5398i.k(ColorStateList.valueOf(-1));
        w6.h hVar2 = this.f5398i;
        WeakHashMap weakHashMap = y0.f25901a;
        k0.q(this, hVar2);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.A, R.attr.materialClockStyle, 0);
        this.f5397h = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        this.f5396e = new Runnable() { // from class: com.google.android.material.timepicker.j
            @Override // java.lang.Runnable
            public final void run() {
                this.f5395e.j();
            }
        };
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, i6, layoutParams);
        if (view.getId() == -1) {
            WeakHashMap weakHashMap = y0.f25901a;
            view.setId(l0.a());
        }
        Handler handler = getHandler();
        if (handler != null) {
            j jVar = this.f5396e;
            handler.removeCallbacks(jVar);
            handler.post(jVar);
        }
    }

    public final void j() {
        int childCount = getChildCount();
        int i6 = 1;
        for (int i10 = 0; i10 < childCount; i10++) {
            if ("skip".equals(getChildAt(i10).getTag())) {
                i6++;
            }
        }
        androidx.constraintlayout.widget.o oVar = new androidx.constraintlayout.widget.o();
        oVar.d(this);
        float f10 = 0.0f;
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getId() != R.id.circle_center && !"skip".equals(childAt.getTag())) {
                int id2 = childAt.getId();
                int i12 = this.f5397h;
                HashMap map = oVar.f1634c;
                if (!map.containsKey(Integer.valueOf(id2))) {
                    map.put(Integer.valueOf(id2), new androidx.constraintlayout.widget.j());
                }
                androidx.constraintlayout.widget.k kVar = ((androidx.constraintlayout.widget.j) map.get(Integer.valueOf(id2))).f1558d;
                kVar.f1600z = R.id.circle_center;
                kVar.A = i12;
                kVar.B = f10;
                f10 = (360.0f / (childCount - i6)) + f10;
            }
        }
        oVar.a(this);
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        j();
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup
    public final void onViewRemoved(View view) {
        super.onViewRemoved(view);
        Handler handler = getHandler();
        if (handler != null) {
            j jVar = this.f5396e;
            handler.removeCallbacks(jVar);
            handler.post(jVar);
        }
    }

    @Override // android.view.View
    public final void setBackgroundColor(int i6) {
        this.f5398i.k(ColorStateList.valueOf(i6));
    }
}

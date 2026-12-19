package com.google.android.material.transformation;

import android.content.Context;
import android.support.v4.media.e;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.sec.android.app.launcher.R;
import e6.c;
import java.util.HashMap;
import java.util.WeakHashMap;
import k0.f;
import qh.a;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class FabTransformationSheetBehavior extends FabTransformationBehavior {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public HashMap f5449i;

    public FabTransformationSheetBehavior() {
    }

    @Override // com.google.android.material.transformation.FabTransformationBehavior
    public final n A(Context context, boolean z2) {
        int i6 = z2 ? R.animator.mtrl_fab_transformation_sheet_expand_spec : R.animator.mtrl_fab_transformation_sheet_collapse_spec;
        n nVar = new n(22, (e) null);
        nVar.f587h = c.b(context, i6);
        nVar.f588i = new a();
        return nVar;
    }

    @Override // com.google.android.material.transformation.ExpandableTransformationBehavior, com.google.android.material.transformation.ExpandableBehavior
    public final void t(View view, View view2, boolean z2, boolean z3) {
        ViewParent parent = view2.getParent();
        if (parent instanceof CoordinatorLayout) {
            CoordinatorLayout coordinatorLayout = (CoordinatorLayout) parent;
            int childCount = coordinatorLayout.getChildCount();
            if (z2) {
                this.f5449i = new HashMap(childCount);
            }
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = coordinatorLayout.getChildAt(i6);
                boolean z9 = (childAt.getLayoutParams() instanceof f) && (((f) childAt.getLayoutParams()).f15998a instanceof FabTransformationScrimBehavior);
                if (childAt != view2 && !z9) {
                    if (z2) {
                        this.f5449i.put(childAt, Integer.valueOf(childAt.getImportantForAccessibility()));
                        WeakHashMap weakHashMap = y0.f25901a;
                        k0.s(childAt, 4);
                    } else {
                        HashMap map = this.f5449i;
                        if (map != null && map.containsKey(childAt)) {
                            int iIntValue = ((Integer) this.f5449i.get(childAt)).intValue();
                            WeakHashMap weakHashMap2 = y0.f25901a;
                            k0.s(childAt, iIntValue);
                        }
                    }
                }
            }
            if (!z2) {
                this.f5449i = null;
            }
        }
        super.t(view, view2, z2, z3);
    }

    public FabTransformationSheetBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }
}

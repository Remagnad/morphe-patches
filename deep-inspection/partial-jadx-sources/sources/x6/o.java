package x6;

import android.content.Context;
import android.content.res.TypedArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class o extends m {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final int[] f25215v = {R.attr.snackbarButtonStyle, R.attr.snackbarTextViewStyle};
    public static boolean w = false;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final AccessibilityManager f25216t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f25217u;

    public o(Context context, ViewGroup viewGroup, SnackbarContentLayout snackbarContentLayout, SnackbarContentLayout snackbarContentLayout2) {
        super(context, viewGroup, snackbarContentLayout, snackbarContentLayout2);
        this.f25216t = (AccessibilityManager) viewGroup.getContext().getSystemService("accessibility");
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0024  */
    /* JADX WARN: Code duplicated, block: B:15:0x002c  */
    /* JADX WARN: Code duplicated, block: B:16:0x002f  */
    /* JADX WARN: Code duplicated, block: B:42:0x0032 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0030 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:? A[LOOP:0: B:3:0x0005->B:46:?, LOOP_END, SYNTHETIC] */
    public static o g(Context context, View view, String str) {
        ViewGroup viewGroup;
        Object parent;
        w = false;
        ViewGroup viewGroup2 = null;
        while (true) {
            if (view instanceof CoordinatorLayout) {
                w = true;
                viewGroup = (ViewGroup) view;
                break;
            }
            if (!(view instanceof FrameLayout)) {
                if (view != null) {
                    parent = view.getParent();
                    if (parent instanceof View) {
                        view = (View) parent;
                    } else {
                        view = null;
                    }
                }
                if (view == null) {
                    viewGroup = viewGroup2;
                    break;
                }
            } else {
                if (view.getId() == 16908290) {
                    viewGroup = (ViewGroup) view;
                    break;
                }
                viewGroup2 = (ViewGroup) view;
                if (view != null) {
                    parent = view.getParent();
                    if (parent instanceof View) {
                        view = (View) parent;
                    } else {
                        view = null;
                    }
                }
                if (view == null) {
                    viewGroup = viewGroup2;
                    break;
                }
            }
        }
        if (viewGroup == null) {
            throw new IllegalArgumentException("No suitable parent found from the given view. Please provide a valid view.");
        }
        if (context == null) {
            context = viewGroup.getContext();
        }
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(f25215v);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, -1);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, -1);
        typedArrayObtainStyledAttributes.recycle();
        SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) layoutInflaterFrom.inflate((resourceId == -1 || resourceId2 == -1) ? false : true ? R.layout.mtrl_layout_snackbar_include : R.layout.design_layout_snackbar_include, viewGroup, false);
        if (snackbarContentLayout != null) {
            snackbarContentLayout.setIsCoordinatorLayoutParent(w);
        }
        o oVar = new o(context, viewGroup, snackbarContentLayout, snackbarContentLayout);
        l lVar = oVar.f25201c;
        ((SnackbarContentLayout) lVar.getChildAt(0)).getMessageView().setText(str);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.design_snackbar_text_size);
        TextView messageView = ((SnackbarContentLayout) lVar.getChildAt(0)).getMessageView();
        float f10 = context.getResources().getConfiguration().fontScale;
        if (f10 > 1.2f) {
            messageView.setTextSize(0, (dimensionPixelSize / f10) * 1.2f);
        }
        oVar.f25203e = -1;
        return oVar;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x004c  */
    public final void h() {
        r rVarB = r.b();
        int i6 = this.f25203e;
        boolean z2 = true;
        int recommendedTimeoutMillis = -2;
        if (i6 != -2) {
            recommendedTimeoutMillis = this.f25216t.getRecommendedTimeoutMillis(i6, (this.f25217u ? 4 : 0) | 1 | 2);
        }
        h hVar = this.f25214p;
        synchronized (rVarB.f25223a) {
            if (rVarB.c(hVar)) {
                q qVar = rVarB.f25225c;
                qVar.f25220b = recommendedTimeoutMillis;
                rVarB.f25224b.removeCallbacksAndMessages(qVar);
                rVarB.d(rVarB.f25225c);
                return;
            }
            q qVar2 = rVarB.f25226d;
            if (qVar2 == null) {
                z2 = false;
            } else {
                if (!(hVar != null && qVar2.f25219a.get() == hVar)) {
                    z2 = false;
                }
            }
            if (z2) {
                rVarB.f25226d.f25220b = recommendedTimeoutMillis;
            } else {
                rVarB.f25226d = new q(recommendedTimeoutMillis, hVar);
            }
            q qVar3 = rVarB.f25225c;
            if (qVar3 == null || !rVarB.a(qVar3, 4)) {
                rVarB.f25225c = null;
                rVarB.e();
            }
        }
    }
}

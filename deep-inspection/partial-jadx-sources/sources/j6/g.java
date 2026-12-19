package j6;

import android.content.Context;
import android.graphics.Color;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.appcompat.widget.x1;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.sec.android.app.launcher.R;
import f.n0;
import java.util.ArrayList;
import java.util.WeakHashMap;
import s2.a0;
import y0.m1;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class g extends n0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public BottomSheetBehavior f14874k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public FrameLayout f14875l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CoordinatorLayout f14876m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public FrameLayout f14877n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f14878o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f14879p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f14880q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public f f14881r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f14882s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final e f14883t;

    public g(Context context, int i6) {
        if (i6 == 0) {
            TypedValue typedValue = new TypedValue();
            i6 = context.getTheme().resolveAttribute(R.attr.bottomSheetDialogTheme, typedValue, true) ? typedValue.resourceId : 2132018088;
        }
        super(context, i6);
        this.f14878o = true;
        this.f14879p = true;
        this.f14883t = new e(0, this);
        c().l(1);
        this.f14882s = getContext().getTheme().obtainStyledAttributes(new int[]{R.attr.enableEdgeToEdge}).getBoolean(0, false);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public final void cancel() {
        if (this.f14874k == null) {
            e();
        }
        super.cancel();
    }

    public final void e() {
        if (this.f14875l == null) {
            FrameLayout frameLayout = (FrameLayout) View.inflate(getContext(), R.layout.design_bottom_sheet_dialog, null);
            this.f14875l = frameLayout;
            this.f14876m = (CoordinatorLayout) frameLayout.findViewById(R.id.coordinator);
            FrameLayout frameLayout2 = (FrameLayout) this.f14875l.findViewById(R.id.design_bottom_sheet);
            this.f14877n = frameLayout2;
            BottomSheetBehavior bottomSheetBehaviorX = BottomSheetBehavior.x(frameLayout2);
            this.f14874k = bottomSheetBehaviorX;
            ArrayList arrayList = bottomSheetBehaviorX.U;
            e eVar = this.f14883t;
            if (!arrayList.contains(eVar)) {
                arrayList.add(eVar);
            }
            this.f14874k.B(this.f14878o);
        }
    }

    public final FrameLayout f(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        e();
        CoordinatorLayout coordinatorLayout = (CoordinatorLayout) this.f14875l.findViewById(R.id.coordinator);
        if (i6 != 0 && view == null) {
            view = getLayoutInflater().inflate(i6, (ViewGroup) coordinatorLayout, false);
        }
        if (this.f14882s) {
            FrameLayout frameLayout = this.f14877n;
            j4.c cVar = new j4.c(26, this);
            WeakHashMap weakHashMap = y0.f25901a;
            q0.u(frameLayout, cVar);
        }
        this.f14877n.removeAllViews();
        if (layoutParams == null) {
            this.f14877n.addView(view);
        } else {
            this.f14877n.addView(view, layoutParams);
        }
        coordinatorLayout.findViewById(R.id.touch_outside).setOnClickListener(new f.f(6, this));
        int i10 = 2;
        y0.j(this.f14877n, new a0(i10, this));
        this.f14877n.setOnTouchListener(new x1(i10, this));
        return this.f14875l;
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        Window window = getWindow();
        if (window != null) {
            boolean z2 = this.f14882s && Color.alpha(window.getNavigationBarColor()) < 255;
            FrameLayout frameLayout = this.f14875l;
            if (frameLayout != null) {
                frameLayout.setFitsSystemWindows(!z2);
            }
            CoordinatorLayout coordinatorLayout = this.f14876m;
            if (coordinatorLayout != null) {
                coordinatorLayout.setFitsSystemWindows(!z2);
            }
            m1.a(window, !z2);
            f fVar = this.f14881r;
            if (fVar != null) {
                fVar.e(window);
            }
        }
    }

    @Override // f.n0, androidx.activity.j, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Window window = getWindow();
        if (window != null) {
            window.setStatusBarColor(0);
            window.addFlags(Integer.MIN_VALUE);
            window.setLayout(-1, -1);
        }
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onDetachedFromWindow() {
        f fVar = this.f14881r;
        if (fVar != null) {
            fVar.e(null);
        }
    }

    @Override // androidx.activity.j, android.app.Dialog
    public final void onStart() {
        super.onStart();
        BottomSheetBehavior bottomSheetBehavior = this.f14874k;
        if (bottomSheetBehavior == null || bottomSheetBehavior.J != 5) {
            return;
        }
        bottomSheetBehavior.D(4);
    }

    @Override // android.app.Dialog
    public final void setCancelable(boolean z2) {
        super.setCancelable(z2);
        if (this.f14878o != z2) {
            this.f14878o = z2;
            BottomSheetBehavior bottomSheetBehavior = this.f14874k;
            if (bottomSheetBehavior != null) {
                bottomSheetBehavior.B(z2);
            }
        }
    }

    @Override // android.app.Dialog
    public final void setCanceledOnTouchOutside(boolean z2) {
        super.setCanceledOnTouchOutside(z2);
        if (z2 && !this.f14878o) {
            this.f14878o = true;
        }
        this.f14879p = z2;
        this.f14880q = true;
    }

    @Override // f.n0, androidx.activity.j, android.app.Dialog
    public final void setContentView(int i6) {
        super.setContentView(f(null, i6, null));
    }

    @Override // f.n0, androidx.activity.j, android.app.Dialog
    public final void setContentView(View view) {
        super.setContentView(f(view, 0, null));
    }

    @Override // f.n0, androidx.activity.j, android.app.Dialog
    public final void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        super.setContentView(f(view, 0, layoutParams));
    }
}

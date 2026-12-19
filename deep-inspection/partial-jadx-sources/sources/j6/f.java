package j6;

import android.content.res.ColorStateList;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.view.Window;
import android.widget.FrameLayout;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import java.util.WeakHashMap;
import w6.h;
import y0.q0;
import y0.y0;
import y0.y1;
import y0.z1;

/* JADX INFO: loaded from: classes.dex */
public final class f extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Boolean f14870a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final y1 f14871b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Window f14872c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f14873d;

    public f(FrameLayout frameLayout, y1 y1Var) {
        ColorStateList colorStateListG;
        this.f14871b = y1Var;
        h hVar = BottomSheetBehavior.x(frameLayout).f5038h;
        if (hVar != null) {
            colorStateListG = hVar.f24705e.f24686c;
        } else {
            WeakHashMap weakHashMap = y0.f25901a;
            colorStateListG = q0.g(frameLayout);
        }
        if (colorStateListG != null) {
            this.f14870a = Boolean.valueOf(k9.a.V(colorStateListG.getDefaultColor()));
        } else if (frameLayout.getBackground() instanceof ColorDrawable) {
            this.f14870a = Boolean.valueOf(k9.a.V(((ColorDrawable) frameLayout.getBackground()).getColor()));
        } else {
            this.f14870a = null;
        }
    }

    @Override // j6.b
    public final void a(View view) {
        d(view);
    }

    @Override // j6.b
    public final void b(View view) {
        d(view);
    }

    @Override // j6.b
    public final void c(int i6, View view) {
        d(view);
    }

    public final void d(View view) {
        int top = view.getTop();
        y1 y1Var = this.f14871b;
        if (top < y1Var.d()) {
            Window window = this.f14872c;
            if (window != null) {
                Boolean bool = this.f14870a;
                k9.a.o0(window, bool == null ? this.f14873d : bool.booleanValue());
            }
            view.setPadding(view.getPaddingLeft(), y1Var.d() - view.getTop(), view.getPaddingRight(), view.getPaddingBottom());
            return;
        }
        if (view.getTop() != 0) {
            Window window2 = this.f14872c;
            if (window2 != null) {
                k9.a.o0(window2, this.f14873d);
            }
            view.setPadding(view.getPaddingLeft(), 0, view.getPaddingRight(), view.getPaddingBottom());
        }
    }

    public final void e(Window window) {
        if (this.f14872c == window) {
            return;
        }
        this.f14872c = window;
        if (window != null) {
            window.getDecorView();
            this.f14873d = new z1(window).f();
        }
    }
}

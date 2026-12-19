package i7;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.Window;
import android.widget.LinearLayout;
import com.google.android.setupcompat.view.StatusBarBackgroundLayout;
import com.google.android.setupdesign.GlifLayout;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class e implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e7.e f14109a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final StatusBarBackgroundLayout f14110b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinearLayout f14111c;

    public e(GlifLayout glifLayout, Window window, AttributeSet attributeSet) {
        this.f14109a = glifLayout;
        View viewFindViewById = glifLayout.findViewById(R.id.suc_layout_status);
        if (viewFindViewById == null) {
            throw new NullPointerException("sucLayoutStatus cannot be null in StatusBarMixin");
        }
        if (viewFindViewById instanceof StatusBarBackgroundLayout) {
            this.f14110b = (StatusBarBackgroundLayout) viewFindViewById;
        } else {
            this.f14111c = (LinearLayout) viewFindViewById;
        }
        View decorView = window.getDecorView();
        window.setStatusBarColor(0);
        TypedArray typedArrayObtainStyledAttributes = glifLayout.getContext().obtainStyledAttributes(attributeSet, e7.f.f9244d, R.attr.sucLayoutTheme, 0);
        boolean zB = typedArrayObtainStyledAttributes.getBoolean(0, (decorView.getSystemUiVisibility() & AppTransitionParams.TransitionParams.FLAG_CROP) == 8192);
        if (glifLayout.i()) {
            Context context = glifLayout.getContext();
            zB = h7.c.a(context).b(context, h7.a.CONFIG_LIGHT_STATUS_BAR, false);
        }
        if (zB) {
            decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | AppTransitionParams.TransitionParams.FLAG_CROP);
        } else {
            decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() & (-8193));
        }
        a(typedArrayObtainStyledAttributes.getDrawable(1));
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void a(Drawable drawable) {
        e7.e eVar = this.f14109a;
        if (eVar.i() && !eVar.j()) {
            Context context = eVar.getContext();
            drawable = h7.c.a(context).f(context, h7.a.CONFIG_STATUS_BAR_BACKGROUND);
        }
        StatusBarBackgroundLayout statusBarBackgroundLayout = this.f14110b;
        if (statusBarBackgroundLayout == null) {
            this.f14111c.setBackgroundDrawable(drawable);
        } else {
            statusBarBackgroundLayout.setStatusBarBackground(drawable);
        }
    }
}

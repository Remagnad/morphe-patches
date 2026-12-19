package s6;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatRadioButton;
import c1.b;

/* JADX INFO: loaded from: classes.dex */
public final class a extends AppCompatRadioButton {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int[][] f22018m = {new int[]{R.attr.state_enabled, R.attr.state_checked}, new int[]{R.attr.state_enabled, -16842912}, new int[]{-16842910, R.attr.state_checked}, new int[]{-16842910, -16842912}};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f22019k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f22020l;

    public a(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, com.sec.android.app.launcher.R.attr.radioButtonStyle, 2132018627), attributeSet, 0);
        Context context2 = getContext();
        TypedArray typedArrayC0 = tm.a.c0(context2, attributeSet, d6.a.f8356v, com.sec.android.app.launcher.R.attr.radioButtonStyle, 2132018627, new int[0]);
        if (typedArrayC0.hasValue(0)) {
            b.c(this, k9.a.E(context2, typedArrayC0, 0));
        }
        this.f22020l = typedArrayC0.getBoolean(1, false);
        typedArrayC0.recycle();
    }

    private ColorStateList getMaterialThemeColorsTintList() {
        if (this.f22019k == null) {
            int iC = k9.a.C(com.sec.android.app.launcher.R.attr.colorControlActivated, this);
            int iC2 = k9.a.C(com.sec.android.app.launcher.R.attr.colorOnSurface, this);
            int iC3 = k9.a.C(com.sec.android.app.launcher.R.attr.colorSurface, this);
            this.f22019k = new ColorStateList(f22018m, new int[]{k9.a.c0(1.0f, iC3, iC), k9.a.c0(0.54f, iC3, iC2), k9.a.c0(0.38f, iC3, iC2), k9.a.c0(0.38f, iC3, iC2)});
        }
        return this.f22019k;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f22020l && b.a(this) == null) {
            setUseMaterialThemeColors(true);
        }
    }

    public void setUseMaterialThemeColors(boolean z2) {
        this.f22020l = z2;
        if (z2) {
            b.c(this, getMaterialThemeColorsTintList());
        } else {
            b.c(this, null);
        }
    }
}

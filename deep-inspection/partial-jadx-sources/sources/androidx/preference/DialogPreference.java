package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import com.sec.android.app.launcher.R;
import k9.c;
import s2.d0;
import s2.w;

/* JADX INFO: loaded from: classes.dex */
public abstract class DialogPreference extends Preference {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final CharSequence f2932d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final String f2933e0;
    public final Drawable f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final String f2934g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final String f2935h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final int f2936i0;

    public DialogPreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21871b, i6, i10);
        String strE0 = c.e0(typedArrayObtainStyledAttributes, 9, 0);
        this.f2932d0 = strE0;
        if (strE0 == null) {
            this.f2932d0 = this.f2980o;
        }
        this.f2933e0 = c.e0(typedArrayObtainStyledAttributes, 8, 1);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(6);
        this.f0 = drawable == null ? typedArrayObtainStyledAttributes.getDrawable(2) : drawable;
        this.f2934g0 = c.e0(typedArrayObtainStyledAttributes, 11, 3);
        this.f2935h0 = c.e0(typedArrayObtainStyledAttributes, 10, 4);
        this.f2936i0 = typedArrayObtainStyledAttributes.getResourceId(7, typedArrayObtainStyledAttributes.getResourceId(5, 0));
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public void v() {
        w wVar = this.f2973h.f21924i;
        if (wVar != null) {
            wVar.c(this);
        }
    }

    public DialogPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.v(context, R.attr.dialogPreferenceStyle, android.R.attr.dialogPreferenceStyle), 0);
    }
}

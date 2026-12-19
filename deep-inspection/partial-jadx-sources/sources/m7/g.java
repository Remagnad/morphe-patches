package m7;

import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.ViewStub;
import android.widget.ProgressBar;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class g implements i7.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TemplateLayout f17551a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f17552b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f17553c;

    public g(TemplateLayout templateLayout, AttributeSet attributeSet) {
        this.f17551a = templateLayout;
        boolean z2 = false;
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = templateLayout.getContext().obtainStyledAttributes(attributeSet, k7.b.f16178j, R.attr.sudLayoutTheme, 0);
            boolean z3 = typedArrayObtainStyledAttributes.hasValue(0) ? typedArrayObtainStyledAttributes.getBoolean(0, false) : false;
            typedArrayObtainStyledAttributes.recycle();
            b(false);
            z2 = z3;
        }
        this.f17552b = z2;
    }

    public final ProgressBar a() {
        return (ProgressBar) this.f17551a.findViewById(this.f17552b ? R.id.sud_glif_progress_bar : R.id.sud_layout_progress);
    }

    public final void b(boolean z2) {
        boolean z3 = this.f17552b;
        if (!z2) {
            ProgressBar progressBarA = a();
            if (progressBarA != null) {
                progressBarA.setVisibility(z3 ? 4 : 8);
                return;
            }
            return;
        }
        if (a() == null && !z3) {
            ViewStub viewStub = (ViewStub) this.f17551a.findViewById(R.id.sud_layout_progress_stub);
            if (viewStub != null) {
                viewStub.inflate();
            }
            ColorStateList colorStateList = this.f17553c;
            this.f17553c = colorStateList;
            ProgressBar progressBarA2 = a();
            if (progressBarA2 != null) {
                progressBarA2.setIndeterminateTintList(colorStateList);
                progressBarA2.setProgressBackgroundTintList(colorStateList);
            }
        }
        ProgressBar progressBarA3 = a();
        if (progressBarA3 != null) {
            progressBarA3.setVisibility(0);
        }
    }
}

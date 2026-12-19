package r6;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.ImageButton;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class q extends ImageButton {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21315e;

    public q(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.floatingActionButtonStyle);
        this.f21315e = getVisibility();
    }

    public final void a(int i6, boolean z2) {
        super.setVisibility(i6);
        if (z2) {
            this.f21315e = i6;
        }
    }

    public final int getUserSetVisibility() {
        return this.f21315e;
    }

    @Override // android.widget.ImageView, android.view.View
    public void setVisibility(int i6) {
        a(i6, true);
    }
}

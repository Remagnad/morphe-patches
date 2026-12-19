package androidx.picker.widget;

import android.view.MotionEvent;
import android.view.View;
import android.view.animation.PathInterpolator;
import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class z implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2809e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2810h;

    public /* synthetic */ z(int i6, Object obj) {
        this.f2809e = i6;
        this.f2810h = obj;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        int i6 = this.f2809e;
        Object obj = this.f2810h;
        switch (i6) {
            case 0:
                return motionEvent.getAction() == 0;
            case 1:
                if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                    PathInterpolator pathInterpolator = SeslDatePicker.f2423x0;
                    ((SeslDatePicker) obj).l();
                }
                return false;
            default:
                if (!(view instanceof EditText) || motionEvent.getActionMasked() != 0) {
                    return false;
                }
                ((EditText) view).selectAll();
                ((e1) obj).n0();
                return true;
        }
    }
}

package androidx.picker3.widget;

import android.view.MotionEvent;
import android.view.View;
import android.widget.HorizontalScrollView;

/* JADX INFO: loaded from: classes.dex */
public final class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2889e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SeslColorPicker f2890h;

    public /* synthetic */ a(SeslColorPicker seslColorPicker, int i6) {
        this.f2889e = i6;
        this.f2890h = seslColorPicker;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        int i6 = this.f2889e;
        SeslColorPicker seslColorPicker = this.f2890h;
        switch (i6) {
            case 0:
                seslColorPicker.Q = true;
                int action = motionEvent.getAction();
                if (action != 0) {
                    if (action != 1 && action != 3) {
                        return false;
                    }
                    seslColorPicker.B.setSelected(false);
                    return false;
                }
                HorizontalScrollView horizontalScrollView = seslColorPicker.f2845y;
                if (horizontalScrollView != null) {
                    horizontalScrollView.requestDisallowInterceptTouchEvent(true);
                }
                seslColorPicker.B.setSelected(true);
                return true;
            default:
                seslColorPicker.K.setTag(1);
                if (motionEvent.getAction() != 0) {
                    return false;
                }
                HorizontalScrollView horizontalScrollView2 = seslColorPicker.f2845y;
                if (horizontalScrollView2 != null) {
                    horizontalScrollView2.requestDisallowInterceptTouchEvent(true);
                }
                return true;
        }
    }
}

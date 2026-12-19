package n6;

import android.R;
import android.app.Dialog;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/* JADX INFO: loaded from: classes.dex */
public final class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Dialog f18090e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f18091h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f18092i;

    public a(Dialog dialog, Rect rect) {
        this.f18090e = dialog;
        this.f18091h = rect.left;
        this.f18092i = rect.top;
        ViewConfiguration.get(dialog.getContext()).getScaledWindowTouchSlop();
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        View viewFindViewById = view.findViewById(R.id.content);
        int left = viewFindViewById.getLeft() + this.f18091h;
        int width = viewFindViewById.getWidth() + left;
        int top = viewFindViewById.getTop() + this.f18092i;
        if (new RectF(left, top, width, viewFindViewById.getHeight() + top).contains(motionEvent.getX(), motionEvent.getY())) {
            return false;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        if (motionEvent.getAction() == 1) {
            motionEventObtain.setAction(4);
        }
        view.performClick();
        return this.f18090e.onTouchEvent(motionEventObtain);
    }
}

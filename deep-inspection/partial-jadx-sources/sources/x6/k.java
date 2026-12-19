package x6;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class k implements View.OnTouchListener {
    /* JADX WARN: Code duplicated, block: B:22:0x004b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x004c A[RETURN] */
    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        View childAt;
        if (!(view instanceof ViewGroup)) {
            return true;
        }
        float x2 = motionEvent.getX();
        float y2 = motionEvent.getY();
        ViewGroup viewGroup = (ViewGroup) view;
        for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
            childAt = viewGroup.getChildAt(childCount);
            float x10 = childAt.getX();
            float y10 = childAt.getY();
            if (x2 >= x10 && y2 >= y10 && x2 < ((float) childAt.getWidth()) + x10 && y2 < ((float) childAt.getHeight()) + y10) {
                if (childAt != null) {
                    return true;
                }
                return false;
            }
        }
        childAt = null;
        if (childAt != null) {
            return true;
        }
        return false;
    }
}

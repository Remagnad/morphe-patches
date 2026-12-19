package androidx.appcompat.widget;

import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.TouchDelegate;
import android.view.View;
import android.view.ViewConfiguration;

/* JADX INFO: loaded from: classes.dex */
public final class c3 extends TouchDelegate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f992a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Rect f993b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f994c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f995d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f996e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f997f;

    public c3(Rect rect, Rect rect2, SearchView.SearchAutoComplete searchAutoComplete) {
        super(rect, searchAutoComplete);
        int scaledTouchSlop = ViewConfiguration.get(searchAutoComplete.getContext()).getScaledTouchSlop();
        this.f996e = scaledTouchSlop;
        Rect rect3 = new Rect();
        this.f993b = rect3;
        Rect rect4 = new Rect();
        this.f995d = rect4;
        Rect rect5 = new Rect();
        this.f994c = rect5;
        rect3.set(rect);
        rect4.set(rect);
        int i6 = -scaledTouchSlop;
        rect4.inset(i6, i6);
        rect5.set(rect2);
        this.f992a = searchAutoComplete;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x003f  */
    @Override // android.view.TouchDelegate
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        boolean z3;
        int x2 = (int) motionEvent.getX();
        int y2 = (int) motionEvent.getY();
        int action = motionEvent.getAction();
        boolean z9 = true;
        if (action != 0) {
            if (action == 1 || action == 2) {
                z3 = this.f997f;
                if (z3 && !this.f995d.contains(x2, y2)) {
                    z9 = z3;
                    z2 = false;
                }
            } else if (action != 3) {
                z2 = true;
                z9 = false;
            } else {
                z3 = this.f997f;
                this.f997f = false;
            }
            z9 = z3;
            z2 = true;
        } else if (this.f993b.contains(x2, y2)) {
            this.f997f = true;
            z2 = true;
        } else {
            z2 = true;
            z9 = false;
        }
        if (!z9) {
            return false;
        }
        Rect rect = this.f994c;
        View view = this.f992a;
        if (!z2 || rect.contains(x2, y2)) {
            motionEvent.setLocation(x2 - rect.left, y2 - rect.top);
        } else {
            motionEvent.setLocation(view.getWidth() / 2, view.getHeight() / 2);
        }
        return view.dispatchTouchEvent(motionEvent);
    }
}

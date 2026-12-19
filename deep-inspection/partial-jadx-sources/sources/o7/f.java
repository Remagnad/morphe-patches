package o7;

import android.text.Selection;
import android.text.Spannable;
import android.text.method.LinkMovementMethod;
import android.view.MotionEvent;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class f extends LinkMovementMethod implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f18604a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public MotionEvent f18605b;

    @Override // android.text.method.LinkMovementMethod, android.text.method.ScrollingMovementMethod, android.text.method.BaseMovementMethod, android.text.method.MovementMethod
    public final boolean onTouchEvent(TextView textView, Spannable spannable, MotionEvent motionEvent) {
        this.f18605b = motionEvent;
        boolean zOnTouchEvent = super.onTouchEvent(textView, spannable, motionEvent);
        if (motionEvent.getAction() == 0) {
            this.f18604a = Selection.getSelectionStart(spannable) != -1;
        } else {
            this.f18604a = zOnTouchEvent;
        }
        return zOnTouchEvent;
    }
}

package m7;

import android.view.ViewTreeObserver;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ViewTreeObserver.OnPreDrawListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TextView f17538e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f17539h;

    public b(c cVar, TextView textView) {
        this.f17539h = cVar;
        this.f17538e = textView;
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public final boolean onPreDraw() {
        TextView textView = this.f17538e;
        textView.getViewTreeObserver().removeOnPreDrawListener(this);
        int lineCount = textView.getLineCount();
        c cVar = this.f17539h;
        if (lineCount <= cVar.f17545f) {
            return true;
        }
        textView.setTextSize(0, cVar.f17543d);
        textView.setLineHeight(Math.round(cVar.f17544e + cVar.f17543d));
        textView.invalidate();
        return false;
    }
}

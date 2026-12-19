package gf;

import android.content.Context;
import android.view.MotionEvent;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends HoneyAppWidgetHostView {
    public j(Context context) {
        super(context);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // com.honeyspace.ui.common.widget.HoneyAppWidgetHostView
    public final void makeLongPressHelper() {
    }
}

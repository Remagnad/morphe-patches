package gl;

import android.view.MotionEvent;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.sec.android.app.launcher.AddItemActivity;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends HoneyAppWidgetHostView {
    public f(AddItemActivity addItemActivity) {
        super(addItemActivity);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // com.honeyspace.ui.common.widget.HoneyAppWidgetHostView
    public final void makeLongPressHelper() {
    }
}

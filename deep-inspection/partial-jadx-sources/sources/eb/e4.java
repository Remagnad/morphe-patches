package eb;

import android.view.Window;
import android.view.WindowManager;
import com.honeyspace.common.reflection.WindowManagerLayoutParamReflection;

/* JADX INFO: loaded from: classes2.dex */
public final class e4 extends r2.b {
    public e4(j.f fVar, q1 q1Var, int i6, int[] iArr) {
        super(fVar, q1Var, i6, iArr, true);
    }

    @Override // android.app.Dialog
    public final void show() {
        WindowManager.LayoutParams attributes;
        Window window = getWindow();
        if (window != null && (attributes = window.getAttributes()) != null) {
            attributes.token = null;
            attributes.type = new WindowManagerLayoutParamReflection().getTypeEdgeOverlay();
        }
        super.show();
    }
}

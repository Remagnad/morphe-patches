package z0;

import android.view.accessibility.AccessibilityNodeInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends h {
    public i(k kVar) {
        super(kVar);
    }

    @Override // android.view.accessibility.AccessibilityNodeProvider
    public final AccessibilityNodeInfo findFocus(int i6) {
        g gVarB = this.f26205a.b(i6);
        if (gVarB == null) {
            return null;
        }
        return gVarB.f26202a;
    }
}

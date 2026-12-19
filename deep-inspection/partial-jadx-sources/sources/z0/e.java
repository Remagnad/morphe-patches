package z0;

import android.view.accessibility.AccessibilityManager;
import android.widget.AutoCompleteTextView;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class e implements AccessibilityManager.TouchExplorationStateChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f26189a;

    public e(d dVar) {
        this.f26189a = dVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof e) {
            return this.f26189a.equals(((e) obj).f26189a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f26189a.hashCode();
    }

    @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
    public final void onTouchExplorationStateChanged(boolean z2) {
        a7.i iVar = (a7.i) ((n0.f) this.f26189a).f17989h;
        AutoCompleteTextView autoCompleteTextView = iVar.f173e;
        if (autoCompleteTextView != null) {
            if (autoCompleteTextView.getInputType() != 0) {
                return;
            }
            int i6 = z2 ? 2 : 1;
            WeakHashMap weakHashMap = y0.f25901a;
            k0.s(iVar.f208d, i6);
        }
    }
}

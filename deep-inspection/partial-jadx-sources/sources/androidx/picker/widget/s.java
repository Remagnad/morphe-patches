package androidx.picker.widget;

import android.view.inputmethod.InputMethodManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.c2;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public final class s extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2714a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ u f2715b;

    public /* synthetic */ s(u uVar, int i6) {
        this.f2714a = i6;
        this.f2715b = uVar;
    }

    @Override // androidx.recyclerview.widget.c2
    public final void a(RecyclerView recyclerView, int i6) {
        DisposableHandle disposableHandle;
        int i10 = this.f2714a;
        u uVar = this.f2715b;
        switch (i10) {
            case 0:
                if (i6 == 1) {
                    ((InputMethodManager) uVar.f2770h.getSystemService("input_method")).hideSoftInputFromWindow(uVar.getWindowToken(), 0);
                }
                break;
            default:
                if (i6 == 0) {
                    if (uVar.f2778p != null) {
                        DisposableHandle disposableHandle2 = uVar.f2779q;
                        if (disposableHandle2 != null) {
                            disposableHandle2.dispose();
                        }
                        uVar.f2779q = (DisposableHandle) uVar.f2778p.get();
                    }
                } else if (i6 == 1 && (disposableHandle = uVar.f2779q) != null) {
                    disposableHandle.dispose();
                    uVar.f2778p = null;
                }
                break;
        }
    }
}

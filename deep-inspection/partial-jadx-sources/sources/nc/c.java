package nc;

import androidx.databinding.adapters.TextViewBindingAdapter;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import gi.k;
import lc.d;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements TextViewBindingAdapter.OnTextChanged {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f18167a;

    public c(b bVar) {
        this.f18167a = bVar;
    }

    @Override // androidx.databinding.adapters.TextViewBindingAdapter.OnTextChanged
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        OverlayAppsViewModel overlayAppsViewModel = ((d) this.f18167a).f16840k;
        if (overlayAppsViewModel != null) {
            overlayAppsViewModel.getClass();
            k.m(charSequence, "text");
            overlayAppsViewModel.f7053m.setValue(charSequence.toString());
        }
    }
}

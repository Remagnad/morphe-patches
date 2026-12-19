package v1;

import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.CheckBox;
import androidx.picker.loader.select.SelectableItem;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public final class e extends j {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CheckBox f24195o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public DisposableHandle f24196p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(View view) {
        super(view);
        gi.k.m(view, "view");
        View viewFindViewById = view.findViewById(R.id.check_widget);
        gi.k.j(viewFindViewById);
        CheckBox checkBox = (CheckBox) viewFindViewById;
        checkBox.setVisibility(0);
        this.f24195o = checkBox;
    }

    @Override // v1.j, v1.m
    public final void r(p2.h hVar) {
        SelectableItem selectableItem;
        gi.k.m(hVar, "data");
        super.r(hVar);
        boolean z2 = hVar instanceof p2.c;
        int i6 = 0;
        CheckBox checkBox = this.f24195o;
        if (z2 && (selectableItem = ((p2.c) hVar).f19583c) != null) {
            DisposableHandle disposableHandle = this.f24196p;
            if (disposableHandle != null) {
                disposableHandle.dispose();
            }
            this.f24196p = selectableItem.bind(new androidx.compose.ui.platform.e(3, this));
            checkBox.setOnClickListener(new d(i6, selectableItem, this));
        }
        Object systemService = this.itemView.getContext().getSystemService("accessibility");
        AccessibilityManager accessibilityManager = systemService instanceof AccessibilityManager ? (AccessibilityManager) systemService : null;
        if (accessibilityManager == null || !accessibilityManager.isEnabled()) {
            return;
        }
        checkBox.setFocusable(false);
        checkBox.setClickable(false);
        this.f24213e.setContentDescription(this.f24208l.getText());
    }

    @Override // v1.j, v1.m
    public final void s() {
        super.s();
        this.f24195o.setOnClickListener(null);
        DisposableHandle disposableHandle = this.f24196p;
        if (disposableHandle != null) {
            disposableHandle.dispose();
        }
    }
}

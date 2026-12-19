package v1;

import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.ImageView;
import com.sec.android.app.launcher.R;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class f extends j {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ImageView f24197o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(View view) {
        super(view);
        gi.k.m(view, "view");
        View viewFindViewById = view.findViewById(R.id.remove_icon);
        gi.k.j(viewFindViewById);
        this.f24197o = (ImageView) viewFindViewById;
    }

    @Override // v1.j, v1.m
    public final void r(p2.h hVar) {
        gi.k.m(hVar, "data");
        super.r(hVar);
        if (hVar instanceof p2.c) {
            this.f24197o.setVisibility(((p2.c) hVar).j() ? 8 : 0);
        }
        Object systemService = this.itemView.getContext().getSystemService("accessibility");
        AccessibilityManager accessibilityManager = systemService instanceof AccessibilityManager ? (AccessibilityManager) systemService : null;
        if (accessibilityManager == null || !accessibilityManager.isEnabled()) {
            return;
        }
        View view = this.f24213e;
        String str = String.format(view.getContext().getResources().getText(R.string.accs_remove).toString(), Arrays.copyOf(new Object[]{this.f24208l.getText()}, 1));
        gi.k.l(str, "format(this, *args)");
        view.setContentDescription(str);
    }

    @Override // v1.m
    public final void t(boolean z2) {
        this.f24213e.setEnabled(z2);
    }
}

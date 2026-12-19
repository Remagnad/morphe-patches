package m6;

import android.graphics.Outline;
import android.view.View;
import android.view.ViewOutlineProvider;
import com.google.android.material.chip.Chip;
import com.honeyspace.ui.honeypots.folder.presentation.ColorBackground;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ViewOutlineProvider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f17486a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f17487b;

    public /* synthetic */ b(View view, int i6) {
        this.f17486a = i6;
        this.f17487b = view;
    }

    @Override // android.view.ViewOutlineProvider
    public final void getOutline(View view, Outline outline) {
        int i6 = this.f17486a;
        View view2 = this.f17487b;
        switch (i6) {
            case 0:
                e eVar = ((Chip) view2).f5082k;
                if (eVar == null) {
                    outline.setAlpha(0.0f);
                } else {
                    eVar.getOutline(outline);
                }
                break;
            default:
                gi.k.m(view, "view");
                gi.k.m(outline, "outline");
                ColorBackground colorBackground = (ColorBackground) view2;
                outline.setRoundRect(0, 0, colorBackground.getWidth(), colorBackground.getHeight(), colorBackground.getContext().getResources().getDimensionPixelSize(R.dimen.folder_bg_radius_popup));
                break;
        }
    }
}

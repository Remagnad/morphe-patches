package androidx.compose.ui.platform;

import android.graphics.Outline;
import android.view.View;
import android.view.ViewOutlineProvider;

/* JADX INFO: loaded from: classes.dex */
public final class m extends ViewOutlineProvider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1456a;

    public /* synthetic */ m(int i6) {
        this.f1456a = i6;
    }

    @Override // android.view.ViewOutlineProvider
    public final void getOutline(View view, Outline outline) {
        switch (this.f1456a) {
            case 0:
                gi.k.m(view, "view");
                gi.k.m(outline, "outline");
                android.support.v4.media.e.w(view);
                android.support.v4.media.e.w(view);
                throw null;
            default:
                ViewOutlineProvider.BACKGROUND.getOutline(view, outline);
                if (view != null) {
                    float f10 = -view.getTranslationY();
                    if (outline != null) {
                        outline.offset(0, tm.a.m0(f10));
                        return;
                    }
                    return;
                }
                return;
        }
    }
}

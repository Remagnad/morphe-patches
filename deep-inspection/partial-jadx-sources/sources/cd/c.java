package cd;

import android.content.Context;
import androidx.fragment.app.y;
import com.honeyspace.common.ui.window.WindowBounds;
import com.samsung.android.lib.episode.EternalContract;
import gi.k;
import javax.inject.Inject;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4519a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f4520b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4521c;

    @Inject
    public c(Context context, b bVar) {
        d dVar;
        k.m(context, "context");
        k.m(bVar, EternalContract.EXTRA_DEVICE_TYPE);
        this.f4519a = context;
        j jVarG = k.G(new hc.c(11, this));
        boolean zIsLandscape = ((WindowBounds) jVarG.getValue()).isLandscape();
        int height = ((WindowBounds) jVarG.getValue()).getHeight();
        int width = ((WindowBounds) jVarG.getValue()).getWidth();
        int iOrdinal = bVar.ordinal();
        int i6 = 1;
        if (iOrdinal == 0) {
            dVar = new d(context, width, height, zIsLandscape, 0);
        } else {
            if (iOrdinal != 1) {
                throw new y();
            }
            dVar = new d(context, width, height, zIsLandscape, 1);
        }
        this.f4520b = dVar;
        if (!zIsLandscape) {
            i6 = 3;
        } else if (context.getResources().getConfiguration().fontScale <= 1.3f) {
            i6 = 2;
        }
        this.f4521c = i6;
    }
}

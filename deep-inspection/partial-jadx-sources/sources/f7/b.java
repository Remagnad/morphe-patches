package f7;

import android.content.Context;
import android.content.res.Resources;
import android.view.ContextThemeWrapper;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ContextThemeWrapper {
    public b(Context context, int i6) {
        super(context, i6);
    }

    @Override // android.view.ContextThemeWrapper
    public final void onApplyThemeResource(Resources.Theme theme, int i6, boolean z2) {
        theme.applyStyle(i6, false);
    }
}

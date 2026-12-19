package k2;

import android.content.Context;
import androidx.picker.model.AppData$ListCheckBoxAppDataBuilder;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class g implements x1.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i2.d f16042e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f16043h;

    public g(Context context) {
        k.H();
        this.f16042e = new i2.d(context);
        n2.a aVar = (n2.a) AppData$ListCheckBoxAppDataBuilder.class.getAnnotation(n2.a.class);
        if (aVar != null) {
            this.f16043h = aVar.itemType();
        } else {
            x1.b.b(this, "get wrong itemType using Builder class");
            this.f16043h = 0;
        }
    }

    @Override // x1.a
    public final String getLogTag() {
        return "SeslAppInfoDataHelper";
    }
}

package o2;

import android.graphics.drawable.Drawable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import n2.c;
import n2.d;

/* JADX INFO: loaded from: classes.dex */
public final class a implements n2.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f18536a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Drawable f18537b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f18538c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List f18539d;

    public a(c cVar, Drawable drawable, String str, List list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "appInfoDataList");
        this.f18536a = cVar;
        this.f18537b = drawable;
        this.f18538c = str;
        this.f18539d = list;
    }

    @Override // n2.b
    public final c f() {
        return this.f18536a;
    }

    public final boolean g() {
        List list = this.f18539d;
        if ((list instanceof Collection) && list.isEmpty()) {
            return true;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if (!((d) it.next()).g()) {
                return false;
            }
        }
        return true;
    }
}

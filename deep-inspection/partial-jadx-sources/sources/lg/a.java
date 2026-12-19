package lg;

import android.net.Uri;
import android.support.v4.media.e;
import android.text.TextUtils;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f17088a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f17089b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f17090c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Uri f17091d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final v0.c f17092e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f17093f = new ArrayList();

    public a(Uri uri, String str, String str2, v0.c cVar) {
        if (TextUtils.isEmpty(WidgetSearchProvider.APP_ID)) {
            throw new IllegalArgumentException("itemKey must be not null or empty");
        }
        this.f17088a = WidgetSearchProvider.APP_ID;
        this.f17089b = str;
        this.f17090c = str2;
        this.f17091d = uri;
        this.f17092e = cVar;
    }

    public final void a(int i6) {
        try {
            e.w(this.f17093f.get(i6));
            throw null;
        } catch (Exception e3) {
            hi.a.h("SearchResultItem", "fail to get action label: " + e3);
        }
    }

    public final void b(int i6) {
        try {
            e.w(this.f17093f.get(i6));
            throw null;
        } catch (Exception e3) {
            hi.a.h("SearchResultItem", "fail to get action payload: " + e3);
        }
    }
}

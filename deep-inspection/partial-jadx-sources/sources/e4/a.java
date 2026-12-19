package e4;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import java.util.HashMap;
import java.util.Map;
import m4.b;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Object f9214d = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f9215a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9216b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map f9217c;

    public a(Drawable.Callback callback, String str, Map map) {
        if (TextUtils.isEmpty(str) || str.charAt(str.length() - 1) == '/') {
            this.f9216b = str;
        } else {
            this.f9216b = str.concat("/");
        }
        if (callback instanceof View) {
            this.f9215a = ((View) callback).getContext();
            this.f9217c = map;
        } else {
            b.b("LottieDrawable must be inside of a view for images to work.");
            this.f9217c = new HashMap();
            this.f9215a = null;
        }
    }
}

package v4;

import android.content.Context;
import android.content.SharedPreferences;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SharedPreferences f24216a;

    @Inject
    public b(@ApplicationContext Context context) {
        k.m(context, "context");
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.lf.prefs", 0);
        k.l(sharedPreferences, "context.getSharedPrefere…ME, Context.MODE_PRIVATE)");
        this.f24216a = sharedPreferences;
    }
}

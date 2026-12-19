package dagger.hilt.android;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import androidx.fragment.app.Fragment;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.internal.Contexts;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class EntryPointAccessors {
    public static final EntryPointAccessors INSTANCE = new EntryPointAccessors();

    private EntryPointAccessors() {
    }

    public static final <T> T fromActivity(Activity activity, Class<T> cls) {
        k.m(activity, "activity");
        k.m(cls, "entryPoint");
        return (T) EntryPoints.get(activity, cls);
    }

    public static final <T> T fromApplication(Context context, Class<T> cls) {
        k.m(context, "context");
        k.m(cls, "entryPoint");
        return (T) EntryPoints.get(Contexts.getApplication(context.getApplicationContext()), cls);
    }

    public static final <T> T fromFragment(Fragment fragment, Class<T> cls) {
        k.m(fragment, "fragment");
        k.m(cls, "entryPoint");
        return (T) EntryPoints.get(fragment, cls);
    }

    public static final <T> T fromView(View view, Class<T> cls) {
        k.m(view, "view");
        k.m(cls, "entryPoint");
        return (T) EntryPoints.get(view, cls);
    }

    public final <T> T fromActivity(Activity activity) {
        k.m(activity, "activity");
        k.Y();
        throw null;
    }

    public final <T> T fromApplication(Context context) {
        k.m(context, "context");
        k.Y();
        throw null;
    }

    public final <T> T fromFragment(Fragment fragment) {
        k.m(fragment, "fragment");
        k.Y();
        throw null;
    }

    public final <T> T fromView(View view) {
        k.m(view, "view");
        k.Y();
        throw null;
    }
}

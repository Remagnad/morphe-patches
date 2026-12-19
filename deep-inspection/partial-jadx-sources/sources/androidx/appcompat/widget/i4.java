package androidx.appcompat.widget;

import android.content.Context;
import android.content.ContextWrapper;

/* JADX INFO: loaded from: classes.dex */
public abstract class i4 extends ContextWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f1082a = new Object();

    public static void a(Context context) {
        if (context.getResources() instanceof k4) {
            return;
        }
        context.getResources();
        int i6 = w4.f1348a;
    }
}

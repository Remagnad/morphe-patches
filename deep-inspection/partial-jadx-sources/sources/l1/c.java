package l1;

import android.text.Editable;
import androidx.emoji2.text.v;

/* JADX INFO: loaded from: classes.dex */
public final class c extends Editable.Factory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f16647a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile c f16648b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Class f16649c;

    public c() {
        try {
            f16649c = Class.forName("android.text.DynamicLayout$ChangeWatcher", false, c.class.getClassLoader());
        } catch (Throwable unused) {
        }
    }

    @Override // android.text.Editable.Factory
    public final Editable newEditable(CharSequence charSequence) {
        Class cls = f16649c;
        return cls != null ? new v(cls, charSequence) : super.newEditable(charSequence);
    }
}

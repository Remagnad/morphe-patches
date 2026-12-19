package androidx.picker.widget;

import android.content.Context;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public abstract class u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SeslTimePicker f2782a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f2783b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Locale f2784c;

    public u1(SeslTimePicker seslTimePicker, Context context) {
        this.f2782a = seslTimePicker;
        this.f2783b = context;
        a(Locale.getDefault());
    }

    public abstract void a(Locale locale);
}

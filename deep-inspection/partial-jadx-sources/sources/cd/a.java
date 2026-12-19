package cd;

import android.content.Context;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4512a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f4513b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4514c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f4515d;

    public a(Context context, boolean z2) {
        k.m(context, "context");
        this.f4512a = context;
        this.f4513b = z2;
        this.f4514c = a(R.dimen.stacked_widget_edit_plus_image_button_size);
        this.f4515d = a(R.dimen.stacked_widget_edit_plus_image_button_size);
    }

    public final int a(int i6) {
        return this.f4512a.getResources().getDimensionPixelSize(i6);
    }

    public final int b(int i6, int i10) {
        return (int) this.f4512a.getResources().getFraction(i6, i10, 1);
    }
}

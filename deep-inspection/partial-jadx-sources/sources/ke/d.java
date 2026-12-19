package ke;

import android.content.Context;
import android.graphics.drawable.Drawable;
import androidx.recyclerview.widget.x;
import com.sec.android.app.launcher.R;
import gi.k;
import ie.a1;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d extends x {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f16466e;

    public d(Context context) {
        super(context);
        this.f16466e = k.G(new a1(context, 2));
        Drawable drawable = context.getResources().getDrawable(R.drawable.task_divider, null);
        if (drawable == null) {
            throw new IllegalArgumentException("Drawable cannot be null.");
        }
        this.f3500a = drawable;
    }
}

package td;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Bundle;
import com.android.systemui.flags.FlagManager;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.HashMap;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23030a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f23031b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String[] f23032c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String[] f23033d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Integer[] f23034e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Integer[] f23035f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String[] f23036g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Integer[] f23037h;

    @Inject
    public b(Context context) {
        k.m(context, "context");
        this.f23030a = context;
        HashMap map = new HashMap();
        this.f23031b = map;
        this.f23032c = new String[]{"TYPE_RECENT", "TYPE_HOME", "TYPE_BACK", "TYPE_BACK_ALT", "TYPE_GESTURE_HANDLE_HINT", "TYPE_GESTURE_HINT", "TYPE_GESTURE_HINT_VI"};
        this.f23033d = new String[]{"TYPE_A11Y", "TYPE_IME"};
        this.f23034e = new Integer[]{4, 2, 1, 64};
        this.f23035f = new Integer[]{16, 8};
        this.f23036g = new String[]{"TYPE_BACK_ALT", "TYPE_IME"};
        this.f23037h = new Integer[]{64, 8};
        map.clear();
        d();
    }

    public final Drawable a(String str) {
        Drawable.ConstantState constantState;
        Drawable drawableNewDrawable;
        k.m(str, FlagManager.EXTRA_NAME);
        Drawable drawable = (Drawable) this.f23031b.get(str);
        if (drawable == null || (constantState = drawable.getConstantState()) == null || (drawableNewDrawable = constantState.newDrawable()) == null) {
            return null;
        }
        return drawableNewDrawable.mutate();
    }

    public final void b(Bundle bundle, String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        Bitmap bitmap = (Bitmap) bundle.getParcelable(str.concat("_LIGHT"));
        Bitmap bitmap2 = (Bitmap) bundle.getParcelable(str.concat("_DARK"));
        la.f fVar = new la.f(6, this, str);
        if (bitmap == null || bitmap2 == null) {
            return;
        }
        fVar.invoke(bitmap, bitmap2);
    }

    public final void c(String str, Drawable drawable, Drawable drawable2) {
        this.f23031b.put(str, new LayerDrawable(new Drawable[]{drawable, drawable2}));
    }

    public final void d() {
        Drawable drawableA = a("TYPE_RECENT");
        Context context = this.f23030a;
        if (drawableA == null) {
            c("TYPE_RECENT", context.getDrawable(R.drawable.ic_sysbar_recent), context.getDrawable(R.drawable.ic_sysbar_recent_dark));
        }
        if (a("TYPE_HOME") == null) {
            c("TYPE_HOME", context.getDrawable(R.drawable.ic_sysbar_home), context.getDrawable(R.drawable.ic_sysbar_home_dark));
        }
        if (a("TYPE_BACK") == null) {
            c("TYPE_BACK", context.getDrawable(R.drawable.ic_sysbar_back), context.getDrawable(R.drawable.ic_sysbar_back_dark));
        }
        c("TYPE_IME", context.getDrawable(R.drawable.ic_samsung_sysbar_ime), context.getDrawable(R.drawable.ic_samsung_sysbar_ime_dark));
        c("TYPE_A11Y", context.getDrawable(R.drawable.ic_samsung_sysbar_accessibility_button), context.getDrawable(R.drawable.ic_samsung_sysbar_accessibility_button_dark));
    }
}

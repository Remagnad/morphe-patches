package ta;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.utils.SupportedGridStyle;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22980a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SupportedGridStyle f22981b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f22982c;

    public k(Context context, SupportedGridStyle supportedGridStyle) {
        gi.k.m(context, "context");
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        this.f22980a = context;
        this.f22981b = supportedGridStyle;
        ArrayList arrayList = new ArrayList();
        for (Point point : supportedGridStyle.getCurrentAppsSupportedGridList()) {
            Locale locale = this.f22980a.getResources().getConfiguration().getLocales().get(0);
            if (this.f22981b.isNeedArabicDigits(locale)) {
                arrayList.add(this.f22981b.toLocaleDigits(point.y, locale) + "x" + this.f22981b.toLocaleDigits(point.x, locale));
            } else {
                arrayList.add(this.f22981b.toLocaleDigits(point.x, locale) + "x" + this.f22981b.toLocaleDigits(point.y, locale));
            }
        }
        this.f22982c = arrayList;
    }

    public abstract int a();

    public abstract int b();

    public abstract int c();

    public abstract int d();

    public abstract int e();

    public abstract int f();

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public abstract int k();

    public final int l(int i6, int i10) {
        return (int) this.f22980a.getResources().getFraction(i6, i10, 1);
    }
}

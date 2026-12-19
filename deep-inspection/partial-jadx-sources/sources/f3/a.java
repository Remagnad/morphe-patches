package f3;

import c9.w0;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class a extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10143e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f10144h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(String str, int i6) {
        super(1);
        this.f10143e = i6;
        this.f10144h = str;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f10143e;
        String str = this.f10144h;
        switch (i6) {
            case 1:
                w0 w0Var = (w0) obj;
                gi.k.m(w0Var, "it");
                return Boolean.valueOf(gi.k.d(w0Var.f4268a, str));
            case 2:
                CharSequence value = ((AppsEdgeItem) obj).getItem().getLabel().getValue();
                String string = value != null ? value.toString() : null;
                boolean zH0 = false;
                if (string != null) {
                    Locale locale = Locale.getDefault();
                    gi.k.l(locale, "getDefault()");
                    String lowerCase = string.toLowerCase(locale);
                    gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
                    Locale locale2 = Locale.getDefault();
                    gi.k.l(locale2, "getDefault()");
                    String lowerCase2 = str.toLowerCase(locale2);
                    gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
                    zH0 = dn.n.h0(lowerCase, lowerCase2, false);
                }
                return Boolean.valueOf(zH0);
            default:
                String str2 = (String) obj;
                gi.k.m(str2, "line");
                return str + str2;
        }
    }
}

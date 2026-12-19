package ma;

import com.honeyspace.ui.common.widget.WidgetData;
import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17564e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Comparator f17565h;

    public /* synthetic */ a0(Comparator comparator, int i6) {
        this.f17564e = i6;
        this.f17565h = comparator;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int i6 = this.f17564e;
        Comparator comparator = this.f17565h;
        switch (i6) {
            case 0:
                int iCompare = comparator.compare(obj, obj2);
                return iCompare != 0 ? iCompare : gi.k.q(Integer.valueOf(((ha.e) obj2).c().getId()), Integer.valueOf(((ha.e) obj).c().getId()));
            case 1:
                int iCompare2 = comparator.compare(obj, obj2);
                return iCompare2 != 0 ? iCompare2 : gi.k.q(Integer.valueOf(((ha.e) obj2).c().getId()), Integer.valueOf(((ha.e) obj).c().getId()));
            case 2:
                return comparator.compare(String.valueOf(((cb.n) obj).d().getLabel().getValue()), String.valueOf(((cb.n) obj2).d().getLabel().getValue()));
            case 3:
                int iCompare3 = comparator.compare(obj, obj2);
                return iCompare3 != 0 ? iCompare3 : gi.k.q(((cb.n) obj).c(), ((cb.n) obj2).c());
            case 4:
                int iCompare4 = comparator.compare(obj, obj2);
                return iCompare4 != 0 ? iCompare4 : gi.k.q(Integer.valueOf(((cb.n) obj).d().getId()), Integer.valueOf(((cb.n) obj2).d().getId()));
            case 5:
                int iCompare5 = comparator.compare(obj, obj2);
                return iCompare5 != 0 ? iCompare5 : gi.k.q(Integer.valueOf(tm.a.u(((WidgetData) obj).getSpan().charAt(2))), Integer.valueOf(tm.a.u(((WidgetData) obj2).getSpan().charAt(2))));
            default:
                int iCompare6 = comparator.compare(obj, obj2);
                if (iCompare6 != 0) {
                    return iCompare6;
                }
                String string = ((WidgetData) obj).getLabel().toString();
                Locale locale = Locale.ROOT;
                String lowerCase = string.toLowerCase(locale);
                gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                String lowerCase2 = ((WidgetData) obj2).getLabel().toString().toLowerCase(locale);
                gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
                return gi.k.q(lowerCase, lowerCase2);
        }
    }
}

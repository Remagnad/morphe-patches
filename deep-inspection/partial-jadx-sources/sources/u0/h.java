package u0;

import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Locale[] f23485a = {new Locale("en", "XA"), new Locale("ar", "XB")};

    public static Locale a(String str) {
        return Locale.forLanguageTag(str);
    }

    public static boolean b(Locale locale, Locale locale2) {
        boolean z2;
        boolean z3;
        if (locale.equals(locale2)) {
            return true;
        }
        if (!locale.getLanguage().equals(locale2.getLanguage())) {
            return false;
        }
        Locale[] localeArr = f23485a;
        int length = localeArr.length;
        int i6 = 0;
        while (true) {
            if (i6 >= length) {
                z2 = false;
                break;
            }
            if (localeArr[i6].equals(locale)) {
                z2 = true;
                break;
            }
            i6++;
        }
        if (!z2) {
            int length2 = localeArr.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length2) {
                    z3 = false;
                    break;
                }
                if (localeArr[i10].equals(locale2)) {
                    z3 = true;
                    break;
                }
                i10++;
            }
            if (!z3) {
                String strC = w0.d.c(w0.d.a(w0.d.b(locale)));
                if (!strC.isEmpty()) {
                    return strC.equals(w0.d.c(w0.d.a(w0.d.b(locale2))));
                }
                String country = locale.getCountry();
                return country.isEmpty() || country.equals(locale2.getCountry());
            }
        }
        return false;
    }
}

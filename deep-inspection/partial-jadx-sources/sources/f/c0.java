package f;

import android.content.res.Configuration;
import android.os.LocaleList;

/* JADX INFO: loaded from: classes.dex */
public abstract class c0 {
    public static void a(Configuration configuration, Configuration configuration2, Configuration configuration3) {
        LocaleList locales = configuration.getLocales();
        LocaleList locales2 = configuration2.getLocales();
        if (locales.equals(locales2)) {
            return;
        }
        configuration3.setLocales(locales2);
        configuration3.locale = configuration2.locale;
    }

    public static u0.j b(Configuration configuration) {
        return u0.j.a(configuration.getLocales().toLanguageTags());
    }

    public static void c(u0.j jVar) {
        LocaleList.setDefault(LocaleList.forLanguageTags(((u0.l) jVar.f23487a).f23488a.toLanguageTags()));
    }

    public static void d(Configuration configuration, u0.j jVar) {
        configuration.setLocales(LocaleList.forLanguageTags(((u0.l) jVar.f23487a).f23488a.toLanguageTags()));
    }
}

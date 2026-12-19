package androidx.picker.widget;

import android.icu.text.SimpleDateFormat;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class l1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f2665a = new Object[1];

    public l1() {
        a(Locale.getDefault());
    }

    public final void a(Locale locale) {
        boolean z2 = true;
        if (locale.getLanguage().equals(Locale.SIMPLIFIED_CHINESE.getLanguage()) && locale.getCountry().equals(Locale.SIMPLIFIED_CHINESE.getCountry())) {
            new SimpleDateFormat("EEEEE, MMM dd", locale);
            return;
        }
        byte directionality = Character.getDirectionality(locale.getDisplayName(locale).charAt(0));
        if (directionality != 1 && directionality != 2) {
            z2 = false;
        }
        if (z2) {
            new SimpleDateFormat("EEEEE, MMM dd", locale);
        } else {
            new SimpleDateFormat("EEE, MMM dd", locale);
        }
    }
}

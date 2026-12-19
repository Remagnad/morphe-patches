package f8;

import android.icu.text.AlphabeticIndex;
import android.icu.text.UnicodeSet;
import android.os.LocaleList;
import com.android.systemui.flags.FlagManager;
import com.google.api.client.http.HttpStatusCodes;
import dn.n;
import gi.k;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class a implements d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static AlphabeticIndex.ImmutableIndex f10416d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Locale f10417e = new Locale("ar");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Locale f10418f = new Locale("el");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Locale f10419g = new Locale("he");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Locale f10420h = new Locale("sr");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Locale f10421i = new Locale("uk");

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Locale f10422j = new Locale("th");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Locale f10423k = new Locale("hi");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10424a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10425b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10426c;

    public a() {
        AlphabeticIndex alphabeticIndexD = d();
        this.f10424a = alphabeticIndexD.getUnderflowLabel();
        this.f10425b = alphabeticIndexD.getOverflowLabel();
        this.f10426c = alphabeticIndexD.getInflowLabel();
        LocaleList localeList = LocaleList.getDefault();
        k.l(localeList, "getDefault()");
        if (localeList.size() > 1) {
            int size = localeList.size();
            for (int i6 = 0; i6 < size; i6++) {
                alphabeticIndexD.addLabels(localeList.get(i6));
            }
        }
        AlphabeticIndex.ImmutableIndex immutableIndexBuildImmutableIndex = alphabeticIndexD.setMaxLabelCount(HttpStatusCodes.STATUS_CODE_BAD_REQUEST).addLabels(Locale.ENGLISH).addLabels(Locale.JAPANESE).addLabels(Locale.KOREAN).addLabels(f10422j).addLabels(f10417e).addLabels(f10419g).addLabels(f10418f).addLabels(f10421i).addLabels(f10423k).addLabels(new UnicodeSet(2784, 2784)).addLabels(new UnicodeSet(3648, 3653)).addLabels(new UnicodeSet(1569, 1574)).addLabels(new UnicodeSet(4353, 4353)).addLabels(new UnicodeSet(4356, 4356)).addLabels(new UnicodeSet(4360, 4360)).addLabels(new UnicodeSet(4362, 4362)).addLabels(new UnicodeSet(4365, 4365)).addLabels(new UnicodeSet(6016, 6109)).addLabels(new UnicodeSet(6112, 6121)).addLabels(new UnicodeSet(6128, 6137)).addLabels(new UnicodeSet(12593, 12593)).addLabels(new UnicodeSet(12596, 12596)).addLabels(new UnicodeSet(12599, 12599)).addLabels(new UnicodeSet(12601, 12601)).addLabels(new UnicodeSet(12609, 12610)).addLabels(new UnicodeSet(12613, 12613)).addLabels(new UnicodeSet(12615, 12616)).addLabels(new UnicodeSet(12618, 12622)).addLabels(f10420h).buildImmutableIndex();
        k.l(immutableIndexBuildImmutableIndex, "ai.setMaxLabelCount(400)…   .buildImmutableIndex()");
        f10416d = immutableIndexBuildImmutableIndex;
    }

    @Override // f8.d
    public Iterator a(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        return null;
    }

    @Override // f8.d
    public String b(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        String string = n.K0(n.y0(str, String.valueOf((char) 160), " ")).toString();
        if (n.s0(string)) {
            return str;
        }
        AlphabeticIndex.ImmutableIndex immutableIndex = f10416d;
        if (immutableIndex == null) {
            k.Z("mAlphabeticIndex");
            throw null;
        }
        int bucketIndex = immutableIndex.getBucketIndex(string);
        if (bucketIndex < 0) {
            String strSubstring = string.substring(0, 1);
            k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
            return strSubstring;
        }
        AlphabeticIndex.ImmutableIndex immutableIndex2 = f10416d;
        if (immutableIndex2 == null) {
            k.Z("mAlphabeticIndex");
            throw null;
        }
        String label = immutableIndex2.getBucket(bucketIndex).getLabel();
        k.l(label, "mAlphabeticIndex.getBucket(bucketIndex).label");
        if (!(label.length() == 0) && !k.d(label, this.f10424a) && !k.d(label, this.f10425b)) {
            return label;
        }
        String strSubstring2 = string.substring(0, 1);
        k.l(strSubstring2, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return strSubstring2;
    }

    @Override // f8.d
    public String c(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        return str;
    }

    public AlphabeticIndex d() {
        return new AlphabeticIndex(Locale.getDefault());
    }
}

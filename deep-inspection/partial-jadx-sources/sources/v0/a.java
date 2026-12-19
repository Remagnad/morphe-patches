package v0;

import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import f9.c1;
import gi.k;
import java.text.Collator;
import java.util.Comparator;
import java.util.Locale;
import lf.i0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24160e;

    public /* synthetic */ a(int i6) {
        this.f24160e = i6;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        int iD;
        int iD2;
        int iD3;
        int iD4;
        int iD5;
        int iD6;
        int iD7;
        int iD8;
        switch (this.f24160e) {
            case 0:
                byte[] bArr = (byte[]) obj;
                byte[] bArr2 = (byte[]) obj2;
                if (bArr.length != bArr2.length) {
                    return bArr.length - bArr2.length;
                }
                for (int i6 = 0; i6 < bArr.length; i6++) {
                    byte b3 = bArr[i6];
                    byte b10 = bArr2[i6];
                    if (b3 != b10) {
                        return b3 - b10;
                    }
                }
                return 0;
            case 1:
                int i10 = CategoryPreferenceFragment.G;
                String str = ((c1) obj).f10470g;
                String str2 = ((c1) obj2).f10470g;
                Collator collator = Collator.getInstance();
                collator.setStrength(1);
                if (str == null) {
                    str = "";
                }
                Locale locale = Locale.getDefault();
                k.l(locale, "getDefault()");
                String lowerCase = str.toLowerCase(locale);
                k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
                if (str2 == null) {
                    str2 = "";
                }
                Locale locale2 = Locale.getDefault();
                k.l(locale2, "getDefault()");
                String lowerCase2 = str2.toLowerCase(locale2);
                k.l(lowerCase2, "this as java.lang.String).toLowerCase(locale)");
                return collator.compare(lowerCase, lowerCase2);
            case 2:
                int i11 = ((td.f) obj).f23046c;
                int i12 = ((td.f) obj2).f23046c;
                if (i11 < i12) {
                    return 1;
                }
                return i11 > i12 ? -1 : 0;
            case 3:
                i0 i0Var = (i0) obj;
                i0 i0Var2 = (i0) obj2;
                if (i0Var.d() == i0Var2.d()) {
                    iD = i0Var2.e();
                    iD2 = i0Var.e();
                } else {
                    iD = i0Var2.d();
                    iD2 = i0Var.d();
                }
                return iD - iD2;
            case 4:
                i0 i0Var3 = (i0) obj;
                i0 i0Var4 = (i0) obj2;
                if (i0Var3.d() == i0Var4.d()) {
                    iD3 = i0Var4.e();
                    iD4 = i0Var3.e();
                } else {
                    iD3 = i0Var3.d();
                    iD4 = i0Var4.d();
                }
                return iD3 - iD4;
            case 5:
                i0 i0Var5 = (i0) obj;
                i0 i0Var6 = (i0) obj2;
                if (i0Var5.d() == i0Var6.d()) {
                    iD5 = i0Var5.e();
                    iD6 = i0Var6.e();
                } else {
                    iD5 = i0Var6.d();
                    iD6 = i0Var5.d();
                }
                return iD5 - iD6;
            case 6:
                i0 i0Var7 = (i0) obj;
                i0 i0Var8 = (i0) obj2;
                if (i0Var7.d() == i0Var8.d()) {
                    iD7 = i0Var7.e();
                    iD8 = i0Var8.e();
                } else {
                    iD7 = i0Var7.d();
                    iD8 = i0Var8.d();
                }
                return iD7 - iD8;
            default:
                yj.b bVar = (yj.b) obj;
                yj.b bVar2 = (yj.b) obj2;
                boolean z2 = wk.g.f25083f;
                int i13 = bVar2.f26161s;
                int i14 = bVar.f26161s;
                if (i13 != i14) {
                    return i13 - i14;
                }
                boolean z3 = bVar.f26155m;
                boolean z9 = bVar2.f26155m;
                if (z3 ^ z9) {
                    return z9 ? 1 : -1;
                }
                return 0;
        }
    }
}

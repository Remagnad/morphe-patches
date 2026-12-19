package n2;

import android.graphics.drawable.Drawable;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class e implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f18015a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f18016b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Drawable f18017c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Drawable f18018d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f18019e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f18020f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f18021g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Drawable f18022h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f18023i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f18024j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f18025k;

    public e(c cVar, int i6) {
        this(cVar, i6, null, null, null, null, null, null, false, false, false, 2044);
    }

    @Override // n2.d
    public final void a(boolean z2) {
        this.f18023i = z2;
    }

    @Override // n2.d
    public final void b(boolean z2) {
        this.f18024j = z2;
    }

    @Override // n2.d
    public final int d() {
        return this.f18016b;
    }

    @Override // n2.d
    public final Drawable e() {
        return this.f18022h;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!k.d(e.class, obj != null ? obj.getClass() : null)) {
            return false;
        }
        k.k(obj, "null cannot be cast to non-null type androidx.picker.model.AppInfoDataImpl");
        e eVar = (e) obj;
        return k.d(this.f18015a, eVar.f18015a) && this.f18016b == eVar.f18016b && k.d(this.f18017c, eVar.f18017c) && k.d(this.f18018d, eVar.f18018d) && k.d(this.f18019e, eVar.f18019e) && k.d(this.f18020f, eVar.f18020f) && k.d(this.f18021g, eVar.f18021g) && k.d(this.f18022h, eVar.f18022h) && this.f18023i == eVar.f18023i && this.f18024j == eVar.f18024j && this.f18025k == eVar.f18025k;
    }

    @Override // n2.b
    public final c f() {
        return this.f18015a;
    }

    @Override // n2.d
    public final boolean g() {
        return this.f18023i;
    }

    @Override // n2.d
    public final Drawable getIcon() {
        return this.f18017c;
    }

    @Override // n2.d
    public final String getLabel() {
        return this.f18019e;
    }

    @Override // n2.d
    public final boolean h() {
        return this.f18025k;
    }

    public final int hashCode() {
        int iHashCode = ((this.f18015a.hashCode() * 31) + this.f18016b) * 31;
        Drawable drawable = this.f18017c;
        int iHashCode2 = (iHashCode + (drawable != null ? drawable.hashCode() : 0)) * 31;
        Drawable drawable2 = this.f18018d;
        int iHashCode3 = (iHashCode2 + (drawable2 != null ? drawable2.hashCode() : 0)) * 31;
        String str = this.f18019e;
        int iHashCode4 = (iHashCode3 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f18020f;
        int iHashCode5 = (iHashCode4 + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f18021g;
        int iHashCode6 = (iHashCode5 + (str3 != null ? str3.hashCode() : 0)) * 31;
        Drawable drawable3 = this.f18022h;
        return Boolean.hashCode(this.f18025k) + ((Boolean.hashCode(this.f18024j) + ((Boolean.hashCode(this.f18023i) + ((iHashCode6 + (drawable3 != null ? drawable3.hashCode() : 0)) * 31)) * 31)) * 31);
    }

    @Override // n2.d
    public final String i() {
        return this.f18021g;
    }

    @Override // n2.d
    public final boolean j() {
        return this.f18024j;
    }

    @Override // n2.d
    public final Drawable k() {
        return this.f18018d;
    }

    @Override // n2.d
    public final String m() {
        return this.f18020f;
    }

    @Override // n2.d
    public final String o() {
        return f().f18012e;
    }

    @Override // n2.d
    public final void setIcon(Drawable drawable) {
        this.f18017c = drawable;
    }

    @Override // n2.d
    public final void setLabel(String str) {
        this.f18019e = str;
    }

    public e(c cVar, int i6, Drawable drawable, Drawable drawable2, String str, String str2, String str3, Drawable drawable3, boolean z2, boolean z3, boolean z9, int i10) {
        i6 = (i10 & 2) != 0 ? 0 : i6;
        drawable = (i10 & 4) != 0 ? null : drawable;
        drawable2 = (i10 & 8) != 0 ? null : drawable2;
        str = (i10 & 16) != 0 ? null : str;
        str2 = (i10 & 32) != 0 ? null : str2;
        str3 = (i10 & 64) != 0 ? null : str3;
        drawable3 = (i10 & 128) != 0 ? null : drawable3;
        z2 = (i10 & 256) != 0 ? false : z2;
        z3 = (i10 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? false : z3;
        z9 = (i10 & 1024) != 0 ? false : z9;
        k.m(cVar, "appInfo");
        this.f18015a = cVar;
        this.f18016b = i6;
        this.f18017c = drawable;
        this.f18018d = drawable2;
        this.f18019e = str;
        this.f18020f = str2;
        this.f18021g = str3;
        this.f18022h = drawable3;
        this.f18023i = z2;
        this.f18024j = z3;
        this.f18025k = z9;
    }
}

package yj;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Parcel;
import android.os.Parcelable;
import com.samsung.android.cocktailbar.Cocktail;
import java.util.Objects;
import p3.l;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new l(14);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f26149e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f26150h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f26151i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f26152j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ComponentName f26153k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f26154l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f26155m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f26156n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ComponentName f26157o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f26158p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f26159q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f26160r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f26161s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f26162t;

    public b(Parcel parcel) {
        this.f26149e = parcel.readInt();
        this.f26153k = (ComponentName) parcel.readParcelable(ComponentName.class.getClassLoader());
        this.f26152j = parcel.readInt();
        this.f26150h = parcel.readInt();
        this.f26154l = parcel.readBoolean();
        this.f26151i = parcel.readInt();
        this.f26156n = parcel.readString();
        this.f26157o = (ComponentName) parcel.readParcelable(ComponentName.class.getClassLoader());
        this.f26155m = parcel.readBoolean();
        this.f26158p = parcel.readInt();
        this.f26159q = parcel.readBoolean();
        this.f26160r = parcel.readBoolean();
        this.f26161s = parcel.readInt();
        this.f26162t = parcel.readBoolean();
    }

    public final String a() {
        ComponentName componentName = this.f26153k;
        return componentName == null ? "" : componentName.getClassName();
    }

    public final int b() {
        return this.f26149e;
    }

    public final int c() {
        return this.f26158p;
    }

    public final ComponentName d() {
        return this.f26157o;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String e() {
        return this.f26156n;
    }

    public final boolean equals(Object obj) {
        ComponentName componentName;
        if ((obj instanceof b) && (componentName = this.f26153k) != null) {
            return componentName.getClassName().equals(((b) obj).f26153k.getClassName());
        }
        return false;
    }

    public final String f() {
        ComponentName componentName = this.f26153k;
        return componentName == null ? "" : componentName.getPackageName();
    }

    public final int g() {
        return this.f26152j;
    }

    public final boolean h() {
        return this.f26159q;
    }

    public final int hashCode() {
        ComponentName componentName = this.f26153k;
        return Objects.hashCode(componentName == null ? Integer.valueOf(this.f26149e) : componentName.getClassName());
    }

    public final boolean i() {
        return this.f26155m;
    }

    public final void j(int i6) {
        this.f26161s = i6;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f26149e);
        parcel.writeParcelable(this.f26153k, i6);
        parcel.writeInt(this.f26152j);
        parcel.writeInt(this.f26150h);
        parcel.writeBoolean(this.f26154l);
        parcel.writeInt(this.f26151i);
        parcel.writeString(this.f26156n);
        parcel.writeParcelable(this.f26157o, i6);
        parcel.writeBoolean(this.f26155m);
        parcel.writeInt(this.f26158p);
        parcel.writeBoolean(this.f26159q);
        parcel.writeBoolean(this.f26160r);
        parcel.writeInt(this.f26161s);
        parcel.writeBoolean(this.f26162t);
    }

    public b(Context context, Cocktail cocktail) {
        this.f26149e = cocktail.getCocktailId();
        ComponentName provider = cocktail.getProvider();
        this.f26153k = provider;
        int iY = hi.a.Y(cocktail.getUid());
        this.f26152j = iY;
        this.f26150h = cocktail.getProviderInfo().previewImage;
        this.f26154l = cocktail.getProviderInfo().cscPreviewImage;
        this.f26151i = cocktail.getUid();
        this.f26156n = hi.a.u(cocktail.getProviderInfo().label, iY, context, provider == null ? null : provider.getPackageName());
        this.f26157o = cocktail.getProviderInfo().configure;
        ApplicationInfo applicationInfoB = tm.a.D().b(provider != null ? provider.getPackageName() : null, iY);
        this.f26155m = (applicationInfoB == null || (applicationInfoB.flags & 129) == 0) ? false : true;
        this.f26158p = cocktail.getProviderInfo().cocktailWidth;
        this.f26162t = cocktail.getProviderInfo().labelHide;
        this.f26159q = false;
        this.f26160r = false;
        this.f26161s = -1;
    }
}

package n2;

import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.media.m;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Parcelable {
    public static final Parcelable.Creator<c> CREATOR;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f18012e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f18013h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f18014i;

    static {
        new e2.b(2, 0);
        CREATOR = new m(17);
    }

    public c(String str, int i6, String str2) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(str2, "activityName");
        this.f18012e = str;
        this.f18013h = str2;
        this.f18014i = i6;
    }

    public final int a() {
        return this.f18014i;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return k.d(this.f18012e, cVar.f18012e) && k.d(this.f18013h, cVar.f18013h) && this.f18014i == cVar.f18014i;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f18014i) + i4.e.f(this.f18013h, this.f18012e.hashCode() * 31, 31);
    }

    public final String toString() {
        return "AppInfo(packageName=" + this.f18012e + ", activityName=" + this.f18013h + ", user=" + this.f18014i + ')';
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "out");
        parcel.writeString(this.f18012e);
        parcel.writeString(this.f18013h);
        parcel.writeInt(this.f18014i);
    }
}

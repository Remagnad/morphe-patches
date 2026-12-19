package g7;

import android.app.Activity;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;
import java.util.regex.Pattern;
import p3.l;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new l(12);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Pattern f11635i = Pattern.compile("^[a-zA-Z][a-zA-Z0-9_]+");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f11636e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f11637h;

    static {
        Pattern.compile("^([a-z]+[.])+[A-Z][a-zA-Z0-9]+");
        Pattern.compile("^[a-zA-Z][a-zA-Z0-9_]+");
    }

    public b(String str, String str2) {
        this.f11636e = str;
        this.f11637h = str2;
    }

    public static Bundle a(b bVar) {
        if (bVar == null) {
            throw new NullPointerException("MetricKey cannot be null.");
        }
        Bundle bundle = new Bundle();
        bundle.putInt("MetricKey_version", 1);
        bundle.putString("MetricKey_name", bVar.f11636e);
        bundle.putString("MetricKey_screenName", bVar.f11637h);
        return bundle;
    }

    public static b b(Activity activity, String str) {
        String className = activity.getComponentName().getClassName();
        k9.a.f(str, 5, 30, "MetricKey.name");
        s.e("Invalid MetricKey, only alpha numeric characters are allowed.", f11635i.matcher(str).matches());
        return new b(str, className);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        Object obj2 = bVar.f11636e;
        String str = this.f11636e;
        if (str == obj2 || (str != null && str.equals(obj2))) {
            String str2 = this.f11637h;
            String str3 = bVar.f11637h;
            if (str2 == str3 || (str2 != null && str2.equals(str3))) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f11636e, this.f11637h});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.f11636e);
        parcel.writeString(this.f11637h);
    }
}

package md;

import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f17738a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final UserHandle f17739b;

    public b(String str, UserHandle userHandle) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "user");
        this.f17738a = str;
        this.f17739b = userHandle;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return gi.k.d(this.f17738a, bVar.f17738a) && gi.k.d(this.f17739b, bVar.f17739b);
    }

    public final int hashCode() {
        return this.f17739b.hashCode() + (this.f17738a.hashCode() * 31);
    }

    public final String toString() {
        return "PendingPackageKey(packageName=" + this.f17738a + ", user=" + this.f17739b + ")";
    }
}

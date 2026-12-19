package tc;

import android.content.Intent;
import android.graphics.drawable.Drawable;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f23020a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f23021b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Intent f23022c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f23023d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f23024e;

    public a(Drawable drawable, String str, Intent intent, String str2, String str3) {
        this.f23020a = drawable;
        this.f23021b = str;
        this.f23022c = intent;
        this.f23023d = str2;
        this.f23024e = str3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return k.d(this.f23020a, aVar.f23020a) && k.d(this.f23021b, aVar.f23021b) && k.d(this.f23022c, aVar.f23022c) && k.d(this.f23023d, aVar.f23023d) && k.d(this.f23024e, aVar.f23024e);
    }

    public final int hashCode() {
        Drawable drawable = this.f23020a;
        int iHashCode = (drawable == null ? 0 : drawable.hashCode()) * 31;
        String str = this.f23021b;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        Intent intent = this.f23022c;
        int iHashCode3 = (iHashCode2 + (intent == null ? 0 : intent.hashCode())) * 31;
        String str2 = this.f23023d;
        int iHashCode4 = (iHashCode3 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.f23024e;
        return iHashCode4 + (str3 != null ? str3.hashCode() : 0);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("HandOffItem(icon=");
        sb2.append(this.f23020a);
        sb2.append(", sender=");
        sb2.append(this.f23021b);
        sb2.append(", intent=");
        sb2.append(this.f23022c);
        sb2.append(", label=");
        sb2.append(this.f23023d);
        sb2.append(", packageName=");
        return com.honeyspace.ui.common.parser.a.m(sb2, this.f23024e, ")");
    }
}

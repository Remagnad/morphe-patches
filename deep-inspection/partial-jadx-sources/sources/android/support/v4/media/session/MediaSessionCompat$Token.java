package android.support.v4.media.session;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class MediaSessionCompat$Token implements Parcelable {
    public static final Parcelable.Creator<MediaSessionCompat$Token> CREATOR = new d(2);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f599h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f598e = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public t3.c f600i = null;

    public MediaSessionCompat$Token(Parcelable parcelable) {
        this.f599h = parcelable;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MediaSessionCompat$Token)) {
            return false;
        }
        MediaSessionCompat$Token mediaSessionCompat$Token = (MediaSessionCompat$Token) obj;
        Object obj2 = this.f599h;
        if (obj2 == null) {
            return mediaSessionCompat$Token.f599h == null;
        }
        Object obj3 = mediaSessionCompat$Token.f599h;
        if (obj3 == null) {
            return false;
        }
        return obj2.equals(obj3);
    }

    public final int hashCode() {
        Object obj = this.f599h;
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable((Parcelable) this.f599h, i6);
    }
}

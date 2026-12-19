package android.support.v4.media;

import android.graphics.Bitmap;
import android.media.MediaDescription;
import android.net.Uri;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class MediaDescriptionCompat implements Parcelable {
    public static final Parcelable.Creator<MediaDescriptionCompat> CREATOR = new m(1);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f550e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CharSequence f551h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CharSequence f552i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CharSequence f553j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Bitmap f554k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Uri f555l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Bundle f556m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Uri f557n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public MediaDescription f558o;

    public MediaDescriptionCompat(String str, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3, Bitmap bitmap, Uri uri, Bundle bundle, Uri uri2) {
        this.f550e = str;
        this.f551h = charSequence;
        this.f552i = charSequence2;
        this.f553j = charSequence3;
        this.f554k = bitmap;
        this.f555l = uri;
        this.f556m = bundle;
        this.f557n = uri2;
    }

    public static MediaDescriptionCompat a(Object obj) {
        Bundle bundle;
        if (obj == null) {
            return null;
        }
        MediaDescription mediaDescription = (MediaDescription) obj;
        String strG = s.g(mediaDescription);
        CharSequence charSequenceI = s.i(mediaDescription);
        CharSequence charSequenceH = s.h(mediaDescription);
        CharSequence charSequenceC = s.c(mediaDescription);
        Bitmap bitmapE = s.e(mediaDescription);
        Uri uriF = s.f(mediaDescription);
        Bundle bundleD = s.d(mediaDescription);
        if (bundleD != null) {
            bundleD = xn.s.i0(bundleD);
        }
        Uri uriA = bundleD != null ? (Uri) bundleD.getParcelable("android.support.v4.media.description.MEDIA_URI") : null;
        if (uriA == null) {
            bundle = bundleD;
        } else if (bundleD.containsKey("android.support.v4.media.description.NULL_BUNDLE_FLAG") && bundleD.size() == 2) {
            bundle = null;
        } else {
            bundleD.remove("android.support.v4.media.description.MEDIA_URI");
            bundleD.remove("android.support.v4.media.description.NULL_BUNDLE_FLAG");
            bundle = bundleD;
        }
        if (uriA == null) {
            uriA = t.a(mediaDescription);
        }
        MediaDescriptionCompat mediaDescriptionCompat = new MediaDescriptionCompat(strG, charSequenceI, charSequenceH, charSequenceC, bitmapE, uriF, bundle, uriA);
        mediaDescriptionCompat.f558o = mediaDescription;
        return mediaDescriptionCompat;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        return ((Object) this.f551h) + ", " + ((Object) this.f552i) + ", " + ((Object) this.f553j);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        MediaDescription mediaDescriptionA = this.f558o;
        if (mediaDescriptionA == null) {
            MediaDescription.Builder builderB = s.b();
            s.n(builderB, this.f550e);
            s.p(builderB, this.f551h);
            s.o(builderB, this.f552i);
            s.j(builderB, this.f553j);
            s.l(builderB, this.f554k);
            s.m(builderB, this.f555l);
            s.k(builderB, this.f556m);
            t.b(builderB, this.f557n);
            mediaDescriptionA = s.a(builderB);
            this.f558o = mediaDescriptionA;
        }
        mediaDescriptionA.writeToParcel(parcel, i6);
    }
}

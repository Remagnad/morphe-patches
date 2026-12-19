package android.support.v4.media;

import android.media.MediaDescription;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.k3;
import androidx.appcompat.widget.m0;
import androidx.appcompat.widget.t3;
import androidx.appcompat.widget.y3;
import androidx.fragment.app.d1;
import androidx.fragment.app.u0;
import androidx.fragment.app.z0;
import androidx.picker.widget.y1;
import androidx.recyclerview.widget.c3;
import androidx.recyclerview.widget.d3;
import androidx.recyclerview.widget.s0;
import s2.f0;
import s2.g0;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Parcelable.Creator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f584a;

    public /* synthetic */ m(int i6) {
        this.f584a = i6;
    }

    @Override // android.os.Parcelable.Creator
    public final Object createFromParcel(Parcel parcel) {
        switch (this.f584a) {
            case 0:
                return new MediaBrowserCompat$MediaItem(parcel);
            case 1:
                return MediaDescriptionCompat.a(MediaDescription.CREATOR.createFromParcel(parcel));
            case 2:
                return new MediaMetadataCompat(parcel);
            case 3:
                return new RatingCompat(parcel.readInt(), parcel.readFloat());
            case 4:
                return new a.c(parcel);
            case 5:
                return new androidx.activity.result.a(parcel);
            case 6:
                return new androidx.activity.result.k(parcel);
            case 7:
                return new m0(parcel);
            case 8:
                return new k3(parcel);
            case 9:
                return new t3(parcel);
            case 10:
                return new y3(parcel);
            case 11:
                return new c1.m(parcel);
            case 12:
                return new androidx.fragment.app.b(parcel);
            case 13:
                return new androidx.fragment.app.c(parcel);
            case 14:
                return new u0(parcel);
            case 15:
                return new z0(parcel);
            case 16:
                return new d1(parcel);
            case 17:
                gi.k.m(parcel, "parcel");
                return new n2.c(parcel.readString(), parcel.readInt(), parcel.readString());
            case 18:
                return new androidx.picker.widget.m0(parcel);
            case 19:
                return new y1(parcel);
            case 20:
                return new s2.c(parcel);
            case 21:
                return new s2.d(parcel);
            case 22:
                return new s2.f(parcel);
            case 23:
                return new s2.h(parcel);
            case 24:
                return new s2.q(parcel);
            case 25:
                return new f0(parcel);
            case 26:
                return new g0(parcel);
            case 27:
                return new s0(parcel);
            case 28:
                return new c3(parcel);
            default:
                return new d3(parcel);
        }
    }

    @Override // android.os.Parcelable.Creator
    public final Object[] newArray(int i6) {
        switch (this.f584a) {
            case 0:
                return new MediaBrowserCompat$MediaItem[i6];
            case 1:
                return new MediaDescriptionCompat[i6];
            case 2:
                return new MediaMetadataCompat[i6];
            case 3:
                return new RatingCompat[i6];
            case 4:
                return new a.c[i6];
            case 5:
                return new androidx.activity.result.a[i6];
            case 6:
                return new androidx.activity.result.k[i6];
            case 7:
                return new m0[i6];
            case 8:
                return new k3[i6];
            case 9:
                return new t3[i6];
            case 10:
                return new y3[i6];
            case 11:
                return new c1.m[i6];
            case 12:
                return new androidx.fragment.app.b[i6];
            case 13:
                return new androidx.fragment.app.c[i6];
            case 14:
                return new u0[i6];
            case 15:
                return new z0[i6];
            case 16:
                return new d1[i6];
            case 17:
                return new n2.c[i6];
            case 18:
                return new androidx.picker.widget.m0[i6];
            case 19:
                return new y1[i6];
            case 20:
                return new s2.c[i6];
            case 21:
                return new s2.d[i6];
            case 22:
                return new s2.f[i6];
            case 23:
                return new s2.h[i6];
            case 24:
                return new s2.q[i6];
            case 25:
                return new f0[i6];
            case 26:
                return new g0[i6];
            case 27:
                return new s0[i6];
            case 28:
                return new c3[i6];
            default:
                return new d3[i6];
        }
    }
}

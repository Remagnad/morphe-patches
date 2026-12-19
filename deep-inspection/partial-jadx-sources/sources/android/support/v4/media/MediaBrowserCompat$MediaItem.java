package android.support.v4.media;

import android.media.browse.MediaBrowser;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MediaBrowserCompat$MediaItem implements Parcelable {
    public static final Parcelable.Creator<MediaBrowserCompat$MediaItem> CREATOR = new m(0);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f548e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MediaDescriptionCompat f549h;

    public MediaBrowserCompat$MediaItem(MediaDescriptionCompat mediaDescriptionCompat, int i6) {
        if (mediaDescriptionCompat == null) {
            throw new IllegalArgumentException("description cannot be null");
        }
        if (TextUtils.isEmpty(mediaDescriptionCompat.f550e)) {
            throw new IllegalArgumentException("description must have a non-empty media id");
        }
        this.f548e = i6;
        this.f549h = mediaDescriptionCompat;
    }

    public static ArrayList a(List list) {
        MediaBrowserCompat$MediaItem mediaBrowserCompat$MediaItem;
        if (list == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        for (Object obj : list) {
            if (obj != null) {
                MediaBrowser.MediaItem mediaItem = (MediaBrowser.MediaItem) obj;
                mediaBrowserCompat$MediaItem = new MediaBrowserCompat$MediaItem(MediaDescriptionCompat.a(a.a(mediaItem)), a.b(mediaItem));
            } else {
                mediaBrowserCompat$MediaItem = null;
            }
            arrayList.add(mediaBrowserCompat$MediaItem);
        }
        return arrayList;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        return "MediaItem{mFlags=" + this.f548e + ", mDescription=" + this.f549h + '}';
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f548e);
        this.f549h.writeToParcel(parcel, i6);
    }

    public MediaBrowserCompat$MediaItem(Parcel parcel) {
        this.f548e = parcel.readInt();
        this.f549h = MediaDescriptionCompat.CREATOR.createFromParcel(parcel);
    }
}

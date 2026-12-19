package android.support.v4.media;

import android.os.Bundle;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
class MediaBrowserCompat$ItemReceiver extends a.c {
    @Override // a.c
    public final void a(int i6, Bundle bundle) {
        if (bundle != null) {
            bundle = xn.s.i0(bundle);
        }
        if (i6 != 0 || bundle == null || !bundle.containsKey("media_item")) {
            throw null;
        }
        Parcelable parcelable = bundle.getParcelable("media_item");
        if (parcelable != null && !(parcelable instanceof MediaBrowserCompat$MediaItem)) {
            throw null;
        }
        throw null;
    }
}

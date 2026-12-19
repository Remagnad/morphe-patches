package android.support.v4.media;

import android.media.browse.MediaBrowser;
import android.os.Bundle;
import f9.a2;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class p extends MediaBrowser.SubscriptionCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a2 f591a;

    public p(a2 a2Var) {
        this.f591a = a2Var;
    }

    @Override // android.media.browse.MediaBrowser.SubscriptionCallback
    public final void onChildrenLoaded(String str, List list) {
        List listEmptyList;
        a2 a2Var = this.f591a;
        WeakReference weakReference = a2Var.f10436c;
        o oVar = weakReference == null ? null : (o) weakReference.get();
        if (oVar == null) {
            a2Var.a(str, MediaBrowserCompat$MediaItem.a(list));
            return;
        }
        ArrayList arrayListA = MediaBrowserCompat$MediaItem.a(list);
        ArrayList arrayList = oVar.f589a;
        ArrayList arrayList2 = oVar.f590b;
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            Bundle bundle = (Bundle) arrayList2.get(i6);
            if (bundle == null) {
                a2Var.a(str, arrayListA);
            } else {
                if (arrayListA == null) {
                    listEmptyList = null;
                } else {
                    int i10 = bundle.getInt("android.media.browse.extra.PAGE", -1);
                    int i11 = bundle.getInt("android.media.browse.extra.PAGE_SIZE", -1);
                    if (i10 == -1 && i11 == -1) {
                        listEmptyList = arrayListA;
                    } else {
                        int i12 = i11 * i10;
                        int size = i12 + i11;
                        if (i10 < 0 || i11 < 1 || i12 >= arrayListA.size()) {
                            listEmptyList = Collections.emptyList();
                        } else {
                            if (size > arrayListA.size()) {
                                size = arrayListA.size();
                            }
                            listEmptyList = arrayListA.subList(i12, size);
                        }
                    }
                }
                a2Var.b(str, listEmptyList, bundle);
            }
        }
    }

    @Override // android.media.browse.MediaBrowser.SubscriptionCallback
    public final void onError(String str) {
        this.f591a.c(str);
    }
}

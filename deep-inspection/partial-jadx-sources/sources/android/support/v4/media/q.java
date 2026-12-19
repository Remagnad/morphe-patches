package android.support.v4.media;

import android.os.Bundle;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import f9.a2;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class q extends p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a2 f592b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(a2 a2Var) {
        super(a2Var);
        this.f592b = a2Var;
    }

    @Override // android.media.browse.MediaBrowser.SubscriptionCallback
    public final void onChildrenLoaded(String str, List list, Bundle bundle) {
        xn.s.q(bundle);
        this.f592b.b(str, MediaBrowserCompat$MediaItem.a(list), bundle);
    }

    @Override // android.media.browse.MediaBrowser.SubscriptionCallback
    public final void onError(String str, Bundle bundle) {
        xn.s.q(bundle);
        a2 a2Var = this.f592b;
        a2Var.getClass();
        gi.k.m(str, "parentId");
        gi.k.m(bundle, ParserConstants.ATTR_OPTIONS);
        Log.i(a2Var.f10437d.f10442d, "onError2()");
        a2Var.c(str);
    }
}

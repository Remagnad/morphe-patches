package vb;

import com.honeyspace.common.log.LogTag;
import gi.k;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends ig.d implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f24420e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final WeakReference f24421h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WeakReference f24422i;

    public f(g gVar, g gVar2) {
        k.m(gVar, "moveUpdate");
        k.m(gVar2, "stateChange");
        this.f24420e = "PageOverlayMover";
        this.f24421h = new WeakReference(gVar);
        this.f24422i = new WeakReference(gVar2);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24420e;
    }
}

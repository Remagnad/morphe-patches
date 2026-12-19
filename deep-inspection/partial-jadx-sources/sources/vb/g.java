package vb;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.SPayHandler;
import gi.k;
import kotlin.jvm.internal.j;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class g extends j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24423e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(int i6, Object obj) {
        super(1, obj, h.class, "onOverlayMoveUpdated", "onOverlayMoveUpdated(I)V");
        this.f24423e = i6;
        if (i6 != 1) {
        } else {
            super(1, obj, h.class, "onOverlayStateChanged", "onOverlayStateChanged(I)V");
        }
    }

    public final void a(int i6) {
        String str;
        switch (this.f24423e) {
            case 0:
                h hVar = (h) this.receiver;
                hVar.getClass();
                LogTagBuildersKt.info(hVar, "onOverlayMoveUpdated : " + i6);
                hVar.f24435r.offer(Integer.valueOf(i6));
                if (i6 == 0) {
                    SPayHandler sPayHandler = hVar.f24436s;
                    if (sPayHandler != null) {
                        sPayHandler.updateSpayHandler();
                        return;
                    } else {
                        k.Z("sPayHandler");
                        throw null;
                    }
                }
                return;
            default:
                h hVar2 = (h) this.receiver;
                hVar2.getClass();
                int i10 = 1;
                if (i6 == 0) {
                    str = "HIDE";
                } else if (i6 == 1) {
                    str = "MOVE_TO_SHOW";
                } else if (i6 != 2) {
                    str = i6 != 3 ? "INVALID" : "SHOW";
                } else {
                    str = "MOVE_TO_HIDE";
                }
                LogTagBuildersKt.info(hVar2, "onOverlayStateChanged[" + str + "]");
                int i11 = hVar2.f24429l;
                hVar2.f24429l = i6;
                if (i6 != 0) {
                    if ((i6 == 1 || i6 == 2) && i11 != i6) {
                        View view = hVar2.f24432o;
                        if (view != null) {
                            view.post(new e(hVar2, i10));
                            return;
                        } else {
                            k.Z("contentView");
                            throw null;
                        }
                    }
                    return;
                }
                hVar2.f24435r.clear();
                um.c cVar = hVar2.f24437t;
                if (cVar != null) {
                    cVar.invoke(Float.valueOf(0.0f));
                }
                View view2 = hVar2.f24432o;
                if (view2 != null) {
                    view2.post(new e(hVar2, 0));
                    return;
                } else {
                    k.Z("contentView");
                    throw null;
                }
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        n nVar = n.f17980a;
        switch (this.f24423e) {
            case 0:
                a(((Number) obj).intValue());
                break;
            default:
                a(((Number) obj).intValue());
                break;
        }
        return nVar;
    }
}

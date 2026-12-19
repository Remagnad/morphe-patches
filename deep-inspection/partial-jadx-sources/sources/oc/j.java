package oc;

import android.view.View;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18889e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ s f18890h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(s sVar, int i6) {
        super(1);
        this.f18889e = i6;
        this.f18890h = sVar;
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f18889e) {
            case 0:
                invoke(((Boolean) obj).booleanValue());
                break;
            default:
                invoke(((Boolean) obj).booleanValue());
                break;
        }
        return nVar;
    }

    public final void invoke(boolean z2) {
        int i6 = this.f18889e;
        s sVar = this.f18890h;
        switch (i6) {
            case 0:
                if (!z2) {
                    s.a(sVar);
                    return;
                } else {
                    BuildersKt__Builders_commonKt.launch$default(sVar.getHoneyPotScope(), null, null, new i(sVar, null), 3, null);
                    return;
                }
            default:
                if (!z2) {
                    f fVar = sVar.w;
                    if (fVar != null) {
                        fVar.b();
                        return;
                    } else {
                        gi.k.Z("overlayAppsBlur");
                        throw null;
                    }
                }
                f fVar2 = sVar.w;
                if (fVar2 != null) {
                    fVar2.c();
                    lc.a aVar = sVar.f18917u;
                    if (aVar != null) {
                        boolean z3 = sVar.f18918v;
                        View view = aVar.f16826e;
                        if (z3) {
                            view.setVisibility(4);
                        } else {
                            view.setAlpha(0.0f);
                        }
                        aVar.f16828i.setAlpha(0.0f);
                        return;
                    }
                    gi.k.Z("overlayAppsBinding");
                    throw null;
                }
                gi.k.Z("overlayAppsBlur");
                throw null;
        }
    }
}

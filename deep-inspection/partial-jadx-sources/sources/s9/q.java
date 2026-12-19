package s9;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class q extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22256e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f22257h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Intent f22258i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f22259j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q(kotlin.jvm.internal.z zVar, Intent intent, i0 i0Var, int i6) {
        super(1);
        this.f22256e = i6;
        this.f22257h = zVar;
        this.f22258i = intent;
        this.f22259j = i0Var;
    }

    public final void invoke(View view) {
        int i6 = this.f22256e;
        i0 i0Var = this.f22259j;
        Intent intent = this.f22258i;
        kotlin.jvm.internal.z zVar = this.f22257h;
        switch (i6) {
            case 0:
                gi.k.m(view, "v");
                ((um.a) zVar.f16619e).mo181invoke();
                if (intent != null) {
                    intent.addFlags(335544320);
                    try {
                        Context context = view.getContext();
                        gi.k.l(context, "v.context");
                        uh.a.g0(context, intent, i0Var.f22182i);
                    } catch (Exception e3) {
                        LogTagBuildersKt.info(i0Var, "searchInApp Exception" + e3);
                    }
                }
                break;
            default:
                gi.k.m(view, "v");
                ((um.a) zVar.f16619e).mo181invoke();
                if (intent != null) {
                    try {
                        intent.addFlags(335544320);
                        Context context2 = view.getContext();
                        gi.k.l(context2, "v.context");
                        uh.a.g0(context2, intent, i0Var.f22182i);
                    } catch (Exception e10) {
                        LogTagBuildersKt.info(i0Var, "searchInApp Exception" + e10);
                        return;
                    }
                }
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22256e) {
            case 0:
                invoke((View) obj);
                break;
            default:
                invoke((View) obj);
                break;
        }
        return nVar;
    }
}

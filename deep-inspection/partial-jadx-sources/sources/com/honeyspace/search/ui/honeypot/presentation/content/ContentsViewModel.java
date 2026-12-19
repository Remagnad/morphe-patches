package com.honeyspace.search.ui.honeypot.presentation.content;

import android.content.Context;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import e0.g;
import f9.f0;
import f9.l0;
import gi.k;
import j8.j0;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import nm.m;
import nm.o;
import o9.f;
import o9.p;
import o9.q;
import s9.b1;
import s9.i0;
import s9.n0;
import s9.r0;
import s9.t0;
import s9.u0;
import s9.y0;
import s9.z0;
import uh.a;

/* JADX INFO: loaded from: classes.dex */
public final class ContentsViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p f6322e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i0 f6323h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q f6324i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final f f6325j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f0 f6326k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final l0 f6327l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ArrayList f6328m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List f6329n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public String f6330o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public n0 f6331p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public List f6332q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f6333r;

    @Inject
    public ContentsViewModel(@ApplicationContext Context context, p pVar, i0 i0Var, q qVar, f fVar, f0 f0Var, l0 l0Var) {
        k.m(context, "context");
        k.m(pVar, "resultDataManager");
        k.m(i0Var, "cardFactory");
        k.m(qVar, "resultRankManager");
        k.m(fVar, "commandViewProvider");
        k.m(f0Var, "invalidateManager");
        k.m(l0Var, "netflixManager");
        this.f6322e = pVar;
        this.f6323h = i0Var;
        this.f6324i = qVar;
        this.f6325j = fVar;
        this.f6326k = f0Var;
        this.f6327l = l0Var;
        this.f6328m = new ArrayList();
        o oVar = o.f18313e;
        this.f6329n = oVar;
        this.f6330o = "";
        this.f6332q = oVar;
        this.f6333r = 2;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), Dispatchers.getDefault(), null, new r0(this, context, null), 2, null);
        i0Var.f22187n = new t0(this, context);
        i0Var.f22188o = fVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(Context context, ContentsViewModel contentsViewModel, List list, Continuation continuation) {
        u0 u0Var;
        contentsViewModel.getClass();
        if (continuation instanceof u0) {
            u0Var = (u0) continuation;
            int i6 = u0Var.f22295k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                u0Var.f22295k = i6 - Integer.MIN_VALUE;
            } else {
                u0Var = new u0(contentsViewModel, continuation);
            }
        } else {
            u0Var = new u0(contentsViewModel, continuation);
        }
        Object obj = u0Var.f22293i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = u0Var.f22295k;
        if (i10 == 0) {
            a.l0(obj);
            LogTagBuildersKt.debug(contentsViewModel, "updateCardList: ".concat(m.M0(list, ",\n", null, null, j0.G, 30)));
            b1 b1Var = new b1(contentsViewModel.f6332q, list);
            y0 y0Var = new y0(contentsViewModel, context);
            u0Var.f22291e = contentsViewModel;
            u0Var.f22292h = list;
            u0Var.f22295k = 1;
            if (b1Var.a(y0Var, u0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list = u0Var.f22292h;
            contentsViewModel = u0Var.f22291e;
            a.l0(obj);
        }
        contentsViewModel.f6328m = m.X0(m.R0(contentsViewModel.f6328m, new g(8, contentsViewModel)));
        contentsViewModel.f6332q = list;
        return n.f17980a;
    }

    public final void b(int i6) {
        com.honeyspace.ui.common.parser.a.u(i6, "deviceMode");
        this.f6333r = i6;
        i0 i0Var = this.f6323h;
        i0Var.getClass();
        s9.g gVar = i0Var.f22181h;
        gVar.getClass();
        gVar.f22169g = i6;
        boolean z2 = i6 == 3;
        f9.f fVar = gVar.f22165c;
        fVar.f10513l = z2;
        fVar.a();
    }

    public final void c(z0 z0Var) {
        k.m(z0Var, "controller");
        i0 i0Var = this.f6323h;
        i0Var.getClass();
        i0Var.f22182i.f22145t = z0Var;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "ContentsViewModel";
    }
}

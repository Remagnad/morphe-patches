package fb;

import android.view.View;
import cb.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import eb.a2;
import eb.c2;
import gi.k;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements g, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i0 f10951e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.f f10952h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c2 f10953i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f10954j;

    public d(i0 i0Var, a2 a2Var, c2 c2Var) {
        k.m(i0Var, "viewModel");
        this.f10951e = i0Var;
        this.f10952h = a2Var;
        this.f10953i = c2Var;
        this.f10954j = "HomeAppOpenFolderLongClickAction";
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // fb.g
    public final void a(View view, n nVar) {
        k.m(view, "view");
        i0 i0Var = this.f10951e;
        if (i0Var.N0()) {
            LogTagBuildersKt.info(this, "skip open folder item long click while dragging");
            return;
        }
        if (QuickOptionUtil.Companion.isShowQuickOption() && !i0Var.O0()) {
            LogTagBuildersKt.info(this, "skip open folder item long click while showing quickoption");
            return;
        }
        MultiSelectMode multiSelectMode = (MultiSelectMode) i0Var.f13065e0.getValue();
        boolean z2 = multiSelectMode != null && multiSelectMode.getVisibility();
        um.f fVar = this.f10952h;
        if (z2) {
            fVar.invoke(nVar.d(), view, 0);
            i0Var.v0(null, true);
            return;
        }
        c2 c2Var = this.f10953i;
        if (c2Var != null) {
            c2Var.f9306a.invoke(view, nVar.d(), nVar);
        } else {
            i0Var.d1(view, nVar.d());
            fVar.invoke(nVar.d(), view, 0);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f10954j;
    }
}

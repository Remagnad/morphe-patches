package s8;

import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class o extends com.android.wm.shell.splitscreen.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p f22061e;

    public o(p pVar) {
        this.f22061e = pVar;
    }

    @Override // com.android.wm.shell.splitscreen.g
    public final void onStagePositionChanged(int i6, int i10) {
        p pVar = this.f22061e;
        BuildersKt__Builders_commonKt.launch$default(pVar.f22062e, null, null, new m(pVar, i6, i10, null), 3, null);
    }

    @Override // com.android.wm.shell.splitscreen.g
    public final void onTaskStageChanged(int i6, int i10, boolean z2) {
        p pVar = this.f22061e;
        BuildersKt__Builders_commonKt.launch$default(pVar.f22062e, null, null, new n(pVar, i6, i10, z2, null), 3, null);
    }
}

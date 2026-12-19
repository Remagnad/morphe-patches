package s8;

import android.app.ActivityManager;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class h extends g5.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k f22037e;

    public h(k kVar) {
        this.f22037e = kVar;
    }

    @Override // g5.g
    public final void M() {
        k kVar = this.f22037e;
        BuildersKt__Builders_commonKt.launch$default(kVar.f22041e, null, null, new e(kVar, null), 3, null);
    }

    @Override // g5.g
    public final void f(ActivityManager.RunningTaskInfo runningTaskInfo) {
        gi.k.m(runningTaskInfo, "taskInfo");
        k kVar = this.f22037e;
        BuildersKt__Builders_commonKt.launch$default(kVar.f22041e, kVar.f22045k, null, new g(kVar, runningTaskInfo, null), 2, null);
    }

    @Override // g5.g
    public final void x(ActivityManager.RunningTaskInfo runningTaskInfo) {
        gi.k.m(runningTaskInfo, "taskInfo");
        k kVar = this.f22037e;
        BuildersKt__Builders_commonKt.launch$default(kVar.f22041e, kVar.f22045k, null, new f(kVar, runningTaskInfo, null), 2, null);
    }
}

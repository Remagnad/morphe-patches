package se;

import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22484e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f22485h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ee.b f22486i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(j jVar, ee.b bVar, int i6) {
        super(0);
        this.f22484e = i6;
        this.f22485h = jVar;
        this.f22486i = bVar;
    }

    public final void invoke() {
        int i6 = this.f22484e;
        j jVar = this.f22485h;
        ee.b bVar = this.f22486i;
        switch (i6) {
            case 0:
                jVar.f22503y.b(bVar, jVar.f22495p, TaskSceneExtensionKt.isFreeFormStyle(TaskSceneExtensionKt.getWindowingMode(bVar.f9705a), bVar.f9708d, jVar.v()), new f(0, jVar.f22502x), !(jVar instanceof p));
                break;
            default:
                jVar.f22503y.b(bVar, jVar.f22495p, TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(bVar.f9705a), bVar.f9708d), new f(1, jVar.f22502x), !(jVar instanceof p));
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22484e) {
            case 0:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }
}

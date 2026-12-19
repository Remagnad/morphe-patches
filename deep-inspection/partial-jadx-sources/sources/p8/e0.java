package p8;

import android.graphics.Point;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.folder.FolderFlexibleGrid;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19771e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f19772h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f19772h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f19772h, continuation);
        e0Var.f19771e = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e0 e0Var = (e0) create((Point) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Point point = (Point) this.f19771e;
        x xVar = (x) this.f19772h.f19902i.get(Boxing.boxInt(0));
        Plugin plugin = xVar != null ? xVar.f19899b : null;
        FolderFlexibleGrid folderFlexibleGrid = plugin instanceof FolderFlexibleGrid ? (FolderFlexibleGrid) plugin : null;
        if (folderFlexibleGrid != null) {
            folderFlexibleGrid.setCurrentFolderGrid(point.x, point.y);
        }
        return mm.n.f17980a;
    }
}

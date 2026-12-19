package eb;

import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.folderlock.LockOperator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f9285e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9286h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9286h = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b0 b0Var = new b0(this.f9286h, continuation);
        b0Var.f9285e = ((Boolean) obj).booleanValue();
        return b0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b0 b0Var = (b0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderItem folderItem;
        MutableLiveData<Drawable> icon;
        Drawable value;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f9285e;
        o0 o0Var = this.f9286h;
        LogTagBuildersKt.info(o0Var, "setLockFlow " + z2 + " " + o0Var.n().d0());
        j8.m0 m0VarM = o0Var.m();
        int i6 = z2 ? 122 : 123;
        String str = z2 ? LockOperator.REQUEST_LOCK : LockOperator.REQUEST_UNLOCK;
        bb.g gVar = o0Var.f9503n;
        j8.m0.g(m0VarM, i6, str, (gVar == null || (folderItem = gVar.f3689h) == null || (icon = folderItem.getIcon()) == null || (value = icon.getValue()) == null) ? null : k9.a.v0(value, 0, 0, 7));
        return mm.n.f17980a;
    }
}

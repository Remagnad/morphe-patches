package eb;

import android.graphics.drawable.Drawable;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9447e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9448h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f9449i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f9450j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(o0 o0Var, boolean z2, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f9448h = o0Var;
        this.f9449i = z2;
        this.f9450j = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m0(this.f9448h, this.f9449i, this.f9450j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:28:0x00ca A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderIconView folderIconView;
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9447e;
        if (i6 == 0) {
            uh.a.l0(obj);
            o0 o0Var = this.f9448h;
            bb.g gVar = o0Var.f9503n;
            if (gVar != null && (folderIconView = gVar.f3688e) != null) {
                if (this.f9449i) {
                    hb.j0 j0Var = (hb.j0) o0Var.q().f6839v.get(Integer.valueOf(o0Var.getHoneyData().getId()));
                    Drawable drawable = (Drawable) o0Var.q().w.get(Integer.valueOf(o0Var.getHoneyData().getId()));
                    if (j0Var == null || drawable == null) {
                        z2 = false;
                    } else {
                        bb.g gVar2 = o0Var.f9503n;
                        if (gVar2 != null) {
                            FolderIconView folderIconView2 = gVar2.f3688e;
                            Drawable drawable2 = j0Var.f13104c;
                            folderIconView2.setIcon(drawable2);
                            FolderItem folderItem = gVar2.f3689h;
                            if (folderItem != null) {
                                folderItem.getIcon().setValue(drawable2);
                                x0.h value = folderItem.getSupplier().getValue();
                                gi.k.k(value, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                                ((FolderIconSupplier) value).setIconWithBg(drawable2);
                            }
                        }
                        folderIconView.getFolderBackground().setDrawable(drawable);
                        z2 = true;
                    }
                    if (z2) {
                        LogTagBuildersKt.info(o0Var, "updateIcon useCachedImage " + o0Var.n().d0());
                        o0Var.r().f6847e.remove(Boxing.boxInt(o0Var.getHoneyData().getId()));
                    } else {
                        this.f9447e = 1;
                        if (o0Var.B(this.f9450j, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                } else {
                    this.f9447e = 1;
                    if (o0Var.B(this.f9450j, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}

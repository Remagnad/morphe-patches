package eb;

import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ FolderIconSupplier f9321e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f9322h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ o0 f9323i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ bb.g f9324j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Drawable f9325k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(FolderIconSupplier folderIconSupplier, boolean z2, o0 o0Var, bb.g gVar, Drawable drawable, Continuation continuation) {
        super(2, continuation);
        this.f9321e = folderIconSupplier;
        this.f9322h = z2;
        this.f9323i = o0Var;
        this.f9324j = gVar;
        this.f9325k = drawable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f9321e, this.f9322h, this.f9323i, this.f9324j, this.f9325k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0026  */
    /* JADX WARN: Code duplicated, block: B:12:0x0033  */
    /* JADX WARN: Code duplicated, block: B:13:0x0038  */
    /* JADX WARN: Code duplicated, block: B:16:0x003c  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Drawable drawable;
        FolderItem folderItem;
        MutableLiveData<Drawable> icon;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.f9321e, "createIconWithBg set final icon in main dispatcher");
        boolean z2 = this.f9322h;
        o0 o0Var = this.f9323i;
        if (z2) {
            Job job = o0Var.n().f13092t0;
            boolean z3 = false;
            if (job != null && job.isActive()) {
                z3 = true;
            }
            if (z3) {
                bb.g gVar = this.f9324j;
                FolderIconView folderIconView = gVar.f3688e;
                drawable = this.f9325k;
                folderIconView.setIcon(drawable);
                folderItem = gVar.f3689h;
                if (folderItem != null) {
                    icon = folderItem.getIcon();
                } else {
                    icon = null;
                }
                if (icon != null) {
                    icon.setValue(drawable);
                }
                o0.c(o0Var, drawable);
            }
        } else {
            bb.g gVar2 = this.f9324j;
            FolderIconView folderIconView2 = gVar2.f3688e;
            drawable = this.f9325k;
            folderIconView2.setIcon(drawable);
            folderItem = gVar2.f3689h;
            if (folderItem != null) {
                icon = folderItem.getIcon();
            } else {
                icon = null;
            }
            if (icon != null) {
                icon.setValue(drawable);
            }
            o0.c(o0Var, drawable);
        }
        return mm.n.f17980a;
    }
}

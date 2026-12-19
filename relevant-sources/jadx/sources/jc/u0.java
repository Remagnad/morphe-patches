package jc;

import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.AppsButtonItem;
import com.honeyspace.ui.common.iconview.AllAppsIconSupplier;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15414e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15415h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15415h = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u0(this.f15415h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15414e;
        HotseatViewModel hotseatViewModel = this.f15415h;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageEventOperator packageEventOperator = hotseatViewModel.f6990j;
            ArrayList arrayList = hotseatViewModel.P;
            this.f15414e = 1;
            if (packageEventOperator.handleIconCacheUpdated(arrayList, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        ArrayList arrayList2 = hotseatViewModel.P;
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : arrayList2) {
            if (obj2 instanceof fc.d) {
                arrayList3.add(obj2);
            }
        }
        fc.d dVar = (fc.d) nm.m.I0(arrayList3);
        if (dVar != null) {
            AppsButtonItem appsButtonItem = dVar.f10977j;
            if (appsButtonItem.getSupplier().getValue() instanceof AllAppsIconSupplier) {
                x0.h value = appsButtonItem.getSupplier().getValue();
                gi.k.k(value, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.AllAppsIconSupplier");
                ((AllAppsIconSupplier) value).updateIcon();
                MutableLiveData<Drawable> icon = appsButtonItem.getIcon();
                x0.h value2 = appsButtonItem.getSupplier().getValue();
                gi.k.k(value2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.AllAppsIconSupplier");
                icon.postValue(((AllAppsIconSupplier) value2).get());
            }
        }
        return mm.n.f17980a;
    }
}

package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15421e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ fc.i f15422h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(HotseatViewModel hotseatViewModel, fc.i iVar, Continuation continuation) {
        super(2, continuation);
        this.f15421e = hotseatViewModel;
        this.f15422h = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w(this.f15421e, this.f15422h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w wVar = (w) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        wVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HotseatViewModel hotseatViewModel = this.f15421e;
        ArrayList arrayList = hotseatViewModel.P;
        fc.i iVar = this.f15422h;
        arrayList.remove(iVar);
        ((dc.m) hotseatViewModel.f6992k).a(iVar, "shortcut changed");
        hotseatViewModel.X();
        return mm.n.f17980a;
    }
}

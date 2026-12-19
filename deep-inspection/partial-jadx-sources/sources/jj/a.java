package jj;

import android.content.Intent;
import android.text.TextUtils;
import androidx.lifecycle.ViewModelKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15645e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15646h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15646h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f15646h, continuation);
        aVar.f15645e = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Intent intent = (Intent) this.f15645e;
        if (TextUtils.equals(intent.getAction(), "android.intent.action.USER_REMOVED")) {
            int intExtra = intent.getIntExtra("android.intent.extra.user_handle", -10000);
            AppsEdgeViewModel appsEdgeViewModel = this.f15646h;
            appsEdgeViewModel.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(appsEdgeViewModel), appsEdgeViewModel.f7779s, null, new w(appsEdgeViewModel, intExtra, null), 2, null);
        }
        return mm.n.f17980a;
    }
}

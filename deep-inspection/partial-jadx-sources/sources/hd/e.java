package hd;

import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.intelligentPlatform.SmartSuggestionsHelper;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13599e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(StackedWidgetViewModel stackedWidgetViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13599e = stackedWidgetViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f13599e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        StackedWidgetViewModel stackedWidgetViewModel = this.f13599e;
        Context context = stackedWidgetViewModel.f7126e;
        gi.k.m(context, "context");
        MutableLiveData mutableLiveData = stackedWidgetViewModel.f7134j0;
        SmartSuggestionsHelper smartSuggestionsHelper = stackedWidgetViewModel.f7137l;
        mutableLiveData.postValue(Boolean.valueOf(smartSuggestionsHelper.isSmartSuggestionsEnabled(context)));
        stackedWidgetViewModel.f7138l0 = smartSuggestionsHelper.isSmartSuggestionsSupported(context);
        return n.f17980a;
    }
}

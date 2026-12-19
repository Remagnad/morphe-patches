package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AddLockedAppFromFolderEventData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17629e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17630h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17630h = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k0 k0Var = new k0(this.f17630h, continuation);
        k0Var.f17629e = obj;
        return k0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k0 k0Var = (k0) create((AddLockedAppFromFolderEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AddLockedAppFromFolderEventData addLockedAppFromFolderEventData = (AddLockedAppFromFolderEventData) this.f17629e;
        String str = "AddLockedAppFromFolder : " + addLockedAppFromFolderEventData.getAddItem() + " " + addLockedAppFromFolderEventData.getFolderItemId();
        ApplistViewModel applistViewModel = this.f17630h;
        LogTagBuildersKt.info(applistViewModel, str);
        ha.e eVarD = applistViewModel.D(addLockedAppFromFolderEventData.getFolderItemId());
        if (eVarD != null) {
            boolean zF = applistViewModel.F();
            ObservableArrayList observableArrayList = applistViewModel.C;
            if (!zF) {
                applistViewModel.f6655h0.m(ApplistViewModel.L(observableArrayList));
            }
            int iH = applistViewModel.H(eVarD.d());
            int size = 0;
            if (iH == -1) {
                Iterator<T> it = observableArrayList.iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                Integer numBoxInt = Boxing.boxInt(((ha.e) it.next()).d());
                while (it.hasNext()) {
                    Integer numBoxInt2 = Boxing.boxInt(((ha.e) it.next()).d());
                    if (numBoxInt.compareTo(numBoxInt2) < 0) {
                        numBoxInt = numBoxInt2;
                    }
                }
                iH = numBoxInt.intValue() + 1;
            } else {
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : observableArrayList) {
                    if (((ha.e) obj2).d() == iH) {
                        arrayList.add(obj2);
                    }
                }
                size = arrayList.size();
            }
            BaseItem addItem = addLockedAppFromFolderEventData.getAddItem();
            gi.k.k(addItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ha.c cVar = new ha.c((AppItem) addItem, iH, size);
            observableArrayList.add(cVar);
            ((fa.q) applistViewModel.f6654h).t(cVar);
            LogTagBuildersKt.info(applistViewModel, "AddLockedAppFromFolder update: " + cVar);
            if (!applistViewModel.F()) {
                applistViewModel.D0(true);
            }
        }
        return mm.n.f17980a;
    }
}

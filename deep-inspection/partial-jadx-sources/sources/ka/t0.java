package ka;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.CreateFolderData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.samsung.android.gtscell.data.FieldName;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16366e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16367h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16367h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t0 t0Var = new t0(this.f16367h, continuation);
        t0Var.f16366e = obj;
        return t0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t0 t0Var = (t0) create((CreateFolderData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CreateFolderData createFolderData = (CreateFolderData) this.f16366e;
        boolean z2 = createFolderData.getOpenFolderId() != -1;
        StringBuilder sb2 = new StringBuilder("setCreateFolderEventHandler: ");
        sb2.append(z2);
        sb2.append(" ");
        y1 y1Var = this.f16367h;
        sb2.append(y1Var);
        LogTagBuildersKt.info(y1Var, sb2.toString());
        if (z2) {
            ApplistViewModel applistViewModelH = y1Var.h();
            List<BaseItem> selectedItems = createFolderData.getSelectedItems();
            int openFolderId = createFolderData.getOpenFolderId();
            applistViewModelH.getClass();
            gi.k.m(selectedItems, FieldName.ITEMS);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.q(applistViewModelH, selectedItems, openFolderId, null), 3, null);
        } else {
            y1Var.h().x(createFolderData.getSelectedItems());
        }
        return mm.n.f17980a;
    }
}

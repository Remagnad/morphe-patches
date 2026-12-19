package hb;

import android.content.Context;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13167e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(FolderViewModel folderViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13167e = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v0(this.f13167e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v0 v0Var = (v0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        List<DragItem> dragItems;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        FolderViewModel folderViewModel = this.f13167e;
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(folderViewModel.f6845y0, HomeScreen.Drag.INSTANCE, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
        SALogging sALoggingZ1 = folderViewModel.z1();
        Context context = folderViewModel.f13064e;
        DragInfo dragInfo = folderViewModel.X;
        SALogging.insertEventLog$default(sALoggingZ1, context, SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE, SALogging.Constants.Event.APPS_ADD_TO_HOME_LONG_PRESS, (dragInfo == null || (dragItems = dragInfo.getDragItems()) == null) ? 0 : dragItems.size(), null, null, 48, null);
        return mm.n.f17980a;
    }
}

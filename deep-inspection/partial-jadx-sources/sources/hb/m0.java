package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f13118e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FolderSharedViewModel f13119h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13120i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ FolderSharedViewModel f13121j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(FolderSharedViewModel folderSharedViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13121j = folderSharedViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m0(this.f13121j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderSharedViewModel folderSharedViewModel;
        Mutex mutex;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13120i;
        if (i6 == 0) {
            uh.a.l0(obj);
            FolderSharedViewModel folderSharedViewModel2 = this.f13121j;
            Mutex mutex2 = folderSharedViewModel2.C;
            this.f13118e = mutex2;
            this.f13119h = folderSharedViewModel2;
            this.f13120i = 1;
            if (mutex2.lock(null, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            folderSharedViewModel = folderSharedViewModel2;
            mutex = mutex2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            folderSharedViewModel = this.f13119h;
            mutex = this.f13118e;
            uh.a.l0(obj);
        }
        try {
            String str = "";
            HashMap map = folderSharedViewModel.B;
            if (map != null) {
                Iterator it = map.entrySet().iterator();
                while (it.hasNext()) {
                    String str2 = (String) ((Map.Entry) it.next()).getValue();
                    if (str.length() > 0) {
                        str = ((Object) str) + ";";
                    }
                    str = ((Object) str) + str2;
                }
            }
            LogTagBuildersKt.info(folderSharedViewModel, "updateLockedAppsFolderSettings " + ((Object) str));
            folderSharedViewModel.f6826i.put(GlobalSettingKeys.INSTANCE.getLOCKED_APPS_FOLDER(), str);
            return mm.n.f17980a;
        } finally {
            mutex.unlock(null);
        }
    }
}

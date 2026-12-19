package eb;

import android.content.ComponentName;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j8.m0 f9643e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(j8.m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f9643e = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y0(this.f9643e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y0 y0Var = (y0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        y0Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        j8.m0 m0Var = this.f9643e;
        hb.i0 i0Var = (hb.i0) m0Var.f15040k;
        FolderSharedViewModel folderSharedViewModel = (FolderSharedViewModel) m0Var.f15041l;
        int i6 = i0Var.f13069i;
        String str = (String) i0Var.f13095v.getValue();
        ObservableArrayList observableArrayList = i0Var.f13073k;
        ArrayList arrayList = new ArrayList(cn.n.u0(observableArrayList, 10));
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            arrayList.add(((cb.n) it.next()).c());
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            LockOperator lockOperator = (LockOperator) m0Var.f15039j;
            String packageName = ((ComponentName) obj2).getPackageName();
            gi.k.l(packageName, "componentName.packageName");
            if (lockOperator.canLock(packageName)) {
                arrayList2.add(obj2);
            }
        }
        folderSharedViewModel.a(i6, str, arrayList2);
        return mm.n.f17980a;
    }
}

package eb;

import android.content.Intent;
import android.os.Bundle;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.TreeSet;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9327e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h1 f9328h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d1(h1 h1Var, Continuation continuation) {
        super(2, continuation);
        this.f9328h = h1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d1 d1Var = new d1(this.f9328h, continuation);
        d1Var.f9327e = obj;
        return d1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d1 d1Var = (d1) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        d1Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00c4  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean zContainsAll;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Intent intent = (Intent) this.f9327e;
        h1 h1Var = this.f9328h;
        if (h1Var.n().P == 4) {
            OverlayAppsHelper.INSTANCE.notifyVisibleOverlayApps(h1Var.getHoneyPotScope(), h1Var.f9497h, 1);
        }
        Bundle extras = intent.getExtras();
        if (extras != null && !h1Var.n().f13074k0) {
            String string = extras.getString("com.samsung.applock.status.APPLOCK_STATUS_UNLOCKED_PACKAGE");
            boolean z2 = extras.getBoolean("com.samsung.applock.status.APPLOCK_CHECKED_STATUS");
            LogTagBuildersKt.info(h1Var, "lockCheckedStatus =" + z2 + ", unlockedPackages =" + string);
            if (z2) {
                if (string == null || string.length() == 0) {
                    zContainsAll = false;
                } else {
                    FolderViewModel folderViewModelN = h1Var.n();
                    List listA = new dn.f(",").a(string);
                    TreeSet treeSet = new TreeSet();
                    nm.m.T0(listA, treeSet);
                    ObservableArrayList observableArrayList = folderViewModelN.f13073k;
                    ArrayList arrayList = new ArrayList(cn.n.u0(observableArrayList, 10));
                    Iterator<T> it = observableArrayList.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((cb.n) it.next()).c().getPackageName());
                    }
                    TreeSet treeSet2 = new TreeSet();
                    nm.m.T0(arrayList, treeSet2);
                    LogTagBuildersKt.info(folderViewModelN, "verifyFolderUnlockState() childrenPackageSet =" + treeSet2);
                    zContainsAll = treeSet.containsAll(treeSet2);
                }
            } else {
                zContainsAll = false;
            }
            if (zContainsAll) {
                OverlayAppsHelper.INSTANCE.notifyFolderUnlock(h1Var.n().f13069i);
                if (h1Var.n().P == 4) {
                    j8.m0 m0VarM = h1Var.m();
                    bb.g gVar = h1Var.f9503n;
                    b1 b1Var = new b1(h1Var, 1);
                    r9.b bVar = new r9.b(13, h1Var);
                    hb.i0 i0Var = (hb.i0) m0VarM.f15040k;
                    if (i0Var.f13070i0) {
                        bVar.mo181invoke();
                        i0Var.f13074k0 = true;
                        j8.m0.h(gVar, false, b1Var);
                        i0Var.f13070i0 = false;
                        ((FolderSharedViewModel) m0VarM.f15041l).f6838u = -1;
                        ((LockOperator) m0VarM.f15039j).addTemporaryUnlocked(i0Var.f13069i);
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}

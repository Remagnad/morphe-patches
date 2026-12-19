package ue;

import androidx.databinding.ObservableMap;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ObservableMap.OnMapChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i f23857a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.e f23858b;

    public h(i iVar, q qVar) {
        this.f23857a = iVar;
        this.f23858b = qVar;
    }

    @Override // androidx.databinding.ObservableMap.OnMapChangedCallback
    public final void onMapChanged(ObservableMap observableMap, Object obj) {
        Integer num = (Integer) obj;
        if (num != null) {
            int iIntValue = num.intValue();
            i iVar = this.f23857a;
            List list = (List) iVar.f23872m.get(Integer.valueOf(iIntValue));
            if (list != null) {
                LogTagBuildersKt.info(iVar, "DrzTaskLockCache changed, lockedTasks = " + list);
                this.f23858b.invoke(Integer.valueOf(iIntValue), list);
            }
        }
    }
}

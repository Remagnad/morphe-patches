package ue;

import androidx.databinding.ObservableMap;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends ObservableMap.OnMapChangedCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ o f23923a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.e f23924b;

    public n(o oVar, q qVar) {
        this.f23923a = oVar;
        this.f23924b = qVar;
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0018  */
    @Override // androidx.databinding.ObservableMap.OnMapChangedCallback
    public final void onMapChanged(ObservableMap observableMap, Object obj) {
        Object arrayList;
        Integer num = (Integer) obj;
        o oVar = this.f23923a;
        if (num != null) {
            arrayList = (List) oVar.f23934l.get(Integer.valueOf(num.intValue()));
            if (arrayList == null) {
                arrayList = new ArrayList();
            }
        } else {
            arrayList = new ArrayList();
        }
        LogTagBuildersKt.info(oVar, "InternalTaskLockCache changed, lockedTasks = " + arrayList);
        this.f23924b.invoke(Integer.valueOf(num != null ? num.intValue() : -1), arrayList);
    }
}

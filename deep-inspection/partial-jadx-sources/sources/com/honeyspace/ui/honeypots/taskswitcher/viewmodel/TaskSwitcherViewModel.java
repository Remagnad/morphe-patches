package com.honeyspace.ui.honeypots.taskswitcher.viewmodel;

import android.content.ComponentName;
import android.view.View;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.x1;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.common.dex.ExclusiveTasksKt;
import gi.k;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import ze.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSwitcherViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f7374e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f7375h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f7376i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ye.a f7377j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableStateFlow f7378k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final StateFlow f7379l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f7380m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f7381n;

    @Inject
    public TaskSwitcherViewModel(a aVar) {
        k.m(aVar, "runningTaskRepository");
        this.f7374e = aVar;
        this.f7375h = "TaskSwitcherViewModel";
        this.f7376i = new ArrayList();
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(new ArrayList());
        this.f7378k = MutableStateFlow;
        this.f7379l = FlowKt.asStateFlow(MutableStateFlow);
        this.f7380m = -1;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new bf.a(this, null), 3, null);
    }

    public final n a(ye.a aVar, int i6) {
        ComponentName componentName = aVar.f26099c;
        if (componentName == null) {
            return null;
        }
        if (!ExclusiveTasksKt.checkExclusiveTask(componentName) && !aVar.f26106j) {
            ArrayList arrayList = this.f7376i;
            if (i6 == -1) {
                arrayList.add(aVar);
            } else {
                arrayList.add(i6, aVar);
            }
        }
        return n.f17980a;
    }

    public final void b(int i6, int i10, int i11, RecyclerView recyclerView) {
        View viewU;
        boolean z2 = true;
        int i12 = i11 == 1 ? (i6 + 1) % i10 : ((i10 + i6) - 1) % i10;
        this.f7380m = i12;
        recyclerView.scrollToPosition(i12);
        x1 layoutManager = recyclerView.getLayoutManager();
        if (layoutManager != null && (viewU = layoutManager.u(this.f7380m)) != null) {
            viewU.requestFocus();
        }
        ArrayList arrayList = this.f7376i;
        if ((i6 != 0 || this.f7380m != arrayList.size() - 1) && (i6 != arrayList.size() - 1 || this.f7380m != 0)) {
            z2 = false;
        }
        this.f7381n = z2;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7375h;
    }
}

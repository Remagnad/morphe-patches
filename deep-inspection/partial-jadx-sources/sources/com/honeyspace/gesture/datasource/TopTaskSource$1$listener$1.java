package com.honeyspace.gesture.datasource;

import android.app.ActivityManager;
import com.android.systemui.shared.system.TaskStackChangeListener;
import gi.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class TopTaskSource$1$listener$1 implements TaskStackChangeListener {
    final /* synthetic */ TopTaskSource this$0;

    public TopTaskSource$1$listener$1(TopTaskSource topTaskSource) {
        this.this$0 = topTaskSource;
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public void onActivityPinned(String str, int i6, int i10, int i11) {
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.dispatcher, null, new TopTaskSource$1$listener$1$onActivityPinned$1(this.this$0, str, i6, i10, i11, this, null), 2, null);
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public void onActivityUnpinned() {
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.dispatcher, null, new TopTaskSource$1$listener$1$onActivityUnpinned$1(this, this.this$0, null), 2, null);
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public void onTaskFocusChanged(int i6, boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.dispatcher, null, new TopTaskSource$1$listener$1$onTaskFocusChanged$1(z2, this.this$0, i6, this, null), 2, null);
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public void onTaskMovedToFront(ActivityManager.RunningTaskInfo runningTaskInfo) {
        k.m(runningTaskInfo, "taskInfo");
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.dispatcher, null, new TopTaskSource$1$listener$1$onTaskMovedToFront$1(this.this$0, runningTaskInfo, null), 2, null);
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public void onTaskRemoved(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.dispatcher, null, new TopTaskSource$1$listener$1$onTaskRemoved$1(this.this$0, i6, null), 2, null);
    }

    @Override // com.android.systemui.shared.system.TaskStackChangeListener
    public void onTaskWindowingModeChanged(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.dispatcher, null, new TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1(this.this$0, i6, null), 2, null);
    }
}

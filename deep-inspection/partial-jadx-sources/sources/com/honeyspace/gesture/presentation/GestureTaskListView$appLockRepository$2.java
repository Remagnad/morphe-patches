package com.honeyspace.gesture.presentation;

import android.content.Context;
import com.honeyspace.ui.common.taskScene.AppLockRepositoryEntryPoint;
import com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListView$appLockRepository$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$appLockRepository$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final AppLockRepository mo181invoke() {
        return ((AppLockRepositoryEntryPoint) EntryPoints.get(this.$context, AppLockRepositoryEntryPoint.class)).getAppLockRepository();
    }
}

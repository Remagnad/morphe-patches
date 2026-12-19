package com.honeyspace.ui.honeypots.workspace.viewmodel;

import androidx.lifecycle.ViewModel;
import com.honeyspace.common.log.LogTag;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceSpaceSharedViewModel extends ViewModel implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7566e = "WorkspaceSpaceSharedViewModel";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7567h = -1;

    @Inject
    public WorkspaceSpaceSharedViewModel() {
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7566e;
    }
}

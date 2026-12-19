package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DeleteFolderDialog$saLogging$2 extends k implements um.a {
    final /* synthetic */ DeleteFolderDialog this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeleteFolderDialog$saLogging$2(DeleteFolderDialog deleteFolderDialog) {
        super(0);
        this.this$0 = deleteFolderDialog;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        Context context = this.this$0.getContext();
        gi.k.l(context, "context");
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getSALoggingHelper();
    }
}

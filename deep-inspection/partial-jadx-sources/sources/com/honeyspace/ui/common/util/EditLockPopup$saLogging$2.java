package com.honeyspace.ui.common.util;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class EditLockPopup$saLogging$2 extends k implements um.a {
    public static final EditLockPopup$saLogging$2 INSTANCE = new EditLockPopup$saLogging$2();

    public EditLockPopup$saLogging$2() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(EditLockPopup.INSTANCE.getPopupContext()), SingletonEntryPoint.class)).getSALoggingHelper();
    }
}

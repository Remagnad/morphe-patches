package com.honeyspace.transition.floating;

import com.honeyspace.transition.utils.ViewCache;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class FloatingWidgetView$Companion$viewCache$2 extends k implements um.a {
    public static final FloatingWidgetView$Companion$viewCache$2 INSTANCE = new FloatingWidgetView$Companion$viewCache$2();

    public FloatingWidgetView$Companion$viewCache$2() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ViewCache mo181invoke() {
        return FloatingIconView.Companion.getViewCache();
    }
}

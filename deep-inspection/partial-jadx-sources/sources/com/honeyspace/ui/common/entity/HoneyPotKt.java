package com.honeyspace.ui.common.entity;

import androidx.lifecycle.ViewModel;
import gi.k;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyPotKt {
    public static final <VM extends ViewModel> d screenRetainedViewModels(HoneyPot honeyPot) {
        k.m(honeyPot, "<this>");
        new HoneyPotKt$screenRetainedViewModels$factoryPromise$1(honeyPot);
        new HoneyPotKt$screenRetainedViewModels$storePromise$1(honeyPot);
        k.Y();
        throw null;
    }

    public static final <VM extends ViewModel> d spaceRetainedViewModels(HoneyPot honeyPot) {
        k.m(honeyPot, "<this>");
        new HoneyPotKt$spaceRetainedViewModels$factoryPromise$1(honeyPot);
        new HoneyPotKt$spaceRetainedViewModels$storePromise$1(honeyPot);
        k.Y();
        throw null;
    }
}

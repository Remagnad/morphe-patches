package com.honeyspace.gesture.presentation;

import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6233a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ IntSet f6234b;

    public /* synthetic */ e(IntSet intSet, int i6) {
        this.f6233a = i6;
        this.f6234b = intSet;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:3:0x0004. Please report as an issue. */
    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f6233a;
        IntSet intSet = this.f6234b;
        switch (i6) {
        }
        intSet.add(((Integer) obj).intValue());
    }
}

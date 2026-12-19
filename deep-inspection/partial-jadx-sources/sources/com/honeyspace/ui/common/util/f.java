package com.honeyspace.ui.common.util;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6574e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ViewUtils.FrameHandler f6575h;

    public /* synthetic */ f(ViewUtils.FrameHandler frameHandler, int i6) {
        this.f6574e = i6;
        this.f6575h = frameHandler;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6574e;
        ViewUtils.FrameHandler frameHandler = this.f6575h;
        switch (i6) {
            case 0:
                ViewUtils.FrameHandler._init_$lambda$0(frameHandler);
                break;
            default:
                ViewUtils.FrameHandler.accept$lambda$1(frameHandler);
                break;
        }
    }
}

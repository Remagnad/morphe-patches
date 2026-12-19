package com.honeyspace.gesture.recentsanimation;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentsAnimationManager f6248h;

    public /* synthetic */ d(RecentsAnimationManager recentsAnimationManager, int i6) {
        this.f6247e = i6;
        this.f6248h = recentsAnimationManager;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6247e;
        RecentsAnimationManager recentsAnimationManager = this.f6248h;
        switch (i6) {
            case 0:
                RecentsAnimationManager.startRecentEntering$lambda$25(recentsAnimationManager);
                break;
            case 1:
                RecentsAnimationManager.startHomeEntering$lambda$24(recentsAnimationManager);
                break;
            case 2:
                RecentsAnimationManager.startGestureTransition$default(recentsAnimationManager, false, 1, null);
                break;
            case 3:
                RecentsAnimationManager.initStateCallbacks$lambda$4(recentsAnimationManager);
                break;
            case 4:
                RecentsAnimationManager.initStateCallbacks$lambda$6(recentsAnimationManager);
                break;
            case 5:
                RecentsAnimationManager.initStateCallbacks$lambda$8(recentsAnimationManager);
                break;
            case 6:
                RecentsAnimationManager.initStateCallbacks$lambda$10(recentsAnimationManager);
                break;
            case 7:
                RecentsAnimationManager.initStateCallbacks$lambda$11(recentsAnimationManager);
                break;
            case 8:
                RecentsAnimationManager.initStateCallbacks$lambda$12(recentsAnimationManager);
                break;
            case 9:
                RecentsAnimationManager.initStateCallbacks$lambda$13(recentsAnimationManager);
                break;
            case 10:
                RecentsAnimationManager.initStateCallbacks$lambda$1(recentsAnimationManager);
                break;
            case 11:
                recentsAnimationManager.startHomeEntering();
                break;
            case 12:
                recentsAnimationManager.startRecentEntering();
                break;
            case 13:
                recentsAnimationManager.startRecentsActivityInternal();
                break;
            case 14:
                recentsAnimationManager.onGestureEnd();
                break;
            case 15:
                recentsAnimationManager.onGestureEnd();
                break;
            case 16:
                RecentsAnimationManager.initStateCallbacks$lambda$2(recentsAnimationManager);
                break;
            case 17:
                RecentsAnimationManager.initStateCallbacks$lambda$3(recentsAnimationManager);
                break;
            default:
                recentsAnimationManager.invalidate();
                break;
        }
    }
}

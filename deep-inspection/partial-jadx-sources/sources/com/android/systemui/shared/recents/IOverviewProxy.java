package com.android.systemui.shared.recents;

import android.graphics.Region;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.view.SurfaceControl;
import com.android.systemui.shared.navigationbar.NavBarEvents;

/* JADX INFO: loaded from: classes.dex */
public interface IOverviewProxy extends IInterface {
    public static final String DESCRIPTOR = "com.android.systemui.shared.recents.IOverviewProxy";

    public static class Default implements IOverviewProxy {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void disable(int i6, int i10, int i11, boolean z2) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void enterStageSplitFromRunningApp(boolean z2) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void executeSearcle() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void handleNavigationBarEvent(NavBarEvents navBarEvents) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void isTaskbarEnabled(boolean z2) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void notifyPayInfo(boolean z2, int i6) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onActiveNavBarRegionChanges(Region region) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onAssistantAvailable(boolean z2, boolean z3) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onAssistantVisibilityChanged(float f10) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onInitialize(Bundle bundle) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onNavButtonsDarkIntensityChanged(float f10) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onNavigationBarSurface(SurfaceControl surfaceControl) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onNumberOfVisibleFgsChanged(int i6) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onOverviewHidden(boolean z2, boolean z3) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onOverviewShown(boolean z2) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onOverviewToggle() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onQuickScrubEnd() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onQuickScrubStart() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onRotationProposal(int i6, boolean z2) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onScreenTurnedOn() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onScreenTurningOff() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onScreenTurningOn() {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onSystemBarAttributesChanged(int i6, int i10) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onSystemUiStateChanged(long j10) {
        }

        @Override // com.android.systemui.shared.recents.IOverviewProxy
        public void onTaskbarToggled() {
        }
    }

    public static abstract class Stub extends Binder implements IOverviewProxy {
        static final int TRANSACTION_disable = 20;
        static final int TRANSACTION_enterStageSplitFromRunningApp = 26;
        static final int TRANSACTION_executeSearcle = 105;
        static final int TRANSACTION_handleNavigationBarEvent = 102;
        static final int TRANSACTION_isTaskbarEnabled = 104;
        static final int TRANSACTION_notifyPayInfo = 101;
        static final int TRANSACTION_onActiveNavBarRegionChanges = 12;
        static final int TRANSACTION_onAssistantAvailable = 14;
        static final int TRANSACTION_onAssistantVisibilityChanged = 15;
        static final int TRANSACTION_onInitialize = 13;
        static final int TRANSACTION_onNavButtonsDarkIntensityChanged = 23;
        static final int TRANSACTION_onNavigationBarSurface = 27;
        static final int TRANSACTION_onNumberOfVisibleFgsChanged = 103;
        static final int TRANSACTION_onOverviewHidden = 9;
        static final int TRANSACTION_onOverviewShown = 8;
        static final int TRANSACTION_onOverviewToggle = 7;
        static final int TRANSACTION_onQuickScrubEnd = 30;
        static final int TRANSACTION_onQuickScrubStart = 29;
        static final int TRANSACTION_onRotationProposal = 19;
        static final int TRANSACTION_onScreenTurnedOn = 22;
        static final int TRANSACTION_onScreenTurningOff = 25;
        static final int TRANSACTION_onScreenTurningOn = 24;
        static final int TRANSACTION_onSystemBarAttributesChanged = 21;
        static final int TRANSACTION_onSystemUiStateChanged = 17;
        static final int TRANSACTION_onTaskbarToggled = 28;

        public static class Proxy implements IOverviewProxy {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void disable(int i6, int i10, int i11, boolean z2) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeInt(i11);
                    parcelObtain.writeBoolean(z2);
                    this.mRemote.transact(20, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void enterStageSplitFromRunningApp(boolean z2) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    this.mRemote.transact(26, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void executeSearcle() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(105, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            public String getInterfaceDescriptor() {
                return IOverviewProxy.DESCRIPTOR;
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void handleNavigationBarEvent(NavBarEvents navBarEvents) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeTypedObject(navBarEvents, 0);
                    this.mRemote.transact(102, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void isTaskbarEnabled(boolean z2) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    this.mRemote.transact(104, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void notifyPayInfo(boolean z2, int i6) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    parcelObtain.writeInt(i6);
                    this.mRemote.transact(101, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onActiveNavBarRegionChanges(Region region) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeTypedObject(region, 0);
                    this.mRemote.transact(12, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onAssistantAvailable(boolean z2, boolean z3) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    parcelObtain.writeBoolean(z3);
                    this.mRemote.transact(14, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onAssistantVisibilityChanged(float f10) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeFloat(f10);
                    this.mRemote.transact(15, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onInitialize(Bundle bundle) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeTypedObject(bundle, 0);
                    this.mRemote.transact(13, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onNavButtonsDarkIntensityChanged(float f10) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeFloat(f10);
                    this.mRemote.transact(23, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onNavigationBarSurface(SurfaceControl surfaceControl) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeTypedObject(surfaceControl, 0);
                    this.mRemote.transact(27, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onNumberOfVisibleFgsChanged(int i6) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    this.mRemote.transact(103, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onOverviewHidden(boolean z2, boolean z3) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    parcelObtain.writeBoolean(z3);
                    this.mRemote.transact(9, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onOverviewShown(boolean z2) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    this.mRemote.transact(8, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onOverviewToggle() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(7, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onQuickScrubEnd() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(30, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onQuickScrubStart() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(29, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onRotationProposal(int i6, boolean z2) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeBoolean(z2);
                    this.mRemote.transact(19, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onScreenTurnedOn() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(22, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onScreenTurningOff() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(25, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onScreenTurningOn() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(24, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onSystemBarAttributesChanged(int i6, int i10) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i10);
                    this.mRemote.transact(21, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onSystemUiStateChanged(long j10) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    parcelObtain.writeLong(j10);
                    this.mRemote.transact(17, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.recents.IOverviewProxy
            public void onTaskbarToggled() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IOverviewProxy.DESCRIPTOR);
                    this.mRemote.transact(28, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, IOverviewProxy.DESCRIPTOR);
        }

        public static IOverviewProxy asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IOverviewProxy.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IOverviewProxy)) ? new Proxy(iBinder) : (IOverviewProxy) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(IOverviewProxy.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(IOverviewProxy.DESCRIPTOR);
                return true;
            }
            if (i6 == 7) {
                onOverviewToggle();
            } else if (i6 == 8) {
                boolean z2 = parcel.readBoolean();
                parcel.enforceNoDataAvail();
                onOverviewShown(z2);
            } else if (i6 == 9) {
                boolean z3 = parcel.readBoolean();
                boolean z9 = parcel.readBoolean();
                parcel.enforceNoDataAvail();
                onOverviewHidden(z3, z9);
            } else if (i6 != 17) {
                switch (i6) {
                    case 12:
                        Region region = (Region) parcel.readTypedObject(Region.CREATOR);
                        parcel.enforceNoDataAvail();
                        onActiveNavBarRegionChanges(region);
                        break;
                    case 13:
                        Bundle bundle = (Bundle) parcel.readTypedObject(Bundle.CREATOR);
                        parcel.enforceNoDataAvail();
                        onInitialize(bundle);
                        break;
                    case 14:
                        boolean z10 = parcel.readBoolean();
                        boolean z11 = parcel.readBoolean();
                        parcel.enforceNoDataAvail();
                        onAssistantAvailable(z10, z11);
                        break;
                    case 15:
                        float f10 = parcel.readFloat();
                        parcel.enforceNoDataAvail();
                        onAssistantVisibilityChanged(f10);
                        break;
                    default:
                        switch (i6) {
                            case 19:
                                int i11 = parcel.readInt();
                                boolean z12 = parcel.readBoolean();
                                parcel.enforceNoDataAvail();
                                onRotationProposal(i11, z12);
                                break;
                            case 20:
                                int i12 = parcel.readInt();
                                int i13 = parcel.readInt();
                                int i14 = parcel.readInt();
                                boolean z13 = parcel.readBoolean();
                                parcel.enforceNoDataAvail();
                                disable(i12, i13, i14, z13);
                                break;
                            case 21:
                                int i15 = parcel.readInt();
                                int i16 = parcel.readInt();
                                parcel.enforceNoDataAvail();
                                onSystemBarAttributesChanged(i15, i16);
                                break;
                            case 22:
                                onScreenTurnedOn();
                                break;
                            case 23:
                                float f11 = parcel.readFloat();
                                parcel.enforceNoDataAvail();
                                onNavButtonsDarkIntensityChanged(f11);
                                break;
                            case 24:
                                onScreenTurningOn();
                                break;
                            case 25:
                                onScreenTurningOff();
                                break;
                            case 26:
                                boolean z14 = parcel.readBoolean();
                                parcel.enforceNoDataAvail();
                                enterStageSplitFromRunningApp(z14);
                                break;
                            case 27:
                                SurfaceControl surfaceControl = (SurfaceControl) parcel.readTypedObject(SurfaceControl.CREATOR);
                                parcel.enforceNoDataAvail();
                                onNavigationBarSurface(surfaceControl);
                                break;
                            case 28:
                                onTaskbarToggled();
                                break;
                            case 29:
                                onQuickScrubStart();
                                break;
                            case 30:
                                onQuickScrubEnd();
                                break;
                            default:
                                switch (i6) {
                                    case 101:
                                        boolean z15 = parcel.readBoolean();
                                        int i17 = parcel.readInt();
                                        parcel.enforceNoDataAvail();
                                        notifyPayInfo(z15, i17);
                                        break;
                                    case 102:
                                        NavBarEvents navBarEvents = (NavBarEvents) parcel.readTypedObject(NavBarEvents.CREATOR);
                                        parcel.enforceNoDataAvail();
                                        handleNavigationBarEvent(navBarEvents);
                                        break;
                                    case 103:
                                        int i18 = parcel.readInt();
                                        parcel.enforceNoDataAvail();
                                        onNumberOfVisibleFgsChanged(i18);
                                        break;
                                    case 104:
                                        boolean z16 = parcel.readBoolean();
                                        parcel.enforceNoDataAvail();
                                        isTaskbarEnabled(z16);
                                        break;
                                    case 105:
                                        executeSearcle();
                                        break;
                                    default:
                                        return super.onTransact(i6, parcel, parcel2, i10);
                                }
                                break;
                        }
                        break;
                }
            } else {
                long j10 = parcel.readLong();
                parcel.enforceNoDataAvail();
                onSystemUiStateChanged(j10);
            }
            return true;
        }
    }

    void disable(int i6, int i10, int i11, boolean z2);

    void enterStageSplitFromRunningApp(boolean z2);

    void executeSearcle();

    void handleNavigationBarEvent(NavBarEvents navBarEvents);

    void isTaskbarEnabled(boolean z2);

    void notifyPayInfo(boolean z2, int i6);

    void onActiveNavBarRegionChanges(Region region);

    void onAssistantAvailable(boolean z2, boolean z3);

    void onAssistantVisibilityChanged(float f10);

    void onInitialize(Bundle bundle);

    void onNavButtonsDarkIntensityChanged(float f10);

    void onNavigationBarSurface(SurfaceControl surfaceControl);

    void onNumberOfVisibleFgsChanged(int i6);

    void onOverviewHidden(boolean z2, boolean z3);

    void onOverviewShown(boolean z2);

    void onOverviewToggle();

    void onQuickScrubEnd();

    void onQuickScrubStart();

    void onRotationProposal(int i6, boolean z2);

    void onScreenTurnedOn();

    void onScreenTurningOff();

    void onScreenTurningOn();

    void onSystemBarAttributesChanged(int i6, int i10);

    void onSystemUiStateChanged(long j10);

    void onTaskbarToggled();
}

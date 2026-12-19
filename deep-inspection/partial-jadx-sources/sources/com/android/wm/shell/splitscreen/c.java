package com.android.wm.shell.splitscreen;

import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.os.Binder;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.UserHandle;
import android.view.RemoteAnimationAdapter;
import android.view.RemoteAnimationTarget;
import android.window.RemoteTransition;
import com.android.internal.logging.InstanceId;
import s8.p;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends Binder implements d {
    public c() {
        attachInterface(this, "com.android.wm.shell.splitscreen.ISplitScreen");
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.splitscreen.ISplitScreen");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.splitscreen.ISplitScreen");
            return true;
        }
        if (i6 == 2) {
            g gVarAsInterface = f.asInterface(parcel.readStrongBinder());
            parcel.enforceNoDataAvail();
            ((p) this).z(gVarAsInterface);
        } else if (i6 == 3) {
            g gVarAsInterface2 = f.asInterface(parcel.readStrongBinder());
            parcel.enforceNoDataAvail();
            ((p) this).s(gVarAsInterface2);
        } else if (i6 == 102) {
            int i11 = parcel.readInt();
            parcel.enforceNoDataAvail();
            ((p) this).j(i11);
        } else if (i6 != 103) {
            switch (i6) {
                case 5:
                    int i12 = parcel.readInt();
                    parcel.enforceNoDataAvail();
                    ((p) this).X(i12);
                    break;
                case 6:
                    int i13 = parcel.readInt();
                    parcel.enforceNoDataAvail();
                    ((p) this).T(i13);
                    break;
                case 7:
                    boolean z2 = parcel.readBoolean();
                    parcel.enforceNoDataAvail();
                    ((p) this).L(z2);
                    break;
                case 8:
                    int i14 = parcel.readInt();
                    int i15 = parcel.readInt();
                    Bundle bundle = (Bundle) parcel.readTypedObject(Bundle.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).t(i14, i15, bundle);
                    break;
                case 9:
                    String string = parcel.readString();
                    String string2 = parcel.readString();
                    int i16 = parcel.readInt();
                    Bundle bundle2 = (Bundle) parcel.readTypedObject(Bundle.CREATOR);
                    UserHandle userHandle = (UserHandle) parcel.readTypedObject(UserHandle.CREATOR);
                    InstanceId instanceId = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).p(string, string2, i16, bundle2, userHandle, instanceId);
                    break;
                case 10:
                    PendingIntent pendingIntent = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i17 = parcel.readInt();
                    Intent intent = (Intent) parcel.readTypedObject(Intent.CREATOR);
                    int i18 = parcel.readInt();
                    Bundle bundle3 = (Bundle) parcel.readTypedObject(Bundle.CREATOR);
                    InstanceId instanceId2 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).G(pendingIntent, i17, intent, i18, bundle3, instanceId2);
                    break;
                case 11:
                    int i19 = parcel.readInt();
                    Parcelable.Creator creator = Bundle.CREATOR;
                    Bundle bundle4 = (Bundle) parcel.readTypedObject(creator);
                    int i20 = parcel.readInt();
                    Bundle bundle5 = (Bundle) parcel.readTypedObject(creator);
                    int i21 = parcel.readInt();
                    float f10 = parcel.readFloat();
                    RemoteTransition remoteTransition = (RemoteTransition) parcel.readTypedObject(RemoteTransition.CREATOR);
                    InstanceId instanceId3 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).k(i19, bundle4, i20, bundle5, i21, f10, remoteTransition, instanceId3);
                    break;
                case 12:
                    int i22 = parcel.readInt();
                    Parcelable.Creator creator2 = Bundle.CREATOR;
                    Bundle bundle6 = (Bundle) parcel.readTypedObject(creator2);
                    int i23 = parcel.readInt();
                    Bundle bundle7 = (Bundle) parcel.readTypedObject(creator2);
                    int i24 = parcel.readInt();
                    float f11 = parcel.readFloat();
                    RemoteAnimationAdapter remoteAnimationAdapter = (RemoteAnimationAdapter) parcel.readTypedObject(RemoteAnimationAdapter.CREATOR);
                    InstanceId instanceId4 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).l(i22, bundle6, i23, bundle7, i24, f11, remoteAnimationAdapter, instanceId4);
                    break;
                case 13:
                    PendingIntent pendingIntent2 = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i25 = parcel.readInt();
                    Parcelable.Creator creator3 = Bundle.CREATOR;
                    Bundle bundle8 = (Bundle) parcel.readTypedObject(creator3);
                    int i26 = parcel.readInt();
                    Bundle bundle9 = (Bundle) parcel.readTypedObject(creator3);
                    int i27 = parcel.readInt();
                    float f12 = parcel.readFloat();
                    RemoteAnimationAdapter remoteAnimationAdapter2 = (RemoteAnimationAdapter) parcel.readTypedObject(RemoteAnimationAdapter.CREATOR);
                    InstanceId instanceId5 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).W(pendingIntent2, i25, bundle8, i26, bundle9, i27, f12, remoteAnimationAdapter2, instanceId5);
                    break;
                case 14:
                    RemoteAnimationTarget[] remoteAnimationTargetArr = (RemoteAnimationTarget[]) parcel.createTypedArray(RemoteAnimationTarget.CREATOR);
                    parcel.enforceNoDataAvail();
                    RemoteAnimationTarget[] remoteAnimationTargetArrO = ((p) this).o(remoteAnimationTargetArr);
                    parcel2.writeNoException();
                    parcel2.writeTypedArray(remoteAnimationTargetArrO, 1);
                    break;
                case 15:
                    RemoteAnimationTarget[] remoteAnimationTargetArr2 = (RemoteAnimationTarget[]) parcel.createTypedArray(RemoteAnimationTarget.CREATOR);
                    parcel.enforceNoDataAvail();
                    RemoteAnimationTarget[] remoteAnimationTargetArrH = ((p) this).h(remoteAnimationTargetArr2);
                    parcel2.writeNoException();
                    parcel2.writeTypedArray(remoteAnimationTargetArrH, 1);
                    break;
                case 16:
                    ShortcutInfo shortcutInfo = (ShortcutInfo) parcel.readTypedObject(ShortcutInfo.CREATOR);
                    Parcelable.Creator creator4 = Bundle.CREATOR;
                    Bundle bundle10 = (Bundle) parcel.readTypedObject(creator4);
                    int i28 = parcel.readInt();
                    Bundle bundle11 = (Bundle) parcel.readTypedObject(creator4);
                    int i29 = parcel.readInt();
                    float f13 = parcel.readFloat();
                    RemoteAnimationAdapter remoteAnimationAdapter3 = (RemoteAnimationAdapter) parcel.readTypedObject(RemoteAnimationAdapter.CREATOR);
                    InstanceId instanceId6 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).U(shortcutInfo, bundle10, i28, bundle11, i29, f13, remoteAnimationAdapter3, instanceId6);
                    break;
                case 17:
                    PendingIntent pendingIntent3 = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i30 = parcel.readInt();
                    Parcelable.Creator creator5 = Bundle.CREATOR;
                    Bundle bundle12 = (Bundle) parcel.readTypedObject(creator5);
                    int i31 = parcel.readInt();
                    Bundle bundle13 = (Bundle) parcel.readTypedObject(creator5);
                    int i32 = parcel.readInt();
                    float f14 = parcel.readFloat();
                    RemoteTransition remoteTransition2 = (RemoteTransition) parcel.readTypedObject(RemoteTransition.CREATOR);
                    InstanceId instanceId7 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).K(pendingIntent3, i30, bundle12, i31, bundle13, i32, f14, remoteTransition2, instanceId7);
                    break;
                case 18:
                    ShortcutInfo shortcutInfo2 = (ShortcutInfo) parcel.readTypedObject(ShortcutInfo.CREATOR);
                    Parcelable.Creator creator6 = Bundle.CREATOR;
                    Bundle bundle14 = (Bundle) parcel.readTypedObject(creator6);
                    int i33 = parcel.readInt();
                    Bundle bundle15 = (Bundle) parcel.readTypedObject(creator6);
                    int i34 = parcel.readInt();
                    float f15 = parcel.readFloat();
                    RemoteTransition remoteTransition3 = (RemoteTransition) parcel.readTypedObject(RemoteTransition.CREATOR);
                    InstanceId instanceId8 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).r(shortcutInfo2, bundle14, i33, bundle15, i34, f15, remoteTransition3, instanceId8);
                    break;
                case 19:
                    PendingIntent pendingIntent4 = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i35 = parcel.readInt();
                    ShortcutInfo shortcutInfo3 = (ShortcutInfo) parcel.readTypedObject(ShortcutInfo.CREATOR);
                    Parcelable.Creator creator7 = Bundle.CREATOR;
                    Bundle bundle16 = (Bundle) parcel.readTypedObject(creator7);
                    PendingIntent pendingIntent5 = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i36 = parcel.readInt();
                    ShortcutInfo shortcutInfo4 = (ShortcutInfo) parcel.readTypedObject(ShortcutInfo.CREATOR);
                    Bundle bundle17 = (Bundle) parcel.readTypedObject(creator7);
                    int i37 = parcel.readInt();
                    float f16 = parcel.readFloat();
                    RemoteAnimationAdapter remoteAnimationAdapter4 = (RemoteAnimationAdapter) parcel.readTypedObject(RemoteAnimationAdapter.CREATOR);
                    InstanceId instanceId9 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).O(pendingIntent4, i35, shortcutInfo3, bundle16, pendingIntent5, i36, shortcutInfo4, bundle17, i37, f16, remoteAnimationAdapter4, instanceId9);
                    break;
                case 20:
                    PendingIntent pendingIntent6 = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i38 = parcel.readInt();
                    ShortcutInfo shortcutInfo5 = (ShortcutInfo) parcel.readTypedObject(ShortcutInfo.CREATOR);
                    Parcelable.Creator creator8 = Bundle.CREATOR;
                    Bundle bundle18 = (Bundle) parcel.readTypedObject(creator8);
                    PendingIntent pendingIntent7 = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                    int i39 = parcel.readInt();
                    ShortcutInfo shortcutInfo6 = (ShortcutInfo) parcel.readTypedObject(ShortcutInfo.CREATOR);
                    Bundle bundle19 = (Bundle) parcel.readTypedObject(creator8);
                    int i40 = parcel.readInt();
                    float f17 = parcel.readFloat();
                    RemoteTransition remoteTransition4 = (RemoteTransition) parcel.readTypedObject(RemoteTransition.CREATOR);
                    InstanceId instanceId10 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
                    parcel.enforceNoDataAvail();
                    ((p) this).n(pendingIntent6, i38, shortcutInfo5, bundle18, pendingIntent7, i39, shortcutInfo6, bundle19, i40, f17, remoteTransition4, instanceId10);
                    break;
                default:
                    return super.onTransact(i6, parcel, parcel2, i10);
            }
        } else {
            int i41 = parcel.readInt();
            Parcelable.Creator creator9 = Bundle.CREATOR;
            Bundle bundle20 = (Bundle) parcel.readTypedObject(creator9);
            int i42 = parcel.readInt();
            Bundle bundle21 = (Bundle) parcel.readTypedObject(creator9);
            int i43 = parcel.readInt();
            Bundle bundle22 = (Bundle) parcel.readTypedObject(creator9);
            int i44 = parcel.readInt();
            float f18 = parcel.readFloat();
            int i45 = parcel.readInt();
            float f19 = parcel.readFloat();
            boolean z3 = parcel.readBoolean();
            RemoteTransition remoteTransition5 = (RemoteTransition) parcel.readTypedObject(RemoteTransition.CREATOR);
            InstanceId instanceId11 = (InstanceId) parcel.readTypedObject(InstanceId.CREATOR);
            parcel.enforceNoDataAvail();
            ((p) this).q(i41, bundle20, i42, bundle21, i43, bundle22, i44, f18, i45, f19, z3, remoteTransition5, instanceId11);
        }
        return true;
    }
}
